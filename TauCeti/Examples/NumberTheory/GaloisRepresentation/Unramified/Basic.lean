/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.NumberTheory.GaloisRepresentation.Unramified.Basic
import TauCeti.NumberTheory.GaloisRepresentation.Unramified.Operations
import TauCeti.NumberTheory.GaloisRepresentation.Unramified.Restriction
import TauCeti.NumberTheory.LocalField.Unramified.Inertia.Cyclotomic
import Mathlib.LinearAlgebra.Charpoly.ToMatrix
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import TauCeti.NumberTheory.LocalField.WildInertia.Extension
import TauCeti.RepresentationTheory.Continuous.ContinuousRep.Charpoly
import TauCeti.NumberTheory.LocalField.TamelyRamified.NormalClosure
import TauCeti.NumberTheory.LocalField.TamelyRamified.BaseChange
import TauCeti.NumberTheory.LocalField.Unramified.Inertia.Extension
import TauCeti.NumberTheory.LocalField.TamelyRamified.Basic
import TauCeti.FieldTheory.Galois.AbsoluteGaloisGroup.Quotient
import TauCeti.NumberTheory.Cyclotomic.CyclotomicCharacter
import TauCeti.FieldTheory.Galois.Quotient
import TauCeti.LinearAlgebra.Matrix.Charpoly.Smul
import TauCeti.FieldTheory.IntermediateField.Algebraic
import TauCeti.FieldTheory.IntermediateField.Lift
import TauCeti.NumberTheory.LocalField.AlgebraicExtension.IntermediateField
import TauCeti.NumberTheory.LocalField.Frobenius.Basic
import TauCeti.NumberTheory.RamificationInertia.Galois
import TauCeti.NumberTheory.NumberField.AutomorphismAction
import TauCeti.RingTheory.Ideal.Inertia
import TauCeti.Algebra.Group.Subgroup.FiniteFiltration
import TauCeti.Algebra.Ring.Action.End
import TauCeti.RingTheory.LocalRing.Pointwise
import TauCeti.NumberTheory.LocalField.Teichmuller
import TauCeti.RingTheory.Valuation.ValuativeRel.Action
import TauCeti.RingTheory.RootsOfUnity.Henselian
import TauCeti.RingTheory.RootsOfUnity.IntegrallyClosed
import TauCeti.GroupTheory.Torsion.Map
import TauCeti.NumberTheory.LocalField.Unramified.Criterion
import TauCeti.NumberTheory.LocalField.Different.Basic
import TauCeti.RingTheory.Subring.Torsion
import TauCeti.RingTheory.AdicCompletion.Pi
import TauCeti.Algebra.Order.Floor.Div
import TauCeti.RingTheory.DedekindDomain.Different
import TauCeti.RingTheory.Trace.QuotientPow
import TauCeti.NumberTheory.LocalField.FiniteExtension.Basic
import TauCeti.Data.Int.WithZero
import TauCeti.RingTheory.Valuation.AbsoluteValue
import TauCeti.RingTheory.Valuation.ValuativeRel.Basic
import TauCeti.GroupTheory.Index.Prime.Part
import TauCeti.Topology.Algebra.Group.Profinite.Completion
import TauCeti.Topology.Algebra.Group.Profinite.FiniteQuotients
import TauCeti.Topology.Algebra.Group.Profinite.Generation
import TauCeti.Topology.Algebra.Group.GeneratingTuples
import TauCeti.Topology.Algebra.Group.Profinite.Hopfian
import TauCeti.Topology.Algebra.Group.OpenSubgroup.TopologicallyFinitelyGenerated
import TauCeti.Topology.Algebra.Group.Profinite.Limit
import TauCeti.Topology.Compactness.InverseSystem
import TauCeti.FieldTheory.Normal.Closure
import TauCeti.GroupTheory.QuotientGroup.Index
import TauCeti.GroupTheory.QuotientGroup.ThirdIso
import TauCeti.Topology.Algebra.Group.Profinite.Basic
import TauCeti.RingTheory.AdicCompletion.Pow
import TauCeti.RingTheory.DiscreteValuationRing.Basic
import TauCeti.Algebra.CharP.LocalRing
import TauCeti.RepresentationTheory.Charpoly
import TauCeti.FieldTheory.Galois.FixedField
import TauCeti.FieldTheory.KrullTopology
import TauCeti.Topology.Algebra.Group.Basic
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.RingTheory.Unramified.LocalRing
import TauCeti.LinearAlgebra.Trace.Exact
import TauCeti.RepresentationTheory.Character.Basic
import TauCeti.RepresentationTheory.LinHom.Basic
import TauCeti.FieldTheory.IntermediateField.Adjoin.EqTop
import TauCeti.FieldTheory.IsSepClosed
import TauCeti.RingTheory.LocalRing.Localization
import TauCeti.RepresentationTheory.Simple.Basic
import TauCeti.CategoryTheory.Skeletal
import TauCeti.RepresentationTheory.Rep.Subrepresentation
import TauCeti.RepresentationTheory.Subrepresentation.Eigenvector
import TauCeti.RepresentationTheory.Subrepresentation.Semisimple
import TauCeti.RepresentationTheory.Invariants
import TauCeti.RepresentationTheory.Irreducible
import TauCeti.Algebra.MonoidAlgebra.MapDomain
import TauCeti.RepresentationTheory.FDRep.Basic
import TauCeti.RingTheory.RootsOfUnity.Finite
import TauCeti.RingTheory.RootsOfUnity.Basic
import TauCeti.RingTheory.Valuation.Basic
import TauCeti.Topology.Algebra.Group.Quotient.Basic
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.GroupTheory.GroupAction.ConjAct
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.Topology.Algebra.Module.ModuleTopology
import TauCeti.LinearAlgebra.Dual.FiniteProjective
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.Topology.Discrete
import TauCeti.RingTheory.TensorProduct.Maps
import TauCeti.LinearAlgebra.TensorProduct.Basis
import TauCeti.Algebra.Group.Prod
import TauCeti.LinearAlgebra.Trace.Basic
import TauCeti.LinearAlgebra.Trace.Prod
import TauCeti.Data.ZMod.FinEquiv
import TauCeti.Algebra.Group.Subgroup.ZPowers
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd

/-!
# Checks for unramified local Galois representations and Frobenius polynomials

For a nonarchimedean local field `K` with residue field of `q` elements and a prime `ℓ` different
from the residue characteristic, the Tate module `ℤ_ℓ(1)` (the line of the `ℓ`-adic cyclotomic
character) is unramified with Frobenius polynomial `X - q`; its geometric polynomial is
`X - q⁻¹`. The trivial representation of rank `n` has Frobenius polynomial `(X - 1)^n`, and a
representation whose Frobenius acts by a unipotent matrix `!![1, a; 0, 1]` has the Frobenius
polynomial of the trivial representation of rank two, as for its semisimplification; more
generally an extension of trivial representations has the Frobenius polynomial of a trivial
representation. Restricted to a finite extension `L/K` of residue degree `f`, the Tate module
`ℤ_ℓ(1)` has Frobenius polynomial `X - q^f`, where `q^f` is the cardinality of the residue field
of `L`.
-/

open Polynomial TauCeti TauCeti.ContinuousRep ValuativeRel

variable {K : Type*} [Field K] [ValuativeRel K] [TopologicalSpace K] [IsNonarchimedeanLocalField K]

-- `ℤ_ℓ(1)` is unramified with Frobenius polynomial `X - q`, not `X - q⁻¹` ...
example (ℓ : ℕ) [Fact ℓ.Prime] (hℓ : ℓ.Coprime (ringChar (𝓀[K]))) :
    (ofCharacter (continuousLocalCyclotomicCharacter ℓ K)).IsUnramified ∧
      (ofCharacter (continuousLocalCyclotomicCharacter ℓ K)).frobCharpoly =
        X - C (Nat.card (𝓀[K]) : ℤ_[ℓ]) := by
  refine ⟨(isUnramified_ofCharacter_iff _).2 fun σ hσ ↦ ?_, ?_⟩
  · simpa using localCyclotomicCharacter_eq_one_of_mem_inertiaSubgroup ℓ hℓ hσ
  · rw [frobCharpoly_ofCharacter, continuousLocalCyclotomicCharacter_apply,
      (isArithFrobeniusLift_arithFrobLift K).coe_localCyclotomicCharacter ℓ hℓ]

-- ... while its geometric Frobenius polynomial is `X - q⁻¹`.
example (ℓ : ℕ) [Fact ℓ.Prime] (hℓ : ℓ.Coprime (ringChar (𝓀[K]))) :
    ∃ u : ℤ_[ℓ]ˣ, (u : ℤ_[ℓ]) = Nat.card (𝓀[K]) ∧
      (ofCharacter (continuousLocalCyclotomicCharacter ℓ K)).frobCharpolyGeom =
        X - C ((u⁻¹ : ℤ_[ℓ]ˣ) : ℤ_[ℓ]) := by
  refine ⟨localCyclotomicCharacter ℓ K (arithFrobLift K),
    (isArithFrobeniusLift_arithFrobLift K).coe_localCyclotomicCharacter ℓ hℓ, ?_⟩
  rw [frobCharpolyGeom_ofCharacter, continuousLocalCyclotomicCharacter_apply]

-- The trivial representation of rank `n` has Frobenius polynomial `(X - 1)^n`.
example (A : Type*) [CommRing A] [TopologicalSpace A] [Nontrivial A] (n : ℕ) :
    (ContinuousRep.trivial (Field.absoluteGaloisGroup K) A (Fin n → A)).frobCharpoly =
      (X - 1) ^ n := by
  simp

-- A unipotent Frobenius `!![1, a; 0, 1]` has the Frobenius polynomial of the trivial
-- representation of rank two.
example {A M : Type*} [CommRing A] [Nontrivial A] [AddCommGroup M] [Module A M]
    [TopologicalSpace M] [Module.Free A M] [Module.Finite A M]
    (ρ : ContinuousRep (Field.absoluteGaloisGroup K) A M) (b : Module.Basis (Fin 2) A M) (a : A)
    (h : LinearMap.toMatrix b b (ρ (arithFrobLift K)) = !![1, a; 0, 1]) :
    ρ.frobCharpoly = (ContinuousRep.trivial (Field.absoluteGaloisGroup K) A M).frobCharpoly := by
  rw [frobCharpoly_trivial, Module.finrank_eq_card_basis b, frobCharpoly_def,
    ← LinearMap.charpoly_toMatrix _ b, h, Matrix.charpoly_fin_two]
  simp [Matrix.trace_fin_two_of, Matrix.det_fin_two_of]
  ring

-- An extension of trivial representations has the Frobenius polynomial of a trivial
-- representation: the Frobenius polynomial does not see the extension.
example {A M : Type*} [CommRing A] [Nontrivial A] [AddCommGroup M] [Module A M]
    [TopologicalSpace M] [ContinuousAdd M] [Module.Free A M] [Module.Finite A M]
    (ρ : ContinuousRep (Field.absoluteGaloisGroup K) A M) (W : Submodule A M)
    (hW : ∀ g, ∀ x ∈ W, ρ g x ∈ W) [Module.Free A W] [Module.Finite A W]
    [Module.Free A (M ⧸ W)] [Module.Finite A (M ⧸ W)]
    (h₁ : ρ.subrepresentation W hW = ContinuousRep.trivial _ A W)
    (h₂ : ρ.quotient W hW = ContinuousRep.trivial _ A (M ⧸ W)) :
    ρ.frobCharpoly = (X - 1) ^ (Module.finrank A W + Module.finrank A (M ⧸ W)) := by
  rw [frobCharpoly_eq_subrepresentation_mul_quotient ρ W hW, h₁, h₂, frobCharpoly_trivial,
    frobCharpoly_trivial, pow_add]

-- Restricted to `G_L` for a finite extension `L/K`, the Tate module `ℤ_ℓ(1)` has Frobenius
-- polynomial `X - q_L`, where `q_L = q^f` is the cardinality of the residue field of `L`.
example (ℓ : ℕ) [Fact ℓ.Prime] (hℓ : ℓ.Coprime (ringChar (𝓀[K]))) {L : Type*} [Field L]
    [ValuativeRel L] [TopologicalSpace L] [IsNonarchimedeanLocalField L] [Algebra K L]
    [ValuativeExtension K L] [FiniteDimensional K L] (ι : L →ₐ[K] SeparableClosure K) :
    ((ofCharacter (continuousLocalCyclotomicCharacter ℓ K)).res
      (continuousAbsoluteGaloisGroupExtend K L ι)).frobCharpoly =
        X - C (Nat.card (𝓀[L]) : ℤ_[ℓ]) := by
  have h : (ofCharacter (continuousLocalCyclotomicCharacter ℓ K)).IsUnramified :=
    (isUnramified_ofCharacter_iff _).2 fun σ hσ ↦ by
      simpa using localCyclotomicCharacter_eq_one_of_mem_inertiaSubgroup ℓ hℓ hσ
  rw [h.frobCharpoly_res_continuousAbsoluteGaloisGroupExtend, ← map_pow,
    charpoly_ofCharacter_apply, map_pow, Units.val_pow_eq_pow_val,
    continuousLocalCyclotomicCharacter_apply,
    (isArithFrobeniusLift_arithFrobLift K).coe_localCyclotomicCharacter ℓ hℓ,
    natCard_residueField K L, Nat.cast_pow]
