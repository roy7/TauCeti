/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Probability.Distributions.Gaussian.ShiftInequality
import Mathlib.Analysis.Normed.Algebra.GelfandRadius
import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Basic.Real.Basic
import TauCeti.Probability.Distributions.Gaussian.NullSets
import TauCeti.Probability.Distributions.Gaussian.OrthogonalSplitting
import TauCeti.Probability.Distributions.Gaussian.Projection
import TauCeti.Probability.Distributions.Chi.Gaussian
import TauCeti.Probability.Distributions.Gamma.Sqrt
import TauCeti.Probability.Distributions.Affine
import TauCeti.MeasureTheory.Group.Convolution.Translation
import TauCeti.Probability.Distributions.Gaussian.Density
import TauCeti.Probability.Distributions.Gaussian.Pi
import TauCeti.Probability.Distributions.Gaussian.ChiSquared
import TauCeti.Probability.Distributions.Dirac
import TauCeti.Probability.Distributions.Gamma.Cdf
import TauCeti.Probability.Distributions.Gamma.CharFun
import TauCeti.Probability.Distributions.Gamma.Measurability
import TauCeti.Probability.Distributions.Gaussian.Cdf
import TauCeti.Probability.Moments.Pi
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
# Checks for the Gaussian shift inequality

The half-space indicator in the direction of a nonzero shift meets the lower form with equality
in both its hypothesis and its conclusion, as does the opposite half-space for the upper form,
the zero shift returns the hypothesis, and the
constant `1 / 2` at `t = 0` meets the hypothesis with equality while its conclusion
`Φ (-‖δ‖) ≤ 1 / 2` is strict for a nonzero shift.
-/

public section

noncomputable section

open MeasureTheory ProbabilityTheory Set
open scoped RealInnerProductSpace
open TauCeti.Probability

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

/- The half-space indicator in the direction of `δ` has mean `Φ t`, and its translate by `δ` has
mean `Φ (t - ‖δ‖)`: the lower form is attained. -/
example {δ : E} (hδ : δ ≠ 0) (t : ℝ) :
    ∫ z, {x : E | ⟪x, ‖δ‖⁻¹ • δ⟫ ≤ t}.indicator 1 z ∂stdGaussian E =
        cdf (gaussianReal 0 1) t ∧
      ∫ z, {x : E | ⟪x, ‖δ‖⁻¹ • δ⟫ ≤ t}.indicator 1 (z + δ) ∂stdGaussian E =
        cdf (gaussianReal 0 1) (t - ‖δ‖) :=
  integral_indicator_setOf_inner_le_and_comp_add_right hδ t

/- The opposite half-space has mean `Φ t`, and its translate by `δ` has mean `Φ (t + ‖δ‖)`: the
upper form is attained. -/
example {δ : E} (hδ : δ ≠ 0) (t : ℝ) :
    ∫ z, {x : E | -t ≤ ⟪x, ‖δ‖⁻¹ • δ⟫}.indicator 1 z ∂stdGaussian E =
        cdf (gaussianReal 0 1) t ∧
      ∫ z, {x : E | -t ≤ ⟪x, ‖δ‖⁻¹ • δ⟫}.indicator 1 (z + δ) ∂stdGaussian E =
        cdf (gaussianReal 0 1) (t + ‖δ‖) :=
  integral_indicator_setOf_le_inner_and_comp_add_right hδ t

/- The zero shift gives the hypothesis back. -/
example {g : E → ℝ} (h0 : ∀ᵐ z ∂stdGaussian E, 0 ≤ g z) (h1 : ∀ᵐ z ∂stdGaussian E, g z ≤ 1)
    {t : ℝ} (ht : cdf (gaussianReal 0 1) t ≤ ∫ z, g z ∂stdGaussian E) :
    cdf (gaussianReal 0 1) t ≤ ∫ z, g z ∂stdGaussian E := by
  simpa using cdf_gaussianReal_sub_norm_le_integral_comp_add_right h0 h1 ht 0

/- The constant `1 / 2` meets the hypothesis at `t = 0` with equality, and the conclusion
`Φ (-‖δ‖) ≤ 1 / 2` is strict for `δ ≠ 0`. -/
example {δ : E} (hδ : δ ≠ 0) :
    cdf (gaussianReal 0 1) 0 = ∫ _z, (1 / 2 : ℝ) ∂stdGaussian E ∧
      cdf (gaussianReal 0 1) (0 - ‖δ‖) ≤ ∫ _z, (fun _ : E => (1 / 2 : ℝ)) (_z + δ) ∂stdGaussian E ∧
      cdf (gaussianReal 0 1) (0 - ‖δ‖) < 1 / 2 := by
  have hΦ : cdf (gaussianReal 0 1) 0 = 1 / 2 := cdf_gaussianReal_self 0 one_ne_zero
  have heq : cdf (gaussianReal 0 1) 0 = ∫ _z, (1 / 2 : ℝ) ∂stdGaussian E := by simp [hΦ]
  refine ⟨heq, cdf_gaussianReal_sub_norm_le_integral_comp_add_right
    (.of_forall fun _ => by norm_num) (.of_forall fun _ => by norm_num) heq.le δ, ?_⟩
  rw [← hΦ]
  exact strictMono_cdf_gaussianReal 0 one_ne_zero (by simpa using norm_pos_iff.2 hδ)
