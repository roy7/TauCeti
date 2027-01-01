/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Probability.RandomizedSmoothing.Basic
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
# Checks for Gaussian smoothing

A constant strictly between zero and one stays in the interior, a singleton indicator
smooths to zero in positive dimension despite being nonzero at the origin, and on a trivial
space smoothing evaluates the function at its unique point.
-/

public section

noncomputable section

open MeasureTheory ProbabilityTheory Set
open TauCeti.Probability TauCeti.Probability.RandomizedSmoothing

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

example (σ : ℝ) (x : E) : smooth σ (fun _ : E => (1 / 2 : ℝ)) x ∈ Ioo 0 1 := by
  rw [smooth_const]
  constructor <;> norm_num

example [Nontrivial E] {σ : ℝ} (hσ : σ ≠ 0) :
    ({0} : Set E).indicator (fun _ => (1 : ℝ)) 0 = 1 ∧
      ∀ x, smooth σ (({0} : Set E).indicator (fun _ => (1 : ℝ))) x = 0 := by
  have hz : ∀ᵐ z ∂stdGaussian E, z ∉ ({0} : Set E) :=
    (stdGaussian_absolutelyContinuous_volume (E := E)).ae_le
      ((countable_singleton (0 : E)).ae_notMem volume)
  have hf : ({0} : Set E).indicator (fun _ => (1 : ℝ)) =ᵐ[stdGaussian E] 0 := by
    filter_upwards [hz] with z hz
    simp [hz]
  refine ⟨by simp, fun x => ?_⟩
  rw [smooth_congr_ae hf hσ x]
  exact smooth_const σ 0 x

example [Subsingleton E] (σ : ℝ) (f : E → ℝ) (x : E) : smooth σ f x = f x := by
  have h : ∀ z : E, x + σ • z = x := fun z => Subsingleton.elim _ _
  simp [smooth_def, h]

example [Subsingleton E] (σ : ℝ) (f : E → ℝ) (hf : f 0 ∈ Icc 0 1) :
    (∀ x, smooth σ f x = 0) ∨ (∀ x, smooth σ f x = 1) ∨
      (∀ x, smooth σ f x ∈ Ioo 0 1) := by
  have heq : f = fun _ => f 0 := funext fun x => congrArg f (Subsingleton.elim _ _)
  rw [heq]
  simp only [smooth_const]
  rcases eq_or_lt_of_le hf.1 with h | h
  · exact Or.inl fun _ => h.symm
  rcases eq_or_lt_of_le hf.2 with h' | h'
  · exact Or.inr (Or.inl fun _ => h')
  · exact Or.inr (Or.inr fun _ => ⟨h, h'⟩)
