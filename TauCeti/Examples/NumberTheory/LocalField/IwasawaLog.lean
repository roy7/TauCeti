/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import Mathlib.Topology.Algebra.Module.FiniteDimension
import TauCeti.Analysis.Normed.Algebra.Logarithm.Naturality
import TauCeti.Analysis.Normed.Algebra.Logarithm.Ultrametric
import TauCeti.Analysis.Normed.Ring.Basic
import TauCeti.NumberTheory.Padics.Complex.IwasawaLog
import TauCeti.RingTheory.RootsOfUnity.FourthAndSixth
import Mathlib.Analysis.Normed.Algebra.GelfandRadius
import Mathlib.CategoryTheory.Category.Init
import TauCeti.NumberTheory.LocalField.IwasawaLog.Decomposition
import TauCeti.NumberTheory.Padics.Measure.MahlerDuality
import TauCeti.RingTheory.Polynomial.Gauss.Norm
import TauCeti.RingTheory.PowerSeries.EvalAt
import TauCeti.NumberTheory.LocalField.Padic
import TauCeti.NumberTheory.LocalField.FractionalIdeal
import TauCeti.NumberTheory.LocalField.RealAddValuation
import TauCeti.RingTheory.PowerSeries.HasseDeriv.GaussNorm
import TauCeti.RingTheory.PowerSeries.GaussNorm
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Basic
import TauCeti.Analysis.Normed.Algebra.Logarithm.Basic
import TauCeti.Analysis.Normed.Group.NullFamily
import TauCeti.Topology.Order.OrderClosed
import TauCeti.Topology.ContinuousMap.Bounded.FiniteSupport
import TauCeti.RingTheory.Huber.Normed
import TauCeti.RingTheory.Huber.RingOfDefinition
import TauCeti.Analysis.Normed.Ring.UnitBall
import TauCeti.RingTheory.Huber.ZeroSequenceOfUnits
import TauCeti.Algebra.Ring.Submonoid
import TauCeti.Analysis.SpecialFunctions.Log.Base
import TauCeti.Analysis.Normed.Unbundled.SmoothingSeminorm
import TauCeti.Topology.Algebra.Group.FirstCountable
import TauCeti.Analysis.Normed.Ring.MulUnit
import TauCeti.RingTheory.MvPowerSeries.NormCoeff
import TauCeti.Analysis.Asymptotics.Lemmas
import TauCeti.NumberTheory.LocalField.IntegerRing.Basic
import TauCeti.RingTheory.Subring.Torsion
import TauCeti.RingTheory.AdicCompletion.Pi
import TauCeti.Algebra.Order.Floor.Div
import TauCeti.Data.Int.WithZero
import TauCeti.RingTheory.Valuation.AbsoluteValue
import TauCeti.RingTheory.DiscreteValuationRing.Basic
import TauCeti.Algebra.CharP.LocalRing
import TauCeti.Algebra.Group.Submonoid.Defs
import TauCeti.RingTheory.Valuation.Basic
import TauCeti.Topology.Algebra.Nonarchimedean.AdicTopology.Basic
import TauCeti.RingTheory.PowerSeries.Basic
import TauCeti.Topology.Algebra.TopologicallyNilpotent.Basic
import TauCeti.Algebra.Algebra.Rat
import TauCeti.RingTheory.Ideal.Maps

/-!
# Examples of the laws of the Iwasawa logarithm

If `i² = -1` in a normed extension of `ℚ_[3]`, then `1 + 3i` and `1 - 3i` are principal units
with product `10`. Their logarithm series sum to `log 10` even when the extension is incomplete.

In `ℂ_[3]`, a continuous field endomorphism sending `i` to `-i` sends the Iwasawa logarithm
of `1 + 3i` to that of `1 - 3i`. This identity only needs the action on `i`.
-/

open NormedSpace

namespace TauCeti

open IntermediateField in
example {K : Type*} [NormedField K] [NormedAlgebra ℚ_[3] K]
    {i : K} (hi : i ^ 2 = -1) :
    ‖3 * i‖ < 1 ∧ (1 + 3 * i) * (1 - 3 * i) = 10 ∧
      log (1 + 3 * i) + log (1 - 3 * i) = log 10 := by
  have h3 : ‖3 * i‖ < 1 := by
    rw [norm_mul, norm_eq_one_of_pow_eq_neg_one hi two_ne_zero, mul_one]
    simpa using (norm_natCast_eq_norm_padic (K := K) 3).trans_lt (Padic.norm_p_lt_one (p := 3))
  have hm : (1 + 3 * i) * (1 - 3 * i) = 10 := by linear_combination -9 * hi
  refine ⟨h3, hm, ?_⟩
  -- The logarithm series converge in the finite extension even if K is incomplete.
  let F := ℚ_[3]⟮i⟯
  have : FiniteDimensional ℚ_[3] F :=
    adjoin.finiteDimensional (isIntegral_of_sq_eq_neg_one hi)
  have := FiniteDimensional.completeSpace ℚ_[3] F
  have := IsUltrametricDist.of_normedAlgebra ℚ_[3] (L := F)
  let j := AdjoinSimple.gen ℚ_[3] i
  have hj : F.val j = i := by simp [j]
  have hv : Isometry F.val := by rw [coe_val]; exact isometry_subtypeVal
  have hj₃ : ‖(3 : F) * j‖ < 1 := by
    rw [← hv.norm_map_of_map_zero (map_zero F.val), map_mul, map_ofNat, hj]
    exact h3
  have hx : ‖1 + 3 * j - 1‖ < 1 := by simpa using hj₃
  have hy : ‖1 - 3 * j - 1‖ < 1 := by simpa [sub_eq_add_neg] using hj₃
  have hlog {x : F} (h : ‖x - 1‖ < 1) : F.val (log x) = log (F.val x) :=
    map_log_of_summable F.val hv.continuous
      (logSeries_summable_of_norm_lt_one ℚ_[3] F h)
  have h := congrArg F.val (log_mul_of_norm_sub_one_lt_one hx hy).symm
  rw [map_add, hlog hx, hlog hy, hlog (norm_mul_sub_one_lt le_rfl hx hy)] at h
  simpa only [map_add, map_sub, map_mul, map_one, map_ofNat, hj, hm] using h

example {G : Type*} [FunLike G ℂ_[3] ℂ_[3]] [RingHomClass G ℂ_[3] ℂ_[3]]
    (σ : G) (hσ : Continuous σ) {i : ℂ_[3]} (hi : σ i = -i) :
    σ (localIwasawaLog 3 ℂ_[3] (1 + 3 * i)) = localIwasawaLog 3 ℂ_[3] (1 - 3 * i) := by
  rw [← localIwasawaLog_map_of_continuous 3 σ hσ]
  simp [hi, map_ofNat, sub_eq_add_neg]

end TauCeti
