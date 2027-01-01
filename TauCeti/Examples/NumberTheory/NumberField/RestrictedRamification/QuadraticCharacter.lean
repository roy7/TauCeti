/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.NumberTheory.GaloisRepresentation.GlobalRamification.QuadraticCharacter
import TauCeti.Examples.NumberTheory.NumberField.RestrictedRamification.Roots
import TauCeti.Examples.NumberTheory.NumberField.RestrictedRamification.SqrtThree
public import TauCeti.RepresentationTheory.Continuous.ContinuousRep.Operations
public import TauCeti.NumberTheory.NumberField.RestrictedRamification.Restriction
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import TauCeti.NumberTheory.GaloisRepresentation.GlobalRamification.RestrictedRamification
import TauCeti.FieldTheory.Galois.SquareRoot.Character
import TauCeti.NumberTheory.NumberField.AbsoluteGaloisGroup.Transitivity
import TauCeti.NumberTheory.NumberField.Discriminant.RamifiedSupport.Basic
import TauCeti.NumberTheory.NumberField.Discriminant.Ramification
import TauCeti.NumberTheory.NumberField.Discriminant.Relative
import TauCeti.RingTheory.Invariant.Profinite.Frobenius
import TauCeti.RingTheory.Invariant.Profinite.Basic
import TauCeti.Topology.Algebra.GroupAction.Inertia
import TauCeti.RingTheory.DedekindDomain.Discriminant.Ramification
import TauCeti.NumberTheory.DedekindDomain.RelNorm
import TauCeti.RingTheory.DedekindDomain.Discriminant.Separable
import TauCeti.RingTheory.Frobenius
import TauCeti.FieldTheory.Galois.Quotient
import TauCeti.FieldTheory.Galois.AbsoluteGaloisGroup.Basic
import TauCeti.FieldTheory.IntermediateField.Algebraic
import TauCeti.FieldTheory.IntermediateField.Lift
import TauCeti.RingTheory.DedekindDomain.Different.Basic
import TauCeti.FieldTheory.Galois.FixedField
import TauCeti.Topology.Algebra.Group.ClosedSubgroup
import TauCeti.RepresentationTheory.Character.Basic
import TauCeti.RepresentationTheory.LinHom.Basic
import TauCeti.RepresentationTheory.Simple.Basic
import TauCeti.CategoryTheory.Skeletal
import TauCeti.RepresentationTheory.Rep.Subrepresentation
import TauCeti.RepresentationTheory.Subrepresentation.Eigenvector
import TauCeti.RepresentationTheory.Subrepresentation.Semisimple
import TauCeti.RepresentationTheory.Invariants
import TauCeti.RepresentationTheory.Irreducible
import TauCeti.RepresentationTheory.FDRep.Basic
import TauCeti.Topology.Algebra.MulAction.Discrete
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Algebra.ContinuousMonoidHom.Basic
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.Topology.Algebra.Module.ModuleTopology
import TauCeti.LinearAlgebra.Dual.FiniteProjective
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.RingTheory.TensorProduct.Maps
import TauCeti.LinearAlgebra.TensorProduct.Basis
import TauCeti.Algebra.Group.Prod
import TauCeti.LinearAlgebra.Trace.Basic
import TauCeti.Algebra.Group.Subgroup.ZPowers
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd

/-!
# Checks: quadratic characters against `G_{ℚ,S}` for `S` the places above `2`

Let `F` be a number field, `a ≠ 0` in `F^alg = AlgebraicClosure F` a square root of an element of
`F`, and `η : G_F → ℤˣ` the sign character of `a`, so `g a = η(g) a`
(`TauCeti.exists_continuousMonoidHom_apply_eq_zsmul_of_sq_eq`). The rank-one representation
`TauCeti.ContinuousRep.ofCharacter η` on the discrete module `ℤ` is unramified outside `S` exactly
when `a` lies in the maximal extension `K_S` unramified outside `S`
(`TauCeti.ContinuousRep.isUnramifiedOutside_ofCharacter_iff_mem_maxUnramifiedOutside`), that is,
exactly when it factors through the restriction `G_F → G_{F,S}`
(`TauCeti.ContinuousRep.exists_res_eq_ofCharacter_iff_mem_maxUnramifiedOutside`).

For `F = ℚ` and `S` the places above `2`:

* the character of `ℚ(√3)` does not factor through `G_{ℚ,S}`, since `√3 ∉ ℚ_S`
  (`notMem_maxUnramifiedOutside_two_of_sq_eq_three`);
* the character of `ℚ(i)` factors through `G_{ℚ,S}`, since `i ∈ ℚ_S`
  (`mem_maxUnramifiedOutside_two_of_sq_eq_neg_one`).
-/

public section

open scoped NumberField

namespace TauCeti.Examples.RestrictedRamification

open TauCeti.RestrictedRamification TauCeti.ContinuousRep

/-- **The character of `ℚ(√3)` does not factor through `G_{ℚ,S}`**, `S` the places above `2`: the
line `ℤ` on which `G_ℚ` acts by the sign character of a square root of `3` is not the restriction
of a continuous representation of `G_{ℚ,S}`, since `3` ramifies in `ℚ(√3)`. -/
theorem not_exists_res_eq_ofCharacter_of_sq_eq_three {a : AlgebraicClosure ℚ}
    {η : Field.absoluteGaloisGroup ℚ →ₜ* ℤˣ} (hsq : a ^ 2 = 3)
    (hη : ∀ g : Gal(AlgebraicClosure ℚ/ℚ), g a = (η g : ℤ) • a) :
    ¬ ∃ ρ : ContinuousRep (galoisGroupS ℚ (AlgebraicClosure ℚ) {v | (2 : 𝓞 ℚ) ∈ v.asIdeal}) ℤ ℤ,
      ρ.res (restrictionS ℚ (AlgebraicClosure ℚ) _) = ofCharacter η := by
  rw [exists_res_eq_ofCharacter_iff_mem_maxUnramifiedOutside (by rintro rfl; norm_num at hsq) hη]
  exact notMem_maxUnramifiedOutside_two_of_sq_eq_three hsq

/-- **The character of `ℚ(i)` factors through `G_{ℚ,S}`**, `S` the places above `2`: the line `ℤ`
on which `G_ℚ` acts by the sign character of a square root of `-1` is the restriction of a
continuous representation of `G_{ℚ,S}`. -/
theorem exists_res_eq_ofCharacter_of_sq_eq_neg_one {a : AlgebraicClosure ℚ}
    {η : Field.absoluteGaloisGroup ℚ →ₜ* ℤˣ} (hsq : a ^ 2 = -1)
    (hη : ∀ g : Gal(AlgebraicClosure ℚ/ℚ), g a = (η g : ℤ) • a) :
    ∃ ρ : ContinuousRep (galoisGroupS ℚ (AlgebraicClosure ℚ) {v | (2 : 𝓞 ℚ) ∈ v.asIdeal}) ℤ ℤ,
      ρ.res (restrictionS ℚ (AlgebraicClosure ℚ) _) = ofCharacter η := by
  rw [exists_res_eq_ofCharacter_iff_mem_maxUnramifiedOutside (by rintro rfl; norm_num at hsq) hη]
  exact mem_maxUnramifiedOutside_two_of_sq_eq_neg_one hsq

/-- Some character of `G_ℚ` cutting out `ℚ(√3)` exists, and it does not factor through
`G_{ℚ,S}`. -/
example {a : AlgebraicClosure ℚ} (hsq : a ^ 2 = 3) :
    ∃ η : Field.absoluteGaloisGroup ℚ →ₜ* ℤˣ,
      (∀ g : Gal(AlgebraicClosure ℚ/ℚ), g a = (η g : ℤ) • a) ∧
      ¬ ∃ ρ : ContinuousRep (galoisGroupS ℚ (AlgebraicClosure ℚ)
        {v | (2 : 𝓞 ℚ) ∈ v.asIdeal}) ℤ ℤ,
        ρ.res (restrictionS ℚ (AlgebraicClosure ℚ) _) = ofCharacter η := by
  obtain ⟨η, hη⟩ := exists_continuousMonoidHom_apply_eq_zsmul_of_sq_eq (c := (3 : ℚ))
    (by rw [hsq, map_ofNat])
  exact ⟨η, hη, not_exists_res_eq_ofCharacter_of_sq_eq_three hsq hη⟩

end TauCeti.Examples.RestrictedRamification
