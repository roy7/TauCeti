/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.GroupTheory.SpecificGroups.Sporadic.McLaughlin.Orbits
public import TauCeti.GroupTheory.SpecificGroups.Sporadic.McLaughlin.Presentation
import TauCeti.Combinatorics.SimpleGraph.FixedEdges
import TauCeti.GroupTheory.Perm.InvariantRelation
import TauCeti.GroupTheory.Perm.Table.BinaryWord
import TauCeti.GroupTheory.SpecificGroups.Sporadic.McLaughlin.Perfect
import Mathlib.Combinatorics.SimpleGraph.DegreeSum

/-!
# The order of the McLaughlin permutation model

The exact ATLAS model `TauCeti.Sporadic.McL` has order `898128000` (`TauCeti.Sporadic.card_McL`).
Along the points `0, 1, 2, 3, 4, 5` its basic orbits have lengths `275, 112, 81, 36, 5, 2` and the
final pointwise stabilizer is trivial. `McLaughlin.Orbits` establishes all of these but the fifth,
which this file supplies: the orbit of `4` under the pointwise stabilizer of `{0, 1, 2, 3}` is
`{4, 37, 40, 102, 119}`, so that this stabilizer has order `10`. Through the surjection
`exists_surjective_McL`, the presented McLaughlin group has at least `898128000` elements whenever
it is finite (`TauCeti.Sporadic.le_natCard_group_McL`).

The orbit contains the five points because an explicit word in the generators fixes `0, 1, 2, 3` and
cycles them. That it contains no other point cannot be read off the McLaughlin graph, whose
automorphism group is `McL:2` by the ATLAS. An automorphism of the graph that fixes `0, 1, 2, 3` can
send `4` only to these points or to five further ones, which the same word also cycles, so it is
enough to exclude one of them, `272`. There are an involution `outer` of the graph and a word `w` in
the generators such that `w⁻¹ * outer` fixes `0, 1, 2, 3` and sends `272` to `4`. If an element `g`
of `McL` fixed `0, 1, 2, 3` and sent `4` to `272`, then `w⁻¹ * outer * g` would be an automorphism
of the graph that fixes `0, 1, 2, 3, 4`. Such an automorphism lies in `McL`
(`TauCeti.Sporadic.McL.mem_of_related_apply_apply_of_apply_eq`), and so `outer` would lie in `McL`.

But `outer` is not in `McL`, by a parity argument on the `15400` edges of the graph. The group `McL`
is perfect (`TauCeti.Sporadic.isPerfect_McL`), so its elements act on the edges by even
permutations. The involution `outer` fixes `66` edges, whose ends it exchanges, and so acts on the
edges by `7667` transpositions. In `HigmanSims.Orbits` and `Janko.Two.Orbits` the same argument is
used with the parity on the points.

That `outer` is an automorphism of the graph follows from two identities: it commutes with the
generator `a` and conjugates `b` to a word in the generators. So it normalizes the transitive group
`McL`, and the invariance of adjacency need only be checked at the pairs with first point `0`.
Adjacency is the relation `related` of `McLaughlin.Orbits`, whose invariance under `McL` is proved
there. The involution and the words were found by computer search; only their kernel-checked
evaluations enter the proofs.

## References

* R. A. Wilson, R. A. Parker, J. N. Bray et al., *ATLAS of Finite Group Representations*,
  version 3, representation `McLG1-p275B0`,
  <https://brauer.maths.qmul.ac.uk/Atlas/v3/spor/McL/>.
* Á. Seress, *Permutation Group Algorithms*, Cambridge Tracts in Mathematics 152,
  Cambridge University Press, 2003, §4.1.
-/

public section

open MulAction

namespace TauCeti.Sporadic.McL

/-! ### An automorphism of the graph outside `McL` -/

/- The images of the points under `outer`, as fields of width `9`. -/
private def outerTable : ℕ :=
  Nat.ofDigits (2 ^ 352)
    [0xbae0ec0822a878c486afdccee1a3b1de6f0b8b54445568e4228782c01f43d5c2c976564d285e88e4580922af,
     0x9069f25ab9eebc873ec288a71375c67a66160182180a8024924137ca81b2b9f500953f9542cd546424e44f59,
     0xb034b0a5086a0c2a57cd1331c210a75a1ad6c7e65b4a18ac40c3cf2c778141563e198205c3546b3ca25a1413,
     0x45201d50d8831cc60e0708e002896a010a62b019112111083590a71268dcbe311799064c576900bad75cba5e,
     0x1b9582240f1b5ec4804a94ee0b64195f0671382960b10012826602c888dc993428d749b530540c3a2636df8e,
     0xfced027f075849c2090d26941b36885104f379a6983c218588f6c988d8f1293f5e63f31c49f2b72e3c8f8206,
     0x10dc2f11c3e6185c28546912a5c1e233a3a0760e7539d9c9d2303592b524af4ea0566b19a05b0c870f61a133,
     0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000329]

/- An involution that normalizes `McL` and preserves the McLaughlin graph, but is not in `McL`. -/
private def outer : Equiv.Perm (Fin 275) :=
  Function.Involutive.toPerm (fun x ↦ Fin.ofNat 275 (Nat.bitField 9 outerTable x))
    (by unfold Function.Involutive; decide +kernel)

private theorem outer_outer (x : Fin 275) : outer (outer x) = x :=
  Function.Involutive.toPerm_involutive _ x

/- The involution commutes with `a` and conjugates `b` to a word in `a` and `b`. -/
private theorem outer_conj_mem {g : Equiv.Perm (Fin 275)} (hg : g ∈ McL) :
    outer * g * outer⁻¹ ∈ McL := by
  have ha : outer * a * outer⁻¹ = a := by
    rw [mul_inv_eq_iff_eq_mul]
    ext x
    revert x
    decide +kernel
  have hb : outer * b * outer⁻¹ = binaryWord a b 784860535485 := by
    rw [mul_inv_eq_iff_eq_mul, eq_comm]
    have : ∀ x, binaryWord a b 784860535485 (outer x) = outer (b x) := by
      simp only [Equiv.Perm.binaryWord_apply_eq_iff]
      decide +kernel
    exact Equiv.ext this
  have hle : McL ≤ McL.comap (MulAut.conj outer).toMonoidHom := by
    refine McL_def.trans_le ((Subgroup.closure_le _).mpr ?_)
    rintro _ (rfl | rfl) <;>
      rw [SetLike.mem_coe, Subgroup.mem_comap, MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    · rw [ha]
      exact a_mem
    · rw [hb]
      exact binaryWord_mem a_mem b_mem _
  exact hle hg

/- The involution preserves the McLaughlin graph. Only the adjacency to `0` is checked. -/
private theorem related_outer : ∀ x y, related (outer x) (outer y) = related x y :=
  rel_apply_apply_of_forall_exists_smul (G := McL) (s := 0)
    (fun g x y ↦ by
      simp only [Subgroup.smul_def, Equiv.Perm.smul_def, related_apply_apply g.property])
    (fun g ↦ ⟨⟨_, outer_conj_mem g.property⟩, fun x ↦ by
      simp only [Subgroup.smul_def, Equiv.Perm.smul_def, Equiv.Perm.mul_apply, Equiv.Perm.inv_def,
        Equiv.symm_apply_apply]⟩) (by decide +kernel)

/-! ### Parity on the edges -/

/- The McLaughlin graph. As `McL` is transitive, symmetry and irreflexivity are checked at `0`. -/
private def graph : SimpleGraph (Fin 275) where
  Adj x y := related x y = true
  symm := ⟨fun x y h ↦ by
    have h0 : ∀ z, related 0 z = related z 0 := by decide +kernel
    obtain ⟨g, rfl⟩ := exists_smul_eq McL (0 : Fin 275) x
    obtain ⟨z, rfl⟩ := g.val.surjective y
    rw [Subgroup.smul_def, Equiv.Perm.smul_def, related_apply_apply g.property] at h ⊢
    exact h0 z ▸ h⟩
  loopless := ⟨fun x ↦ by
    obtain ⟨g, rfl⟩ := exists_smul_eq McL (0 : Fin 275) x
    rw [Subgroup.smul_def, Equiv.Perm.smul_def, related_apply_apply g.property]
    decide +kernel⟩

private theorem graph_adj {x y : Fin 275} : graph.Adj x y ↔ related x y = true := Iff.rfl

private instance : DecidableRel graph.Adj := fun x y ↦
  inferInstanceAs (Decidable (related x y = true))

/- The elements of `McL` as automorphisms of the McLaughlin graph. -/
private def toAut : McL →* (graph ≃g graph) where
  toFun g := ⟨g, by simp only [graph_adj, related_apply_apply g.property, implies_true]⟩
  map_one' := rfl
  map_mul' _ _ := rfl

private theorem toAut_apply (g : McL) (x : Fin 275) : toAut g x = (g : Equiv.Perm (Fin 275)) x :=
  rfl

/- The graph is regular of degree `112`, so it has `275 * 112 / 2` edges. -/
private theorem natCard_edgeSet : Nat.card graph.edgeSet = 15400 := by
  have hdeg (x : Fin 275) : graph.degree x = 112 := by
    obtain ⟨g, rfl⟩ := exists_smul_eq McL (0 : Fin 275) x
    rw [Subgroup.smul_def, Equiv.Perm.smul_def, ← toAut_apply, SimpleGraph.Iso.degree_eq]
    decide +kernel
  have h := graph.sum_degrees_eq_twice_card_edges
  simp only [hdeg, Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul,
    SimpleGraph.edgeFinset_card] at h
  rw [Nat.card_eq_fintype_card]
  omega

/- The involution acts on the edges by an odd permutation, and the elements of `McL` do not. -/
private theorem outer_notMem : outer ∉ McL := by
  intro h
  classical
  have := Fintype.ofFinite graph.edgeSet
  -- The action of `McL` on the edges, and the permutation of the edges given by `outer`.
  let ρ : McL →* Equiv.Perm graph.edgeSet := (toPermHom _ graph.edgeSet).comp toAut
  have hsq : ρ ⟨outer, h⟩ ^ 2 = 1 := by
    have : (⟨outer, h⟩ : McL) ^ 2 = 1 := Subtype.ext (Equiv.ext outer_outer)
    rw [← map_pow, this, map_one]
  have hfix : 2 * Nat.card (Function.fixedPoints (ρ ⟨outer, h⟩)) = 132 := by
    have he : IsEmpty (graph.induce {x | toAut ⟨outer, h⟩ x = x}).edgeSet := by
      -- No two of the fixed points are adjacent.
      have : ∀ x, outer x = x → ∀ y, outer y = y → ¬related x y = true := by decide +kernel
      rw [Set.isEmpty_coe_sort, SimpleGraph.edgeSet_eq_empty]
      ext x y
      rw [SimpleGraph.comap_adj, graph_adj]
      have hx (z : {x | toAut ⟨outer, h⟩ x = x}) : outer z = z :=
        (toAut_apply _ _).symm.trans z.property
      exact iff_of_false (this x (hx x) y (hx y)) id
    have hset : Function.fixedPoints (ρ ⟨outer, h⟩) =
        fixedBy graph.edgeSet (toAut ⟨outer, h⟩) := by
      ext e
      rw [Function.mem_fixedPoints, Function.IsFixedPt, mem_fixedBy, MonoidHom.comp_apply,
        toPermHom_apply, toPerm_apply]
    rw [hset, SimpleGraph.Iso.two_mul_natCard_fixedBy_edgeSet,
      Nat.card_of_isEmpty (α := (graph.induce _).edgeSet), mul_zero, add_zero]
    simp only [graph_adj, toAut_apply]
    rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
    decide +kernel
  have hodd := Equiv.Perm.sign_of_pow_two_eq_one hsq
  rw [Fintype.card_eq_nat_card, Fintype.card_eq_nat_card, natCard_edgeSet,
    show Nat.card (Function.fixedPoints (ρ ⟨outer, h⟩)) = 66 by omega,
    Odd.neg_one_pow (by decide)] at hodd
  -- `McL` is perfect, so each of its elements acts evenly.
  have heven : Equiv.Perm.sign (ρ ⟨outer, h⟩) = 1 :=
    Group.Abelianization.commutator_le_ker (Equiv.Perm.sign.comp ρ) Group.IsPerfect.mem_commutator
  exact absurd (heven.symm.trans hodd) (by decide)

/-! ### The fifth basic orbit -/

/- A word that fixes `0, 1, 2, 3` and cycles the five points of the orbit of `4`, as well as the
five other points to which an automorphism of the graph fixing `0, 1, 2, 3` may send `4`. -/
private def cycleWord : Equiv.Perm (Fin 275) := binaryWord a b 366647032765

private theorem cycleWord_mem : cycleWord ∈ McL :=
  binaryWord_mem a_mem b_mem _

private theorem cycleWord_spec :
    (∀ x : Fin 275, x.val < 4 → cycleWord x = x) ∧
      (cycleWord 4 = 102 ∧ cycleWord 102 = 37 ∧ cycleWord 37 = 119 ∧ cycleWord 119 = 40) ∧
      cycleWord 245 = 267 ∧ cycleWord 267 = 117 ∧ cycleWord 117 = 70 ∧ cycleWord 70 = 272 := by
  simp only [cycleWord, Equiv.Perm.binaryWord_apply_eq_iff]
  decide +kernel

/- A word that agrees with `outer` at `0, 1, 2, 3` and sends `4` to the image of `272`. -/
private def outerWord : Equiv.Perm (Fin 275) := binaryWord a b 786345691

private theorem outerWord_mem : outerWord ∈ McL :=
  binaryWord_mem a_mem b_mem _

private theorem outerWord_spec :
    (∀ x : Fin 275, x.val < 4 → outerWord x = outer x) ∧ outerWord 4 = outer 272 := by
  simp only [outerWord, Equiv.Perm.binaryWord_apply_eq_iff]
  decide +kernel

/- No element of `McL` fixing `0, 1, 2, 3` sends `4` to `272`. -/
private theorem apply_four_ne {g : Equiv.Perm (Fin 275)} (hg : g ∈ McL)
    (hfix : ∀ x : Fin 275, x.val < 4 → g x = x) : g 4 ≠ 272 := by
  intro h4
  -- `outerWord⁻¹ * outer * g` is an automorphism of the graph that fixes `0, 1, 2, 3, 4`.
  have hk : outerWord⁻¹ * outer * g ∈ McL := by
    refine mem_of_related_apply_apply_of_apply_eq (fun x y ↦ ?_) fun x hx ↦ ?_
    · rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply,
        related_apply_apply (McL.inv_mem outerWord_mem), related_outer, related_apply_apply hg]
    · rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, Equiv.Perm.inv_eq_iff_eq]
      obtain hx | hx := Nat.lt_succ_iff_lt_or_eq.mp hx
      · rw [hfix x hx, outerWord_spec.1 x hx]
      · rw [show x = 4 from Fin.ext hx, h4, outerWord_spec.2]
  rw [Subgroup.mul_mem_cancel_right _ hg,
    Subgroup.mul_mem_cancel_left _ (McL.inv_mem outerWord_mem)] at hk
  exact outer_notMem hk

/-- The exact orbit of `4` under the pointwise stabilizer of `{0, 1, 2, 3}` in the ATLAS
model. -/
theorem orbit_fixing_zero_one_two_three_four :
    orbit ↥(McL ⊓ fixingSubgroup (Equiv.Perm (Fin 275)) ({0, 1, 2, 3} : Set (Fin 275)))
      (4 : Fin 275) = (({4, 37, 40, 102, 119} : Finset (Fin 275)) : Set (Fin 275)) := by
  set F := McL ⊓ fixingSubgroup (Equiv.Perm (Fin 275)) ({0, 1, 2, 3} : Set (Fin 275))
  have hF {g : Equiv.Perm (Fin 275)} : g ∈ F ↔ g ∈ McL ∧ ∀ x : Fin 275, x.val < 4 → g x = x := by
    have hset : ({0, 1, 2, 3} : Set (Fin 275)) = {x | x.val < 4} := by
      ext x
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_ofPred_eq]
      omega
    rw [Subgroup.mem_inf, mem_fixingSubgroup_iff, hset]
    simp only [Set.mem_ofPred_eq, Equiv.Perm.smul_def]
  obtain ⟨hc, ⟨h4, h102, h37, h119⟩, h245, h267, h117, h70⟩ := cycleWord_spec
  -- The word moves the orbit into itself, so none of the five other points is in it.
  have hstep {x y : Fin 275} (hxy : cycleWord x = y) (hx : x ∈ orbit F 4) :
      y ∈ orbit F 4 :=
    hxy ▸ mem_orbit_of_mem_orbit (⟨_, hF.mpr ⟨cycleWord_mem, hc⟩⟩ : F) hx
  have h272 : (272 : Fin 275) ∉ orbit F 4 := by
    rintro ⟨g, hg⟩
    exact apply_four_ne (hF.mp g.property).1 (hF.mp g.property).2 hg
  ext y
  constructor
  · intro hy
    have hy' : y ∈ ({4, 37, 40, 70, 102, 117, 119, 245, 267, 272} : Finset (Fin 275)) := by
      obtain ⟨g, rfl⟩ := hy
      obtain ⟨hg, hfix⟩ := hF.mp g.property
      exact apply_four_mem_of_related_apply_apply_of_apply_eq (related_apply_apply hg) hfix
    have hn70 := mt (hstep h70) h272
    have hn117 := mt (hstep h117) hn70
    have hn267 := mt (hstep h267) hn117
    have hn245 := mt (hstep h245) hn267
    have hne {z : Fin 275} (hz : z ∉ orbit F (4 : Fin 275)) : y ≠ z :=
      ne_of_mem_of_not_mem hy hz
    simpa [hne h272, hne hn70, hne hn117, hne hn267, hne hn245] using hy'
  · have m4 : 4 ∈ orbit F (4 : Fin 275) := mem_orbit_self _
    have m102 := hstep h4 m4
    have m37 := hstep h102 m102
    have m119 := hstep h37 m37
    have m40 := hstep h119 m119
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff, Set.mem_singleton_iff]
    rintro (rfl | rfl | rfl | rfl | rfl) <;> assumption

/-- The fifth basic orbit in the ATLAS McLaughlin model has length five. -/
@[simp] theorem ncard_orbit_fixing_zero_one_two_three_four :
    (orbit ↥(McL ⊓ fixingSubgroup (Equiv.Perm (Fin 275)) ({0, 1, 2, 3} : Set (Fin 275)))
      (4 : Fin 275)).ncard = 5 := by
  rw [orbit_fixing_zero_one_two_three_four, Set.ncard_coe_finset]
  decide

/-- The pointwise stabilizer of `{0, 1, 2, 3}` in the exact ATLAS model has order ten. -/
-- Simplify the subgroup's order before its membership predicate expands the intersection.
@[simp↓] theorem card_fixing_zero_one_two_three :
    Nat.card ↥(McL ⊓ fixingSubgroup (Equiv.Perm (Fin 275)) ({0, 1, 2, 3} : Set (Fin 275))) =
      10 := by
  set F := McL ⊓ fixingSubgroup (Equiv.Perm (Fin 275)) ({0, 1, 2, 3} : Set (Fin 275))
  have h := F.ncard_orbit_mul_card_stabilizerChain_succ (fun _ ↦ (4 : Fin 275)) 0
  have h1 : F.stabilizerChain (fun _ ↦ (4 : Fin 275)) 1 =
      McL ⊓ fixingSubgroup (Equiv.Perm (Fin 275)) ({0, 1, 2, 3, 4} : Set (Fin 275)) := by
    ext g
    simp only [Subgroup.mem_stabilizerChain_iff, Nat.lt_one_iff, forall_eq, F, Subgroup.mem_inf,
      mem_fixingSubgroup_iff, Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp]
    tauto
  rw [Subgroup.stabilizerChain_zero, h1, ncard_orbit_fixing_zero_one_two_three_four,
    card_fixing_zero_one_two_three_four] at h
  omega

end TauCeti.Sporadic.McL

namespace TauCeti.Sporadic

/-- The ATLAS McLaughlin permutation model has order
`898128000 = 275 * 112 * 81 * 36 * 5 * 2`. -/
@[simp]
theorem card_McL : Nat.card McL = 898128000 := by
  rw [McL.card_eq_89812800_mul_card_fixingSubgroup, McL.card_fixing_zero_one_two_three]

/-- The group presented by the transcribed McLaughlin presentation, when finite, has at least
`898128000` elements, since it maps onto the model `McL`. Finiteness is a hypothesis: with the
junk value `Nat.card = 0` for infinite types, a surjection alone gives no lower bound. -/
theorem le_natCard_group_McL (h : 0 < Nat.card SporadicName.McL.Group) :
    898128000 ≤ Nat.card SporadicName.McL.Group := by
  have := Nat.finite_of_card_ne_zero h.ne'
  obtain ⟨f, hf⟩ := exists_surjective_McL
  exact card_McL ▸ Nat.card_le_card_of_surjective f hf

end TauCeti.Sporadic
