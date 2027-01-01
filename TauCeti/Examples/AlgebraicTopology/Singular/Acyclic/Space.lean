/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicTopology.Singular.Acyclic.Space
public import TauCeti.AlgebraicTopology.Singular.Circle
public import Mathlib.Analysis.Complex.Circle
import TauCeti.Analysis.SpecialFunctions.Trigonometric.UnitInterval
import TauCeti.Topology.Instances.AddCircle.UnitInterval
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.One.Naturality
import TauCeti.AlgebraicTopology.Singular.Homotopy.WeakHomotopyEquivalence
import TauCeti.Topology.Homotopy.HomotopyGroup.TransAt
import TauCeti.AlgebraicTopology.Singular.Cubical.Normalization
import TauCeti.AlgebraicTopology.Singular.Excision
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Restrict
import TauCeti.AlgebraicTopology.Singular.Triple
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
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Terminal
import TauCeti.AlgebraicTopology.Singular.Basic
import TauCeti.Algebra.Homology.HomologySequenceBiprod
import TauCeti.CategoryTheory.Abelian.DiagramLemmas.CokernelComp
import TauCeti.AlgebraicTopology.Sphere.CubeQuotient
import TauCeti.AlgebraicTopology.FundamentalGroup.BasepointChange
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
import TauCeti.Topology.Homotopy.Extension.Ball
import TauCeti.Algebra.Homology.ModuleCat.Biprod
import TauCeti.CategoryTheory.Abelian.CommSq.Basic
import TauCeti.AlgebraicTopology.SimplicialSet.Horn
import TauCeti.CategoryTheory.Monoidal.Closed.Cartesian
import TauCeti.CategoryTheory.Monoidal.Closed.Curry
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.Analysis.Normed.Module.Ball.Action
import TauCeti.AlgebraicTopology.Sphere.Puncture
import TauCeti.Topology.Homotopy.Punctured.StarConvex
import TauCeti.Topology.Homotopy.HomotopyEquiv.Basic
import TauCeti.Topology.Algebra.SeparationQuotient.Basic
import TauCeti.Analysis.Normed.Module.Ball
import TauCeti.Analysis.Normed.Module.RCLike.Real
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Topology.Algebra.Module.FiniteDimension
import TauCeti.Analysis.Convex.Segment.Basic
import TauCeti.Algebra.Group.Conj
import TauCeti.Analysis.Complex.Circle.Basic
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Basic
import TauCeti.CategoryTheory.Monoidal.Closed.InternalCurrying
import TauCeti.CategoryTheory.Subfunctor.Basic
import TauCeti.Analysis.Normed.Algebra.NoSmallSubgroups
import TauCeti.GroupTheory.Subgroup.Centralizer
import TauCeti.GroupTheory.Abelianization.Basic
import TauCeti.Algebra.Homology.Embedding.Restriction.Homology
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.Topology.Category.TopCat.Opens
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.Algebra.Homology.ModuleCat.Basic
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.Algebra.Homology.ShortComplex.ModuleCat
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.LinearAlgebra.Dimension.FinrankOne
import TauCeti.GroupTheory.Perm.Fin
import TauCeti.Data.Set.Lattice
import TauCeti.Topology.PathComponent
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.LinearAlgebra.Dual.FiniteProjective
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Data.Fin.SuccAbove
import TauCeti.GroupTheory.Perm.Basic
import TauCeti.Data.Int.Cast.Basic
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd

/-!
# Acyclic spaces: checks

A space is acyclic (`TauCeti.IsAcyclicSpace`) if it is path-connected and its integral singular
homology vanishes in every positive degree. This file checks the definition on four spaces.

* **A point and the real line** are acyclic, since they are contractible.
* **The empty space** is not acyclic, since it is not path-connected. Its reduced homology vanishes
  in every degree all the same, so the nonemptiness in
  `TauCeti.isAcyclicSpace_iff_isZero_reducedSingularHomology` cannot be dropped. Its map to a
  point is not an isomorphism on `H₀`, which is zero for the empty space and not for a point.
* **The circle** is not acyclic: its first integral homology group is `ℤ`
  (`Circle.singularHomologyOneIso`).

## References

* C. Weibel, *The K-book*, Chapter IV, Definition 1.3.
-/

public section

namespace TauCeti.Examples.AcyclicSpace

open CategoryTheory Limits AlgebraicTopology

/-- A point is acyclic. -/
example : IsAcyclicSpace PUnit.{1} :=
  inferInstance

/-- The real line is acyclic, since it is contractible. -/
example : IsAcyclicSpace ℝ :=
  inferInstance

/-- The empty space is not acyclic. -/
example : ¬ IsAcyclicSpace Empty :=
  fun _ ↦ isEmptyElim (PathConnectedSpace.nonempty (X := Empty)).some

/-- The reduced integral homology of the empty space vanishes in every degree, although the empty
space is not acyclic. -/
example (n : ℕ) : IsZero ((reducedSingularHomologyFunctor
    (ModuleCat.of (ULift.{0} ℤ) (ULift.{0} ℤ)) n).obj (TopCat.of Empty)) :=
  isZero_reducedSingularHomologyFunctor_of_isEmpty _ _ n

/-- The map from the empty space to a point is not an isomorphism on integral homology in degree
zero: `H₀` of the empty space is zero, and `H₀` of a point is not. -/
example : ¬ IsIso (((singularHomologyFunctor (ModuleCat.{0} (ULift.{0} ℤ)) 0).obj
    (ModuleCat.of (ULift.{0} ℤ) (ULift.{0} ℤ))).map
      (TopCat.isTerminalPUnit.from (TopCat.of Empty))) := fun h ↦
  not_isZero_singularHomology_zero (X := TopCat.of PUnit.{1}) _
    (fun h₀ ↦ not_subsingleton (ULift.{0} ℤ) (ModuleCat.subsingleton_of_isZero h₀))
    ((isZero_singularHomology_of_isEmpty _ (TopCat.of Empty) 0).of_iso (@asIso _ _ _ _ _ h).symm)

/-- **The circle is not acyclic**: its first integral homology group is `ℤ`. -/
theorem not_isAcyclicSpace_circle : ¬ IsAcyclicSpace Circle := fun h ↦
  not_subsingleton (ULift.{0} ℤ) <| ModuleCat.subsingleton_of_isZero <|
    (h.isZero_singularHomology 0).of_iso
      (Circle.singularHomologyOneIso (ModuleCat.of (ULift.{0} ℤ) (ULift.{0} ℤ))).symm

end TauCeti.Examples.AcyclicSpace
