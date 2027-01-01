/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Analysis.BoundedVariation.Weighted.HalfSpace
public import TauCeti.Analysis.BoundedVariation.Weighted.Translation
public import TauCeti.Probability.Distributions.Gaussian.Cdf
public import TauCeti.Probability.Distributions.Gaussian.OrthogonalSplitting
import TauCeti.Analysis.InnerProductSpace.HalfSpace
import TauCeti.Analysis.BoundedVariation.Weighted.GaussGreen
import TauCeti.Analysis.BoundedVariation.Weighted.Gaussian.Basic
public import TauCeti.Analysis.BoundedVariation.Weighted.Basic
public import TauCeti.Analysis.BoundedVariation.ReducedBoundary.Basic
public import Mathlib.Probability.Distributions.Gaussian.Multivariate
public import Mathlib.Geometry.Euclidean.Volume.Measure
public import Mathlib.Probability.CDF
import Mathlib.Analysis.Normed.Algebra.GelfandRadius
import TauCeti.Analysis.BoundedVariation.Weighted.VariationMeasure
import TauCeti.Probability.Distributions.Gaussian.Projection
import TauCeti.Probability.Distributions.Chi.Gaussian
import TauCeti.Probability.Distributions.Gamma.Sqrt
import TauCeti.Probability.Distributions.Affine
import TauCeti.MeasureTheory.Group.Convolution.Translation
import TauCeti.Probability.Distributions.Gaussian.Quantile
import TauCeti.Probability.Distributions.Gaussian.Smooth
import TauCeti.Analysis.BoundedVariation.DeGiorgi
import TauCeti.Analysis.BoundedVariation.BlowUp
import TauCeti.Analysis.BoundedVariation.DensityEstimates
import TauCeti.Analysis.BoundedVariation.CutByBall.Basic
import TauCeti.Analysis.BoundedVariation.Hyperplane
import TauCeti.MeasureTheory.OuterMeasure.Basic
import TauCeti.Probability.Distributions.Gaussian.Density
import TauCeti.Probability.Distributions.Gaussian.Pi
import TauCeti.Probability.Distributions.Gaussian.ChiSquared
import TauCeti.Probability.Distributions.Dirac
import TauCeti.Probability.Distributions.Gamma.Cdf
import TauCeti.Probability.Distributions.Gamma.CharFun
import TauCeti.Probability.Distributions.Gamma.Measurability
import TauCeti.Probability.Moments.Pi
import TauCeti.Probability.Distributions.Gaussian.Transforms
import TauCeti.MeasureTheory.Measure.ContentOfOpens
import TauCeti.MeasureTheory.Measure.PiWithDensity
import TauCeti.MeasureTheory.Integral.Pi
import TauCeti.Probability.Distributions.Gamma.Basic
import TauCeti.Probability.Moments.ComplexMGF
import TauCeti.Probability.Distributions.Gamma.PDF
import TauCeti.Probability.Distributions.Gaussian.Multivariate
import TauCeti.Probability.Moments.CenteredCovariance
import TauCeti.MeasureTheory.Group.Convolution.LIntegral
import TauCeti.MeasureTheory.Covering.Besicovitch
import TauCeti.Analysis.Distribution.TestFunction.LineDeriv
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
import TauCeti.Analysis.InnerProductSpace.Laplacian.Basic
import TauCeti.Analysis.Calculus.LineDeriv.Basic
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
import TauCeti.Analysis.Calculus.FDeriv.Smul
import TauCeti.Geometry.Euclidean.Volume.Measure
import TauCeti.MeasureTheory.Measure.Hausdorff
import TauCeti.MeasureTheory.Constructions.Pi
import TauCeti.Data.Finset.SubtypeNe
import TauCeti.Analysis.InnerProductSpace.Orthonormal.Coordinates
import TauCeti.LinearAlgebra.Complex.Realification.Index
import TauCeti.MeasureTheory.Function.Monotone
import TauCeti.MeasureTheory.Measure.OpenPos
import TauCeti.MeasureTheory.Measure.Lebesgue.Basic
import TauCeti.Order.Interval.Set.UnorderedInterval
import TauCeti.Probability.Cdf
import TauCeti.MeasureTheory.Measure.Support
import TauCeti.Topology.Algebra.Support
import TauCeti.Analysis.InnerProductSpace.Projection.Basic
import TauCeti.Analysis.InnerProductSpace.Positive.Basic
import TauCeti.Analysis.InnerProductSpace.CompleteSquare
import TauCeti.Analysis.Normed.Lp.PiLp.Basic
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.LinearAlgebra.Dimension.Submodule
import TauCeti.LinearAlgebra.Eigenspace.Anticommute
import TauCeti.LinearAlgebra.BilinearForm.Dual.Basis
import TauCeti.LinearAlgebra.Pi.Map
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.LinearAlgebra.Quotient.Prod
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Checks: the weighted Gauss–Green formula for the Gaussian weight

Let `E` be a finite-dimensional real inner product space of dimension `n ≥ 2`, with standard
Gaussian measure `γ`, Gaussian weight `W` (so `γ = e^{−W} · volume`), `φ = gaussianPDFReal 0 1`
and `Φ = cdf (gaussianReal 0 1)`.

* **Half-spaces.** For a unit vector `ν` and `U = {x | ⟪x, ν⟫ < s}`, the translate `U + t ν` is
  `{x | ⟪x, ν⟫ < s + t}`, so `γ(U + t ν) = Φ(s + t)`, whose derivative at `t = 0` is `φ(s)`.
  By the translation formula `TauCeti.hasDerivAt_measureReal_stdGaussian_smul_vadd`, the flux
  `∫_{∂*U} ⟨ν, ν_U⟩ e^{−W} dHⁿ⁻¹` of `ν` through the reduced boundary is therefore `φ(s)`; it is
  positive, so the normal `ν_U` of the formula points out of `U` (an inner normal would give
  `−φ(s)`).
* **The whole space.** `E` has empty reduced boundary (its perimeter in every ball is zero). For
  the bounded constant field `w`, whose Gaussian divergence is `−⟨x, w⟩`, the bounded-field
  formula `TauCeti.integral_weightedDivergence_eq_integral_reducedBoundary_of_bounded` therefore
  gives `∫ ⟨x, w⟩ dγ = 0`, matching the vanishing mean of `γ`
  (`ProbabilityTheory.integral_strongDual_stdGaussian`).

The formulas need dimension `n ≥ 2`, so the case of the line is not covered here.
-/

public section

noncomputable section

open MeasureTheory ProbabilityTheory Set Module TauCeti TauCeti.Probability TauCeti.MeasureTheory
open scoped ENNReal RealInnerProductSpace Pointwise

namespace TauCeti.Examples.GaussianGaussGreen

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- The standard Gaussian measure of the translated half-space is `Φ(s + t)`. -/
theorem measureReal_stdGaussian_smul_vadd_setOf_inner_lt {ν : E} (hν : ‖ν‖ = 1) (s t : ℝ) :
    (stdGaussian E).real ((t • ν) +ᵥ {x : E | ⟪x, ν⟫ < s}) = cdf (gaussianReal 0 1) (s + t) := by
  simp [vadd_setOf_inner_lt, real_inner_smul_left, hν, measureReal_stdGaussian_setOf_inner_lt hν]

/-- For a unit vector `ν`, `t ↦ γ((t • ν) +ᵥ {x | ⟪x, ν⟫ < s})` has derivative `φ(s)` at `0`. -/
theorem hasDerivAt_measureReal_stdGaussian_smul_vadd_setOf_inner_lt {ν : E} (hν : ‖ν‖ = 1)
    (s : ℝ) :
    HasDerivAt (fun t : ℝ => (stdGaussian E).real ((t • ν) +ᵥ {x : E | ⟪x, ν⟫ < s}))
      (gaussianPDFReal 0 1 s) 0 := by
  simp_rw [measureReal_stdGaussian_smul_vadd_setOf_inner_lt hν]
  simpa using (hasDerivAt_cdf_gaussianReal 0 one_ne_zero (s + 0)).comp_const_add s 0

/-- **The flux through a half-space.** For `n ≥ 2` and a unit vector `ν`, the Gaussian-weighted
flux of `ν` through the reduced boundary of `{x | ⟪x, ν⟫ < s}` is `φ(s)`. -/
theorem integral_reducedBoundary_setOf_inner_lt (hn : 2 ≤ finrank ℝ E) {ν : E} (hν : ‖ν‖ = 1)
    (s : ℝ) :
    ∫ x in reducedBoundary volume ⊤ {x : E | ⟪x, ν⟫ < s},
        ⟪ν, outerNormal volume ⊤ {x : E | ⟪x, ν⟫ < s} x⟫ * Real.exp (-gaussianWeight E x)
          ∂μHE[finrank ℝ E - 1] = gaussianPDFReal 0 1 s := by
  have hs : NullMeasurableSet {x : E | ⟪x, ν⟫ < s} :=
    (measurableSet_lt (by fun_prop) measurable_const).nullMeasurableSet
  have hP : gaussianPerimeter {x : E | ⟪x, ν⟫ < s} ≠ ∞ := by
    rw [gaussianPerimeter_setOf_inner_lt hν]
    exact ENNReal.ofReal_ne_top
  exact (hasDerivAt_measureReal_stdGaussian_smul_vadd hn hs hP ν).unique
    (hasDerivAt_measureReal_stdGaussian_smul_vadd_setOf_inner_lt hν s)

/-- The flux of the outer normal direction through a half-space is positive; an inner normal
would make it `−φ(s) < 0`. -/
example (hn : 2 ≤ finrank ℝ E) {ν : E} (hν : ‖ν‖ = 1) (s : ℝ) :
    0 < ∫ x in reducedBoundary volume ⊤ {x : E | ⟪x, ν⟫ < s},
        ⟪ν, outerNormal volume ⊤ {x : E | ⟪x, ν⟫ < s} x⟫ * Real.exp (-gaussianWeight E x)
          ∂μHE[finrank ℝ E - 1] := by
  rw [integral_reducedBoundary_setOf_inner_lt hn hν]
  exact gaussianPDFReal_pos 0 1 s one_ne_zero

/-- **The whole space.** For `n ≥ 2` and every `w`, `∫ ⟨x, w⟩ e^{−W(x)} dx = 0`: the
Gauss–Green formula on `U = E` for the constant field `w`, whose Gaussian divergence is
`−⟨x, w⟩`. -/
theorem integral_inner_mul_exp_neg_gaussianWeight (hn : 2 ≤ finrank ℝ E) (w : E) :
    ∫ x, ⟪x, w⟫ * Real.exp (-gaussianWeight E x) = 0 := by
  have hWX : Integrable fun x : E =>
      fderiv ℝ (gaussianWeight E) x w * Real.exp (-gaussianWeight E x) := by
    simpa [fderiv_gaussianWeight] using integrable_inner_mul_exp_neg_gaussianWeight w
  have hP : weightedPerimeter (gaussianWeight E) ⊤ (univ : Set E) ≠ ∞ := by
    rw [← gaussianPerimeter_def, gaussianPerimeter_univ]
    exact ENNReal.zero_ne_top
  have key := integral_weightedDivergence_eq_integral_reducedBoundary_of_bounded
    (W := gaussianWeight E) (X := fun _ => w) contDiff_gaussianWeight hn
    integrable_exp_neg_gaussianWeight nullMeasurableSet_univ hP contDiff_const (C := ‖w‖)
    (C' := 0) (fun _ => le_rfl) (fun x => by simp) hWX
  -- the whole space has empty reduced boundary, so the boundary integral vanishes
  rw [reducedBoundary_univ, Measure.restrict_empty, integral_zero_measure] at key
  simpa [fderiv_gaussianWeight, integral_neg] using key

/-- The same vanishing, read as the vanishing mean of the standard Gaussian measure. -/
example (w : E) : ∫ x, ⟪x, w⟫ ∂(stdGaussian E) = 0 := by
  simpa [real_inner_comm] using integral_strongDual_stdGaussian (innerSL ℝ w)

end TauCeti.Examples.GaussianGaussGreen
