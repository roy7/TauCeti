/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.AlgebraicGeometry.AdicSpace.Morphisms.FinitePresentation.Comparison
import TauCeti.AlgebraicGeometry.AdicSpace.Morphisms.FiniteType.Chart
import TauCeti.RingTheory.Huber.Padic.Field
import TauCeti.RingTheory.Huber.Restricted.Noetherian
import TauCeti.RingTheory.Huber.TopologicallyFiniteType.Complete
import TauCeti.RingTheory.Huber.TopologicallyFiniteType.Pair.Discrete
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Pair.Polydisc
import TauCeti.RingTheory.MvPolynomial.Ideal
import Mathlib.Combinatorics.Matroid.Init
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Algebra.Order.Algebra
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.PDeriv
import TauCeti.AlgebraicGeometry.AdicSpace.Morphisms.FinitePresentation.Cancel
import TauCeti.AlgebraicGeometry.AdicSpace.Morphisms.FinitePresentation.Chart
import TauCeti.RingTheory.Huber.Padic.Basic
import TauCeti.AlgebraicGeometry.AdicSpace.Pullback.WeaklyFiniteType
import TauCeti.AlgebraicGeometry.AdicSpace.Pullback.Affinoid
import TauCeti.AlgebraicGeometry.AdicSpace.Pullback.Cover
import TauCeti.AlgebraicGeometry.AdicSpace.PreAdicSpace.GlueMorphisms
import TauCeti.AlgebraicGeometry.AdicSpace.PreAdicSpace.Gluing
import TauCeti.AlgebraicGeometry.AdicSpace.PreAdicSpace.Descent
import TauCeti.Geometry.RingedSpace.PresheafedSpace.Gluing
import TauCeti.Geometry.RingedSpace.PresheafedSpace.GlueMorphisms
import TauCeti.Geometry.RingedSpace.PresheafedSpace.Restrict
import TauCeti.AlgebraicGeometry.AdicSpace.Pullback.OpenImmersion
import TauCeti.RingTheory.Huber.TensorProduct.Plus
import TauCeti.RingTheory.Huber.ModuleTopology.FiniteAlgebra
import TauCeti.CategoryTheory.Adjunction.PushoutCocone
import TauCeti.RingTheory.Huber.TensorProduct.UniversalProperty
import TauCeti.RingTheory.Huber.Restricted.Gauss.Norm
import TauCeti.RingTheory.Huber.Restricted.OneVariable
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Groebner
import TauCeti.RingTheory.PowerSeries.Weierstrass.Ideal
import TauCeti.RingTheory.PowerSeries.Weierstrass.Preparation
import TauCeti.RingTheory.PowerSeries.GaussNorm.NearOne
import TauCeti.RingTheory.PowerSeries.Weierstrass.Division
import TauCeti.RingTheory.PowerSeries.GaussNorm.Estimates
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Radius
import TauCeti.RingTheory.MvPowerSeries.TateAlgebra.Module.Sum
import TauCeti.AlgebraicGeometry.AdicSpace.PreAdicSpace.LocallyOfFiniteType.OpenImmersion
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.MorphismSpectral
import TauCeti.Topology.Spectral.LocallyProConstructible
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.AdicHom
import TauCeti.RingTheory.Huber.Continuous.Coarsen
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.Rational.Topology
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.Rational.Cover
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.Empty
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.StandardCover.Topology
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.StandardCover.Basic
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.LaurentCover.Topology
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.Localization.LaurentCover.Topology
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.LaurentCover.Restrict
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.Localization.LaurentCover.Basic
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Rename
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.IsSheafFor
import TauCeti.Topology.Category.TopCommRingCat.Sheaf
import TauCeti.RingTheory.Huber.TopologicallyFiniteType.Adic
import TauCeti.AlgebraicGeometry.AdicSpace.PreAdicSpace.Affinoid.Complete.Basic
import TauCeti.RingTheory.Huber.LocalizationTopology.Iterated
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.StructurePresheaf.KanExtension
import TauCeti.CategoryTheory.Sites.DenseSubsite.Basic
import TauCeti.Geometry.RingedSpace.OpenImmersion
import TauCeti.RingTheory.Huber.ModuleTopology.Basic
import TauCeti.RingTheory.Huber.TopologicallyFiniteType.Discrete
import TauCeti.RingTheory.Huber.Adic
import TauCeti.RingTheory.Huber.TopologicallyFiniteType.Comp
import TauCeti.RingTheory.Huber.ClosedSubmodule
import TauCeti.RingTheory.Huber.DenseSubmodule
import TauCeti.RingTheory.Huber.Perturbation
import TauCeti.Topology.Algebra.Module.Noetherian
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Iterate.Basic
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Pair.QuotientMapping
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.Monomial
import TauCeti.RingTheory.Huber.WeightedRestrictedSeries.PowerBounded
import TauCeti.RingTheory.Huber.OpenMapping
import TauCeti.RingTheory.Huber.WeightedEval.Completion
import TauCeti.RingTheory.Huber.WeightedEval.Continuous
import TauCeti.RingTheory.Huber.WeightedEval.Mul
import TauCeti.Order.Filter.ZeroAndBoundedAtFilter
import TauCeti.AlgebraicGeometry.AdicSpace.PreAdicSpace.Affinoid.Comap
import TauCeti.AlgebraicGeometry.AdicSpace.PreAdicSpace.Affinoid.GlobalSections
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
import TauCeti.RingTheory.Huber.Continuous.OfCofinal
import TauCeti.RingTheory.Huber.Continuous.Valuation
import TauCeti.RingTheory.Valuation.ValuativeRel.Comap
import TauCeti.RingTheory.Valuation.ValuativeRel.Localization
import TauCeti.RingTheory.Huber.OpenIdeal
import TauCeti.RingTheory.Valuation.Integral.Basic
import TauCeti.Topology.Algebra.Nonarchimedean.Completion.Basic
import TauCeti.RingTheory.IntegralClosure.PowRelation
import TauCeti.RingTheory.AdicCompletion.Topology
import TauCeti.Geometry.RingedSpace.PresheafedSpace.HasColimits
import TauCeti.Geometry.RingedSpace.PresheafedSpace.MapPresheaf
import TauCeti.CategoryTheory.Sites.IsSheafForTrans
import TauCeti.CategoryTheory.Sites.IsSheafFor
import TauCeti.Topology.Sheaves.Functors
import TauCeti.RingTheory.Huber.Normed
import TauCeti.RingTheory.Huber.RingOfDefinition
import TauCeti.RingTheory.Huber.ZeroSequenceOfUnits
import TauCeti.Algebra.Ring.Submonoid
import TauCeti.Topology.Algebra.IsUniformGroup.Submodule
import TauCeti.Topology.Algebra.OpenMapping.Henkel
import TauCeti.Topology.Algebra.OpenMapping.Complete
import TauCeti.Topology.Algebra.OpenMapping.Sequence
import TauCeti.Topology.Algebra.OpenMapping.Basic
import TauCeti.Topology.Algebra.Group.Pointwise
import TauCeti.Topology.Algebra.Group.FirstCountable
import TauCeti.RingTheory.MvPowerSeries.Rescale
import TauCeti.Analysis.Normed.Ring.MulUnit
import TauCeti.RingTheory.MvPowerSeries.NormCoeff
import TauCeti.Analysis.Asymptotics.Lemmas
import TauCeti.RingTheory.Valuation.ValuativeRel.Basic
import TauCeti.Algebra.Order.Group.Subgroup
import TauCeti.RingTheory.Valuation.LtAddSubgroup
import TauCeti.RingTheory.IntegralClosure.IntegrallyClosed
import TauCeti.Topology.Algebra.Ring.Ideal
import TauCeti.RingTheory.AdicCompletion.Pow
import TauCeti.Algebra.CharP.LocalRing
import TauCeti.Topology.Algebra.Group.DenseRange
import TauCeti.Topology.Sets.Opens
import TauCeti.CategoryTheory.Sites.Continuous
import TauCeti.CategoryTheory.Sites.Linear
import TauCeti.CategoryTheory.Limits.Final
import TauCeti.CategoryTheory.Sites.Abelian.LocallySurjective
import TauCeti.LinearAlgebra.End.Split
import TauCeti.RingTheory.Polynomial.Ideal
import TauCeti.Algebra.Group.Submonoid.Defs
import TauCeti.RingTheory.Valuation.ValueGroupTransport
import TauCeti.Topology.Algebra.Nonarchimedean.AdicTopology.Basic
import TauCeti.RingTheory.PowerSeries.Basic
import TauCeti.RingTheory.MvPowerSeries.Rename
import TauCeti.RingTheory.MvPowerSeries.Basic
import TauCeti.Topology.Spectral.ConstructibleTopology
import TauCeti.Topology.Spectral.Prespectral
import TauCeti.Topology.Spectral.SpectralMap
import TauCeti.Topology.Algebra.Module.Finite
import TauCeti.Topology.Algebra.Nonarchimedean.Basic
import TauCeti.Topology.Algebra.Ring.Subring
import TauCeti.Topology.Algebra.TopologicallyNilpotent.Basic
import TauCeti.RingTheory.Ideal.Maps
import TauCeti.Algebra.Module.Submodule.Pointwise

/-!
# Examples for morphisms locally of finite type and locally of finite presentation

Examples: relative `p`-adic polydiscs, rational sections via `of_comp`, analytic-locus
upgrades, analytic base change, `ℤ →+* ZMod 6`, and `ℤ[X₀, X₁, …] →+* ℤ`.
-/

open CategoryTheory TopologicalSpace
open TauCeti TauCeti.Huber TauCeti.PreAdicSpace TauCeti.ValuationSpectrum TauCeti.AdicSpace

namespace FinitePresentationChecks

universe u

/-- Relative `p`-adic polydisc projection and rational-section right-cancellation via `of_comp`. -/
example (p : ℕ) [Fact p.Prime] (n : ℕ) (t : Fin n → (Pair.powerBounded ℚ_[p]).plus) :
    let S := Pair.powerBounded ℚ_[p]; let T := S.polydisc n
    have hn := (isStrictlyTopologicallyFiniteType_algebraMap (A := ℚ_[p]) n)
      |>.isTopologicallyFiniteType
    have := hn.isTateRing; have := hn.isStronglyNoetherian
    let hS := isSheafyForEveryPresentation_of_isStronglyNoetherian S.isRingOfIntegralElements
    let hT := isSheafyForEveryPresentation_of_isStronglyNoetherian T.isRingOfIntegralElements
    LocallyOfFinitePresentation (comapOfPair hS hT
        (S.weightedCompletionHom isWeightFamily_one_weight)) ∧
      (ofPair T hT).IsLocallyHuberStandard ∧ (ofPair T hT).IsLocallyNoetherian ∧
      LocallyOfFinitePresentation (comapOfPair hT hS
        (Pair.polydisc.evalHom (Pair.Hom.id S) t)) := by
  intro S T hn _ _ hS hT
  have hlfp := locallyOfFinitePresentation_comapOfPair_of_isTateRing hS hT
    (S.weightedCompletionHom isWeightFamily_one_weight)
    (S.isTopologicallyFiniteType_weightedCompletionHom (fun _ ↦ Set.finite_singleton 1)
      isWeightFamily_one_weight)
  have hsec : comapOfPair hT hS (Pair.polydisc.evalHom (Pair.Hom.id S) t) ≫
      comapOfPair hS hT (S.weightedCompletionHom isWeightFamily_one_weight) = 𝟙 (ofPair S hS) := by
    rw [← comapOfPair_comp hS hT hS, Pair.polydisc.evalHom_comp_weightedCompletionHom,
      comapOfPair_id]
  obtain ⟨P, hP, _⟩ := hS.exists_compatible_isSheaf
  have hStdS := (IsLocallyHuberStandard.spa P S.plus
    S.isRingOfIntegralElements.isPowerBounded_of_mem hP (hS.isSheaf P hP)).of_isOpenImmersion
    (ofPairIsoOfPresentation S hS P hP).hom
  exact ⟨hlfp, .of_locallyOfFinitePresentation hlfp, hlfp.isLocallyNoetherian_source,
    .of_comp (hsec.symm ▸ .id hStdS) hlfp.locallyOfFiniteType⟩

/-- Analytic-locus upgrade for morphisms locally of finite type into a locally noetherian target. -/
example {X Y : AdicSpace.{u}} {f : X ⟶ Y} (hf : LocallyOfFiniteType f)
    (hY : Y.IsLocallyNoetherian) : LocallyOfFinitePresentation hf.isAdic.analyticLocusMap :=
  hf.locallyOfFinitePresentation_analyticLocusMap hY

/-- Adic base change of `LocallyOfFinitePresentation` over a locally noetherian analytic target. -/
example {X Y S : AdicSpace.{u}} {f : X ⟶ S} {g : Y ⟶ S} [Limits.HasPullback f g]
    (hf : LocallyOfFinitePresentation f) (hg : IsAdic g) (hY : Y.IsLocallyNoetherian)
    (ha : Y.IsAnalytic) : LocallyOfFinitePresentation (Limits.pullback.snd f g) :=
  hY.locallyOfFinitePresentation_of_isPullback_of_isAnalytic (.of_hasPullback f g) hf hg ha

section Discrete
variable [TopologicalSpace ℤ] [DiscreteTopology ℤ] [IsTopologicalRing ℤ]
  (hZ : IsSheafyForEveryPresentation (Pair.discrete ℤ).plus)

/-- Discrete finite quotient `ℤ →+* ZMod 6`. -/
example [TopologicalSpace (ZMod 6)] [DiscreteTopology (ZMod 6)] [IsTopologicalRing (ZMod 6)]
    (hQ : IsSheafyForEveryPresentation (Pair.discrete (ZMod 6)).plus) :
    let φ := Pair.Hom.ofDiscrete (Int.castRingHom (ZMod 6))
    φ.IsTopologicallyFiniteType ∧ LocallyOfFinitePresentation (comapOfPair hZ hQ φ) := by
  intro φ
  have hft : φ.toRingHom.FiniteType := Pair.Hom.toRingHom_ofDiscrete (Int.castRingHom (ZMod 6)) ▸
    RingHom.FiniteType.of_surjective _ ZMod.intCast_surjective
  exact ⟨Pair.Hom.isTopologicallyFiniteType_iff_finiteType_discrete.mpr hft,
    (locallyOfFinitePresentation_comapOfPair_discrete_iff hZ hQ φ).mpr
      (RingHom.FinitePresentation.of_finiteType.mp hft)⟩

/-- Separation of `LocallyOfFiniteType` and `LocallyOfFinitePresentation` via
`ℤ[X₀, X₁, …] →+* ℤ`. -/
example [TopologicalSpace (MvPolynomial ℕ ℤ)] [DiscreteTopology (MvPolynomial ℕ ℤ)]
    [IsTopologicalRing (MvPolynomial ℕ ℤ)]
    (hR : IsSheafyForEveryPresentation (Pair.discrete (MvPolynomial ℕ ℤ)).plus) :
    let φ := Pair.Hom.ofDiscrete (MvPolynomial.constantCoeff : MvPolynomial ℕ ℤ →+* ℤ)
    φ.IsTopologicallyFiniteType ∧ LocallyOfFiniteType (comapOfPair hR hZ φ) ∧
      ¬ LocallyOfFinitePresentation (comapOfPair hR hZ φ) := by
  intro φ
  let aug : MvPolynomial ℕ ℤ →+* ℤ := MvPolynomial.constantCoeff
  have hsurj : Function.Surjective aug := fun m ↦ ⟨MvPolynomial.C m, by simp [aug]⟩
  have hft : φ.toRingHom.FiniteType :=
    Pair.Hom.toRingHom_ofDiscrete aug ▸ RingHom.FiniteType.of_surjective aug hsurj
  refine ⟨Pair.Hom.isTopologicallyFiniteType_iff_finiteType_discrete.mpr hft,
    (locallyOfFiniteType_comapOfPair_discrete_iff hR hZ φ).mpr hft, fun hlfp ↦ ?_⟩
  have hfp : aug.FinitePresentation := by
    simpa [φ] using (locallyOfFinitePresentation_comapOfPair_discrete_iff hR hZ φ).mp hlfp
  let _ : Algebra (MvPolynomial ℕ ℤ) ℤ := aug.toAlgebra
  have : Algebra.FinitePresentation (MvPolynomial ℕ ℤ) ℤ := hfp
  have hfg : (RingHom.ker aug).FG :=
    Algebra.FinitePresentation.ker_fG_of_surjective (Algebra.ofId (MvPolynomial ℕ ℤ) ℤ) hsurj
  rw [MvPolynomial.ker_constantCoeff] at hfg; exact MvPolynomial.not_fg_idealOfVars ℕ ℤ hfg

end Discrete

end FinitePresentationChecks
