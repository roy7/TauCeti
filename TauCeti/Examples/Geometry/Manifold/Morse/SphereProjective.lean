/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Sphere
import TauCeti.Geometry.Manifold.Morse.Perfect
import TauCeti.Geometry.Manifold.Morse.Projectivization
import TauCeti.Geometry.Manifold.Morse.Reeb
import TauCeti.Geometry.Manifold.Morse.Sphere.Degenerate
import TauCeti.Geometry.Manifold.Morse.Sphere.Saddle
import TauCeti.Geometry.Manifold.Morse.TwoCriticalPoints
import TauCeti.Geometry.Manifold.Instances.Sphere.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.MeasureTheory.Covering.Besicovitch
import TauCeti.Geometry.Manifold.Morse.Sphere.Restriction
import TauCeti.Geometry.Manifold.Morse.ScalarComposition
import TauCeti.Geometry.Manifold.Morse.FundamentalGroup
import TauCeti.Geometry.Manifold.Morse.Polynomial
import TauCeti.Analysis.Calculus.Morse.Pi
import TauCeti.Analysis.Calculus.Morse.ScalarComposition
import TauCeti.Analysis.SpecialFunctions.Trigonometric.Deriv
import TauCeti.AlgebraicTopology.Singular.Torus.AddCircle
import TauCeti.AlgebraicTopology.FundamentalGroup.RelCWComplex
import TauCeti.AlgebraicTopology.Singular.Torus.Basic
import TauCeti.AlgebraicTopology.Cellular.RealProjective.Homology
import TauCeti.AlgebraicTopology.Cellular.RealProjective.Basic
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Involution
import TauCeti.AlgebraicTopology.Cellular.Regular
import TauCeti.AlgebraicTopology.Cellular.LocalDegree
import TauCeti.Analysis.Calculus.ContDiff.FinInsertNth
import TauCeti.Geometry.Manifold.Morse.Exhaustion
import TauCeti.Geometry.Manifold.Morse.Inequalities
import TauCeti.AlgebraicTopology.Singular.Sublevel
import TauCeti.AlgebraicTopology.Singular.FilteredSpace.Finrank
import TauCeti.AlgebraicTopology.Singular.Triple.Finrank
import TauCeti.AlgebraicTopology.Singular.FilteredSpace.SerreClass
import TauCeti.Geometry.Manifold.Morse.RelCWComplex
import TauCeti.Geometry.Manifold.Morse.Cell.Attachment
import TauCeti.Geometry.Manifold.Morse.AdmissibleCharts
import TauCeti.Geometry.Manifold.Morse.NormalizedChart
import TauCeti.Geometry.Manifold.Morse.ModelTransport
import TauCeti.Geometry.Manifold.Morse.HandleRetraction
import TauCeti.Analysis.Calculus.Morse.HandleRetraction.Basic
import TauCeti.Geometry.Manifold.Morse.MilnorFunction
import TauCeti.Geometry.Manifold.Morse.Deformation
import TauCeti.Geometry.Manifold.IntegralCurve.GlobalFlow
import TauCeti.Dynamics.Flow.Diffeomorph
import TauCeti.Geometry.Manifold.IntegralCurve.Monotone
import TauCeti.Geometry.Sphere.Connected
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Singular
import TauCeti.AlgebraicTopology.Cellular.Projective
import TauCeti.AlgebraicTopology.Cellular.Comparison
import TauCeti.AlgebraicTopology.Cellular.SkeletonNeighborhood
import TauCeti.AlgebraicTopology.Singular.Twisted.Equivalence
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.Excision
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.Family.Basic
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.Equivalence
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.HomotopyInvariance
import TauCeti.AlgebraicTopology.Singular.Twisted.Small.QuasiIso
import TauCeti.AlgebraicTopology.Singular.Twisted.Excision
import TauCeti.AlgebraicTopology.Singular.Twisted.Small.Relative
import TauCeti.Geometry.Sphere.Circle
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Sphere
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Noncompact
import TauCeti.AlgebraicTopology.Singular.CompactSupport
import TauCeti.AlgebraicTopology.Singular.Kunneth.Basic
import TauCeti.AlgebraicTopology.Singular.KoszulBraiding
import TauCeti.AlgebraicTopology.SimplicialSet.KoszulBraiding
import TauCeti.AlgebraicTopology.SimplicialSet.EilenbergZilber
import TauCeti.AlgebraicTopology.SimplicialObject.AlexanderWhitney
import TauCeti.AlgebraicTopology.SimplexCategory.Subinterval
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.SimplicialObject
import TauCeti.AlgebraicTopology.Singular.LocalHomology.TopHomology
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Section
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Compact
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Neighborhood
import TauCeti.Order.Filter.Basic
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Union
import TauCeti.AlgebraicTopology.Singular.LocalHomology.MayerVietoris
import TauCeti.AlgebraicTopology.Singular.MayerVietoris.Relative
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Relative.MayerVietoris
import TauCeti.Topology.MayerVietoris
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Coefficients
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Restrict
import TauCeti.Geometry.Manifold.ModelTransport.Finrank
import TauCeti.Topology.OpenPartialHomeomorph.ClosedBall
import TauCeti.Geometry.Manifold.IsManifold.Interior.Connected
import TauCeti.Geometry.Manifold.IsManifold.Interior.Boundary
import TauCeti.Geometry.Manifold.IsManifold.RestrictScalars
import TauCeti.AlgebraicTopology.Singular.InvarianceOfDomain
import TauCeti.AlgebraicTopology.Singular.JordanBrouwer
import TauCeti.AlgebraicTopology.Singular.DirectedUnion
import TauCeti.Topology.Sets.Compacts
import TauCeti.CategoryTheory.Abelian.CommSq.ShortExact
import TauCeti.Order.CompleteLattice.MulticoequalizerDiagram
import TauCeti.AlgebraicTopology.Singular.Subdivision.Small.Equiv
import TauCeti.AlgebraicTopology.Singular.Subdivision.Small.Basic
import TauCeti.Analysis.Normed.Affine.Centroid
import TauCeti.LinearAlgebra.AffineSpace.Centroid
import TauCeti.Geometry.Convex.ConvexSpace.Dist
import TauCeti.Geometry.Convex.ConvexSpace.Barycenter
import TauCeti.AlgebraicTopology.Singular.Subspace
import TauCeti.Topology.Sets.FinTwo
import TauCeti.AlgebraicTopology.Sphere.Zero
import TauCeti.AlgebraicTopology.Singular.Homotopy.Invariance
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.HomotopyInvariance
import TauCeti.AlgebraicTopology.SimplicialObject.ChainHomotopy
import TauCeti.AlgebraicTopology.Singular.Homotopy.Basic
import TauCeti.AlgebraicTopology.Singular.Additivity
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Pairing
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.MapCoefficients
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Terminal
import TauCeti.AlgebraicTopology.Singular.Basic
import TauCeti.Geometry.Manifold.Instances.Quotient
import TauCeti.Geometry.Manifold.IntegralCurve.Flow
import TauCeti.Geometry.Manifold.IntegralCurve.Extension
import TauCeti.Analysis.ODE.UniformTime
import TauCeti.Topology.Algebra.Module.BilinearForm
import TauCeti.Algebra.Homology.SpectralObject.Finrank
import TauCeti.Algebra.Homology.Monoidal.Homology.Braiding
import TauCeti.Algebra.Homology.Monoidal.Homology.Associativity
import TauCeti.Algebra.Homology.EulerCharacteristic.ChainComplex
import TauCeti.Algebra.Homology.DerivedCategory.KProjective
import TauCeti.Algebra.Homology.SpectralSequence.Reindex
import TauCeti.Algebra.Homology.SpectralSequence.Filtered.TopColumn
import TauCeti.Algebra.Homology.SpectralObject.Edge
import TauCeti.Algebra.Homology.SpectralSequence.Filtered.Exhaustive
import TauCeti.Algebra.Homology.SpectralSequence.Filtered.Comparison
import TauCeti.Algebra.Homology.SpectralObject.ConvergingComparison
import TauCeti.Algebra.Homology.SpectralObject.ConvergingSpectralSequence
import TauCeti.Algebra.Homology.SpectralSequence.Convergence.Comparison
import TauCeti.Algebra.Homology.SpectralObject.Basic
import TauCeti.Algebra.Homology.SpectralObject.PageHomology
import TauCeti.Algebra.Homology.SpectralObject.EpiMono
import TauCeti.Algebra.Homology.SpectralSequence.Filtered.FirstPage
import TauCeti.Algebra.Homology.SpectralSequence.Comparison
import TauCeti.Algebra.Homology.SpectralSequence.Degeneration
import TauCeti.Algebra.Homology.SpectralSequence.SerreClass
import TauCeti.Algebra.Homology.ShortComplex.SerreClass
import TauCeti.Algebra.Homology.HomotopyCategory.Triangulated
import TauCeti.Algebra.Homology.Semisimple
import TauCeti.Algebra.Homology.PrincipalIdealRing
import TauCeti.Algebra.Homology.Split
import TauCeti.Algebra.Homology.HomologySequenceBiprod
import TauCeti.Algebra.Homology.Boundaries
import TauCeti.Algebra.Homology.ModuleCat.HomologyOfDEqZero
import TauCeti.Algebra.Homology.DerivedCategory.MappingCone
import TauCeti.Algebra.Homology.HomotopyCategory.ShortExact
import TauCeti.Algebra.Homology.Monoidal.Summand
import TauCeti.Algebra.Homology.Monoidal.Basic
import TauCeti.Algebra.Homology.ShortComplex.LeftHomology
import TauCeti.CategoryTheory.Abelian.DiagramLemmas.CokernelComp
import TauCeti.CategoryTheory.Monoidal.Linear
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Glue
import TauCeti.AlgebraicTopology.FundamentalGroupoid.CoverGeneration
import TauCeti.Topology.Circle.AddCircle
import TauCeti.Topology.Homotopy.DeformationRetract
import TauCeti.Topology.Homeomorph.Extend
import TauCeti.AlgebraicTopology.FundamentalGroup.HomotopyEquiv
import TauCeti.Topology.CWComplex.Classical.Skeleton.Compression
import TauCeti.Analysis.Convex.Radial.Push
import TauCeti.Analysis.Convex.Gauge.Translate
import TauCeti.Analysis.LocallyConvex.Bounded
import TauCeti.Topology.CWComplex.Classical.Skeleton.CellDeformation
import TauCeti.Topology.Homotopy.AvoidPoint
import TauCeti.AlgebraicTopology.Sphere.CubeQuotient
import TauCeti.Topology.CWComplex.Classical.Skeleton.Colimit
import TauCeti.Analysis.Normed.Lp.MeasurableSpace
import TauCeti.Topology.CWComplex.Classical.CompactSupport
import TauCeti.Topology.Homotopy.HomotopyGroup.HomotopyEquiv
import TauCeti.Topology.Homotopy.Cube.OpenBox
import TauCeti.Geometry.Convex.ConvexSpace.PathConnectedSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.ContractibleSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.LocallyPathConnectedSpaceStdSimplex
import TauCeti.Topology.Algebra.NormalizeWeights
import TauCeti.Topology.CWComplex.Classical.Skeleton.Induction
import TauCeti.Topology.CWComplex.Classical.Quotient
import TauCeti.Topology.Homotopy.Extension.Ball
import TauCeti.Algebra.Homology.ExactSequence
import TauCeti.CategoryTheory.Filtration.Comparison
import TauCeti.Algebra.Homology.Bifunctor.Homotopy
import TauCeti.Algebra.Homology.Monoidal.Tensor.Differential
import TauCeti.Algebra.Homology.ShortComplex.Colimit
import TauCeti.Algebra.Homology.ModuleCat.Biprod
import TauCeti.Algebra.Homology.HomotopyCofiber
import TauCeti.CategoryTheory.Abelian.CommSq.Basic
import TauCeti.Algebra.Category.ModuleCat.Finrank
import TauCeti.AlgebraicTopology.SimplicialSet.Horn
import TauCeti.CategoryTheory.Monoidal.Closed.Cartesian
import TauCeti.CategoryTheory.Monoidal.Closed.Curry
import TauCeti.Algebra.Homology.ModuleCat.QuasiIso
import TauCeti.Algebra.Homology.HomotopyCategory.HomComplex.Basic
import TauCeti.Algebra.Homology.Embedding.ExtendHomology.Sequence
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.AlgebraicTopology.Sphere.Puncture
import TauCeti.Topology.Homotopy.StarConvexComplement
import TauCeti.Analysis.Normed.Module.Ball.Radial.PuncturedBall
import TauCeti.Topology.Homotopy.HomotopyEquiv.Basic
import TauCeti.Topology.Algebra.SeparationQuotient.Basic
import TauCeti.Analysis.Normed.Module.Ball
import TauCeti.Analysis.Normed.Module.RCLike.Real
import TauCeti.Topology.Homeomorph.Semiconj
import TauCeti.Geometry.Manifold.Algebra.LieGroup
import TauCeti.Geometry.Manifold.ModelTransport.Diffeomorph
import TauCeti.Geometry.Manifold.IntegralCurve.Basic
import TauCeti.Analysis.Calculus.Bilinear
import TauCeti.Analysis.Calculus.SecondDerivative
import TauCeti.Analysis.Calculus.FDeriv.Pi.Basic
import TauCeti.Geometry.Manifold.LocalDiffeomorph.OpenSubset
import TauCeti.Geometry.Manifold.VectorBundle.LocalFrame
import TauCeti.Topology.PartialHomeomorph.Basic
import TauCeti.Geometry.Manifold.IsManifold.Interior.Chart
import TauCeti.Geometry.Manifold.Diffeomorph.Basic
import TauCeti.Geometry.Manifold.MFDeriv.ModelChart
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Composition
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import TauCeti.Geometry.Manifold.MFDeriv.NormedSpace
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Preferred
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Geometry.Manifold.Immersion.Basic
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Topology.Algebra.Module.FiniteDimension
import TauCeti.Topology.OpenPartialHomeomorph.Composition
import TauCeti.Logic.Equiv.PartialEquiv
import TauCeti.Analysis.Convex.Segment.Basic
import TauCeti.Algebra.Homology.Monoidal.Homology.Tensor
import TauCeti.CategoryTheory.Limits.Constructions.EventuallyConstant
import TauCeti.CategoryTheory.ObjectProperty.Homology
import TauCeti.CategoryTheory.Monoidal.Preadditive
import TauCeti.CategoryTheory.Linear.Int
import TauCeti.Topology.Algebra.ConstMulAction
import TauCeti.Algebra.Module.Equiv.SpanSingleton
import TauCeti.Algebra.Homology.Embedding.ExtendHomology.Basic
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.Analysis.Calculus.IteratedGradient.Basic
import TauCeti.Analysis.Complex.Circle.Basic
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
import TauCeti.Analysis.Calculus.FDeriv.Prod
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Invertible
import TauCeti.Topology.Algebra.Module.Equiv.SMul
import TauCeti.AlgebraicTopology.FundamentalGroup.Basic
import TauCeti.Topology.IsLocalHomeomorph.Basic
import TauCeti.Topology.SeparatedMap
import TauCeti.CategoryTheory.Monoidal.Closed.InternalCurrying
import TauCeti.CategoryTheory.Subfunctor.Basic
import TauCeti.Analysis.Normed.Algebra.NoSmallSubgroups
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.LinearAlgebra.QuadraticForm.Signature
import TauCeti.LinearAlgebra.Submodule.Prod.Basic
import TauCeti.LinearAlgebra.QuadraticForm.Radical
import TauCeti.LinearAlgebra.Matrix.ToQuadraticForm
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.CategoryTheory.Monoidal.Cartesian.Basic
import TauCeti.CategoryTheory.Abelian.Subobject
import TauCeti.CategoryTheory.Subobject.Limits
import TauCeti.LinearAlgebra.FreeModule.PID
import TauCeti.Algebra.Homology.Embedding.Restriction.Homology
import TauCeti.Algebra.Homology.Linear
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.Algebra.Module.LocalizedModule.Map
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.EqToHom
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Basic
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.Algebra.Category.ModuleCat.End
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.Algebra.Homology.ShortComplex.ModuleCat
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.LinearAlgebra.Dimension.FinrankOne
import TauCeti.GroupTheory.Perm.Fin
import TauCeti.LinearAlgebra.QuadraticForm.PosDef
import TauCeti.LinearAlgebra.BilinearForm.PosSemidef
import TauCeti.Data.Set.Lattice
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.Algebra.GroupWithZero.Fin.Tuple
import TauCeti.Topology.PathComponent
import TauCeti.Topology.Connected.Basic
import TauCeti.Data.Fin.PartialProd
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.LinearAlgebra.Dual.FiniteProjective
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.Algebra.Module.LinearMap.End
import TauCeti.Algebra.Ring.NegOnePow
import TauCeti.Algebra.BigOperators.Finset.Fiber.Basic
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Algebra.Module.Equiv.Basic
import TauCeti.LinearAlgebra.Pi
import TauCeti.Algebra.Group.Equiv.Pi
import TauCeti.Data.Finset.Pi
import TauCeti.Logic.Function.Extend
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.Logic.Equiv.Pi
import TauCeti.GroupTheory.Perm.Basic
import TauCeti.Data.Int.Cast.Basic
import TauCeti.LinearAlgebra.LinearMap.Ker
import TauCeti.LinearAlgebra.LinearMap.Range

/-!
# Examples: Morse functions on the sphere `S²` and the projective line `ℂℙ¹`

This file tests the sphere theorems and the critical counts of Morse functions on three explicit
functions on `S²`, the unit sphere of `EuclideanSpace ℝ (Fin 3)`, and one on `ℂℙ¹`.

* **The height.** The height `h = ⟪·, v⟫` (`TauCeti.sphereHeight`) has exactly two critical
  points, the poles, of indices `0` and `2`, both nondegenerate. So Reeb's theorem for Morse
  functions (`TauCeti.IsMorse.nonempty_homeomorph_sphere_of_totalCriticalCount_eq_two`) applies to
  it. Its Morse polynomial `c₀ + c₁ t + c₂ t²` is `1 + t²`, which over every division ring is
  also the Betti polynomial of `S²`. So the height is a perfect Morse function and the polynomial
  `Q` of the Morse polynomial identity `∑ cⱼ tʲ = ∑ bⱼ tʲ + (1 + t) Q(t)`
  (`TauCeti.morse_inequalities`) is `0`.
* **A degenerate function with two critical points.** The function `h - h³ / 3` still has only the
  poles as critical points, but both critical Hessians vanish, so it is not a Morse function and
  Reeb's theorem does not apply. The sphere theorem for smooth functions with two possibly
  degenerate critical points (`TauCeti.nonempty_homeomorph_sphere_of_two_criticalPoints`) does.
* **Asymmetric critical counts.** For orthogonal unit vectors `u`, `v` the function
  `f = -(hᵤ² + hᵥ)` has two minima, one saddle and one maximum, so its critical counts in the
  indices `0, 1, 2` are `(2, 1, 1)`, while those of `-f` are `(1, 1, 2) = (c₂, c₁, c₀)`. The
  counts of a single Morse function need not be symmetric under `j ↦ 2 - j`. Both signed counts
  `c₀ - c₁ + c₂` equal `2`, the Euler characteristic of `S²` (`TauCeti.eulerChar_sphere`).
* **The projective line.** The moment function `[z₀ : z₁] ↦ ‖z₁‖² / (‖z₀‖² + ‖z₁‖²)` on `ℂℙ¹`
  (`TauCeti.projectiveMomentFunction` with the weights `(0, 1)`) is well defined, its
  denominator being positive at every nonzero vector. Its critical values are `0` and `1`,
  attained at `[1 : 0]` and `[0 : 1]` with Morse indices `0` and `2`, and it has no other critical
  point.

## References

* J. Milnor, *Morse Theory*, Annals of Mathematics Studies 51, Princeton University Press, 1963,
  Theorem 4.1 and Remark 1 after it.
-/

open Metric Module Set Projectivization
open Polynomial (X coeff_one coeff_X_pow)
open scoped Manifold Polynomial RealInnerProductSpace

namespace TauCeti

attribute [local instance] finrank_euclideanSpace_fin_succ_fact

/-! ### The height on `S²` -/

-- The height on `S²` is a Morse function whose critical points are the two poles, the south pole
-- of index `0` and the north pole of index `2`, both nondegenerate.
example (v : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :
    IsMorse (𝓡 2) (sphereHeight v) ∧ criticalPoints (𝓡 2) (sphereHeight v) = {v, -v} ∧
      IsManifoldNondegenerateCriticalPoint (𝓡 2) (sphereHeight v) (-v) ∧
      IsManifoldNondegenerateCriticalPoint (𝓡 2) (sphereHeight v) v ∧
      manifoldMorseIndex (𝓡 2) (sphereHeight v) (-v) = 0 ∧
      manifoldMorseIndex (𝓡 2) (sphereHeight v) v = 2 :=
  ⟨isMorse_sphereHeight v, criticalPoints_sphereHeight v,
    isManifoldNondegenerateCriticalPoint_sphereHeight_neg v,
    isManifoldNondegenerateCriticalPoint_sphereHeight_self v,
    manifoldMorseIndex_sphereHeight_neg v, manifoldMorseIndex_sphereHeight_self v⟩

-- So the height has exactly two critical points, and Reeb's theorem for Morse functions applies
-- to it.
example (v : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :
    Nonempty (sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 ≃ₜ
      sphere (0 : EuclideanSpace ℝ (Fin (finrank ℝ (EuclideanSpace ℝ (Fin 2)) + 1))) 1) :=
  (isMorse_sphereHeight v).nonempty_homeomorph_sphere_of_totalCriticalCount_eq_two <| by
    rw [totalCriticalCount_def, criticalPoints_sphereHeight,
      encard_pair (ne_neg_of_mem_unit_sphere ℝ v)]

-- The height on `S²` has one critical point of index `0` and one of index `2`: its Morse
-- polynomial is `1 + t²`.
example (v : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) (j : ℕ) :
    criticalCount (𝓡 2) (sphereHeight v) j = ((1 + X ^ 2 : ℕ[X]).coeff j : ℕ∞) := by
  rw [criticalCount_sphereHeight]
  rcases j with _ | _ | _ | j <;> simp [coeff_one, coeff_X_pow]

-- Over every division ring the Betti polynomial of `S²` is `1 + t²` too.
example (k : Type) [DivisionRing k] (j : ℕ) :
    bettiNumber k (sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) j = (1 + X ^ 2 : ℕ[X]).coeff j := by
  rw [bettiNumber_sphere k (n := 2) (by simp)]
  rcases j with _ | _ | _ | j <;> simp [coeff_one, coeff_X_pow]

-- So the height on `S²` is perfect over every division ring: its polynomial `Q` is `0`.
example (v : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) (k : Type) [DivisionRing k] {Q : ℕ[X]} :
    (∀ j : ℕ, criticalCount (𝓡 2) (sphereHeight v) j =
      ((bettiNumber k (sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) j + ((1 + X) * Q).coeff j : ℕ) :
        ℕ∞)) ↔ Q = 0 :=
  (isPerfectMorse_sphereHeight v k).forall_criticalCount_eq_bettiNumber_add_coeff_iff_eq_zero

/-! ### The degenerate function `h - h³ / 3` on `S²` -/

-- The function `h - h³ / 3` has the same critical points as the height, but both its critical
-- Hessians vanish, so it is not a Morse function and Reeb's theorem does not apply to it.
example (v : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :
    criticalPoints (𝓡 2) ((fun t : ℝ ↦ t - t ^ 3 / 3) ∘ sphereHeight v) = {v, -v} ∧
      criticalHessian (𝓡 2) ((fun t : ℝ ↦ t - t ^ 3 / 3) ∘ sphereHeight v) v = 0 ∧
      criticalHessian (𝓡 2) ((fun t : ℝ ↦ t - t ^ 3 / 3) ∘ sphereHeight v) (-v) = 0 ∧
      ¬IsMorse (𝓡 2) ((fun t : ℝ ↦ t - t ^ 3 / 3) ∘ sphereHeight v) :=
  ⟨criticalPoints_cubic_comp_sphereHeight v, criticalHessian_cubic_comp_sphereHeight_self v,
    criticalHessian_cubic_comp_sphereHeight_neg v,
    not_isMorse_cubic_comp_sphereHeight two_ne_zero v⟩

-- The sphere theorem for smooth functions with exactly two critical points, of any degeneracy,
-- applies to `h - h³ / 3`.
example (v : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :
    Nonempty (sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 ≃ₜ
      sphere (0 : EuclideanSpace ℝ (Fin (finrank ℝ (EuclideanSpace ℝ (Fin 2)) + 1))) 1) :=
  nonempty_homeomorph_sphere_of_two_criticalPoints
    ((contDiff_id.sub ((contDiff_id.pow 3).div_const 3)).comp_contMDiff (contMDiff_sphereHeight v))
    (totalCriticalCount_cubic_comp_sphereHeight v)

/-! ### Two minima, a saddle and a maximum on `S²` -/

section Saddle

variable {u v : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1}

-- For orthogonal unit vectors `u`, `v`, the function `-(hᵤ² + hᵥ)` has two critical points of
-- index `0`, one of index `1` and one of index `2`.
example (huv : ⟪(u : EuclideanSpace ℝ (Fin 3)), v⟫ = 0) :
    criticalCount (𝓡 2) (-(sphereHeight u ^ 2 + (1 : ℝ) • sphereHeight v)) 0 = 2 ∧
      criticalCount (𝓡 2) (-(sphereHeight u ^ 2 + (1 : ℝ) • sphereHeight v)) 1 = 1 ∧
      criticalCount (𝓡 2) (-(sphereHeight u ^ 2 + (1 : ℝ) • sphereHeight v)) 2 = 1 := by
  simp only [criticalCount_neg_sphereHeight_sq_add_smul_sphereHeight huv le_rfl one_ne_zero
    (by norm_num)]
  norm_num

-- Its negative `hᵤ² + hᵥ` has the reversed counts: one critical point of index `0`, one of index
-- `1` and two of index `2`.
example (huv : ⟪(u : EuclideanSpace ℝ (Fin 3)), v⟫ = 0) :
    criticalCount (𝓡 2) (sphereHeight u ^ 2 + (1 : ℝ) • sphereHeight v) 0 = 1 ∧
      criticalCount (𝓡 2) (sphereHeight u ^ 2 + (1 : ℝ) • sphereHeight v) 1 = 1 ∧
      criticalCount (𝓡 2) (sphereHeight u ^ 2 + (1 : ℝ) • sphereHeight v) 2 = 2 := by
  simp only [criticalCount_sphereHeight_sq_add_smul_sphereHeight huv le_rfl one_ne_zero
    (by norm_num)]
  norm_num

-- Its signed count `c₀ - c₁ + c₂ = 2 - 1 + 1` is the Euler characteristic of `S²`.
example (huv : ⟪(u : EuclideanSpace ℝ (Fin 3)), v⟫ = 0) :
    ∑ i ∈ Finset.range 3, (-1 : ℤ) ^ i *
        (criticalCount (𝓡 2) (-(sphereHeight u ^ 2 + (1 : ℝ) • sphereHeight v)) i).toNat =
      eulerChar (sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  rw [eulerChar_sphere (n := 2) (by simp)]
  simp only [criticalCount_neg_sphereHeight_sq_add_smul_sphereHeight huv le_rfl one_ne_zero
    (by norm_num)]
  norm_num [Finset.sum_range_succ]

end Saddle

/-! ### The moment function on `ℂℙ¹` -/

section ProjectiveLine

-- With the standard weights `(0, 1)`, the moment function on `ℂℙ¹` sends `[z₀ : z₁]` to
-- `‖z₁‖² / (‖z₀‖² + ‖z₁‖²)`, whose denominator is positive at every nonzero vector.
example (z : Fin 2 → ℂ) (hz : z ≠ 0) :
    projectiveMomentFunction ℂ (fun i : Fin 2 ↦ ((i : ℕ) : ℝ)) (mk ℂ z hz) =
        ‖z 1‖ ^ 2 / (‖z 0‖ ^ 2 + ‖z 1‖ ^ 2) ∧
      0 < ‖z 0‖ ^ 2 + ‖z 1‖ ^ 2 := by
  refine ⟨by simp [Fin.sum_univ_two], ?_⟩
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hz
  have := norm_pos_iff.2 hi
  fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one] at this <;> positivity

-- Its critical values are `0` and `1`.
example :
    projectiveMomentFunction ℂ (fun i : Fin 2 ↦ ((i : ℕ) : ℝ)) ''
        criticalPoints 𝓘(ℝ, Fin 1 → ℂ) (projectiveMomentFunction ℂ fun i : Fin 2 ↦ ((i : ℕ) : ℝ)) =
      {0, 1} := by
  rw [image_criticalPoints_projectiveMomentFunction]
  ext
  simp [Fin.exists_fin_two, eq_comm]

-- Its critical points are `[1 : 0]`, of index `0`, and `[0 : 1]`, of index `2`.
example :
    criticalPoints 𝓘(ℝ, Fin 1 → ℂ) (projectiveMomentFunction ℂ fun i : Fin 2 ↦ ((i : ℕ) : ℝ)) =
        {mk ℂ (Pi.single 0 1 : Fin 2 → ℂ) (by simp),
          mk ℂ (Pi.single 1 1 : Fin 2 → ℂ) (by simp)} ∧
      manifoldMorseIndex 𝓘(ℝ, Fin 1 → ℂ) (projectiveMomentFunction ℂ fun i ↦ ((i : ℕ) : ℝ))
        (mk ℂ (Pi.single 0 1 : Fin 2 → ℂ) (by simp)) = 0 ∧
      manifoldMorseIndex 𝓘(ℝ, Fin 1 → ℂ) (projectiveMomentFunction ℂ fun i ↦ ((i : ℕ) : ℝ))
        (mk ℂ (Pi.single 1 1 : Fin 2 → ℂ) (by simp)) = 2 := by
  refine ⟨?_, manifoldMorseIndex_projectiveMomentFunction_natCast_complex 0,
    manifoldMorseIndex_projectiveMomentFunction_natCast_complex 1⟩
  rw [criticalPoints_projectiveMomentFunction (w := fun i : Fin 2 ↦ ((i : ℕ) : ℝ))
    fun _ _ h ↦ Fin.val_injective (Nat.cast_injective h)]
  ext
  simp [Fin.exists_fin_two, eq_comm]

end ProjectiveLine

end TauCeti
