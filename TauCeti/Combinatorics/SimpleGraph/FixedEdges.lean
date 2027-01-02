/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import Mathlib.GroupTheory.GroupAction.Defs
public import TauCeti.Combinatorics.SimpleGraph.Maps

/-!
# The edges that an automorphism of a graph fixes

An automorphism `φ` of a graph fixes an edge either by exchanging its two ends or by fixing both.
When there are finitely many fixed edges, counting the two kinds by their ends gives their number
from conditions on single vertices and on the graph induced on the fixed vertices. With
`Equiv.Perm.sign_of_pow_two_eq_one` this gives the sign of an involution of the graph as a
permutation of the edges.

## Main results

* `SimpleGraph.ncard_setOf_adj`: the number of ordered pairs of adjacent vertices is twice the
  number of edges, for every graph.
* `SimpleGraph.Iso.two_mul_natCard_fixedBy_edgeSet`: twice the number of the edges fixed by `φ` is
  the number of the vertices that `φ` exchanges with a neighbour, plus twice the number of the
  edges between fixed vertices.
-/

public section

open MulAction

namespace SimpleGraph

variable {V : Type*} {G : SimpleGraph V}

/-- The number of ordered pairs of adjacent vertices is twice the number of edges. This is
`SimpleGraph.two_mul_card_edgeFinset` without the assumption that the vertex set is finite; if there
are infinitely many edges, both sides are `0`. -/
theorem ncard_setOf_adj (G : SimpleGraph V) :
    {p : V × V | G.Adj p.1 p.2}.ncard = 2 * Nat.card G.edgeSet := by
  classical
  -- For a linear order on the vertices, an ordered pair is an edge with a direction.
  let := IsWellOrder.linearOrder (WellOrderingRel (α := V))
  let f (p : {p : V × V | G.Adj p.1 p.2}) : G.edgeSet × Bool :=
    (⟨s(p.val.1, p.val.2), p.property⟩, decide (p.val.1 < p.val.2))
  have hf : f.Bijective := by
    constructor
    · rintro ⟨⟨x, y⟩, hxy : G.Adj x y⟩ ⟨⟨z, w⟩, hzw : G.Adj z w⟩ h
      simp only [f, Prod.mk.injEq, Subtype.ext_iff, Sym2.eq_iff, decide_eq_decide] at h
      obtain ⟨⟨rfl, rfl⟩ | ⟨rfl, rfl⟩, h⟩ := h
      · rfl
      · rcases hxy.ne.lt_or_gt with h' | h'
        · exact (h'.asymm (h.mp h')).elim
        · exact (h'.asymm (h.mpr h')).elim
    · rintro ⟨⟨e, he⟩, b⟩
      induction e with | _ x y
      have hxy : G.Adj x y := he
      rcases hxy.ne.lt_or_gt with h | h <;> cases b
      · exact ⟨⟨(y, x), hxy.symm⟩, by simp [f, h.not_gt, Sym2.eq_swap]⟩
      · exact ⟨⟨(x, y), hxy⟩, by simp [f, h]⟩
      · exact ⟨⟨(x, y), hxy⟩, by simp [f, h.not_gt]⟩
      · exact ⟨⟨(y, x), hxy.symm⟩, by simp [f, h, Sym2.eq_swap]⟩
  rw [← Nat.card_coe_set_eq, Nat.card_eq_of_bijective f hf, Nat.card_prod,
    Nat.card_eq_fintype_card (α := Bool), Fintype.card_bool, mul_comm]

/-- **The number of edges fixed by an automorphism.** If an automorphism `φ` of a graph fixes only
finitely many edges, then twice their number is the number of the vertices that `φ` exchanges with a
neighbour, plus twice the number of the edges between vertices fixed by `φ`. -/
theorem Iso.two_mul_natCard_fixedBy_edgeSet (φ : G ≃g G) [Finite (fixedBy G.edgeSet φ)] :
    2 * Nat.card (fixedBy G.edgeSet φ) =
      Nat.card {x // G.Adj x (φ x) ∧ φ (φ x) = x} +
        2 * Nat.card (G.induce {x | φ x = x}).edgeSet := by
  -- The fixed edges are the edges of a graph `H` on the same vertices.
  let H : SimpleGraph V := fromEdgeSet {e | e ∈ G.edgeSet ∧ e.map φ = e}
  have hH (x y : V) : H.Adj x y ↔
      G.Adj x y ∧ (φ x = x ∧ φ y = y ∨ φ x = y ∧ φ y = x) := by
    simp only [H, fromEdgeSet_adj, Set.mem_ofPred_eq, mem_edgeSet, Sym2.map_mk, Sym2.eq_iff]
    exact and_iff_left_of_imp fun h ↦ h.1.ne
  have hset : H.edgeSet = (↑) '' fixedBy G.edgeSet φ := by
    ext e
    simp only [H, edgeSet_fromEdgeSet, Set.mem_sdiff, Set.mem_ofPred_eq, Set.mem_image,
      mem_fixedBy, Subtype.exists, Subtype.ext_iff, Iso.coe_smul_edgeSet]
    refine ⟨fun h ↦ ⟨e, h.1.1, h.1.2, rfl⟩, ?_⟩
    rintro ⟨e, he, h, rfl⟩
    exact ⟨⟨he, h⟩, G.not_isDiag_of_mem_edgeSet he⟩
  have hsplit : {p : V × V | H.Adj p.1 p.2} =
      (fun x ↦ (x, φ x)) '' {x | G.Adj x (φ x) ∧ φ (φ x) = x} ∪
        Prod.map (↑) (↑) '' {p : {x | φ x = x} × {x | φ x = x} | G.Adj p.1 p.2} := by
    ext ⟨x, y⟩
    simp only [Set.mem_ofPred_eq, hH, Set.mem_union, Set.mem_image, Prod.ext_iff, Prod.exists,
      Subtype.exists, Prod.map_fst, Prod.map_snd]
    grind
  have hdisj : Disjoint ((fun x ↦ (x, φ x)) '' {x | G.Adj x (φ x) ∧ φ (φ x) = x})
      (Prod.map (↑) (↑) '' {p : {x | φ x = x} × {x | φ x = x} | G.Adj p.1 p.2}) := by
    rw [Set.disjoint_left]
    rintro _ ⟨x, ⟨hx, -⟩, rfl⟩ ⟨⟨⟨y, hy⟩, z⟩, -, h⟩
    obtain rfl : y = x := congrArg Prod.fst h
    exact hx.ne hy.symm
  have hfin : {p : V × V | H.Adj p.1 p.2}.Finite := by
    have h := finite_edgeSet_iff_finite_support.mp (hset ▸ (Set.toFinite _).image _)
    exact (h.prod h).subset fun p (hp : H.Adj p.1 p.2) ↦ ⟨⟨_, hp⟩, ⟨_, hp.symm⟩⟩
  rw [hsplit, Set.finite_union] at hfin
  rw [← Nat.card_image_of_injective Subtype.val_injective, ← hset, ← ncard_setOf_adj,
    ← ncard_setOf_adj, hsplit, Set.ncard_union_eq hdisj hfin.1 hfin.2,
    Set.ncard_image_of_injective _ fun x y h ↦ congrArg Prod.fst h,
    Set.ncard_image_of_injective _ (Subtype.val_injective.prodMap Subtype.val_injective),
    ← Nat.card_coe_set_eq]
  simp only [comap_adj, Function.Embedding.subtype_apply, Set.coe_ofPred]

end SimpleGraph
