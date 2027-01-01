/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Algebra.AlgebraicGroup.LinearlyReductive.IdentityComponent
public import TauCeti.Algebra.AlgebraicGroup.Representation.Faithful.Basic
import TauCeti.Algebra.AlgebraicGroup.AdditiveGroup.LinearlyReductive
import TauCeti.Algebra.AlgebraicGroup.ConstantGroup.Representation
import TauCeti.Algebra.AlgebraicGroup.Reductive.Faithful
public import TauCeti.Algebra.AlgebraicGroup.LinearlyReductive
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Algebra.Order.Algebra
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Data.EReal.Operations
import Mathlib.Topology.MetricSpace.Bounded
import TauCeti.Algebra.AlgebraicGroup.Unipotent.Radical.Maximal
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Normal.Product.Maximal
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Smooth.Dimension
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Smooth.Containment
import TauCeti.Algebra.AlgebraicGroup.Unipotent.Radical.Product
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Quotient.Augmentation
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Normal.Product.Properties
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Normal.Image
import TauCeti.CategoryTheory.Monoidal.SemidirectProduct.Equivariance
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Quotient.Yoneda
import TauCeti.Algebra.Category.Grp.SemidirectProduct
import TauCeti.Algebra.AlgebraicGroup.Radical.Basic
import TauCeti.Algebra.AlgebraicGroup.Unipotent.LinearlyReductive
import TauCeti.AlgebraicGeometry.AffineGroupScheme.Connected
import TauCeti.AlgebraicGeometry.Geometrically.Connected
import TauCeti.AlgebraicGeometry.Geometrically.BaseChange
import TauCeti.Algebra.AlgebraicGroup.Connected.BaseChange
import TauCeti.Algebra.AlgebraicGroup.Connected.AlgebraicallyClosed
import TauCeti.Algebra.HopfAlgebra.FiniteDual.Functoriality
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Central.Basic
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.TensorIdeal
import TauCeti.Algebra.AlgebraicGroup.AdditiveGroup.Unipotent
import TauCeti.Algebra.AlgebraicGroup.Unipotent.Embedding
import TauCeti.Algebra.Coalgebra.Comodule.Flag.Triangular
import TauCeti.Algebra.Coalgebra.Comodule.Flag.Extension
import TauCeti.LinearAlgebra.ExtensionBasis
import TauCeti.Algebra.Coalgebra.Comodule.Flag.Basic
import TauCeti.Algebra.Coalgebra.Subcomodule.Coordinate
import TauCeti.Algebra.AlgebraicGroup.Representation.Tannaka.Unit
import TauCeti.Algebra.Coalgebra.Subcomodule.DirectedUnion
import TauCeti.LinearAlgebra.Submodule.DirectedUnion
import TauCeti.Algebra.AlgebraicGroup.Representation.Tannaka.Multiplication
import TauCeti.Algebra.Bialgebra.ComoduleAlgebra.Multiplication
import TauCeti.LinearAlgebra.JordanChevalley.Functoriality
import TauCeti.LinearAlgebra.JordanChevalley.Prod
import TauCeti.LinearAlgebra.End.Prod
import TauCeti.LinearAlgebra.JordanChevalley.TensorProduct
import TauCeti.Algebra.AlgebraicGroup.Representation.Comodule.Morphism
import TauCeti.Algebra.Coalgebra.Comodule.TensorProduct.Coevaluation
import TauCeti.Algebra.Coalgebra.Comodule.TensorProduct.Contraction
import TauCeti.Algebra.Coalgebra.Comodule.Finite.Preadditive
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unipotent.Basic
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.FiniteType
import TauCeti.Algebra.Coalgebra.Subcomodule.Noetherian
import TauCeti.Algebra.Coalgebra.Subcomodule.Core
import TauCeti.AlgebraicGeometry.AffineGroupScheme.ClosedImmersion
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Dual
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Regular
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Product
import TauCeti.LinearAlgebra.GeneralLinearGroup.Intertwining
import TauCeti.Algebra.AlgebraicGroup.CommHopfAlgCat.SchemePoints
import TauCeti.RingTheory.Flat.Projective
import TauCeti.LinearAlgebra.SymmetricAlgebra.Reduced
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
import TauCeti.CategoryTheory.Monoidal.NaturalTransformation
import TauCeti.CategoryTheory.Monoidal.Rigid.Basic
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Corestrict
import TauCeti.Algebra.Coalgebra.Comodule.PointAction
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Finite
import TauCeti.Algebra.HopfAlgebra.Augmentation
import TauCeti.AlgebraicGeometry.Scheme.SpecAlgHom
import TauCeti.Algebra.AlgebraicGroup.Tangent.Dimension
import TauCeti.Algebra.BigOperators.Finset.Pairs
import TauCeti.LinearAlgebra.Matrix.Nonsingular.Inverse
import TauCeti.LinearAlgebra.End.TensorProduct
import TauCeti.LinearAlgebra.End.LocallyNilpotent.Commute
import TauCeti.RingTheory.FiniteType.PointSeparation
import TauCeti.Algebra.AlgebraicGroup.Tangent.Evaluation
import TauCeti.RingTheory.Derivation.Comp
import TauCeti.Algebra.AlgebraicGroup.Product
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Point.Action
import TauCeti.RingTheory.TensorProduct.AlgEquiv
import TauCeti.Algebra.Group.Subgroup.FiniteRange
import TauCeti.LinearAlgebra.Dual.BaseChange
import TauCeti.LinearAlgebra.Contraction
import TauCeti.Algebra.Coalgebra.Subcomodule.Corestrict
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Comul
import TauCeti.Algebra.Coalgebra.Comodule.EvalBaseChange
import TauCeti.Algebra.Coalgebra.Subcomodule.Projection
import TauCeti.Algebra.Coalgebra.Subcomodule.Transport
import TauCeti.Algebra.Coalgebra.Comodule.OfInjective
import TauCeti.Algebra.Module.LocalizedModule.BaseChange
import TauCeti.RingTheory.Spectrum.Prime.Topology
import TauCeti.RingTheory.TensorProduct.IsBaseChange
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Naturality
import TauCeti.RingTheory.Nilpotent.Units
import TauCeti.RingTheory.PowerSeries.Substitution
import TauCeti.Topology.ConnectedComponents
import TauCeti.Topology.PathComponent
import TauCeti.RingTheory.Idempotents.Connected.Spectrum
import TauCeti.RingTheory.TensorProduct.LiftEquiv
import TauCeti.Algebra.Coalgebra.BaseChange
import TauCeti.Algebra.Ring.Commutator
import TauCeti.Algebra.Ring.Commute
import TauCeti.Algebra.Ring.Subgroup
import TauCeti.Algebra.Module.Submodule.Map

/-!
# A faithful completely reducible representation makes a group linearly reductive

Let `G` be an affine group of finite type over a field `k` of characteristic zero, not assumed to be
connected, and suppose that `G` has a faithful completely reducible representation. Then `G` is
linearly reductive: every representation of `G` is completely reducible.

The unipotent radical of the geometric fibre acts trivially on the given representation, so it is
trivial. Hence the geometric identity component is reductive
(`TauCeti.reductive_identityComponent_of_isFaithful_of_isCompletelyReducible`), and in
characteristic zero this is equivalent to linear reductivity of `G`. For a geometrically connected
`G` the group itself is reductive, which is
`TauCeti.reductiveCommHopfAlgProperty_of_isFaithful_of_isCompletelyReducible`.

Characteristic zero is needed: in characteristic `p` the standard representation of `SL₂` is
faithful and simple, but `SL₂` is not linearly reductive.

## Main results

* `TauCeti.linearlyReductiveCommHopfAlgProperty_of_isFaithful_of_isCompletelyReducible`: the group
  is linearly reductive.
* `TauCeti.Comodule.IsFaithful.isCompletelyReducible_iff_linearlyReductive`: a faithful
  comodule is completely reducible exactly when the group is linearly reductive.

## References

* J. S. Milne, *Algebraic Groups* (2017), §§19.b and 22, Corollary 22.43.
* P. Deligne and J. S. Milne, *Tannakian categories*, Proposition 2.23 and Lemma 2.27.
-/

public section

namespace TauCeti

universe u

section

variable {k : Type u} [Field k] [CharZero k] (H : FiniteTypeCommHopfAlgCat.{u, u} k)
  {M : Type u} [AddCommMonoid M] [Module k M] [Comodule k H M]

/-- **A faithful completely reducible representation makes a group linearly reductive.** Over a
field of characteristic zero, an affine group of finite type, connected or not, with a faithful
completely reducible representation is linearly reductive. -/
theorem linearlyReductiveCommHopfAlgProperty_of_isFaithful_of_isCompletelyReducible
    (hM : Comodule.IsFaithful (k := k) (H := H) (V := M))
    (hcr : Comodule.IsCompletelyReducible k H M) :
    linearlyReductiveCommHopfAlgProperty k H.obj :=
  (linearlyReductiveCommHopfAlgProperty_iff_reductive_identityComponent H).mpr
    (reductive_identityComponent_of_isFaithful_of_isCompletelyReducible H hM hcr)

/-- Over a field of characteristic zero, a faithful comodule of an affine group of finite type is
completely reducible exactly when the group is linearly reductive. -/
theorem Comodule.IsFaithful.isCompletelyReducible_iff_linearlyReductive
    (hM : Comodule.IsFaithful (k := k) (H := H) (V := M)) :
    Comodule.IsCompletelyReducible k H M ↔ linearlyReductiveCommHopfAlgProperty k H.obj :=
  ⟨linearlyReductiveCommHopfAlgProperty_of_isFaithful_of_isCompletelyReducible H hM,
    fun h ↦ ((linearlyReductiveCommHopfAlgProperty_iff k H.obj).mp h).isCompletelyReducible⟩

end

/-! ### Examples -/

section Examples

variable (k : Type u) [Field k] [CharZero k]

/-- No faithful representation of the additive group is completely reducible. -/
example {M : Type u} [AddCommMonoid M] [Module k M]
    [Comodule k (AdditiveGroup.coordinateHopfAlgebra k) M]
    (hM : Comodule.IsFaithful (k := k) (H := AdditiveGroup.coordinateHopfAlgebra k) (V := M)) :
    ¬ Comodule.IsCompletelyReducible k (AdditiveGroup.coordinateHopfAlgebra k) M := fun hcr ↦
  AdditiveGroup.not_linearlyReductiveCommHopfAlgProperty_coordinateHopfAlgebra k <|
    linearlyReductiveCommHopfAlgProperty_of_isFaithful_of_isCompletelyReducible
      (.of k (AdditiveGroup.coordinateHopfAlgebra k)) hM hcr

/-- The constant group `{±1}` is not connected. Its sign character on `k` is faithful and completely
reducible, so the group is linearly reductive. -/
example : linearlyReductiveCommHopfAlgProperty k
    (.of k (ConstantGroup.coordinateRing k ℤˣ)) := by
  let ρ : Representation k ℤˣ k := (Algebra.lmul k k : k →* Module.End k k).comp
    ((Int.castRingHom k : ℤ →* k).comp (Units.coeHom ℤ))
  let := ConstantGroup.representationComodule k ρ
  let δ := ConstantGroup.delta k ℤˣ
  let A := Comodule.matrixCoefficientSubalgebra (R := k) (C := ConstantGroup.coordinateRing k ℤˣ)
    (M := k)
  -- The sign character `δ 1 - δ (-1)` is a matrix coefficient and generates the coordinate ring.
  have hsum : δ 1 + δ (-1) = 1 := by
    simpa [UnitsInt.univ, δ] using
      (ConstantGroup.completeOrthogonalIdempotents_map_delta k ℤˣ (RingHom.id _)).complete
  have hdiff : δ 1 - δ (-1) ∈ A := by
    have h := Comodule.matrixCoefficient_mem_subalgebra (R := k)
      (C := ConstantGroup.coordinateRing k ℤˣ) (LinearMap.id : k →ₗ[k] k) (1 : k)
    rw [Comodule.matrixCoefficient_def, ConstantGroup.representationComodule_coact_apply] at h
    simpa [UnitsInt.univ, ρ, δ, sub_eq_add_neg] using h
  have hA : A = ⊤ := by
    have hone : δ 1 ∈ A := by
      have h := A.smul_mem (add_mem (hsum ▸ one_mem A) hdiff) (2⁻¹ : k)
      rwa [add_add_sub_cancel, ← two_smul k, inv_smul_smul₀ two_ne_zero] at h
    have hneg : δ (-1) ∈ A := by simpa using sub_mem hone hdiff
    refine Algebra.eq_top_iff.mpr fun x ↦ ?_
    rw [ConstantGroup.eq_sum_smul_delta k ℤˣ x, UnitsInt.univ, Finset.sum_pair (by decide)]
    exact add_mem (A.smul_mem hone _) (A.smul_mem hneg _)
  refine linearlyReductiveCommHopfAlgProperty_of_isFaithful_of_isCompletelyReducible
    (.of k (ConstantGroup.coordinateRing k ℤˣ)) (M := k) ?_ ?_
  · refine (Comodule.isFaithful_iff_matrixCoefficientSubalgebra_sup_antipode_eq_top
      (Module.Basis.singleton (Fin 1) k)).mpr ?_
    exact top_unique (hA.symm.le.trans le_sup_left)
  · exact Comodule.isCompletelyReducible_of_forall_eq_bot_or_eq_top fun W ↦
      (eq_bot_or_eq_top W.toSubmodule).imp Subcomodule.toSubmodule_eq_bot.mp
        Subcomodule.toSubmodule_eq_top.mp

end Examples

end TauCeti
