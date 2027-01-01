/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Algebra.Lie.Chevalley.Existence
public import TauCeti.Algebra.AlgebraicGroup.GeneralLinear.Root.Base
public import TauCeti.LinearAlgebra.RootSystem.ClassicalTypeD.RootDatum

import TauCeti.LinearAlgebra.RootSystem.Reduced
import Mathlib.Tactic.FinCases
import TauCeti.Algebra.Lie.Chevalley.Components
import TauCeti.LinearAlgebra.Matrix.NormTwoShell.RootPairing
import TauCeti.Algebra.Lie.Weights.Root.IntegralBasis
import TauCeti.Algebra.Lie.Weights.Dimension
import TauCeti.LinearAlgebra.RootSystem.Isomorphism.Basic
import TauCeti.Algebra.Lie.Weights.Chevalley.BaseSquare
import TauCeti.Algebra.Lie.Basis.Root
import TauCeti.Algebra.Lie.Weights.Chevalley.Twist
import TauCeti.Algebra.Lie.Weights.StructureConstant.Normalization
import TauCeti.Algebra.Lie.Weights.StructureConstant.Opposite
import TauCeti.Algebra.Lie.Weights.StructureConstant.Symmetry
import TauCeti.Algebra.Lie.Matrix.BaseChange
import TauCeti.Algebra.Lie.Basis.Cartan
import TauCeti.Algebra.Lie.Basis.Reindex
import TauCeti.Algebra.Lie.Weights.Automorphism
import TauCeti.LinearAlgebra.RootSystem.FiniteType.Irreducible
import TauCeti.LinearAlgebra.RootSystem.InvariantSubmodule
import TauCeti.Combinatorics.SimpleGraph.Acyclic
import TauCeti.Combinatorics.SimpleGraph.Connectivity.Connected
import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.Reduced
import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.NonSimplyLaced
import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.E7.Lattice
import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.E8.Lattice
import TauCeti.LinearAlgebra.Matrix.Dual.Basic
import TauCeti.Algebra.Lie.UniversalEnveloping.PBW.Basic
import TauCeti.RingTheory.Binomial
import TauCeti.Algebra.AlgebraicGroup.GeneralLinear.Adjoint.Basic
import TauCeti.RingTheory.Ideal.Cotangent.Smooth
import TauCeti.RingTheory.Extension.Cotangent.Smooth
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.DualNumber
import TauCeti.LinearAlgebra.RootSystem.SimpleReflections
import TauCeti.LinearAlgebra.RootSystem.Base.Exists
import TauCeti.LinearAlgebra.RootSystem.Finite.CanonicalBilinear
import TauCeti.LinearAlgebra.RootSystem.ProportionalRoot
import TauCeti.LinearAlgebra.Matrix.PosDef.Basic
import TauCeti.Algebra.Lie.Weights.Root.String
import TauCeti.Algebra.Lie.Weights.InvariantForm
import TauCeti.LinearAlgebra.RootSystem.InvariantForm.RootString
import TauCeti.LinearAlgebra.RootSystem.InvariantForm.Basic
import TauCeti.Algebra.Lie.Weights.Diagonalizable
import TauCeti.Algebra.Lie.Weights.Semisimple
import TauCeti.LinearAlgebra.RootSystem.Base.Basic
import TauCeti.LinearAlgebra.RootSystem.Weyl.Group
import TauCeti.LinearAlgebra.RootSystem.HomInvariance
import TauCeti.Algebra.Lie.Weights.Killing
import TauCeti.Algebra.Lie.Sl2.Spectrum
import TauCeti.Algebra.Lie.Sl2.CompleteReducibility
import TauCeti.Algebra.Lie.Sl2.Casimir.Basic
import TauCeti.Algebra.Lie.Sl2.Classification
import TauCeti.Algebra.Lie.Subalgebra.Top
import TauCeti.Algebra.Matrix.BaseChange
import TauCeti.Algebra.Lie.Weights.Basic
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
import TauCeti.Algebra.Lie.Submodule.Finrank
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
import TauCeti.LinearAlgebra.Eigenspace.Semisimple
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
import TauCeti.RingTheory.Nilpotent.Exp.Basic
import TauCeti.Topology.PathComponent
import TauCeti.LinearAlgebra.Finsupp.LinearCombination
import TauCeti.RingTheory.Idempotents.Connected.Spectrum
import TauCeti.RingTheory.TensorProduct.LiftEquiv
import TauCeti.Algebra.Coalgebra.BaseChange
import TauCeti.Algebra.Ring.Commutator
import TauCeti.Algebra.Ring.Commute
import TauCeti.Algebra.Algebra.Subalgebra.Lattice
import TauCeti.LinearAlgebra.TensorProduct.Tower
import TauCeti.Algebra.Lie.GeneralLinear.Finrank
import TauCeti.Algebra.Lie.GeneralLinear.Basic
import TauCeti.Algebra.Lie.Matrix.Single
import TauCeti.Algebra.Ring.Subgroup
import TauCeti.Data.Fin.Basic
import TauCeti.LinearAlgebra.Dimension.DirectSum
import TauCeti.GroupTheory.QuotientGroup.KerEquiv

/-!
# Chevalley constants of small reductive root data

Three checks of `RootPairing.Base.chevalleyConstants` and of its integral Lie algebra.

* A root-free datum gives the toral Lie algebra on the whole cocharacter lattice.
* The root datum of `SO₄` has type `A₁ × A₁`. Its coroots `±e₀ ± e₁` span a sublattice of index two
  in `ℤ²`. Root vectors of different components commute.
* For `GL₂`, the cocharacter `y = (1, 0)` has weight one on the root line of `α = e₀ - e₁`, although
  it is not in the span of the central cocharacter `(1, 1)` and the coroot `(1, -1)`.
-/

public section

open RootPairing RootPairing.ChevalleyLieAlgebra

namespace TauCeti.Examples.ChevalleyExistence

section RootFree

variable {ι X Y : Type*} [IsEmpty ι] [AddCommGroup X] [AddCommGroup Y] [Module.Finite ℤ Y]
  {P : RootPairing ι ℤ X Y} [P.IsReduced] (b : P.Base)

example : b.chevalleyConstants = .ofIsEmpty P := Subsingleton.elim _ _

example : IsLieAbelian (ChevalleyLieAlgebra b.chevalleyConstants) := inferInstance

/-- A root-free datum of rank one gives the toral Lie algebra of rank one. -/
theorem finrank_root_free_rank_one {P : RootPairing ι ℤ ℤ ℤ} [P.IsReduced] (b : P.Base) :
    Module.finrank ℤ (ChevalleyLieAlgebra b.chevalleyConstants) = 1 := by
  rw [← (cartanEquivOfIsEmpty b.chevalleyConstants).finrank_eq, Module.finrank_self]

end RootFree

section TypeAOneTimesAOne

open DynkinType _root_.Matrix

private instance : (typeDClassicalRootDatum 2).IsReduced :=
  isReduced_of_pairing_comm _ fun i j ↦ by
    rw [typeDClassicalRootDatum_pairing, typeDClassicalRootDatum_pairing, dotProduct_comm]

private abbrev subRoot : TypeDRoot 2 := typeDRootSub (i := 0) (j := 1) (by decide)

private abbrev addRoot : TypeDRoot 2 := typeDRootAdd (i := 0) (j := 1) (by decide)

/-- A root not orthogonal to a vector of coordinate sum zero has coordinate sum zero. -/
private theorem add_eq_zero_of_dotProduct_ne_zero {x : Fin 2 → ℤ} (y : TypeDRoot 2)
    (hx : x 0 + x 1 = 0) (h : x ⬝ᵥ y.val ≠ 0) : y.val 0 + y.val 1 = 0 := by
  obtain ⟨i, j, hij, hy⟩ := y.exists_eq_single_sub_or_add_or_neg_add
  rcases hy with hy | hy | hy <;> rw [hy] at h ⊢ <;> fin_cases i <;> fin_cases j <;>
    simp_all [dotProduct, Fin.sum_univ_two] <;> omega

private theorem add_eq_zero_of_reachable {x y : TypeDRoot 2}
    (h : (typeDClassicalRootDatum 2).nonorthogonalGraph.Reachable x y)
    (hx : x.val 0 + x.val 1 = 0) : y.val 0 + y.val 1 = 0 := by
  obtain ⟨w⟩ := h
  induction w with
  | nil => exact hx
  | @cons x y _ hadj _ ih =>
    refine ih (add_eq_zero_of_dotProduct_ne_zero y hx fun h0 ↦ ?_)
    refine ((nonorthogonalGraph_adj _).mp hadj).2 ⟨?_, ?_⟩
    · rw [typeDClassicalRootDatum_pairing, h0]
    · rw [typeDClassicalRootDatum_pairing, dotProduct_comm, h0]

private theorem componentOf_ne : (typeDClassicalRootDatum 2).componentOf subRoot ≠
    (typeDClassicalRootDatum 2).componentOf addRoot := fun h ↦ by
  have := add_eq_zero_of_reachable (SimpleGraph.ConnectedComponent.exact h) (by simp)
  simp at this

/-- Root vectors of the two components of type `A₁ × A₁` commute. -/
example : ⁅root (typeDClassicalBase le_rfl).chevalleyConstants subRoot,
    root (typeDClassicalBase le_rfl).chevalleyConstants addRoot⁆ = 0 :=
  root_lie_root_of_componentOf_ne _ componentOf_ne

/-- The cocharacter `(1, 0)` outside the coroot lattice acts on both components. -/
example (i : TypeDRoot 2) :
    ⁅cartan (typeDClassicalBase le_rfl).chevalleyConstants (Pi.single 0 1),
      root (typeDClassicalBase le_rfl).chevalleyConstants i⁆ =
      i.val 0 • root (typeDClassicalBase le_rfl).chevalleyConstants i := by
  simp

end TypeAOneTimesAOne

section GeneralLinearTwo

private noncomputable abbrev glTwoTable :=
  (GeneralLinear.diagonalRootBase.{0} 1).chevalleyConstants

private def positiveRoot : GeneralLinear.DiagonalRootIndex.{0} 2 :=
  ⟨(ULift.up 0, ULift.up 1), by decide⟩

private def firstCocharacter : ULift.{0} (Fin 2) → ℤ := fun i ↦ if i.down = 0 then 1 else 0

/-- The cocharacter `(1, 0)` has weight one on the positive root line of `GL₂`. -/
example : ⁅cartan glTwoTable firstCocharacter, root glTwoTable positiveRoot⁆ =
    root glTwoTable positiveRoot := by
  rw [cartan_lie_root]
  simp [GeneralLinear.diagonalRootDatum_toLinearMap, GeneralLinear.diagonalRootDatum_root,
    GeneralLinear.diagonalRoot_eq_coordinateRoot, SplitTorus.coordinateRoot_def,
    positiveRoot, firstCocharacter]

/-- The cocharacter `(1, 0)` is not an integral combination of the central cocharacter `(1, 1)`
and the coroot `(1, -1)`. -/
example : firstCocharacter ∉ Submodule.span ℤ
    {fun _ ↦ 1, (GeneralLinear.diagonalRootDatum.{0} 2).coroot positiveRoot} := by
  rw [Submodule.mem_span_pair]
  rintro ⟨a, b, h⟩
  have h0 := congrFun h (ULift.up 0)
  have h1 := congrFun h (ULift.up 1)
  simp [firstCocharacter, positiveRoot] at h0 h1
  omega

end GeneralLinearTwo

end TauCeti.Examples.ChevalleyExistence
