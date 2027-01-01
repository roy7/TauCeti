/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.CategoryTheory.Preadditive.LeftPerfect.Free
public import TauCeti.CategoryTheory.Preadditive.ModCat.Semiperfect
import Mathlib.Tactic.Positivity.Finset
import Mathlib.Tactic.Continuity.Init
import Mathlib.Data.Rat.Floor
import Mathlib.Data.Sym.Sym2.Init
import Mathlib.Tactic.NormNum.GCD
import Mathlib.Data.Nat.Totient
import TauCeti.CategoryTheory.Preadditive.Radical.Free
import TauCeti.CategoryTheory.Preadditive.Semiperfect.Free
import TauCeti.CategoryTheory.Linear.Free
import TauCeti.CategoryTheory.Preadditive.MorphismIdeal.TNilpotent.SingleObj
import TauCeti.CategoryTheory.Preadditive.Radical.Quotient.Category
import TauCeti.CategoryTheory.Semisimple.Coproduct
import TauCeti.CategoryTheory.Preadditive.Projective.Cover
import TauCeti.CategoryTheory.Preadditive.ModCat.LeftPerfect.TNilpotent
import TauCeti.SetTheory.Cardinal.Arithmetic
import TauCeti.SetTheory.Cardinal.HasCardinalLT
import TauCeti.SetTheory.Ordinal.ToType
import TauCeti.CategoryTheory.Preadditive.ModCat.CompactSubobjects
import TauCeti.CategoryTheory.Preadditive.ModCat.VonNeumannRegular
import TauCeti.CategoryTheory.Preadditive.ModCat.Flat.Factorization
import TauCeti.CategoryTheory.Preadditive.VonNeumannRegular
import TauCeti.CategoryTheory.Preadditive.Mat.Karoubi
import TauCeti.CategoryTheory.Preadditive.Projective.FiniteProducts
import TauCeti.CategoryTheory.Preadditive.KrullSchmidt.Semiperfect
import TauCeti.CategoryTheory.Preadditive.MorphismIdeal.Biproduct
import TauCeti.RingTheory.Idempotents.Semiperfect
import TauCeti.RingTheory.Idempotents.Corner.Local
import TauCeti.RingTheory.Idempotents.Corner.Jacobson
import TauCeti.Algebra.Module.Projective.Local
import TauCeti.RingTheory.Idempotents.Conjugate
import TauCeti.RingTheory.Idempotents.Hom
import TauCeti.CategoryTheory.Retract.Basic
import TauCeti.CategoryTheory.Preadditive.Indecomposable
import TauCeti.CategoryTheory.Linear.Biproduct
import TauCeti.CategoryTheory.Preadditive.IdentityDecomposition
import TauCeti.Order.Atoms
import TauCeti.RingTheory.Idempotents.Projective
import TauCeti.RingTheory.Idempotents.Quotient.Principal
import TauCeti.CategoryTheory.Functor.OfSequence
import TauCeti.CategoryTheory.Abelian.Subobject.Modular
import TauCeti.CategoryTheory.Abelian.ImageSubobject
import TauCeti.CategoryTheory.Preadditive.ModCat.Grothendieck
import TauCeti.CategoryTheory.Functor.LocallySmall
import TauCeti.CategoryTheory.Preadditive.Mono
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Basic
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.RingTheory.LocalRing.Residue
import TauCeti.RingTheory.Jacobson.MulOpposite
import TauCeti.LinearAlgebra.PerfectPairing.Basis
import TauCeti.Algebra.Ring.Units
import TauCeti.RingTheory.Idempotents.Primitive.Decomposition
import TauCeti.RingTheory.Idempotents.Module
import TauCeti.LinearAlgebra.Dimension.DirectSum
import TauCeti.RingTheory.KrullSchmidt.Existence
import TauCeti.RingTheory.KrullSchmidt.Uniqueness
import TauCeti.Logic.Equiv.Option
import TauCeti.RingTheory.KrullSchmidt.Exchange
import TauCeti.LinearAlgebra.Projection
import TauCeti.Order.SupIndep
import TauCeti.Algebra.Group.Idempotent
import TauCeti.LinearAlgebra.End.Basic
import TauCeti.RingTheory.LocalRing.Basic
import TauCeti.Algebra.Module.Submodule.Superfluous
import TauCeti.RingTheory.Jacobson.Module

/-!
# Tests: perfectness of linear `A_∞` and of the arrow category `0 ⟶ 1`

* Linear `A_∞`, the `k`-linearization `Free k ℕ` of the order `0 ⟶ 1 ⟶ 2 ⟶ ⋯`, is semilocal and
  right perfect but not left perfect, and the Bass module of its arrows `i ⟶ i + 1` is a nonzero
  module `B` with `J · B = B`.
* The `k`-linearization `Free k (Fin 2)` of the arrow `0 ⟶ 1` is perfect on both sides, and its
  finitely generated projective modules form a Krull–Schmidt category.
-/

public section

open CategoryTheory

namespace TauCeti

variable (k : Type) [Field k]

/-- Linear `A_∞` is semilocal. -/
example : IsSemilocalCategory (Free k ℕ) := inferInstance

/-- Linear `A_∞` is right perfect. -/
example : IsLeftPerfectCategory (Free k ℕ)ᵒᵖ := inferInstance

/-- Linear `A_∞` is not left perfect. -/
example : ¬ IsLeftPerfectCategory (Free k ℕ) := not_isLeftPerfectCategory_free_nat k

/-- The Bass module `B` of the arrows `i ⟶ i + 1` of linear `A_∞` satisfies `J · B = B ≠ 0`. -/
example :
    let B := ModCat.bassModule (fun n ↦ (Free.embedding k ℕ).obj n)
      fun n ↦ (Free.embedding k ℕ).map (homOfLE n.le_succ)
    (jacobsonRadicalIdeal (Free k ℕ) : LeftMorphismIdeal (Free k ℕ)).smul B = ⊤ ∧
      ¬ Limits.IsZero B :=
  ⟨smul_bassModule_free_eq_top k strictMono_id, not_isZero_bassModule_free k monotone_id⟩

/-- The linearization of the arrow `0 ⟶ 1` is left perfect. -/
example : IsLeftPerfectCategory (Free k (Fin 2)) := inferInstance

/-- The linearization of the arrow `0 ⟶ 1` is right perfect. -/
example : IsLeftPerfectCategory (Free k (Fin 2))ᵒᵖ := inferInstance

/-- The finitely generated projective modules over the linearization of the arrow `0 ⟶ 1` form a
Krull–Schmidt category. -/
example : IsKrullSchmidt (ModCat.proj (Free k (Fin 2))).FullSubcategory :=
  ModCat.isSemiperfectCategory_iff_isKrullSchmidt_proj.1 inferInstance

end TauCeti
