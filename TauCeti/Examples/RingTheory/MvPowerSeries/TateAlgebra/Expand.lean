/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import Mathlib.NumberTheory.Padics.PadicNumbers
public import TauCeti.RingTheory.Affinoid.Polyradius
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.Algebra
import Mathlib.Tactic.Positivity.Finset
import TauCeti.RingTheory.Affinoid.SpectralRadius
import TauCeti.RingTheory.Affinoid.Integral.Basic
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Expand
import TauCeti.RingTheory.Affinoid.ValueGroup
import TauCeti.RingTheory.Affinoid.PowerBounded
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Jacobson
import TauCeti.Analysis.Normed.Unbundled.RootBound
import TauCeti.RingTheory.Affinoid.Continuity
import TauCeti.RingTheory.Affinoid.FiniteQuotient
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Nullstellensatz
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Distinguished
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Subst
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Coefficients
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Module.Coefficients
import TauCeti.RingTheory.MvPolynomial.NormCoeff
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Units
import TauCeti.RingTheory.PowerSeries.Weierstrass.Quotient
import TauCeti.RingTheory.PowerSeries.Weierstrass.Basis
import TauCeti.RingTheory.PowerSeries.Weierstrass.Preparation
import TauCeti.RingTheory.PowerSeries.GaussNorm.NearOne
import TauCeti.RingTheory.PowerSeries.Weierstrass.Division
import TauCeti.RingTheory.PowerSeries.GaussNorm.Estimates
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Radius
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Module.Sum
import TauCeti.Analysis.Normed.Unbundled.SpectralNorm.Basic
import TauCeti.RingTheory.Huber.WeightedEval.Mul
import TauCeti.Order.Filter.ZeroAndBoundedAtFilter
import TauCeti.Analysis.Normed.Group.NullFamily
import TauCeti.Topology.Order.OrderClosed
import TauCeti.Topology.ContinuousMap.Bounded.FiniteSupport
import TauCeti.Algebra.Ring.Submonoid
import TauCeti.RingTheory.MvPowerSeries.Rescale
import TauCeti.Analysis.Normed.Ring.MulUnit
import TauCeti.RingTheory.MvPowerSeries.NormCoeff
import TauCeti.RingTheory.Jacobson.Ring
import TauCeti.Analysis.Asymptotics.Lemmas
import TauCeti.RingTheory.Ideal.Quotient.Radical
import TauCeti.Algebra.Polynomial.Eval.Nonarchimedean
import TauCeti.Algebra.Order.Ring.IsPowMul
import TauCeti.Algebra.Module.Torsion.Finite
import TauCeti.Algebra.Group.Submonoid.Defs
import TauCeti.Topology.Algebra.Nonarchimedean.AdicTopology.Basic
import TauCeti.RingTheory.PowerSeries.Basic
import TauCeti.RingTheory.MvPowerSeries.Substitution
import TauCeti.RingTheory.MvPowerSeries.Basic
import TauCeti.Data.Nat.ModEq
import TauCeti.Data.Finsupp.Weight
import TauCeti.Data.Finsupp.Order
import TauCeti.Data.Finsupp.MapDomain
import TauCeti.RingTheory.Ideal.Maps

/-!
# The Tate algebra at radius `√p` over `ℚ_p`

The radius `√p` is not the norm of an element of `ℚ_p`, but `‖p‖ * √p ^ 2 = 1`. So
`Y ↦ p X²` is an injective finite algebra map from the unit-radius Tate algebra `ℚ_p⟨Y⟩` to the
restricted series `ℚ_p{X/√p}`, which is generated over it by the monomials `1` and `X`.
Both this algebra and the algebra at radius `1 / √p` are strictly affinoid over `ℚ_p`.
-/

public section

open MvPowerSeries TauCeti.MvPowerSeries

variable (p : ℕ) [hp : Fact p.Prime]

/-- The radius `√p` is positive. -/
local instance : Fact (0 < √p) :=
  ⟨Real.sqrt_pos.mpr (Nat.cast_pos.mpr hp.out.pos)⟩

-- `ℚ_p{X/√p}` is finite over `ℚ_p⟨Y⟩` through an injective algebra map.
example : ∃ φ : IsRestricted.subring (R := ℚ_[p]) (fun _ : Unit ↦ (1 : ℝ)) →ₐ[ℚ_[p]]
    IsRestricted.subring (R := ℚ_[p]) (fun _ : Unit ↦ √p),
      Function.Injective φ ∧ φ.Finite := by
  refine exists_injective_finite_algHom_of_norm_mul_pow_eq_one fun _ ↦ ⟨2, two_ne_zero, p, ?_⟩
  rw [Padic.norm_p, Real.sq_sqrt (Nat.cast_nonneg p),
    inv_mul_cancel₀ (Nat.cast_ne_zero.mpr hp.out.ne_zero)]

-- The presenting map sends `Y` to `p X²`.
example :
    restrictedRescaleExpandPi (fun _ ↦ 2) (fun _ ↦ two_ne_zero)
        (fun _ : Unit ↦ Units.mk0 (p : ℚ_[p]) (Nat.cast_ne_zero.mpr hp.out.ne_zero))
        (fun _ ↦ (TauCeti.isNormMulUnit_iff_isUnit _).mpr (Units.isUnit _))
        (fun _ ↦ by
          rw [Units.val_mk0, Padic.norm_p, Real.sq_sqrt (Nat.cast_nonneg p),
            inv_mul_cancel₀ (Nat.cast_ne_zero.mpr hp.out.ne_zero)])
        (⟨X (), isRestricted_X _ ()⟩ : IsRestricted.subring (R := ℚ_[p]) fun _ : Unit ↦ 1) =
      algebraMap ℚ_[p] _ (p : ℚ_[p]) *
        (⟨X (), isRestricted_X _ ()⟩ : IsRestricted.subring (R := ℚ_[p]) fun _ : Unit ↦ √p) ^ 2 :=
  restrictedRescaleExpandPi_X _ _ _ _ _ ()

namespace TauCeti

-- The radius `√p` gives a strict affinoid algebra although it need not be a scalar norm.
example : IsAffinoidAlgebra ℚ_[p]
    (IsRestricted.subring (R := ℚ_[p]) (fun _ : Unit ↦ √p)) := by
  apply isAffinoidAlgebra_isRestricted_of_pow_eq_norm
  intro _
  refine ⟨2, by decide,
    (Units.mk0 (p : ℚ_[p]) (Nat.cast_ne_zero.mpr hp.out.ne_zero))⁻¹, ?_⟩
  simp [Padic.norm_p, Real.sq_sqrt (Nat.cast_nonneg p)]

-- The smaller radius `p^(-1/2)` is the square root of the norm of `p`.
example : IsAffinoidAlgebra ℚ_[p]
    (IsRestricted.subring (R := ℚ_[p]) (fun _ : Unit ↦ (√p)⁻¹)) := by
  let : Fact (0 < (√(p : ℝ))⁻¹) := ⟨inv_pos.mpr (Fact.out : 0 < √(p : ℝ))⟩
  apply isAffinoidAlgebra_isRestricted_of_pow_eq_norm
  intro _
  refine ⟨2, by decide, Units.mk0 (p : ℚ_[p]) (Nat.cast_ne_zero.mpr hp.out.ne_zero), ?_⟩
  simp [inv_pow, Real.sq_sqrt (Nat.cast_nonneg p), Padic.norm_p]

-- With no variables there is no value-group condition to check, for any polyradius function.
example {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K]
    (r : Fin 0 → ℝ) : IsAffinoidAlgebra K (IsRestricted.subring (R := K) r) := by
  let : ∀ i, Fact (0 < r i) := fun i ↦ Fin.elim0 i
  exact isAffinoidAlgebra_isRestricted_of_pow_eq_norm fun i ↦ Fin.elim0 i

end TauCeti
