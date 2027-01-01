/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Analysis.SpectralSteepestDescent.Descent
public import Mathlib.Basic.Real.Basic
import TauCeti.Dynamics.FixedPoints.Topology
import TauCeti.Order.Iterate
import TauCeti.Analysis.InnerProductSpace.UnitarilyInvariantSeminorm.Nuclear.Basic
import TauCeti.Analysis.InnerProductSpace.Polar.FunctionOfModulus
import TauCeti.Analysis.InnerProductSpace.Polar.Norm
import TauCeti.Analysis.InnerProductSpace.Polar.Frobenius
import TauCeti.Analysis.InnerProductSpace.UnitarilyInvariantSeminorm.Frobenius.Trace
import TauCeti.Analysis.InnerProductSpace.Symmetric.Projection
import TauCeti.Analysis.Calculus.MeanValue.DescentDirection
import TauCeti.Analysis.InnerProductSpace.FunctionalCalculusComparison
import TauCeti.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Subalgebra
import TauCeti.Analysis.Normed.Operator.Extend
import TauCeti.Analysis.Calculus.MeanValue
import TauCeti.Analysis.InnerProductSpace.Trace.Free
import TauCeti.Analysis.InnerProductSpace.Trace.Projection
import TauCeti.Algebra.Order.BigOperators.Majorization.AddSingle
import TauCeti.Analysis.InnerProductSpace.RangeProjection
import TauCeti.Analysis.InnerProductSpace.Adjoint
import TauCeti.Data.Finsupp.Antitone
import TauCeti.Data.Finsupp.Card
import TauCeti.LinearAlgebra.Eigenspace.Comp
import TauCeti.Analysis.InnerProductSpace.HilbertBasis.Basic
import TauCeti.Data.Fin.Tuple.Sort
import TauCeti.Analysis.InnerProductSpace.CourantFischer.Basic
import TauCeti.Analysis.InnerProductSpace.Orthonormal.Coordinates
import TauCeti.LinearAlgebra.Complex.Realification.Index
import TauCeti.Analysis.InnerProductSpace.Projection.Basic
import TauCeti.Analysis.InnerProductSpace.Positive.Basic
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.RealAlgebra
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.FiniteDimensional
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.LinearAlgebra.Dimension.Submodule
import TauCeti.LinearAlgebra.Eigenspace.Anticommute
import TauCeti.LinearAlgebra.BilinearForm.Dual.Basis
import TauCeti.Algebra.Star.PartialIsometry
import TauCeti.LinearAlgebra.Trace.Basic

/-!
# Checks for spectral steepest descent

For a linear map `G : E →ₗ[ℝ] F`, the linear function `Z ↦ ⟪G, Z⟫ = LinearMap.traceInner G Z`
on `E →L[ℝ] F` has
gradient `G` for the trace pairing at every point. Its derivative is constant, so the Lipschitz
hypothesis of the descent bounds holds with `L = 0`.

* The norm of its derivative is `‖G‖₁`, as `TauCeti.norm_fderiv_eq_nuclear` predicts.
* Along the polar factor it decreases by exactly `η ‖G‖₁`, so the bound of
  `TauCeti.spectral_descent_polarFactor` with `L = 0` is an equality.
-/

public section

open TauCeti TauCeti.UnitarilyInvariantSeminorm

variable {E F : Type*}
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]

/-- The derivative of `Z ↦ ⟪G, Z⟫` has norm `‖G‖₁` at every point. -/
example (G : E →ₗ[ℝ] F) (W : E →L[ℝ] F) :
    ‖fderiv ℝ (fun Z : E →L[ℝ] F ↦ LinearMap.traceInner G (Z : E →ₗ[ℝ] F)) W‖ =
      nuclear ℝ E F G := by
  let ℓ : (E →L[ℝ] F) →ₗ[ℝ] ℝ := LinearMap.trace ℝ E ∘ₗ
    LinearMap.llcomp ℝ E F E (LinearMap.adjoint G) ∘ₗ ContinuousLinearMap.coeLM ℝ
  have h : (fun Z : E →L[ℝ] F ↦ LinearMap.traceInner G (Z : E →ₗ[ℝ] F)) =
      LinearMap.toContinuousLinearMap ℓ := by
    ext Z
    simp [ℓ, LinearMap.traceInner_def, LinearMap.llcomp_apply']
  exact norm_fderiv_eq_nuclear fun Z ↦ by rw [h, ContinuousLinearMap.fderiv, ← h]

/-- A step of size `η` along the polar factor decreases `Z ↦ ⟪G, Z⟫` by exactly `η ‖G‖₁`. -/
example (G : E →ₗ[ℝ] F) (W : E →L[ℝ] F) (η : ℝ) :
    LinearMap.traceInner G
        ((W - η • LinearMap.toContinuousLinearMap G.polarFactor : E →L[ℝ] F) : E →ₗ[ℝ] F) =
      LinearMap.traceInner G (W : E →ₗ[ℝ] F) - η * nuclear ℝ E F G := by
  simpa using G.traceInner_smul_right G.polarFactor η
