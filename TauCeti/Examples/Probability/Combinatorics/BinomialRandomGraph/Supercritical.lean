/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.Probability.Combinatorics.BinomialRandomGraph.EdgeProb
import TauCeti.Probability.Combinatorics.BinomialRandomGraph.Supercritical
import TauCeti.Probability.GaltonWatson.PoissonExtinction
import TauCeti.Probability.Combinatorics.BinomialRandomGraph.ComponentSize
import TauCeti.Probability.Distributions.Binomial.StochasticOrder
import TauCeti.Probability.StochasticOrder.LikelihoodRatio
import TauCeti.Probability.Combinatorics.BinomialRandomGraph.ExtensionWitness
import TauCeti.Probability.Combinatorics.BinomialRandomGraph.Basic
import TauCeti.Probability.Distributions.SetBernoulli
import TauCeti.Probability.Distributions.Bernoulli.Uniform
import TauCeti.Probability.StochasticOrder.Integral
import TauCeti.Probability.StochasticOrder.Basic
import TauCeti.Probability.Distributions.PoissonBinomial.Count
import TauCeti.Probability.GaltonWatson.FixedPoint
import TauCeti.Combinatorics.SimpleGraph.Exploration.Component
import TauCeti.Combinatorics.SimpleGraph.Measurable.Basic
import TauCeti.Probability.Kernel.IonescuTulcea.Traj
import TauCeti.Probability.Process.PathLaw.FiniteMarginals
import TauCeti.Probability.Kernel.IonescuTulcea.Maps
import TauCeti.Probability.Kernel.Composition.Power
import TauCeti.Probability.Moments.ConvolutionPower
import TauCeti.MeasureTheory.Function.LpSeminorm.EDist
import TauCeti.MeasureTheory.OptimalTransport.Existence.Basic
import TauCeti.MeasureTheory.OptimalTransport.Compactness
import TauCeti.MeasureTheory.OptimalTransport.Gluing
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

/-!
# Regression examples: component sizes in a supercritical binomial random graph

* For components of size `1` the binomial bound is `(1 - p) ^ (|V| - 1)`, the probability that a
  vertex is isolated.
* For `c > 1` the survival probability `ζ` of a Galton–Watson process with Poisson(`c`) offspring
  is positive, and for every `α < ζ` the graph `G(n, c/n)`, with `c/n` clipped to `[0, 1]`, has no
  component with between `K log n` and `α n` vertices, up to a probability `O(1/n)`.
-/

open Asymptotics Filter MeasureTheory Measure ProbabilityTheory Real SimpleGraph unitInterval
  TauCeti.Probability TauCeti.RandomGraph
open scoped NNReal

-- A vertex is isolated with probability at most `(1 - p) ^ (|V| - 1)`.
example {V : Type*} [Fintype V] (p : I) (v : V) :
    G(V, p).real {G | G.componentSize v = 1} ≤ (1 - p) ^ (Fintype.card V - 1) := by
  refine (ENNReal.toReal_mono (measure_ne_top _ _)
    (binomialRandom_componentSize_eq_le_binomial p v 1)).trans_eq ?_
  rw [← measureReal_def, Nat.sub_self, binomial_real_zero]
  simp

-- The gap in the component sizes of `G(n, c / n)`.
example {c : ℝ≥0} (hc : 1 < c) : ∃ ζ : ℝ, 0 < ζ ∧ 1 - ζ = exp (-(c * ζ)) ∧ ∀ α < ζ, ∃ K : ℝ, 0 < K ∧
    (fun n : ℕ ↦ G(Fin n, edgeProb c n).real
      {G | ∃ v, (G.componentSize v : ℝ) ∈ Set.Icc (K * log n) (α * n)}) =O[atTop]
    fun n : ℕ ↦ (n : ℝ) ^ (-1 : ℝ) := by
  obtain ⟨ζ, ⟨hζ0, hζ⟩, -⟩ := existsUnique_pos_one_sub_eq_exp_neg_mul hc
  refine ⟨ζ, hζ0, hζ, fun α hα ↦
    exists_isBigO_binomialRandom_real_exists_componentSize_mem_Icc hζ hα
      ((eventually_natCast_mul_edgeProb_eq c.coe_nonneg).mono fun _ ↦ Eq.ge) 1⟩
