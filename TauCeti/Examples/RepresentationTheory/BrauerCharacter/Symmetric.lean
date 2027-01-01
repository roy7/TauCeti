/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import TauCeti.Examples.RepresentationTheory.GroupAlgebra.PRegularClasses.Symmetric
public import TauCeti.RepresentationTheory.BrauerCharacter.Basic
public import TauCeti.RepresentationTheory.Symmetric.Modular.Three.CharTwo
public import TauCeti.RepresentationTheory.Symmetric.Modular.Three.Irreducible
import TauCeti.RepresentationTheory.BrauerCharacter.Permutation
import Mathlib.RingTheory.Henselian
import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.RingTheory.RootsOfUnity.EnoughRootsOfUnity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.Algebra
import TauCeti.RepresentationTheory.GroupAlgebra.Block.Criterion
import TauCeti.RepresentationTheory.GroupAlgebra.Block.Lift
import TauCeti.RepresentationTheory.CharacterTable.ClassSum.CenterMap
import TauCeti.LinearAlgebra.Basis.AlgHom
import TauCeti.RepresentationTheory.Augmentation.BaseChange
import TauCeti.RepresentationTheory.Augmentation.Projection
import TauCeti.RepresentationTheory.GroupAlgebra.PRegularClasses
import TauCeti.Algebra.Group.ConjFinite
import TauCeti.RepresentationTheory.PGroupInvariants
import TauCeti.GroupTheory.Perm.SwapFactors
import TauCeti.RepresentationTheory.RelativeNorm
import TauCeti.RepresentationTheory.Coset
import TauCeti.LinearAlgebra.Basis.SumCoords
import TauCeti.GroupTheory.DoubleCoset.Orbits
import TauCeti.GroupTheory.GroupAction.Burnside
import TauCeti.GroupTheory.Coxeter.ExchangeCondition
import TauCeti.GroupTheory.Coxeter.Dihedral
import TauCeti.GroupTheory.Coxeter.StrongExchange
import TauCeti.GroupTheory.Coxeter.Basic
import TauCeti.GroupTheory.Coxeter.Matrix
import TauCeti.RepresentationTheory.Rep.ChangeOfGroup
import TauCeti.RepresentationTheory.Charpoly
import TauCeti.LinearAlgebra.Charpoly.Quotient
import TauCeti.RingTheory.Idempotents.Primitive.Central
import TauCeti.RepresentationTheory.Character.Basic
import TauCeti.RepresentationTheory.FreeOfBasis
import TauCeti.Algebra.MonoidAlgebra.Basis
import TauCeti.Algebra.MonoidAlgebra.CharacterTwist
import TauCeti.RepresentationTheory.Simple.Basic
import TauCeti.CategoryTheory.Skeletal
import TauCeti.RepresentationTheory.Rep.Subrepresentation
import TauCeti.RepresentationTheory.Subrepresentation.Eigenvector
import TauCeti.RepresentationTheory.Subrepresentation.Semisimple
import TauCeti.RepresentationTheory.Invariants
import TauCeti.RepresentationTheory.Irreducible
import TauCeti.Algebra.MonoidAlgebra.MapDomain
import TauCeti.RepresentationTheory.FDRep.Basic
import TauCeti.Algebra.MonoidAlgebra.RightInvariant
import TauCeti.RepresentationTheory.Rep.TensorShortExact
import TauCeti.LinearAlgebra.Eigenspace.Split
import TauCeti.GroupTheory.Perm.Inversion
import TauCeti.Algebra.MonoidAlgebra.Eigenvector
import TauCeti.Algebra.MonoidAlgebra.Basic
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Data.Setoid.Basic
import TauCeti.Algebra.Algebra.PPowerCommutator.Split
import TauCeti.RingTheory.TensorProduct.Maps
import TauCeti.LinearAlgebra.TensorProduct.Basis
import TauCeti.LinearAlgebra.Trace.Basic
import TauCeti.Data.Int.Cast.Basic
import TauCeti.RingTheory.Idempotents.Primitive.Decomposition
import TauCeti.RingTheory.Idempotents.Module
import TauCeti.LinearAlgebra.Dimension.DirectSum
import TauCeti.Algebra.Group.Subgroup.Map
import TauCeti.RingTheory.KrullSchmidt.Existence
import TauCeti.RingTheory.KrullSchmidt.Uniqueness
import TauCeti.Logic.Equiv.Option
import TauCeti.RingTheory.KrullSchmidt.Exchange
import TauCeti.LinearAlgebra.Projection
import TauCeti.Order.SupIndep
import TauCeti.Algebra.Group.Idempotent
import TauCeti.LinearAlgebra.End.Basic
import TauCeti.RingTheory.LocalRing.Basic

/-!
# Examples: the simple modules and Brauer tables of `S₃` at `p = 3` and `p = 2`

Checks for the basis theorem and the count of `p`-regular classes on `S₃ = Equiv.Perm (Fin 3)`,
with `ρ` the `3`-cycle `(0 1 2)` and `s` the transposition `(0 1)`:

* `p = 3`: over every field `k` of characteristic `3` the simple modules are the trivial and sign
  lines (`Representation.IsIrreducible.nonempty_equiv_trivial_or_sign_perm_fin_three`), and they
  are not isomorphic (`TauCeti.not_nonempty_equiv_trivial_sign`), against the two `3`-regular
  classes, of `1` and `s`. With `m = 2`, for every `τ : rootsOfUnity 2 k ≃* rootsOfUnity 2 L` into
  a domain `L`, the Brauer table on the classes of `1` and `s` is `[[1, 1], [1, -1]]`
  (`brauerTableThree_eq`), of determinant `-2` (`det_brauerTableThree`).
* `p = 2`: over every field `k` of characteristic `2` the simple modules are the trivial line and
  the two-dimensional standard representation
  (`Representation.IsIrreducible.nonempty_equiv_trivial_or_standard_perm_fin_three`), which are not
  isomorphic (`TauCeti.nonempty_equiv_trivial_standardRepresentation_iff`), against the two
  `2`-regular classes, of `1` and `ρ`. Over a field of characteristic `2` with a primitive cube
  root of unity, with `m = 3`, the Brauer table on the classes of `1` and `ρ` is
  `[[1, 1], [2, -1]]` (`brauerTableTwo_eq`), of determinant `-3` (`det_brauerTableTwo`).
-/

public section

namespace TauCeti.Examples.BrauerCharacterSymmetric

open _root_.Representation Module TauCeti.GroupAlgebraBlockExamples
  TauCeti.PRegularClassesSymmetricExamples

/-! ### `p = 3` -/

section Three

variable {k : Type*} [Field k] [CharP k 3]

-- The simple modules of `S₃` in characteristic `3` are the trivial and sign lines.
example {V : Type*} [AddCommGroup V] [Module k V] {σ : Representation k S₃ V}
    (hσ : σ.IsIrreducible) :
    Nonempty (σ.Equiv (trivial k S₃ k)) ∨
      Nonempty (σ.Equiv (ofLinearCharacter (signLinearCharacter k (Fin 3)))) :=
  hσ.nonempty_equiv_trivial_or_sign_perm_fin_three

-- Both lines are simple.
example : (trivial k S₃ k).IsIrreducible ∧
    (ofLinearCharacter (signLinearCharacter k (Fin 3))).IsIrreducible :=
  ⟨inferInstance, inferInstance⟩

-- They are not isomorphic, since `2 ≠ 0` in characteristic `3`.
example :
    ¬ Nonempty ((trivial k S₃ k).Equiv (ofLinearCharacter (signLinearCharacter k (Fin 3)))) :=
  have : NeZero (2 : k) :=
    ⟨CharP.cast_ne_zero_of_ne_of_prime k Nat.prime_two (by decide : 3 ≠ 2)⟩
  not_nonempty_equiv_trivial_sign k (Fin 3)

-- `S₃` has two `3`-regular classes, as many as simple modules in characteristic `3`.
example : Nat.card (pRegularConjClasses 3 S₃) = 2 :=
  card_pRegularConjClasses_three

variable {L : Type*} [CommRing L] [IsDomain L] (τ : rootsOfUnity 2 k ≃* rootsOfUnity 2 L)

/-- The transposition `s` is `3`-regular. -/
private theorem coprime_three_orderOf_s : Nat.Coprime 3 (orderOf s) := by
  rw [orderOf_eq]
  decide

/-- The Brauer table of `S₃` at `p = 3` with `m = 2`: rows the trivial and sign lines, columns
the classes of `1` and of the transposition `s`. -/
noncomputable def brauerTableThree : Matrix (Fin 2) (Fin 2) L :=
  Matrix.of fun i j ↦
    (![trivial k S₃ k, ofLinearCharacter (signLinearCharacter k (Fin 3))] i).brauerCharacter
      3 τ (![1, s] j)

/-- **The Brauer table of `S₃` at `p = 3` is `[[1, 1], [1, -1]]`.** -/
theorem brauerTableThree_eq : brauerTableThree τ = !![1, 1; 1, -1] := by
  have hs : (-1 : k) ^ 2 = 1 := by norm_num
  ext i j
  fin_cases i <;> fin_cases j
  · simp [brauerTableThree]
  · simp [brauerTableThree, brauerCharacter_trivial 3 τ coprime_three_orderOf_s]
  · simp [brauerTableThree, finrank_self]
  · simp [brauerTableThree, brauerCharacter_ofLinearCharacter 3 τ _ coprime_three_orderOf_s,
      rootsOfUnityLift_neg_one τ (Ring.neg_one_ne_one_of_char_ne_two
        (by rw [ringChar.eq k 3]; decide)) hs]

/-- **The Brauer table of `S₃` at `p = 3` has determinant `-2`**, which is nonzero in every domain
of characteristic other than `2`, for instance `ℂ`. -/
theorem det_brauerTableThree : (brauerTableThree τ).det = -2 := by
  rw [brauerTableThree_eq, Matrix.det_fin_two_of]
  ring

end Three

/-! ### `p = 2` -/

section Two

variable {k : Type*} [Field k] [CharP k 2]

-- The simple modules of `S₃` in characteristic `2` are the trivial line and the standard
-- representation.
example {V : Type*} [AddCommGroup V] [Module k V] {σ : Representation k S₃ V}
    (hσ : σ.IsIrreducible) :
    Nonempty (σ.Equiv (trivial k S₃ k)) ∨
      Nonempty (σ.Equiv (standardRepresentation k (Fin 3))) :=
  hσ.nonempty_equiv_trivial_or_standard_perm_fin_three

-- Both are simple: the standard representation because `3 ≠ 0` in characteristic `2`.
example : (trivial k S₃ k).IsIrreducible ∧ (standardRepresentation k (Fin 3)).IsIrreducible :=
  ⟨inferInstance, isIrreducible_standardRepresentation_fin_three
    (CharP.cast_ne_zero_of_ne_of_prime k (by decide : Nat.Prime 3) (by decide : 2 ≠ 3))⟩

-- Three labels rule out an isomorphism, even in characteristic `2`.
example {R : Type*} [Semiring R] [Nontrivial R] :
    ¬ Nonempty ((trivial R S₃ R).Equiv (standardRepresentation R (Fin 3))) :=
  nonempty_equiv_trivial_standardRepresentation_iff.not.mpr (by simp)

-- `S₃` has two `2`-regular classes, as many as simple modules in characteristic `2`.
example : Nat.card (pRegularConjClasses 2 S₃) = 2 :=
  card_pRegularConjClasses_two

variable [HasEnoughRootsOfUnity k 3] {L : Type*} [CommRing L] [IsDomain L]
  (τ : rootsOfUnity 3 k ≃* rootsOfUnity 3 L)

/-- The Brauer table of `S₃` at `p = 2` with `m = 3`: rows the trivial line and the standard
representation, columns the classes of `1` and of the `3`-cycle `ρ`. -/
noncomputable def brauerTableTwo : Matrix (Fin 2) (Fin 2) L :=
  !![(trivial k S₃ k).brauerCharacter 2 τ 1, (trivial k S₃ k).brauerCharacter 2 τ ρ;
    (standardRepresentation k (Fin 3)).brauerCharacter 2 τ 1,
    (standardRepresentation k (Fin 3)).brauerCharacter 2 τ ρ]

/-- The `3`-cycle `ρ` has order `3`. -/
private theorem orderOf_ρ : orderOf ρ = 3 := by
  rw [orderOf_eq]
  decide

omit [CharP k 2] in
/-- **The Brauer table of `S₃` at `p = 2` is `[[1, 1], [2, -1]]`**: the standard representation
takes at `g` the number of fixed points of `g` on `Fin 3` less one. -/
theorem brauerTableTwo_eq : brauerTableTwo τ = !![1, 1; 2, -1] := by
  have hρ2 : Nat.Coprime 2 (orderOf ρ) := by
    rw [orderOf_ρ]
    decide
  have hρ3 : orderOf ρ ∣ 3 := by rw [orderOf_ρ]
  have hfix : MulAction.fixedBy (Fin 3) ρ = ∅ := by
    ext x
    simp only [MulAction.mem_fixedBy, Equiv.Perm.smul_def, Set.mem_empty_iff_false, iff_false]
    revert x
    decide
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [brauerTableTwo, brauerCharacter_trivial 2 τ hρ2,
      ← toRepresentation_augmentationSubrepresentation,
      brauerCharacter_augmentationSubrepresentation_eq_natCard_sub_one 2 τ hρ2 hρ3, hfix,
      finrank_augmentationSubrepresentation]

omit [CharP k 2] in
/-- **The Brauer table of `S₃` at `p = 2` has determinant `-3`**, which is nonzero in every domain
of characteristic other than `3`, for instance `ℂ`. -/
theorem det_brauerTableTwo : (brauerTableTwo τ).det = -3 := by
  rw [brauerTableTwo_eq, Matrix.det_fin_two_of]
  ring

end Two

end TauCeti.Examples.BrauerCharacterSymmetric
