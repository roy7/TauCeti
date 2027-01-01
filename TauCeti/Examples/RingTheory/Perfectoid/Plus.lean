/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import Mathlib.RingTheory.Perfectoid.FontaineTheta
import TauCeti.RingTheory.Huber.Padic.Field
import TauCeti.RingTheory.Perfectoid.Padic
import TauCeti.RingTheory.Perfectoid.Plus
import Mathlib.Data.Nat.Choose.Multinomial
import TauCeti.RingTheory.Huber.Padic.Basic
import TauCeti.RingTheory.Huber.Adic
import TauCeti.RingTheory.Perfectoid.PerfectRing
import TauCeti.RingTheory.Perfectoid.PseudoUniformizerRoots.Existence
import TauCeti.RingTheory.Huber.Pair.Complete
import TauCeti.RingTheory.Huber.Pair.Uniform
import TauCeti.RingTheory.Perfectoid.IsAlgClosed
import TauCeti.RingTheory.Ideal.Flat
import TauCeti.Topology.Algebra.Valued.Integer
import TauCeti.RingTheory.Perfectoid.FontaineTheta
import TauCeti.RingTheory.Perfectoid.Untilt
import TauCeti.Algebra.Ring.NonZeroDivisors
import TauCeti.Algebra.GroupWithZero.NonZeroDivisors
import TauCeti.RingTheory.AdicCompletion.Frobenius
import TauCeti.RingTheory.WittVector.Primitive.Quotient
import TauCeti.RingTheory.AdicCompletion.Quotient
import TauCeti.RingTheory.AdicCompletion.Topology
import TauCeti.RingTheory.WittVector.Complete
import TauCeti.RingTheory.WittVector.Teichmuller.Coeff
import TauCeti.RingTheory.AdicCompletion.Perfection
import TauCeti.RingTheory.AdicCompletion.Principal
import TauCeti.RingTheory.Jacobson.Associated
import TauCeti.RingTheory.WittVector.Units
import TauCeti.RingTheory.Huber.RingOfDefinition
import TauCeti.Topology.Algebra.Valued.NormedValued
import TauCeti.RingTheory.Valuation.Integers
import TauCeti.Algebra.Ring.Submonoid
import TauCeti.Topology.Algebra.Group.FirstCountable
import TauCeti.RingTheory.AdicCompletion.Algebra
import TauCeti.RingTheory.AdicCompletion.Finite
import TauCeti.RingTheory.AdicCompletion.Pi
import TauCeti.RingTheory.IntegralClosure.IntegrallyClosed
import TauCeti.Algebra.Group.Submonoid.Membership
import TauCeti.RingTheory.AdicCompletion.Pow
import TauCeti.RingTheory.Ideal.Quotient.PowLift
import TauCeti.RingTheory.Localization.Away.Basic
import TauCeti.Topology.Algebra.Nonarchimedean.AdicTopology.Basic
import TauCeti.Topology.Algebra.Ring.Subring
import TauCeti.Topology.Algebra.TopologicallyNilpotent.Basic
import TauCeti.Algebra.Module.Submodule.Pointwise

/-!
# Checks for Frobenius on perfectoid plus rings

These checks use arbitrary rings of integral elements of `ℂ_p`, a product that is not a
field, and the zero ring. The Fontaine-map check supplies `p`-adic completeness directly
from the pseudouniformiser `p` of `ℂ_p`; it does not assume completeness as an extra input.
-/

open TauCeti.Huber TauCeti.Perfectoid

variable (p : ℕ) [Fact p.Prime]

-- Every plus ring, not just the maximal one, has surjective Frobenius modulo `p`.
example {S : Subring ℂ_[p]} (hS : IsRingOfIntegralElements S) :
    letI : Fact (¬ IsUnit (p : S)) := ⟨hS.not_isUnit_natCast⟩
    Function.Surjective (frobenius (ModP S p) p) := by
  have : Fact (¬ IsUnit (p : S)) := ⟨hS.not_isUnit_natCast⟩
  exact hS.surjective_frobenius_modP

-- A smaller parameter makes the quotient `p / ϖᵖ` topologically nilpotent in the plus ring.
example {S : Subring ℂ_[p]} (hS : IsRingOfIntegralElements S) :
    ∃ ϖ : S, IsPseudoUniformizer (ϖ : ℂ_[p]) ∧
      ∃ c : S, (p : S) = ϖ ^ p * c ∧ IsTopologicallyNilpotent (c : ℂ_[p]) :=
  hS.exists_pseudoUniformizer_natCast_eq_pow_mul

-- The same relative Frobenius works for any admissible pseudouniformiser of the plus ring.
example {S : Subring ℂ_[p]} (hS : IsRingOfIntegralElements S) (ϖ : S)
    (hϖ : IsPseudoUniformizer (ϖ : ℂ_[p])) (hdvd : ϖ ^ p ∣ (p : S)) :
    Function.Bijective (TauCeti.frobeniusModPow p hdvd) :=
  hS.bijective_frobeniusModPow hϖ.isUnit hdvd

-- Roots modulo `ϖ p` have their error quotient in the actual plus ring.
example {S : Subring ℂ_[p]} (hS : IsRingOfIntegralElements S) (ϖ : S)
    (hdvd : ϖ ^ p ∣ (p : S)) (x : S) :
    ∃ y z : S, x - y ^ p = ϖ * p * z :=
  hS.exists_mul_natCast_dvd_sub_pow hdvd x

-- Feed the result straight into Mathlib's Fontaine surjectivity theorem.
example {S : Subring ℂ_[p]} (hS : IsRingOfIntegralElements S) :
    letI : Fact (¬ IsUnit (p : S)) := ⟨hS.not_isUnit_natCast⟩
    letI : IsAdicComplete (Ideal.span {(p : S)}) S := by
      have := IsPerfectoidTateRing.isUniform p (R := ℂ_[p])
      exact hS.isAdicComplete_span_singleton _
        (by simpa using Padic.isPseudoUniformizer_natCast ℂ_[p])
    Function.Surjective (WittVector.fontaineTheta S p) := by
  have : Fact (¬ IsUnit (p : S)) := ⟨hS.not_isUnit_natCast⟩
  have : IsAdicComplete (Ideal.span {(p : S)}) S := by
    have := IsPerfectoidTateRing.isUniform p (R := ℂ_[p])
    exact hS.isAdicComplete_span_singleton _
      (by simpa using Padic.isPseudoUniformizer_natCast ℂ_[p])
  exact surjective_fontaineTheta hS.surjective_frobenius_modP

-- No domain hypothesis is needed: the ambient product has nontrivial zero divisors.
example (x : powerBoundedSubring (ℂ_[p] × ℂ_[p])) :
    ∃ y : powerBoundedSubring (ℂ_[p] × ℂ_[p]),
      (p : powerBoundedSubring (ℂ_[p] × ℂ_[p])) ∣ x - y ^ p :=
  (isRingOfIntegralElements_powerBoundedSubring (ℂ_[p] × ℂ_[p])).exists_natCast_dvd_sub_pow x

-- The elementwise assertion includes zero rings, unlike Mathlib's characteristic-p Frobenius.
example {R : Type*} [CommRing R] [UniformSpace R] [IsUniformAddGroup R]
    [IsTopologicalRing R] [IsTateRing R] [CompleteSpace R] [T2Space R] [Subsingleton R]
    {S : Subring R} (hS : IsRingOfIntegralElements S) (x : S) :
    ∃ y : S, (p : S) ∣ x - y ^ p := by
  have := isPerfectoidTateRing_of_subsingleton p R
  exact hS.exists_natCast_dvd_sub_pow x
