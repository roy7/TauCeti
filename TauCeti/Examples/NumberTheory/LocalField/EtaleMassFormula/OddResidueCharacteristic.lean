/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.NumberTheory.LocalField.EtaleMassFormula.Main
public import TauCeti.NumberTheory.LocalField.MassFormula.Quadratic.Basic
public import TauCeti.NumberTheory.LocalField.MassFormula.Basic
import Mathlib.Analysis.Normed.Algebra.GelfandRadius
import TauCeti.NumberTheory.LocalField.EtaleMassFormula.EtaleAlgebra
import TauCeti.NumberTheory.LocalField.EtaleMassFormula.Relabelling
import TauCeti.NumberTheory.LocalField.EtaleMassFormula.SubfieldCount
import TauCeti.NumberTheory.LocalField.MassFormula.Main
import TauCeti.NumberTheory.LocalField.MassFormula.Orbit
import TauCeti.NumberTheory.LocalField.MassFormula.Weight
import TauCeti.FieldTheory.IntermediateField.NormalSubfield.Basic
import TauCeti.NumberTheory.LocalField.MassFormula.Finite
import TauCeti.NumberTheory.LocalField.MassFormula.Eisenstein.Basic
import TauCeti.NumberTheory.LocalField.Different.AlgEquiv
import TauCeti.NumberTheory.LocalField.Padic
import TauCeti.NumberTheory.LocalField.FractionalIdeal
import TauCeti.NumberTheory.LocalField.Different.Wild
import TauCeti.NumberTheory.LocalField.Different.Eisenstein
import TauCeti.NumberTheory.LocalField.Different.Monogenic
import TauCeti.NumberTheory.LocalField.Different.Tower
import TauCeti.NumberTheory.LocalField.Eisenstein.TotallyRamified
import TauCeti.NumberTheory.LocalField.Eisenstein.PowerBasis
import TauCeti.RingTheory.DedekindDomain.Discriminant.Basic
import TauCeti.RingTheory.Etale.Galois
import TauCeti.RingTheory.DedekindDomain.Different.Tower
import TauCeti.NumberTheory.LocalField.Norm.Basic
import TauCeti.RingTheory.Polynomial.Eisenstein.DiscreteValuationRing
import TauCeti.RingTheory.Polynomial.Eisenstein.Basic
import TauCeti.RepresentationTheory.Symmetric.ClassSize
import TauCeti.RingTheory.Huber.Normed
import TauCeti.RingTheory.Huber.RingOfDefinition
import TauCeti.RingTheory.Huber.ZeroSequenceOfUnits
import TauCeti.Algebra.Ring.Submonoid
import TauCeti.Analysis.SpecialFunctions.Log.Base
import TauCeti.Analysis.Normed.Unbundled.SmoothingSeminorm
import TauCeti.Topology.Algebra.Group.FirstCountable
import TauCeti.Analysis.Normed.Monoid.MulUnit
import TauCeti.Topology.Algebra.GroupAction.Discrete
import TauCeti.FieldTheory.IntermediateField.Isomorphic
import TauCeti.NumberTheory.LocalField.Unramified.Factorization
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
import TauCeti.RingTheory.Subring.Torsion
import TauCeti.RingTheory.AdicCompletion.Pi
import TauCeti.Algebra.Order.Floor.Div
import TauCeti.RingTheory.Valuation.Orthogonality
import TauCeti.RingTheory.DedekindDomain.Different
import TauCeti.RingTheory.Trace.QuotientPow
import TauCeti.NumberTheory.LocalField.FiniteExtension.Basic
import TauCeti.Data.Int.WithZero
import TauCeti.RingTheory.Valuation.AbsoluteValue
import TauCeti.RingTheory.Valuation.ValuativeRel.Basic
import TauCeti.RingTheory.AdicCompletion.Pow
import TauCeti.RingTheory.DiscreteValuationRing.Basic
import TauCeti.Algebra.CharP.LocalRing
import TauCeti.GroupTheory.GroupAction.Effective
import TauCeti.FieldTheory.Normal.Embeddings
import TauCeti.RingTheory.Unramified.LocalRing
import TauCeti.Combinatorics.Enumerative.Partition.Basic
import TauCeti.Data.Multiset.Filter
import TauCeti.RingTheory.TotallySplit
import TauCeti.LinearAlgebra.Trace.Exact
import TauCeti.FieldTheory.IntermediateField.Adjoin.EqTop
import TauCeti.RingTheory.LocalRing.Localization
import TauCeti.RingTheory.RootsOfUnity.Finite
import TauCeti.RingTheory.RootsOfUnity.Basic
import TauCeti.RingTheory.Valuation.Basic
import TauCeti.Topology.Algebra.Nonarchimedean.AdicTopology.Basic
import TauCeti.Topology.Algebra.TopologicallyNilpotent.Basic
import TauCeti.Data.Setoid.Basic
import TauCeti.RingTheory.Ideal.Maps
import TauCeti.LinearAlgebra.Trace.Prod

/-!
# Checks: the étale mass in degree two in odd residue characteristic

Checks of Bhargava's mass formula for étale algebras in degree two over a nonarchimedean local
field `K` of odd residue characteristic, whose residue field has `q` elements, and over `ℚ_p` for
an odd prime `p`. Every value is computed from the explicit quadratic extensions of `K`,
independently of Serre's and Bhargava's mass formulas.

* `σ_K(2)` has exactly two members, `K(√ϖ)` and `K(√(u ϖ))` for a uniformizer `ϖ` and a
  nonsquare unit `u` (`TauCeti.encard_totallyRamifiedOfDegree_two`). Both are tamely ramified,
  so both have discriminant exponent `1`
  (`IntermediateField.discriminantExponent_eq_sub_one_iff`), and together they weigh `2 q⁻¹`.
  They are the quadratic subextensions of residue degree `1`, so this is the value
  `e · q ^ (-f (e - 1))` of the subfield count `TauCeti.tsum_inertiaDegree_eq` at
  `(f, e) = (1, 2)`; over `ℚ_p` it is `2 / p`.
* The only other quadratic subextension is the unramified quadratic extension `K_2`, of
  discriminant exponent `0`, so the quadratic subextensions weigh `1 + 2 q⁻¹`.
* A Galois set of size two is trivial or transitive, so the étale mass is
  `M_2(K) = (1 + (1 + 2 q⁻¹)) / 2! = 1 + q⁻¹`
  (`TauCeti.etaleMass_two_eq_tsum_finrank_eq_two`), the value of `TauCeti.etaleMass_two`.

The companion checks over `ℚ_2`, where the six ramified quadratic fields are wildly ramified, are
in `TauCeti.Examples.NumberTheory.LocalField.EtaleMassFormula.PadicTwo`.

## Main results

* `TauCeti.tsum_totallyRamifiedOfDegree_two_one_div_natCard_residueField_pow_discriminantExponent`:
  `∑_{L ∈ σ_K(2)} q ^ (-d(L)) = 2 / q` in odd residue characteristic.
* `TauCeti.tsum_finrank_eq_two_one_div_natCard_residueField_pow_discriminantExponent`:
  `∑_{[L : K] = 2} q ^ (-d(L)) = 1 + 2 / q` in odd residue characteristic.

## References

* M. Bhargava, *Mass formulae for extensions of local fields, and conjectures on the density of
  number field discriminants*, IMRN **2007**, rnm052, Thm. 1.1.
* J.-P. Serre, *A Course in Arithmetic*, Chapter II, §3, for the square classes of `ℚ_p`.
-/

public section
noncomputable section

open ValuativeRel
open scoped ENNReal

namespace TauCeti

variable {K : Type*} [Field K] [ValuativeRel K] [TopologicalSpace K]
  [IsNonarchimedeanLocalField K]

/-- **The ramified quadratic weight in odd residue characteristic**: the two members of `σ_K(2)`
are tamely ramified, of discriminant exponent `1`, so `∑_{L ∈ σ_K(2)} q ^ (-d(L)) = 2 / q`. -/
theorem tsum_totallyRamifiedOfDegree_two_one_div_natCard_residueField_pow_discriminantExponent
    (h2 : ¬ ringChar 𝓀[K] ∣ 2) :
    ∑' L : totallyRamifiedOfDegree K 2,
        1 / (Nat.card 𝓀[K] : ℝ≥0∞) ^ L.val.discriminantExponent =
      2 / (Nat.card 𝓀[K] : ℝ≥0∞) := by
  rw [tsum_congr fun L : totallyRamifiedOfDegree K 2 ↦ by
      rw [(IntermediateField.discriminantExponent_eq_sub_one_iff L.property).2 h2],
    ENNReal.tsum_set_const, encard_totallyRamifiedOfDegree_two h2]
  simp [ENNReal.div_eq_inv_mul, mul_comm]

/-- **The subfield count at `(f, e) = (1, 2)`**, from the fields: in odd residue characteristic
the quadratic subextensions of residue degree `1` weigh `2 · q ^ (-1)`, as
`TauCeti.tsum_inertiaDegree_eq` predicts. -/
example (h2 : ¬ ringChar 𝓀[K] ∣ 2) :
    ∑' L : {L : IntermediateField K (SeparableClosure K) //
        Module.finrank K L = 1 * 2 ∧ L.inertiaDegree = 1},
      1 / (Nat.card 𝓀[K] : ℝ≥0∞) ^ L.val.discriminantExponent =
      2 / (Nat.card 𝓀[K] : ℝ≥0∞) ^ (1 * (2 - 1)) := by
  -- Residue degree `1` is total ramification.
  let e : {L : IntermediateField K (SeparableClosure K) //
      Module.finrank K L = 1 * 2 ∧ L.inertiaDegree = 1} ≃ totallyRamifiedOfDegree K 2 :=
    Equiv.subtypeEquivRight fun L ↦ by
      rw [one_mul, mem_totallyRamifiedOfDegree_iff,
        IntermediateField.isTotallyRamified_iff_inertiaDegree_eq_one]
  have h :=
    tsum_totallyRamifiedOfDegree_two_one_div_natCard_residueField_pow_discriminantExponent h2
  rw [← e.tsum_eq] at h
  simpa [e] using h

/-- **The quadratic weight in odd residue characteristic**: the quadratic subextensions of
`SeparableClosure K` are the unramified `K_2`, of weight `1`, and the two members of `σ_K(2)`, so
`∑_{[L : K] = 2} q ^ (-d(L)) = 1 + 2 / q`. -/
theorem tsum_finrank_eq_two_one_div_natCard_residueField_pow_discriminantExponent
    (h2 : ¬ ringChar 𝓀[K] ∣ 2) :
    ∑' L : {L : IntermediateField K (SeparableClosure K) // Module.finrank K L = 2},
        1 / (Nat.card 𝓀[K] : ℝ≥0∞) ^ L.val.discriminantExponent =
      1 + 2 / (Nat.card 𝓀[K] : ℝ≥0∞) := by
  rw [tsum_finrank_eq_of_prime Nat.prime_two (fun L ↦
      1 / (Nat.card 𝓀[K] : ℝ≥0∞) ^ L.discriminantExponent),
    IntermediateField.discriminantExponent_unramifiedExtension, pow_zero, div_one,
    tsum_totallyRamifiedOfDegree_two_one_div_natCard_residueField_pow_discriminantExponent h2]

/-- **Bhargava's mass formula in degree two in odd residue characteristic**, from the fields:
`M_2(K) = (1 + (1 + 2 / q)) / 2 = 1 + 1 / q`, the value of `TauCeti.etaleMass_two`. -/
example (h2 : ¬ ringChar 𝓀[K] ∣ 2) :
    etaleMass K 2 = 1 + 1 / (Nat.card 𝓀[K] : ℝ≥0∞) := by
  set q := (Nat.card 𝓀[K] : ℝ≥0∞)
  calc etaleMass K 2 = (1 + (1 + 2 / q)) / 2 := by
        rw [etaleMass_two_eq_tsum_finrank_eq_two,
          tsum_finrank_eq_two_one_div_natCard_residueField_pow_discriminantExponent h2]
    _ = (1 + 1 / q) * 2 / 2 := by
        rw [add_mul, one_mul, one_div, ← ENNReal.div_eq_inv_mul, ← add_assoc, one_add_one_eq_two]
    _ = 1 + 1 / q := ENNReal.mul_div_cancel_right two_ne_zero ENNReal.ofNat_ne_top

section Padic

variable {p : ℕ} [Fact p.Prime]

/-- **The subfield count at `(f, e) = (1, 2)` over `ℚ_p`**, `p` odd: the two ramified quadratic
extensions `ℚ_p(√p)` and `ℚ_p(√(u p))` have discriminant exponent `1`, and weigh `2 / p`. -/
example (hp : p ≠ 2) :
    ∑' L : totallyRamifiedOfDegree ℚ_[p] 2,
      1 / (p : ℝ≥0∞) ^ L.val.discriminantExponent = 2 / p := by
  simpa using
    TauCeti.tsum_totallyRamifiedOfDegree_two_one_div_natCard_residueField_pow_discriminantExponent
      (_root_.Padic.not_ringChar_residueField_dvd_two hp)

/-- **The quadratic weight over `ℚ_p`**, `p` odd, from the fields: the unramified quadratic
extension and the two ramified ones weigh `1 + 2 / p`. -/
example (hp : p ≠ 2) :
    ∑' L : {L : IntermediateField ℚ_[p] (SeparableClosure ℚ_[p]) //
        Module.finrank ℚ_[p] L = 2},
      1 / (p : ℝ≥0∞) ^ L.val.discriminantExponent = 1 + 2 / p := by
  simpa using TauCeti.tsum_finrank_eq_two_one_div_natCard_residueField_pow_discriminantExponent
    (_root_.Padic.not_ringChar_residueField_dvd_two hp)

end Padic

end TauCeti
