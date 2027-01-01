/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Algebra.AlgebraicGroup.GeneralLinear.Root.Base
public import TauCeti.LinearAlgebra.RootSystem.Weyl.IwahoriWeyl.FiniteFactor
public import TauCeti.LinearAlgebra.RootSystem.Weyl.IwahoriWeyl.Parahoric.Admissible
public import TauCeti.LinearAlgebra.RootSystem.Weyl.IwahoriWeyl.Length
import TauCeti.GroupTheory.Coxeter.Bruhat.Parabolic
import TauCeti.Order.Quotient
import TauCeti.LinearAlgebra.Matrix.Cartan.Coxeter.Matrix
import TauCeti.Algebra.Module.Submodule.GroupAction
import TauCeti.LinearAlgebra.RootSystem.Weyl.Chamber
import TauCeti.LinearAlgebra.RootSystem.Weyl.Transport
import TauCeti.LinearAlgebra.RootSystem.RankTwo
import TauCeti.LinearAlgebra.RootSystem.Classification
import TauCeti.Combinatorics.SimpleGraph.Acyclic
import TauCeti.LinearAlgebra.Matrix.Dual.Basic
import TauCeti.LinearAlgebra.RootSystem.Weyl.Orbit.Basic
import TauCeti.Algebra.AlgebraicGroup.GeneralLinear.Adjoint.Basic
import TauCeti.RingTheory.Ideal.Cotangent.Smooth
import TauCeti.RingTheory.Extension.Cotangent.Smooth
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.DualNumber
import TauCeti.LinearAlgebra.RootSystem.Inversions.DominantChamber
import TauCeti.LinearAlgebra.RootSystem.Inversions.Length
import TauCeti.LinearAlgebra.RootSystem.Inversions.StrongExchange
import TauCeti.LinearAlgebra.RootSystem.Inversions.Exchange
import TauCeti.LinearAlgebra.RootSystem.Finite.CanonicalBilinear
import TauCeti.LinearAlgebra.Matrix.PosDef.Basic
import TauCeti.LinearAlgebra.RootSystem.Reduced
import TauCeti.LinearAlgebra.RootSystem.HomInvariance
import TauCeti.LinearAlgebra.RootSystem.Flip
import TauCeti.Geometry.Convex.Cone.Face.Simplicial
import TauCeti.Geometry.Convex.Cone.Face.Finite
import TauCeti.GroupTheory.Coxeter.StrongExchange
import TauCeti.GroupTheory.Coxeter.Matrix
import TauCeti.LinearAlgebra.Reflection
import TauCeti.RingTheory.Polynomial.Chebyshev.Divisibility
import TauCeti.RingTheory.Polynomial.Chebyshev.Growth
import TauCeti.GroupTheory.SemidirectProduct
import TauCeti.Algebra.AlgebraicGroup.MultiplicativeType.Character.Basic
import TauCeti.Algebra.Module.Torsion.Free.Quotient
import TauCeti.Algebra.Module.Torsion.Finite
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
import TauCeti.RingTheory.TensorProduct.AlgEquiv
import TauCeti.Algebra.Group.Subgroup.FiniteRange
import TauCeti.LinearAlgebra.Contraction
import TauCeti.Algebra.Coalgebra.Subcomodule.Corestrict
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Comul
import TauCeti.Algebra.Coalgebra.Comodule.EvalBaseChange
import TauCeti.Algebra.Coalgebra.Subcomodule.Projection
import TauCeti.Algebra.Coalgebra.Subcomodule.Transport
import TauCeti.Algebra.Coalgebra.Comodule.OfInjective
import TauCeti.Algebra.Module.LocalizedModule.BaseChange
import TauCeti.LinearAlgebra.TensorProduct.Kernel
import TauCeti.RingTheory.Spectrum.Prime.Topology
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Naturality
import TauCeti.Topology.PathComponent
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.LinearAlgebra.Finsupp.LinearCombination
import TauCeti.RingTheory.Idempotents.Connected.Spectrum
import TauCeti.Algebra.Module.Lattice
import TauCeti.RingTheory.TensorProduct.LiftEquiv
import TauCeti.Algebra.Coalgebra.BaseChange
import TauCeti.Algebra.Group.Prod
import TauCeti.Algebra.Ring.Subgroup
import TauCeti.GroupTheory.QuotientGroup.KerEquiv
import TauCeti.Algebra.Module.Torsion.Basic
import TauCeti.Algebra.GroupWithZero.Basic

/-!
# Iwahori–Weyl groups: tori and `GL₂`

For a torus, a root datum without roots, the Iwahori–Weyl group is the cocharacter lattice `N`, all
of it has length zero, and the affine Weyl group is trivial.

For the diagonal root datum of `GL₂`, with cocharacter lattice `ℤ²` and the base `e₁ - e₂`, the
translation by `(1, 0)` has length `1` and the translation by `(1, -1)`, a coroot, has length `2`.
The length-zero subgroup `Ω` is infinite cyclic, by the sum of the coordinates of the translation
part. The admissible set of `(1, 0)` contains an element of length `0`, and exactly two of the
translations by the Weyl conjugates of `(1, 0)` lie above it. At the hyperspecial level, given by
the finite node, the admissible set of `(1, 0)` is a single double coset; at the Iwahori level,
given by the empty set of nodes, it has two maximal elements.

With `s` the reflection in `e₁ - e₂`, the element `s t s`, for `t` the translation by `(1, 0)`, has
the dominant normal form with factors `s`, `(1, 0)` and `s`. It has length `1`, and its finite
factor for the trivial automorphism is `1`.
-/

public section

open Module RootPairing Set

namespace TauCeti.Examples

section Torus

variable {ι M N : Type*} [IsEmpty ι] [AddCommGroup M] [AddCommGroup N] (P : RootPairing ι ℤ M N)

/-- The Iwahori–Weyl group of a torus consists of translations. -/
example (f : P.extendedAffineWeylGroup) : f.val = AffineEquiv.constVAdd ℤ N (f.val 0) := by
  have h := P.mem_extendedAffineWeylGroup_iff_linear_mem.mp f.property
  rw [Set.range_eq_empty, Subgroup.closure_empty, Subgroup.mem_bot] at h
  ext x
  rw [AffineEquiv.apply_eq_linear_add, h]
  simp [add_comm]

variable [Free ℤ N] [Module.Finite ℤ N] [P.IsReduced] (b : P.Base)

/-- The length-zero subgroup of a torus is its cocharacter lattice. -/
noncomputable example : P.componentAlcoveStabilizer b ≃* Multiplicative N :=
  (P.componentAlcoveStabilizerEquivQuotient b).trans
    (Submodule.quotEquivOfEqBot _ (by simp [corootSpan])).toAddEquiv.toMultiplicative

/-- Every element of the Iwahori–Weyl group of a torus lies in the length-zero subgroup. -/
example : P.componentAlcoveStabilizer b = P.extendedAffineWeylGroup :=
  componentAlcoveStabilizer_eq_of_isEmpty b

/-- The affine Weyl group of a torus is trivial. -/
example : P.affineWeylGroup = ⊥ := P.affineWeylGroup_eq_bot_of_isEmpty

/-- Every length is zero for a torus. -/
example [DecidableEq ι] [Fintype P.rationalRootSystem.Component]
    [DecidableEq P.rationalRootSystem.Component] (f : P.extendedAffineWeylGroup) :
    b.iwahoriWeylLength f = 0 :=
  b.iwahoriWeylLength_eq_zero_of_isEmpty f

end Torus

section GL₂

open TauCeti.GeneralLinear

section Length

variable [DecidableEq (diagonalRootDatum.{0} 2).rationalRootSystem.Component]

/-- The length of the translation by `x` in the Iwahori–Weyl group of `GL₂` is `|x₁ - x₂|`. -/
theorem iwahoriWeylLength_diagonalRootBase_one_cocharacterTranslation (x : ULift.{0} (Fin 2) → ℤ) :
    (diagonalRootBase 1).iwahoriWeylLength
        ((diagonalRootDatum 2).cocharacterTranslation (.ofAdd x)) =
      (x (.up 0) - x (.up 1)).natAbs := by
  let p : DiagonalRootIndex.{0} 2 := ⟨(.up 0, .up 1), by simp⟩
  let q : DiagonalRootIndex.{0} 2 := ⟨(.up 1, .up 0), by simp⟩
  have huniv : (Finset.univ : Finset (DiagonalRootIndex.{0} 2)) = {p, q} := by
    ext ⟨⟨⟨i⟩, ⟨j⟩⟩, h⟩
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl h | simp [p, q]
  rw [RootPairing.Base.iwahoriWeylLength_cocharacterTranslation, huniv,
    Finset.sum_pair (by simp [p, q, Subtype.ext_iff])]
  simp only [diagonalRootDatum_root'_apply, p, q]
  omega

/-- The translation by `(1, 0)` has length `1`. -/
example : (diagonalRootBase 1).iwahoriWeylLength
    ((diagonalRootDatum 2).cocharacterTranslation
      (.ofAdd fun i : ULift.{0} (Fin 2) ↦ ![1, 0] i.down)) = 1 := by
  rw [iwahoriWeylLength_diagonalRootBase_one_cocharacterTranslation]
  simp

/-- The translation by the coroot `(1, -1)` has length `2`. -/
example : (diagonalRootBase 1).iwahoriWeylLength
    ((diagonalRootDatum 2).cocharacterTranslation
      (.ofAdd fun i : ULift.{0} (Fin 2) ↦ ![1, -1] i.down)) = 2 := by
  rw [iwahoriWeylLength_diagonalRootBase_one_cocharacterTranslation]
  simp

/-- The admissible set of `(1, 0)` has an element of length `0`, and each such element lies below
the translations by exactly two Weyl conjugates of `(1, 0)`. -/
example (μ : ULift.{0} (Fin 2) → ℤ) (hμ : μ = fun i ↦ ![1, 0] i.down) :
    (∃ x ∈ (diagonalRootBase 1).admissibleSet μ, (diagonalRootBase 1).iwahoriWeylLength x = 0) ∧
      ∀ x ∈ (diagonalRootBase 1).admissibleSet μ, (diagonalRootBase 1).iwahoriWeylLength x = 0 →
        {ν ∈ MulAction.orbit (Subgroup.closure (Set.range (diagonalRootDatum 2).coreflection)) μ |
          (diagonalRootBase 1).IwahoriWeylBruhatLE x
            ((diagonalRootDatum 2).cocharacterTranslation (.ofAdd ν))}.encard = 2 := by
  have hl : (diagonalRootBase 1).iwahoriWeylLength
      ((diagonalRootDatum 2).cocharacterTranslation (.ofAdd μ)) = 1 := by
    rw [iwahoriWeylLength_diagonalRootBase_one_cocharacterTranslation]
    simp [hμ]
  refine ⟨?_, fun x hx h0 ↦ ?_⟩
  · obtain ⟨x, h0, hx⟩ := (diagonalRootBase 1).exists_length_eq_zero_and_iwahoriWeylBruhatLE
      ((diagonalRootDatum 2).cocharacterTranslation (.ofAdd μ))
    exact ⟨x, hx.mem_admissibleSet (by simp), h0⟩
  · exact Base.encard_setOf_iwahoriWeylBruhatLE_cocharacterTranslation hx (by rw [hl, h0])

/-- For `s` the reflection in the positive root `e₁ - e₂` and `t` the translation by `(1, 0)`, the
product `t s` has minimal length in its coset, so that `s t s` has the dominant normal form
`(s, (1, 0), s)`. Its length is `1 + 1 - 1 = 1`, and its finite factor is `s s = 1`. -/
example (μ : ULift.{0} (Fin 2) → ℤ) (hμ : μ = fun i ↦ ![1, 0] i.down)
    (p : DiagonalRootIndex.{0} 2) (hp : p = ⟨(.up 0, .up 1), by simp⟩) :
    let P := diagonalRootDatum.{0} 2
    let b := diagonalRootBase.{0} 1
    let s := weylGroup.ofIdx P p
    let f := P.weylGroupToExtendedAffine s *
      (P.cocharacterTranslation (.ofAdd μ) * P.weylGroupToExtendedAffine s)
    b.IsMinimalInFiniteCoset
        (P.cocharacterTranslation (.ofAdd μ) * P.weylGroupToExtendedAffine s) ∧
      (b.normalFormLeft f, b.normalFormCocharacter f, b.normalFormRight f) = (s, μ, s) ∧
      b.iwahoriWeylLength f = 1 ∧ b.finiteFactor 1 f = 1 := by
  intro P b s f
  have hsupp : p ∈ b.support :=
    (mem_diagonalRootBase_support 1 p).mpr ⟨0, by simp [hp, Subtype.ext_iff, Prod.ext_iff]⟩
  have hroot : P.root' p μ = 1 := by
    rw [diagonalRootDatum_root'_apply]
    simp [hp, hμ]
  have hinv : inversions P b s = {p} := inversions_ofIdx P b hsupp
  have hs : s⁻¹ = s := weylGroup.ofIdx_inv_eq P p
  have hmin : b.IsMinimalInFiniteCoset
      (P.cocharacterTranslation (.ofAdd μ) * P.weylGroupToExtendedAffine s) := by
    rw [Base.isMinimalInFiniteCoset_cocharacterTranslation_mul_weylGroupToExtendedAffine_iff, hs,
      hinv]
    refine ⟨(mem_dominantChamber _ _ _).mpr fun i hi ↦ ?_, fun i hi ↦ ?_⟩
    · obtain rfl : i = p := by
        rw [Base.flip_support] at hi
        obtain ⟨j, rfl⟩ := (mem_diagonalRootBase_support 1 i).mp hi
        simp [hp, Subtype.ext_iff, Prod.ext_iff, Subsingleton.elim j 0]
      rw [← P.flip.flip_root', RootPairing.flip_flip]
      exact hroot.ge.trans' zero_le_one
    · rw [mem_singleton_iff.mp hi, hroot]
      exact one_ne_zero
  have hlen := hmin.iwahoriWeylLength_mul_add_ncard_inversions s
  refine ⟨hmin, ?_, ?_, ?_⟩
  · rw [hmin.normalFormLeft_eq, hmin.normalFormCocharacter_eq, hmin.normalFormRight_eq]
  · rw [iwahoriWeylLength_diagonalRootBase_one_cocharacterTranslation] at hlen
    have h : (μ (.up 0) - μ (.up 1)).natAbs = 1 := by simp [hμ]
    rw [h, add_comm] at hlen
    exact Nat.add_left_cancel hlen
  · rw [hmin.finiteFactor_eq]
    simp [s]

end Length

/-- The coroot lattice of `GL₂` is the lattice of the cocharacters with coordinate sum `0`. -/
theorem mem_corootSpan_diagonalRootDatum_two_iff {x : ULift.{0} (Fin 2) → ℤ} :
    x ∈ (diagonalRootDatum 2).corootSpan ℤ ↔ x (.up 0) + x (.up 1) = 0 := by
  rw [mem_corootSpan_diagonalRootDatum_iff, ← Equiv.ulift.symm.sum_comp]
  simp

section Parahoric

variable {μ : ULift.{0} (Fin 2) → ℤ}

/-- A cocharacter with coordinate sum `1` whose coordinates differ by at most `2` is `(1, 0)` or
`(0, 1)`. -/
private theorem eq_or_eq_of_natAbs_sub_le_two {x : ULift.{0} (Fin 2) → ℤ}
    (hμ : μ = fun i ↦ ![1, 0] i.down) (h : x - μ ∈ (diagonalRootDatum 2).corootSpan ℤ)
    (hx : (x (.up 0) - x (.up 1)).natAbs ≤ 2) : x = μ ∨ x = fun i ↦ ![0, 1] i.down := by
  rw [mem_corootSpan_diagonalRootDatum_two_iff] at h
  simp only [hμ, Pi.sub_apply, Matrix.cons_val_zero, Matrix.cons_val_one] at h
  rcases (by omega : x (.up 0) = 1 ∧ x (.up 1) = 0 ∨ x (.up 0) = 0 ∧ x (.up 1) = 1) with h | h
  · refine .inl (funext fun ⟨i⟩ ↦ ?_)
    fin_cases i <;> simp [hμ, h]
  · refine .inr (funext fun ⟨i⟩ ↦ ?_)
    fin_cases i <;> simp [h]

/-- The Weyl conjugates of `(1, 0)` are `(1, 0)` and `(0, 1)`. -/
private theorem mem_orbit_iff {x : ULift.{0} (Fin 2) → ℤ} (hμ : μ = fun i ↦ ![1, 0] i.down) :
    x ∈ MulAction.orbit (Subgroup.closure (Set.range (diagonalRootDatum 2).coreflection)) μ ↔
      x = μ ∨ x = fun i ↦ ![0, 1] i.down := by
  classical
  constructor
  · intro hx
    refine eq_or_eq_of_natAbs_sub_le_two hμ ?_ ?_
    · simpa using (diagonalRootBase 1).apply_zero_sub_mem_corootSpan_of_mem_admissibleSet
        ((diagonalRootBase 1).cocharacterTranslation_mem_admissibleSet hx)
    · rw [← iwahoriWeylLength_diagonalRootBase_one_cocharacterTranslation,
        (diagonalRootBase 1).iwahoriWeylLength_cocharacterTranslation_of_mem_orbit hx,
        iwahoriWeylLength_diagonalRootBase_one_cocharacterTranslation]
      simp [hμ]
  · rintro (rfl | rfl)
    · exact MulAction.mem_orbit_self _
    · refine MulAction.mem_orbit_iff.mpr ⟨⟨(diagonalRootDatum 2).coreflection
        ⟨(.up 0, .up 1), by simp⟩, Subgroup.subset_closure (Set.mem_range_self _)⟩, ?_⟩
      ext ⟨i⟩
      fin_cases i <;> simp [hμ, Subgroup.smul_def]

variable [DecidableEq (diagonalRootDatum.{0} 2).rationalRootSystem.Component]

/-- The hyperspecial admissible set of `(1, 0)` for `GL₂` consists of the double coset of the
translation by `(1, 0)`. -/
example (hμ : μ = fun i ↦ ![1, 0] i.down) :
    (diagonalRootBase 1).parahoricAdmissibleSet (diagonalRootBase 1).finiteNodes μ =
      {(diagonalRootBase 1).parahoricDoubleCosetMk _ _
        ((diagonalRootDatum 2).cocharacterTranslation (.ofAdd μ))} := by
  classical
  refine Set.Subset.antisymm ?_ (by simp)
  rw [Base.parahoricAdmissibleSet_def]
  rintro _ ⟨x, hx, rfl⟩
  suffices h : x.val 0 ∈
      MulAction.orbit (Subgroup.closure (Set.range (diagonalRootDatum 2).coreflection)) μ by
    -- The double coset of `x` is that of the translation by the conjugate `x 0` of `μ`.
    rw [Set.mem_singleton_iff, Base.parahoricDoubleCosetMk_finiteNodes_eq]
    exact Base.parahoricDoubleCosetMk_cocharacterTranslation_eq_of_mem_orbit
      (diagonalRootBase 1).isSpecialParahoric_finiteNodes.surjOn h
  refine (mem_orbit_iff hμ).mpr <| eq_or_eq_of_natAbs_sub_le_two hμ
    ((diagonalRootBase 1).apply_zero_sub_mem_corootSpan_of_mem_admissibleSet hx) ?_
  -- By the length formula, `|x₁ - x₂|` exceeds the length of `x`, which is at most `1`, by at
  -- most `1`.
  have hl := (diagonalRootBase 1).iwahoriWeylLength_le_of_mem_admissibleSet hx
  rw [iwahoriWeylLength_diagonalRootBase_one_cocharacterTranslation] at hl
  choose π hπ using exists_root'_apply_eq_of_mem_closure_range_coreflection _
    ((mem_extendedAffineWeylGroup_iff_linear_mem _).mp x.property)
  rw [Base.iwahoriWeylLength_eq_sum_toNat _ _ hπ] at hl
  have hle (j) := (Finset.single_le_sum (fun _ _ ↦ Nat.zero_le _) (Finset.mem_univ j)).trans hl
  have h₁ := hle ⟨(.up 0, .up 1), by simp⟩
  have h₂ := hle ⟨(.up 1, .up 0), by simp⟩
  simp only [diagonalRootDatum_root'_apply, hμ] at h₁ h₂
  split_ifs at h₁ h₂ <;> simp at h₁ h₂ <;> omega

/-- The Iwahori admissible set of `(1, 0)` for `GL₂` has two maximal elements, the double cosets of
the translations by `(1, 0)` and `(0, 1)`. So at a level that is not special the
admissible set can have more than one maximal element. -/
example (hμ : μ = fun i ↦ ![1, 0] i.down) :
    {D | Maximal (· ∈ (diagonalRootBase 1).parahoricAdmissibleSet ∅ μ) D}.encard = 2 := by
  let D (ν : ULift.{0} (Fin 2) → ℤ) := (diagonalRootBase 1).parahoricDoubleCosetMk ∅ ∅
    ((diagonalRootDatum 2).cocharacterTranslation (.ofAdd ν))
  have hD : Function.Injective D := Base.parahoricDoubleCosetMk_empty_injective.comp <|
    (cocharacterTranslation_injective _).comp Multiplicative.ofAdd.injective
  have h : {D | Maximal (· ∈ (diagonalRootBase 1).parahoricAdmissibleSet ∅ μ) D} =
      D '' {μ, fun i ↦ ![0, 1] i.down} := by
    ext E
    rw [Set.mem_ofPred_eq, Base.maximal_mem_parahoricAdmissibleSet_empty_iff]
    exact exists_congr fun ν ↦ and_congr (mem_orbit_iff hμ) eq_comm
  rw [h, hD.encard_image, Set.encard_pair]
  intro h
  simpa [hμ] using congrFun h (.up 0)

end Parahoric

/-- The length-zero subgroup `Ω` of `GL₂` is infinite cyclic, by the sum of the coordinates of the
translation part. -/
noncomputable example :
    (diagonalRootDatum.{0} 2).componentAlcoveStabilizer (diagonalRootBase 1) ≃*
      Multiplicative ℤ :=
  let s : (ULift.{0} (Fin 2) → ℤ) →ₗ[ℤ] ℤ := LinearMap.proj (.up 0) + LinearMap.proj (.up 1)
  ((diagonalRootDatum 2).componentAlcoveStabilizerEquivQuotient _).trans
    ((Submodule.quotEquivOfEq _ _ (by
      ext x
      simpa [s] using mem_corootSpan_diagonalRootDatum_two_iff)).trans
        (s.quotKerEquivOfSurjective fun n ↦ ⟨fun i ↦ ![n, 0] i.down, by
          simp [s]⟩)).toAddEquiv.toMultiplicative

end GL₂

end TauCeti.Examples
