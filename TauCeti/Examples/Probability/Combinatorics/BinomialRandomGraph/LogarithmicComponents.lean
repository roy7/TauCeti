/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Probability.Combinatorics.BinomialRandomGraph.LogarithmicComponents
import TauCeti.Probability.Combinatorics.BinomialRandomGraph.EdgeProb
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.MeasureTheory.Covering.Besicovitch
import TauCeti.Probability.Combinatorics.BinomialRandomGraph.TotalProgeny
import TauCeti.Probability.Combinatorics.BinomialRandomGraph.ComponentSize
import TauCeti.Probability.Distributions.Binomial.StochasticOrder
import TauCeti.Probability.StochasticOrder.LikelihoodRatio
import TauCeti.Probability.GaltonWatson.ProgenyTail
import TauCeti.Probability.Combinatorics.BinomialRandomGraph.ExtensionWitness
import TauCeti.Probability.Combinatorics.BinomialRandomGraph.Basic
import TauCeti.Probability.Distributions.SetBernoulli
import TauCeti.Probability.Distributions.Bernoulli.Uniform
import TauCeti.Probability.StochasticOrder.Integral
import TauCeti.Probability.StochasticOrder.Basic
import TauCeti.Probability.Distributions.PoissonBinomial.Count
import TauCeti.Probability.RandomWalk.HittingTime
import TauCeti.MeasureTheory.Group.Convolution.Nat
import TauCeti.Probability.Distributions.Poisson.ConvolutionPower
import TauCeti.Probability.Distributions.Poisson.Sum
import TauCeti.Probability.GaltonWatson.FixedPoint
import TauCeti.Combinatorics.SimpleGraph.Exploration.Component
import TauCeti.Probability.Exchangeability.IID
import TauCeti.Probability.Exchangeability.MixedIID.Implications
import TauCeti.Combinatorics.SimpleGraph.Measurable.Basic
import TauCeti.Combinatorics.Enumerative.CycleLemma
import TauCeti.Probability.MarkovChain.MarkovProperty
import TauCeti.Probability.Process.PathLaw.Shift
import TauCeti.Probability.Kernel.IonescuTulcea.Traj
import TauCeti.Probability.Process.PathLaw.FiniteMarginals
import TauCeti.Probability.Kernel.IonescuTulcea.Maps
import TauCeti.Probability.Kernel.Composition.Power
import TauCeti.Probability.Moments.ConvolutionPower
import TauCeti.Probability.Process.PathLaw.Filtration
import TauCeti.MeasureTheory.Function.LpSeminorm.EDist
import TauCeti.MeasureTheory.OptimalTransport.Existence.Basic
import TauCeti.MeasureTheory.OptimalTransport.Compactness
import TauCeti.MeasureTheory.OptimalTransport.Gluing
import TauCeti.MeasureTheory.Measure.ProductKernel
import TauCeti.Topology.EMetricSpace.Rpow
import TauCeti.Probability.Kernel.Composition.MeasureCompProd
import TauCeti.MeasureTheory.Measure.LowerSemicontinuousLintegral
import TauCeti.MeasureTheory.Function.Lusin
import TauCeti.Probability.Independence.ConvolutionPower
import TauCeti.Probability.ProductMeasure
import TauCeti.Probability.Independence.DisjointBlocks
import TauCeti.Probability.Distributions.Binomial.Basic
import TauCeti.Probability.Moments.Basic
import TauCeti.Probability.Moments.IntegrableExpMul
import TauCeti.MeasureTheory.Group.Convolution.LIntegral
import TauCeti.MeasureTheory.Integral.LayerCake
import TauCeti.MeasureTheory.PiSystem
import TauCeti.MeasureTheory.Measure.Decomposition.Lebesgue
import TauCeti.Analysis.Analytic.OfScalars
import TauCeti.MeasureTheory.MeasurableSpace.Pi.Basic
import TauCeti.Data.ENNReal.Mul
import TauCeti.MeasureTheory.Function.Monotone
import TauCeti.MeasureTheory.Function.Lp.LIntegralRpow
import TauCeti.MeasureTheory.Measure.Lebesgue.Basic
import TauCeti.Order.Interval.Set.UnorderedInterval
import TauCeti.Probability.Cdf
import TauCeti.MeasureTheory.Measure.Prod
import TauCeti.MeasureTheory.Measure.Typeclasses.Finite
import TauCeti.Combinatorics.SimpleGraph.Connectivity.Connected
import TauCeti.Data.Sym.Sym2
import TauCeti.Algebra.BigOperators.Finset.Periodic

/-!
# Regression example: logarithmic components of `G(n, c / n)` are expected

Let `c > 0` and `a (c - 1 - log c) < 1`. The expected number of vertices of `G(n, c / n)` in
components with at least `a log n` vertices tends to infinity. The edge probability `c / n` is
clipped to `[0, 1]`, which matters only for `n < c`, and the threshold `a log n` is a real number.
-/

public section

open Filter Finset MeasureTheory ProbabilityTheory Real SimpleGraph
open scoped Topology

namespace TauCeti.Examples.BinomialRandomGraph

example {a c : ℝ} (hc : 0 < c) (ha : a * (c - 1 - log c) < 1) :
    Tendsto (fun n : ℕ ↦ ∫ G, (#{v | a * log n ≤ G.componentSize v} : ℝ)
      ∂G(Fin n, TauCeti.RandomGraph.edgeProb c n)) atTop atTop := by
  have hmean := TauCeti.RandomGraph.tendsto_natCast_mul_edgeProb hc.le
  -- Choose `a' > max a 0` and `b < 1` with `a' (c - 1 - log c) < b`.
  have : 0 ≤ c - 1 - log c := sub_nonneg.2 (log_le_sub_one_of_pos hc)
  obtain ⟨a', ha', haa'⟩ : ∃ a', a' * (c - 1 - log c) < 1 ∧ max a 0 < a' :=
    ((((continuous_mul_const (c - 1 - log c)).continuousAt.eventually_lt_const
      (show max a 0 * (c - 1 - log c) < 1 by
        rcases max_cases a 0 with h | h <;> rw [h.1] <;> linarith)).filter_mono
      nhdsWithin_le_nhds).and (self_mem_nhdsWithin (s := Set.Ioi _))).exists
  obtain ⟨b, hb, hb1⟩ := exists_between ha'
  have hlog : Tendsto (fun n : ℕ ↦ log n) atTop atTop :=
    tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  refine tendsto_atTop_mono' atTop ?_
    ((tendsto_rpow_atTop (sub_pos.2 hb1)).comp tendsto_natCast_atTop_atTop)
  have hgap : 0 < a' - max a 0 := sub_pos.2 haa'
  filter_upwards [eventually_rpow_le_integral_card_le_componentSize hc hmean hb,
    (hlog.const_mul_atTop hgap).eventually_ge_atTop 1, hlog.eventually_ge_atTop 0]
    with n hn h1 _
  have hle : a * log n ≤ max a 0 * log n := by gcongr; exact le_max_left a 0
  have hceil : (⌈max a 0 * log n⌉₊ : ℝ) ≤ a' * log n := by
    have := Nat.ceil_lt_add_one (a := max a 0 * log n) (by positivity)
    linarith
  refine (hn _ hceil).trans (integral_mono .of_finite .of_finite fun G ↦ ?_)
  simp only [Nat.cast_le]
  exact card_le_card (monotone_filter_right _ fun v _ hv ↦ hle.trans (Nat.ceil_le.1 hv))

end TauCeti.Examples.BinomialRandomGraph
