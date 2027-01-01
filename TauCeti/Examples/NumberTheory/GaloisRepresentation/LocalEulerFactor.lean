/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.Algebra.Polynomial.Reverse
import TauCeti.NumberTheory.GaloisRepresentation.LocalEulerFactor
import TauCeti.NumberTheory.LocalField.Unramified.Inertia.Cyclotomic
import TauCeti.NumberTheory.Padics.Basic
import TauCeti.RepresentationTheory.Continuous.ContinuousRep.Charpoly
import TauCeti.NumberTheory.LocalField.TamelyRamified.NormalClosure
import TauCeti.NumberTheory.LocalField.TamelyRamified.BaseChange
import TauCeti.NumberTheory.LocalField.TamelyRamified.Basic
import TauCeti.FieldTheory.Galois.AbsoluteGaloisGroup.Quotient
import TauCeti.NumberTheory.Cyclotomic.CyclotomicCharacter
import TauCeti.FieldTheory.Galois.Quotient
import TauCeti.FieldTheory.Galois.AbsoluteGaloisGroup.Map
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
# Checks for local Euler factors

For a nonarchimedean local field `K` with residue field of `q` elements and a prime `ℓ` different
from the residue characteristic, the `ℓ`-adic cyclotomic character `ω` has local Euler factor
`1 - q⁻¹ X`. The polynomial `det(1 - X ω(Φ))` formed with an arithmetic Frobenius lift `Φ` is
`1 - q X`, which is different.
-/

open Polynomial TauCeti TauCeti.ContinuousRep ValuativeRel

variable {K : Type*} [Field K] [ValuativeRel K] [TopologicalSpace K] [IsNonarchimedeanLocalField K]
  (ℓ : ℕ) [Fact ℓ.Prime]

-- The local Euler factor of the cyclotomic character is `1 - q⁻¹ X` ...
example (hℓ : ℓ.Coprime (ringChar 𝓀[K])) :
    (ofCharacter (unitsMapCharacter ℚ_[ℓ]
      (continuousLocalCyclotomicCharacter ℓ K))).localEulerFactor =
        1 - C (Nat.card 𝓀[K] : ℚ_[ℓ])⁻¹ * X := by
  have hω : ∀ σ ∈ inertiaSubgroup K,
      unitsMapCharacter ℚ_[ℓ] (continuousLocalCyclotomicCharacter ℓ K) σ = 1 := fun σ hσ ↦ by
    ext
    rw [coe_unitsMapCharacter_apply, continuousLocalCyclotomicCharacter_apply,
      localCyclotomicCharacter_eq_one_of_mem_inertiaSubgroup ℓ hℓ hσ, Units.val_one, map_one,
      Units.val_one]
  rw [localEulerFactor_ofCharacter hω (isArithFrobeniusLift_arithFrobLift K), map_inv,
    Units.val_inv_eq_inv_val, coe_unitsMapCharacter_apply,
    continuousLocalCyclotomicCharacter_apply,
    (isArithFrobeniusLift_arithFrobLift K).coe_localCyclotomicCharacter ℓ hℓ, map_natCast]

-- ... whereas an arithmetic Frobenius lift gives `1 - q X`.
example (hℓ : ℓ.Coprime (ringChar 𝓀[K])) {Φ : Field.absoluteGaloisGroup K}
    (hΦ : IsArithFrobeniusLift K Φ) :
    (ofCharacter (unitsMapCharacter ℚ_[ℓ] (continuousLocalCyclotomicCharacter ℓ K))
      Φ).charpoly.reverse = 1 - C (Nat.card 𝓀[K] : ℚ_[ℓ]) * X := by
  rw [charpoly_ofCharacter_apply, coe_unitsMapCharacter_apply,
    continuousLocalCyclotomicCharacter_apply, hΦ.coe_localCyclotomicCharacter ℓ hℓ, map_natCast]
  simpa using reverse_X_sub_C_pow (Nat.card 𝓀[K] : ℚ_[ℓ]) 1
