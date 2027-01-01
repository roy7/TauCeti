/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.RingTheory.Affinoid.Subdomain.Laurent
import TauCeti.RingTheory.Affinoid.QuotientNorm
import TauCeti.RingTheory.Affinoid.Continuity
import TauCeti.Analysis.Normed.Group.Quotient
import Mathlib.Combinatorics.Matroid.Init
import Mathlib.CategoryTheory.Category.Init
import TauCeti.RingTheory.Affinoid.PowerBounded
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.UniversalProperty
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Jacobson
import TauCeti.Analysis.Normed.Unbundled.RootBound
import TauCeti.RingTheory.Affinoid.FiniteQuotient
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Nullstellensatz
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Distinguished
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Subst
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Coefficients
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Module.Coefficients
import TauCeti.RingTheory.MvPolynomial.NormCoeff
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Units
import TauCeti.RingTheory.PowerSeries.Weierstrass.Quotient
import TauCeti.RingTheory.PowerSeries.Weierstrass.Basis
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Polynomial
import TauCeti.RingTheory.PowerSeries.Weierstrass.Preparation
import TauCeti.RingTheory.PowerSeries.GaussNorm.NearOne
import TauCeti.RingTheory.PowerSeries.Weierstrass.Division
import TauCeti.RingTheory.PowerSeries.GaussNorm.Estimates
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Radius
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Module.Sum
import TauCeti.Analysis.Normed.Unbundled.SpectralNorm.Basic
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Complete
import TauCeti.RingTheory.Huber.WeightedEval.UniversalProperty
import TauCeti.RingTheory.Huber.WeightedEval.Continuous
import TauCeti.RingTheory.Huber.WeightedEval.Mul
import TauCeti.Order.Filter.ZeroAndBoundedAtFilter
import TauCeti.Topology.Algebra.Algebra.Basic
import TauCeti.Analysis.Normed.Group.NullFamily
import TauCeti.Topology.Order.OrderClosed
import TauCeti.Topology.ContinuousMap.Bounded.FiniteSupport
import TauCeti.RingTheory.Huber.Normed
import TauCeti.RingTheory.Huber.RingOfDefinition
import TauCeti.Algebra.Ring.Submonoid
import TauCeti.Topology.Algebra.Group.FirstCountable
import TauCeti.RingTheory.MvPowerSeries.Rescale
import TauCeti.Analysis.Normed.Ring.MulUnit
import TauCeti.RingTheory.MvPowerSeries.NormCoeff
import TauCeti.RingTheory.Jacobson.Ring
import TauCeti.Analysis.Asymptotics.Lemmas
import TauCeti.RingTheory.Ideal.Quotient.Radical
import TauCeti.Algebra.Polynomial.Eval.Nonarchimedean
import TauCeti.Algebra.Order.Ring.IsPowMul
import TauCeti.Algebra.Module.Torsion.Finite
import TauCeti.Algebra.Group.Submonoid.Defs
import TauCeti.Topology.Algebra.Nonarchimedean.AdicTopology.Basic
import TauCeti.RingTheory.PowerSeries.Basic
import TauCeti.RingTheory.MvPowerSeries.Substitution
import TauCeti.RingTheory.MvPowerSeries.Basic
import TauCeti.Topology.Algebra.TopologicallyNilpotent.Basic
import TauCeti.Topology.Algebra.Group.LocallyConstant
import TauCeti.Topology.LocallyConstant.Basic
import TauCeti.Topology.LocallyConstant.Compact
import TauCeti.Data.Finsupp.Weight
import TauCeti.Data.Finsupp.Order
import TauCeti.Data.Finsupp.MapDomain
import TauCeti.RingTheory.Ideal.Maps

/-!
# Iterated Laurent presentations

Let `φ : A → B` represent the Laurent domain `L(f, g⁻¹)`. Imposing a second family of Laurent
inequalities on `B`, pulled back from `A`, gives the combined presentation
`A⟨f, f', g⁻¹, (g')⁻¹⟩`. The comparison respects restriction from `B`, not just coefficients
from `A`. This identifies the coordinate algebras used for intersections of Laurent domains.

The first representing algebra may carry any complete ultrametric algebra norm: it need not
use a particular quotient norm. The final quotient topologies agree under the comparison;
no equality of quotient norms is asserted. Empty families and the zero algebra are allowed,
and nilpotents are retained throughout.

## References

* Bosch, Güntzer, Remmert, *Non-Archimedean Analysis*, §§6.1.4 and 7.2.2.
-/

public section

namespace TauCeti

universe u

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K]

namespace LaurentFraction

section Restriction

variable {A B : Type u}
  [NormedCommRing A] [NormedAlgebra K A] [IsUltrametricDist A] [CompleteSpace A]
  [CommRing B] [Algebra K B]
  {r s r' s' : ℕ} {f : Fin r → A} {g : Fin s → A} {φ : A →ₐ[K] B}
  (hφ : IsAffinoidSubdomainMap φ (laurentDomain K f g)) (hA : IsAffinoidAlgebra K A)
  (f' : Fin r' → A) (g' : Fin s' → A)

private theorem range_append_subset :
    Set.range ((isAffinoidAlgebra hA (Fin.append f f') (Fin.append g g')).maximalSpectrumComap
      (IsScalarTower.toAlgHom K A _)) ⊆ laurentDomain K f g := by
  exact (isAffinoidSubdomainMap hA).range_maximalSpectrumComap_subset.trans
    (by rw [laurentDomain_append]; exact Set.inter_subset_left)

/-- Restriction from the first representing algebra to the combined Laurent presentation. It
is the unique map extending the structure map from `A`. No norm on the first algebra is needed. -/
noncomputable def appendLeft :
    B →ₐ[K] LaurentFraction (Fin.append f f') (Fin.append g g') :=
  hφ.lift (isAffinoidAlgebra hA _ _) (IsScalarTower.toAlgHom K A _)
    (range_append_subset hA f' g')

/-- Restriction to the combined presentation preserves coefficients. -/
@[simp]
theorem appendLeft_apply (a : A) :
    appendLeft hφ hA f' g' (φ a) =
      algebraMap A (LaurentFraction (Fin.append f f') (Fin.append g g')) a :=
  hφ.lift_apply ..

end Restriction

variable {A B : Type u}
  [NormedCommRing A] [NormedAlgebra K A] [IsUltrametricDist A] [CompleteSpace A]
  [NormedCommRing B] [NormedAlgebra K B] [IsUltrametricDist B] [CompleteSpace B]
  {r s r' s' : ℕ} {f : Fin r → A} {g : Fin s → A} {φ : A →ₐ[K] B}
  (hφ : IsAffinoidSubdomainMap φ (laurentDomain K f g)) (hA : IsAffinoidAlgebra K A)
  (f' : Fin r' → A) (g' : Fin s' → A)

local notation "C" => LaurentFraction (φ ∘ f') (φ ∘ g')
local notation "D" => LaurentFraction (Fin.append f f') (Fin.append g g')

/-- **The iterated Laurent presentation.** For any completely normed algebra representing the
first Laurent domain, the second Laurent fraction algebra is isomorphic to the combined
presentation as a topological `K`-algebra. No equality of quotient norms is asserted. -/
noncomputable def iterateEquiv : C ≃A[K] D := by
  let hC := isAffinoidAlgebra hφ.isAffinoidAlgebra (φ ∘ f') (φ ∘ g')
  let hD := isAffinoidAlgebra hA (Fin.append f f') (Fin.append g g')
  haveI := (hA.isRestricted_subring (τ := Fin (r + r' + (s + s')))).isClosed_ideal
    (laurentFractionIdeal (Fin.append f f') (Fin.append g g'))
  haveI := (hφ.isAffinoidAlgebra.isRestricted_subring (τ := Fin (r' + s'))).isClosed_ideal
    (laurentFractionIdeal (φ ∘ f') (φ ∘ g'))
  haveI := hC.isNoetherianRing
  exact IsAffinoidAlgebra.toContinuousAlgEquiv (K := K) (A := C) (B := D) hD
    ((isAffinoidSubdomainMap_iterate hφ hA f' g').algEquiv (isAffinoidSubdomainMap hA))

private theorem iterateEquiv_coefficient (a : A) :
    iterateEquiv hφ hA f' g' (algebraMap B C (φ a)) = algebraMap A D a := by
  simp only [iterateEquiv, IsAffinoidAlgebra.coe_toContinuousAlgEquiv]
  exact IsAffinoidSubdomainMap.algEquiv_apply ..

/-- The inverse iteration comparison preserves the coefficient map. -/
@[simp]
theorem iterateEquiv_symm_algebraMap (a : A) :
    (iterateEquiv hφ hA f' g').symm (algebraMap A D a) = algebraMap B C (φ a) := by
  rw [← iterateEquiv_coefficient hφ hA f' g' a, ContinuousAlgEquiv.symm_apply_apply]

/-- The iteration comparison intertwines restriction from the first Laurent algebra with
restriction to the combined presentation. -/
@[simp]
theorem iterateEquiv_algebraMap (b : B) :
    iterateEquiv hφ hA f' g' (algebraMap B C b) = appendLeft hφ hA f' g' b := by
  have he : (iterateEquiv hφ hA f' g').toAlgHom.comp (IsScalarTower.toAlgHom K B C) =
      appendLeft hφ hA f' g' := by
    apply hφ.algHom_ext (isAffinoidAlgebra hA _ _)
    ext a
    simp [iterateEquiv_coefficient]
  exact AlgHom.congr_fun he b

/-- In the inverse direction, restriction from the first Laurent algebra is the second
Laurent structure map. -/
@[simp]
theorem iterateEquiv_symm_appendLeft (b : B) :
    (iterateEquiv hφ hA f' g').symm (appendLeft hφ hA f' g' b) = algebraMap B C b := by
  rw [← iterateEquiv_algebraMap, ContinuousAlgEquiv.symm_apply_apply]

end LaurentFraction

end TauCeti
