/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.Algebra.AlgebraicGroup.Hopf.ClassFunction.Restriction
import TauCeti.Algebra.AlgebraicGroup.Hopf.ClassFunction.Twisted.Restriction
import Mathlib.Combinatorics.Matroid.Init
import Mathlib.Algebra.Order.Algebra
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Data.EReal.Operations
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Topology.MetricSpace.Bounded
import TauCeti.Algebra.AlgebraicGroup.Hopf.ClassFunction.Twisted.Diagonalizable
import TauCeti.Algebra.AlgebraicGroup.DiagonalizableGroup.Normalizer.Finite
import TauCeti.Algebra.AlgebraicGroup.DiagonalizableGroup.PointSeparation
import TauCeti.Algebra.Coalgebra.MulOpposite
import TauCeti.Algebra.AlgebraicGroup.Dynamic.ClosedImmersion.Parabolic
import TauCeti.Algebra.AlgebraicGroup.Dynamic.ClosedImmersion.Basic
import TauCeti.Algebra.AlgebraicGroup.Dynamic.Opposite
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Representability
import TauCeti.Algebra.AlgebraicGroup.DiagonalizableGroup.Normalizer.Weight.Basic
import TauCeti.Algebra.AlgebraicGroup.Representation.PointConjugation
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Order
import TauCeti.Algebra.AlgebraicGroup.DiagonalizableGroup.Weight.Points
import TauCeti.Algebra.AlgebraicGroup.Tangent.Lie.Adjoint.Cotangent
import TauCeti.Algebra.AlgebraicGroup.Tangent.Lie.Adjoint.Basic
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Quotient.Kernel.Etale
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Quotient.Kernel.Tangent
import TauCeti.Algebra.AlgebraicGroup.Tangent.Etale
import TauCeti.Algebra.AlgebraicGroup.Tangent.Zero
import TauCeti.Algebra.AlgebraicGroup.Connected.ComponentGroup.TrivialIdentity
import TauCeti.Algebra.AlgebraicGroup.Connected.ComponentGroup.Representable
import TauCeti.Algebra.AlgebraicGroup.Connected.GroupScheme
import TauCeti.AlgebraicGeometry.AffineGroupScheme.Connected
import TauCeti.AlgebraicGeometry.Geometrically.Connected
import TauCeti.AlgebraicGeometry.Geometrically.BaseChange
import TauCeti.Algebra.AlgebraicGroup.Connected.Normal
import TauCeti.Algebra.AlgebraicGroup.Connected.BaseChange
import TauCeti.Algebra.AlgebraicGroup.Connected.AlgebraicallyClosed
import TauCeti.Algebra.AlgebraicGroup.Fppf.Quotient.Projection
import TauCeti.Algebra.AlgebraicGroup.ConstantGroup.Scheme
import TauCeti.Algebra.HopfAlgebra.FiniteDual.Functoriality
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Kernel
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Cotangent
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Quotient.Kernel.BaseChange
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Quotient.Kernel.Tensor
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.TensorIdeal
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Scheme.Basic
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.FiniteType
import TauCeti.AlgebraicGeometry.AffineGroupScheme.ClosedImmersion
import TauCeti.Algebra.Coalgebra.Comodule.PointSeparation
import TauCeti.Algebra.Coalgebra.Subcoalgebra.Finite
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Regular
import TauCeti.RingTheory.Flat.Projective
import TauCeti.Algebra.AlgebraicGroup.Tangent.Equivariance
import TauCeti.Algebra.HopfAlgebra.Basic
import TauCeti.Algebra.AlgebraicGroup.CommHopfAlgCat.DominantPoints
import TauCeti.Algebra.AlgebraicGroup.Connected.Translation
import TauCeti.Algebra.AlgebraicGroup.Connected.IdentityComponent
import TauCeti.AlgebraicGeometry.AugmentationPoint.Dense
import TauCeti.RingTheory.FiniteType.FaithfullyFlatPoints
import TauCeti.Topology.Constructible.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.TargetLocal
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Basic
import TauCeti.CategoryTheory.MorphismProperty.Composition
import TauCeti.CategoryTheory.Endomorphism.Power.Basic
import TauCeti.RingTheory.Flat.Localization
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Corestrict
import TauCeti.Algebra.Coalgebra.Comodule.PointAction
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Subcoalgebra
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Finite
import TauCeti.Algebra.HopfAlgebra.Augmentation
import TauCeti.AlgebraicGeometry.Scheme.SpecAlgHom
import TauCeti.Algebra.AlgebraicGroup.Tangent.Dimension
import TauCeti.Algebra.AlgebraicGroup.Tangent.Lie.Naturality
import TauCeti.Algebra.Lie.RestrictScalars
import TauCeti.LinearAlgebra.Matrix.Nonsingular.Inverse
import TauCeti.RingTheory.FiniteType.PointSeparation
import TauCeti.Algebra.AlgebraicGroup.Tangent.Evaluation
import TauCeti.RingTheory.Derivation.Comp
import TauCeti.Algebra.AlgebraicGroup.Product
import TauCeti.Algebra.AlgebraicGroup.MultiplicativeGroup.Basic
import TauCeti.Algebra.Polynomial.Laurent.Augmentation
import TauCeti.Algebra.MonoidAlgebra.Basic
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Point.Action
import TauCeti.RingTheory.TensorProduct.AlgEquiv
import TauCeti.Algebra.Group.Subgroup.FiniteRange
import TauCeti.Algebra.Coalgebra.Comodule.Evaluation
import TauCeti.LinearAlgebra.Contraction
import TauCeti.Algebra.Coalgebra.Subcomodule.Corestrict
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Comul
import TauCeti.Algebra.Coalgebra.Comodule.EvalBaseChange
import TauCeti.Algebra.Coalgebra.Subcomodule.Projection
import TauCeti.Algebra.Coalgebra.Subcomodule.Transport
import TauCeti.Algebra.Coalgebra.Subcomodule.Finite
import TauCeti.Algebra.Coalgebra.Comodule.OfInjective
import TauCeti.RingTheory.Flat.Extensions
import TauCeti.Algebra.Module.LocalizedModule.BaseChange
import TauCeti.RingTheory.Spectrum.Prime.Topology
import TauCeti.RingTheory.TensorProduct.IsBaseChange
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Naturality
import TauCeti.Topology.PathComponent
import TauCeti.Data.Setoid.Basic
import TauCeti.Algebra.MvPolynomial.Lift
import TauCeti.Topology.Algebra.MvPolynomial.Aeval
import TauCeti.Algebra.Coalgebra.Basic
import TauCeti.RingTheory.TensorProduct.LiftEquiv
import TauCeti.LinearAlgebra.TensorProduct.Basis
import TauCeti.Algebra.Coalgebra.BaseChange
import TauCeti.Algebra.Ring.Subgroup
import TauCeti.GroupTheory.QuotientGroup.KerEquiv

/-!
# Tests for twisted class functions

These checks fix the conventions of `BialgHom.twistedClassFunctions` and of its restriction to a
diagonalizable subgroup.
-/

open BialgHom MonoidAlgebra TauCeti TauCeti.DiagonalizableGroup WithConv

section General

variable {k H : Type*} [CommSemiring k] [CommSemiring H] [HopfAlgebra k H] {σ : H →ₐc[k] H}

/-- *scalars*: constant functions are twisted class functions. -/
example (r : k) : algebraMap k H r ∈ twistedClassFunctions σ :=
  Subalgebra.algebraMap_mem _ r

/-- *separation*: a function that separates two twisted conjugate points is not a twisted class
function. -/
example {A : Type*} [CommSemiring A] [Algebra k A] {f : H} {g x : WithConv (H →ₐ[k] A)}
    (h : (g * x * (σ.mapDomain g)⁻¹).ofConv f ≠ x.ofConv f) : f ∉ twistedClassFunctions σ :=
  fun hf ↦ h (apply_mul_mul_inv_of_mem_twistedClassFunctions hf g x)

end General

section Torus

variable {R X : Type*} [CommSemiring R] [CommGroup X]

/-- *split_torus*: if `σ` acts trivially on a torus, then every function is a twisted class
function. -/
example : twistedClassFunctions (mapDomainBialgHom R (.id X)) = ⊤ :=
  eq_top_iff.mpr fun _ _ ↦ mem_twistedClassFunctions_iff_forall_coeff.mpr fun _ _ ↦ rfl

/-- *zero_weight*: the trivial character is a twisted class function for every `f`. -/
example (f : X →* X) (r : R) : single 1 r ∈ twistedClassFunctions (mapDomainBialgHom R f) := by
  simpa [MonoidAlgebra.coe_algebraMap] using
    (twistedClassFunctions (mapDomainBialgHom R f)).algebraMap_mem r

/-- *nonfixed_character*: a character that `f` moves is not a twisted class function. -/
example [Nontrivial R] {f : X →* X} {x : X} (hx : f x ≠ x) :
    single x (1 : R) ∉ twistedClassFunctions (mapDomainBialgHom R f) :=
  fun h ↦ hx ((single_mem_twistedClassFunctions_iff one_ne_zero).mp h)

/-- *swap*: for the exchange of the factors of `T × T`, the character `(x, y)` is a twisted class
function exactly when `x = y`. -/
example [Nontrivial R] (x y : X) :
    single (x, y) (1 : R) ∈ twistedClassFunctions
      (mapDomainBialgHom R (MulEquiv.prodComm : X × X ≃* X × X).toMonoidHom) ↔ x = y := by
  rw [single_mem_twistedClassFunctions_iff one_ne_zero]
  simp [Prod.ext_iff, eq_comm]

/-- *inversion*: for the inversion of `𝔾ₘ`, the only twisted class functions are the constants. -/
example (p : MonoidAlgebra R (Multiplicative ℤ)) :
    p ∈ twistedClassFunctions (mapDomainBialgHom R (invMonoidHom : Multiplicative ℤ →* _)) ↔
      ∀ n, n ≠ 1 → p.coeff n = 0 := by
  rw [mem_twistedClassFunctions_iff_forall_coeff]
  refine forall_congr' fun n ↦ ?_
  rw [invMonoidHom_apply, inv_eq_self]
  exact not_imp_comm

end Torus

section Untwisted

variable {R H X : Type*} [CommRing R] [CommRing H] [HopfAlgebra R H] [CommGroup X]
  [ConnectedSpace (PrimeSpectrum R)] (π : H →ₐc[R] MonoidAlgebra R X) (hπ : Function.Surjective π)

/-- *untwisted*: for `σ = 1` the twisted restriction map is the Chevalley restriction map. -/
example (p : twistedClassFunctions (.id R H)) :
    mapDomain Subtype.val (twistedClassFunctionsRestrict (f := .id X) π (by simp) p).val =
      classFunctionsRestrict π hπ ⟨p, twistedClassFunctions_id R H ▸ p.property⟩ := by
  simp

end Untwisted
