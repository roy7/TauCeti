# Tau Ceti with most imports made private: a test branch

This branch is for experiments and is not meant to be merged. It is Tau Ceti `main` of 30 December 2026 (`9a5cc9ccf8`) with about 80,000 public imports made private. Where a file relied on getting something through one of them, it now imports that itself. A few lines other than imports changed too, such as names that had become ambiguous and the limits of the file length linter. All 106,121 modules build.

The question is how much less a PR has to rebuild with these imports. Two ways to look at it:

## Count, without compiling anything

Needs Python 3 and git, takes about half a minute and works on a small computer. With a clone that has the history of `main` since then:

    git remote add upstream https://github.com/TauCetiProject/TauCeti.git
    git fetch upstream main
    python3 private-imports-test/rebuild_cost.py --range 9a5cc9ccf8..upstream/main

It follows the import lines from the files each commit edits, in both versions, and adds up compile times from one full build of `9a5cc9ccf8` (`compile-times.txt.xz`). Result for the 2,263 commits from then until 1 January 2027 that edit Lean files, of which 2,069 edit a file that exists in both versions:

| per commit | files rebuilt | compile seconds |
|---|---|---|
| average | 835 → 376 | 5,770 → 2,569 (−55 %) |
| median | 129 → 68 | 733 → 355 (−52 %) |

Keep in mind:

- It counts every edit as one that changes the public part of a file. An edit inside a proof rebuilds hardly anything in either version, so both columns are upper limits.
- The seconds are summed over all files, measured while 56 files were compiled at once. They are not waiting time.
- New files of a PR are left out. They cost the same in both versions.
- We also rebuilt for real after adding a public theorem to each of 10 files, in both versions. The count from the import lines was at most 2 files off in all 20 builds.

## Build for real

Compiled files for this branch can't be downloaded, so the first build compiles all of Tau Ceti: about 190 hours of CPU time, or 2.5 hours with 56 files at once. Then, for each PR, apply its changes to `9a5cc9ccf8` and to this branch, and compare the two `lake build`s. Some import lines will conflict.

A full build costs the same in both versions (680,000 CPU seconds, 0.2 % apart). The difference only shows when something is rebuilt after an edit.

The edit, the script and this text were made with AI tools (Claude Code).
