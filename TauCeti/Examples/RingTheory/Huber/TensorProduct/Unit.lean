/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.RingTheory.Huber.TensorProduct.Unit
public import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Pair.Polydisc
public import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Adic
public import TauCeti.RingTheory.Huber.Padic.Field
import Mathlib.Combinatorics.Matroid.Init
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.PDeriv
import TauCeti.RingTheory.Huber.Padic.Basic
import TauCeti.RingTheory.Huber.TensorProduct.Finite.Algebra
import TauCeti.RingTheory.Huber.TensorProduct.UniversalProperty
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Rename
import TauCeti.RingTheory.Huber.Adic
import TauCeti.RingTheory.Huber.ClosedSubmodule
import TauCeti.RingTheory.Huber.DenseSubmodule
import TauCeti.RingTheory.Huber.Perturbation
import TauCeti.Topology.Algebra.Module.Noetherian
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Monomial
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.PowerBounded
import TauCeti.RingTheory.Huber.OpenMapping
import TauCeti.Order.Filter.ZeroAndBoundedAtFilter
import TauCeti.Topology.Algebra.Nonarchimedean.Completion.Basic
import TauCeti.RingTheory.IntegralClosure.PowRelation
import TauCeti.RingTheory.AdicCompletion.Topology
import TauCeti.RingTheory.Huber.Normed
import TauCeti.RingTheory.Huber.RingOfDefinition
import TauCeti.RingTheory.Huber.ZeroSequenceOfUnits
import TauCeti.Algebra.Ring.Submonoid
import TauCeti.Topology.Algebra.IsUniformGroup.Submodule
import TauCeti.Topology.Algebra.OpenMapping.Henkel
import TauCeti.Topology.Algebra.OpenMapping.Complete
import TauCeti.Topology.Algebra.OpenMapping.Sequence
import TauCeti.Topology.Algebra.OpenMapping.Basic
import TauCeti.Topology.Algebra.Group.Pointwise
import TauCeti.Topology.Algebra.Group.FirstCountable
import TauCeti.RingTheory.IntegralClosure.IntegrallyClosed
import TauCeti.RingTheory.AdicCompletion.Pow
import TauCeti.RingTheory.Localization.Away.Basic
import TauCeti.Topology.Algebra.Nonarchimedean.AdicTopology.Basic
import TauCeti.Topology.Algebra.Module.Finite
import TauCeti.Topology.Algebra.Nonarchimedean.Basic
import TauCeti.Topology.Algebra.Ring.Subring
import TauCeti.Topology.Algebra.TopologicallyNilpotent.Basic
import TauCeti.RingTheory.Ideal.Maps
import TauCeti.Algebra.Module.Submodule.Pointwise

/-!
# Checks for the completed tensor unit

The unit comparison over the two-adic closed disc fixes its coordinate, preserves its
specified plus ring, and has the left coprojection as its inverse. A coefficient outside
the two-adic integral elements remains outside the completed tensor plus ring.
-/

public section

open TensorProduct TauCeti.Huber

namespace TauCeti.Examples.CompletedTensorUnit

/-- *symmetry_and_unit_on_charts_unit*: the unit over the two-adic closed disc fixes `T`. -/
example :
    CompletedTensor.rightUnitor ℚ_[2] (restrictedMvPowerSeriesCompletion 1 ℚ_[2])
      (CompletedTensor.toCompletion ℚ_[2] (restrictedMvPowerSeriesCompletion 1 ℚ_[2]) ℚ_[2]
        (Pair.polydiscVar 1 ℚ_[2] 0 ⊗ₜ[ℚ_[2]] 1)) = Pair.polydiscVar 1 ℚ_[2] 0 := by
  simp

/-- *symmetry_and_unit_on_charts_unit*: both maps of the unit preserve the disc plus ring,
and their composites are the identity. -/
example :
    let P := Pair.powerBounded ℚ_[2]
    let D := P.polydisc 1
    ∃ f : Pair.Hom (D.completedTensor ℚ_[2] P) D,
      f.toRingHom = (CompletedTensor.rightUnitor ℚ_[2]
        (restrictedMvPowerSeriesCompletion 1 ℚ_[2])).toRingHom ∧
      f.comp (Pair.completedTensor.inl ℚ_[2] D P) = Pair.Hom.id D ∧
      (Pair.completedTensor.inl ℚ_[2] D P).comp f = Pair.Hom.id _ := by
  intro P D
  have h : ∀ a ∈ P.plus,
      algebraMap ℚ_[2] (restrictedMvPowerSeriesCompletion 1 ℚ_[2]) a ∈ D.plus := by
    intro a ha
    simpa only [Pair.Hom.toRingHom_weightedCompletionHom] using
      (P.weightedCompletionHom (k := 1) isWeightFamily_one_weight).map_mem_plus a ha
  exact ⟨Pair.completedTensor.rightUnitorHom P D h, by simp, by simp, by simp⟩

/-- A nonintegral two-adic scalar does not enter the completed tensor plus ring under the
inverse unit comparison. -/
example :
    let P := Pair.powerBounded ℚ_[2]
    (CompletedTensor.rightUnitor ℚ_[2] ℚ_[2]).symm (2 : ℚ_[2])⁻¹ ∉
      (P.completedTensor ℚ_[2] P).plus := by
  intro P hx
  have h := (Pair.completedTensor.rightUnitor_mem_plus P P
    (fun a ha => by simpa using ha) _).mp hx
  have hnorm : ‖(2 : ℚ_[2])⁻¹‖ ≤ 1 := by
    apply isPowerBounded_iff_norm_le_one.mp
    apply mem_powerBoundedSubring.mp
    simpa [P, Pair.powerBounded_plus] using h
  have hp := _root_.Padic.norm_p (p := 2)
  norm_num only [Nat.cast_ofNat] at hp
  rw [norm_inv, hp] at hnorm
  norm_num at hnorm

end TauCeti.Examples.CompletedTensorUnit
