/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Probability.RandomizedSmoothing.Lipschitz
import Mathlib.Analysis.Normed.Algebra.GelfandRadius
import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Analysis.InnerProductSpace.Basic
import TauCeti.Probability.Distributions.Gaussian.ShiftInequality
import TauCeti.Probability.Distributions.Gaussian.NullSets
import TauCeti.Probability.Distributions.Gaussian.OrthogonalSplitting
import TauCeti.Probability.Distributions.Gaussian.Projection
import TauCeti.Probability.Distributions.Chi.Gaussian
import TauCeti.Probability.Distributions.Gamma.Sqrt
import TauCeti.Probability.Distributions.Affine
import TauCeti.MeasureTheory.Group.Convolution.Translation
import TauCeti.Probability.Distributions.Gaussian.Quantile
import TauCeti.Probability.Distributions.Gaussian.Smooth
import TauCeti.Probability.Distributions.Gaussian.Density
import TauCeti.Probability.Distributions.Gaussian.Pi
import TauCeti.Probability.Distributions.Gaussian.ChiSquared
import TauCeti.Probability.Distributions.Dirac
import TauCeti.Probability.Distributions.Gamma.Cdf
import TauCeti.Probability.Distributions.Gamma.CharFun
import TauCeti.Probability.Distributions.Gamma.Measurability
import TauCeti.Probability.Distributions.Gaussian.Cdf
import TauCeti.Probability.Moments.Pi
import TauCeti.Probability.Distributions.Gaussian.Transforms
import TauCeti.MeasureTheory.Measure.PiWithDensity
import TauCeti.MeasureTheory.Integral.Pi
import TauCeti.Probability.Distributions.Gamma.Basic
import TauCeti.Probability.Moments.ComplexMGF
import TauCeti.Probability.Distributions.Gamma.PDF
import TauCeti.Probability.Distributions.Gaussian.Multivariate
import TauCeti.Probability.Moments.CenteredCovariance
import TauCeti.MeasureTheory.Group.Convolution.LIntegral
import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.KyFan
import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.Adjoint
import TauCeti.Analysis.Fredholm.Adjoint
import TauCeti.Analysis.Fredholm.ClosedRange
import TauCeti.Analysis.Fredholm.Basic
import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.Compact
import TauCeti.Analysis.Normed.Operator.Compact.Finite.Rank
import TauCeti.Analysis.SpecialFunctions.Gamma.Basic
import TauCeti.Analysis.SpecialFunctions.Gamma.Reciprocal.Reflection
import TauCeti.MeasureTheory.Measure.WithDensity
import TauCeti.MeasureTheory.Measure.Real
import TauCeti.Algebra.Module.LinearMap.Index
import TauCeti.Analysis.Matrix.Sqrt
import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.EckartYoung
import TauCeti.Algebra.Order.BigOperators.Majorization.AddSingle
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.Analysis.Normed.Module.Ball.Action
import TauCeti.Analysis.InnerProductSpace.SingularValues
import TauCeti.Analysis.InnerProductSpace.RangeProjection
import TauCeti.Analysis.InnerProductSpace.Adjoint
import TauCeti.Data.Finsupp.Antitone
import TauCeti.Data.Finsupp.Card
import TauCeti.LinearAlgebra.Eigenspace.Comp
import TauCeti.Analysis.InnerProductSpace.Spectrum
import TauCeti.Analysis.InnerProductSpace.HilbertBasis.Basic
import TauCeti.Data.Fin.Tuple.Sort
import TauCeti.Analysis.InnerProductSpace.CourantFischer.Basic
import TauCeti.MeasureTheory.Constructions.Pi
import TauCeti.Data.Finset.SubtypeNe
import TauCeti.Analysis.InnerProductSpace.Orthonormal.Coordinates
import TauCeti.LinearAlgebra.Complex.Realification.Index
import TauCeti.MeasureTheory.Function.Monotone
import TauCeti.MeasureTheory.Measure.Lebesgue.Basic
import TauCeti.Order.Interval.Set.UnorderedInterval
import TauCeti.Probability.Cdf
import TauCeti.Algebra.Order.Group.Indicator
import TauCeti.MeasureTheory.Measure.Support
import TauCeti.Analysis.InnerProductSpace.Projection.Basic
import TauCeti.Analysis.InnerProductSpace.Positive.Basic
import TauCeti.Analysis.Normed.Lp.PiLp.Basic
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.LinearAlgebra.Dimension.Submodule
import TauCeti.LinearAlgebra.Eigenspace.Anticommute
import TauCeti.LinearAlgebra.Pi.Map
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.LinearAlgebra.Quotient.Prod
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Checks for the Lipschitz bounds of Gaussian smoothing

On the real line, the indicator of `(-∞, 0]` has smoothing `x ↦ Φ (-x / σ)` at noise scale
`σ > 0`, so its probit `x ↦ -x / σ` is exactly `σ⁻¹`-Lipschitz, and the smoothing has derivative
`-(σ √(2π))⁻¹` at the boundary point `0`, attaining the Lipschitz constant of the smoothing. The
constant `1 / 2` has constant probit `0`.
-/

public section

noncomputable section

open MeasureTheory ProbabilityTheory Real Set
open scoped RealInnerProductSpace
open TauCeti.Probability TauCeti.Probability.RandomizedSmoothing

namespace TauCeti.Examples.RandomizedSmoothingLipschitz

/-- On the real line, `(-∞, 0]` is the closed half-space with unit normal `1` and threshold `0`,
so the half-space lemmas apply to its indicator. -/
theorem Iic_zero_eq_setOf_inner_one_le : Iic (0 : ℝ) = {y : ℝ | ⟪y, 1⟫ ≤ 0} :=
  Set.ext fun _ => by simp

/- The indicator of `(-∞, 0]` has smoothing `Φ (-x / σ)` and probit `-x / σ`. -/
example {σ : ℝ} (hσ : 0 < σ) (x : ℝ) :
    smooth σ ((Iic 0).indicator 1) x = cdf (gaussianReal 0 1) (-x / σ) ∧
      (gaussianReal 0 1).quantile (smooth σ ((Iic 0).indicator 1) x) = -x / σ := by
  rw [Iic_zero_eq_setOf_inner_one_le, smooth_indicator_setOf_inner_le (by simp) 0 hσ.ne',
    quantile_cdf_gaussianReal 0 one_ne_zero]
  simp [abs_of_pos hσ, neg_div]

/- The probit `x ↦ -x / σ` of that smoothing is `σ⁻¹`-Lipschitz, with equality at `1` and `0`. -/
example {σ : ℝ} (hσ : 0 < σ) :
    LipschitzWith σ⁻¹.toNNReal
        (fun x => (gaussianReal 0 1).quantile (smooth σ ((Iic (0 : ℝ)).indicator 1) x)) ∧
      dist ((gaussianReal 0 1).quantile (smooth σ ((Iic (0 : ℝ)).indicator 1) 1))
        ((gaussianReal 0 1).quantile (smooth σ ((Iic (0 : ℝ)).indicator 1) 0)) =
        σ⁻¹ * dist (1 : ℝ) 0 := by
  have hp := isLeast_lipschitzWith_quantile_gaussianReal_smooth (E := ℝ) hσ.ne'
  rw [abs_of_pos hσ] at hp
  refine ⟨hp.1 _ (indicator_one_nonneg _) (indicator_one_le_one _) ?_, ?_⟩
  · rw [Iic_zero_eq_setOf_inner_one_le]
    exact smooth_indicator_setOf_inner_le_mem_Ioo (by simp) 0 hσ.ne'
  · simp only [Iic_zero_eq_setOf_inner_one_le,
      quantile_gaussianReal_smooth_indicator_setOf_inner_le (by simp : ‖(1 : ℝ)‖ = 1) 0 hσ.ne']
    simp [abs_of_pos hσ]

/- The smoothing of the indicator of `(-∞, 0]` has derivative `-(σ √(2π))⁻¹` at `0`. -/
example {σ : ℝ} (hσ : 0 < σ) :
    HasDerivAt (smooth σ ((Iic (0 : ℝ)).indicator 1)) (-(σ * √(2 * π))⁻¹) 0 := by
  have h := hasDerivAt_smooth_indicator_setOf_inner_le_smul (u := (1 : ℝ)) (by simp) 0 hσ.ne'
  simpa only [smul_eq_mul, mul_one, abs_of_pos hσ, ← Iic_zero_eq_setOf_inner_one_le] using h

/- The constant `1 / 2` has constant probit `0`. -/
example {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] (σ : ℝ) (x : E) :
    (gaussianReal 0 1).quantile (smooth σ (fun _ => (1 / 2 : ℝ)) x) = 0 := by
  rw [smooth_const, ← cdf_gaussianReal_self 0 one_ne_zero,
    quantile_cdf_gaussianReal 0 one_ne_zero]

end TauCeti.Examples.RandomizedSmoothingLipschitz
