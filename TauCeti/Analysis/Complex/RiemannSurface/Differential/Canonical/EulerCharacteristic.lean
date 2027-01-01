/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Analysis.Complex.RiemannSurface.Branch.Sphere
public import TauCeti.Analysis.Complex.RiemannSurface.Differential.Canonical.Degree
public import TauCeti.Analysis.Complex.RiemannSurface.Divisor.RiemannRoch
public import TauCeti.Geometry.Manifold.Complex.FiniteCWType
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Sphere
public import TauCeti.Analysis.Complex.RiemannSurface.Differential.Canonical.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Combinatorics.Matroid.Init
import TauCeti.Analysis.Complex.RiemannSurface.Branch.EulerCharacteristic
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Covering
import TauCeti.Topology.Covering.Convex
import TauCeti.Analysis.Complex.RiemannSurface.Branch.FiberCount
import TauCeti.Analysis.Complex.RiemannSurface.PowerMap
import TauCeti.Analysis.Complex.RiemannSurface.Polynomial
import TauCeti.Analysis.Polynomial.Order
import TauCeti.Topology.Compactification.OnePoint.Map
import TauCeti.Geometry.Manifold.Morse.CWModel.Puncture
import TauCeti.Geometry.Manifold.Morse.Cell.Adjunction
import TauCeti.Geometry.Manifold.Morse.Cell.Comparison
import TauCeti.Topology.CWComplex.Classical.AdjunctionModel
import TauCeti.Topology.CWComplex.Classical.Sigma
import TauCeti.Topology.Homotopy.Extension.Pushout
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
import TauCeti.Analysis.Complex.RiemannSurface.Differential.RiemannHurwitz
import TauCeti.Analysis.Complex.RiemannSurface.Differential.Sphere
import TauCeti.Analysis.Complex.RiemannSurface.Cohomology.FiniteDimensional
import TauCeti.Geometry.Manifold.VectorBundle.Prod
import TauCeti.Topology.Sheaves.Cech.Cocycle.Class
import TauCeti.Topology.Sheaves.Cech.Flasque
import TauCeti.Topology.Sheaves.Cech.Sheafification
import TauCeti.Topology.Sheaves.Cech.LocallyZero
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Refinement
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.RealProjective
import TauCeti.Geometry.Sphere.Connected
import TauCeti.Topology.Algebra.Projectivization
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Surface.Basic
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Manifold
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Torus
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Product
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Singular
import TauCeti.AlgebraicTopology.Cellular.Projective
import TauCeti.AlgebraicTopology.Cellular.Comparison
import TauCeti.AlgebraicTopology.Cellular.Coproduct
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
import TauCeti.Topology.CWComplex.Classical.Sphere.Subtype
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Noncompact
import TauCeti.AlgebraicTopology.Singular.CompactSupport
import TauCeti.Analysis.Complex.RiemannSurface.Divisor.FiniteDimensional
import TauCeti.Geometry.Manifold.Sheaf.ContMDiff
import TauCeti.Analysis.Complex.RiemannSurface.FunctionField.Divisor
import TauCeti.Analysis.Complex.RiemannSurface.LocalDegree
import TauCeti.Analysis.Convex.PathConnected
import TauCeti.Geometry.Manifold.Complex.Chart
import TauCeti.Analysis.Complex.Conformal.LocalDegree
import TauCeti.Analysis.Complex.Conformal.Rouche
import TauCeti.Analysis.Analytic.ZeroCount
import TauCeti.Analysis.Contour.Argument.Divisor
import TauCeti.Analysis.Contour.Argument.Cycle
import TauCeti.Analysis.Contour.Residue.LogDeriv
import TauCeti.Analysis.Contour.Residue.SimplePole
import TauCeti.Analysis.Contour.Argument.Principle
import TauCeti.Analysis.Meromorphic.Divisor
import TauCeti.Analysis.Complex.IsolatedZero
import TauCeti.AlgebraicTopology.Singular.LocalHomology.FundamentalClass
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
import TauCeti.CategoryTheory.Sites.Homology
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Coefficients
import TauCeti.Topology.Sheaves.Cech.Basic
import TauCeti.AlgebraicTopology.CechNerve.Basic
import TauCeti.CategoryTheory.Limits.FormalCoproducts.Cech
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
import TauCeti.Geometry.Manifold.IntegralCurve.Flow
import TauCeti.Geometry.Manifold.IntegralCurve.Extension
import TauCeti.Analysis.ODE.UniformTime
import TauCeti.Topology.Algebra.Module.BilinearForm
import TauCeti.Algebra.Homology.Functor.Resolution
import TauCeti.Algebra.Homology.EulerCharacteristic.ChainComplex
import TauCeti.Algebra.Homology.DerivedCategory.KProjective
import TauCeti.Algebra.Homology.HomologySequenceBiprod
import TauCeti.CategoryTheory.Sites.IsSheafFor
import TauCeti.Topology.Sheaves.Flasque.Basic
import TauCeti.CategoryTheory.Sites.SheafCohomology.Terminal
import TauCeti.CategoryTheory.Abelian.DiagramLemmas.CokernelComp
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Glue
import TauCeti.AlgebraicTopology.FundamentalGroupoid.CoverGeneration
import TauCeti.Topology.Homotopy.DeformationRetract
import TauCeti.Topology.Homeomorph.Extend
import TauCeti.Topology.CWComplex.Classical.Skeleton.CellDeformation
import TauCeti.AlgebraicTopology.Sphere.CubeQuotient
import TauCeti.Topology.CWComplex.Classical.Trans
import TauCeti.Topology.CWComplex.Comparison
import TauCeti.Topology.CWComplex.Classical.Image
import TauCeti.Topology.Separation.Sigma
import TauCeti.Analysis.Normed.Lp.MeasurableSpace
import TauCeti.Topology.CWComplex.Classical.CompactSupport
import TauCeti.Topology.Category.TopCat.Pushout
import TauCeti.Topology.Category.TopCat.ClosedEmbedding
import TauCeti.Topology.Category.TopCat.Limits.Basic
import TauCeti.Topology.Coherent
import TauCeti.Topology.Homeomorph.Sigma
import TauCeti.Topology.Homotopy.HomotopyGroup.HomotopyEquiv
import TauCeti.Topology.Homotopy.Cube.OpenBox
import TauCeti.Geometry.Convex.ConvexSpace.PathConnectedSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.ContractibleSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.LocallyPathConnectedSpaceStdSimplex
import TauCeti.Topology.Algebra.NormalizeWeights
import TauCeti.Topology.CWComplex.Classical.Skeleton.Induction
import TauCeti.Topology.CWComplex.Classical.OpenCells.Basic
import TauCeti.Topology.CWComplex.Classical.Quotient
import TauCeti.Topology.Homotopy.Extension.Ball
import TauCeti.Algebra.Homology.ShortComplex.Colimit
import TauCeti.Algebra.Homology.ModuleCat.Biprod
import TauCeti.CategoryTheory.Abelian.CommSq.Basic
import TauCeti.Algebra.Category.ModuleCat.Finrank
import TauCeti.AlgebraicTopology.SimplicialSet.Horn
import TauCeti.CategoryTheory.Monoidal.Closed.Cartesian
import TauCeti.CategoryTheory.Monoidal.Closed.Curry
import TauCeti.Algebra.Homology.ModuleCat.QuasiIso
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.Analysis.Normed.Module.Ball.Action
import TauCeti.Analysis.Contour.Residue.Cycle
import TauCeti.Analysis.Contour.HomologyCauchy
import TauCeti.Analysis.Analytic.Order
import TauCeti.Topology.Algebra.Module.LocalFactorization
import TauCeti.AlgebraicTopology.Sphere.Puncture
import TauCeti.Topology.Homotopy.StarConvexComplement
import TauCeti.Analysis.Normed.Module.Ball.Radial.PuncturedBall
import TauCeti.Topology.Homotopy.HomotopyEquiv.Basic
import TauCeti.Analysis.Contour.LogDerivFTC
import TauCeti.Analysis.Calculus.LogDeriv
import TauCeti.Topology.Algebra.SeparationQuotient.Basic
import TauCeti.Analysis.Normed.Module.Ball
import TauCeti.Analysis.Normed.Module.RCLike.Real
import TauCeti.Topology.Homeomorph.Semiconj
import TauCeti.Geometry.Manifold.ModelTransport.Homeomorph
import TauCeti.Geometry.Manifold.IntegralCurve.Basic
import TauCeti.Analysis.Calculus.Bilinear
import TauCeti.Analysis.Calculus.SecondDerivative
import TauCeti.Geometry.Manifold.VectorBundle.Hom.Basic
import TauCeti.Topology.VectorBundle.RestrictScalars
import TauCeti.Geometry.Manifold.VectorBundle.Trivial
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Basic
import TauCeti.Geometry.Manifold.LocalDiffeomorph.OpenSubset
import TauCeti.Geometry.Manifold.VectorBundle.LocalFrame
import TauCeti.Topology.PartialHomeomorph.Basic
import TauCeti.Geometry.Manifold.IsManifold.Interior.Chart
import TauCeti.Geometry.Manifold.Diffeomorph.Basic
import TauCeti.Geometry.Manifold.MFDeriv.ModelChart
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import TauCeti.Topology.VectorBundle.Trivialization
import TauCeti.Geometry.Manifold.MFDeriv.NormedSpace
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Preferred
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Topology.Algebra.Module.FiniteDimension
import TauCeti.Geometry.Manifold.ContMDiff.Subtype
import TauCeti.CategoryTheory.Limits.Constructions.EventuallyConstant
import TauCeti.Algebra.Category.Grp.FilteredColimits
import TauCeti.Topology.Algebra.ConstMulAction
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.Analysis.Complex.Circle.Basic
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
import TauCeti.Analysis.Calculus.InverseFunctionTheorem
import TauCeti.Analysis.Calculus.ContinuousLinearMapInverse
import TauCeti.Analysis.Calculus.FDeriv.Prod
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Invertible
import TauCeti.Topology.Algebra.Module.Equiv.SMul
import TauCeti.CategoryTheory.Monoidal.Closed.InternalCurrying
import TauCeti.CategoryTheory.Subfunctor.Basic
import TauCeti.Analysis.Normed.Algebra.NoSmallSubgroups
import TauCeti.Analysis.Real.Sqrt
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.LinearAlgebra.QuadraticForm.Signature
import TauCeti.LinearAlgebra.Submodule.Prod.Basic
import TauCeti.LinearAlgebra.QuadraticForm.Radical
import TauCeti.LinearAlgebra.Matrix.ToQuadraticForm
import TauCeti.Algebra.Homology.Embedding.Restriction.Homology
import TauCeti.Algebra.Homology.Linear
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.Algebra.Module.LocalizedModule.Map
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.EqToHom
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.CategoryTheory.Sites.Linear
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Basic
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.Algebra.Homology.ShortComplex.ModuleCat
import TauCeti.CategoryTheory.Sites.ConstantSheaf
import TauCeti.CategoryTheory.Limits.Final
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.CategoryTheory.Sites.Abelian.LocallySurjective
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sets.OpenCover
import TauCeti.CategoryTheory.Thin
import TauCeti.LinearAlgebra.Dimension.FinrankOne
import TauCeti.GroupTheory.Perm.Fin
import TauCeti.LinearAlgebra.QuadraticForm.PosDef
import TauCeti.LinearAlgebra.BilinearForm.PosSemidef
import TauCeti.Data.Set.Lattice
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.Topology.Constructions.Basic
import TauCeti.Algebra.GroupWithZero.Fin.Tuple
import TauCeti.Topology.PathComponent
import TauCeti.Topology.Connected.Basic
import TauCeti.Data.Fin.PartialProd
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.LinearAlgebra.Dual.FiniteProjective
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.Algebra.Ring.NegOnePow
import TauCeti.Algebra.Polynomial.Reverse
import TauCeti.Algebra.Polynomial.Degree.Operations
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
import TauCeti.Algebra.BigOperators.Finset.Range

/-!
# The degree of a canonical divisor is minus the Euler characteristic

Let `X` be a compact connected Riemann surface admitting a finite holomorphic map `f : X → ℙ¹`.
The topological Riemann--Hurwitz formula over the sphere gives `-2 deg f + deg R_f = -χ(X)`
(`FiniteHolomorphicMap.neg_two_mul_degree_add_ramificationDegree_eq_neg_eulerChar`, in the
namespace `TauCeti.RiemannSurface`, proved in `Branch.Sphere`).

The canonical-divisor form of Riemann--Hurwitz says that every canonical divisor `K` of `X` has
degree `-2 deg f + deg R_f`
(`TauCeti.RiemannSurface.IsCanonicalDivisor.degree_eq_neg_two_mul_degree_add_ramificationDegree`).
Comparing the two analytic and topological counts gives `deg K = -χ(X)`
(`TauCeti.RiemannSurface.IsCanonicalDivisor.degree_eq_neg_eulerChar_of_finiteHolomorphicMap`).
Riemann–Roch provides the finite map, so every canonical divisor has degree `-χ(X)`
(`TauCeti.RiemannSurface.IsCanonicalDivisor.degree_eq_neg_eulerChar`).

With the topological genus defined by `χ(X) = 2 - 2g` this is `deg K = 2g - 2`. Identifying `g`
with the analytic genus `dim H¹(X, 𝒪)` needs Serre duality and is not done here.

## References

* Otto Forster, *Lectures on Riemann Surfaces*, Graduate Texts in Mathematics 81, Springer, 1981,
  §17 (the Riemann--Hurwitz formula, analytic and topological forms).
* Rick Miranda, *Algebraic Curves and Riemann Surfaces*, Graduate Studies in Mathematics 5,
  American Mathematical Society, 1995, Chapter II §4 and Chapter IV §2.
-/

public section

open OnePoint
open scoped Manifold

namespace TauCeti.RiemannSurface

open TauCeti.AlgebraicGeometry

variable {X : Type} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [T2Space X]

namespace IsCanonicalDivisor

variable [ConnectedSpace X] {K : WeilDivisor X}

/-- **The degree of a canonical divisor is minus the Euler characteristic.** If a compact
connected Riemann surface `X` admits a finite holomorphic map to `ℙ¹`, then every canonical
divisor `K` of `X` has `deg K = -χ(X)`. -/
theorem degree_eq_neg_eulerChar_of_finiteHolomorphicMap (hK : IsCanonicalDivisor K)
    (f : FiniteHolomorphicMap X (OnePoint ℂ)) : WeilDivisor.degree K = -eulerChar X := by
  rw [hK.degree_eq_neg_two_mul_degree_add_ramificationDegree f,
    f.neg_two_mul_degree_add_ramificationDegree_eq_neg_eulerChar]

/-- **The degree of a canonical divisor is minus the Euler characteristic.** On a compact
connected Riemann surface, every canonical divisor `K` has `deg K = -χ(X)`. -/
theorem degree_eq_neg_eulerChar (hK : IsCanonicalDivisor K) :
    WeilDivisor.degree K = -eulerChar X := by
  obtain ⟨F, -⟩ := exists_finiteHolomorphicMap_degree_le_analyticGenus_add_one (X := X)
  exact hK.degree_eq_neg_eulerChar_of_finiteHolomorphicMap F

/-- On the Riemann sphere, the canonical divisor `-2[∞]` has degree `-2 = -χ(S²)`. -/
example : WeilDivisor.degree (-2 • WeilDivisor.ofPoint (∞ : OnePoint ℂ)) =
    -eulerChar (OnePoint ℂ) := by
  rw [isCanonicalDivisor_neg_two_infty.degree_eq_neg_two_of_sphere, eulerChar_onePoint,
    Complex.finrank_real_complex]
  norm_num

end IsCanonicalDivisor

end TauCeti.RiemannSurface
