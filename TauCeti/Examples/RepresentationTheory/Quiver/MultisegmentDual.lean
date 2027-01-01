/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.RepresentationTheory.Quiver.GradedPair.AdjacentRank
public import TauCeti.RepresentationTheory.Quiver.GradedPair.Generic.CommutingType
public import TauCeti.RepresentationTheory.Quiver.Multisegment.Basic
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Algebra.Order.Field.Power
import Mathlib.Data.EReal.Inv
import Mathlib.Tactic.Bound
import Mathlib.Algebra.Order.Algebra
import Mathlib.Logic.Equiv.PartialEquiv
import TauCeti.LinearAlgebra.Matrix.Rank.Matching
import TauCeti.LinearAlgebra.End.GenericRank
import TauCeti.RepresentationTheory.Quiver.GradedPair.BlockCoordinates
import TauCeti.RepresentationTheory.Quiver.GradedPair.Reconstruction
import TauCeti.RepresentationTheory.Quiver.TypeA.Classification
import TauCeti.RepresentationTheory.Quiver.TypeA.EulerForm
import TauCeti.RepresentationTheory.Quiver.Representation.KrullSchmidt
import TauCeti.RepresentationTheory.Quiver.Representation.HomDifferential
import TauCeti.RepresentationTheory.Quiver.Reflection.Uniqueness
import TauCeti.RepresentationTheory.Quiver.Reflection.Root
import TauCeti.RepresentationTheory.Quiver.Acyclic.TitsForm
import TauCeti.RepresentationTheory.Quiver.Reflection.Descent
import TauCeti.RepresentationTheory.Quiver.Reflection.EulerForm
import TauCeti.Analysis.Normed.Operator.PiTranspose
import TauCeti.RepresentationTheory.Quiver.Reflection.FullyFaithful
import TauCeti.RepresentationTheory.Quiver.Reflection.Indecomposable
import TauCeti.RepresentationTheory.Quiver.Acyclic.TopologicalSort
import TauCeti.Combinatorics.SimpleGraph.Copy
import TauCeti.RepresentationTheory.Quiver.LastArrow
import TauCeti.RepresentationTheory.Quiver.Representation.Subrepresentation
import TauCeti.RepresentationTheory.Quiver.FirstArrow
import TauCeti.Algebra.Category.ModuleCat.KrullSchmidt
import TauCeti.CategoryTheory.Preadditive.KrullSchmidt.FullSubcategory
import TauCeti.CategoryTheory.Functor.LocalEnd
import TauCeti.Algebra.Category.ModuleCat.Indecomposable
import TauCeti.CategoryTheory.Preadditive.Indecomposable
import TauCeti.Topology.Algebra.Module.Equiv.Fin
import TauCeti.Combinatorics.Quiver.Path.Weight
import TauCeti.Combinatorics.Quiver.Symmetric
import TauCeti.Topology.Algebra.Module.Equiv.Pi
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Topology.Algebra.Module.FiniteDimension
import TauCeti.LinearAlgebra.Matrix.Rank.Polynomial
import TauCeti.RingTheory.KrullSchmidt.DirectSum
import TauCeti.LinearAlgebra.Matrix.Rank
import TauCeti.Combinatorics.Quiver.Prefunctor
import TauCeti.Algebra.Category.ModuleCat.Quotient
import TauCeti.Algebra.Homology.ShortComplex.Opposite
import TauCeti.CategoryTheory.Preadditive.Mono
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.EqToHom
import TauCeti.LinearAlgebra.End.Nilpotent.Basic
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Basic
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.CategoryTheory.ObjectProperty.Kernels
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.CategoryTheory.Adjunction.Additive
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.LinearAlgebra.QuadraticForm.PosDef
import TauCeti.Algebra.Module.SpanRank
import TauCeti.Order.Chain
import TauCeti.Data.List.ProdOfFn
import TauCeti.LinearAlgebra.Pi
import TauCeti.Algebra.Group.Equiv.Pi
import TauCeti.Data.Finset.Pi
import TauCeti.Logic.Function.Extend
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.Logic.Equiv.Pi
import TauCeti.RingTheory.Idempotents.Module
import TauCeti.LinearAlgebra.Dimension.DirectSum
import TauCeti.RingTheory.KrullSchmidt.Existence
import TauCeti.RingTheory.KrullSchmidt.Uniqueness
import TauCeti.Logic.Equiv.Option
import TauCeti.RingTheory.KrullSchmidt.Exchange
import TauCeti.LinearAlgebra.Projection
import TauCeti.Order.SupIndep
import TauCeti.RingTheory.Idempotents.Primitive.Basic
import TauCeti.Algebra.Group.Idempotent
import TauCeti.LinearAlgebra.End.Basic
import TauCeti.RingTheory.LocalRing.Basic

/-!
# Checks for multisegment duality

* The single chain `[0,2]` has no nonzero commuting lowering operator, and its dual is the three
  singletons `[0,0] + [1,1] + [2,2]`.
* The dual of `[0,0] + [1,1]` is the single chain `[0,1]`: a generic commuting lowering operator
  is nonzero from degree `1` to degree `0`. Since each singleton is self-dual, duality is not
  additive.
* For `[0,0] + [2,2]` the missing middle grade forces every commuting lowering operator to vanish,
  and the multisegment is self-dual.
-/

public section

open TauCeti TauCeti.Multisegment TauCeti.GradedPair Module

namespace TauCeti.Examples.RepresentationTheory.Quiver.MultisegmentDual

/-- The integer interval `[b, e]`. -/
abbrev seg (b e : ℤ) (h : b ≤ e := by decide) : IntInterval :=
  ⟨(b, e), h⟩

/-- The dual of the chain `[0,2]` is `[0,0] + [1,1] + [2,2]`. -/
example : dual {seg 0 2} = {seg 0 0, seg 1 1, seg 2 2} := by
  refine dual_eq_of_centralizer_eq_bot ?_ (fun a ↦ ?_) fun i j hij ↦ ?_
  · rw [centralizer_standardPair_up_eq_bot_iff]
    refine ⟨fun p ↦ ?_⟩
    have h₁ := occurrenceInterval_mem _ p.val.1
    have h₂ := occurrenceInterval_mem _ p.val.2
    rw [Multiset.mem_singleton] at h₁ h₂
    exact IntInterval.not_precedes_self _ (h₂ ▸ h₁ ▸ p.property)
  · simp only [degreeDimension_singleton, degreeDimension_cons, Multiset.insert_eq_cons,
      NonemptyInterval.mem_def]
    split_ifs <;> omega
  · simp only [containCount_singleton, containCount_cons, Multiset.insert_eq_cons,
      NonemptyInterval.mem_def]
    split_ifs <;> omega

/-- The dual of `[0,0] + [2,2]` is itself. -/
example : dual {seg 0 0, seg 2 2} = {seg 0 0, seg 2 2} := by
  refine dual_eq_of_centralizer_eq_bot ?_ (fun _ ↦ rfl) fun i j hij ↦ ?_
  · rw [centralizer_standardPair_up_eq_bot_iff]
    refine ⟨fun p ↦ ?_⟩
    have hp := IntInterval.precedes_def.1 p.property
    have hmem (x) : occurrenceInterval {seg 0 0, seg 2 2} x = seg 0 0 ∨
        occurrenceInterval {seg 0 0, seg 2 2} x = seg 2 2 := by
      simpa only [Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton] using
        occurrenceInterval_mem _ x
    rcases hmem p.val.1 with h₁ | h₁ <;> rcases hmem p.val.2 with h₂ | h₂ <;>
      rw [h₁, h₂] at hp <;> simp at hp
  · simp only [containCount_singleton, containCount_cons, Multiset.insert_eq_cons,
      NonemptyInterval.mem_def]
    split_ifs <;> omega

/-- A generic lowering operator commuting with the zero raising operator on `[0,0] + [1,1]` has
rank one from degree `1` to degree `0`. -/
private theorem genericPathRank_adjacent :
    (standardPair {seg 0 0, seg 1 1} .up).genericPathRank 1 1 = 1 := by
  set m : Multisegment := {seg 0 0, seg 1 1}
  have hcut : cutPart m 0 = m := by
    simp [cutPart_eq_filter, m]
  have hmax : maximalPart m = m := by
    ext s
    rw [count_maximalPart]
    split_ifs with h
    · have hs := h.1
      simp only [m, Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton] at hs
      rcases hs with rfl | rfl <;> simp [m]
    · refine (Multiset.count_eq_zero.2 fun hs ↦ h ⟨hs, fun t ht hst ↦ ?_⟩).symm
      simp only [m, Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton] at hs ht
      rcases hs with rfl | rfl <;> rcases ht with rfl | rfl <;>
        simp [NonemptyInterval.le_def] at hst ⊢
  have hw := chainWeight_maximalPart_of_cutPart_ne_zero (m := m) (a := 0) (by
    rw [hcut]
    simp [m])
  have h2 : Multiset.card m = 2 := by
    simp [m]
  have h := genericPathRank_standardPair_up_add_chainWeight (m := m) 0
  rw [hmax] at hw
  rw [hw, hcut, h2, zero_add] at h
  omega

/-- The dual of `[0,0] + [1,1]` is the chain `[0,1]`. -/
example : dual {seg 0 0, seg 1 1} = {seg 0 1} := by
  refine eq_of_containCount_eq fun i j hij ↦ ?_
  rcases hij.eq_or_lt with rfl | hlt
  · rw [containCount_self, containCount_self, degreeDimension_dual]
    simp only [degreeDimension_singleton, degreeDimension_cons, Multiset.insert_eq_cons,
      NonemptyInterval.mem_def]
    split_ifs <;> omega
  by_cases h : i = 0 ∧ j = 1
  · obtain ⟨rfl, rfl⟩ := h
    rw [containCount_dual _ hij]
    simpa using genericPathRank_adjacent
  · have hi := containCount_le_degreeDimension (dual {seg 0 0, seg 1 1}) i j
    have hj := containCount_le_degreeDimension (dual {seg 0 0, seg 1 1}) j i
    rw [containCount_comm] at hj
    simp only [degreeDimension_dual, degreeDimension_cons, degreeDimension_singleton,
      containCount_singleton, Multiset.insert_eq_cons, NonemptyInterval.mem_def] at hi hj ⊢
    split_ifs at hi hj ⊢ <;> omega

end TauCeti.Examples.RepresentationTheory.Quiver.MultisegmentDual
