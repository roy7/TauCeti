/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Algebra.AlgebraicGroup.Symplectic.DiagonalTorus.Base
public import TauCeti.LinearAlgebra.RootSystem.Weyl.Kostant
public import TauCeti.LinearAlgebra.RootSystem.Weyl.Chamber
import Mathlib.Combinatorics.SimpleGraph.Init
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.MkOfDetNeZero
import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.C.Classical
import TauCeti.LinearAlgebra.RootSystem.Coxeter.Combinatorics
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.InverseTranspose
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unitary
import TauCeti.LinearAlgebra.RootSystem.Coxeter.Length
import TauCeti.LinearAlgebra.RootSystem.Weyl.Transport
import TauCeti.LinearAlgebra.RootSystem.BraidRelation
import TauCeti.LinearAlgebra.RootSystem.RankTwo
import TauCeti.LinearAlgebra.RootSystem.Classification
import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.NonSimplyLaced
import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.Assembly
import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.E7.Lattice
import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.E8.Lattice
import TauCeti.LinearAlgebra.Matrix.Dual.Basic
import TauCeti.LinearAlgebra.RootSystem.Weyl.Orbit.Basic
import TauCeti.LinearAlgebra.RootSystem.Inversions.DominantChamber
import TauCeti.LinearAlgebra.RootSystem.FundamentalDomain
import TauCeti.LinearAlgebra.RootSystem.Inversions.StrongExchange
import TauCeti.LinearAlgebra.RootSystem.Inversions.Exchange
import TauCeti.LinearAlgebra.Matrix.PosDef.Basic
import TauCeti.LinearAlgebra.RootSystem.HomInvariance
import TauCeti.Geometry.Convex.Cone.Face.Simplicial
import TauCeti.Geometry.Convex.Cone.Face.Finite
import TauCeti.GroupTheory.Coxeter.ExchangeCondition
import TauCeti.GroupTheory.Coxeter.Dihedral
import TauCeti.GroupTheory.Coxeter.StrongExchange
import TauCeti.GroupTheory.Coxeter.Length
import TauCeti.GroupTheory.Coxeter.Basic
import TauCeti.GroupTheory.Coxeter.Matrix
import TauCeti.LinearAlgebra.Reflection
import TauCeti.RingTheory.Polynomial.Chebyshev.Divisibility
import TauCeti.RingTheory.Polynomial.Chebyshev.Growth
import TauCeti.LinearAlgebra.SymplecticGroup
import TauCeti.Algebra.AlgebraicGroup.MultiplicativeType.Character.Basic
import TauCeti.Algebra.AlgebraicGroup.MultiplicativeType.CharacterLattice
import TauCeti.Algebra.AlgebraicGroup.Torus.CharacterLattice.Basic
import TauCeti.Algebra.AlgebraicGroup.CommHopfAlgCat.CharacterLattice.Continuous
import TauCeti.Algebra.HopfAlgebra.GroupLike.FiniteGeneration
import TauCeti.Algebra.BigOperators.ZPow
import TauCeti.Algebra.GroupWithZero.Units.Basic
import TauCeti.Algebra.AlgebraicGroup.ConstantForm.BaseChange
import TauCeti.LinearAlgebra.Matrix.IdealEntries
import TauCeti.AlgebraicGeometry.AffineGroupScheme.BaseChange.Coordinate
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Order
import TauCeti.Algebra.Bialgebra.GroupLike.Evaluation
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.FromMatrix
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.FiniteType
import TauCeti.AlgebraicGeometry.AffineGroupScheme.ClosedImmersion
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Dual
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Regular
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Product
import TauCeti.RingTheory.Flat.Projective
import TauCeti.CategoryTheory.Monoidal.Grp.Basic
import TauCeti.CategoryTheory.Monoidal.Mon
import TauCeti.CategoryTheory.Monoidal.Grp.OfMap
import TauCeti.LinearAlgebra.SymmetricAlgebra.Reduced
import TauCeti.LinearAlgebra.SymmetricAlgebra.Smooth
import TauCeti.Algebra.HopfAlgebra.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.TargetLocal
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Basic
import TauCeti.CategoryTheory.MorphismProperty.Composition
import TauCeti.CategoryTheory.Endomorphism.Power.Basic
import TauCeti.RingTheory.Flat.Localization
import TauCeti.CategoryTheory.Monoidal.Functor
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Corestrict
import TauCeti.Algebra.Coalgebra.Comodule.PointAction
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Finite
import TauCeti.LinearAlgebra.Eigenspace.DiagonalBasis
import TauCeti.LinearAlgebra.Basis.Diagonal
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Map
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.LinearAlgebra.Matrix.Nonsingular.Inverse
import TauCeti.Algebra.AlgebraicGroup.Product
import TauCeti.Algebra.Polynomial.Laurent.Augmentation
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Point.Action
import TauCeti.RingTheory.TensorProduct.AlgEquiv
import TauCeti.Algebra.Group.Subgroup.FiniteRange
import TauCeti.Algebra.Coalgebra.Subcomodule.Corestrict
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Comul
import TauCeti.Algebra.Coalgebra.Comodule.EvalBaseChange
import TauCeti.Algebra.Coalgebra.Subcomodule.Projection
import TauCeti.Algebra.Coalgebra.Subcomodule.Transport
import TauCeti.Algebra.Coalgebra.Subcomodule.Finite
import TauCeti.Algebra.Coalgebra.Comodule.OfInjective
import TauCeti.Algebra.Module.LocalizedModule.BaseChange
import TauCeti.RingTheory.TensorProduct.IsBaseChange
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Naturality
import TauCeti.RingTheory.Idempotents.Connected.Spectrum
import TauCeti.Algebra.MvPolynomial.Lift
import TauCeti.Topology.Algebra.MvPolynomial.Aeval
import TauCeti.Data.Matrix.Basis
import TauCeti.LinearAlgebra.Basis.Basic
import TauCeti.Algebra.Coalgebra.Convolution
import TauCeti.RingTheory.TensorProduct.LiftEquiv
import TauCeti.Algebra.Coalgebra.BaseChange
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.LinearAlgebra.Matrix.ConjTranspose
import TauCeti.Data.Fin.Basic
import TauCeti.Algebra.Group.Subgroup.Map

/-!
# The Levi dominant cone of the Siegel parabolic of `Sp₄`

Write a character of the diagonal torus of `Sp₄` as `a e₀ + b e₁`, with the base of the simple
roots `α₁ = e₀ - e₁` and `α₂ = 2 e₁` (`TauCeti.Symplectic.diagonalRootBase 2`), and let `s₁`, `s₂`
be their reflections. The Siegel parabolic has Levi subgroup `GL₂`, with the simple root `α₁`, and
its cone of weights dominant for `GL₂` is the half-space `a ≥ b`. The chambers of `1`, `s₂`,
`s₂ s₁` and `s₂ s₁ s₂` are

```text
C₀ = {a ≥ b ≥ 0},  C₁ = {a ≥ -b ≥ 0},  C₂ = {-b ≥ a ≥ 0},  C₃ = {-b ≥ -a ≥ 0},
```

and they cover exactly the half-space `a ≥ b`.

## Main results

* `TauCeti.Symplectic.weylChamber_diagonalRootBase_two`: the chambers `C₀`, `C₁`, `C₂`, `C₃`.
* `TauCeti.Symplectic.leviDominantChamber_diagonalRootBase_two`: the half-space `a ≥ b`.
* `TauCeti.Symplectic.union_weylChamber_diagonalRootBase_two`: the four chambers cover it.

## References

* G. Boxer and V. Pilloni, *Higher Hida theory for Siegel modular forms*, §1.3.3.
* F. Calegari and D. Geraghty, *Minimal modularity lifting for nonregular symplectic
  representations*, proof of Theorem 5.5, pp. 28–29: the four chambers `C₀`, `C₁`, `C₂`, `C₃`.
-/

public section

namespace TauCeti.Symplectic

open GLSymplecticFin RootPairing

universe u

/-! ### Coordinates on the characters of `Sp₄` -/

/-- The coroot of `α₁ = e₀ - e₁` pairs `a e₀ + b e₁` to `a - b`. -/
private theorem coroot'_zero (x : ULift.{u} (Fin 2) →₀ ℤ) :
    (diagonalRootDatum.{u} 2).coroot' (diagonalSimpleRootIndex 2 0) x =
      x (ULift.up 0) - x (ULift.up 1) := by
  simp [diagonalSimpleRootIndex_of_lt (0 : Fin 2) (by decide),
    diagonalRootDatum_coroot_difference, SplitTorus.dotPairing_apply, Finsupp.sum_fintype,
    Pi.single_apply, mul_sub, Finset.sum_sub_distrib]

/-- The coroot of `α₂ = 2 e₁` pairs `a e₀ + b e₁` to `b`. -/
private theorem coroot'_one (x : ULift.{u} (Fin 2) →₀ ℤ) :
    (diagonalRootDatum.{u} 2).coroot' (diagonalSimpleRootIndex 2 1) x = x (ULift.up 1) := by
  simp [diagonalSimpleRootIndex_of_not_lt (1 : Fin 2) (by decide),
    diagonalRootDatum_coroot_positiveLong, SplitTorus.dotPairing_apply, Finsupp.sum_fintype,
    Pi.single_apply]

/-- The dominant chamber of `Sp₄` is `a ≥ b ≥ 0`. -/
private theorem mem_dominantChamber_iff (x : ULift.{u} (Fin 2) →₀ ℤ) :
    x ∈ dominantChamber (diagonalRootDatum.{u} 2) (diagonalRootBase 2) ↔
      x (ULift.up 1) ≤ x (ULift.up 0) ∧ 0 ≤ x (ULift.up 1) := by
  rw [mem_dominantChamber, ← sub_nonneg, ← coroot'_zero, ← coroot'_one]
  refine ⟨fun h ↦ ⟨h _ ((mem_diagonalRootBase_support _).mpr ⟨0, rfl⟩),
    h _ ((mem_diagonalRootBase_support _).mpr ⟨1, rfl⟩)⟩, fun h i hi ↦ ?_⟩
  obtain ⟨k, rfl⟩ := (mem_diagonalRootBase_support _).mp hi
  fin_cases k
  exacts [h.1, h.2]

/-! ### The chambers covering the Levi dominant cone -/

/-- **The chambers of `1`, `s₂`, `s₂ s₁` and `s₂ s₁ s₂` in `Sp₄`.** Writing a
character as `a e₀ + b e₁`, the chambers of `1`, `s₂`, `s₂ s₁` and `s₂ s₁ s₂` are
`C₀ = {a ≥ b ≥ 0}`, `C₁ = {a ≥ -b ≥ 0}`, `C₂ = {-b ≥ a ≥ 0}` and `C₃ = {-b ≥ -a ≥ 0}`, where
`s₁` and `s₂` are the reflections in `α₁ = e₀ - e₁` and `α₂ = 2 e₁`. -/
theorem weylChamber_diagonalRootBase_two :
    weylChamber (diagonalRootDatum.{u} 2) (diagonalRootBase 2) 1 =
        {x | x (ULift.up 1) ≤ x (ULift.up 0) ∧ 0 ≤ x (ULift.up 1)} ∧
      weylChamber (diagonalRootDatum.{u} 2) (diagonalRootBase 2)
          (weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 1)) =
        {x | -x (ULift.up 1) ≤ x (ULift.up 0) ∧ 0 ≤ -x (ULift.up 1)} ∧
      weylChamber (diagonalRootDatum.{u} 2) (diagonalRootBase 2)
          (weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 1) *
            weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 0)) =
        {x | x (ULift.up 0) ≤ -x (ULift.up 1) ∧ 0 ≤ x (ULift.up 0)} ∧
      weylChamber (diagonalRootDatum.{u} 2) (diagonalRootBase 2)
          (weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 1) *
            weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 0) *
            weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 1)) =
        {x | -x (ULift.up 0) ≤ -x (ULift.up 1) ∧ 0 ≤ -x (ULift.up 0)} := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext x <;>
    simp only [mem_weylChamber, Set.mem_ofPred_eq, inv_one, one_smul, mul_inv_rev,
      weylGroup.ofIdx_inv_eq, mul_smul, mem_dominantChamber_iff, weylGroup.ofIdx_smul,
      Equiv.reflection_smul, diagonalSimpleRootIndex_of_lt (0 : Fin 2) (by decide),
      diagonalSimpleRootIndex_of_not_lt (1 : Fin 2) (by decide),
      diagonalRootDatum_reflection_difference_apply,
      diagonalRootDatum_reflection_positiveLong_apply] <;>
    simp

/-- **The Levi dominant cone of the Siegel parabolic of `Sp₄`**, whose Levi subgroup `GL₂` has the
simple root `α₁ = e₀ - e₁`, is the half-space `a ≥ b`. -/
theorem leviDominantChamber_diagonalRootBase_two :
    leviDominantChamber (diagonalRootDatum.{u} 2) (diagonalRootBase 2)
        {i | (i : RootSubgroupIndex 2) = diagonalSimpleRootIndex 2 0} =
      {x | x (ULift.up 1) ≤ x (ULift.up 0)} := by
  ext x
  rw [mem_leviDominantChamber, Set.mem_ofPred_eq, ← sub_nonneg, ← coroot'_zero]
  refine ⟨fun h ↦ h ⟨_, (mem_diagonalRootBase_support _).mpr ⟨0, rfl⟩⟩ rfl, ?_⟩
  rintro h ⟨i, hi⟩ (rfl : i = _)
  exact h

/-- **Four chambers cover the Levi dominant cone of the Siegel parabolic of `Sp₄`**: the
chambers `C₀ = {a ≥ b ≥ 0}`, `C₁ = {a ≥ -b ≥ 0}`, `C₂ = {-b ≥ a ≥ 0}` and `C₃ = {-b ≥ -a ≥ 0}`
of `1`, `s₂`, `s₂ s₁` and `s₂ s₁ s₂` cover exactly the half-space `a ≥ b`. -/
theorem union_weylChamber_diagonalRootBase_two :
    weylChamber (diagonalRootDatum.{u} 2) (diagonalRootBase 2) 1 ∪
        weylChamber (diagonalRootDatum.{u} 2) (diagonalRootBase 2)
          (weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 1)) ∪
        weylChamber (diagonalRootDatum.{u} 2) (diagonalRootBase 2)
          (weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 1) *
            weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 0)) ∪
        weylChamber (diagonalRootDatum.{u} 2) (diagonalRootBase 2)
          (weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 1) *
            weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 0) *
            weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 1)) =
      leviDominantChamber (diagonalRootDatum.{u} 2) (diagonalRootBase 2)
        {i | (i : RootSubgroupIndex 2) = diagonalSimpleRootIndex 2 0} := by
  obtain ⟨h₀, h₁, h₂, h₃⟩ := weylChamber_diagonalRootBase_two.{u}
  rw [h₀, h₁, h₂, h₃, leviDominantChamber_diagonalRootBase_two]
  ext x
  simp only [Set.mem_union, Set.mem_ofPred_eq]
  omega

end TauCeti.Symplectic
