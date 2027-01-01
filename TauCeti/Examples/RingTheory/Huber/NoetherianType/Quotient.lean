/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.RingTheory.Huber.Adic
import TauCeti.RingTheory.Huber.NoetherianType.Quotient
import TauCeti.RingTheory.Huber.Padic.Basic
import TauCeti.RingTheory.Huber.Padic.TateAlgebra
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.Algebra
import TauCeti.RingTheory.Huber.Restricted.Gauss.Norm
import TauCeti.RingTheory.Huber.Restricted.OneVariable
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Groebner
import TauCeti.RingTheory.PowerSeries.Weierstrass.Ideal
import TauCeti.RingTheory.PowerSeries.Weierstrass.Preparation
import TauCeti.RingTheory.PowerSeries.GaussNorm.NearOne
import TauCeti.RingTheory.PowerSeries.Weierstrass.Division
import TauCeti.RingTheory.PowerSeries.GaussNorm.Estimates
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Radius
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Module.Sum
import TauCeti.RingTheory.Huber.ModuleTopology.Complete
import TauCeti.RingTheory.Huber.ModuleTopology.Basic
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Complete
import TauCeti.RingTheory.Huber.ClosedSubmodule
import TauCeti.RingTheory.Huber.DenseSubmodule
import TauCeti.RingTheory.Huber.Perturbation
import TauCeti.Topology.Algebra.Module.Noetherian
import TauCeti.RingTheory.Huber.OpenMapping
import TauCeti.Topology.UniformSpace.DiscreteUniformity
import TauCeti.Order.Filter.ZeroAndBoundedAtFilter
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
import TauCeti.RingTheory.MvPowerSeries.Rescale
import TauCeti.Analysis.Normed.Ring.MulUnit
import TauCeti.RingTheory.MvPowerSeries.NormCoeff
import TauCeti.Analysis.Asymptotics.Lemmas
import TauCeti.Topology.Algebra.Ring.Ideal
import TauCeti.RingTheory.AdicCompletion.Pow
import TauCeti.Algebra.Group.Submonoid.Defs
import TauCeti.Topology.Algebra.Nonarchimedean.AdicTopology.Basic
import TauCeti.RingTheory.PowerSeries.Basic
import TauCeti.RingTheory.MvPowerSeries.Rename
import TauCeti.RingTheory.MvPowerSeries.Basic
import TauCeti.Topology.Algebra.Nonarchimedean.Basic
import TauCeti.Topology.Algebra.TopologicallyNilpotent.Basic
import TauCeti.RingTheory.Ideal.Maps

/-!
# Examples: ideals and quotients of Huber rings of noetherian type

Both alternatives of noetherian type are exercised. In the strongly noetherian Tate ring
`ℚ_p⟨T₁, …, Tₙ⟩` every ideal is closed and every quotient is of noetherian type. The ring `ℤ_[p]`
is not Tate, but it is its own noetherian ring of definition, so every quotient of `ℤ_[p]` is of
noetherian type through the image of that ring of definition.

Finally, the Hausdorff hypothesis of `TauCeti.Huber.IsNoetherianType.isClosed_ideal` cannot be
dropped: with the indiscrete topology every Cauchy filter on `ℤ` converges, but the zero ideal is
not closed.

## References

* R. Huber, *A generalization of formal schemes and rigid analytic varieties*, Lemma 2.3(ii).
-/

open TauCeti.Huber

variable (p : ℕ) [Fact p.Prime] (n : ℕ)

/-- In `ℚ_p⟨T₁, …, Tₙ⟩` every ideal is closed. -/
example (J : Ideal (MvPowerSeries.IsRestricted.subring (R := ℚ_[p]) fun _ : Fin n ↦ (1 : ℝ))) :
    IsClosed (J : Set (MvPowerSeries.IsRestricted.subring (R := ℚ_[p]) fun _ : Fin n ↦ (1 : ℝ))) :=
  IsNoetherianType.isClosed_ideal J

/-- Every quotient of `ℚ_p⟨T₁, …, Tₙ⟩` is Hausdorff and of noetherian type. -/
example (J : Ideal (MvPowerSeries.IsRestricted.subring (R := ℚ_[p]) fun _ : Fin n ↦ (1 : ℝ))) :
    T2Space ((MvPowerSeries.IsRestricted.subring (R := ℚ_[p]) fun _ : Fin n ↦ (1 : ℝ)) ⧸ J) ∧
      IsNoetherianType
        ((MvPowerSeries.IsRestricted.subring (R := ℚ_[p]) fun _ : Fin n ↦ (1 : ℝ)) ⧸ J) :=
  ⟨inferInstance, inferInstance⟩

/-- Every quotient of `ℤ_[p]` is of noetherian type, although `ℤ_[p]` is not a Tate ring: the
pair of definition `(ℤ_[p], (p))` has a noetherian ring of definition. -/
example (J : Ideal ℤ_[p]) : IsNoetherianType (ℤ_[p] ⧸ J) := by
  have hfg : (IsLocalRing.maximalIdeal ℤ_[p]).FG := by
    rw [PadicInt.maximalIdeal_eq_span_p]
    exact Submodule.fg_span_singleton _
  have : IsNoetherianType ℤ_[p] :=
    .of_pairOfDefinition (.adic _ PadicInt.isAdic_maximalIdeal hfg) <| by
      rw [PairOfDefinition.adic_ringOfDefinition]
      exact isNoetherianRing_of_ringEquiv _ Subring.topEquiv.symm
  infer_instance

/-- With the indiscrete topology on `ℤ`, the zero ideal is not closed. -/
example :
    letI : TopologicalSpace ℤ := ⊤
    ¬ IsClosed ((⊥ : Ideal ℤ) : Set ℤ) := by
  let : TopologicalSpace ℤ := ⊤
  intro h
  have h1 := isClosed_iff_nhds.mp h 1 fun U hU ↦ by
    rw [_root_.nhds_top, Filter.mem_top] at hU
    exact ⟨0, by simp [hU]⟩
  simp at h1
