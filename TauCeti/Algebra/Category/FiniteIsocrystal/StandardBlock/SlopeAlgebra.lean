/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Algebra.Category.FiniteIsocrystal.StandardBlock.LocalField
public import TauCeti.NumberTheory.LocalField.SlopeAlgebra.Basic
import TauCeti.CategoryTheory.Linear.Conj
import TauCeti.NumberTheory.LocalField.SlopeAlgebra.Invariant
import TauCeti.Algebra.Category.FiniteIsocrystal.Classification.Basic
import TauCeti.Algebra.Category.FiniteIsocrystal.StandardBlock.Simple
public import TauCeti.Algebra.Category.FiniteIsocrystal.StandardBlock
public import TauCeti.NumberTheory.LocalField.Unramified.Frobenius
public import TauCeti.RingTheory.Isocrystal.DecentBasis.BlockSlopes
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
import TauCeti.Algebra.Category.FiniteIsocrystal.StandardBlock.CentralSimple
import TauCeti.Algebra.Category.FiniteIsocrystal.StandardBlock.CrossedProduct
import TauCeti.Algebra.CrossedProduct.Opposite
import TauCeti.Algebra.Category.FiniteIsocrystal.Classification.LocalField
import TauCeti.Algebra.Category.FiniteIsocrystal.Classification.Simple
import TauCeti.Algebra.Category.FiniteIsocrystal.Simple
import TauCeti.Algebra.Category.FiniteIsocrystal.Abelian
import TauCeti.Algebra.CrossedProduct.Congr
import TauCeti.Algebra.CrossedProduct.RingCongr
import TauCeti.RepresentationTheory.Homological.ContCohomology.InnerConjugation
import TauCeti.RepresentationTheory.Homological.ContCohomology.Torsion
import TauCeti.RepresentationTheory.Continuous.Coinduced
import TauCeti.FieldTheory.SquareClassGroup.Multiplicative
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
import TauCeti.RingTheory.Isocrystal.DecentBasis.LocalField
import TauCeti.NumberTheory.LocalField.Unramified.ResidueField
import TauCeti.LinearAlgebra.LinearIndependent.Semilinear
import TauCeti.NumberTheory.LocalField.Unramified.ZHat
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
import TauCeti.Topology.Algebra.Group.Profinite.Completion
import TauCeti.Topology.Algebra.Group.Profinite.FiniteQuotients
import TauCeti.Topology.Algebra.Group.Profinite.Generation
import TauCeti.Topology.Algebra.Group.GeneratingTuples
import TauCeti.Topology.Algebra.Group.Profinite.Hopfian
import TauCeti.Topology.Algebra.Group.OpenSubgroup.TopologicallyFinitelyGenerated
import TauCeti.Topology.Algebra.Group.Profinite.Limit
import TauCeti.Topology.Compactness.InverseSystem
import TauCeti.RepresentationTheory.Coinduced
import TauCeti.GroupTheory.GroupAction.PiTransport
import TauCeti.RepresentationTheory.Homological.GroupCohomology.FiniteCyclic
import TauCeti.Topology.Algebra.ValuativeRel.AdicTopology
import TauCeti.Topology.Algebra.ValuativeRel.Integer
import TauCeti.Topology.Algebra.IsOpenUnits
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
import TauCeti.LinearAlgebra.FiniteDimensional.Semilinear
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
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.RepresentationTheory.AsModule
import TauCeti.Algebra.MonoidAlgebra.MapDomain
import TauCeti.RepresentationTheory.FDRep.Basic
import TauCeti.RepresentationTheory.OfMulAction
import TauCeti.RepresentationTheory.Subrepresentation
import TauCeti.LinearAlgebra.Basis.Semilinear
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
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.LinearAlgebra.Finsupp.LinearCombination
import TauCeti.Topology.LocallyConstant.Basic
import TauCeti.Topology.LocallyConstant.Compact
import TauCeti.Topology.Discrete
import TauCeti.Data.Setoid.Basic
import TauCeti.Algebra.Group.End
import TauCeti.Algebra.Group.Hom.Lift
import TauCeti.LinearAlgebra.ExtendByZero
import TauCeti.Algebra.Group.Prod
import TauCeti.Algebra.Module.Equiv.Basic
import TauCeti.GroupTheory.GroupAction.Orbit.Basic
import TauCeti.Algebra.Group.Action.Basic
import TauCeti.LinearAlgebra.Trace.Prod
import TauCeti.Data.ZMod.FinEquiv
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd
import TauCeti.Algebra.AddCircle
import TauCeti.Algebra.Module.Torsion.Basic
import TauCeti.Algebra.GroupWithZero.Basic
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# The cyclic algebra `D_λ` as an endomorphism algebra

Let `E` be a nonarchimedean local field with uniformizer `ϖ`, `Breve E` the completion of its
maximal unramified extension, and `λ = d / h` a rational number in lowest terms, `h > 0`. This file
identifies the cyclic algebra `D_λ` (`TauCeti.SlopeAlgebra`), generated over the unramified
extension `E_h` by `Π` with `Π ^ h = ϖ ^ d` and `Π x = φ(x) Π`, with the endomorphism algebra of the
standard block `D(-d, h)` over `Breve E`.

The sign changes: the block `D(-d, h)` has slope `-λ`. The Fargues–Fontaine curve reverses slopes
again, so `D_λ` belongs to the stable vector bundle `O(λ)` of slope `λ`, the image of `D(-d, h)`.

The block `D(-d, h)` is simple, so `D_λ` is a division algebra, and the endomorphism algebra of a
simple isocrystal of slope `μ` is `D_(-μ)`.

## Main definitions

* `TauCeti.SlopeAlgebra.equivEndStandardBlock`: the isomorphism of `D_λ` with `End D(-d, h)`. It
  sends `x ∈ E_h` to the diagonal endomorphism of `x` and `Π` to the inverse shift.

## Main results

* `TauCeti.SlopeAlgebra.isDomain`: `D_λ` has no zero divisors. As `D_λ` is finite-dimensional and
  central over `E`, it is a central division algebra (`divisionRingOfFiniteDimensional`).
* `TauCeti.SlopeAlgebra.nonempty_algEquiv_end_standardBlock`: `End D(s, r)` is `D_(-s/r)` for
  coprime `s` and `r > 0`.
* `TauCeti.SlopeAlgebra.nonempty_algEquiv_end_of_hasBlockSlopes`: `End D` is `D_λ` for every
  isocrystal `D` over `Breve E` with the single block slope `-λ`.

## References

* L. Fargues and J.-M. Fontaine, *Courbes et fibrés vectoriels en théorie de Hodge p-adique*,
  Astérisque 406 (2018), Definition 8.2.7 and Proposition 8.2.8.
-/

public section

noncomputable section

open CategoryTheory ValuativeRel

universe u

namespace TauCeti.SlopeAlgebra

open FiniteIsocrystal MaxUnramifiedCompletion

section Presentation

variable {E : Type*} [Field E] [ValuativeRel E] [TopologicalSpace E] [IsNonarchimedeanLocalField E]
  (ϖ : Eˣ) (q : ℚ)

/-- The endomorphism algebra of the standard block `D(s, r)` over `Breve E`, for the image of the
unit `ϖ` of `E`. -/
local notation "End_D(" s ", " r ")" => End (standardBlock (MaxUnramifiedCompletion.frobenius E)
  (IsUnit.ne_zero (IsUnit.map (algebraMap E (Breve E)) (Units.isUnit ϖ))) s r)

/-- **`D_q` is the endomorphism algebra of `D(-d, h)`** over `Breve E`, for `q = d / h` in lowest
terms. The block has slope `-q`. The unit `ϖ` need not be a uniformizer. This is the cyclic
presentation `TauCeti.MaxUnramifiedCompletion.crossedProductEquivEndStandardBlock` of the block with
the integers `-d` and `h`, and its values on `E_h` and on `Π` come from the evaluation lemmas
there. -/
def equivEndStandardBlock : SlopeAlgebra ϖ q ≃ₐ[E] End_D(-q.num, q.den) :=
  haveI : NeZero q.den := ⟨q.den_nz⟩
  crossedProductEquivEndStandardBlock ϖ q.den (-q.num) (neg_neg q.num).symm

/-- The isomorphism sends `x ∈ E_h` to the diagonal endomorphism of its image in `Breve E`. -/
@[simp]
theorem equivEndStandardBlock_inc (x : unramifiedExtension E (AlgebraicClosure E) q.den) :
    haveI : NeZero q.den := ⟨q.den_nz⟩
    equivEndStandardBlock ϖ q (CrossedProduct.inc _ x) =
      standardBlockDiagonal _ _ _ ((fixedFieldFrobeniusPowEquiv E q.den_nz).symm x) :=
  haveI : NeZero q.den := ⟨q.den_nz⟩
  crossedProductEquivEndStandardBlock_inc ..

/-- The isomorphism sends the generator `Π` of `D_q` to the inverse shift of the block. -/
@[simp]
theorem equivEndStandardBlock_generator :
    haveI : NeZero q.den := ⟨q.den_nz⟩
    equivEndStandardBlock ϖ q (generator ϖ q) =
      standardBlockShift ((MaxUnramifiedCompletion.frobenius E).commutes _) :=
  haveI : NeZero q.den := ⟨q.den_nz⟩
  crossedProductEquivEndStandardBlock_cyclicGenerator ..

end Presentation

variable {E : Type u} [Field E] [ValuativeRel E] [TopologicalSpace E] [IsNonarchimedeanLocalField E]

/-- **`D_q` has no zero divisors**, for a uniformizer `ϖ` of `E`. As it is finite-dimensional, it is
a division algebra (`divisionRingOfFiniteDimensional`). -/
theorem isDomain {ϖ : Eˣ} (hϖ : IsUniformizer E ϖ) (q : ℚ) : IsDomain (SlopeAlgebra ϖ q) := by
  have : NeZero q.den := ⟨q.den_nz⟩
  have hπ₀ : algebraMap E (Breve E) ϖ ≠ 0 := by simp
  have : IsDomain (End (standardBlock (MaxUnramifiedCompletion.frobenius E) hπ₀ (-q.num) q.den)) :=
    (isDomain_end_standardBlock_iff (frobenius_valuation_eq (E := E))
      (isUniformizer_algebraMap hϖ) ((MaxUnramifiedCompletion.frobenius E).commutes _)).2
        (by simpa using q.reduced)
  exact (equivEndStandardBlock ϖ q).toMulEquiv.isDomain _

/-- **The endomorphism algebra of an isocrystal of slope `-q` is `D_q`.** Let `D` be an isocrystal
over `Breve E` with the single block slope `-q`. If `ϖ` is a uniformizer, these are the simple
isocrystals (`TauCeti.MaxUnramifiedCompletion.simple_iff_existsUnique_hasBlockSlopes`). -/
theorem nonempty_algEquiv_end_of_hasBlockSlopes {ϖ : Eˣ}
    {D : FiniteIsocrystal.{u} (MaxUnramifiedCompletion.frobenius E)} {q : ℚ}
    (hD : D.frobenius.HasBlockSlopes (algebraMap E (Breve E) ϖ) {-q}) :
    Nonempty (SlopeAlgebra ϖ q ≃ₐ[E] End D) := by
  obtain ⟨e⟩ := (nonempty_iso_standardBlock_iff (hπ := by simp)).2 hD
  rw [Rat.neg_num, Rat.neg_den] at e
  exact ⟨(equivEndStandardBlock ϖ q).trans (e.symm.conjAlgEquiv E)⟩

/-- **For coprime `s` and `r > 0`, the endomorphism algebra of `D(s, r)` is `D_(-s/r)`.** This is
`TauCeti.SlopeAlgebra.equivEndStandardBlock` for a block given by its two integers. -/
theorem nonempty_algEquiv_end_standardBlock {ϖ : Eˣ} {q : ℚ} {s : ℤ} {r : ℕ} [NeZero r]
    (hsr : s.natAbs.Coprime r) (hq : q = -s / r) :
    Nonempty (SlopeAlgebra ϖ q ≃ₐ[E] End (standardBlock (MaxUnramifiedCompletion.frobenius E)
      (IsUnit.ne_zero (IsUnit.map (algebraMap E (Breve E)) (Units.isUnit ϖ))) s r)) := by
  apply nonempty_algEquiv_end_of_hasBlockSlopes
  rw [hq, neg_div, neg_neg]
  exact hasBlockSlopes_standardBlock (NeZero.pos r) hsr

/-! ### Checks -/

section Checks

variable {E : Type} [Field E] [ValuativeRel E] [TopologicalSpace E] [IsNonarchimedeanLocalField E]
  {ϖ : Eˣ}

/-- The endomorphism algebra of the standard block `D(s, r)` over `Breve E`, for the image of the
unit `ϖ` of `E`. -/
local notation "End_D(" s ", " r ")" => End (standardBlock (MaxUnramifiedCompletion.frobenius E)
  (IsUnit.ne_zero (IsUnit.map (algebraMap E (Breve E)) (Units.isUnit ϖ))) s r)

/-- `D_{1/3}` is `End D(-1, 3)`. -/
example : Nonempty (SlopeAlgebra ϖ (1 / 3) ≃ₐ[E] End_D(-1, 3)) :=
  nonempty_algEquiv_end_standardBlock (by decide) (by norm_num)

/-- `D_{1/3}` is not `End D(1, 3)`, which is `D_{-1/3}`. -/
example (hϖ : IsUniformizer E ϖ) {p q : ℚ} (hp : p = 1 / 3) (hq : q = -1 / 3) :
    Nonempty (SlopeAlgebra ϖ q ≃ₐ[E] End_D(1, 3)) ∧
      IsEmpty (SlopeAlgebra ϖ p ≃ₐ[E] End_D(1, 3)) := by
  obtain ⟨e⟩ : Nonempty (SlopeAlgebra ϖ q ≃ₐ[E] End_D(1, 3)) :=
    nonempty_algEquiv_end_standardBlock (by decide) (by norm_num [hq])
  refine ⟨⟨e⟩, ⟨fun f ↦ ?_⟩⟩
  have h := (nonempty_algEquiv_iff hϖ hϖ).1 ⟨f.trans e.symm⟩
  rw [← sub_eq_zero, ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff_den_eq_one, hp, hq] at h
  norm_num at h

end Checks

end TauCeti.SlopeAlgebra
