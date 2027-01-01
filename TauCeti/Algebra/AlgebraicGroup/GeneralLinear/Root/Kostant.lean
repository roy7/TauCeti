/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Algebra.AlgebraicGroup.GeneralLinear.Root.Base
public import TauCeti.LinearAlgebra.RootSystem.Weyl.TypeA.Kostant
import TauCeti.LinearAlgebra.RootSystem.Weyl.Kostant
public import TauCeti.LinearAlgebra.RootSystem.Weyl.TypeA.Presentation
public import TauCeti.LinearAlgebra.RootSystem.Weyl.Chamber
import TauCeti.LinearAlgebra.RootSystem.FundamentalDomain
import TauCeti.GroupTheory.Perm.Parabolic
import TauCeti.GroupTheory.Coxeter.Restriction
import TauCeti.LinearAlgebra.RootSystem.Coxeter.Combinatorics
import TauCeti.GroupTheory.Perm.SwapFactors
import TauCeti.LinearAlgebra.RootSystem.Coxeter.Length
import TauCeti.LinearAlgebra.RootSystem.Weyl.Transport
import TauCeti.GroupTheory.Coxeter.Geometric.Basic
import TauCeti.LinearAlgebra.RootSystem.Coxeter.DynkinType
import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
import TauCeti.LinearAlgebra.RootSystem.BraidRelation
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
import TauCeti.LinearAlgebra.RootSystem.Inversions.StrongExchange
import TauCeti.LinearAlgebra.RootSystem.Inversions.Exchange
import TauCeti.LinearAlgebra.Matrix.PosDef.Basic
import TauCeti.LinearAlgebra.RootSystem.Reduced
import TauCeti.LinearAlgebra.RootSystem.HomInvariance
import TauCeti.Geometry.Convex.Cone.Face.Simplicial
import TauCeti.Geometry.Convex.Cone.Face.Finite
import TauCeti.GroupTheory.Coxeter.ExchangeCondition
import TauCeti.GroupTheory.Coxeter.Dihedral
import TauCeti.GroupTheory.Coxeter.StrongExchange
import TauCeti.LinearAlgebra.Reflection
import TauCeti.RingTheory.Polynomial.Chebyshev.Divisibility
import TauCeti.RingTheory.Polynomial.Chebyshev.Growth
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
import TauCeti.GroupTheory.Perm.Inversion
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
import TauCeti.LinearAlgebra.Matrix.Triangular
import TauCeti.Algebra.BigOperators.Finset.Pairs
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
import TauCeti.Topology.PathComponent
import TauCeti.RingTheory.Idempotents.Connected.Spectrum
import TauCeti.RingTheory.TensorProduct.LiftEquiv
import TauCeti.Algebra.Coalgebra.BaseChange
import TauCeti.LinearAlgebra.TensorProduct.Tower
import TauCeti.Algebra.Ring.Subgroup
import TauCeti.Data.Int.Cast.Basic
import TauCeti.GroupTheory.QuotientGroup.KerEquiv

/-!
# Kostant's representatives of `GL_(n+1)`

The diagonal root datum of `GL_(n+1)` with the base of the simple roots `e_k - e_(k+1)`
(`TauCeti.GeneralLinear.diagonalRootBase`) has Cartan matrix `CartanMatrix.A n` in the labelling
`TauCeti.GeneralLinear.diagonalSupportEquiv`, so the type `A` results of
`TauCeti.LinearAlgebra.RootSystem.Weyl.TypeA.Kostant` apply to it.

* For `p ≤ n + 1` and the Levi subgroup `M = GL_p × GL_(n+1-p)`, whose simple roots are the
  `e_k - e_(k+1)` with `k + 1 ≠ p`, Kostant's representatives `^MW` are the shuffles, the `w` with
  `w⁻¹` increasing on the first `p` coordinates and on the last `n + 1 - p`. There are
  `(n + 1).choose p` of them, of lengths exactly `0, 1, …, p (n + 1 - p)`. The shuffle criterion
  and the lengths hold for the simple roots with `k + 1 ≠ p` for every `p`.
* For `GL₃` and `M = GL₂ × GL₁`, whose Weyl group is generated by the reflection `s₁` in
  `α₁ = e₀ - e₁`, they are `1`, `s₂` and `s₂ s₁`, for `s₂` the reflection in `α₂ = e₁ - e₂`. The
  fundamental weight `ϖ₁ = e₀` shows that `s₁` fails Kostant's cone criterion, and lies on the wall
  shared by the chambers `C` and `s₂ C`, which cover, with `s₂ s₁ C`, the half-space
  `⟨λ, α₁^∨⟩ ≥ 0`.
* For `GL₂` and `M = T`, both Weyl group elements are representatives and pass the cone criterion,
  although the reflection `s` sends the positive root, which lies in the unipotent radical, to a
  negative root.

## Main results

* `TauCeti.GeneralLinear.isMinimalCosetRep_inv_diagonalRootBase_iff_strictMonoOn`: Kostant's
  representatives are the shuffles.
* `TauCeti.GeneralLinear.natCard_isMinimalCosetRep_inv_diagonalRootBase`: for `p ≤ n + 1`, there
  are `(n + 1).choose p` representatives.
* `TauCeti.GeneralLinear.image_length_setOf_isMinimalCosetRep_inv_diagonalRootBase`: their lengths
  are `0, 1, …, p (n + 1 - p)`.
* `TauCeti.GeneralLinear.setOf_isMinimalCosetRep_inv_diagonalRootBase_two`: for `GL₃`,
  `^MW = {1, s₂, s₂ s₁}`.
* `TauCeti.GeneralLinear.weylGroup_ofIdx_smul_single_zero`: `ϖ₁` shows that `s₁` fails the cone
  criterion.
* `TauCeti.GeneralLinear.leviDominantChamber_diagonalRootBase_two`: for `GL₃`,
  `X^{+,M} = C ∪ s₂ C ∪ s₂ s₁ C`.
* `TauCeti.GeneralLinear.isMinimalCosetRep_inv_empty_ofIdx_diagonalSimpleRootIndex_one`: for `GL₂`
  and `M = T`, the reflection is a representative.

## References

* G. Boxer and V. Pilloni, *Higher Hida theory for Siegel modular forms*, Definition 1.3.1,
  §1.3.3 and §3.1.
-/

public section

namespace TauCeti.GeneralLinear

open RootPairing

universe u

/-! ### The Levi subgroup `GL_p × GL_(n+1-p)` -/

section TwoBlocks

variable (n : ℕ) {p : ℕ}

/-- **Kostant's representatives of `GL_(n+1)` for the Levi subgroup `GL_p × GL_(n+1-p)` are the
shuffles**: for the simple roots `e_k - e_(k+1)` with `k + 1 ≠ p`, `w` is one exactly when the
permutation of `w⁻¹` is increasing on the coordinates below `p` and on the others. For
`p ≤ n + 1` these are the first `p` coordinates and the last `n + 1 - p`. -/
theorem isMinimalCosetRep_inv_diagonalRootBase_iff_strictMonoOn
    {w : (diagonalRootDatum.{u} (n + 1)).weylGroup} :
    (weylCoxeterSystem _ (diagonalRootBase.{u} n)).IsMinimalCosetRep
        {i | (diagonalSupportEquiv n i : ℕ) + 1 ≠ p} w⁻¹ ↔
      StrictMonoOn ⇑((diagonalRootDatum.{u} (n + 1)).typeAWeylGroupEquiv (diagonalRootBase n)
          (diagonalSupportEquiv n) (cartanMatrix_diagonalRootBase n) w)⁻¹ {a | (a : ℕ) < p} ∧
        StrictMonoOn ⇑((diagonalRootDatum.{u} (n + 1)).typeAWeylGroupEquiv (diagonalRootBase n)
          (diagonalSupportEquiv n) (cartanMatrix_diagonalRootBase n) w)⁻¹ {a | p ≤ (a : ℕ)} :=
  isMinimalCosetRep_inv_iff_strictMonoOn _ _ _ _

/-- **For `p ≤ n + 1` there are `(n + 1).choose p` Kostant representatives of `GL_(n+1)` for the
Levi subgroup `GL_p × GL_(n+1-p)`**, whose simple roots are the `e_k - e_(k+1)` with
`k + 1 ≠ p`. -/
theorem natCard_isMinimalCosetRep_inv_diagonalRootBase (hp : p ≤ n + 1) :
    Nat.card {w : (diagonalRootDatum.{u} (n + 1)).weylGroup //
      (weylCoxeterSystem _ (diagonalRootBase.{u} n)).IsMinimalCosetRep
        {i | (diagonalSupportEquiv n i : ℕ) + 1 ≠ p} w⁻¹} = (n + 1).choose p :=
  natCard_isMinimalCosetRep_inv_typeA _ _ _ (cartanMatrix_diagonalRootBase n) hp

variable (p) in
/-- **Kostant's representatives of `GL_(n+1)` for the simple roots `e_k - e_(k+1)` with `k + 1 ≠ p`
have the lengths `0, 1, …, p (n + 1 - p)`**, for every `p`. For `p ≤ n + 1` these are the
representatives for the Levi subgroup `GL_p × GL_(n+1-p)`, and the top length `p (n + 1 - p)` is
the dimension of the Grassmannian of `p`-planes in `n + 1` dimensions. -/
theorem image_length_setOf_isMinimalCosetRep_inv_diagonalRootBase :
    (weylCoxeterSystem _ (diagonalRootBase.{u} n)).length ''
        {w | (weylCoxeterSystem _ (diagonalRootBase.{u} n)).IsMinimalCosetRep
          {i | (diagonalSupportEquiv n i : ℕ) + 1 ≠ p} w⁻¹} =
      Set.Iic (p * (n + 1 - p)) :=
  image_length_setOf_isMinimalCosetRep_inv_typeA _ _ _ (cartanMatrix_diagonalRootBase n) p

end TwoBlocks

/-! ### `GL₃` and the Levi subgroup `GL₂ × GL₁` -/

section Three

/-- The fundamental weight `ϖ₁ = e₀` of `GL₃` pairs to `1` with the coroot of `α₁ = e₀ - e₁`. -/
private theorem coroot'_zero_single_zero :
    (diagonalRootDatum.{u} 3).coroot' (diagonalSimpleRootIndex 2 0)
      (Finsupp.single (ULift.up 0) 1) = 1 := by
  simp

/-- The fundamental weight `ϖ₁ = e₀` of `GL₃` pairs to `0` with the coroot of `α₂ = e₁ - e₂`. -/
private theorem coroot'_one_single_zero :
    (diagonalRootDatum.{u} 3).coroot' (diagonalSimpleRootIndex 2 1)
      (Finsupp.single (ULift.up 0) 1) = 0 := by
  simp

/-- The fundamental weight `ϖ₁ = e₀` of `GL₃` is dominant. -/
private theorem single_zero_mem_dominantChamber :
    Finsupp.single (ULift.up 0) 1 ∈ dominantChamber _ (diagonalRootBase.{u} 2) := by
  refine (mem_dominantChamber _ _ _).mpr fun i hi ↦ ?_
  obtain ⟨k, rfl⟩ := (mem_diagonalRootBase_support 2 i).mp hi
  fin_cases k
  · exact coroot'_zero_single_zero.ge.trans' zero_le_one
  · exact coroot'_one_single_zero.ge

/-- **Kostant's representatives of `GL₃` for `GL₂ × GL₁`**, whose Weyl group is generated by the
reflection `s₁` in `α₁ = e₀ - e₁`, are `1`, `s₂` and `s₂ s₁`, where `s₂` is the reflection in
`α₂ = e₁ - e₂`. -/
theorem setOf_isMinimalCosetRep_inv_diagonalRootBase_two :
    {w : (diagonalRootDatum.{u} 3).weylGroup |
        (weylCoxeterSystem _ (diagonalRootBase.{u} 2)).IsMinimalCosetRep
          {(diagonalSupportEquiv 2).symm 0} w⁻¹} =
      {1, weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 1),
        weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 1) *
          weylGroup.ofIdx _ (diagonalSimpleRootIndex 2 0)} := by
  simpa only [coe_diagonalSupportEquiv_symm] using
    setOf_isMinimalCosetRep_inv_typeATwo _ _ _ (cartanMatrix_diagonalRootBase 2)

/-- **The fundamental weight `ϖ₁ = e₀` shows that `s₁` fails Kostant's cone criterion** for
`GL₃` and `GL₂ × GL₁`: `s₁ ϖ₁ = ϖ₁ - α₁` lies in the chamber `s₁ C` and has
`⟨s₁ ϖ₁, α₁^∨⟩ = -1`, so `s₁ C` leaves the half-space `⟨λ, α₁^∨⟩ ≥ 0`. -/
theorem weylGroup_ofIdx_smul_single_zero :
    weylGroup.ofIdx (diagonalRootDatum.{u} 3) (diagonalSimpleRootIndex 2 0) •
        Finsupp.single (ULift.up 0) 1 =
      Finsupp.single (ULift.up 0) 1 -
        (diagonalRootDatum.{u} 3).root (diagonalSimpleRootIndex 2 0) ∧
    (diagonalRootDatum.{u} 3).coroot' (diagonalSimpleRootIndex 2 0)
        (weylGroup.ofIdx (diagonalRootDatum.{u} 3) (diagonalSimpleRootIndex 2 0) •
          Finsupp.single (ULift.up 0) 1) = -1 ∧
    ¬ weylChamber (diagonalRootDatum.{u} 3) (diagonalRootBase 2)
        (weylGroup.ofIdx (diagonalRootDatum.{u} 3) (diagonalSimpleRootIndex 2 0)) ⊆
      leviDominantChamber (diagonalRootDatum.{u} 3) (diagonalRootBase 2)
        {(diagonalSupportEquiv 2).symm 0} := by
  obtain ⟨-, -, h₁, h₂, -, h₃⟩ := kostantCriterion_ofIdx_self
    (j := (diagonalSupportEquiv 2).symm 0) single_zero_mem_dominantChamber
    (by rw [coe_diagonalSupportEquiv_symm, coroot'_zero_single_zero])
  simp only [coe_diagonalSupportEquiv_symm] at h₁ h₂ h₃
  exact ⟨h₁, h₂, h₃⟩

/-- **The Levi dominant cone of `GL₃` for `GL₂ × GL₁`**: the half-space `⟨λ, α₁^∨⟩ ≥ 0` is the
union of the closed chambers `C`, `s₂ C` and `s₂ s₁ C`. -/
theorem leviDominantChamber_diagonalRootBase_two :
    leviDominantChamber (diagonalRootDatum.{u} 3) (diagonalRootBase 2)
        {(diagonalSupportEquiv 2).symm 0} =
      dominantChamber (diagonalRootDatum.{u} 3) (diagonalRootBase 2) ∪
        weylChamber (diagonalRootDatum.{u} 3) (diagonalRootBase 2)
          (weylGroup.ofIdx (diagonalRootDatum.{u} 3) (diagonalSimpleRootIndex 2 1)) ∪
        weylChamber (diagonalRootDatum.{u} 3) (diagonalRootBase 2)
          (weylGroup.ofIdx (diagonalRootDatum.{u} 3) (diagonalSimpleRootIndex 2 1) *
            weylGroup.ofIdx (diagonalRootDatum.{u} 3) (diagonalSimpleRootIndex 2 0)) := by
  simpa only [coe_diagonalSupportEquiv_symm] using
    leviDominantChamber_typeATwo _ _ _ (cartanMatrix_diagonalRootBase 2)

/-- **The cones `C` and `s₂ C` of `GL₃` overlap on their wall**: the fundamental weight
`ϖ₁ = e₀`, on the wall `⟨λ, α₂^∨⟩ = 0`, is fixed by `s₂` and lies in both. -/
theorem single_zero_mem_dominantChamber_inter_weylChamber :
    weylGroup.ofIdx (diagonalRootDatum.{u} 3) (diagonalSimpleRootIndex 2 1) •
        (Finsupp.single (ULift.up 0) 1 : ULift.{u} (Fin 3) →₀ ℤ) =
      Finsupp.single (ULift.up 0) 1 ∧
    (Finsupp.single (ULift.up 0) 1 : ULift.{u} (Fin 3) →₀ ℤ) ∈
      dominantChamber (diagonalRootDatum.{u} 3) (diagonalRootBase 2) ∩
        weylChamber (diagonalRootDatum.{u} 3) (diagonalRootBase 2)
          (weylGroup.ofIdx (diagonalRootDatum.{u} 3) (diagonalSimpleRootIndex 2 1)) := by
  have hfix : weylGroup.ofIdx (diagonalRootDatum.{u} 3) (diagonalSimpleRootIndex 2 1) •
      (Finsupp.single (ULift.up 0) 1 : ULift.{u} (Fin 3) →₀ ℤ) = Finsupp.single (ULift.up 0) 1 :=
    ofIdx_smul_eq_self_of_coroot'_eq_zero coroot'_one_single_zero
  refine ⟨hfix, single_zero_mem_dominantChamber, ?_⟩
  rw [mem_weylChamber, weylGroup.ofIdx_inv_eq, hfix]
  exact single_zero_mem_dominantChamber

end Three

/-! ### `GL₂` and the torus -/

/-- **For `GL₂` and `M = T` the reflection `s` is one of Kostant's representatives** and passes
Kostant's cone criterion, although `s⁻¹` sends the positive root `e₀ - e₁`, a root of the unipotent
radical, to a negative root: Kostant's representatives are tested on the roots of the Levi
subgroup, of which there are none. -/
theorem isMinimalCosetRep_inv_empty_ofIdx_diagonalSimpleRootIndex_one :
    (weylCoxeterSystem _ (diagonalRootBase.{u} 1)).IsMinimalCosetRep ∅
        (weylGroup.ofIdx (diagonalRootDatum.{u} 2) (diagonalSimpleRootIndex 1 0))⁻¹ ∧
      weylChamber (diagonalRootDatum.{u} 2) (diagonalRootBase 1)
          (weylGroup.ofIdx (diagonalRootDatum.{u} 2) (diagonalSimpleRootIndex 1 0)) ⊆
        leviDominantChamber (diagonalRootDatum.{u} 2) (diagonalRootBase 1) ∅ ∧
      ¬ (diagonalRootBase.{u} 1).IsPos ((diagonalRootDatum.{u} 2).weylGroupToPerm
        (weylGroup.ofIdx (diagonalRootDatum.{u} 2) (diagonalSimpleRootIndex 1 0))⁻¹
          (diagonalSimpleRootIndex 1 0)) := by
  refine ⟨CoxeterSystem.isMinimalCosetRep_empty _ _, by simp, ?_⟩
  rw [weylGroup.ofIdx_inv_eq, weylGroupToPerm_ofIdx_apply, diagonalRootBase_isPos_iff]
  simp [diagonalRootDatum_reflectionPerm]

end TauCeti.GeneralLinear
