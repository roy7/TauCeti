/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.AlgebraicTopology.Cellular.RealProjective.Orientation
import TauCeti.Geometry.Manifold.Orientation.Cover.PullbackClass
import TauCeti.Topology.VectorBundle.Orientation.Proper
import TauCeti.AlgebraicTopology.Singular.Twisted.LocalHomology.TwoSheets
import TauCeti.Topology.Category.TopCat.SubsetInclusion
import TauCeti.AlgebraicTopology.Singular.Transfer.LivesOver
import TauCeti.AlgebraicTopology.Singular.Twisted.LocalHomology.MayerVietoris
import TauCeti.AlgebraicTopology.Singular.Twisted.MayerVietoris.Pair
import TauCeti.AlgebraicTopology.Singular.Twisted.Small.MayerVietoris
import TauCeti.AlgebraicTopology.Singular.Twisted.HomotopyInvariance.Relative
import TauCeti.Data.Finsupp.Fiber
import TauCeti.AlgebraicTopology.UniversalCover.RealProjective.FundamentalGroup.Classification
import TauCeti.AlgebraicTopology.UniversalCover.RealProjective.FundamentalGroup.Basic
import TauCeti.AlgebraicTopology.UniversalCover.RealProjective.Deck
import TauCeti.Topology.MappingSpace.Group
import TauCeti.Topology.Homotopy.HomotopyEquiv.PathComponent
import TauCeti.AlgebraicTopology.UniversalCover.RealProjective.FundamentalGroup.Line
import TauCeti.AlgebraicTopology.UniversalCover.RealProjective.FundamentalGroup.Zero
import TauCeti.Geometry.Manifold.Orientation.ThomClass
import TauCeti.Geometry.Manifold.VectorBundle.Cotangent.ThomClass
import TauCeti.Geometry.Manifold.VectorBundle.Cotangent.Orientation
import TauCeti.AlgebraicTopology.LocalCoefficient.Sign.Tensor
import TauCeti.Topology.VectorBundle.Orientation.OfThomClass
import TauCeti.AlgebraicTopology.Cellular.RealProjective.Homology
import TauCeti.AlgebraicTopology.Cellular.RealProjective.Basic
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Involution
import TauCeti.AlgebraicTopology.Singular.Twisted.Constant.Naturality
import TauCeti.Topology.PathSpace.Moore.Comparison.Trans
import TauCeti.Topology.UnitInterval.NNReal
import TauCeti.Topology.VectorBundle.Dual
import TauCeti.Topology.VectorBundle.Orientation.Comap
import TauCeti.Topology.VectorBundle.MayerVietoris.DirectedUnion
import TauCeti.AlgebraicTopology.Cohomology.DirectedUnion
import TauCeti.Topology.VectorBundle.MayerVietoris.Basic
import TauCeti.AlgebraicTopology.Cohomology.Local.Linear
import TauCeti.AlgebraicTopology.Cohomology.ProdThomPair.Basic
import TauCeti.LinearAlgebra.Submodule.LineExtension
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Orientation.TopHomology
import TauCeti.AlgebraicTopology.Cellular.Regular
import TauCeti.AlgebraicTopology.Cellular.LocalDegree
import TauCeti.Topology.FiberBundle.Countable
import TauCeti.Topology.FiberBundle.LocallyCompact
import TauCeti.Analysis.Calculus.ContDiff.FinInsertNth
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Dual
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
import TauCeti.AlgebraicTopology.Cohomology.Local.Basic
import TauCeti.AlgebraicTopology.Cohomology.HomotopyInvariance
import TauCeti.AlgebraicTopology.Cohomology.UniversalCoefficient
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
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Derivative
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Linear
import TauCeti.Analysis.Normed.Operator.PositiveDeterminant
import TauCeti.Analysis.Matrix.PositiveDeterminant
import TauCeti.Analysis.Matrix.ContDiff
import TauCeti.Topology.Algebra.Module.FiniteDimension.ToMatrix
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Orientation.Local
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Restrict
import TauCeti.Geometry.Manifold.ModelTransport.Finrank
import TauCeti.Topology.OpenPartialHomeomorph.ClosedBall
import TauCeti.Geometry.Manifold.IsManifold.Interior.Connected
import TauCeti.Geometry.Manifold.IsManifold.Interior.Boundary
import TauCeti.Geometry.Manifold.IsManifold.RestrictScalars
import TauCeti.Geometry.Manifold.Orientation.Pullback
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
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.HomotopyInvariance
import TauCeti.AlgebraicTopology.SimplicialObject.ChainHomotopy
import TauCeti.AlgebraicTopology.Singular.Homotopy.Basic
import TauCeti.AlgebraicTopology.Singular.Additivity
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Pairing
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.MapCoefficients
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Terminal
import TauCeti.AlgebraicTopology.Singular.Basic
import TauCeti.Algebra.Homology.UniversalCoefficient.Naturality
import TauCeti.Algebra.Homology.Monoidal.Homology.Braiding
import TauCeti.Algebra.Homology.Monoidal.Homology.Associativity
import TauCeti.Algebra.Homology.HomologicalComplex.Projective.LinearYoneda
import TauCeti.Algebra.Homology.EulerCharacteristic.ChainComplex
import TauCeti.Algebra.Homology.DerivedCategory.KProjective
import TauCeti.Algebra.Homology.Semisimple
import TauCeti.Algebra.Homology.PrincipalIdealRing
import TauCeti.Algebra.Homology.HomologySequenceBiprod
import TauCeti.Algebra.Homology.ModuleCat.HomologyOfDEqZero
import TauCeti.Algebra.Homology.Monoidal.Summand
import TauCeti.Algebra.Homology.Monoidal.Basic
import TauCeti.CategoryTheory.Abelian.DiagramLemmas.CokernelComp
import TauCeti.CategoryTheory.Monoidal.Linear
import TauCeti.Topology.Homotopy.Homotopic.PathComponent
import TauCeti.AlgebraicTopology.NotSimplyConnected
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Glue
import TauCeti.AlgebraicTopology.FundamentalGroupoid.CoverGeneration
import TauCeti.Algebra.Group.ZMultiples
import TauCeti.AlgebraicTopology.UniversalCover.Deck.FundamentalGroup.Basic
import TauCeti.Algebra.Group.MulOpposite
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Quotient.Covering
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Quotient.Basic
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Fiber.Transport
import TauCeti.Topology.Homotopy.Monodromy.BasepointChange
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Quotient.ActingGroup
import TauCeti.Topology.CWComplex.Classical.Skeleton.CellDeformation
import TauCeti.AlgebraicTopology.Sphere.CubeQuotient
import TauCeti.Topology.CWComplex.Classical.Skeleton.Colimit
import TauCeti.Topology.Covering.Proper
import TauCeti.Topology.Covering.Comp
import TauCeti.Topology.Maps.FiniteSheets
import TauCeti.Topology.Covering.Homeomorph
import TauCeti.Topology.Homotopy.Monodromy.Functoriality
import TauCeti.Topology.CWComplex.Classical.CompactSupport
import TauCeti.Topology.Homotopy.HomotopyGroup.HomotopyEquiv
import TauCeti.Topology.Homotopy.Cube.OpenBox
import TauCeti.Topology.Homotopy.HomotopyGroup.LoopSpace
import TauCeti.Topology.Homotopy.HomotopyGroup.Basic
import TauCeti.Topology.Homotopy.HomotopyGroup.Homotopy
import TauCeti.Topology.Homotopy.GenLoop.Homotopic
import TauCeti.Topology.Homotopy.Homotopic.With
import TauCeti.Geometry.Convex.ConvexSpace.PathConnectedSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.ContractibleSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.LocallyPathConnectedSpaceStdSimplex
import TauCeti.Topology.Algebra.NormalizeWeights
import TauCeti.Topology.CWComplex.Classical.Skeleton.Induction
import TauCeti.Topology.CWComplex.Classical.Quotient
import TauCeti.Topology.Homotopy.Extension.Ball
import TauCeti.Algebra.Homology.Bifunctor.Homotopy
import TauCeti.Algebra.Homology.Monoidal.Tensor.Differential
import TauCeti.Algebra.Homology.ShortComplex.Colimit
import TauCeti.Algebra.Homology.ModuleCat.Biprod
import TauCeti.Algebra.Homology.Ext.Presentation
import TauCeti.CategoryTheory.Abelian.CommSq.Basic
import TauCeti.Algebra.Category.ModuleCat.Finrank
import TauCeti.AlgebraicTopology.SimplicialSet.Horn
import TauCeti.CategoryTheory.Monoidal.Closed.Cartesian
import TauCeti.CategoryTheory.Monoidal.Closed.Curry
import TauCeti.Algebra.Homology.ModuleCat.QuasiIso
import TauCeti.Algebra.Category.ModuleCat.RatAddCircle
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.Analysis.Normed.Module.Ball.Action
import TauCeti.AlgebraicTopology.Sphere.SimplyConnected
import TauCeti.AlgebraicTopology.Sphere.Puncture
import TauCeti.Analysis.InnerProductSpace.Sphere.Stereographic
import TauCeti.Topology.Homotopy.StarConvexComplement
import TauCeti.Analysis.Normed.Module.Ball.Radial.PuncturedBall
import TauCeti.Topology.Algebra.SeparationQuotient.Basic
import TauCeti.LinearAlgebra.Orientation.Basic
import TauCeti.Analysis.Normed.Module.Ball
import TauCeti.Analysis.Normed.Module.RCLike.Real
import TauCeti.Analysis.Convex.Star
import TauCeti.Topology.ContinuousMap.Precomp
import TauCeti.Topology.Homeomorph.Semiconj
import TauCeti.Geometry.Manifold.ModelTransport.Homeomorph
import TauCeti.Topology.VectorBundle.Hom
import TauCeti.Topology.VectorBundle.RestrictScalars
import TauCeti.Topology.VectorBundle.Pullback
import TauCeti.Topology.FiberBundle.Pullback.Atlas
import TauCeti.Topology.PartialHomeomorph.Basic
import TauCeti.Geometry.Manifold.IsManifold.Interior.Chart
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Composition
import TauCeti.Geometry.Manifold.ContMDiff.Defs
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Analysis.Convex.Segment.Basic
import TauCeti.Algebra.Homology.Monoidal.Homology.Tensor
import TauCeti.CategoryTheory.Limits.Constructions.EventuallyConstant
import TauCeti.Algebra.Group.Conj
import TauCeti.CategoryTheory.Monoidal.Preadditive
import TauCeti.CategoryTheory.Linear.Int
import TauCeti.Topology.Algebra.ConstMulAction
import TauCeti.Topology.CompactOpen
import TauCeti.Algebra.Module.Equiv.SpanSingleton
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.Analysis.Complex.Circle.Basic
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
import TauCeti.Analysis.Normed.Operator.Basic
import TauCeti.Topology.Homotopy.Covering
import TauCeti.AlgebraicTopology.FundamentalGroup.Basic
import TauCeti.Topology.IsLocalHomeomorph.Basic
import TauCeti.Topology.SeparatedMap
import TauCeti.CategoryTheory.Monoidal.Closed.InternalCurrying
import TauCeti.CategoryTheory.Subfunctor.Basic
import TauCeti.Analysis.Normed.Algebra.NoSmallSubgroups
import TauCeti.GroupTheory.Subgroup.Centralizer
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.LinearAlgebra.BilinearForm.Dual.Basis
import TauCeti.CategoryTheory.Monoidal.Cartesian.Basic
import TauCeti.Algebra.Category.ModuleCat.Projective.Dimension
import TauCeti.Algebra.Category.ModuleCat.FiniteLength.Basic
import TauCeti.Algebra.Category.ModuleCat.Quotient
import TauCeti.LinearAlgebra.FreeModule.PID
import TauCeti.Algebra.Homology.Embedding.Restriction.Homology
import TauCeti.Algebra.Homology.Linear
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.Algebra.Module.LocalizedModule.Map
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.EqToHom
import TauCeti.Data.Set.Function
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Basic
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.Algebra.Category.ModuleCat.End
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.Algebra.Homology.ShortComplex.ModuleCat
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.LinearAlgebra.Dimension.FinrankOne
import TauCeti.GroupTheory.Perm.Fin
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.RingTheory.LocalRing.Residue
import TauCeti.RingTheory.Jacobson.MulOpposite
import TauCeti.Data.Set.Lattice
import TauCeti.Algebra.Module.SpanRank
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.Algebra.GroupWithZero.Fin.Tuple
import TauCeti.Topology.Connected.Basic
import TauCeti.Data.Fin.PartialProd
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.LinearAlgebra.Dual.FiniteProjective
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.Algebra.Module.LinearMap.End
import TauCeti.Algebra.Ring.NegOnePow
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Logic.Function.Extend
import TauCeti.Algebra.Ring.Units
import TauCeti.GroupTheory.Perm.Basic
import TauCeti.Data.Int.Cast.Basic
import TauCeti.Algebra.Module.Submodule.Map
import TauCeti.LinearAlgebra.LinearMap.Ker
import TauCeti.LinearAlgebra.LinearMap.Range
import TauCeti.RingTheory.LocalRing.Basic
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd

/-!
# The orientation-twisted fundamental class of the real projective plane

The real projective plane `ℝP² = ℙ ℝ (Fin 3 → ℝ)`, a compact connected surface charted on
`Fin 2 → ℝ`, is not orientable, so its integral top homology `H₂(ℝP²; ℤ)` vanishes. With
coefficients twisted by its orientation local system `o(Tℝ P²)` the top homology is `ℤ`, freely
generated by the twisted fundamental class `[ℝP²]_or`
(`TauCeti.Manifold.OrientationCover.twistedFundamentalClassEquiv`). At every point `b`, contracting
the two orientation factors of the twisted local homology `H₂(ℝP², ℝP² ∖ {b}; o)`
(`TauCeti.Manifold.OrientationCover.twistedLocalContraction`) sends the localization of
`[ℝP²]_or` to `1`, although no untwisted class of `ℝP²` is nonzero there.

The orientation double cover `π : S² → ℝP²` of the nonorientable `ℝP²` is the double cover by the
sphere. Its fundamental class `[S²]`, read with the coefficients `π*o` pulled back from the
orientation local system of `ℝP²` through the tautological section of `π*o`
(`TauCeti.Manifold.OrientationCover.pullbackCoverFundamentalClass`), lives over `[ℝP²]_or` at every
point `b`: pushed forward to `ℝP²` it is `2 • [ℝP²]_or`, so its localization at the fibre
`π⁻¹(b)`, read at `b`, contracts to `2`. Each of the two sheets over `b` reads `1`, so read sheet
by sheet that localization is `(1, 1)`. Untwisted, the push-forward vanishes: `π_*[S²] = 0` in
`H₂(ℝP²; ℤ)`.

## References

* A. Hatcher, *Algebraic Topology*, Cambridge University Press, 2002, Section 3.H (the
  orientation local system and the twisted fundamental class of a nonorientable manifold).
* J.-F. Barraud, M. Damian, V. Humilière, A. Oancea, *Floer homology with DG coefficients.
  Applications to cotangent bundles*, arXiv:2404.07953, §2.4.
-/

open AlgebraicTopology TauCeti TauCeti.LocalCoefficientSystem TauCeti.Manifold.OrientationCover
open scoped LinearAlgebra.Projectivization Manifold

-- The integral top homology `H₂(ℝP²; ℤ)` vanishes, since `ℝP²` is not orientable.
example : Subsingleton ((TopCat.toSSet.obj (TopCat.of (ℙ ℝ (Fin 3 → ℝ)))).homology
    (ModuleCat.of ℤ (ULift.{0} ℤ)) 2 : ModuleCat.{0} ℤ) :=
  have := RealProjectiveSpace.isEmpty_homologicalOrientation_projectivization_of_even
    (N := 2) even_two two_ne_zero
  subsingleton_singularHomology_of_isEmpty_homologicalOrientation (Module.finrank_fin_fun ℝ)

-- With coefficients in the orientation local system, `c ↦ c • [ℝP²]_or` is an isomorphism from
-- `ℤ` onto the top homology `H₂(ℝP²; o)`.
example : Function.Bijective fun c : ℤ ↦
    c • twistedFundamentalClass (ℙ ℝ (Fin 3 → ℝ)) (Module.finrank_fin_fun ℝ (n := 1 + 1)) := by
  convert (twistedFundamentalClassEquiv (ℙ ℝ (Fin 3 → ℝ))
    (Module.finrank_fin_fun ℝ (n := 1 + 1))).bijective using 1
  exact funext fun c ↦ (twistedFundamentalClassEquiv_apply _ c).symm

-- At every point `b`, the contraction of the two orientation factors sends the localization of
-- `[ℝP²]_or` to `1`.
example (b : ℙ ℝ (Fin 3 → ℝ)) :
    twistedLocalContraction (ℙ ℝ (Fin 3 → ℝ)) (Module.finrank_fin_fun ℝ (n := 1 + 1)) b
        ((((isCoveringMap_projHom (Fin 2 → ℝ) (ℙ ℝ (Fin 3 → ℝ))).signLocalSystem ℤ _
          VectorBundleOrientationCover.proj_comp_deck).fiberLocalization id b (1 + 1)).hom
            (twistedFundamentalClass (ℙ ℝ (Fin 3 → ℝ)) (Module.finrank_fin_fun ℝ (n := 1 + 1)))) =
      1 :=
  twistedLocalContraction_fiberLocalization_twistedFundamentalClass _ b

-- On the orientation double cover `S² → ℝP²`, the fundamental class `[S²]` with coefficients
-- pulled back from the orientation local system of `ℝP²` lives over `[ℝP²]_or` at every point.
example (b : ℙ ℝ (Fin 3 → ℝ)) :
    ((pullback (projHom (E := Fin 2 → ℝ) (ℙ ℝ (Fin 3 → ℝ))).hom).obj
      ((isCoveringMap_projHom (Fin 2 → ℝ) (ℙ ℝ (Fin 3 → ℝ))).signLocalSystem ℤ _
        VectorBundleOrientationCover.proj_comp_deck)).LivesOverFundamentalClass
      (projHom (ℙ ℝ (Fin 3 → ℝ))) b
      (pullbackCoverFundamentalClass (ℙ ℝ (Fin 3 → ℝ)) (Module.finrank_fin_fun ℝ (n := 1 + 1))) :=
  livesOverFundamentalClass_pullbackCoverFundamentalClass _ b

-- Pushed forward to `ℝP²`, this class of `S²` is twice the twisted fundamental class.
example :
    (twistedHomologyMap (projHom (ℙ ℝ (Fin 3 → ℝ)))
        ((isCoveringMap_projHom (Fin 2 → ℝ) (ℙ ℝ (Fin 3 → ℝ))).signLocalSystem ℤ _
          VectorBundleOrientationCover.proj_comp_deck) (1 + 1)).hom
        (pullbackCoverFundamentalClass (ℙ ℝ (Fin 3 → ℝ)) (Module.finrank_fin_fun ℝ (n := 1 + 1))) =
      (2 : ℤ) • twistedFundamentalClass (ℙ ℝ (Fin 3 → ℝ)) (Module.finrank_fin_fun ℝ (n := 1 + 1)) :=
  twistedHomologyMap_projHom_pullbackCoverFundamentalClass _

-- Each sheet of `S²` over a point of `ℝP²` reads this class as `1`, so read sheet by sheet its
-- localization at the fibre is `(1, 1)`.
example (x : Manifold.OrientationCover 𝓘(ℝ, Fin 2 → ℝ) (ℙ ℝ (Fin 3 → ℝ))) :
    sheetReading (ℙ ℝ (Fin 3 → ℝ)) (Module.finrank_fin_fun ℝ (n := 1 + 1)) x
      (pullbackCoverFundamentalClass (ℙ ℝ (Fin 3 → ℝ)) (Module.finrank_fin_fun ℝ (n := 1 + 1))) =
      1 :=
  sheetReading_pullbackCoverFundamentalClass _ x

-- Untwisted, the two sheets over a point cancel: `π_*[S²] = 0` in `H₂(ℝP²; ℤ)`.
example :
    (SSet.homologyMap (TopCat.toSSet.map (projHom (E := Fin 2 → ℝ) (ℙ ℝ (Fin 3 → ℝ))))
        (ModuleCat.of ℤ ℤ) (1 + 1)).hom
      (coverFundamentalClass (ℙ ℝ (Fin 3 → ℝ)) (Module.finrank_fin_fun ℝ (n := 1 + 1))) = 0 :=
  homologyMap_projHom_coverFundamentalClass _
