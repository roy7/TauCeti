/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.RepresentationTheory.Quiver.AuslanderReiten.Quiver
import TauCeti.CategoryTheory.AlmostSplit.Components
import TauCeti.RepresentationTheory.Quiver.Representation.Fitting
public import TauCeti.RepresentationTheory.Quiver.Representation.FiniteDimensional
public import TauCeti.CategoryTheory.Preadditive.Radical.IrreducibleMorphismQuiver.Basic
public import TauCeti.CategoryTheory.AlmostSplit.Sequence
import Mathlib.Combinatorics.SimpleGraph.Init
import Mathlib.Data.Sym.Sym2.Init
import Mathlib.Tactic.NormNum.GCD
import Mathlib.Data.Nat.Totient

/-!
# Arrow support in Auslander–Reiten meshes

An almost-split sequence `0 ⟶ A ⟶ B ⟶ C ⟶ 0` pairs the incoming arrows at `[C]` with the
outgoing arrows at `[A]`: an arrow `[X] ⟶ [C]` exists exactly when an arrow `[A] ⟶ [X]` exists.
This supplies the support of the translation-quiver mesh relation. The theorem works with the
actual isomorphism classes and arrows of `IrreducibleMorphismQuiver`, over any field and with no
acyclicity assumption. It does not identify `A` with a chosen `D Tr C` or compute multiplicities.

## References

* M. Auslander, I. Reiten, S. Smalø, *Representation Theory of Artin Algebras*, V.5 and VII.1.
-/

public section

namespace TauCeti.IrreducibleMorphismQuiver

open CategoryTheory

universe u v w t

variable {k : Type u} {Q : Type v} [Field k] [Quiver.{w} Q] [Finite Q]

/-- An almost-split sequence pairs the support of the incoming arrows at its right-hand
end with the support of the outgoing arrows at its left-hand end. -/
theorem nonempty_arrows_of_almostSplit_iff
    {S : ShortComplex (QuiverRep.{u, v, w, t} k Q)} (hS : S.IsAlmostSplit)
    (hA : IsFinDim k Q S.X₁) (hC : IsFinDim k Q S.X₃)
    {X : QuiverRep.{u, v, w, t} k Q} (hX : IsFinDim k Q X) (hI : Indecomposable X) :
    Nonempty (of k hX hI ⟶ of k hC hS.isRightAlmostSplit_g.indecomposable) ↔
      Nonempty (of k hA hS.isLeftAlmostSplit_f.indecomposable ⟶ of k hX hI) := by
  have : IsLocalRing (End S.X₁) :=
    (QuiverRep.indecomposable_iff_isLocalRing_end hA).mp hS.isLeftAlmostSplit_f.indecomposable
  have : IsLocalRing (End S.X₃) :=
    (QuiverRep.indecomposable_iff_isLocalRing_end hC).mp hS.isRightAlmostSplit_g.indecomposable
  have : IsLocalRing (End X) := (QuiverRep.indecomposable_iff_isLocalRing_end hX).mp hI
  rw [nonempty_arrows_of_iff, nonempty_arrows_of_iff]
  exact hS.exists_isIrreducibleMorphism_into_iff_out_of hI.1

end TauCeti.IrreducibleMorphismQuiver
