/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicTopology.EilenbergMacLane.HomotopyEquiv
public import TauCeti.AlgebraicTopology.UniversalCover.Torus.EilenbergMacLane
public import TauCeti.Geometry.Lie.CartanThreeForm
public import TauCeti.Geometry.Lie.Prod
public import TauCeti.RepresentationTheory.SU2.Basic
public import TauCeti.RepresentationTheory.SU2.LieGroup
public import TauCeti.Topology.Algebra.CliffordAlgebra.Spin.HomotopyGroup
public import TauCeti.Topology.Algebra.Quaternion.Unitary.HomotopyGroup
import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Geometry.Manifold.IsManifold.Basic
import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.Basic.Complex.Basic
import TauCeti.Geometry.Manifold.DeRham.Integration.Homotopy
import TauCeti.Geometry.Lie.LeftInvariantForm
import TauCeti.Topology.Algebra.CliffordAlgebra.Spin.Compact
import TauCeti.Topology.Algebra.CliffordAlgebra.Spin.ReflectionPair
import TauCeti.Topology.Algebra.CliffordAlgebra.Spin.Basic
import TauCeti.Topology.Algebra.CliffordAlgebra.Spin.Real.UnitLevel
import TauCeti.Topology.Algebra.CliffordAlgebra.RealForm
import TauCeti.LinearAlgebra.CliffordAlgebra.Spin.DoubleCover
import TauCeti.LinearAlgebra.CliffordAlgebra.Lipschitz.Kernel
import TauCeti.LinearAlgebra.CliffordAlgebra.CartanDieudonne
import TauCeti.LinearAlgebra.CliffordAlgebra.ReflectionLift
import TauCeti.LinearAlgebra.QuadraticForm.SpecialOrthogonal.LowRank
import TauCeti.Geometry.Lie.Subgroup.SpecialLinear
import TauCeti.Analysis.Matrix.UnitaryGroup.CircleCover
import TauCeti.Geometry.Manifold.DeRham.HomotopyInvariance
import TauCeti.Geometry.Manifold.DeRham.PoincarePairing.Basic
import TauCeti.Geometry.Manifold.DifferentialForm.Integration.Positivity
import TauCeti.LinearAlgebra.Density.Orientation
import TauCeti.AlgebraicTopology.UniversalCover.Circle.EilenbergMacLane
import TauCeti.AlgebraicTopology.UniversalCover.Circle.HigherHomotopy
import TauCeti.Topology.Homotopy.HomotopyGroup.TopologicalVectorSpace
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.Isomorphism
import TauCeti.AlgebraicTopology.Singular.Cubical.Based.HomotopyClass
import TauCeti.AlgebraicTopology.Singular.Cubical.Based.Retraction
import TauCeti.AlgebraicTopology.Homotopy.LoopSpace.ReducedHomology
import TauCeti.Topology.PathSpace.Moore.Comparison.Trans
import TauCeti.Topology.UnitInterval.NNReal
import TauCeti.Analysis.Quaternion.Basic
import TauCeti.AlgebraicTopology.Singular.Cubical.CoherentHomotopy
import TauCeti.Topology.Homotopy.HomotopyGroup.TransAt
import TauCeti.Geometry.Manifold.DifferentialForm.Squared
import TauCeti.Geometry.Manifold.DifferentialForm.Integration.Regularity
import TauCeti.Geometry.Manifold.DifferentialForm.Integration.Pullback
import TauCeti.Geometry.Manifold.DifferentialForm.Integration.CompactSupport
import TauCeti.Geometry.Manifold.DifferentialForm.Integration.Operations
import TauCeti.Geometry.Manifold.DifferentialForm.Integration.Chart.Basis
import TauCeti.MeasureTheory.Integral.Bochner.Alternating
import TauCeti.Geometry.Manifold.DifferentialForm.Naturality
import TauCeti.Geometry.Manifold.DifferentialForm.Wedge.Smooth.Bundle
import TauCeti.Geometry.Manifold.DifferentialForm.Continuity
import TauCeti.Geometry.Manifold.VectorBundle.ContinuousAlternatingMap
import TauCeti.Analysis.Calculus.DifferentialForm.Regularity
import TauCeti.Analysis.Calculus.ContDiff.ContinuousAlternatingMap
import TauCeti.Analysis.Calculus.ContDiff.ContinuousMultilinearMap
import TauCeti.Analysis.Calculus.ContDiff.LinearIsometry
import TauCeti.Geometry.Manifold.DifferentialForm.Pullback.Chart
import TauCeti.Geometry.Manifold.DifferentialForm.Chart
import TauCeti.Analysis.Calculus.DifferentialForm.Const
import TauCeti.Analysis.Calculus.DifferentialForm.Pullback.Basic
import TauCeti.Analysis.Calculus.DifferentialForm.Basic
import TauCeti.Topology.VectorBundle.ContinuousAlternatingMap
import TauCeti.Analysis.Normed.Module.Alternating.Wedge
import TauCeti.Analysis.Normed.Module.Alternating.Curry
import TauCeti.Topology.Algebra.Module.Alternating.Wedge.Assoc
import TauCeti.Topology.Algebra.Module.Alternating.Basic
import TauCeti.Geometry.Sphere.Circle
import TauCeti.Topology.CWComplex.Classical.Sphere.Basic
import TauCeti.AlgebraicTopology.Singular.ModuleChains.Contractible
import TauCeti.AlgebraicTopology.Singular.Cubical.Normalization
import TauCeti.AlgebraicTopology.Singular.Cubical.Cone
import TauCeti.Topology.Algebra.ContinuousMonoidHom.Descent
import TauCeti.LinearAlgebra.CliffordAlgebra.BaseChange.Basic
import TauCeti.Geometry.Manifold.Orientation.Pullback
import TauCeti.Analysis.Calculus.ContDiff.FTaylorSeries
import TauCeti.Analysis.Calculus.UniformLimitsDeriv
import TauCeti.Geometry.Manifold.Boundary.Basic
import TauCeti.MeasureTheory.Function.L1Space.Integrable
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
import TauCeti.Topology.Algebra.OrthogonalGroup
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.HomotopyInvariance
import TauCeti.AlgebraicTopology.SimplicialObject.ChainHomotopy
import TauCeti.AlgebraicTopology.Singular.Homotopy.Basic
import TauCeti.AlgebraicTopology.Singular.Contractible
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Terminal
import TauCeti.AlgebraicTopology.Singular.Basic
import TauCeti.MeasureTheory.Measure.Haar.OfBasis
import TauCeti.LinearAlgebra.QuadraticForm.SpecialOrthogonal.Orbit
import TauCeti.Algebra.Lie.Cohomology.CartanThreeForm
import TauCeti.Geometry.Lie.Exponential.Matrix.SpecialLinear
import TauCeti.Analysis.Normed.Algebra.MatrixExponential
import TauCeti.Geometry.Manifold.ContMDiff.MFDeriv
import TauCeti.Geometry.Lie.Subgroup.Unitary.Basic
import TauCeti.Geometry.Lie.Exponential.Unitary
import TauCeti.Analysis.Normed.Algebra.Logarithm.Inverse
import TauCeti.Analysis.Normed.Algebra.Logarithm.Basic
import TauCeti.Geometry.Lie.Faithfulness
import TauCeti.Geometry.Lie.Tangent.Hom
import TauCeti.Data.SignType.Cardinality
import TauCeti.Algebra.Homology.HomologySequenceBiprod
import TauCeti.AlgebraicTopology.UniversalCover.Circle.FundamentalGroup
import TauCeti.Algebra.Group.ZMultiples
import TauCeti.AlgebraicTopology.UniversalCover.Deck.FundamentalGroup.Basic
import TauCeti.Algebra.Group.MulOpposite
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Quotient.Covering
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Quotient.Basic
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Fiber.Transport
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Quotient.ActingGroup
import TauCeti.Topology.Homotopy.HomotopyGroup.Covering
import TauCeti.Topology.Homotopy.GenLoop.Covering
import TauCeti.AlgebraicTopology.FundamentalGroup.HomotopyEquiv
import TauCeti.AlgebraicTopology.FundamentalGroup.Product
import TauCeti.AlgebraicTopology.Homotopy.Relative.Skeleton
import TauCeti.Topology.CWComplex.Classical.Skeleton.Compression
import TauCeti.Analysis.Convex.Radial.Push
import TauCeti.Analysis.Convex.Gauge.Translate
import TauCeti.Analysis.LocallyConvex.Bounded
import TauCeti.Topology.CWComplex.Classical.Skeleton.CellDeformation
import TauCeti.Topology.Homotopy.AvoidPoint
import TauCeti.AlgebraicTopology.Sphere.CubeQuotient
import TauCeti.Topology.Covering.Quotient
import TauCeti.Topology.Covering.Comp
import TauCeti.Topology.Maps.FiniteSheets
import TauCeti.Topology.Covering.Homeomorph
import TauCeti.AlgebraicTopology.Homotopy.Relative.ConnectedMap
import TauCeti.Topology.Homotopy.Extension.Cube
import TauCeti.AlgebraicTopology.Homotopy.Relative.Exact
import TauCeti.AlgebraicTopology.Homotopy.Relative.Compression
import TauCeti.Analysis.InnerProductSpace.PiL2
import TauCeti.Analysis.Normed.Lp.MeasurableSpace
import TauCeti.Topology.CWComplex.Classical.CompactSupport
import TauCeti.Topology.UnitInterval.PathConnected
import TauCeti.Topology.Homotopy.HomotopyGroup.HomotopyEquiv
import TauCeti.Topology.Homotopy.Cube.OpenBox
import TauCeti.Topology.Homotopy.HomotopyGroup.Basic
import TauCeti.Topology.Homotopy.HomotopyGroup.Homotopy
import TauCeti.Topology.Homotopy.GenLoop.Homotopic
import TauCeti.Topology.Homotopy.Homotopic.With
import TauCeti.Geometry.Convex.ConvexSpace.PathConnectedSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.ContractibleSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.LocallyPathConnectedSpaceStdSimplex
import TauCeti.Topology.Algebra.NormalizeWeights
import TauCeti.Topology.CWComplex.Classical.OpenCells.Basic
import TauCeti.Topology.CWComplex.Classical.Quotient
import TauCeti.Topology.Homotopy.Extension.Ball
import TauCeti.Algebra.Homology.ModuleCat.Biprod
import TauCeti.CategoryTheory.Abelian.CommSq.Basic
import TauCeti.AlgebraicTopology.SimplicialSet.Horn
import TauCeti.CategoryTheory.Monoidal.Closed.Cartesian
import TauCeti.CategoryTheory.Monoidal.Closed.Curry
import TauCeti.LinearAlgebra.QuadraticForm.Witt.Cancellation
import TauCeti.Algebra.Lie.Orthogonal.Basic
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.Analysis.Normed.Module.Ball.Action
import TauCeti.AlgebraicTopology.Sphere.Puncture
import TauCeti.Topology.Algebra.SeparationQuotient.Basic
import TauCeti.LinearAlgebra.Orientation.Basic
import TauCeti.Analysis.Convex.Measure
import TauCeti.Analysis.Normed.Module.Ball
import TauCeti.Analysis.Normed.Module.RCLike.Real
import TauCeti.Analysis.Normed.Operator.Mul
import TauCeti.Geometry.Lie.Subgroup.Atlas
import TauCeti.Geometry.Lie.Subgroup.CartanChart
import TauCeti.Geometry.Lie.Subgroup.LocalSeparation
import TauCeti.Geometry.Lie.Subgroup.LimitCriterion
import TauCeti.Geometry.Lie.Adjoint.Infinitesimal
import TauCeti.Geometry.Lie.Adjoint.Smooth
import TauCeti.Geometry.Lie.Adjoint.Exponential.Basic
import TauCeti.Topology.Homeomorph.Semiconj
import TauCeti.Geometry.Lie.Subgroup.Immersion
import TauCeti.Geometry.Lie.Subgroup.LieGroup
import TauCeti.Geometry.Lie.Subgroup.TranslatedChart
import TauCeti.Geometry.Lie.Exponential.Classification
import TauCeti.Geometry.Lie.Exponential.Trotter
import TauCeti.Analysis.Calculus.Deriv.Slope
import TauCeti.Geometry.Lie.Exponential.Derivative.Log
import TauCeti.Geometry.Lie.Exponential.Derivative.Basic
import TauCeti.Geometry.Lie.Exponential.Smoothness
import TauCeti.Analysis.ODE.SmoothParameter
import TauCeti.Analysis.Calculus.ImplicitFunction.Basic
import TauCeti.Analysis.Calculus.ContinuousMap.Basic
import TauCeti.Geometry.Lie.Exponential.ParameterDependence
import TauCeti.Analysis.Calculus.Deriv.ContinuousLinearMap
import TauCeti.Geometry.Manifold.IntegralCurve.Basic
import TauCeti.Geometry.Manifold.VectorBundle.Pullback
import TauCeti.Topology.VectorBundle.RestrictScalars
import TauCeti.Topology.FiberBundle.Pullback.Atlas
import TauCeti.Geometry.Lie.InvariantVectorField.Basic
import TauCeti.Geometry.Manifold.VectorField.LieBracket
import TauCeti.Geometry.Manifold.VectorField.Regularity
import TauCeti.Geometry.Manifold.MFDeriv.Constancy
import TauCeti.Geometry.Manifold.VectorBundle.LocalFrame
import TauCeti.Topology.PartialHomeomorph.Basic
import TauCeti.Analysis.Calculus.FDeriv.Det.Basic
import TauCeti.Topology.Algebra.Module.Alternating.TopDegree
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Composition
import TauCeti.Geometry.Manifold.ContMDiff.Defs
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import TauCeti.Topology.VectorBundle.Trivialization
import TauCeti.Geometry.Manifold.MFDeriv.NormedSpace
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Preferred
import TauCeti.Geometry.Manifold.Algebra.SMul.Basic
import TauCeti.Geometry.Manifold.ContMDiff.RestrictScalars
import TauCeti.Geometry.Manifold.ModelWithCorners.RestrictScalars.Chart
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Analysis.Convex.Segment.Basic
import TauCeti.Topology.Algebra.Star.Unitary
import TauCeti.Analysis.Matrix.UnitaryGroup.Basic
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.Geometry.Lie.Exponential.OneParameter
import TauCeti.Analysis.Calculus.FDeriv.Submodule
import TauCeti.Analysis.Complex.Circle.Basic
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
import TauCeti.Analysis.Calculus.InverseFunctionTheorem
import TauCeti.Analysis.Calculus.ContinuousLinearMapInverse
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.AlgebraicTopology.FundamentalGroup.Basic
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Basic
import TauCeti.CategoryTheory.Monoidal.Closed.InternalCurrying
import TauCeti.CategoryTheory.Subfunctor.Basic
import TauCeti.Analysis.Normed.Algebra.NoSmallSubgroups
import TauCeti.LinearAlgebra.CliffordAlgebra.VectorNormalizer.Action
import TauCeti.LinearAlgebra.QuadraticForm.Signature
import TauCeti.LinearAlgebra.Submodule.Prod.Basic
import TauCeti.LinearAlgebra.CliffordAlgebra.Prod.Basic
import TauCeti.LinearAlgebra.CliffordAlgebra.VolumeElement.Basic
import TauCeti.LinearAlgebra.CliffordAlgebra.Basic
import TauCeti.LinearAlgebra.ExteriorAlgebra.Dimension
import TauCeti.LinearAlgebra.QuadraticForm.Standard
import TauCeti.Algebra.Lie.SkewAdjoint
import TauCeti.Algebra.Lie.Dual
import TauCeti.Algebra.Lie.Schur
import TauCeti.Algebra.Lie.Weights.Central
import TauCeti.LinearAlgebra.QuadraticForm.CartanDieudonne.Basic
import TauCeti.LinearAlgebra.Matrix.OrthogonalGroup.QuadraticForm
import TauCeti.LinearAlgebra.BilinearForm.Dual.Basis
import TauCeti.LinearAlgebra.Matrix.ToQuadraticForm
import TauCeti.LinearAlgebra.Matrix.OrthogonalGroup.Basic
import TauCeti.GroupTheory.Abelianization.Basic
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.Algebra.Homology.Embedding.Restriction.Homology
import TauCeti.LinearAlgebra.CliffordAlgebra.Grading
import TauCeti.LinearAlgebra.CliffordAlgebra.VolumeElement.Reverse
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.Algebra.Module.LocalizedModule.Map
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.Algebra.Group.PowMonoidHom
import TauCeti.Algebra.Star.PartialIsometry
import TauCeti.Logic.Function.Fiber
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.Topology.Category.TopCat.Opens
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.Algebra.Homology.ShortComplex.ModuleCat
import TauCeti.LinearAlgebra.Dimension.FinrankOne
import TauCeti.GroupTheory.Perm.Fin
import TauCeti.LinearAlgebra.QuadraticForm.PosDef
import TauCeti.LinearAlgebra.BilinearForm.PosSemidef
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Elementary
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.Algebra.BigOperators.Finset.Pairs
import TauCeti.Data.Set.Lattice
import TauCeti.LinearAlgebra.Prod
import TauCeti.RingTheory.RootsOfUnity.Basic
import TauCeti.Topology.PathComponent
import TauCeti.LinearAlgebra.Quotient.Prod
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.Topology.Algebra.ContinuousMonoidHom.QuotientKerEquiv
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.Topology.Algebra.Module.ModuleTopology
import TauCeti.LinearAlgebra.Dual.FiniteProjective
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.Algebra.Polynomial.Laurent.Basic
import TauCeti.Data.Matrix.Basis
import TauCeti.LinearAlgebra.LinearEquiv.Basic
import TauCeti.Algebra.BigOperators.Finset.Fiber.Basic
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Algebra.Group.Prod
import TauCeti.Algebra.Lie.GeneralLinear.Basic
import TauCeti.Algebra.Lie.Matrix.Single
import TauCeti.Data.Fin.Tuple.Basic
import TauCeti.Data.Fin.SuccAbove
import TauCeti.LinearAlgebra.UnitaryGroup
import TauCeti.LinearAlgebra.CrossProduct
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.LinearAlgebra.Determinant.Basic
import TauCeti.LinearAlgebra.BilinearForm.Basic
import TauCeti.LinearAlgebra.QuadraticForm.Basic
import TauCeti.LinearAlgebra.Determinant.Prod
import TauCeti.LinearAlgebra.Multilinear.Span
import TauCeti.LinearAlgebra.Matrix.Adjugate.Basic
import TauCeti.LinearAlgebra.Matrix.Module
import TauCeti.LinearAlgebra.Matrix.ConjTranspose
import TauCeti.Data.Nat.Factorial.Basic
import TauCeti.Data.Matrix.Basic
import TauCeti.GroupTheory.Perm.Basic
import TauCeti.Data.Int.Cast.Basic
import TauCeti.Data.Fin.Basic
import TauCeti.GroupTheory.QuotientGroup.KerEquiv
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Checks of the torus criterion on tori, `SU(2)` and `SO(3)`

The torus criterion `TauCeti.Lie.isAspherical_iff_exists_continuousMulEquiv_torus` says that a
compact connected Lie group is aspherical exactly when it is isomorphic, as a topological group,
to a torus `(S¹)ʳ`. This file checks it, and the computations of `π₃` it rests on, on tori and
on the groups `SU(2)`, `SU(2) × SU(2)` and `SO(3)`.

* **Tori.** `Fin r → Circle` is aspherical (`Circle.isAspherical_pi`) and is a torus: both sides
  hold. In particular its third homotopy group vanishes.
* **`SU(2)` and `SU(2) × SU(2)`.** `SU(2)` is the three-sphere
  (`TauCeti.specialUnitaryGroupTwoHomeomorphSphere`), so `π₃(SU(2)) ≅ ℤ`
  (`TauCeti.specialUnitaryGroupTwoHomotopyGroupThreeMulEquivInt`), and
  `π₃(SU(2) × SU(2)) ≅ ℤ²`
  (`TauCeti.specialUnitaryGroupTwoProdHomotopyGroupThreeMulEquiv`). Both are
  proved in `TauCeti.Topology.Algebra.Quaternion.Unitary.HomotopyGroup`. The two factors of
  `ℤ²` come from the root subgroups `SU(2) × 1` and `1 × SU(2)`, since the slice inclusion
  `g ↦ (g, 1)` sends a class `a` to the product of `a` with the trivial class
  (`HomotopyGroup.map_prodMk_const`). The two root homomorphisms
  `g ↦ (g, 1)` and `g ↦ (1, g)` of the Lie group `SU(2) × SU(2)` are detected by the Cartan
  three-form: each has injective differential, since the projection to its factor undoes it
  (`TauCeti.Lie.lieMap_fst_lieMap_inl`, `TauCeti.Lie.lieMap_snd_lieMap_inr`), and `𝔰𝔲(2)` is not
  abelian (`TauCeti.SU2.not_isLieAbelian_leftInvariantDerivation`). So each pulls the Cartan
  three-form `ω` of an anisotropic invariant form, such as the Killing form, back to a nonzero
  form `f^*ω` on `𝔰𝔲(2)` (`LinearMap.BilinMap.cartanThreeForm_compLinearMap_ne_zero`), whose
  left-invariant extension is a volume form on `SU(2)` with nonzero integral, and neither
  homomorphism is null-homotopic
  (`ContMDiffMonoidMorphism.not_nullhomotopic_of_injective_lieMap`).
* **`SO(3)`.** `SO(3)` is doubly covered by the simply connected group `Spin(3) ≅ S³`, so the
  torus factor of its finite cover is trivial. A covering map is bijective on the homotopy groups
  in degrees at least two, so `π₃(SO(3)) ≅ π₃(S³) ≅ ℤ` at every base point
  (`TauCeti.specialOrthogonalGroupThreeHomotopyGroupThreeMulEquivInt`), while
  `π₂(SO(3)) = 0` (`TauCeti.subsingleton_homotopyGroup_specialOrthogonalGroup_three`). Hence
  `SO(3)` is not aspherical (`TauCeti.not_isAspherical_specialOrthogonalGroup_three`), and it is
  not a torus, since tori are aspherical: both sides fail.
  The computation of `π₃(SO(3))` and the failure of asphericity are proved with the other
  homotopy groups of `SO(3)` in `TauCeti.Topology.Algebra.CliffordAlgebra.Spin.HomotopyGroup`.

The Lie group hypothesis of the criterion is checked on the product `ℕ → Circle` of countably
many circles by `Circle.isEmpty_pi_mulEquiv_pi` and `TauCeti.not_lieGroup_pi_circle`: it is
aspherical but not a torus, and it is not a Lie group.

## References

* J.-F. Barraud, M. Damian, V. Humilière, A. Oancea, *Floer homology with DG coefficients.
  Applications to cotangent bundles*, arXiv:2404.07953, §6.4 (Example 6.30 and the proof of
  Proposition 6.31).
* T. Bröcker, T. tom Dieck, *Representations of Compact Lie Groups*, Springer GTM 98 (1985),
  Chapters I and V.
-/

public section

noncomputable section

open Matrix
open scoped Topology Topology.Homotopy

namespace TauCeti

/-! ### Tori -/

/-- **Tori**: a torus `Fin r → Circle` is aspherical and is a torus, so both sides of the torus
criterion hold. -/
example (r : ℕ) : IsAspherical (Fin r → Circle) 1 ∧
    ∃ s : ℕ, Nonempty ((Fin r → Circle) ≃ₜ* (Fin s → Circle)) :=
  ⟨Circle.isAspherical_pi 1, r, ⟨ContinuousMulEquiv.refl _⟩⟩

/-- **The third homotopy group of a torus vanishes**, so the Cartan three-form, which vanishes on
a torus, has nothing to detect there. -/
example (r : ℕ) : Subsingleton (π_ 3 (Fin r → Circle) 1) :=
  (Circle.isAspherical_pi 1).subsingleton_homotopyGroup 1

/-! ### The groups `SU(2)` and `SU(2) × SU(2)` -/

/-- **`π₃(SU(2)) ≅ ℤ`**, at every base point: `SU(2)` is the three-sphere, the unit sphere of the
quaternions. -/
example (g : SU2) : Nonempty (π_ 3 SU2 g ≃* Multiplicative ℤ) :=
  ⟨specialUnitaryGroupTwoHomotopyGroupThreeMulEquivInt g⟩

/-- **`π₃(SU(2) × SU(2)) ≅ ℤ²`**, at every base point: the homotopy groups of a product are the
products of the homotopy groups of the factors. -/
example (g h : SU2) :
    Nonempty (π_ 3 (SU2 × SU2) (g, h) ≃* Multiplicative ℤ × Multiplicative ℤ) :=
  ⟨specialUnitaryGroupTwoProdHomotopyGroupThreeMulEquiv g h⟩

section RootHomomorphisms

-- Use the operator-norm topology under which `GL(2, ℂ)` is a Lie group, as in
-- `TauCeti.RepresentationTheory.SU2.LieGroup`.
attribute [local instance 100] LieRing.ofAssociativeRing
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  TauCeti.normedAlgebraRatOfReal
attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField

open scoped ContDiff _root_.Manifold Matrix.Norms.Operator

-- An anisotropic bilinear form `B` on the Lie algebra `𝔤` of `SU(2) × SU(2)` invariant under the
-- adjoint action, such as its negative-definite Killing form or a positive-definite invariant
-- inner product, whose Cartan three-form `ω` the root homomorphisms pull back.
variable (B : LinearMap.BilinForm ℝ (LeftInvariantDerivation
    (𝓘(ℝ, SU2.lieAlgebra.toSubmodule).prod 𝓘(ℝ, SU2.lieAlgebra.toSubmodule))
    (GLSpecialUnitary (Fin 2) ℂ × GLSpecialUnitary (Fin 2) ℂ)))
  (hB : ∀ x y z : LeftInvariantDerivation
    (𝓘(ℝ, SU2.lieAlgebra.toSubmodule).prod 𝓘(ℝ, SU2.lieAlgebra.toSubmodule))
    (GLSpecialUnitary (Fin 2) ℂ × GLSpecialUnitary (Fin 2) ℂ), B ⁅x, y⁆ z = -B y ⁅x, z⁆)
  (hani : B.toQuadraticMap.Anisotropic)

/-- **The root homomorphism `f : g ↦ (g, 1)` of `SU(2) × SU(2)` is detected by the Cartan
three-form.** Its differential `df` is injective, since the projection to the first factor undoes
it, and `𝔰𝔲(2)` is not abelian, so the Cartan three-form `ω` of an anisotropic invariant form
pulls back along `df` to a nonzero form `f^*ω` on `𝔰𝔲(2)`. Its left-invariant extension to `SU(2)`
is then a volume form with nonzero integral, so `f` is not null-homotopic. -/
example : (B.cartanThreeForm hB).compLinearMap
      (lieMap (ContMDiffMonoidMorphism.inl (I := 𝓘(ℝ, SU2.lieAlgebra.toSubmodule))
        (I' := 𝓘(ℝ, SU2.lieAlgebra.toSubmodule)) (n := ∞) (G := GLSpecialUnitary (Fin 2) ℂ)
        (G' := GLSpecialUnitary (Fin 2) ℂ))).toLinearMap ≠ 0 ∧
    ¬(ContinuousMap.ofClass (ContMDiffMonoidMorphism.inl
      (I := 𝓘(ℝ, SU2.lieAlgebra.toSubmodule))
      (I' := 𝓘(ℝ, SU2.lieAlgebra.toSubmodule)) (n := ∞) (G := GLSpecialUnitary (Fin 2) ℂ)
      (G' := GLSpecialUnitary (Fin 2) ℂ))).Nullhomotopic := by
  -- The projection to the factor undoes the inclusion on Lie algebras, so its differential is
  -- injective.
  have hinj : Function.Injective (lieMap (ContMDiffMonoidMorphism.inl
      (I := 𝓘(ℝ, SU2.lieAlgebra.toSubmodule)) (I' := 𝓘(ℝ, SU2.lieAlgebra.toSubmodule))
      (n := ∞) (G := GLSpecialUnitary (Fin 2) ℂ) (G' := GLSpecialUnitary (Fin 2) ℂ))) :=
    fun X Y h ↦ by simpa using congrArg (lieMap ContMDiffMonoidMorphism.fst) h
  exact ⟨B.cartanThreeForm_compLinearMap_ne_zero hani hinj
      SU2.not_isLieAbelian_leftInvariantDerivation,
    ContMDiffMonoidMorphism.not_nullhomotopic_of_injective_lieMap _ SU2.finrank_lieAlgebra
      SU2.not_isLieAbelian_leftInvariantDerivation hinj⟩

/-- **The root homomorphism `f : g ↦ (1, g)` of `SU(2) × SU(2)` is detected by the Cartan
three-form**, for the same reason: `f^*ω ≠ 0`, and `f` is not null-homotopic. -/
example : (B.cartanThreeForm hB).compLinearMap
      (lieMap (ContMDiffMonoidMorphism.inr (I := 𝓘(ℝ, SU2.lieAlgebra.toSubmodule))
        (I' := 𝓘(ℝ, SU2.lieAlgebra.toSubmodule)) (n := ∞) (G := GLSpecialUnitary (Fin 2) ℂ)
        (G' := GLSpecialUnitary (Fin 2) ℂ))).toLinearMap ≠ 0 ∧
    ¬(ContinuousMap.ofClass (ContMDiffMonoidMorphism.inr
      (I := 𝓘(ℝ, SU2.lieAlgebra.toSubmodule))
      (I' := 𝓘(ℝ, SU2.lieAlgebra.toSubmodule)) (n := ∞) (G := GLSpecialUnitary (Fin 2) ℂ)
      (G' := GLSpecialUnitary (Fin 2) ℂ))).Nullhomotopic := by
  -- The projection to the factor undoes the inclusion on Lie algebras, so its differential is
  -- injective.
  have hinj : Function.Injective (lieMap (ContMDiffMonoidMorphism.inr
      (I := 𝓘(ℝ, SU2.lieAlgebra.toSubmodule)) (I' := 𝓘(ℝ, SU2.lieAlgebra.toSubmodule))
      (n := ∞) (G := GLSpecialUnitary (Fin 2) ℂ) (G' := GLSpecialUnitary (Fin 2) ℂ))) :=
    fun X Y h ↦ by simpa using congrArg (lieMap ContMDiffMonoidMorphism.snd) h
  exact ⟨B.cartanThreeForm_compLinearMap_ne_zero hani hinj
      SU2.not_isLieAbelian_leftInvariantDerivation,
    ContMDiffMonoidMorphism.not_nullhomotopic_of_injective_lieMap _ SU2.finrank_lieAlgebra
      SU2.not_isLieAbelian_leftInvariantDerivation hinj⟩

end RootHomomorphisms

/-! ### The rotation group `SO(3)` -/

/-- **`SO(3)` is not a torus**: it is not isomorphic, as a topological group, to any torus
`Fin r → Circle`, since tori are aspherical and `SO(3)` is not. With
`TauCeti.not_isAspherical_specialOrthogonalGroup_three`, both sides of the torus criterion fail
for `SO(3)`. -/
example :
    ¬∃ r : ℕ, Nonempty (specialOrthogonalGroup (Fin 3) ℝ ≃ₜ* (Fin r → Circle)) := by
  rintro ⟨r, ⟨e⟩⟩
  exact not_isAspherical_specialOrthogonalGroup_three 1
    ((Circle.isAspherical_pi 1).of_homotopyEquiv e.toHomeomorph.symm.toHomotopyEquiv 1)

end TauCeti
