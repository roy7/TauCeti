/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.Algebra.Category.ModuleCat.Sheaf.Pushforward.Exact
import TauCeti.Algebra.Category.ModuleCat.Sheaf.ExtensionByZero
import TauCeti.CategoryTheory.Adjunction.Additive
import TauCeti.Algebra.Homology.DerivedCategory.Adjunction
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Pullback.Basic
import Mathlib.Tactic.Positivity.Finset
import Mathlib.Data.Sym.Sym2.Init
import Mathlib.Tactic.NormNum.GCD
import Mathlib.Tactic.ContinuousFunctionalCalculus
import TauCeti.Algebra.Homology.DerivedCategory.Functoriality
import TauCeti.Algebra.Category.Grp.Products
import TauCeti.Algebra.Homology.DerivedCategory.ExactFunctor
import TauCeti.Algebra.Homology.HomotopyCategory.Functor
import TauCeti.CategoryTheory.Limits.Shapes.ZeroMorphisms
import TauCeti.CategoryTheory.Shift.CommShift.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Pushforward.Basic
import TauCeti.Algebra.Homology.HomologicalComplex.Basic
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Exactness
import TauCeti.CategoryTheory.Sites.Limits
import TauCeti.CategoryTheory.Sites.Whiskering
import TauCeti.CategoryTheory.Sites.GlobalSections
import TauCeti.CategoryTheory.Sites.ConstantSheaf
import TauCeti.CategoryTheory.Limits.Final
import TauCeti.Algebra.Homology.ShortComplex.ShortExact

/-!
# Example of derived extension by zero on a slice site

For a site, the derived adjunction between extension by zero from `Over U` and restriction
to `Over U` is an instance of `Adjunction.mapDerivedCategory`.
The hom-types into `U` must be small in the module universe, as they are on a preorder.
We assume abelian sheafification on both sites and an isomorphism of coefficient sheaves.
-/

open CategoryTheory Limits DerivedCategory

namespace SheafOfModules

universe u v w a b c

variable {C : Type u} [Category.{v} C] {J : GrothendieckTopology C}
  (R : Sheaf J RingCat.{w}) (U : C) [∀ X : C, Small.{a} (X ⟶ U)]
  [HasSheafify J AddCommGrpCat.{a}] [J.WEqualsLocallyBijective AddCommGrpCat.{a}]
  [HasSheafify (J.over U) AddCommGrpCat.{a}]
  [(J.over U).WEqualsLocallyBijective AddCommGrpCat.{a}]
  {S : Sheaf (J.over U) RingCat.{w}}
  (φ : S ⟶ ((Over.forget U).sheafPushforwardContinuous RingCat.{w} (J.over U) J).obj R)
  [IsIso φ]
  [HasDerivedCategory.{b} (SheafOfModules.{a} S)]
  [HasDerivedCategory.{c} (SheafOfModules.{a} R)]

noncomputable example :
    (pullback.{a} (F := Over.forget U) φ).mapDerivedCategory ⊣
      (pushforward.{a} (F := Over.forget U) φ).mapDerivedCategory :=
  (pullbackPushforwardAdjunction (F := Over.forget U) φ).mapDerivedCategory

end SheafOfModules
