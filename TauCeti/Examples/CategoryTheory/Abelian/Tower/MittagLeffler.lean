/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.Algebra.Category.ModuleCat.Replete
import TauCeti.Algebra.Category.ModuleCat.Tower.MittagLeffler.Tower
import TauCeti.Algebra.Category.ModuleCat.Tower.TowerLim
import TauCeti.CategoryTheory.Abelian.Tower.MittagLeffler
import TauCeti.Examples.CategoryTheory.Functor.MittagLefflerTower
public import TauCeti.CategoryTheory.Preadditive.Tower.Lim
public import Mathlib.Algebra.Category.ModuleCat.Colimits
public import Mathlib.Algebra.Category.ModuleCat.Limits

/-!
# `lim¹` of Mittag–Leffler towers of modules

`ModuleCat` is replete (`TauCeti.isReplete_moduleCat`), so
`CategoryTheory.Functor.IsMittagLefflerTower.isZero_towerLimOne` applies to towers of modules. Two
Checks:

* a tower of finite abelian groups is Mittag–Leffler, hence has vanishing `lim¹`;
* for a tower of modules the general theorem agrees with the concrete one,
  `TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler`: through
  `TauCeti.ModuleTower.isMittagLeffler_iff_isMittagLefflerTower` and
  `TauCeti.ModuleTower.towerLimOneIso` it recovers the vanishing of the module `lim¹ F`.
-/

public section

open CategoryTheory Limits Opposite

namespace TauCeti

namespace MittagLefflerTowerExamples

/-- **A tower of finite abelian groups has vanishing `lim¹`.** -/
theorem isZero_towerLimOne_of_finite (F : ℕᵒᵖ ⥤ ModuleCat.{0} ℤ)
    (hF : ∀ n, Finite (F.obj (op n))) : IsZero F.towerLimOne :=
  (isMittagLefflerTower_of_finite F hF).isZero_towerLimOne

universe v u

/-- The general theorem recovers `ModuleTower.subsingleton_limOne_of_isMittagLeffler`. -/
example {R : Type u} [Ring R] (F : ModuleTower.{v} R) (hF : F.IsMittagLeffler) :
    Subsingleton F.limOne :=
  ModuleCat.subsingleton_of_isZero <|
    ((F.isMittagLeffler_iff_isMittagLefflerTower.1 hF).isZero_towerLimOne).of_iso
      F.towerLimOneIso.symm

end MittagLefflerTowerExamples

end TauCeti
