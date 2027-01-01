/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.NumberTheory.ClassFieldTheory.Brauer.CentralSimple.Invariant
public import TauCeti.NumberTheory.LocalField.SlopeAlgebra.Basic
import TauCeti.NumberTheory.ClassFieldTheory.Brauer.CentralSimple.Classification
import TauCeti.NumberTheory.ClassFieldTheory.Brauer.CentralSimple.Cyclic
public import TauCeti.NumberTheory.ClassFieldTheory.Brauer.CentralSimple.Basic
public import TauCeti.NumberTheory.ClassFieldTheory.Brauer.Invariant
public import TauCeti.Algebra.BrauerGroup.BaseChange
import TauCeti.NumberTheory.ClassFieldTheory.Brauer.CentralSimple.BaseChange
import TauCeti.Algebra.CrossedProduct.BaseChange.Naturality
import TauCeti.Algebra.CrossedProduct.BaseChange.Algebra
import TauCeti.Algebra.CrossedProduct.BaseChange.Restriction
import TauCeti.Algebra.CrossedProduct.BaseChange.Inflation
import TauCeti.FieldTheory.Galois.AbsoluteGaloisGroup.Subextension
import TauCeti.Algebra.CrossedProduct.GaloisCocycle.Refinement
import TauCeti.FieldTheory.GaloisCohomology.MuTwo.Transfer
import TauCeti.FieldTheory.Galois.AbsoluteGaloisGroup.ConjugateSubgroups
import TauCeti.RepresentationTheory.Homological.ContCohomology.Cup.Comparison
import TauCeti.RepresentationTheory.Homological.ContCohomology.Cup.Functoriality
import TauCeti.RepresentationTheory.Homological.ContCohomology.Cup.Graded.Comm
import TauCeti.RepresentationTheory.Homological.ContCohomology.ProjectionFormula
import TauCeti.RepresentationTheory.Homological.ContCohomology.Corestriction.Normal
import TauCeti.RepresentationTheory.Homological.ContCohomology.Coinduced.Transitivity
import TauCeti.RepresentationTheory.Homological.ContCohomology.DimensionShifting.Basic
import TauCeti.RepresentationTheory.Homological.ContCohomology.Coinduced.Acyclic
import TauCeti.RepresentationTheory.Homological.ContCohomology.Coinduced.FiniteIndex
import TauCeti.RepresentationTheory.Homological.ContCohomology.Corestriction.Trace.DegreeOne
import TauCeti.RepresentationTheory.Homological.ContCohomology.Corestriction.Trace.DegreeTwo
import TauCeti.RepresentationTheory.Homological.ContCohomology.Corestriction.Trace.Basic
import TauCeti.FieldTheory.GaloisCohomology.EmbeddingIndependence
import TauCeti.NumberTheory.LocalField.Norm.Unramified.Basic
import TauCeti.NumberTheory.LocalField.Norm.Basic
import TauCeti.NumberTheory.LocalField.UnitFiltration.GaloisAction
import TauCeti.Algebra.CrossedProduct.Opposite
import TauCeti.Algebra.CrossedProduct.Congr
import TauCeti.Algebra.CrossedProduct.RingCongr
import TauCeti.RepresentationTheory.Homological.ContCohomology.InnerConjugation
import TauCeti.RepresentationTheory.Homological.ContCohomology.Torsion
import TauCeti.RepresentationTheory.Continuous.Coinduced
import TauCeti.FieldTheory.SquareClassGroup.Multiplicative
import TauCeti.Algebra.CentralSimple.MaximalSubfield.Separable
import TauCeti.Algebra.CentralSimple.Subfield
import TauCeti.Algebra.CentralSimple.Opposite
import TauCeti.Algebra.CentralSimple.BaseChange
import TauCeti.FieldTheory.GaloisCohomology.Norm.Basic
import TauCeti.Algebra.Module.ZMod.SMulCommClass
import TauCeti.RepresentationTheory.Homological.ContCohomology.GroupCohomologyIso.Basic
import TauCeti.RepresentationTheory.Homological.TateCohomology.Periodic
import TauCeti.RepresentationTheory.Coinvariants.Torsion
import TauCeti.FieldTheory.Galois.AbsoluteGaloisGroup.Norm
import TauCeti.FieldTheory.Galois.Quotient
import TauCeti.RepresentationTheory.Homological.ContCohomology.ConnectingMapComparison
import TauCeti.Algebra.Category.ModuleCat.Topology.Zero
import TauCeti.RepresentationTheory.Homological.ContCohomology.DeltaNaturality
import TauCeti.RepresentationTheory.Homological.ContCohomology.LongExact
import TauCeti.FieldTheory.GaloisCohomology.Hilbert90
import TauCeti.Algebra.Module.ZMod.Extend
import TauCeti.Algebra.Exact.Hom
import TauCeti.RepresentationTheory.Homological.ContCohomology.FiniteQuotient.DegreeTwoDescent
import TauCeti.RepresentationTheory.Homological.ContCohomology.H1.Pi
import TauCeti.RepresentationTheory.Homological.ContCohomology.Transgression
import TauCeti.Algebra.Category.ModuleCat.Topology.Iso
import TauCeti.Topology.CompactOpen
import TauCeti.RepresentationTheory.Continuous.TopRep.EqToHom
import TauCeti.Topology.Algebra.GroupAction.Discrete
import TauCeti.FieldTheory.IntermediateField.Algebraic
import TauCeti.FieldTheory.IntermediateField.Lift
import TauCeti.NumberTheory.LocalField.UnitFiltration.Graded
import TauCeti.NumberTheory.LocalField.AlgebraicExtension.IntermediateField
import TauCeti.NumberTheory.LocalField.Frobenius.Basic
import TauCeti.NumberTheory.RamificationInertia.Galois
import TauCeti.NumberTheory.NumberField.AutomorphismAction
import TauCeti.RingTheory.Ideal.Inertia
import TauCeti.Algebra.Group.Subgroup.FiniteFiltration
import TauCeti.Algebra.Ring.Action.End
import TauCeti.RingTheory.LocalRing.Pointwise
import TauCeti.NumberTheory.LocalField.Teichmuller
import TauCeti.RingTheory.Valuation.ValuativeRel.Action
import TauCeti.RingTheory.RootsOfUnity.Henselian
import TauCeti.RingTheory.RootsOfUnity.IntegrallyClosed
import TauCeti.GroupTheory.Torsion.Map
import TauCeti.NumberTheory.LocalField.Unramified.Criterion
import TauCeti.NumberTheory.LocalField.Different.Basic
import TauCeti.RingTheory.Subring.Torsion
import TauCeti.RingTheory.AdicCompletion.Pi
import TauCeti.Algebra.Order.Floor.Div
import TauCeti.RingTheory.DedekindDomain.Different
import TauCeti.RingTheory.Trace.QuotientPow
import TauCeti.NumberTheory.LocalField.FiniteExtension.Basic
import TauCeti.Data.Int.WithZero
import TauCeti.RingTheory.Valuation.AbsoluteValue
import TauCeti.RingTheory.Valuation.ValuativeRel.Basic
import TauCeti.Topology.Algebra.GroupAction.TypeTags
import TauCeti.NumberTheory.Padics.RingHoms
import TauCeti.Topology.Algebra.Group.Profinite.Limit
import TauCeti.RepresentationTheory.Coinduced
import TauCeti.GroupTheory.GroupAction.PiTransport
import TauCeti.RepresentationTheory.Homological.GroupCohomology.FiniteCyclic
import TauCeti.Topology.Algebra.Group.TransversalWord
import TauCeti.GroupTheory.Index.Two
import TauCeti.Data.ZMod.IntUnitsPower
import TauCeti.GroupTheory.Index.Indicator
import TauCeti.GroupTheory.Automorphism.Outer.Basic
import TauCeti.GroupTheory.Subgroup.Centralizer
import TauCeti.RingTheory.AdicCompletion.Pow
import TauCeti.RingTheory.DiscreteValuationRing.Basic
import TauCeti.Algebra.CharP.LocalRing
import TauCeti.GroupTheory.Torsion.Basic
import TauCeti.Algebra.CentralSimple.Wedderburn
import TauCeti.Algebra.Central.Matrix
import TauCeti.Algebra.Matrix.BaseChange
import TauCeti.FieldTheory.Galois.FixedField
import TauCeti.FieldTheory.KrullTopology
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.GroupTheory.GroupAction.Effective
import TauCeti.FieldTheory.Normal.Embeddings
import TauCeti.RingTheory.Unramified.LocalRing
import TauCeti.Algebra.Homology.Linear
import TauCeti.Algebra.Group.PowMonoidHom
import TauCeti.LinearAlgebra.Trace.Exact
import TauCeti.FieldTheory.IntermediateField.Adjoin.EqTop
import TauCeti.FieldTheory.IsSepClosed
import TauCeti.RingTheory.LocalRing.Localization
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.RepresentationTheory.AsModule
import TauCeti.Algebra.MonoidAlgebra.MapDomain
import TauCeti.RepresentationTheory.FDRep.Basic
import TauCeti.RepresentationTheory.OfMulAction
import TauCeti.RepresentationTheory.Subrepresentation
import TauCeti.RingTheory.RootsOfUnity.Finite
import TauCeti.Algebra.Group.Hom.Instances
import TauCeti.RingTheory.Valuation.Basic
import TauCeti.Topology.Algebra.MulAction.Discrete
import TauCeti.Topology.Algebra.Module.Quotient
import TauCeti.Topology.Algebra.GroupAction.Quotient
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Algebra.Group.Profinite.Section
import TauCeti.Topology.Algebra.Group.Quotient.Section
import TauCeti.Topology.Algebra.Nonarchimedean.Basic
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.Topology.LocallyConstant.Basic
import TauCeti.Topology.LocallyConstant.Compact
import TauCeti.Topology.Discrete
import TauCeti.Data.Setoid.Basic
import TauCeti.Algebra.Group.End
import TauCeti.Algebra.Group.Hom.Lift
import TauCeti.LinearAlgebra.ExtendByZero
import TauCeti.Algebra.Group.Prod
import TauCeti.GroupTheory.GroupAction.Orbit.Basic
import TauCeti.Algebra.Group.Action.Basic
import TauCeti.LinearAlgebra.Trace.Prod
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd
import TauCeti.Algebra.AddCircle
import TauCeti.Algebra.Module.Torsion.Basic
import TauCeti.Algebra.GroupWithZero.Basic
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# The local invariant of the cyclic algebra `D_λ`

Let `K` be a nonarchimedean local field with uniformizer `ϖ`, and let `λ` be a rational number. This
file computes the local invariant of the cyclic algebra `D_λ` (`TauCeti.SlopeAlgebra`): it is `λ`
mod `ℤ`. So the slope of the label `D_λ` is the arithmetic Brauer invariant. The sign belongs to the
relation `Π x = φ(x) Π` with the **arithmetic** Frobenius `φ`; with the geometric Frobenius the
invariant would be `-λ`.

The invariant and the degree determine a central simple algebra over `K`. Hence `D_λ` depends, up to
isomorphism, only on the class of `λ` in `ℚ/ℤ`, and not on the uniformizer, and the algebras `D_λ`
with `0 ≤ λ < 1` are the finite-dimensional central division algebras over `K`, each exactly once.
The usual operations act on the slope: tensor product adds slopes, the opposite algebra negates the
slope, and a finite separable extension `L/K` multiplies it by `[L : K]`.

## Main results

* `TauCeti.SlopeAlgebra.invMap_brauerGroupEquivBr_mk_of_isUniformizer`: the invariant of `D_λ` is
  `λ` mod `ℤ`. For an arbitrary parameter `ϖ ∈ Kˣ` it is `v(ϖ) λ`
  (`TauCeti.SlopeAlgebra.invMap_brauerGroupEquivBr_mk`).
* `TauCeti.SlopeAlgebra.brauerGroupMk_add`, `TauCeti.SlopeAlgebra.brauerGroupMk_neg`: the Brauer
  class of `D_(p + q)` is the product of the classes of `D_p` and `D_q`, and the class of `D_(-q)`
  is the inverse of the class of `D_q`.
* `TauCeti.SlopeAlgebra.invMap_brauerGroupEquivBr_mk_op`: the invariant of the opposite algebra of
  `D_λ` is `-λ`.
* `TauCeti.SlopeAlgebra.invMap_brauerGroupEquivBr_mk_baseChange`,
  `TauCeti.SlopeAlgebra.brauerGroupMk_baseChange`: the invariant of `L ⊗ D_λ` is `[L : K] λ`, so
  `L ⊗ D_λ` is Brauer equivalent to the algebra `D_([L : K] λ)` of `L`.
* `TauCeti.SlopeAlgebra.isSplittingField_iff_den_dvd_finrank`: a finite separable extension `L/K`
  splits `D_λ` exactly when the denominator of `λ` divides `[L : K]`.
* `TauCeti.SlopeAlgebra.nonempty_algEquiv_iff`: `D_p` and `D_q` are isomorphic exactly when
  `p - q ∈ ℤ`.
* `TauCeti.SlopeAlgebra.existsUnique_nonempty_algEquiv`: every finite-dimensional central division
  algebra over `K` is `D_λ` for exactly one `λ` with `0 ≤ λ < 1`.

## References

* L. Fargues and J.-M. Fontaine, *Courbes et fibrés vectoriels en théorie de Hodge p-adique*,
  Astérisque 406 (2018), Definition 8.2.7.
* J.-P. Serre, *Local Fields*, Chapter XIII, §3.
-/

public section

noncomputable section

open Module

universe u

namespace TauCeti.SlopeAlgebra

open ClassFieldTheory

variable {K : Type} [Field K] [ValuativeRel K] [TopologicalSpace K] [IsNonarchimedeanLocalField K]

/-- The local invariant of `D_q` for an arbitrary parameter `ϖ ∈ Kˣ`: it is `v(ϖ) q` mod `ℤ`, where
`v` is the normalized valuation of `K`. For a uniformizer `ϖ` see
`TauCeti.SlopeAlgebra.invMap_brauerGroupEquivBr_mk_of_isUniformizer`. -/
@[simp]
theorem invMap_brauerGroupEquivBr_mk (ϖ : Kˣ) (q : ℚ) :
    invMap K (brauerGroupEquivBr K (.ofMul (BrauerGroup.mk (CSA.of K (SlopeAlgebra ϖ q))))) =
      (((normalizedValuation K ϖ).toAdd * q : ℚ) : AddCircle (1 : ℚ)) := by
  have h : ((normalizedValuation K (ϖ ^ q.num)).toAdd / q.den : ℚ) =
      (normalizedValuation K ϖ).toAdd * q := by
    simp [mul_comm (q.num : ℚ), mul_div_assoc, Rat.num_div_den]
  rw [← BrauerGroup.crossedProductClass_def,
    invMap_brauerGroupEquivBr_crossedProductClass_cyclic_unramifiedExtension, h]

/-- **The local invariant of `D_q` is `q` mod `ℤ`**, for a uniformizer `ϖ` of `K`. The sign belongs
to the relation `Π x = φ(x) Π` with the arithmetic Frobenius `φ`. -/
theorem invMap_brauerGroupEquivBr_mk_of_isUniformizer {ϖ : Kˣ} (hϖ : IsUniformizer K ϖ) (q : ℚ) :
    invMap K (brauerGroupEquivBr K (.ofMul (BrauerGroup.mk (CSA.of K (SlopeAlgebra ϖ q))))) =
      (q : AddCircle (1 : ℚ)) := by
  simp [(isUniformizer_def ϖ).1 hϖ]

/-- **The Brauer class of `D_q` is additive in the slope**: the class of `D_(p + q)` is the product
of the classes of `D_p` and `D_q`. -/
theorem brauerGroupMk_add (ϖ : Kˣ) (p q : ℚ) :
    BrauerGroup.mk (CSA.of K (SlopeAlgebra ϖ (p + q))) =
      BrauerGroup.mk (CSA.of K (SlopeAlgebra ϖ p)) *
        BrauerGroup.mk (CSA.of K (SlopeAlgebra ϖ q)) :=
  Additive.ofMul.injective <| (brauerGroupEquivBr K).injective <| (invMap K).injective <| by
    simp only [ofMul_mul, map_add, invMap_brauerGroupEquivBr_mk, mul_add, AddCircle.coe_add]

/-- **The Brauer class of `D_(-q)` is the inverse of the class of `D_q`.** -/
theorem brauerGroupMk_neg {K : Type u} [Field K] [ValuativeRel K] [TopologicalSpace K]
    [IsNonarchimedeanLocalField K] (ϖ : Kˣ) (q : ℚ) :
    BrauerGroup.mk (CSA.of K (SlopeAlgebra ϖ (-q))) =
      (BrauerGroup.mk (CSA.of K (SlopeAlgebra ϖ q)))⁻¹ := by
  rw [← BrauerGroup.mk_op]
  exact BrauerGroup.mk_eq_mk_of_algEquiv (A := CSA.of K (SlopeAlgebra ϖ (-q)))
    (B := CSA.op (CSA.of K (SlopeAlgebra ϖ q))) (nonempty_neg_algEquiv_op ϖ q).some

/-- **The invariant of the opposite of `D_q` is `-q`** mod `ℤ`, for a uniformizer `ϖ` of `K`. -/
theorem invMap_brauerGroupEquivBr_mk_op {ϖ : Kˣ} (hϖ : IsUniformizer K ϖ) (q : ℚ) :
    invMap K (brauerGroupEquivBr K (.ofMul
      (BrauerGroup.mk (CSA.op (CSA.of K (SlopeAlgebra ϖ q)))))) =
        ((-q : ℚ) : AddCircle (1 : ℚ)) := by
  simp [(isUniformizer_def ϖ).1 hϖ]

/-- **The degree of `D_q`** is the order of `q` in `ℚ/ℤ`. -/
private theorem deg_eq_addOrderOf (ϖ : Kˣ) (q : ℚ) :
    Algebra.deg K (SlopeAlgebra ϖ q) = addOrderOf (q : AddCircle (1 : ℚ)) := by
  rw [deg_eq]
  simpa using (AddCircle.addOrderOf_coe_rat (p := (1 : ℚ)) (q := q)).symm

/-- **`D_p` and `D_q` are isomorphic exactly when `p` and `q` agree modulo `ℤ`.** The uniformizers
of the two algebras can be different, so the isomorphism class of `D_q` does not depend on the
uniformizer. -/
theorem nonempty_algEquiv_iff {ϖ ϖ' : Kˣ} (hϖ : IsUniformizer K ϖ) (hϖ' : IsUniformizer K ϖ')
    {p q : ℚ} :
    Nonempty (SlopeAlgebra ϖ p ≃ₐ[K] SlopeAlgebra ϖ' q) ↔
      (p : AddCircle (1 : ℚ)) = (q : AddCircle (1 : ℚ)) := by
  refine (CSA.nonempty_algEquiv_iff_deg_eq_and_invMap_eq
    (A := CSA.of K (SlopeAlgebra ϖ p)) (B := CSA.of K (SlopeAlgebra ϖ' q))).trans ?_
  rw [invMap_brauerGroupEquivBr_mk_of_isUniformizer hϖ,
    invMap_brauerGroupEquivBr_mk_of_isUniformizer hϖ']
  exact and_iff_right_of_imp fun h ↦
    (deg_eq_addOrderOf ϖ p).trans ((congrArg addOrderOf h).trans (deg_eq_addOrderOf ϖ' q).symm)

/-- **The algebras `D_q` are the central division algebras.** Every finite-dimensional central
division algebra over `K` is isomorphic to `D_q` for exactly one `q` with `0 ≤ q < 1`. -/
theorem existsUnique_nonempty_algEquiv {ϖ : Kˣ} (hϖ : IsUniformizer K ϖ) (D : Type)
    [DivisionRing D] [Algebra K D] [Algebra.IsCentral K D] [FiniteDimensional K D] :
    ∃! q : ℚ, q ∈ Set.Ico 0 1 ∧ Nonempty (D ≃ₐ[K] SlopeAlgebra ϖ q) := by
  obtain ⟨q, hq, hqD⟩ :=
    AddCircle.eq_coe_Ico (invMap K (brauerGroupEquivBr K (.ofMul (BrauerGroup.mk (CSA.of K D)))))
  have e : Nonempty (D ≃ₐ[K] SlopeAlgebra ϖ q) := by
    refine (CSA.nonempty_algEquiv_iff_deg_eq_and_invMap_eq
      (A := CSA.of K D) (B := CSA.of K (SlopeAlgebra ϖ q))).2
        ⟨?_, by rw [invMap_brauerGroupEquivBr_mk_of_isUniformizer hϖ, hqD]⟩
    exact (Algebra.index_eq_deg_of_divisionRing D).symm.trans <|
      (_root_.CSA.index_eq_addOrderOf_invMap (CSA.of K D)).trans <|
        (congrArg addOrderOf hqD.symm).trans (deg_eq_addOrderOf ϖ q).symm
  refine ⟨q, ⟨hq, e⟩, fun p ⟨hp, ⟨f⟩⟩ ↦ ?_⟩
  have h := (nonempty_algEquiv_iff hϖ hϖ).1 ⟨f.symm.trans e.some⟩
  exact (AddCircle.coe_eq_coe_iff_of_mem_Ico (a := 0) (by rwa [zero_add]) (by rwa [zero_add])).1 h

section BaseChange

variable (L : Type) [Field L] [ValuativeRel L] [TopologicalSpace L] [IsNonarchimedeanLocalField L]
  [Algebra K L] [Algebra.IsSeparable K L]

/-- **The invariant of `L ⊗ D_q` is `[L : K] q`** mod `ℤ`, for a finite separable extension `L/K` of
nonarchimedean local fields and a uniformizer `ϖ` of `K`. -/
theorem invMap_brauerGroupEquivBr_mk_baseChange {ϖ : Kˣ} (hϖ : IsUniformizer K ϖ) (q : ℚ) :
    invMap L (brauerGroupEquivBr L (.ofMul
      (BrauerGroup.mk (CSA.baseChange L (CSA.of K (SlopeAlgebra ϖ q)))))) =
        ((finrank K L * q : ℚ) : AddCircle (1 : ℚ)) := by
  rw [BrauerGroup.invMap_brauerGroupEquivBr_mk_baseChange,
    invMap_brauerGroupEquivBr_mk_of_isUniformizer hϖ, ← AddCircle.coe_nsmul, nsmul_eq_mul]

/-- **`L ⊗ D_q` is Brauer equivalent to the algebra of slope `[L : K] q` over `L`**, for a finite
separable extension `L/K` of nonarchimedean local fields with uniformizers `ϖ` of `K` and `ϖ'` of
`L`. -/
theorem brauerGroupMk_baseChange {ϖ : Kˣ} (hϖ : IsUniformizer K ϖ) {ϖ' : Lˣ}
    (hϖ' : IsUniformizer L ϖ') (q : ℚ) :
    BrauerGroup.mk (CSA.baseChange L (CSA.of K (SlopeAlgebra ϖ q))) =
      BrauerGroup.mk (CSA.of L (SlopeAlgebra ϖ' (finrank K L * q))) :=
  Additive.ofMul.injective <| (brauerGroupEquivBr L).injective <| (invMap L).injective <| by
    rw [invMap_brauerGroupEquivBr_mk_baseChange L hϖ,
      invMap_brauerGroupEquivBr_mk_of_isUniformizer hϖ']

end BaseChange

/-- **A finite separable extension `L/K` splits `D_q` exactly when the denominator of `q` divides
`[L : K]`**, for a uniformizer `ϖ` of `K`. -/
theorem isSplittingField_iff_den_dvd_finrank {ϖ : Kˣ} (hϖ : IsUniformizer K ϖ) (q : ℚ)
    (L : Type) [Field L] [Algebra K L] [FiniteDimensional K L] [Algebra.IsSeparable K L] :
    Algebra.IsSplittingField K (SlopeAlgebra ϖ q) L ↔ q.den ∣ finrank K L := by
  refine (BrauerGroup.isSplittingField_iff_finrank_nsmul_invMap_eq_zero K L
    (CSA.of K (SlopeAlgebra ϖ q))).trans ?_
  rw [invMap_brauerGroupEquivBr_mk_of_isUniformizer hϖ, ← addOrderOf_dvd_iff_nsmul_eq_zero,
    ← deg_eq_addOrderOf ϖ, deg_eq]

/-! ### Checks -/

/-- Sign check: `D_{-1/3}` has invariant `-1/3`, which is not `1/3` mod `ℤ`. -/
example {ϖ : Kˣ} (hϖ : IsUniformizer K ϖ) {q : ℚ} (hq : q = -1 / 3) :
    invMap K (brauerGroupEquivBr K (.ofMul (BrauerGroup.mk (CSA.of K (SlopeAlgebra ϖ q))))) =
        ((-1 / 3 : ℚ) : AddCircle (1 : ℚ)) ∧
      ((-1 / 3 : ℚ) : AddCircle (1 : ℚ)) ≠ ((1 / 3 : ℚ) : AddCircle (1 : ℚ)) := by
  refine ⟨by rw [invMap_brauerGroupEquivBr_mk_of_isUniformizer hϖ, hq], fun h ↦ ?_⟩
  rw [← sub_eq_zero, ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff_den_eq_one] at h
  norm_num at h

end TauCeti.SlopeAlgebra
