/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.AdicSpace.Spa.Polydisc.Adic
public import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.LaurentCover.Cech

import TauCeti.RingTheory.Huber.Padic.Field
public import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.AddCommGrp
import TauCeti.RingTheory.Huber.Restricted.Noetherian
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.UnitWeight
public import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.PairOfDefinition
public import Mathlib.CategoryTheory.Limits.Shapes.Countable
public import Mathlib.Topology.MetricSpace.Ultra.Basic
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Algebra.Order.Algebra
import TauCeti.AlgebraicGeometry.AdicSpace.PreAdicSpace.StronglyNoetherian
import TauCeti.RingTheory.Affinoid.TopologicallyFiniteType
import TauCeti.RingTheory.Huber.TopologicallyFiniteType.ResidueField
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Nullstellensatz
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Distinguished
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Subst
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Coefficients
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Module.Coefficients
import TauCeti.RingTheory.MvPolynomial.NormCoeff
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Units
import TauCeti.RingTheory.PowerSeries.Weierstrass.Quotient
import TauCeti.RingTheory.PowerSeries.Weierstrass.Basis
import TauCeti.RingTheory.Huber.Padic.Basic
import TauCeti.RingTheory.Huber.Restricted.OneVariable
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Groebner
import TauCeti.RingTheory.PowerSeries.Weierstrass.Ideal
import TauCeti.RingTheory.PowerSeries.Weierstrass.Preparation
import TauCeti.RingTheory.PowerSeries.GaussNorm.NearOne
import TauCeti.RingTheory.PowerSeries.Weierstrass.Division
import TauCeti.RingTheory.PowerSeries.GaussNorm.Estimates
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Radius
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Module.Sum
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.StronglyNoetherian
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.Rational.Topology
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.Rational.Cover
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.Empty
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.StandardCover.Topology
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.StandardCover.Basic
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.LaurentCover.Topology
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.Localization.LaurentCover.Topology
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.LaurentCover.Restrict
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.Localization.LaurentCover.Basic
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.IsSheafFor
import TauCeti.Topology.Category.TopCommRingCat.Sheaf
import TauCeti.AlgebraicGeometry.AdicSpace.PreAdicSpace.RationalOpen
import TauCeti.RingTheory.Huber.LocalizationTopology.Iterated
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.KanExtension
import TauCeti.CategoryTheory.Sites.DenseSubsite.Basic
import TauCeti.Geometry.RingedSpace.OpenImmersion
import TauCeti.RingTheory.Huber.TopologicallyFiniteType.Complete
import TauCeti.RingTheory.Huber.Adic
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Complete
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Monomial
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.PowerBounded
import TauCeti.RingTheory.Huber.WeightedEval.Continuous
import TauCeti.RingTheory.Huber.WeightedEval.Mul
import TauCeti.Topology.UniformSpace.DiscreteUniformity
import TauCeti.Order.Filter.ZeroAndBoundedAtFilter
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.Units
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.Localization.Units
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.Localization.RationalSubset
import TauCeti.RingTheory.Huber.LocalizationTopology.Trivial
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.Localization.PlusComparison
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.Localization.UniversalProperty.Basic
import TauCeti.Topology.Category.TopCommRingCat.Basic
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.Completion.Basic
import TauCeti.AlgebraicGeometry.AdicSpace.ResidueField.Valued
import TauCeti.RingTheory.Valuation.ResidueField
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.Spectral
import TauCeti.AlgebraicGeometry.AdicSpace.Cont.OfIdeal
import TauCeti.AlgebraicGeometry.AdicSpace.PatchPresentation
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.Localization.Surjective
import TauCeti.RingTheory.Huber.LocalizationTopology.Valuation
import TauCeti.RingTheory.Huber.LocalizationTopology.UniversalProperty
import TauCeti.RingTheory.Localization.Completion
import TauCeti.AlgebraicGeometry.AdicSpace.ValuationSpectrum.OfDirected
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.Integral
import TauCeti.RingTheory.Valuation.RestrictToConvex
import TauCeti.RingTheory.Valuation.ValuativeRel.Comap
import TauCeti.RingTheory.Valuation.ValuativeRel.Localization
import TauCeti.RingTheory.Huber.Pair.Normed
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Functor
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.AddCommGrp
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.MayerVietoris
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Exact
import TauCeti.AlgebraicTopology.CechNerve.Basic
import TauCeti.AlgebraicTopology.CosimplicialObject.Homotopy
import TauCeti.CategoryTheory.Limits.FormalCoproducts.Cech
import TauCeti.RingTheory.Huber.OpenIdeal
import TauCeti.Algebra.Homology.Functor.Resolution
import TauCeti.Analysis.Normed.Group.NullFamily
import TauCeti.Topology.Order.OrderClosed
import TauCeti.Topology.ContinuousMap.Bounded.FiniteSupport
import TauCeti.RingTheory.Valuation.Integral.Basic
import TauCeti.Topology.Algebra.Nonarchimedean.Completion.Basic
import TauCeti.RingTheory.IntegralClosure.PowRelation
import TauCeti.RingTheory.AdicCompletion.Topology
import TauCeti.Geometry.RingedSpace.PresheafedSpace.MapPresheaf
import TauCeti.CategoryTheory.Sites.IsSheafForTrans
import TauCeti.CategoryTheory.Sites.IsSheafFor
import TauCeti.Topology.Sheaves.Functors
import TauCeti.RingTheory.Huber.Normed
import TauCeti.RingTheory.Huber.RingOfDefinition
import TauCeti.Algebra.Ring.Submonoid
import TauCeti.Topology.Algebra.Group.FirstCountable
import TauCeti.RingTheory.MvPowerSeries.Rescale
import TauCeti.Analysis.Normed.Ring.MulUnit
import TauCeti.RingTheory.MvPowerSeries.NormCoeff
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.Analysis.Asymptotics.Lemmas
import TauCeti.RingTheory.Valuation.ValuativeRel.Basic
import TauCeti.Algebra.Order.Group.Subgroup
import TauCeti.RingTheory.Valuation.LtAddSubgroup
import TauCeti.RingTheory.AdicCompletion.Pow
import TauCeti.Algebra.CharP.LocalRing
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.Algebra.Module.Torsion.Finite
import TauCeti.Topology.Algebra.Group.DenseRange
import TauCeti.Topology.Sets.Opens
import TauCeti.CategoryTheory.Sites.Continuous
import TauCeti.CategoryTheory.Sites.Linear
import TauCeti.Topology.Category.TopCat.Opens
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Limits.Final
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.CategoryTheory.Sites.Abelian.LocallySurjective
import TauCeti.CategoryTheory.Thin
import TauCeti.Algebra.Group.Submonoid.Defs
import TauCeti.RingTheory.Valuation.ValueGroupTransport
import TauCeti.Topology.Algebra.Nonarchimedean.AdicTopology.Basic
import TauCeti.RingTheory.PowerSeries.Basic
import TauCeti.RingTheory.MvPowerSeries.Rename
import TauCeti.RingTheory.MvPowerSeries.Basic
import TauCeti.Topology.Spectral.ConstructibleTopology
import TauCeti.Topology.Spectral.Prespectral
import TauCeti.Topology.Spectral.SpectralMap
import TauCeti.Topology.Algebra.Nonarchimedean.Basic
import TauCeti.Topology.Algebra.Ring.Subring
import TauCeti.Topology.Algebra.TopologicallyNilpotent.Basic
import TauCeti.Algebra.Ring.NegOnePow
import TauCeti.Data.Finsupp.Weight
import TauCeti.Data.Finsupp.Order
import TauCeti.Data.Finsupp.MapDomain
import TauCeti.RingTheory.Ideal.Maps
import TauCeti.Algebra.Module.Submodule.Pointwise

/-!
# Tate's acyclicity theorem for the standard Laurent cover of the closed unit disc

Let `K` be a complete nonarchimedean field. The coordinate ring `K⟨T₁, …, Tₖ⟩` of the closed unit
polydisc is a strongly noetherian Tate ring (Bosch–Güntzer–Remmert §5.2.6), so the augmented Čech
complex of its structure presheaf, as a presheaf of abelian groups, is exact in every degree for
every Laurent cover of a rational subset (`quasiIso_cechAugmentation_laurentFamily`, Wedhorn's
Lemma 8.34(i)). The first `example` below records that this applies to the polydisc with no
further hypotheses.

On the closed unit disc `Spa(K⟨T⟩, K⟨T⟩°)`, the standard example is the Laurent cover generated by
`c⁻¹ (T - a)` for `a, c ∈ K` with `c ≠ 0`. Its two pieces are the closed subdisc of radius `|c|`
about `a` (`TauCeti.ValuationSpectrum.closedSubdisc a c`) and the region where `T` stays at
distance at least `|c|` from `a`:

```text
R({T - a, c} / c) = {|T - a| ≤ |c|},      R({c} / (T - a)) = {|T - a| ≥ |c|}.
```

This file proves that the cover of the closed unit disc by these two rational subsets is acyclic
for the structure presheaf, which is Tate's acyclicity theorem for this cover. Over `K = ℚ_[p]`
with `a = 0` and `c = p` it is the cover of the closed `p`-adic unit disc by `{|T| ≤ |p|}` and
`{|T| ≥ |p|}`, recorded in the second `example`.

## Main results

* `TauCeti.ValuationSpectrum.quasiIso_cechAugmentation_closedDisc_spaBasicOpen`: the cover of the
  closed unit disc by `{|T - a| ≤ |c|}` and `{|T - a| ≥ |c|}` is acyclic for the structure
  presheaf.

## References

* J. Tate, *Rigid analytic spaces*, Invent. Math. 12 (1971), 257–289, for the acyclicity of
  Laurent covers.
* S. Bosch, U. Güntzer, R. Remmert, *Non-Archimedean Analysis*, §5.2.6 and §8.2.2.
* [T. Wedhorn, *Adic Spaces*][wedhorn_adic] (arXiv:1910.05934v1), Example 7.57 and Lemma 8.34.
-/

public section

open CategoryTheory Limits TopologicalSpace TauCeti.Huber TauCeti.CategoryTheory

namespace TauCeti.ValuationSpectrum

universe u

variable {K : Type u} [NormedField K] [IsUltrametricDist K] [NonarchimedeanRing K]
  [CompleteSpace K] [IsTateRing K] (P : PairOfDefinition K)

/- Every Laurent cover of a rational subset of the closed unit polydisc over `K` is acyclic for
the structure presheaf: `K⟨T₁, …, Tₖ⟩` is a strongly noetherian Tate ring by instances. -/
example (k : ℕ)
    {W : Opens ↥(spa (powerBoundedSubring
      (weightedRestrictedSubring (fun _ : Fin k ↦ ({1} : Set K)) isWeightFamily_one_weight)))}
    (hW : W ∈ spaRationalOpens _) {n : ℕ}
    (f : Fin n → weightedRestrictedSubring (fun _ : Fin k ↦ ({1} : Set K))
      isWeightFamily_one_weight) :
    QuasiIso (cechAugmentation (laurentFamily _ W f) isTerminalTop
      (presentationLimitAddCommGrpPresheaf (P.weighted isWeightFamily_one_weight) _ W)) :=
  quasiIso_cechAugmentation_laurentFamily _ (fun _ ha ↦ mem_powerBoundedSubring.mp ha) hW f

local notation "𝒯" K => weightedRestrictedSubring (fun _ : Fin 1 ↦ ({1} : Set K))
  isWeightFamily_one_weight
local notation "T" => weightedX (fun _ : Fin 1 ↦ ({1} : Set _)) isWeightFamily_one_weight 0
local notation "C" => weightedC (fun _ : Fin 1 ↦ ({1} : Set _)) isWeightFamily_one_weight

/-- **Tate's acyclicity theorem for the standard Laurent cover of the closed unit disc.** Let `K`
be a complete nonarchimedean field and `a, c ∈ K` with `c ≠ 0`. The closed unit disc
`Spa(K⟨T⟩, K⟨T⟩°)` is covered by the closed subdisc `R({T - a, c} / c) = {|T - a| ≤ |c|}` and by
`R({c} / (T - a)) = {|T - a| ≥ |c|}`, the Laurent cover generated by `c⁻¹ (T - a)`. The augmented
Čech complex of the structure presheaf, as a presheaf of abelian groups, for this cover is exact
in every degree. -/
theorem quasiIso_cechAugmentation_closedDisc_spaBasicOpen [DecidableEq (𝒯 K)] (a : K) {c : K}
    (hc : c ≠ 0) :
    QuasiIso (cechAugmentation
      ![⟨spaBasicOpen (powerBoundedSubring (𝒯 K)) {T - C a, C c} (C c), Set.mem_Iic.2 le_top⟩,
        ⟨spaBasicOpen (powerBoundedSubring (𝒯 K)) {C c} (T - C a), Set.mem_Iic.2 le_top⟩]
      isTerminalTop
      (presentationLimitAddCommGrpPresheaf (P.weighted isWeightFamily_one_weight) _ ⊤)) := by
  -- `c` is a unit of `K⟨T⟩`, and the two pieces form the Laurent cover generated by `c⁻¹ (T - a)`
  let w : (𝒯 K)ˣ := Units.map (C : K →+* 𝒯 K).toMonoidHom (Units.mk0 c hc)
  have hv : (![⟨spaBasicOpen (powerBoundedSubring (𝒯 K)) {T - C a, C c} (C c),
        Set.mem_Iic.2 le_top⟩, ⟨spaBasicOpen (powerBoundedSubring (𝒯 K)) {C c} (T - C a),
        Set.mem_Iic.2 le_top⟩] : Fin 2 → Set.Iic (⊤ : Opens ↥(spa (powerBoundedSubring (𝒯 K))))) =
      ![⟨⊤ ⊓ laurentCoverOpen _ (((w⁻¹ : (𝒯 K)ˣ) : 𝒯 K) * (T - C a)) true,
        Set.mem_Iic.2 inf_le_left⟩, ⟨⊤ ⊓ laurentCoverOpen _ (((w⁻¹ : (𝒯 K)ˣ) : 𝒯 K) * (T - C a))
        false, Set.mem_Iic.2 inf_le_left⟩] := by
    ext i : 1
    fin_cases i
    exacts [Subtype.ext ((top_inf_eq _).trans (laurentCoverOpen_inv_mul_true _ w _)).symm,
      Subtype.ext ((top_inf_eq _).trans (laurentCoverOpen_inv_mul_false _ w _)).symm]
  rw [hv]
  exact quasiIso_cechAugmentation_inf_laurentCoverOpen (P.weighted isWeightFamily_one_weight)
    (fun _ ha ↦ mem_powerBoundedSubring.mp ha) (top_mem_spaRationalOpens _) _

/- Over `ℚ_[p]`, the closed `p`-adic unit disc is covered acyclically by `{|T| ≤ |p|}` and
`{|T| ≥ |p|}`. -/
open scoped Classical in
example (p : ℕ) [Fact p.Prime] :
    QuasiIso (cechAugmentation
      ![⟨spaBasicOpen (powerBoundedSubring (𝒯 ℚ_[p])) {T - C (0 : ℚ_[p]), C (p : ℚ_[p])}
          (C (p : ℚ_[p])), Set.mem_Iic.2 le_top⟩,
        ⟨spaBasicOpen (powerBoundedSubring (𝒯 ℚ_[p])) {C (p : ℚ_[p])} (T - C (0 : ℚ_[p])),
          Set.mem_Iic.2 le_top⟩]
      isTerminalTop
      (presentationLimitAddCommGrpPresheaf
        ((Padic.pairOfDefinition (p := p)).weighted isWeightFamily_one_weight) _ ⊤)) :=
  quasiIso_cechAugmentation_closedDisc_spaBasicOpen _ 0
    (Nat.cast_ne_zero.2 (Fact.out : p.Prime).ne_zero)

end TauCeti.ValuationSpectrum
