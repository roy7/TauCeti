/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import Mathlib.Algebra.Group.Commutator
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import TauCeti.AlgebraicTopology.Cellular.RealProjective.Homology
public import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.One.Cubical
public import TauCeti.AlgebraicTopology.Singular.Additivity
public import TauCeti.AlgebraicTopology.Singular.Circle
public import TauCeti.AlgebraicTopology.Singular.Contractible
public import TauCeti.AlgebraicTopology.Singular.WedgeCircles
public import TauCeti.AlgebraicTopology.UniversalCover.RealProjective.FundamentalGroup.Basic
public import TauCeti.CategoryTheory.Limits.Shapes.Products
public import TauCeti.Topology.Connected.Sigma
public import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.Cubical.Basic
public import TauCeti.Topology.WedgeSum
import TauCeti.AlgebraicTopology.FundamentalGroup.Basic
import TauCeti.GroupTheory.Abelianization.Basic
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.Cubical.Sign
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.One.Comparison
import TauCeti.Analysis.SpecialFunctions.Trigonometric.UnitInterval
import TauCeti.Topology.Instances.AddCircle.UnitInterval
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.One.Naturality
import TauCeti.AlgebraicTopology.UniversalCover.RealProjective.Deck
import TauCeti.Topology.MappingSpace.Group
import TauCeti.Topology.Homotopy.HomotopyEquiv.PathComponent
import TauCeti.AlgebraicTopology.Cellular.RealProjective.Basic
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Involution
import TauCeti.Topology.PathSpace.Moore.Comparison.Trans
import TauCeti.Topology.UnitInterval.NNReal
import TauCeti.AlgebraicTopology.Cellular.Regular
import TauCeti.AlgebraicTopology.Cellular.LocalDegree
import TauCeti.AlgebraicTopology.Singular.Cubical.Comparison.Relative.Cube.Generator
import TauCeti.AlgebraicTopology.Singular.Cubical.Comparison.Relative.Cube.Face
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.Cubical.Relative
import TauCeti.Topology.Homotopy.HomotopyGroup.TransAt
import TauCeti.AlgebraicTopology.Disk.CubeBoundary
import TauCeti.Geometry.Sphere.Connected
import TauCeti.Topology.Algebra.Projectivization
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
import TauCeti.AlgebraicTopology.Singular.ModuleChains.Contractible
import TauCeti.AlgebraicTopology.Singular.Cubical.Normalization
import TauCeti.AlgebraicTopology.Singular.Cubical.Cone
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Sphere
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Noncompact
import TauCeti.AlgebraicTopology.Singular.CompactSupport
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
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Pairing
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.MapCoefficients
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Terminal
import TauCeti.AlgebraicTopology.Singular.Basic
import TauCeti.Algebra.Homology.EulerCharacteristic.ChainComplex
import TauCeti.Algebra.Homology.DerivedCategory.KProjective
import TauCeti.Algebra.Homology.HomologySequenceBiprod
import TauCeti.Algebra.Homology.ModuleCat.HomologyOfDEqZero
import TauCeti.CategoryTheory.Abelian.DiagramLemmas.CokernelComp
import TauCeti.Topology.Homotopy.Homotopic.PathComponent
import TauCeti.AlgebraicTopology.FundamentalGroup.WedgeSum
import TauCeti.AlgebraicTopology.FundamentalGroup.VanKampen.Basic
import TauCeti.AlgebraicTopology.NotSimplyConnected
import TauCeti.Topology.Circle.Punctured
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Glue
import TauCeti.AlgebraicTopology.FundamentalGroupoid.CoverGeneration
import TauCeti.AlgebraicTopology.UniversalCover.Circle.FundamentalGroup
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
import TauCeti.Topology.Covering.Quotient
import TauCeti.Topology.Covering.Comp
import TauCeti.Topology.Maps.FiniteSheets
import TauCeti.Topology.Covering.Homeomorph
import TauCeti.Topology.CWComplex.Classical.CompactSupport
import TauCeti.Topology.UnitInterval.PathConnected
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
import TauCeti.GroupTheory.FreeGroup.Abelianization.Basic
import TauCeti.Algebra.FreeAbelianGroup.Basic
import TauCeti.Algebra.Homology.ShortComplex.Colimit
import TauCeti.Algebra.Homology.ModuleCat.Biprod
import TauCeti.CategoryTheory.Abelian.CommSq.Basic
import TauCeti.Algebra.Category.ModuleCat.Finrank
import TauCeti.AlgebraicTopology.SimplicialSet.Horn
import TauCeti.CategoryTheory.Monoidal.Closed.Cartesian
import TauCeti.CategoryTheory.Monoidal.Closed.Curry
import TauCeti.Algebra.Homology.ModuleCat.QuasiIso
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.Analysis.Normed.Module.Ball.Action
import TauCeti.AlgebraicTopology.Sphere.SimplyConnected
import TauCeti.AlgebraicTopology.Sphere.Puncture
import TauCeti.Analysis.InnerProductSpace.Sphere.Stereographic
import TauCeti.Topology.Homotopy.StarConvexComplement
import TauCeti.Analysis.Normed.Module.Ball.Radial.PuncturedBall
import TauCeti.Topology.Algebra.SeparationQuotient.Basic
import TauCeti.Analysis.Normed.Module.Ball
import TauCeti.Analysis.Normed.Module.RCLike.Real
import TauCeti.Topology.ContinuousMap.Precomp
import TauCeti.GroupTheory.CoprodI
import TauCeti.Geometry.Manifold.ModelTransport.Homeomorph
import TauCeti.Topology.PartialHomeomorph.Basic
import TauCeti.Geometry.Manifold.IsManifold.Interior.Chart
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Topology.Algebra.Module.FiniteDimension
import TauCeti.Analysis.Convex.Segment.Basic
import TauCeti.CategoryTheory.Limits.Constructions.EventuallyConstant
import TauCeti.Algebra.Group.Conj
import TauCeti.Topology.Algebra.ConstMulAction
import TauCeti.Topology.CompactOpen
import TauCeti.Algebra.Module.Equiv.SpanSingleton
import TauCeti.Analysis.Complex.Circle.Basic
import TauCeti.Topology.Homotopy.Covering
import TauCeti.CategoryTheory.Monoidal.Closed.InternalCurrying
import TauCeti.CategoryTheory.Subfunctor.Basic
import TauCeti.Analysis.Normed.Algebra.NoSmallSubgroups
import TauCeti.GroupTheory.Subgroup.Centralizer
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.Algebra.Homology.Embedding.Restriction.Homology
import TauCeti.Algebra.Homology.Linear
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.Algebra.Module.LocalizedModule.Map
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.EqToHom
import TauCeti.Logic.Function.Fiber
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Basic
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.Algebra.Category.ModuleCat.End
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.Algebra.Homology.ShortComplex.ModuleCat
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.LinearAlgebra.Dimension.FinrankOne
import TauCeti.GroupTheory.Perm.Fin
import TauCeti.Data.Set.Lattice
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
import TauCeti.Data.Fin.SuccAbove
import TauCeti.Logic.Function.Extend
import TauCeti.GroupTheory.Perm.Basic
import TauCeti.Data.Int.Cast.Basic
import TauCeti.LinearAlgebra.LinearMap.Ker
import TauCeti.LinearAlgebra.LinearMap.Range
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd

/-!
# Checks of the Hurewicz isomorphism in degree one

The degree-one Hurewicz isomorphism `TauCeti.HurewiczOne.hurewiczHomologyAddEquiv` identifies the
abelianized fundamental group `π₁(X, x)ᵃᵇ` of a path-connected space with `H₁(X; ℤ)`, a loop going
to the class of the singular `1`-simplex it traces. This file checks it on three spaces.

* **The wedge of two circles.** `π₁(S¹ ∨ S¹)` is the free group on the loops `a`, `b` around the
  two circles (`TauCeti.WedgeSum.circleFundamentalGroupMulEquiv`), and `H₁(S¹ ∨ S¹; ℤ) ≅ ℤ²`, the
  loops `a` and `b` going to the two basis vectors (`TauCeti.WedgeSum.circleFirstHomologyEquiv`).
  The commutator `aba⁻¹b⁻¹` is nullhomologous, as every commutator is, since `H₁` is abelian; but
  it is not nullhomotopic, since `⁅a, b⁆ ≠ 1` in the free group. So the Hurewicz map is not
  injective on `π₁` itself, only on its abelianization.
* **A circle and a point.** For the disjoint union `X = S¹ ⊔ pt` with the base point the isolated
  point, `π₁(X, pt)` is trivial, since every loop at the point stays in the clopen summand of the
  point, while `H₁(X; ℤ) ≅ H₁(S¹; ℤ) ≅ ℤ` by additivity of singular homology. So the Hurewicz map
  at `pt` is not surjective: the degree-one Hurewicz theorem needs the space to be path-connected.
* **Real projective space.** For `n ≥ 2`, `π₁(RPⁿ) ≅ ℤˣ` is generated by the antipodal loop, the
  image of a path in the sphere from a point `v` to its antipode `-v`
  (`TauCeti.RealProjectiveSpace.antipodalLoop`). This group is already abelian, so the Hurewicz
  map is injective on `π₁(RPⁿ)` itself, unlike on the wedge of two circles. The antipodal loop is
  not nullhomologous: the class of its singular `1`-simplex is the nonzero element of
  `H₁(RPⁿ; ℤ) ≅ ℤ/2`, the group computed independently from the cellular chains of `RPⁿ`
  (`TauCeti.RealProjectiveSpace.singularHomologyIntLinearEquivOfOdd`). Read as a `1`-cube, the
  same loop is a nonzero class of the normalized cubical homology `H^□₁(RPⁿ; ℤ)`, killed by `2`.
  For `n = 2` these are the checks on `RP²`.

## References

* A. Hatcher, *Algebraic Topology*, Theorem 2A.1 (the Hurewicz theorem in degree one),
  Example 1.21 (the fundamental group of a wedge of circles), Proposition 1.40 and Example 1.43
  (the fundamental group of `RPⁿ`) and Example 2.42 (the cellular homology of `RPⁿ`).
-/

@[expose] public section

noncomputable section

open CategoryTheory Limits TauCeti.HurewiczOne TauCeti.WedgeSum
open scoped commutatorElement

namespace TauCeti.Examples.HurewiczOne

/-! ### The wedge of two circles -/

/-- The wedge of two circles `S¹ ∨ S¹`, as a topological space in the smallest universe. -/
abbrev wedgeTwoCircles : TopCat.{0} :=
  TopCat.of (WedgeSum fun _ : Fin 2 ↦ (1 : Circle))

/-- The loop going once counterclockwise around the `i`-th circle of `S¹ ∨ S¹`, as an element of
its fundamental group: `a` for `i = 0` and `b` for `i = 1`. -/
def wedgeLoop (i : Fin 2) : FundamentalGroup wedgeTwoCircles (base _) :=
  FundamentalGroup.mapOfEq (incl _ i) (incl_apply_self i)
    (FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk Circle.expLoop))

/-- `π₁(S¹ ∨ S¹)` is the free group on the loops `a` and `b`. -/
example (i : Fin 2) : circleFundamentalGroupMulEquiv (Fin 2) (wedgeLoop i) = FreeGroup.of i :=
  circleFundamentalGroupMulEquiv_expLoop i

/-- `H₁(S¹ ∨ S¹; ℤ) ≅ ℤ²`, the classes of the loops `a` and `b` being the two basis vectors. -/
example (i : Fin 2) :
    circleFirstHomologyEquiv (Fin 2)
      (hurewiczHomologyAddEquiv (base _) (.refl ℤ)
        (Additive.ofMul (Group.Abelianization.of (wedgeLoop i)))) = Finsupp.single i 1 :=
  circleFirstHomologyEquiv_hurewiczHomologyAddEquiv_expLoop i

/-- The commutator `aba⁻¹b⁻¹` is not nullhomotopic: it is a nontrivial element of the free group
on `a` and `b`. -/
example : ⁅wedgeLoop 0, wedgeLoop 1⁆ ≠ 1 := by
  rw [Ne, ← (circleFundamentalGroupMulEquiv (Fin 2)).injective.eq_iff, map_commutatorElement,
    wedgeLoop, wedgeLoop, circleFundamentalGroupMulEquiv_expLoop,
    circleFundamentalGroupMulEquiv_expLoop, map_one]
  decide

/-- The commutator `aba⁻¹b⁻¹` is nullhomologous: the Hurewicz map takes values in the abelian group
`H₁(S¹ ∨ S¹; ℤ)`, so it kills commutators. -/
example : hurewicz₁ ℤ wedgeTwoCircles (base _) ⁅wedgeLoop 0, wedgeLoop 1⁆ = 1 := by
  rw [map_commutatorElement, commutatorElement_eq_one_iff_commute]
  exact Commute.all _ _

/-! ### A circle and a point -/

/-- The family of the circle and a point, indexed by `Bool`: its disjoint union `Σ b, X b` is
`S¹ ⊔ pt`, with the circle at `true` and the point at `false`. -/
def circleOrPoint : Bool → TopCat.{0} :=
  fun b ↦ cond b (TopCat.of Circle) (TopCat.of PUnit)

/-- The disjoint union `S¹ ⊔ pt` of the circle and a point. -/
abbrev circleSumPoint : TopCat.{0} :=
  TopCat.of (Σ b, circleOrPoint b)

/-- The isolated point of `S¹ ⊔ pt`. -/
abbrev isolatedPoint : circleSumPoint :=
  ⟨false, PUnit.unit⟩

/-- The fundamental group of `S¹ ⊔ pt` at the isolated point is trivial: a loop there has connected
image, so it stays in the clopen summand of the point. -/
theorem subsingleton_fundamentalGroup_isolatedPoint :
    Subsingleton (FundamentalGroup circleSumPoint isolatedPoint) := by
  refine subsingleton_fundamentalGroup_iff.2 fun γ ↦ ?_
  -- Every point of the loop lies in the summand of the point, which has a single element.
  have hγ : γ = Path.refl _ := Path.ext <| funext fun t ↦ by
    have h : (γ t).1 = false := (γ.continuous.fst_apply_eq_fst_apply t 0).trans (by simp)
    generalize γ t = p at h ⊢
    obtain ⟨b, y⟩ := p
    obtain rfl : b = false := h
    exact congrArg _ (Subsingleton.elim (α := PUnit) y PUnit.unit)
  rw [hγ]

/-- `H₁(S¹ ⊔ pt; ℤ) ≅ ℤ`: by additivity, `H₁(S¹ ⊔ pt; ℤ)` is `H₁(S¹; ℤ) ⊕ H₁(pt; ℤ)`, and the
second summand vanishes, so the inclusion of the circle induces an isomorphism. -/
def circleSumPointHomologyOneIso :
    ((singularChains ℤ).obj circleSumPoint).homology 1 ≅ ModuleCat.of ℤ ℤ :=
  have hc := isColimitCofanSingularHomology circleOrPoint (ModuleCat.{0} ℤ) (ModuleCat.of ℤ ℤ) 1
  have : IsIso (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) 1).obj
      (ModuleCat.of ℤ ℤ)).map (TopCat.sigmaι circleOrPoint true)) :=
    Cofan.IsColimit.isIso_inj_of_isInitial hc true fun j hj ↦ by
      obtain rfl : j = false := by simpa using hj
      exact (isZero_singularHomologyFunctor_of_contractibleSpace (ModuleCat.of ℤ ℤ)
        (TopCat.of PUnit) one_ne_zero).isInitial
  (asIso (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) 1).obj
      (ModuleCat.of ℤ ℤ)).map (TopCat.sigmaι circleOrPoint true))).symm ≪≫
    Circle.singularHomologyOneIso (ModuleCat.of ℤ ℤ)

/-- **Path-connectedness is needed for the Hurewicz theorem in degree one.** On `S¹ ⊔ pt`, the
Hurewicz map from the abelianized fundamental group at the isolated point to `H₁(S¹ ⊔ pt; ℤ) ≅ ℤ`
is not surjective, since its domain is trivial. -/
example : ¬ Function.Surjective (hurewiczAb ℤ (X := circleSumPoint) isolatedPoint) := by
  intro hsurj
  have := subsingleton_fundamentalGroup_isolatedPoint
  have : Subsingleton (Group.Abelianization (FundamentalGroup circleSumPoint isolatedPoint)) :=
    (Group.Abelianization.surjective_of _).subsingleton
  have : Subsingleton (H₁ ℤ circleSumPoint) := hsurj.subsingleton
  have : Subsingleton (((singularChains ℤ).obj circleSumPoint).homology 1) :=
    (H₁AddEquivHomology ℤ circleSumPoint).symm.injective.subsingleton
  have : Subsingleton ℤ := circleSumPointHomologyOneIso.toLinearEquiv.symm.injective.subsingleton
  exact zero_ne_one (Subsingleton.elim (0 : ℤ) 1)

/-! ### Real projective space -/

open TauCeti.RealProjectiveSpace

/-- Real projective space `RPⁿ`, as a topological space in the smallest universe. -/
abbrev realProjective (n : ℕ) : TopCat.{0} :=
  TopCat.of (RealProjectiveSpace n)

/-- **The Hurewicz map is injective on `π₁(RPⁿ)`.** For `n ≥ 2` the fundamental group of `RPⁿ`
is abelian, so the Hurewicz map, an isomorphism on the abelianization, is injective on the
fundamental group itself. On the wedge of two circles it is not, since it kills commutators. -/
theorem injective_hurewicz₁_realProjective {n : ℕ} (hn : 2 ≤ n) (x : RealProjectiveSpace n) :
    Function.Injective (hurewicz₁ ℤ (realProjective n) x) :=
  have := isMulCommutative_fundamentalGroup n hn x
  injective_hurewicz₁_of_isMulCommutative (X := realProjective n) x (.refl ℤ)

/-- **The antipodal loop is not nullhomologous.** For `n ≥ 2` and a path `γ` in the sphere from `v`
to `-v`, the class of the singular `1`-simplex of the antipodal loop of `γ` in `H₁(RPⁿ; ℤ)` is not
zero, since the loop is not nullhomotopic and the Hurewicz map is injective on `π₁(RPⁿ)`. -/
theorem loopClass_antipodalLoop_ne_zero {n : ℕ} (hn : 2 ≤ n)
    {v : Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1} (γ : Path v (-v)) :
    loopClass ℤ (X := realProjective n) (antipodalLoop n γ) ≠ 0 := by
  intro h
  refine fromPath_antipodalLoop_ne_one n hn γ (injective_hurewicz₁_realProjective hn _ ?_)
  rw [hurewicz₁_mk, h, ofAdd_zero, map_one]

/-- **Degree-one Hurewicz on `RPⁿ` against the cellular computation.** For `n ≥ 2` the cellular
chains of `RPⁿ` give `H₁(RPⁿ; ℤ) ≅ ℤ/2`, and this isomorphism sends the class of the singular
`1`-simplex of the antipodal loop to the generator `1`: the Hurewicz class of the generator of
`π₁(RPⁿ) ≅ ℤˣ` is the generator of `H₁(RPⁿ; ℤ)`. -/
theorem singularHomologyIntLinearEquivOfOdd_loopClass_antipodalLoop {n : ℕ} (hn : 2 ≤ n)
    {v : Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1} (γ : Path v (-v)) :
    singularHomologyIntLinearEquivOfOdd (N := n) odd_one (by omega)
      (H₁AddEquivHomology ℤ (realProjective n) (loopClass ℤ (antipodalLoop n γ))) = 1 := by
  -- The homology of the singular chains and the singular homology functor agree only up to
  -- unfolding, so the injectivity of the two equivalences is applied to terms, not rewritten.
  have h : singularHomologyIntLinearEquivOfOdd (N := n) odd_one (by omega)
      (H₁AddEquivHomology ℤ (realProjective n) (loopClass ℤ (antipodalLoop n γ))) ≠ 0 :=
    fun h0 ↦ loopClass_antipodalLoop_ne_zero hn γ ((H₁AddEquivHomology ℤ _).map_eq_zero_iff.1
      ((LinearEquiv.map_eq_zero_iff _).1 h0))
  revert h
  generalize singularHomologyIntLinearEquivOfOdd (N := n) odd_one (by omega)
    (H₁AddEquivHomology ℤ (realProjective n) (loopClass ℤ (antipodalLoop n γ))) = y
  revert y
  decide

/-- The cubical class of the antipodal loop read as a `1`-cube is the image of its class
under the cubical Hurewicz isomorphism. -/
private theorem cubicalHurewicz_antipodalLoop_eq {n : ℕ}
    {v : Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1} (γ : Path v (-v)) :
    GenLoop.cubicalHurewicz ℤ
        ((genLoopEquivOfUnique (X := realProjective n) (Fin 1)).symm (antipodalLoop n γ)) =
      hurewiczCubicalHomologyAddEquiv (X := realProjective n) _ (Additive.ofMul
        ((Group.Abelianization.of : FundamentalGroup (realProjective n) _ →* _)
          (FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk (antipodalLoop n γ))))) :=
  -- The space of `hurewiczCubicalHomologyAddEquiv_ofMul_of_mk` is the bundled `realProjective n`,
  -- which cannot be read off the loop, whose type mentions `RealProjectiveSpace n`.
  (hurewiczCubicalHomologyAddEquiv_ofMul_of_mk (X := realProjective n) (antipodalLoop n γ)).symm

/-- **The antipodal loop as a `1`-cube.** For `n ≥ 2`, the antipodal loop of a path in the sphere
from `v` to `-v`, read as a `1`-cube, is a cycle whose class in the normalized cubical homology
`H^□₁(RPⁿ; ℤ)` is not zero. -/
theorem cubicalHurewicz_antipodalLoop_ne_zero {n : ℕ} (hn : 2 ≤ n)
    {v : Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1} (γ : Path v (-v)) :
    GenLoop.cubicalHurewicz ℤ
      ((genLoopEquivOfUnique (X := realProjective n) (Fin 1)).symm (antipodalLoop n γ)) ≠ 0 := by
  have := isMulCommutative_fundamentalGroup n hn (mk n v)
  rw [cubicalHurewicz_antipodalLoop_eq, Ne, AddEquiv.map_eq_zero_iff]
  intro h
  exact fromPath_antipodalLoop_ne_one n hn γ (Group.Abelianization.of_injective (by simpa using h))

/-- For `n ≥ 2`, twice the cubical class of the antipodal loop vanishes, as the square of the
antipodal loop is nullhomotopic. -/
theorem two_nsmul_cubicalHurewicz_antipodalLoop {n : ℕ} (hn : 2 ≤ n)
    {v : Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1} (γ : Path v (-v)) :
    2 • GenLoop.cubicalHurewicz ℤ
      ((genLoopEquivOfUnique (X := realProjective n) (Fin 1)).symm (antipodalLoop n γ)) = 0 := by
  rw [cubicalHurewicz_antipodalLoop_eq]
  simp [← map_nsmul, ← ofMul_pow, ← map_pow, fromPath_antipodalLoop_sq n hn γ]

end TauCeti.Examples.HurewiczOne
