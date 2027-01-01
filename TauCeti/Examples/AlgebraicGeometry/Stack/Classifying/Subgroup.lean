/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import TauCeti.AlgebraicGeometry.Stack.Classifying.ContinuousMap
import Mathlib.Data.EReal.Inv
import TauCeti.CategoryTheory.Sites.GroupoidObject.ActionHom
import TauCeti.CategoryTheory.Sites.Descent.GroupoidObject.Quotient.LocalEquivalence
import TauCeti.CategoryTheory.Bicategory.NaturalTransformation.FullyFaithful
import TauCeti.CategoryTheory.Sites.Descent.RelativeGerbe.Composition
import TauCeti.CategoryTheory.Sites.Descent.GroupoidObject.TwoFiberProduct
import TauCeti.CategoryTheory.Sites.Descent.Stackification.Equivalence
import TauCeti.CategoryTheory.Sites.Descent.Gerbe.LocalCovers
import TauCeti.CategoryTheory.Sites.Descent.Over
import TauCeti.CategoryTheory.Comma.Over.IteratedSlice
import TauCeti.CategoryTheory.Sites.CoverPreserving
import TauCeti.CategoryTheory.Sites.Descent.LocalImage
import TauCeti.CategoryTheory.Sites.Descent.TwoFiberProduct
import TauCeti.CategoryTheory.Sites.Descent.Stackification.IsStack
import TauCeti.CategoryTheory.Limits.Shapes.Pullback.Categorical.Equivalence
import TauCeti.CategoryTheory.Limits.Shapes.Pullback.Categorical.Groupoid
import TauCeti.CategoryTheory.Sites.Precoverage
import TauCeti.CategoryTheory.Aut.Conjugation
import TauCeti.CategoryTheory.Center.Basic
import TauCeti.CategoryTheory.Sites.Sieves.Basic
import TauCeti.AlgebraicGeometry.Sites.Fppf.Covering
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.CategoryTheory.Sites.LocallyBijective
import TauCeti.Topology.Spectral.SpectralMap
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.Algebra.Group.Prod
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd

/-!
# `BH ⟶ BG` is not a relative gerbe for a proper subgroup `H` of `G`

Over an algebraically closed field and for a proper subgroup `H` of a finite group `G`, the morphism
`BH ⟶ BG` of classifying stacks of constant groups is locally essentially surjective but not a
relative gerbe. So local liftability of isomorphisms, the second condition in the definition of a
relative gerbe, does not follow from the first. The general statement, for topological groups over a
nonempty scheme, is
`AlgebraicGeometry.Scheme.not_isRelativeGerbe_classifying_map_subgroupSubtype`.

## References

* [Stacks Project, Section 78.20](https://stacks.math.columbia.edu/tag/044O)
* [Stacks Project, Section 8.11](https://stacks.math.columbia.edu/tag/06NY)
-/

public noncomputable section

open CategoryTheory AlgebraicGeometry Opposite
open TauCeti.ContinuousMonoidHom (subgroupSubtype)
open scoped Pseudofunctor.StrongTrans

universe u

namespace TauCeti.ClassifyingSubgroupExample

variable (S : Scheme.{u}) {G : Type u} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- Over an algebraically closed field, for a proper subgroup `H` of a finite group `G`, the
morphism `BH ⟶ BG` of classifying stacks of constant groups is locally essentially surjective and
is not a relative gerbe. -/
example (k : Type u) [Field k] [IsAlgClosed k] [Finite G] [DiscreteTopology G] (H : Subgroup G)
    (hH : H ≠ ⊤) :
    (Stack.classifying.map _
      (Scheme.continuousMapGroupMap (Spec (.of k))
        (subgroupSubtype H))).IsLocallyEssSurj
        (Scheme.fppfTopology.over _) ∧
      ¬ (Stack.classifying.map _
        (Scheme.continuousMapGroupMap (Spec (.of k))
          (subgroupSubtype H))).IsRelativeGerbe
          (Scheme.fppfTopology.over _) :=
  ⟨inferInstance, Scheme.not_isRelativeGerbe_classifying_map_subgroupSubtype _ hH⟩

/-- The classifying stack of the sheaf `C(-, G)` is a stack on the big fppf site and a gerbe
over it. For discrete `G`, this is the classifying stack of the constant group sheaf. -/
example :
    (Stack.classifying _ (Scheme.continuousMapGroup S G)).IsStack (Scheme.fppfTopology.over S) ∧
      (Stack.terminal.lift (Stack.classifying _ (Scheme.continuousMapGroup S G))).IsRelativeGerbe
        (Scheme.fppfTopology.over S) :=
  ⟨inferInstance, inferInstance⟩

end TauCeti.ClassifyingSubgroupExample
