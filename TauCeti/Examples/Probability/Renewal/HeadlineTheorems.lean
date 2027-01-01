/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Probability.Renewal.CentralLimitTheorem
public import TauCeti.Probability.Renewal.Excess.Limit
public import TauCeti.Probability.Renewal.KeyTheorem
public import TauCeti.Probability.Renewal.Lattice.Blackwell
import Mathlib.Algebra.Order.Floor.Semifield
import TauCeti.Probability.Renewal.Excess.Escape
import TauCeti.Probability.Renewal.Excess.CountBound
import TauCeti.Probability.Renewal.InfiniteMean
import TauCeti.Probability.Renewal.Blackwell
import TauCeti.Probability.Renewal.Compactness
import TauCeti.Probability.Renewal.Translate.Limit
import TauCeti.Probability.Renewal.Translate.Bounds
import TauCeti.MeasureTheory.Measure.Tight.ExponentialWeight
import TauCeti.Probability.Renewal.HarmonicMeasure
import TauCeti.Probability.Renewal.VagueLimit
import TauCeti.Probability.Renewal.LimitCoefficient
import TauCeti.Probability.Renewal.IntervalLimit
import TauCeti.Probability.Renewal.StepApproximation
import TauCeti.Probability.Renewal.Truncation
import TauCeti.MeasureTheory.Integral.Convolution.Tail
import TauCeti.Probability.Renewal.LocalBound
import TauCeti.Probability.Renewal.Countdown.Convergence
import TauCeti.Probability.Renewal.Countdown.Invariant
import TauCeti.Probability.Renewal.Countdown.Returns
import TauCeti.Probability.Renewal.Countdown.Period
import TauCeti.Probability.Renewal.Lattice.Mass
import TauCeti.Probability.Renewal.Lattice.Gap
import TauCeti.Probability.Renewal.Countdown.Mass
import TauCeti.Probability.Renewal.Nat
import TauCeti.Probability.Renewal.PositiveIncrements
import TauCeti.Probability.Renewal.Lattice.Renewal
import TauCeti.Probability.Renewal.GapMean
import TauCeti.MeasureTheory.Group.ChoquetDeny
import TauCeti.Probability.Renewal.Moments
import TauCeti.Probability.MarkovChain.Pointwise
import TauCeti.Probability.MarkovChain.Product.Limits
import TauCeti.Probability.MarkovChain.Occupation.Bounds
import TauCeti.Probability.MarkovChain.Equilibrium
import TauCeti.Probability.MarkovChain.Coupling.Convergence
import TauCeti.Probability.Process.HittingTime.Meeting
import TauCeti.Probability.MarkovChain.Product.Basic
import TauCeti.Probability.MarkovChain.Transient.Occupation
import TauCeti.Probability.Kernel.Composition.ParallelComp
import TauCeti.Probability.MarkovChain.Occupation
import TauCeti.Probability.MarkovChain.EntranceLimits
import TauCeti.Probability.MarkovChain.ReturnGaps
import TauCeti.Probability.Process.Occupation
import TauCeti.Probability.Process.ReturnGapRenewal
import TauCeti.Probability.Renewal.StrongLaw
import TauCeti.Probability.Kernel.Composition.TotalVariation
import TauCeti.Probability.Kernel.ClosedClass.Invariance
import TauCeti.Probability.MarkovChain.ClosedClass
import TauCeti.Probability.MarkovChain.FiniteEntrance
import TauCeti.Basic.NNReal.Interval
import TauCeti.Analysis.SpecificLimits.MovingAverage
import TauCeti.Probability.Process.HittingTime.Orbit
import TauCeti.Probability.MarkovChain.Visits
import TauCeti.Probability.MarkovChain.StrongMarkov.Basic
import TauCeti.Probability.MarkovChain.StrongMarkov.Process
import TauCeti.Probability.MarkovChain.MarkovProperty
import TauCeti.Probability.Process.SuccessorArray
import TauCeti.Data.Nat.Nth
import TauCeti.MeasureTheory.MeasurableSpace.Eval
import TauCeti.Probability.Process.PathLaw.Shift
import TauCeti.Probability.MarkovChain.Reachability
import TauCeti.Probability.Kernel.IonescuTulcea.Traj
import TauCeti.Probability.Process.PathLaw.FiniteMarginals
import TauCeti.Probability.Kernel.IonescuTulcea.Maps
import TauCeti.Probability.Kernel.Composition.Power
import TauCeti.Probability.StrongLaw
import TauCeti.Probability.Process.PathLaw.Filtration
import TauCeti.Probability.Kernel.Composition.MeasureCompProd
import TauCeti.MeasureTheory.Group.Convolution.MeasureSupport
import TauCeti.MeasureTheory.Measure.TotalVariation.Basic
import TauCeti.MeasureTheory.VectorMeasure.Decomposition.Jordan
import TauCeti.Probability.Process.StoppedValue.Basic
import TauCeti.MeasureTheory.Integral.Bind
import TauCeti.MeasureTheory.Measure.Vague
import TauCeti.Probability.Independence.ConvolutionPower
import TauCeti.Probability.Independence.DisjointBlocks
import TauCeti.MeasureTheory.Measure.Portmanteau
import TauCeti.MeasureTheory.Measure.Prokhorov
import TauCeti.MeasureTheory.Measure.ProbabilityMeasure.Cdf
import TauCeti.Analysis.SumIntegralComparisons
import TauCeti.Probability.Moments.Basic
import TauCeti.Data.ENat.ENNReal
import TauCeti.MeasureTheory.Group.Convolution.LIntegral
import TauCeti.MeasureTheory.Integral.LayerCake
import TauCeti.MeasureTheory.Integral.Lebesgue.Encard
import TauCeti.Data.Set.Countable
import TauCeti.NumberTheory.FrobeniusNumber
import TauCeti.MeasureTheory.Constructions.BorelSpace.Basic
import TauCeti.MeasureTheory.MeasurableSpace.Pi.Basic
import TauCeti.Topology.Algebra.InfiniteSum.ENNReal
import TauCeti.Probability.Cdf
import TauCeti.MeasureTheory.Measure.Dirac
import TauCeti.MeasureTheory.Measure.Typeclasses.Finite
import TauCeti.Probability.ConditionalProbability
import TauCeti.MeasureTheory.Measure.Support
import TauCeti.MeasureTheory.Measure.Typeclasses.NullSingletonClass
import TauCeti.Data.List.Zip

/-!
# Examples: the renewal limit theorems in elementary form

The library states its renewal limit theorems through named notions: lattice spans
`MeasureTheory.Measure.IsLatticeSpan`, the bundled predicate of maximality
`IsGreatest {b | μ.IsLatticeSpan b} a`, the renewal measure with its artificial atom at zero
removed as `U - δ₀`, and the equilibrium excess law. This file restates the main renewal limit
theorems with these notions written out by hand, in the form a textbook gives them, and checks
that each follows from the library.

A law `μ` on `ℝ≥0` has span `a` when `a > 0` and `μ` is carried by the multiples `{0, a, 2a, …}`
of `a`; it is lattice when it has a span. The limits in Blackwell's theorems and the key renewal
theorem use `(𝔼 μ)⁻¹` computed in `ℝ≥0∞` and then cast to `ℝ`; the limit for the excess life uses
`m.toReal⁻¹`, the mean cast to `ℝ` and then inverted. Both are zero for an infinite mean.

* The central limit theorem for renewal counts.
* Blackwell's renewal theorem for a lattice law, along the multiples of its maximal span.
* Blackwell's renewal theorem for a nonlattice law, over windows `(t, t + h]`.
* The key renewal theorem, for convolution against `μ ∗ U = U - δ₀`.
* The limiting law `m⁻¹ ∫₀ˣ P(T > s) ds` of the excess life, for a nonlattice law of mean `m`.

## References

* William Feller, *An Introduction to Probability Theory and Its Applications*, vol. II,
  second edition (1971), Chapter XI.
-/

public section

open MeasureTheory ProbabilityTheory Filter Set TauCeti.Probability
open scoped ENNReal NNReal Topology

namespace TauCeti.Examples.RenewalHeadlineTheorems

/-- **The central limit theorem for renewal counts.** For independent identically distributed
increments with mean `m` and variance `σ² > 0`, the normalized count
`(N_t - t / m) / (σ √(t / m³))` converges in distribution to a standard Gaussian as `t → ∞`.
Mathlib's `variance` is zero for an increment of infinite variance, so `σ² > 0` already forces a
finite second moment. -/
example {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    (P : Measure Ω) [IsProbabilityMeasure P] (P' : Measure Ω') [IsProbabilityMeasure P']
    (T : ℕ → Ω → ℝ≥0) (hindep : iIndepFun T P) (hid : ∀ n, IdentDistrib (T n) (T 0) P P)
    (hvar : 0 < variance (fun ω => (T 0 ω : ℝ)) P)
    {Z : Ω' → ℝ} (hZ : HasLaw Z (gaussianReal 0 1) P') :
    TendstoInDistribution
      (fun (t : ℝ≥0) ω =>
        ((renewalCountNat T t ω : ℝ) - t / P[fun ω => (T 0 ω : ℝ)]) /
          (Real.sqrt (variance (fun ω => (T 0 ω : ℝ)) P) *
            Real.sqrt (t / P[fun ω => (T 0 ω : ℝ)] ^ 3)))
      atTop Z (fun _ => P) P' :=
  tendstoInDistribution_renewalCountNat_sub_div hZ hindep hid hvar.ne'

/-- **Blackwell's renewal theorem, lattice case.** If `a` is the maximal span of the increment
law `μ`, the renewal function grows over `(a n, a (n + 1)]` by `a / 𝔼 μ` in the limit, read as
zero for infinite mean. -/
example (μ : Measure ℝ≥0) [IsProbabilityMeasure μ] {a : ℝ≥0}
    (ha : 0 < a ∧ ∀ᵐ x ∂μ, ∃ n : ℕ, x = n * a)
    (hmax : ∀ b : ℝ≥0, (0 < b ∧ ∀ᵐ x ∂μ, ∃ n : ℕ, x = n * b) → b ≤ a) :
    Tendsto (fun n : ℕ =>
        (μ.renewalFunction (a * (n + 1))).toReal - (μ.renewalFunction (a * n)).toReal)
      atTop (𝓝 (a * (∫⁻ x, (x : ℝ≥0∞) ∂μ)⁻¹.toReal)) := by
  have ha' : μ.IsLatticeSpan a := by
    simpa only [Measure.isLatticeSpan_iff, mem_range, eq_comm] using ha
  have h := ha'.tendsto_renewalFunction_succ_mul_sub
    ⟨ha', fun b (hb : μ.IsLatticeSpan b) => hmax b (by
      simpa only [Measure.isLatticeSpan_iff, mem_range, eq_comm] using hb)⟩
  simpa only [mul_comm a, Nat.cast_add, Nat.cast_one] using h

/-- **Blackwell's renewal theorem, nonlattice case.** For an increment law `μ` carried by no
lattice `aℕ` and every `h ≥ 0`, the renewal function grows over `(t, t + h]` by `h / 𝔼 μ` in the
limit `t → ∞`, read as zero for infinite mean. -/
example (μ : Measure ℝ≥0) [IsProbabilityMeasure μ]
    (hμ : ¬ ∃ a : ℝ≥0, 0 < a ∧ ∀ᵐ x ∂μ, ∃ n : ℕ, x = n * a) (h : ℝ≥0) :
    Tendsto (fun t : ℝ≥0 =>
        (μ.renewalFunction (t + h)).toReal - (μ.renewalFunction t).toReal)
      atTop (𝓝 (h * (∫⁻ x, (x : ℝ≥0∞) ∂μ)⁻¹.toReal)) := by
  have hNL : ¬ μ.IsLattice := by
    simpa only [Measure.isLattice_iff, Measure.isLatticeSpan_iff, mem_range, eq_comm] using hμ
  simpa only [mul_comm] using μ.tendsto_renewalFunction_add_sub hNL h

/-- **The key renewal theorem.** For an increment law `μ` carried by no lattice, with renewal
measure `U`, and a nonincreasing Lebesgue-integrable `h` on the half-line, which is then
nonnegative, the convolution of `h` with `U - δ₀ = μ ∗ U` converges to `(𝔼 μ)⁻¹ ∫₀^∞ h`, read as
zero for infinite mean. -/
example (μ : Measure ℝ≥0) [IsProbabilityMeasure μ]
    (hμ : ¬ ∃ a : ℝ≥0, 0 < a ∧ ∀ᵐ x ∂μ, ∃ n : ℕ, x = n * a)
    {h : ℝ≥0 → ℝ} (hmono : Antitone h)
    (hint : IntegrableOn (fun s : ℝ => h s.toNNReal) (Ici 0)) :
    Tendsto (fun t => renewalConv h (μ ∗ μ.renewalMeasure) t) atTop
      (𝓝 ((∫⁻ x, (x : ℝ≥0∞) ∂μ)⁻¹.toReal * ∫ s in Ici (0 : ℝ), h s.toNNReal)) := by
  have hNL : ¬ μ.IsLattice := by
    simpa only [Measure.isLattice_iff, Measure.isLatticeSpan_iff, mem_range, eq_comm] using hμ
  rw [← Measure.renewalMeasure_sub_dirac, integral_Ici_eq_integral_Ioi]
  exact μ.tendsto_renewalConv_sub_dirac hNL hmono (hint.mono_set Ioi_subset_Ici_self)

/-- **The limiting law of the excess life.** For independent identically distributed increments
whose law is carried by no lattice and has mean `m`, the excess `E_t` at time `t` satisfies
`P(E_t ≤ x) → m⁻¹ ∫₀ˣ P(T > s) ds` for every `x ≥ 0`. No finiteness of `m` is needed: for
infinite mean, `m.toReal⁻¹ = 0` and the excess escapes to infinity. -/
example {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (T : ℕ → Ω → ℝ≥0) (hindep : iIndepFun T P) (hid : ∀ n, IdentDistrib (T n) (T 0) P P)
    (hlat : ¬ ∃ a : ℝ≥0, 0 < a ∧ ∀ᵐ x ∂P.map (T 0), ∃ n : ℕ, x = n * a)
    (x : ℝ≥0) :
    Tendsto (fun t : ℝ≥0 => P.real {ω | renewalExcess T t ω ≤ x}) atTop
      (𝓝 ((∫⁻ ω, (T 0 ω : ℝ≥0∞) ∂P).toReal⁻¹ *
        ∫ s in (0 : ℝ)..(x : ℝ), P.real {ω | s < (T 0 ω : ℝ)})) := by
  have hNL : ¬ (P.map (T 0)).IsLattice := by
    simpa only [Measure.isLattice_iff, Measure.isLatticeSpan_iff, mem_range, eq_comm] using hlat
  rw [intervalIntegral.integral_of_le x.coe_nonneg, ← ENNReal.toReal_inv]
  exact tendsto_measureReal_renewalExcess_le_integral_tail hindep hid hNL x

end TauCeti.Examples.RenewalHeadlineTheorems
