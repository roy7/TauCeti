/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Probability.RandomizedSmoothing.Sharpness
import Mathlib.Analysis.Normed.Algebra.GelfandRadius
import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Basic.Real.Basic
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
import TauCeti.Analysis.InnerProductSpace.PiL2
import TauCeti.Analysis.Normed.Lp.MeasurableSpace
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
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.LinearAlgebra.Dimension.Submodule
import TauCeti.LinearAlgebra.Eigenspace.Anticommute
import TauCeti.LinearAlgebra.Pi.Map
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.LinearAlgebra.Quotient.Prod
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.Algebra.BigOperators.Finset.Fiber.Basic
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Checks for the sharpness of the certified radius

For `pA = 3 / 4` and `pB = 1 / 4` two classes suffice: the slab classifier has these class
probabilities at `x`, the one-sided radius `σ Φ⁻¹ (3 / 4)` is certified, and beyond it the
second class is strictly more probable along the chosen direction. For `pA = 1 / 2` and
`pB = 1 / 4` three classes are needed, and for `pA = 2 / 5` and `pB = 1 / 10` seven, five of them
in the slab: the construction succeeds with that many classes and no classifier with one class
fewer meets the bounds.
-/

public section

noncomputable section

open MeasureTheory ProbabilityTheory Set
open TauCeti.Probability TauCeti.Probability.RandomizedSmoothing

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

/- `pA = 3 / 4`, `pB = 1 / 4`: with two classes, the radius `σ Φ⁻¹ (3 / 4)` is certified, and
every point `x + s • u` with `s > σ Φ⁻¹ (3 / 4)` prefers the second class. -/
example {σ : ℝ} (hσ : 0 < σ) (x : E) {u : E} (hu : ‖u‖ = 1) :
    ∃ C : E → Fin 2, Measurable C ∧ classProb σ C 0 x = 3 / 4 ∧ classProb σ C 1 x = 1 / 4 ∧
      SmoothCertified σ C x 0 (σ * (gaussianReal 0 1).quantile (3 / 4)) ∧
      ∀ s : ℝ, σ * (gaussianReal 0 1).quantile (3 / 4) < s →
        classProb σ C 0 (x + s • u) < classProb σ C 1 (x + s • u) := by
  obtain ⟨C, hC, hA, hB, -, hs⟩ := exists_classifier_classProb_add_smul (ι := Fin 2) hσ.ne'
    (pA := 3 / 4) (pB := 1 / 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (A := 0) (B := 1) (by decide) x hu
  have hq : (gaussianReal 0 1).quantile (1 / 4) = -(gaussianReal 0 1).quantile (3 / 4) := by
    have h := quantile_gaussianReal_one_sub 0 1 (u := 3 / 4) ⟨by norm_num, by norm_num⟩
    norm_num at h
    linarith
  refine ⟨C, hC, hA, hB,
    smoothCertified_of_lower_bound hσ.le hC ⟨by norm_num, by norm_num⟩ hA.ge, fun s hs' => ?_⟩
  rw [(hs s).1, (hs s).2, hq]
  refine strictMono_cdf_gaussianReal 0 one_ne_zero ?_
  have : (gaussianReal 0 1).quantile (3 / 4) < s / σ := by
    rw [lt_div_iff₀ hσ]
    linarith
  linarith

/- `pA = 1 / 2`, `pB = 1 / 4`: three classes suffice, with Cohen's radius exact. -/
example [Nontrivial E] {σ : ℝ} (hσ : 0 < σ) (x : E) :
    ∃ C : E → Fin 3, Measurable C ∧ classProb σ C 0 x = 1 / 2 ∧ classProb σ C 1 x = 1 / 4 ∧
      (∀ c, c ≠ 0 → classProb σ C c x ≤ 1 / 4) ∧
      IsGreatest {R | SmoothCertified σ C x 0 R}
        (σ / 2 * ((gaussianReal 0 1).quantile (1 / 2) - (gaussianReal 0 1).quantile (1 / 4))) :=
  exists_classifier_isGreatest_smoothCertified hσ (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by decide) x

/- `pA = 1 / 2`, `pB = 1 / 4`: two classes cannot meet the bounds. -/
example {σ : ℝ} (x : E) :
    ¬ ∃ C : E → Fin 2, Measurable C ∧ classProb σ C 0 x = 1 / 2 ∧
      ∀ c, c ≠ 0 → classProb σ C c x ≤ 1 / 4 := by
  rintro ⟨C, hC, hA, hB⟩
  have := two_add_ceil_le_card_of_classProb_le hC (by norm_num) hA.le hB
  norm_num at this

/- `pA = 2 / 5`, `pB = 1 / 10`: the slab has `⌈(1 - 2 / 5 - 1 / 10) / (1 / 10)⌉₊ = 5`
pieces. -/
example : ⌈(1 - 2 / 5 - 1 / 10 : ℝ) / (1 / 10)⌉₊ = 5 := by
  norm_num

/- `pA = 2 / 5`, `pB = 1 / 10`: seven classes suffice, with Cohen's radius exact. -/
example [Nontrivial E] {σ : ℝ} (hσ : 0 < σ) (x : E) :
    ∃ C : E → Fin 7, Measurable C ∧ classProb σ C 0 x = 2 / 5 ∧ classProb σ C 1 x = 1 / 10 ∧
      (∀ c, c ≠ 0 → classProb σ C c x ≤ 1 / 10) ∧
      IsGreatest {R | SmoothCertified σ C x 0 R}
        (σ / 2 * ((gaussianReal 0 1).quantile (2 / 5) - (gaussianReal 0 1).quantile (1 / 10))) :=
  exists_classifier_isGreatest_smoothCertified hσ (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by decide) x

/- `pA = 2 / 5`, `pB = 1 / 10`: six classes cannot meet the bounds. -/
example {σ : ℝ} (x : E) :
    ¬ ∃ C : E → Fin 6, Measurable C ∧ classProb σ C 0 x = 2 / 5 ∧
      ∀ c, c ≠ 0 → classProb σ C c x ≤ 1 / 10 := by
  rintro ⟨C, hC, hA, hB⟩
  have := two_add_ceil_le_card_of_classProb_le hC (by norm_num) hA.le hB
  norm_num at this
