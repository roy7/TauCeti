/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.LatticeQuotient
import TauCeti.Analysis.Complex.RiemannSurface.Differential.Residue.Duality
import TauCeti.Analysis.Complex.RiemannSurface.Differential.Torus.Genus
import TauCeti.Analysis.Complex.RiemannSurface.Divisor.Sphere.Basic
import TauCeti.Analysis.Complex.RiemannSurface.WeierstrassMap
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Combinatorics.Matroid.Init
import TauCeti.Analysis.Complex.RiemannSurface.Differential.Torus.Basic
import TauCeti.Analysis.Complex.RiemannSurface.Differential.NowhereVanishing
import TauCeti.Geometry.Manifold.Complex.StructureSheaf.Sphere
import TauCeti.Geometry.Manifold.Complex.StructureSheaf.Leray
import TauCeti.Geometry.Manifold.Complex.StructureSheaf.Dolbeault
import TauCeti.Analysis.Complex.Wirtinger.DolbeaultLemma
import TauCeti.Geometry.Manifold.Sheaf.Smooth.Cech
import TauCeti.Topology.Sheaves.Cech.OneVanishing
import TauCeti.Topology.Sheaves.Cech.DegreeOne
import TauCeti.Topology.Sheaves.Leray.Colimit
import TauCeti.Topology.Sheaves.Leray.One
import TauCeti.Topology.Sheaves.Cech.Functoriality
import TauCeti.Analysis.Complex.RiemannSurface.Differential.Canonical.EulerCharacteristic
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
import TauCeti.Analysis.Complex.RiemannSurface.Differential.Canonical.Existence
import TauCeti.Analysis.Complex.RiemannSurface.Differential.RiemannHurwitz
import TauCeti.Analysis.Complex.RiemannSurface.Differential.Cohomology
import TauCeti.Analysis.Complex.RiemannSurface.Differential.Sphere
import TauCeti.Analysis.Meromorphic.ResiduePairing
import TauCeti.Analysis.Contour.Residue.ChangeOfVariables
import TauCeti.Analysis.Complex.RiemannSurface.Divisor.Cohomology.Vanishing
import TauCeti.Analysis.Complex.RiemannSurface.Cohomology.FiniteDimensional
import TauCeti.Analysis.Complex.Wirtinger.Holomorphic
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
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Sphere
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
import TauCeti.Topology.Sheaves.SupportedCohomology.UnderlyingAbelian
import TauCeti.CategoryTheory.Sites.Homology
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Leray.Naturality
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Pullback
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Injective
import TauCeti.CategoryTheory.Preadditive.FreeYoneda
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Coefficients
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Comparison
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.MayerVietoris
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
import TauCeti.Geometry.Manifold.Algebra.Quotient
import TauCeti.Geometry.Manifold.Instances.Quotient
import TauCeti.Geometry.Manifold.IntegralCurve.Flow
import TauCeti.Geometry.Manifold.IntegralCurve.Extension
import TauCeti.Analysis.ODE.UniformTime
import TauCeti.Topology.Algebra.Module.BilinearForm
import TauCeti.Geometry.Manifold.Gluing.Basic
import TauCeti.Algebra.Homology.Functor.Resolution
import TauCeti.Algebra.Homology.EulerCharacteristic.ChainComplex
import TauCeti.Algebra.Homology.DerivedCategory.KProjective
import TauCeti.Algebra.Homology.HomologySequenceBiprod
import TauCeti.Algebra.Homology.ShortComplex.Limit
import TauCeti.CategoryTheory.Sites.IsSheafFor
import TauCeti.Topology.Sheaves.Flasque.Module
import TauCeti.Topology.Sheaves.Functors
import TauCeti.Topology.Sheaves.Flasque.Basic
import TauCeti.CategoryTheory.Abelian.DiagramLemmas.CokernelComp
import TauCeti.CategoryTheory.Sites.SheafCohomology.LongExactSequence
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Glue
import TauCeti.AlgebraicTopology.FundamentalGroupoid.CoverGeneration
import TauCeti.Topology.Homotopy.DeformationRetract
import TauCeti.Topology.Homeomorph.Extend
import TauCeti.Topology.CWComplex.Classical.Skeleton.CellDeformation
import TauCeti.AlgebraicTopology.Sphere.CubeQuotient
import TauCeti.Topology.CWComplex.Classical.Trans
import TauCeti.Topology.CWComplex.Comparison
import TauCeti.Topology.Covering.Comp
import TauCeti.Topology.Maps.FiniteSheets
import TauCeti.Topology.Covering.Homeomorph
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
import TauCeti.Geometry.Manifold.Algebra.LieGroup
import TauCeti.Geometry.Manifold.ModelTransport.Diffeomorph
import TauCeti.Geometry.Manifold.Immersion.LocalDiffeomorph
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
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Composition
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import TauCeti.Topology.VectorBundle.Trivialization
import TauCeti.Geometry.Manifold.MFDeriv.NormedSpace
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Preferred
import TauCeti.Geometry.Manifold.ContMDiff.RestrictScalars
import TauCeti.Geometry.Manifold.ModelWithCorners.RestrictScalars.Chart
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Geometry.Manifold.Immersion.Basic
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Topology.Algebra.Module.FiniteDimension
import TauCeti.Topology.OpenPartialHomeomorph.Composition
import TauCeti.Logic.Equiv.PartialEquiv
import TauCeti.Geometry.Manifold.ContMDiff.Subtype
import TauCeti.CategoryTheory.Limits.Constructions.EventuallyConstant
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
import TauCeti.Topology.IsLocalHomeomorph.Basic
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
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.Algebra.Module.LocalizedModule.Map
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.EqToHom
import TauCeti.CategoryTheory.Limits.Shapes.BinaryProducts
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
import TauCeti.CategoryTheory.Sites.Whiskering
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.Algebra.Homology.ShortComplex.FunctorCategory
import TauCeti.CategoryTheory.Sites.Abelian.LocallySurjective
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.Presheaf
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
import TauCeti.Topology.Algebra.Group.Quotient.Basic
import TauCeti.Topology.Algebra.GroupAction.Quotient
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Data.Fin.PartialProd
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.LinearAlgebra.Dual.FiniteProjective
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.Topology.Discrete
import TauCeti.Data.Setoid.Basic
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
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Checks of Riemann–Roch, Serre duality and the genus in genus one

These examples check the cohomology of divisor sheaves on a compact connected Hausdorff Riemann
surface `X` of analytic genus `g_an = dim H¹(X, 𝒪) = 1`, with the Riemann sphere `ℙ¹` for
contrast, and both genus formulas on the Weierstrass double cover of a complex torus `ℂ / L`.

* On `ℙ¹`, `𝒪` has `(h⁰, h¹) = (1, 0)` and every canonical divisor has degree `-2`. On `X`, `𝒪`
  has `(h⁰, h¹) = (1, 1)` and every canonical divisor has degree `0`. So Riemann–Roch for `𝒪` on
  `X` reads `1 - 1 = 0 + 1 - 1`, and without `h¹` it would read `1 = 0`.
* `𝒪` has degree `0 = 2 g - 2` on `X`, and `H¹(X, 𝒪) ≠ 0`. So the vanishing of `H¹(𝒪(D))` for
  `deg D > 2 g - 2` (`TauCeti.RiemannSurface.subsingleton_divisorCechCohomology_one_of_degree_gt`)
  fails at `deg D = 2 g - 2`. The divisor sheaf `𝒪(D)` of a divisor of degree one has
  `(h⁰, h¹) = (1, 0)`.
* The Weierstrass map `℘ : ℂ / L → ℙ¹` (`PeriodPair.weierstrassSphereMap`) has degree `2`. Its
  ramification degree `4` comes from the canonical-divisor form `deg K = -2 deg f + deg R_f` of
  Riemann–Hurwitz with `deg K = 0` (`PeriodPair.ramificationDegree_weierstrassSphereMap`), and the
  ramification sits at the four half periods
  (`PeriodPair.setOf_one_lt_localMultiplicity_weierstrassSphereMap`). The last example checks
  these invariants against both genus formulas: the analytic genus of `ℂ / L` is `1`
  (`TauCeti.RiemannSurface.analyticGenus_torus`), and the canonical-divisor form reads
  `2 g_an - 2 = -2 · 2 + 4`; its topological genus is `1` (`Submodule.genus_orbitRelQuotient`),
  and the topological form `2 - 2 g = χ = 2 deg f - deg R_f` reads `0 = 2 · 2 - 4`.

## References

* Otto Forster, *Lectures on Riemann Surfaces*, Graduate Texts in Mathematics 81, Springer, 1981,
  §§16–17.
-/

open CategoryTheory Opposite TauCeti.AlgebraicGeometry TauCeti.RiemannSurface
open scoped Manifold

variable {X : Type} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [T2Space X] [ConnectedSpace X]

/-! ### `𝒪` on `ℙ¹` and in genus one -/

/-- **`𝒪` has `(h⁰, h¹) = (1, 0)` on `ℙ¹` and `(1, 1)` in genus one; canonical divisors have degree
`-2` on `ℙ¹` and `0` in genus one.** -/
example (hX : analyticGenus X = 1) {K : WeilDivisor (OnePoint ℂ)} (hK : IsCanonicalDivisor K)
    {K' : WeilDivisor X} (hK' : IsCanonicalDivisor K') :
    Module.finrank ℂ ((divisorSheaf (0 : WeilDivisor (OnePoint ℂ))).obj.obj (op ⊤)) = 1 ∧
      Module.finrank ℂ (divisorCechCohomology (0 : WeilDivisor (OnePoint ℂ)) 1) = 0 ∧
      WeilDivisor.degree K = -2 ∧
      Module.finrank ℂ ((divisorSheaf (0 : WeilDivisor X)).obj.obj (op ⊤)) = 1 ∧
      Module.finrank ℂ (divisorCechCohomology (0 : WeilDivisor X) 1) = 1 ∧
      WeilDivisor.degree K' = 0 := by
  refine ⟨finrank_divisorSheaf_zero, finrank_divisorCechCohomology_zero_one_sphere,
    hK.degree_eq_neg_two_of_sphere, finrank_divisorSheaf_zero, ?_, ?_⟩
  · rw [← analyticGenus_eq_finrank_divisorCechCohomology, hX]
  · rw [hK'.degree_eq_two_mul_analyticGenus_sub_two, hX]
    norm_num

/-- **Riemann–Roch needs `h¹`.** In genus one, `h⁰(𝒪) = 1` while `deg 0 + 1 - g_an = 0`. -/
example (hX : analyticGenus X = 1) :
    (Module.finrank ℂ ((divisorSheaf (0 : WeilDivisor X)).obj.obj (op ⊤)) : ℤ) ≠
      WeilDivisor.degree (0 : WeilDivisor X) + 1 - analyticGenus X := by
  rw [finrank_divisorSheaf_zero, map_zero, hX]
  norm_num

/-! ### The vanishing threshold `deg D > 2 g - 2` -/

/-- **The vanishing threshold is strict.** In genus one, `𝒪` has degree `0 = 2 g_an - 2`, and
`H¹(𝒪)` is not zero. -/
example (hX : analyticGenus X = 1) :
    WeilDivisor.degree (0 : WeilDivisor X) = 2 * (analyticGenus X : ℤ) - 2 ∧
      ¬ Subsingleton (divisorCechCohomology (0 : WeilDivisor X) 1) :=
  ⟨by simp [hX], not_subsingleton_iff_nontrivial.mpr <| Module.nontrivial_of_finrank_eq_succ
    (n := 0) (by rw [← analyticGenus_eq_finrank_divisorCechCohomology, hX])⟩

/-- **A divisor of degree one has `(h⁰, h¹) = (1, 0)` in genus one**: its degree is
`1 > 2 g_an - 2 = 0`. -/
example (hX : analyticGenus X = 1) {D : WeilDivisor X} (hD : WeilDivisor.degree D = 1) :
    Module.finrank ℂ ((divisorSheaf D).obj.obj (op ⊤)) = 1 ∧
      Module.finrank ℂ (divisorCechCohomology D 1) = 0 := by
  have hgt : 2 * (analyticGenus X : ℤ) - 2 < WeilDivisor.degree D := by simp [hX, hD]
  have h0 := finrank_divisorSheaf_of_degree_gt hgt
  have := subsingleton_divisorCechCohomology_one_of_degree_gt hgt
  rw [hD, hX] at h0
  exact ⟨by omega, Module.finrank_zero_of_subsingleton⟩

/-! ### The Weierstrass double cover -/

/-- **`℘` agrees with both genus formulas.** The Weierstrass map `℘ : ℂ / L → ℙ¹` has degree `2`
and ramification degree `4`. With `g_an = 1` (`TauCeti.RiemannSurface.analyticGenus_torus`) the
canonical-divisor form of Riemann–Hurwitz reads `2 g_an - 2 = -2 · 2 + 4`, and with the topological
genus `g = 1` (`Submodule.genus_orbitRelQuotient`) the topological form reads
`2 - 2 g = 2 · 2 - 4`. -/
example (L : PeriodPair) :
    2 * (analyticGenus (AddAction.orbitRel.Quotient L.lattice ℂ) : ℤ) - 2 =
        -2 * (degree L.weierstrassSphereMap : ℤ) + ramificationDegree L.weierstrassSphereMap ∧
      2 - 2 * (genus (AddAction.orbitRel.Quotient L.lattice ℂ) : ℤ) =
        2 * (degree L.weierstrassSphereMap : ℤ) - ramificationDegree L.weierstrassSphereMap := by
  rw [analyticGenus_torus, Submodule.genus_orbitRelQuotient, L.degree_weierstrassSphereMap,
    L.ramificationDegree_weierstrassSphereMap]
  norm_num
