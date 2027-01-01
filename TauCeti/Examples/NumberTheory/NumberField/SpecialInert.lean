/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.NumberTheory.NumberField.Cyclotomic.Four.SpecialInert
public import TauCeti.NumberTheory.NumberField.Ideal.DegreeOne
public import TauCeti.NumberTheory.NumberField.Ideal.Norm
public import TauCeti.NumberTheory.NumberField.Ideal.SpecialInert.Completion
import TauCeti.NumberTheory.NumberField.CMType.Reflex.IsCM
import TauCeti.NumberTheory.NumberField.Ideal.Inert.Completion
import TauCeti.NumberTheory.Padics.AdicCompletion
import TauCeti.NumberTheory.NumberField.Cyclotomic.Four.Basic
import TauCeti.NumberTheory.NumberField.Cyclotomic.Quadratic
import TauCeti.NumberTheory.NumberField.Cyclotomic.RootsOfUnity
import TauCeti.NumberTheory.NumberField.Ideal.RootsOfUnity
import TauCeti.NumberTheory.NumberField.WorkedExamples.GaussianRationals.Invariants
import TauCeti.NumberTheory.NumberField.WorkedExamples.GaussianRationals.Basic
import TauCeti.NumberTheory.NumberField.Index.Exponent
import TauCeti.NumberTheory.NumberField.Index.Discriminant
import TauCeti.NumberTheory.NumberField.Index.PowerBasis
import TauCeti.NumberTheory.NumberField.Quadratic.RingOfIntegers
import TauCeti.NumberTheory.NumberField.Discriminant.OfIntegralBasis
import TauCeti.NumberTheory.NumberField.RingOfIntegers.QuadraticAlgebra
import TauCeti.NumberTheory.NumberField.Quadratic.Norm
import TauCeti.NumberTheory.NumberField.Quadratic.Basic
import TauCeti.FieldTheory.Trace
import TauCeti.NumberTheory.NumberField.Internal.QuadraticIntegralBasis
import TauCeti.RingTheory.DedekindDomain.AdicValuation.LocalDegree
import TauCeti.RingTheory.DedekindDomain.AdicValuation.InertiaDegree
import TauCeti.RingTheory.DedekindDomain.AdicValuation.Ramification.Index
import TauCeti.Topology.Algebra.ValuationSubring
import TauCeti.RingTheory.AdjoinRoot.Factors
import TauCeti.RingTheory.AdjoinRoot.ChineseRemainder
import TauCeti.NumberTheory.NumberField.CMField.Basic
import TauCeti.FieldTheory.Galois.Hilbert90
import TauCeti.NumberTheory.NumberField.ComplexConjugation.CMField
import TauCeti.NumberTheory.NumberField.InfinitePlace.Basic
import TauCeti.RingTheory.DedekindDomain.ValuationOfNeZero
import TauCeti.RingTheory.Norm.Quadratic
import TauCeti.RingTheory.Valuation.Integers
import TauCeti.GroupTheory.QuotientGroup.PowMonoidHom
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
import TauCeti.RingTheory.AdicCompletion.Pow
import TauCeti.RingTheory.DiscreteValuationRing.Basic
import TauCeti.Algebra.CharP.LocalRing
import TauCeti.FieldTheory.Galois.Basic
import TauCeti.RingTheory.Unramified.LocalRing
import TauCeti.RingTheory.NormTrace.BaseChange
import TauCeti.LinearAlgebra.Trace.Exact
import TauCeti.FieldTheory.IntermediateField.Adjoin.EqTop
import TauCeti.RingTheory.LocalRing.Localization
import TauCeti.LinearAlgebra.Matrix.Charpoly.FinTwo
import TauCeti.Analysis.Complex.Basic
import TauCeti.Analysis.RCLike.Basic
import TauCeti.RingTheory.RootsOfUnity.Finite
import TauCeti.RingTheory.RootsOfUnity.Basic
import TauCeti.RingTheory.Valuation.Basic
import TauCeti.Algebra.GroupWithZero.Range
import TauCeti.Algebra.Star.Basic
import TauCeti.LinearAlgebra.Trace.Prod

/-!
# Checks for special inert primes

This file checks `Ideal.IsSpecialInert` against the degenerate cases it must reject and on
`ℚ(i)`, modelled as a `4`-th cyclotomic extension `K` of `ℚ`.

For any extension `F / K` of number fields, a prime `v` is rejected when its absolute norm is `2`
(so `2` is never special inert, although it is prime), when its absolute norm is a square `p²`
(a prime of residue degree two over `ℚ`, even if odd and unramified), when it splits in `F`, and
when its residue degree over `ℤ` is not one. Locally, a place whose completion has degree two over
`ℚ_p` is rejected.

In `ℚ(i)` the prime `3` is special inert, and the residue field of the prime `3 ℤ[i]` above it has
`9` elements, while the residue field of `3` in the base `ℚ` has `3`. The split prime `5` and the
ramified even prime `2` are not special inert. A predicate testing only oddness would accept `5`.
The completion of `ℚ(i)` above `3` has a residue field of `9` elements as well.
-/

open Ideal NumberField IsDedekindDomain
open scoped AdicCompletionExtension ValuativeRel

section Generic

variable {K F : Type*} [Field K] [NumberField K] [Field F] [Algebra K F] {v : Ideal (𝓞 K)}

/-- A prime of norm `2` is never special inert. -/
example (hv : absNorm v = 2) : ¬v.IsSpecialInert F := fun h ↦ h.absNorm_ne_two hv

/-- A prime of norm `p²` is never special inert. -/
example (p : ℕ) (hv : absNorm v = p ^ 2) : ¬v.IsSpecialInert F := fun h ↦
  Nat.Prime.not_prime_pow le_rfl (hv ▸ h.prime_absNorm)

/-- A prime that does not stay prime in `F` is not special inert. -/
example (hv : ¬(v.map (algebraMap (𝓞 K) (𝓞 F))).IsPrime) : ¬v.IsSpecialInert F := fun h ↦
  hv h.isPrime_map

/-- A prime of residue degree two over `ℤ` is not special inert. -/
example (hv : v.inertiaDeg ℤ = 2) : ¬v.IsSpecialInert F := fun h ↦ by
  rw [h.inertiaDeg_int_eq_one] at hv
  omega

/-- A place whose completion has degree two over `ℚ_p` is not special inert. -/
example [NumberField F] {v : HeightOneSpectrum (𝓞 K)} (u : HeightOneSpectrum ℤ)
    [v.asIdeal.LiesOver u.asIdeal]
    (hv : Module.finrank (u.adicCompletion ℚ) (v.adicCompletion K) = 2) :
    ¬v.asIdeal.IsSpecialInert F := fun h ↦ by
  rw [h.finrank_adicCompletion_rat_eq_one u] at hv
  omega

end Generic

section GaussianRationals

variable (K : Type*) [Field K] [NumberField K] [IsCyclotomicExtension {4} ℚ K]

/-- `3` is special inert in `ℚ(i)`. -/
example : (span {(3 : 𝓞 ℚ)}).IsSpecialInert K := by
  simpa using (TauCeti.NumberField.isSpecialInert_span_natCast_iff_of_four (K := K)
    (q := 3)).mpr ⟨Nat.prime_three, rfl⟩

/-- The residue field of the prime `3 ℤ[i]` of `ℚ(i)` has `9` elements. -/
example : Nat.card (𝓞 K ⧸ (span {(3 : 𝓞 ℚ)}).map (algebraMap (𝓞 ℚ) (𝓞 K))) = 9 := by
  rw [natCard_quotient_algebraMap_ringOfIntegers, ← Nat.cast_ofNat,
    RingOfIntegers.absNorm_span_natCast_of_finrank_eq_one (Module.finrank_self ℚ),
    TauCeti.finrank_eq_two_of_isCyclotomicExtension_four]
  norm_num

/-- The residue field of `3` in `ℚ` has `3` elements. -/
example : Nat.card (𝓞 ℚ ⧸ span {(3 : 𝓞 ℚ)}) = 3 := by
  rw [← absNorm_eq_natCard, ← Nat.cast_ofNat,
    RingOfIntegers.absNorm_span_natCast_of_finrank_eq_one (Module.finrank_self ℚ)]

/-- The completion of `ℚ(i)` at the place above `3` has a residue field of `9` elements. -/
example (v : HeightOneSpectrum (𝓞 ℚ)) (hv : v.asIdeal = span {(3 : 𝓞 ℚ)})
    (w : HeightOneSpectrum (𝓞 K)) [w.asIdeal.LiesOver v.asIdeal] :
    Nat.card 𝓀[w.adicCompletion K] = 9 := by
  have h : v.asIdeal.IsSpecialInert K := hv ▸ by
    simpa using (TauCeti.NumberField.isSpecialInert_span_natCast_iff_of_four (K := K)
      (q := 3)).mpr ⟨Nat.prime_three, rfl⟩
  rw [h.natCard_residueField_adicCompletion w, hv, ← Nat.cast_ofNat,
    RingOfIntegers.absNorm_span_natCast_of_finrank_eq_one (Module.finrank_self ℚ),
    TauCeti.finrank_eq_two_of_isCyclotomicExtension_four]
  norm_num

/-- The split prime `5` is not special inert in `ℚ(i)`. -/
example : ¬(span {(5 : 𝓞 ℚ)}).IsSpecialInert K := by
  simpa using (TauCeti.NumberField.isSpecialInert_span_natCast_iff_of_four (K := K)
    (q := 5)).not.mpr (by decide)

/-- The ramified prime `2` is not special inert in `ℚ(i)`. -/
example : ¬(span {(2 : 𝓞 ℚ)}).IsSpecialInert K := by
  simpa using (TauCeti.NumberField.isSpecialInert_span_natCast_iff_of_four (K := K)
    (q := 2)).not.mpr (by decide)

end GaussianRationals
