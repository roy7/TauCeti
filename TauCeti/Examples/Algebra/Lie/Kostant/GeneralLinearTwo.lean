/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.Chevalley.RankOne
public import TauCeti.Algebra.AlgebraicGroup.GeneralLinear.Root.Datum
public import TauCeti.Algebra.Lie.Chevalley.Basic
public import TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.Form
import TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.Chevalley.OppositeRoot
import TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.CartanCollection
import TauCeti.Algebra.Lie.UniversalEnveloping.Commutation
import TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.MixedBasis.Basic
import TauCeti.Algebra.Lie.UniversalEnveloping.PBW.Polynomial.Basis
import TauCeti.RingTheory.Binomial.IntegralSpan
import TauCeti.RingTheory.Polynomial.Binomial.Basis
import TauCeti.RingTheory.DividedPowers.Basis
import TauCeti.RingTheory.DividedPowers.Commutation
import TauCeti.Algebra.Lie.Chevalley.BaseChange
import TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.RootNormalization
import TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.Functoriality
import TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.Antipode
import TauCeti.Algebra.Polynomial.Smeval.Basic
import TauCeti.Algebra.TensorProduct.Subring
import TauCeti.Algebra.Lie.Sl2.Straightening
import TauCeti.Algebra.Lie.UniversalEnveloping.PBW.Basis
import TauCeti.RingTheory.MvPolynomial.RestrictTotalDegree
import TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.CartanLattice
import TauCeti.Algebra.AlgebraicGroup.GeneralLinear.Adjoint.Basic
import TauCeti.RingTheory.Ideal.Cotangent.Smooth
import TauCeti.RingTheory.Extension.Cotangent.Smooth
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.DualNumber
import TauCeti.LinearAlgebra.RootSystem.Reduced
import TauCeti.RingTheory.Polynomial.Pochhammer
import TauCeti.Algebra.Polynomial.Degree.IsMonicOfDegree
import TauCeti.Algebra.Polynomial.Sequence
import TauCeti.Algebra.Lie.Sl2.Associative
import TauCeti.Algebra.AlgebraicGroup.MultiplicativeType.Character.Basic
import TauCeti.Algebra.AlgebraicGroup.MultiplicativeType.CharacterLattice
import TauCeti.Algebra.AlgebraicGroup.Torus.CharacterLattice.Basic
import TauCeti.Algebra.AlgebraicGroup.CommHopfAlgCat.CharacterLattice.Continuous
import TauCeti.Algebra.HopfAlgebra.GroupLike.FiniteGeneration
import TauCeti.Algebra.AlgebraicGroup.Smooth.GeometricallyReduced
import TauCeti.AlgebraicGeometry.AffineGroupScheme.GeometricallyReduced
import TauCeti.AlgebraicGeometry.AffineGroupScheme.Smooth
import TauCeti.RingTheory.Smooth.GeometricallyReduced
import TauCeti.Algebra.AlgebraicGroup.DiagonalizableGroup.Normalizer.Weight.Basic
import TauCeti.Algebra.AlgebraicGroup.Representation.PointConjugation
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
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Naturality
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Kernel
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Cotangent
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Quotient.Kernel.BaseChange
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Quotient.Kernel.Tensor
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.TensorIdeal
import TauCeti.Algebra.Bialgebra.GroupLike.Evaluation
import TauCeti.AlgebraicGeometry.AffineGroupScheme.ClosedImmersion
import TauCeti.Algebra.Bialgebra.Primitive
import TauCeti.RingTheory.Flat.Projective
import TauCeti.LinearAlgebra.SymmetricAlgebra.Reduced
import TauCeti.LinearAlgebra.SymmetricAlgebra.Smooth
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
import TauCeti.Algebra.HopfAlgebra.Augmentation
import TauCeti.AlgebraicGeometry.Scheme.SpecAlgHom
import TauCeti.Algebra.AlgebraicGroup.Tangent.Dimension
import TauCeti.RingTheory.MvPolynomial.RestrictSupport
import TauCeti.Algebra.AlgebraicGroup.Tangent.Lie.Naturality
import TauCeti.Algebra.Lie.RestrictScalars
import TauCeti.Algebra.Lie.Killing.BaseChange
import TauCeti.Algebra.Lie.Killing.Basic
import TauCeti.LinearAlgebra.BilinearForm.BaseChange
import TauCeti.LinearAlgebra.PerfectPairing.Prod
import TauCeti.LinearAlgebra.QuadraticForm.PosDef
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.LinearAlgebra.Matrix.Nonsingular.Inverse
import TauCeti.RingTheory.FiniteType.PointSeparation
import TauCeti.Algebra.AlgebraicGroup.Tangent.Evaluation
import TauCeti.Algebra.TrivSqZeroExt.Finite
import TauCeti.RingTheory.Derivation.Comp
import TauCeti.Algebra.AlgebraicGroup.Product
import TauCeti.Algebra.MonoidAlgebra.Basic
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Point.Action
import TauCeti.Algebra.Group.Subgroup.FiniteRange
import TauCeti.Algebra.Coalgebra.Subcomodule.Corestrict
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Comul
import TauCeti.Algebra.Coalgebra.Comodule.EvalBaseChange
import TauCeti.Algebra.Coalgebra.Subcomodule.Projection
import TauCeti.Algebra.Coalgebra.Subcomodule.Transport
import TauCeti.Algebra.Coalgebra.Comodule.OfInjective
import TauCeti.Algebra.Module.LocalizedModule.BaseChange
import TauCeti.RingTheory.Spectrum.Prime.Topology
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Naturality
import TauCeti.Data.Finsupp.Multiset
import TauCeti.Topology.PathComponent
import TauCeti.LinearAlgebra.Finsupp.LinearCombination
import TauCeti.RingTheory.Idempotents.Connected.Spectrum
import TauCeti.Data.Finsupp.Order
import TauCeti.Data.Finsupp.MapDomain
import TauCeti.RingTheory.TensorProduct.LiftEquiv
import TauCeti.Algebra.Coalgebra.BaseChange
import TauCeti.Algebra.Polynomial.Semiconj
import TauCeti.Algebra.Ring.Commutator
import TauCeti.Algebra.Ring.Commute
import TauCeti.Algebra.Algebra.Subalgebra.Lattice
import TauCeti.LinearAlgebra.TensorProduct.Tower
import TauCeti.Algebra.Ring.Subgroup
import TauCeti.GroupTheory.QuotientGroup.KerEquiv

/-!
# Full-toral Kostant normal forms for the diagonal root datum of GL₂

These examples use a supplied Chevalley constant table on the native GL₂ diagonal root
indices. The two standard diagonal cocharacters remain separate: the opposite-root
commutator is their difference, rather than a new toral basis element. In particular
this application uses a rank-two toral lattice for a rank-one root system.
-/

public section

open Module RootPairing.ChevalleyLieAlgebra TauCeti.UniversalEnvelopingAlgebra
open scoped TensorProduct

namespace TauCeti.Examples

private def glTwoRoots : Fin 2 ≃ GeneralLinear.DiagonalRootIndex 2 where
  toFun i := if i = 0 then ⟨(ULift.up (1 : Fin 2), ULift.up (0 : Fin 2)), by simp⟩
    else ⟨(ULift.up (0 : Fin 2), ULift.up (1 : Fin 2)), by simp⟩
  invFun p := p.val.2.down
  left_inv i := by fin_cases i <;> simp
  right_inv p := by
    obtain ⟨⟨⟨i⟩, ⟨j⟩⟩, hp⟩ := p
    fin_cases i <;> fin_cases j
    · exact (hp rfl).elim
    · simp
    · simp
    · exact (hp rfl).elim

private noncomputable def glTwoCocharacters :
    Basis (Fin 2) ℤ (ULift (Fin 2) → ℤ) :=
  (Pi.basisFun ℤ (ULift (Fin 2))).reindex Equiv.ulift

/-- The GL₂ integral basis has two toral exponents and two root exponents. -/
theorem nonempty_basis_kostantForm_glTwo
    (c : (GeneralLinear.diagonalRootDatum 2).ChevalleyConstants) :
    Nonempty (Basis ((ℕ × (Fin 2 → ℕ)) × ℕ) ℤ
      (kostantForm (fun i => (1 : ℚ) ⊗ₜ[ℤ] root c i)
        (fun j => (1 : ℚ) ⊗ₜ[ℤ] cartan c
          ((Pi.basisFun ℤ (ULift (Fin 2))).reindex Equiv.ulift j)))) :=
  ⟨rankOneKostantBasis c glTwoCocharacters glTwoRoots⟩

attribute [local instance 100] LieRing.ofAssociativeRing

-- EF = FE + H_(1,0) - H_(0,1) in the standard basis of the whole cocharacter lattice.
example (c : (GeneralLinear.diagonalRootDatum 2).ChevalleyConstants) :
    _root_.UniversalEnvelopingAlgebra.ι ℚ ((1 : ℚ) ⊗ₜ[ℤ] root c (glTwoRoots 1)) *
        _root_.UniversalEnvelopingAlgebra.ι ℚ ((1 : ℚ) ⊗ₜ[ℤ] root c (glTwoRoots 0)) =
      _root_.UniversalEnvelopingAlgebra.ι ℚ ((1 : ℚ) ⊗ₜ[ℤ] root c (glTwoRoots 0)) *
        _root_.UniversalEnvelopingAlgebra.ι ℚ ((1 : ℚ) ⊗ₜ[ℤ] root c (glTwoRoots 1)) +
      _root_.UniversalEnvelopingAlgebra.ι ℚ ((1 : ℚ) ⊗ₜ[ℤ] cartan c (glTwoCocharacters 0)) -
      _root_.UniversalEnvelopingAlgebra.ι ℚ ((1 : ℚ) ⊗ₜ[ℤ] cartan c (glTwoCocharacters 1)) := by
  have hcoroot : (GeneralLinear.diagonalRootDatum 2).coroot (glTwoRoots 1) =
      glTwoCocharacters 0 - glTwoCocharacters 1 := by
    ext a
    rcases a with ⟨a⟩
    fin_cases a <;> simp [glTwoRoots, glTwoCocharacters, Pi.basisFun_apply]
  have h := (_root_.UniversalEnvelopingAlgebra.ι ℚ).map_lie
    ((1 : ℚ) ⊗ₜ[ℤ] root c (glTwoRoots 1)) ((1 : ℚ) ⊗ₜ[ℤ] root c (glTwoRoots 0))
  have hbracket := tmul_root_lie_tmul_root_reflectionPerm c (glTwoRoots 1)
  rw [← (GeneralLinear.diagonalRootDatum 2).eq_reflectionPerm_self_of_equiv_fin_two glTwoRoots,
    hcoroot] at hbracket
  simp only [hbracket, map_sub, TensorProduct.tmul_sub,
    LieRing.of_associative_ring_bracket] at h
  apply (sub_eq_iff_eq_add.mp h.symm).trans
  abel

end TauCeti.Examples
