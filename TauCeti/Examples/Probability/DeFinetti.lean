/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.Probability.DeFinetti
import Mathlib.Data.Nat.Choose.Multinomial
import TauCeti.Probability.Exchangeability
import TauCeti.Probability.Exchangeability.ConditionallyIID.DirectingMap
import TauCeti.Probability.Exchangeability.PathSpace.Exchangeable.Ergodic
import TauCeti.Probability.Exchangeability.PathSpace.Law.ZeroOne
import TauCeti.Probability.Exchangeability.PathSpace.HewittSavage
import TauCeti.Probability.DeFinetti.ViaL2.ConditionallyIID
import TauCeti.Probability.DeFinetti.ViaKoopman.CylinderMass
import TauCeti.Probability.DeFinetti.ViaKoopman.BlockFactorization
import TauCeti.Probability.DeFinetti.ViaKoopman.Decoupling
import TauCeti.Probability.Exchangeability.ConditionallyIID.Unique
import TauCeti.Probability.Exchangeability.ConditionallyIID.Moments
import TauCeti.Probability.Exchangeability.ConditionallyIID.WeakConvergence
import TauCeti.Probability.Exchangeability.ConditionallyIID.StrongLaw
import TauCeti.Probability.Exchangeability.MixedIID.Const
import TauCeti.Probability.Process.IIDMixture.Coding
import TauCeti.Probability.DeFinetti.Barycenter
import TauCeti.Probability.DeFinetti.Theorem
import TauCeti.Probability.DeFinetti.JointRectangle
import TauCeti.Probability.DeFinetti.ConditionalCommonEnding
import TauCeti.Probability.Process.Tail.ShiftInvariant
import TauCeti.Probability.DeFinetti.BlockFactorization
import TauCeti.Probability.DeFinetti.DirectingMeasure.Coord
import TauCeti.Probability.Process.Tail.ConditionalLaw.Integral
import TauCeti.MeasureTheory.Integral.ENNRealProd
import TauCeti.Probability.Exchangeability.MixedIID.Congr
import TauCeti.Probability.Exchangeability.ConditionallyIID.PathDisintegration
import TauCeti.Probability.Exchangeability.MixedIID.Mixture
import TauCeti.MeasureTheory.Group.CountableAction
import TauCeti.Probability.Exchangeability.Congr
import TauCeti.Probability.Exchangeability.FullyExchangeable
import TauCeti.Probability.Exchangeability.Contractability
import TauCeti.Probability.Exchangeability.IID
import TauCeti.Probability.Exchangeability.MixedIID.Implications
import TauCeti.Probability.Process.PathLaw.Shift
import TauCeti.Probability.Kernel.IonescuTulcea.Traj
import TauCeti.Probability.Kernel.IonescuTulcea.Maps
import TauCeti.Probability.Distributions.Multinomial.Measurability
import TauCeti.MeasureTheory.Constructions.BorelSpace.StdSimplex
import TauCeti.MeasureTheory.Measure.ProductKernel
import TauCeti.Probability.Kernel.Composition.MeasureCompProd
import TauCeti.Probability.Kernel.ProbabilityMeasure
import TauCeti.MeasureTheory.Group.Action
import TauCeti.Algebra.Order.BigOperators.Indicator
import TauCeti.MeasureTheory.MeasurableSpace.Pi.Basic
import TauCeti.Probability.Cdf
import TauCeti.Probability.ConditionalProbability
import TauCeti.MeasureTheory.Measure.Support
import TauCeti.MeasureTheory.Measure.Typeclasses.NullSingletonClass
import TauCeti.Data.List.Zip
import TauCeti.Data.Setoid.Basic

/-!
# Worked examples: the de Finetti public API

This file demonstrates the public de Finetti API available from the single facade import
`TauCeti.Probability.DeFinetti`. The initial bare references give a compact index of the principal
process predicates, implications, representation theorems, uniqueness results, and empirical
convergence statements.

The worked examples then use two complementary descriptions of an exchangeable law. The canonical
mixing-law example shows that an i.i.d. path law has a Dirac de Finetti measure. The two affine
examples show that a convex combination of two Dirac mixing laws corresponds exactly to the same
convex combination of the associated i.i.d. path laws, in both directions. Together they
illustrate how the representation theorem and its affine equivalence are used in concrete
calculations.

Further worked examples live with the objects they concern: the conditionally i.i.d. coin-flip
construction in `Exchangeability/ConditionallyIID/CoinFlips.lean`, the constant-witness
characterisation of i.i.d. in `ConditionallyIID/Const.lean`, and the stationary but
non-exchangeable 3-cycle in `Exchangeability/ThreeCycle.lean`.

The canonical mixing-law example rests on the uniqueness statement
`eq_deFinettiMeasure_of_pathLaw_eq_bind_infinitePi` together with the barycentre computation
`Measure.deFinettiBarycenter_dirac`; the affine examples rest on `deFinettiEquiv` and its values on
Dirac mixing laws and on convex combinations, in both directions. A reader adapting these
calculations to
another exchangeable law should start from those results.
-/

open MeasureTheory

open scoped ENNReal

namespace TauCeti

namespace Probability

-- The process predicates.
example := @Exchangeable
example := @FullyExchangeable
example := @Contractable
example := @MixedIIDWith
example := @MixedIID
example := @ConditionallyIIDWith
example := @ConditionallyIID

-- Relations between them.
example := @exchangeable_iff_fullyExchangeable
example := @Exchangeable.contractable
example := @MixedIID.exchangeable
example := @mixedIIDWith_of_conditionallyIIDWith
example := @mixedIID_of_conditionallyIID

-- The summits: unsuffixed is the martingale route, the suffixed ones name theirs.
example := @conditionallyIID_of_contractable
example := @conditionallyIID_of_exchangeable
example := @deFinetti
example := @deFinetti_equivalence
example := @deFinetti_RyllNardzewski_equivalence
example := @mixedIID_of_contractable
example := @deFinetti_viaL2
example := @deFinetti_viaKoopman

-- Representation, disintegration and uniqueness.
example := @ConditionallyIIDWith.jointPathLaw_eq_iidMixtureLaw
example := @deFinetti_mixture
example := @mixedIID_mixingLaw_unique
example := @conditionallyIID_ae_unique
example := @exchangeable_extreme_iff_iid

-- Empirical convergence, setwise and weak. The conditional statements are promised by the facade
-- imports `ConditionallyIID.StrongLaw` and `ConditionallyIID.WeakConvergence`, the de Finetti
-- endpoints by `DeFinetti.EmpiricalMeasure`, which re-exports neither conditional statement.
example := @ConditionallyIIDWith.tendsto_average_ae
example := @ConditionallyIIDWith.tendsto_empiricalMeasure_ae
example := @deFinetti_tendsto_empiricalMeasure_apply
example := @deFinetti_empiricalMeasure

/-! ### Using the canonical mixing law -/

section CanonicalMixture

variable {α : Type*} [MeasurableSpace α] [StandardBorelSpace α]

/-- An exchangeable process whose path law happens to be the i.i.d. law `P^{⊗ℕ}` has the point mass
at `P` as its de Finetti measure. -/
example {Ω : Type*} [MeasurableSpace Ω] [Nonempty α] {μ : Measure Ω} [IsProbabilityMeasure μ]
    {X : ℕ → Ω → α} (hX_meas : ∀ n, Measurable (X n)) (P : ProbabilityMeasure α)
    (hpath : pathLaw μ X = Measure.infinitePi fun _ : ℕ => (P : Measure α)) :
    (deFinettiMeasure μ X : Measure (ProbabilityMeasure α)) = Measure.dirac P :=
  congrArg ProbabilityMeasure.toMeasure
    (eq_deFinettiMeasure_of_pathLaw_eq_bind_infinitePi (π := ⟨Measure.dirac P, inferInstance⟩)
      hX_meas
      (by rw [hpath, ← Measure.deFinettiBarycenter_dirac P, Measure.deFinettiBarycenter_def,
        ProbabilityMeasure.coe_mk])).symm

end CanonicalMixture

/-! ### Using the affine correspondence -/

section Correspondence

variable {α : Type*} [MeasurableSpace α] [StandardBorelSpace α]

/-- The correspondence carries a two-point mixing law to the corresponding two-point mixture of
i.i.d. laws. The mixing law is built with `ProbabilityMeasure.convexComb`, not assumed. -/
example (P Q : ProbabilityMeasure α) {a b : ℝ≥0∞} (hab : a + b = 1) :
    ((deFinettiEquiv (ProbabilityMeasure.convexComb hab
          ⟨Measure.dirac P, inferInstance⟩ ⟨Measure.dirac Q, inferInstance⟩) :
        ProbabilityMeasure (ℕ → α)) : Measure (ℕ → α))
      = a • (Measure.infinitePi fun _ : ℕ => (P : Measure α))
        + b • (Measure.infinitePi fun _ : ℕ => (Q : Measure α)) :=
  (congrArg (fun r : {ρ : ProbabilityMeasure (ℕ → α) // ExchangeableLaw (ρ : Measure (ℕ → α))} =>
      ((r : ProbabilityMeasure (ℕ → α)) : Measure (ℕ → α)))
    (deFinettiEquiv_convexComb hab _ _)).trans (by
      rw [toMeasure_exchangeableLawConvexComb, deFinettiEquiv_dirac, deFinettiEquiv_dirac])

/-- Conversely, an exchangeable law that mixes two i.i.d. laws has the corresponding two-point
mixing law. This is the direction that uses de Finetti's theorem. -/
example (P Q : ProbabilityMeasure α) {a b : ℝ≥0∞} (hab : a + b = 1)
    {ρ₁ ρ₂ : {ρ : ProbabilityMeasure (ℕ → α) // ExchangeableLaw (ρ : Measure (ℕ → α))}}
    (hρ₁ : ((ρ₁ : ProbabilityMeasure (ℕ → α)) : Measure (ℕ → α))
      = Measure.infinitePi fun _ : ℕ => (P : Measure α))
    (hρ₂ : ((ρ₂ : ProbabilityMeasure (ℕ → α)) : Measure (ℕ → α))
      = Measure.infinitePi fun _ : ℕ => (Q : Measure α)) :
    ((deFinettiEquiv.symm (exchangeableLawConvexComb hab ρ₁ ρ₂) :
        ProbabilityMeasure (ProbabilityMeasure α)) : Measure (ProbabilityMeasure α))
      = a • Measure.dirac P + b • Measure.dirac Q := by
  rw [deFinettiEquiv_symm_convexComb, ProbabilityMeasure.toMeasure_convexComb,
    deFinettiEquiv_symm_eq_dirac P hρ₁, deFinettiEquiv_symm_eq_dirac Q hρ₂,
    ProbabilityMeasure.coe_mk, ProbabilityMeasure.coe_mk]

end Correspondence

end Probability

end TauCeti
