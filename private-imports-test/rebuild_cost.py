#!/usr/bin/env python3
"""How much would a PR rebuild, on Tau Ceti as it was and with most imports made private?

Nothing is compiled: the script reads the import lines of both versions from git, follows them from
the files a PR edits, and adds up the compile times measured in one full build (compile-times.txt.xz).

    python3 private-imports-test/rebuild_cost.py --range 9a5cc9ccf8..upstream/main   # every commit on main since
    python3 private-imports-test/rebuild_cost.py --commits <sha> <sha>               # single commits
    python3 private-imports-test/rebuild_cost.py --files TauCeti/A.lean TauCeti/B.lean

Every edit is counted as one that changes the public part of the file, which is the worst case: if
only proofs change, hardly anything else is rebuilt in either version. Files that did not exist in
the compared version are skipped.
"""
import argparse, collections, lzma, os, re, statistics, subprocess

BASE = "9a5cc9ccf8e5dc29d6fd1e212de824ac8db53632"  # Tau Ceti main, 2026-12-30
HERE = os.path.dirname(os.path.abspath(__file__))
IMPORT = re.compile(r"[^:]*:(TauCeti/[^:]*)\.lean:(public )?(?:meta )?import (?:all )?(TauCeti\.\S+)")


def git(*args):
    r = subprocess.run(["git", *args], cwd=HERE, capture_output=True, text=True, errors="replace")
    if r.returncode not in (0, 1) or (r.returncode and r.stderr):
        raise SystemExit(f"git {' '.join(args)[:80]}: {r.stderr.strip()}")
    return r.stdout


def module(path):
    return path[:-5].replace("/", ".")


def importers(rev):
    """module -> [(is the import public, importing module)]"""
    rev_deps = collections.defaultdict(list)
    for line in git("grep", "--full-name", "-E", r"^(public )?(meta )?import (all )?TauCeti\.", rev, "--", ":/TauCeti").splitlines():
        if m := IMPORT.match(line):
            rev_deps[m[3]].append((bool(m[2]), m[1].replace("/", ".")))
    return rev_deps


def rebuilt(rev_deps, changed):
    """A file is rebuilt if it imports a changed file, directly or through public imports."""
    hit, todo, seen = set(changed), list(changed), set(changed)
    while todo:
        for public, m in rev_deps.get(todo.pop(), ()):
            hit.add(m)
            if public and m not in seen:
                seen.add(m)
                todo.append(m)
    return hit


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    g = p.add_mutually_exclusive_group(required=True)
    g.add_argument("--range")
    g.add_argument("--commits", nargs="+")
    g.add_argument("--files", nargs="+")
    p.add_argument("--private", default="HEAD", help="version with private imports (default: HEAD)")
    p.add_argument("--all", action="store_true", help="print every commit, not only the 20 with the largest difference")
    a = p.parse_args()

    edits = []  # (title, edited modules)
    if a.files:
        edits = [("the given files", [module(f) for f in a.files])]
    else:
        revs = [a.range] if a.range else ["--no-walk", *a.commits]
        for block in git("log", "--first-parent", "--format=%x00%h %s", "--name-only", "--no-renames", *revs, "--", ":/TauCeti").split("\0")[1:]:
            title, *files = block.strip().splitlines()
            edits.append((title, [module(f) for f in files if f.endswith(".lean")]))

    seconds = {}
    with lzma.open(os.path.join(HERE, "compile-times.txt.xz"), "rt") as f:
        for line in f:
            m, t = line.split()
            seconds[m] = float(t[:-2]) / 1000 if t.endswith("ms") else float(t[:-1])
    versions = [importers(BASE), importers(a.private)]

    rows = []
    for title, mods in edits:
        known = [m for m in mods if m in seconds]
        if known:
            sets = [rebuilt(v, known) for v in versions]
            rows.append((title, *[(len(s), sum(seconds.get(m, 0) for m in s)) for s in sets]))
    print(f"{len(edits)} edits, {len(rows)} of them change a file that exists in both versions\n")
    if not rows:
        return
    rows.sort(key=lambda r: r[2][1] - r[1][1])
    print(f"{'files before':>12} {'after':>7} {'compile s before':>16} {'after':>8}")
    for title, b, n in rows if a.all else rows[:20]:
        print(f"{b[0]:12} {n[0]:7} {b[1]:16.0f} {n[1]:8.0f}  {title[:90]}")
    print()
    for name, f in (("average", statistics.mean), ("median", statistics.median)):
        x = [f([r[i][j] for r in rows]) for i in (1, 2) for j in (0, 1)]
        print(f"{name:8} files {x[0]:.0f} -> {x[2]:.0f}, compile seconds {x[1]:.0f} -> {x[3]:.0f} ({100 * (x[3] / x[1] - 1):+.0f} %)")


if __name__ == "__main__":
    main()
