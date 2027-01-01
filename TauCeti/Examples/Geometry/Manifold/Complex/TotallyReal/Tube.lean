/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Geometry.Manifold.Complex.AlmostComplexStructure
public import TauCeti.Geometry.Manifold.Complex.TotallyReal.Tube
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Euclidean
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Combinatorics.Matroid.Init
import TauCeti.Geometry.Symplectic.Lagrangian.TotallyReal
import TauCeti.Geometry.Symplectic.Lagrangian.Opens
import TauCeti.Geometry.Symplectic.Lagrangian.Prod
import TauCeti.Geometry.Manifold.MFDeriv.Graph
import TauCeti.Geometry.Symplectic.Lagrangian.Rescale
import TauCeti.Geometry.Manifold.SmoothEmbedding.Diffeomorph
import TauCeti.Geometry.Symplectic.Lagrangian.Constructions
import TauCeti.Geometry.Manifold.Orientation.TopForm.Pullback
import TauCeti.Geometry.Manifold.TwoForm.Closed
import TauCeti.Geometry.Manifold.TwoForm.Pullback
import TauCeti.Geometry.Symplectic.Liouville.Linear.Basic
import TauCeti.Geometry.Manifold.DifferentialForm.Pullback.LocalDiffeomorph
import TauCeti.Geometry.Manifold.TubularNeighborhood.Riemannian.Coordinates
import TauCeti.Geometry.Manifold.TubularNeighborhood.Riemannian.Differential
import TauCeti.Geometry.Manifold.TubularNeighborhood.Riemannian.Regularity
import TauCeti.Geometry.Manifold.SmoothEmbedding.NormalSpace.VectorBundle.Riemannian
import TauCeti.Geometry.Manifold.SmoothEmbedding.NormalSpace.Representative
import TauCeti.Geometry.Manifold.SmoothEmbedding.NormalSpace.VectorBundle.Representative
import TauCeti.Geometry.Manifold.SmoothEmbedding.NormalSpace.VectorBundle.Quotient
import TauCeti.Geometry.Manifold.SmoothEmbedding.NormalSpace.Trivialization
import TauCeti.Analysis.Calculus.QuotientRange
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Section
import TauCeti.Topology.MetricSpace.InjectiveNeighborhood
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Neighborhood
import TauCeti.Topology.VectorBundle.Radius
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Radial
import TauCeti.LinearAlgebra.Density.Orientation
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Existence
import TauCeti.Topology.FiberBundle.Countable
import TauCeti.Topology.FiberBundle.LocallyCompact
import TauCeti.Geometry.Manifold.DifferentialForm.Squared
import TauCeti.Geometry.Manifold.DifferentialForm.Naturality
import TauCeti.Geometry.Manifold.DifferentialForm.Wedge.Smooth.Bundle
import TauCeti.Geometry.Manifold.DifferentialForm.Continuity
import TauCeti.Geometry.Manifold.VectorBundle.ContinuousAlternatingMap
import TauCeti.Geometry.Manifold.DifferentialForm.Support
import TauCeti.Analysis.Calculus.DifferentialForm.Regularity
import TauCeti.Analysis.Calculus.ContDiff.ContinuousAlternatingMap
import TauCeti.Analysis.Calculus.ContDiff.ContinuousMultilinearMap
import TauCeti.Analysis.Calculus.ContDiff.LinearIsometry
import TauCeti.Geometry.Manifold.DifferentialForm.Chart
import TauCeti.Analysis.Calculus.DifferentialForm.Const
import TauCeti.Analysis.Calculus.DifferentialForm.Pullback.Basic
import TauCeti.Analysis.Calculus.DifferentialForm.Basic
import TauCeti.Topology.VectorBundle.ContinuousAlternatingMap
import TauCeti.Analysis.Normed.Module.Alternating.Wedge
import TauCeti.Analysis.Normed.Module.Alternating.Curry
import TauCeti.Topology.Algebra.Module.Alternating.Wedge.Assoc
import TauCeti.Topology.Algebra.Module.Alternating.Basic
import TauCeti.LinearAlgebra.Eigenspace.ComplexStructure
import TauCeti.Geometry.Manifold.VectorBundle.Section.Coordinates
import TauCeti.Geometry.Manifold.LocalDiffeomorph.RestrictScalars
import TauCeti.Geometry.Manifold.SmoothEmbedding.NormalSpace.Basic
import TauCeti.Analysis.Calculus.ContDiff.FTaylorSeries
import TauCeti.Analysis.Calculus.UniformLimitsDeriv
import TauCeti.Topology.MetricSpace.ContinuousRadius
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.VectorSpace
import TauCeti.Geometry.Manifold.Boundary.Basic
import TauCeti.Geometry.Symplectic.ExistsCompatible
import TauCeti.Geometry.Symplectic.Finrank
import TauCeti.LinearAlgebra.TotallyReal.Finrank
import TauCeti.Algebra.Module.LinearMap.Basic
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Reparametrization
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Smoothness
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Spray
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Regularity
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Riesz
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.AlongCurve.Regularity
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.AlongCurve.Metric
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Metric.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Geodesic.Regularity
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.AlongCurve.Chart
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.AlongCurve.Pullback
import TauCeti.Geometry.Manifold.VectorBundle.SectionAlongCurve.Tangent
import TauCeti.Geometry.Manifold.VectorBundle.SectionAlongCurve.Basic
import TauCeti.Geometry.Manifold.VectorBundle.SectionAlongMap.Tangent
import TauCeti.Geometry.Manifold.VectorBundle.TotalSpace.MFDeriv
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Coordinate.Change
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Regularity
import TauCeti.Geometry.Manifold.IntegralCurve.Extension
import TauCeti.Analysis.ODE.UniformTime
import TauCeti.Geometry.Manifold.ContMDiff.MFDeriv
import TauCeti.Geometry.Manifold.MFDeriv.Opens
import TauCeti.Analysis.Normed.Operator.QuotientRange
import TauCeti.LinearAlgebra.Eigenspace.TensorProduct.Basic
import TauCeti.Analysis.InnerProductSpace.SingularValues
import TauCeti.Analysis.InnerProductSpace.RangeProjection
import TauCeti.Analysis.InnerProductSpace.Adjoint
import TauCeti.Data.Finsupp.Antitone
import TauCeti.Data.Finsupp.Card
import TauCeti.LinearAlgebra.Eigenspace.Comp
import TauCeti.Analysis.InnerProductSpace.CourantFischer.Basic
import TauCeti.Analysis.Normed.Operator.LinearIsometry
import TauCeti.Topology.Algebra.SeparationQuotient.Basic
import TauCeti.Analysis.InnerProductSpace.Orthonormal.Coordinates
import TauCeti.LinearAlgebra.Complex.Realification.Index
import TauCeti.Analysis.Complex.Euclidean.Matrix
import TauCeti.LinearAlgebra.Orientation.Basic
import TauCeti.Topology.Homeomorph.Semiconj
import TauCeti.Geometry.Manifold.Immersion.LocalDiffeomorph
import TauCeti.Geometry.Manifold.Immersion.Differential
import TauCeti.Geometry.Manifold.IntegralCurve.Regularity
import TauCeti.Geometry.Manifold.IntegralCurve.Basic
import TauCeti.Topology.FiberBundle.Separation
import TauCeti.Geometry.Manifold.VectorBundle.Pullback
import TauCeti.Geometry.Manifold.MFDeriv.ContinuousLinearMap
import TauCeti.Topology.FiberBundle.Pullback.Atlas
import TauCeti.Analysis.Normed.Module.Seminorm.Comparison
import TauCeti.Geometry.Manifold.VectorField.LieBracket
import TauCeti.Geometry.Manifold.VectorField.Regularity
import TauCeti.Geometry.Manifold.MFDeriv.Constancy
import TauCeti.Geometry.Manifold.MFDeriv.Prod
import TauCeti.Geometry.Manifold.LocalDiffeomorph.OpenSubset
import TauCeti.Geometry.Manifold.VectorBundle.LocalFrame
import TauCeti.Topology.PartialHomeomorph.Basic
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Injective
import TauCeti.Geometry.Manifold.Diffeomorph.OpenSubset
import TauCeti.Geometry.Manifold.Diffeomorph.Basic
import TauCeti.Analysis.Calculus.FDeriv.Equiv
import TauCeti.Topology.Algebra.Module.Alternating.TopDegree
import TauCeti.Topology.Algebra.Module.Equiv.Pi
import TauCeti.Analysis.Normed.Module.Complexification
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Composition
import TauCeti.Geometry.Manifold.ContMDiff.Defs
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import TauCeti.Topology.VectorBundle.Trivialization
import TauCeti.Topology.VectorBundle.Smul
import TauCeti.Geometry.Manifold.MFDeriv.NormedSpace
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Preferred
import TauCeti.Geometry.Manifold.ContMDiff.RestrictScalars
import TauCeti.Geometry.Manifold.ModelWithCorners.RestrictScalars.Chart
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Geometry.Manifold.Immersion.Basic
import TauCeti.Geometry.Manifold.ContMDiff.Atlas
import TauCeti.Geometry.Manifold.ContMDiff.Subtype
import TauCeti.LinearAlgebra.Complex.Determinant
import TauCeti.Analysis.Calculus.FDeriv.Submodule
import TauCeti.Analysis.Calculus.FDeriv.ContinuousLinearMap
import TauCeti.Analysis.Calculus.InverseFunctionTheorem
import TauCeti.Analysis.Calculus.ContinuousLinearMapInverse
import TauCeti.Analysis.Normed.Module.ContinuousInverse
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.LeftInverse
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Invertible
import TauCeti.Topology.Algebra.Module.Equiv.SMul
import TauCeti.LinearAlgebra.Basis.Exact
import TauCeti.Topology.IsLocalHomeomorph.Basic
import TauCeti.Topology.SeparatedMap
import TauCeti.LinearAlgebra.Dimension.Submodule
import TauCeti.LinearAlgebra.Eigenspace.Anticommute
import TauCeti.LinearAlgebra.BilinearForm.Dual.Basis
import TauCeti.LinearAlgebra.BilinearForm.Orthogonal
import TauCeti.LinearAlgebra.SymplecticGroup
import TauCeti.LinearAlgebra.Matrix.IdealEntries
import TauCeti.LinearAlgebra.Submodule.Compl
import TauCeti.LinearAlgebra.Basis.Semilinear
import TauCeti.LinearAlgebra.Pi.Map
import TauCeti.LinearAlgebra.Prod
import TauCeti.Topology.Algebra.Module.Quotient
import TauCeti.Topology.Algebra.Group.Quotient.Basic
import TauCeti.Topology.Algebra.GroupAction.Quotient
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Discrete
import TauCeti.Data.Setoid.Basic
import TauCeti.LinearAlgebra.LinearEquiv.Basic
import TauCeti.Algebra.Module.Equiv.Basic
import TauCeti.Data.Fin.SuccAbove
import TauCeti.Algebra.Group.Equiv.Pi
import TauCeti.Data.Finset.Pi
import TauCeti.Logic.Function.Extend
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.Logic.Equiv.Pi
import TauCeti.LinearAlgebra.Determinant.Prod
import TauCeti.LinearAlgebra.BilinearMap.Multilinear
import TauCeti.Algebra.Ring.Units
import TauCeti.Data.Nat.Factorial.Basic
import TauCeti.Data.Fin.Basic
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Regression examples: the `J`-normal tube of the real line in `ℂ`

For the inclusion of the real line into `ℂ`, with multiplication by `I` as almost complex
structure (`TauCeti.SmoothAlmostComplexStructure.ofComplexManifold`) and the Euclidean metric,
the `J`-normal exponential sends the tangent vector `y` at `x` to `x + y I`, and its differential
at the zero section sends the vertical vector `1` to `I`. So the tube is normalized: the length of
a tangent vector of the real line is the distance travelled in the normal direction, which a
reparametrization of the fibres, such as `y ↦ 2 y`, would change.
-/

public section

open Complex Bundle TauCeti.SmoothAlmostComplexStructure
open scoped Manifold

namespace TauCeti.Examples.TotallyRealTube

/-- The `J`-normal exponential of `ℝ ⊂ ℂ` is `(x, y) ↦ x + y I`. -/
example (x y : ℝ) :
    ((ofComplexManifold ℂ ℂ).toContMDiff ⊤).normalExp (ofRealCLM : ℝ → ℂ)
      (⟨x, y⟩ : TangentBundle 𝓘(ℝ, ℝ) ℝ) = x + y * I := by
  rw [ContMDiffAlmostComplexStructure.normalExp_apply, Manifold.riemannianExp_model_space,
    NormedSpace.fromTangentSpace_apply, toContMDiff_apply, ofComplexManifold_apply_tangentSpace,
    ContinuousLinearMap.mfderiv_eq]
  -- The tangent vectors of `ℝ` are real numbers only up to the `TangentSpace` synonym, which
  -- blocks the `simp` lemma for `ofRealCLM`; `exact` unfolds it.
  exact congrArg ((x : ℂ) + ·) (mul_comm I y)

/-- The vertical derivative of the `J`-normal exponential of `ℝ ⊂ ℂ` along the zero section is
`I`: the unit tangent vector of the real line is sent to the unit normal vector `I`. -/
example (x : ℝ) :
    mfderiv 𝓘(ℝ, ℝ).tangent 𝓘(ℝ, ℂ)
        (((ofComplexManifold ℂ ℂ).toContMDiff ⊤).normalExp (ofRealCLM : ℝ → ℂ))
        (zeroSection ℝ (TangentSpace 𝓘(ℝ, ℝ) (M := ℝ)) x)
        ((Bundle.zeroSectionTangentEquiv (I := 𝓘(ℝ, ℝ)) x).symm (0, 1)) = I := by
  rw [ContMDiffAlmostComplexStructure.mfderiv_normalExp_zeroSection_apply _ _ le_top
    (k := ⊤) ofRealCLM.contMDiff le_top, map_zero, zero_add, toContMDiff_apply,
    ofComplexManifold_apply_tangentSpace, ContinuousLinearMap.mfderiv_eq]
  -- As above, `exact` sees through the `TangentSpace` synonym.
  exact (congrArg (I * ·) ofReal_one).trans (mul_one I)

end TauCeti.Examples.TotallyRealTube
