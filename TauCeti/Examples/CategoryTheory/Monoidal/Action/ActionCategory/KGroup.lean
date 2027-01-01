/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import Mathlib.Algebra.Category.ModuleCat.Basic
public import TauCeti.AlgebraicTopology.ClassifyingSpace.Category.Homotopy
public import TauCeti.CategoryTheory.Monoidal.Action.ActionCategory.KGroup
import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.Field.Power
import Mathlib.Data.EReal.Inv
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Data.Sym.Sym2.Init
import Mathlib.Tactic.NormNum.GCD
import Mathlib.Data.Nat.Totient
import Mathlib.Tactic.ContinuousFunctionalCalculus
import TauCeti.CategoryTheory.Functor.Currying
import TauCeti.AlgebraicTopology.SimplicialSet.ProdStdSimplex.One
import TauCeti.Topology.Homotopy.TopCat.ToSSet
import TauCeti.AlgebraicTopology.SimplicialSet.Realization.Basic
import TauCeti.AlgebraicTopology.SimplicialObject.TopCat
import TauCeti.Topology.Category.TopCat.Compact
import TauCeti.Topology.UnitInterval.PathConnected
import TauCeti.Topology.Category.TopCat.Normal
import TauCeti.Topology.Category.TopCat.DisjointOpens
import TauCeti.Topology.Category.TopCat.OpenEmbedding
import TauCeti.CategoryTheory.Limits.Types.Pushouts
import TauCeti.Topology.Category.TopCat.ClosedEmbedding
import TauCeti.Topology.Category.TopCat.Limits.Basic
import TauCeti.Topology.Coherent
import TauCeti.Topology.Homeomorph.Sigma
import TauCeti.Topology.Compactness.Paracompact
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
import TauCeti.AlgebraicTopology.SimplicialSet.Discrete
import TauCeti.AlgebraicTopology.SimplicialSet.Nerve.Basic
import TauCeti.AlgebraicTopology.SimplicialSet.TrivialFibration
import TauCeti.AlgebraicTopology.SimplicialSet.AnodyneExtensions.Cylinder
import TauCeti.AlgebraicTopology.SimplicialSet.AnodyneExtensions.LeftRight.PushoutProduct
import TauCeti.AlgebraicTopology.SimplicialSet.PiZero
import TauCeti.AlgebraicTopology.Quasicategory.Core
import TauCeti.AlgebraicTopology.SimplicialSet.Homotopy.Component
import TauCeti.AlgebraicTopology.SimplicialSet.Horn
import TauCeti.CategoryTheory.Monoidal.Closed.Cartesian
import TauCeti.CategoryTheory.Monoidal.Closed.Curry
import TauCeti.AlgebraicTopology.SimplicialSet.CompStruct
import TauCeti.AlgebraicTopology.SimplicialSet.Vertex
import TauCeti.CategoryTheory.Monoidal.Mono
import TauCeti.CategoryTheory.FiberedCategory.HomLift
import TauCeti.Topology.Homotopy.HomotopyEquiv.Basic
import TauCeti.CategoryTheory.Core
import TauCeti.CategoryTheory.Monoidal.Closed.InternalCurrying
import TauCeti.CategoryTheory.Monoidal.Epi
import TauCeti.CategoryTheory.Monoidal.Braided.Basic
import TauCeti.CategoryTheory.Monoidal.Rigid.Basic

/-!
# Checks for Quillen's category `S⁻¹S` and the K-theory space `K(S) = B(S⁻¹S)`

* On objects, the coordinate swap carries the inclusion `s ↦ (s, 𝟙_ S)` to the inclusion
  `s ↦ (𝟙_ S, s)` of `S` as the second factor.
* For the trivial monoidal groupoid, with one object and one morphism, `S⁻¹S` again has one object
  and one morphism, so `K(S)` is contractible.
* The construction needs a groupoid as input: the category of finitely generated projective
  modules over a ring, with all linear maps, has the zero module as an initial object, so its
  classifying space is contractible.
-/

public section

open CategoryTheory Limits MonoidalCategory TauCeti.CategoryTheory TauCeti.MonoidalActionCategory

namespace TauCeti.Examples.MonoidalActionCategoryKGroup

/-- The swap of `(s, 𝟙_ S)` is `(𝟙_ S, s)`: on objects, the coordinate swap carries the inclusion
`s ↦ (s, 𝟙_ S)` to the inclusion `toLoc S (𝟙_ S)` of `S` as the second factor. -/
example {S : Type*} [Category* S] [MonoidalCategory S] (s : S) :
    (locSwap S).obj ((locInclusion S).obj s) = (toLoc S (𝟙_ S)).obj s :=
  rfl

/-- For the trivial monoidal groupoid, with one object and one morphism, the K-theory space is
contractible. -/
example : ContractibleSpace (kTheorySpace (Discrete PUnit.{1})) := by
  have : Subsingleton (Loc (Discrete PUnit.{1}) (Discrete PUnit.{1})) :=
    ⟨fun _ _ ↦ MonoidalActionCategory.ext (Prod.ext (Discrete.ext rfl) (Discrete.ext rfl))⟩
  have : Nonempty (Loc (Discrete PUnit.{1}) (Discrete PUnit.{1})) := ⟨⟨(⟨⟨⟩⟩, ⟨⟨⟩⟩)⟩⟩
  have : Quiver.IsThin (Loc (Discrete PUnit.{1}) (Discrete PUnit.{1})) := fun _ _ ↦
    ⟨fun f g ↦ by
      induction f using hom_induction with | homMk s φ => ?_
      induction g using hom_induction with | homMk t ψ => ?_
      exact (homMk_eq_homMk_iff _ _).2 ⟨Discrete.eqToIso rfl, rfl⟩⟩
  infer_instance

/-- The category of finitely generated projective modules over a ring, with all linear maps, has
contractible classifying space: the zero module is an initial object. Only the groupoid of its
isomorphisms is an input for `K(S) = B(S⁻¹S)`. -/
example (R : Type) [Ring R] :
    ContractibleSpace (classifyingSpace (ObjectProperty.FullSubcategory
      fun M : ModuleCat.{0} R ↦ Module.Projective R M ∧ Module.Finite R M)) :=
  (IsInitial.isInitialOfObj (ObjectProperty.ι _)
    ⟨ModuleCat.of R (Fin 0 → R), inferInstance, inferInstance⟩
    (ModuleCat.isZero_of_subsingleton (ModuleCat.of R (Fin 0 → R))).isInitial
    ).contractibleSpace_classifyingSpace

end TauCeti.Examples.MonoidalActionCategoryKGroup
