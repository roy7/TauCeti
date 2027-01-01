/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.NumberTheory.NumberField.Countable
public import TauCeti.NumberTheory.NumberField.FinitePlace.Basic
public import TauCeti.RingTheory.DedekindDomain.FiniteAdeleRing.Haar
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import TauCeti.MeasureTheory.Measure.Haar.DistribChar.RestrictedProduct
import TauCeti.Topology.Algebra.RestrictedProduct.Matrix
import TauCeti.NumberTheory.LocalField.Haar.Character
import TauCeti.MeasureTheory.Measure.Haar.InfinitePi
import TauCeti.MeasureTheory.Measure.Haar.DistribChar.Matrix
import TauCeti.MeasureTheory.Measure.Haar.DistribChar
import TauCeti.MeasureTheory.Measure.Subtype
import TauCeti.Topology.Algebra.RestrictedProduct.Units
import TauCeti.RingTheory.DedekindDomain.FiniteAdeleRing.IntegralIdeal
import TauCeti.Topology.Algebra.RestrictedProduct.Away.Decomposition
import TauCeti.Topology.Algebra.RestrictedProduct.Finite
import TauCeti.Topology.Algebra.RestrictedProduct.ContinuousRng
import TauCeti.Topology.Algebra.RestrictedProduct.Sum
import TauCeti.Topology.MetricSpace.Polish.LocallyCompact
import TauCeti.Topology.Compactification.OnePoint.SecondCountable
import TauCeti.Topology.MetricSpace.Polish.OpenEmbedding
import TauCeti.RingTheory.DedekindDomain.Countable
import TauCeti.RingTheory.Noetherian.Countable
import TauCeti.Topology.Algebra.RestrictedProduct.SecondCountable
import TauCeti.Topology.Algebra.RestrictedProduct.TopologicalSpace
import TauCeti.RingTheory.DedekindDomain.AdicValuation.Completion
import TauCeti.Topology.Algebra.ValuationSubring
import TauCeti.Analysis.SpecialFunctions.Log.Summable
import TauCeti.Topology.Algebra.Algebra.Subalgebra
import TauCeti.Topology.Bases
import TauCeti.MeasureTheory.Constructions.BorelSpace.Basic
import TauCeti.MeasureTheory.Measure.Haar.Unique
import TauCeti.RingTheory.Valuation.Integers
import TauCeti.NumberTheory.LocalField.NormedField
import TauCeti.Data.Int.WithZero
import TauCeti.RingTheory.Valuation.AbsoluteValue
import TauCeti.Topology.Algebra.IsOpenUnits
import TauCeti.RingTheory.Henselian.Basic
import TauCeti.LinearAlgebra.Submodule.Basic
import TauCeti.Topology.Algebra.Group.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Diagonal.Basic
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.RingTheory.Valuation.Basic
import TauCeti.Algebra.GroupWithZero.Range
import TauCeti.Algebra.Group.Equiv.Pi
import TauCeti.Data.Finset.Pi
import TauCeti.Logic.Function.Extend
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.Logic.Equiv.Pi

/-!
# Checks for the normalized Haar measure on the finite adeles

Checks of the additive Haar measure `μ_f` on the finite adeles `𝔸_{K,f}` of a number field `K`,
normalized to give `∏_v 𝒪_v` mass one:

* for a nonzero ideal `𝔞` of `𝓞 K`, the closure of `𝔞` in `∏_v 𝒪_v` has measure
  `(Ideal.absNorm 𝔞)⁻¹`;
* `μ_f` is not a finite measure.
-/

public section

open MeasureTheory Measure IsDedekindDomain FiniteAdeleRing NumberField
open scoped ENNReal

namespace TauCeti.Examples

variable (K : Type*) [Field K] [NumberField K]

/-- For a nonzero ideal `𝔞` of `𝓞 K`, the closure of `𝔞` in the integral finite adeles has
measure `(Ideal.absNorm 𝔞)⁻¹` for the Haar measure giving them mass one. -/
example {𝔞 : Ideal (𝓞 K)} (h𝔞 : 𝔞 ≠ ⊥) :
    addHaarMeasure (integralAdelesPositiveCompacts (𝓞 K) K)
        (((↑) : integralAdeles (𝓞 K) K → FiniteAdeleRing (𝓞 K) K) ''
          (completedIdeal K 𝔞 : Set (integralAdeles (𝓞 K) K))) =
      (Ideal.absNorm 𝔞 : ℝ≥0∞)⁻¹ := by
  have := Ring.HasFiniteQuotients.finiteQuotient h𝔞
  rw [Ideal.absNorm_eq_natCard]
  exact addHaarMeasure_image_completedIdeal h𝔞

/-- The normalized Haar measure on the finite adeles is not a finite measure. -/
example : addHaarMeasure (integralAdelesPositiveCompacts (𝓞 K) K) Set.univ = ∞ :=
  addHaar_univ_eq_top _

end TauCeti.Examples
