/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.RingTheory.Perfectoid.Padic
public import TauCeti.RingTheory.Perfectoid.Untilt
public import TauCeti.RingTheory.Perfectoid.UniformTilt.IsAlgClosed
public import TauCeti.RingTheory.Perfectoid.Cyclotomic.Period.Basic
public import TauCeti.RingTheory.WittVector.ArtinSchreier.Basic
import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Notation
import TauCeti.RingTheory.Perfectoid.Pair
import TauCeti.RingTheory.Perfectoid.Integral.Tilt
import TauCeti.RingTheory.Frobenius.RootClosure
import TauCeti.RingTheory.Perfectoid.Plus
import TauCeti.RingTheory.Perfectoid.UniformTilt.Integer
import TauCeti.RingTheory.Perfectoid.PerfectRing
import TauCeti.RingTheory.Huber.Pair.Complete
import TauCeti.RingTheory.Huber.Pair.Uniform
import TauCeti.RingTheory.Perfectoid.IsAlgClosed
import TauCeti.RingTheory.Ideal.Flat
import TauCeti.Topology.Algebra.Valued.Integer
import TauCeti.RingTheory.Perfectoid.FontaineTheta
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
import TauCeti.RingTheory.Valuation.Integers
import TauCeti.Algebra.Ring.Submonoid
import TauCeti.Topology.Algebra.Group.FirstCountable
import TauCeti.RingTheory.AdicCompletion.Algebra
import TauCeti.RingTheory.Teichmuller
import TauCeti.RingTheory.AdicCompletion.Finite
import TauCeti.RingTheory.AdicCompletion.Pi
import TauCeti.RingTheory.IntegralClosure.IntegrallyClosed
import TauCeti.Algebra.Group.Submonoid.Membership
import TauCeti.RingTheory.Perfect.Basic
import TauCeti.FieldTheory.Finite.FrobeniusFixed
import TauCeti.RingTheory.AdicCompletion.Pow
import TauCeti.RingTheory.Ideal.Quotient.PowLift
import TauCeti.RingTheory.Localization.Away.Basic
import TauCeti.Topology.Algebra.Nonarchimedean.AdicTopology.Basic
import TauCeti.Topology.Algebra.Ring.Subring
import TauCeti.Topology.Algebra.TopologicallyNilpotent.Basic
import TauCeti.Algebra.Module.Submodule.Pointwise
import TauCeti.Algebra.Group.Pow
import TauCeti.Algebra.GroupWithZero.Basic

/-!
# Checks for algebraically closed tilts

The tilt of `ℂ_p` is algebraically closed; this is found by instance search from the perfectoid
structure of `ℂ_p`. In particular the Artin–Schreier equations `x ^ p - x = t` are solvable in it.
For a complete algebraically closed nonarchimedean field `C` in which `p` is topologically
nilpotent, the tilt `O_C♭ = PreTilt O_C p` of its valuation ring is absolutely integrally closed,
so the fraction field `C♭` of `O_C♭` is algebraically closed, and the Artin–Schreier–Witt
equations `φ(c) - ξ ^ n * c = x` are solvable in `A_inf = W(O_C♭)`.
-/

public section

open scoped NormedField Valued
open Polynomial TauCeti TauCeti.Perfectoid

namespace TauCeti.Examples.TiltIsAlgClosed

variable (p : ℕ) [Fact p.Prime]

example : IsAlgClosed (tiltField p ℂ_[p]) := inferInstance

-- Artin–Schreier equations `x ^ p - x = t` are solvable in the tilt of `ℂ_p`.
example (t : tiltField p ℂ_[p]) : ∃ x : tiltField p ℂ_[p], x ^ p - x = t := by
  have hdeg : (X ^ p - (X + C t) : (tiltField p ℂ_[p])[X]).natDegree = p := by
    rw [natDegree_sub_eq_left_of_natDegree_lt, natDegree_X_pow]
    rw [natDegree_X_pow, natDegree_X_add_C]
    exact (Fact.out : p.Prime).one_lt
  obtain ⟨x, hx⟩ := IsAbsolutelyIntegrallyClosed.exists_root (X ^ p - (X + C t) : _[X])
    ((monic_X_pow p).sub_of_left (by
      rw [degree_X_pow, degree_X_add_C]
      exact_mod_cast (Fact.out : p.Prime).one_lt))
    (hdeg ▸ (Fact.out : p.Prime).pos)
  exact ⟨x, by simpa [sub_sub, sub_eq_iff_eq_add'] using hx⟩

variable {C : Type*} [NontriviallyNormedField C] [IsUltrametricDist C] [CompleteSpace C]
  [IsAlgClosed C] [Fact (IsTopologicallyNilpotent (p : C))]

example : IsAbsolutelyIntegrallyClosed (PreTilt 𝒪[C] p) := inferInstance

-- The fraction field `C♭` of the tilt `O_C♭` is algebraically closed.
example : IsAlgClosed (FractionRing (PreTilt 𝒪[C] p)) :=
  IsAbsolutelyIntegrallyClosed.isAlgClosed (A := PreTilt 𝒪[C] p) _

-- The Artin–Schreier–Witt equations `φ(c) - ξ ^ n * c = x` are solvable in `A_inf = W(O_C♭)`.
example (ε : PreTilt 𝒪[C] p) (n : ℕ) (x : WittVector p (PreTilt 𝒪[C] p)) :
    ∃ c, WittVector.frobenius c - xi p ε ^ n * c = x :=
  WittVector.surjective_frobenius_sub_mul _ x

end TauCeti.Examples.TiltIsAlgClosed
