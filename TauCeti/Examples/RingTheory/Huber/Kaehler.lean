/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.RingTheory.Huber.Kaehler.Generators
import TauCeti.RingTheory.Huber.TopologicallyFiniteType.Adic
import TauCeti.RingTheory.Huber.TensorProduct.TopologicallyFiniteType
import TauCeti.RingTheory.Huber.TensorProduct.Presentation
import TauCeti.RingTheory.Huber.TensorProduct.Quotient.Basic
import TauCeti.RingTheory.Huber.TensorProduct.Symmetry
import TauCeti.RingTheory.Huber.TensorProduct.Restricted.Basic
import TauCeti.RingTheory.Huber.TensorProduct.UniversalProperty
import TauCeti.RingTheory.Huber.NoetherianType.TopologicallyFiniteType
import TauCeti.RingTheory.Huber.NoetherianType.Quotient
import TauCeti.RingTheory.Huber.ModuleTopology.Complete
import TauCeti.RingTheory.Huber.ModuleTopology.Basic
import TauCeti.RingTheory.Huber.TopologicallyFiniteType.Complete
import TauCeti.RingTheory.Huber.TopologicallyFiniteType.Discrete
import TauCeti.RingTheory.Huber.TopologicallyFiniteType.Comp
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Complete
import TauCeti.RingTheory.Huber.ClosedSubmodule
import TauCeti.RingTheory.Huber.DenseSubmodule
import TauCeti.RingTheory.Huber.Perturbation
import TauCeti.Topology.Algebra.Module.Noetherian
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Pair.QuotientMapping
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Monomial
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.PowerBounded
import TauCeti.RingTheory.Huber.OpenMapping
import TauCeti.RingTheory.Huber.WeightedEval.Completion
import TauCeti.RingTheory.Huber.WeightedEval.Continuous
import TauCeti.RingTheory.Huber.WeightedEval.Mul
import TauCeti.Topology.UniformSpace.DiscreteUniformity
import TauCeti.Order.Filter.ZeroAndBoundedAtFilter
import TauCeti.Topology.Algebra.Nonarchimedean.Completion.Basic
import TauCeti.RingTheory.IntegralClosure.PowRelation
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
import TauCeti.Topology.Algebra.Ring.Ideal
import TauCeti.RingTheory.Localization.Away.Basic
import TauCeti.Topology.Algebra.Nonarchimedean.AdicTopology.Basic
import TauCeti.Topology.Algebra.Nonarchimedean.Basic
import TauCeti.Topology.Algebra.Ring.Subring
import TauCeti.Topology.Algebra.TopologicallyNilpotent.Basic
import TauCeti.Topology.Maps.OpenQuotient
import TauCeti.Data.Setoid.Basic
import TauCeti.RingTheory.Ideal.Maps
import TauCeti.Algebra.Module.Submodule.Pointwise

/-!
# Examples of continuous differentials

The degenerate cases of `Ωᶜ[B⁄A]`: the continuous differentials of a complete Hausdorff Huber
ring over itself vanish, and the derivation `d` kills the image of the base ring. The comparison
with Mathlib's Kähler differentials sends `d` to `d`. Over a base of noetherian type, the continuous
differentials of the restricted power series `A⟨X₁, …, Xₖ⟩` are finitely generated.

## References

* R. Huber, *Étale cohomology of rigid analytic varieties and adic spaces*, Aspects of
  Mathematics E30 (1996), §1.6, (1.6.2).
-/

open TauCeti.Huber

section Self

variable (A : Type*) [CommRing A] [UniformSpace A] [IsUniformAddGroup A] [NonarchimedeanRing A]
  [CompleteSpace A] [T0Space A] [IsHuberRing A]

-- `Ωᶜ[A⁄A] = 0`: the identity is surjective.
example : Subsingleton (ContinuousKaehlerDifferential A A) :=
  ContinuousKaehlerDifferential.subsingleton_of_surjective Function.surjective_id

end Self

section Generic

variable {A B : Type*} [CommRing A] [CommRing B] [Algebra A B] [TopologicalSpace A]
  [IsTopologicalRing A] [UniformSpace B] [IsUniformAddGroup B] [NonarchimedeanRing B]
  [CompleteSpace B] [T0Space B] [IsAdicHom (algebraMap A B)]

-- `d` is an `A`-derivation, so it kills the image of `A`.
example (a : A) : ContinuousKaehlerDifferential.D A B (algebraMap A B a) = 0 :=
  (ContinuousKaehlerDifferential.D A B).map_algebraMap a

-- The Leibniz rule for `d`, with `B` acting through either coprojection.
example (b c : B) :
    ContinuousKaehlerDifferential.D A B (b * c) =
      CompletedTensor.inr A B B b • ContinuousKaehlerDifferential.D A B c +
        CompletedTensor.inl A B B c • ContinuousKaehlerDifferential.D A B b := by
  simp [Derivation.leibniz]

-- The comparison with Kähler differentials is compatible with the two derivations.
example (b : B) :
    ContinuousKaehlerDifferential.fromKaehler A B (KaehlerDifferential.D A B b) =
      ContinuousKaehlerDifferential.D A B b := by
  simp

-- Elements of the completed diagonal ideal act by zero on `Ωᶜ[B⁄A]`.
example (x : CompletedTensor A B B) (hx : x ∈ ContinuousKaehlerDifferential.ideal A B)
    (ω : ContinuousKaehlerDifferential A B) : x • ω = 0 := by
  rw [ContinuousKaehlerDifferential.smul_eq_mulRingHom_smul,
    ContinuousKaehlerDifferential.mem_ideal_iff.mp hx, zero_smul]

end Generic

section RestrictedPowerSeries

variable (k : ℕ) (A : Type*) [CommRing A] [UniformSpace A] [IsUniformAddGroup A]
  [IsTopologicalRing A] [IsHuberRing A] [IsNoetherianType A]

-- `Ωᶜ[A⟨X₁, …, Xₖ⟩⁄A]` is a finitely generated `A⟨X₁, …, Xₖ⟩`-module; `A` need not be complete.
example :
    haveI : IsAdicHom (algebraMap A (restrictedMvPowerSeriesCompletion k A)) :=
      (isStrictlyTopologicallyFiniteType_algebraMap k).isTopologicallyFiniteType.isAdicHom
    Module.Finite (restrictedMvPowerSeriesCompletion k A)
      (ContinuousKaehlerDifferential A (restrictedMvPowerSeriesCompletion k A)) :=
  have h := (isStrictlyTopologicallyFiniteType_algebraMap (A := A) k).isTopologicallyFiniteType
  haveI : IsAdicHom (algebraMap A (restrictedMvPowerSeriesCompletion k A)) := h.isAdicHom
  haveI := IsNoetherianType.of_isTopologicallyFiniteType h
  ContinuousKaehlerDifferential.finite h

end RestrictedPowerSeries
