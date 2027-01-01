/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.NumberTheory.NumberField.Global.AdelicPoints.NormOne
public import TauCeti.RepresentationTheory.Automorphic.RightTranslation
public import TauCeti.RepresentationTheory.Continuous.StronglyContinuous
public import Mathlib.Basic.SetLike.Basic
public import Mathlib.Algebra.Opposites
import TauCeti.MeasureTheory.Function.Lp.Operator.Integral.Kernel.Feature
import TauCeti.NumberTheory.NumberField.Global.AdelicPoints.Discrete
import TauCeti.Topology.Algebra.PointTopology.Prod
import TauCeti.MeasureTheory.Constructions.BorelSpace.OrbitQuotient
import TauCeti.MeasureTheory.Function.Lp.Operator.Integral.HilbertSchmidt
import TauCeti.Analysis.InnerProductSpace.L2.Product
import TauCeti.RepresentationTheory.Continuous.Unitary.VonNeumann
import TauCeti.Topology.Algebra.InfiniteSum.Automorphize
import TauCeti.MeasureTheory.Function.Lp.Operator.Integral.Basic
import TauCeti.Topology.Algebra.RestrictedProduct.Units
import TauCeti.NumberTheory.NumberField.Global.Adeles.Discrete
import TauCeti.Topology.Algebra.RestrictedProduct.TopologicalSpace
import TauCeti.RingTheory.DedekindDomain.AdicValuation.Completion
import TauCeti.Topology.Algebra.ValuationSubring
import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.HilbertSchmidt
import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.Schmidt
import TauCeti.Analysis.InnerProductSpace.Schmidt
import TauCeti.Analysis.InnerProductSpace.OrthogonalFamily
import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.KyFan
import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.Adjoint
import TauCeti.Analysis.Fredholm.Adjoint
import TauCeti.Analysis.Fredholm.ClosedRange
import TauCeti.Analysis.Fredholm.Basic
import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.Compact
import TauCeti.Analysis.Normed.Operator.Compact.Finite.Rank
import TauCeti.Algebra.Module.LinearMap.Index
import TauCeti.Topology.Algebra.Group.DiscontinuousSubgroup
import TauCeti.RingTheory.AdjoinRoot.Factors
import TauCeti.RingTheory.AdjoinRoot.ChineseRemainder
import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.EckartYoung
import TauCeti.Topology.Algebra.Algebra.Subalgebra
import TauCeti.NumberTheory.NumberField.Global.Places.Basic
import TauCeti.RingTheory.DedekindDomain.ValuationOfNeZero
import TauCeti.Analysis.InnerProductSpace.Trace.Free
import TauCeti.Analysis.InnerProductSpace.Trace.Projection
import TauCeti.Algebra.Order.BigOperators.Majorization.AddSingle
import TauCeti.Analysis.InnerProductSpace.Parseval
import TauCeti.Analysis.InnerProductSpace.SingularValues
import TauCeti.Analysis.InnerProductSpace.RangeProjection
import TauCeti.Analysis.InnerProductSpace.Adjoint
import TauCeti.Data.Finsupp.Antitone
import TauCeti.Data.Finsupp.Card
import TauCeti.LinearAlgebra.Eigenspace.Comp
import TauCeti.Analysis.InnerProductSpace.Spectrum
import TauCeti.Analysis.InnerProductSpace.HilbertBasis.Basic
import TauCeti.Data.Fin.Tuple.Sort
import TauCeti.Analysis.InnerProductSpace.CourantFischer.Basic
import TauCeti.Analysis.InnerProductSpace.Orthonormal.Coordinates
import TauCeti.LinearAlgebra.Complex.Realification.Index
import TauCeti.Analysis.Normed.Order.PositiveLinearMap
import TauCeti.MeasureTheory.Integral.Prod.Basic
import TauCeti.MeasureTheory.Integral.PiSystem
import TauCeti.MeasureTheory.Measure.Typeclasses.Finite
import TauCeti.Analysis.InnerProductSpace.Projection.Basic
import TauCeti.Analysis.InnerProductSpace.Positive.Basic
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.GroupTheory.QuotientGroup.PowMonoidHom
import TauCeti.Topology.Algebra.Group.DiscreteSubgroup
import TauCeti.RingTheory.Henselian.Basic
import TauCeti.LinearAlgebra.Dimension.Submodule
import TauCeti.LinearAlgebra.Eigenspace.Anticommute
import TauCeti.LinearAlgebra.Submodule.Basic
import TauCeti.Topology.Homeomorph.Pi
import TauCeti.RepresentationTheory.Irreducible
import TauCeti.RepresentationTheory.Subrepresentation
import TauCeti.LinearAlgebra.Pi.Map
import TauCeti.Topology.Algebra.PointTopology.Separation
import TauCeti.Algebra.AlgebraicGroup.Product
import TauCeti.Topology.Algebra.PointTopology.Group
import TauCeti.Algebra.Polynomial.Laurent.Augmentation
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Point.Action
import TauCeti.RingTheory.TensorProduct.AlgEquiv
import TauCeti.Algebra.Group.Subgroup.FiniteRange
import TauCeti.Algebra.Module.LocalizedModule.BaseChange
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.IsBaseChange
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Naturality
import TauCeti.Algebra.Module.Submodule.OrbitRelQuotient
import TauCeti.LinearAlgebra.Quotient.Prod
import TauCeti.Topology.Algebra.GroupAction.Quotient
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.Data.Setoid.Basic
import TauCeti.Algebra.MvPolynomial.Lift
import TauCeti.Topology.Algebra.MvPolynomial.Aeval
import TauCeti.Algebra.BigOperators.Finprod
import TauCeti.Algebra.Coalgebra.Convolution
import TauCeti.RingTheory.TensorProduct.LiftEquiv
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.Algebra.Coalgebra.BaseChange
import TauCeti.Algebra.Algebra.Hom
import TauCeti.LinearAlgebra.Trace.Basic
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Checks: discrete decomposition of `L²` of an adelic quotient

Let `G = Spec H` be an affine group of finite type over a number field `K` such that the quotient
`G(K) \ G(𝔸_K)¹` of the norm-one adelic points is compact. The general results on `L²(Γ \ G)` for a
cocompact discrete subgroup apply to it:

* `L²(G(K) \ G(𝔸_K)¹)` is a Hilbert direct sum of closed irreducible subrepresentations;
* among pairwise orthogonal subrepresentations of it, only finitely many are unitarily equivalent to
  a given irreducible unitary representation.

The Gelfand–Piatetski-Shapiro criterion also applies to the restriction of a representation to a
closed invariant subspace `N`, and then asks for compactness of the operators `π(f)` on `N` only.
-/

public section

open MeasureTheory MulAction TauCeti.AdelicPoints Topology
open scoped ContRepresentation

namespace TauCeti.Examples.RightTranslation

section Adelic

variable (K H : Type*) [Field K] [NumberField K] [CommRing H] [HopfAlgebra K H]
  [Algebra.FiniteType K H] [MeasurableSpace (normOne K H)] [BorelSpace (normOne K H)]
  [CompactSpace (orbitRel.Quotient (rationalSubgroupOfNormOne K H) (normOne K H))]
  (ν : Measure (orbitRel.Quotient (rationalSubgroupOfNormOne K H) (normOne K H)))
  [SMulInvariantMeasure (normOne K H)ᵐᵒᵖ _ ν] [IsFiniteMeasure ν]

-- `L²(G(K) \ G(𝔸_K)¹)` decomposes discretely.
example : (lpRightTranslation (normOne K H) ℂ ℂ 2 ν).IsDiscretelyDecomposable :=
  Subgroup.isDiscretelyDecomposable_lpRightTranslation _

-- Each irreducible unitary representation is equivalent to finitely many orthogonal summands.
example {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℂ W] [CompleteSpace W]
    {σ : ContRepresentation ℂ (normOne K H) W} (hσ : σ.IsUnitary)
    (hirr : σ.IsTopologicallyIrreducible)
    {s : Set (Subrepresentation
      (lpRightTranslation (normOne K H) ℂ ℂ 2 ν).toRepresentation)}
    (hs : s.Pairwise fun V V' ↦ V.toSubmodule ⟂ V'.toSubmodule) :
    {V ∈ s | σ.UnitarilyEquivalent (ContRepresentation.subrepresentation _ V.toSubmodule
      V.contRepresentation_apply_mem_toSubmodule)}.Finite := by
  have := Subgroup.finiteDimensional_contIntertwiningMap_lpRightTranslation
    (rationalSubgroupOfNormOne K H) (ν := ν) hσ hirr
  exact ContRepresentation.finite_setOf_unitarilyEquivalent _ σ hs

end Adelic

-- The criterion on a closed invariant subspace, such as a space of cusp forms.
example {G H : Type*} [Group G] [TopologicalSpace G] [MeasurableSpace G] [OpensMeasurableSpace G]
    [NormedAddCommGroup H] [InnerProductSpace ℂ H] {π : ContRepresentation ℂ G H}
    (hπ : π.IsUnitary) (hcont : ∀ v, Continuous fun g ↦ π g v) (N : Submodule ℂ H)
    [CompleteSpace N] (hN : ∀ g, ∀ v ∈ N, π g v ∈ N) (μ : Measure G) [IsFiniteMeasureOnCompacts μ]
    [μ.IsOpenPosMeasure]
    (h : ∀ U ∈ 𝓝 (1 : G), ∃ f : G → ℝ, Continuous f ∧ HasCompactSupport f ∧ 0 ≤ f ∧ f ≠ 0 ∧
      Function.support f ⊆ U ∧
        IsCompactOperator fun v : N ↦ ∫ g, (f g : ℂ) • π.subrepresentation N hN g v ∂μ) :
    (π.subrepresentation N hN).IsDiscretelyDecomposable :=
  (hπ.subrepresentation hN).isDiscretelyDecomposable fun _ ↦
    ContRepresentation.exists_isCompactOperator_apply_ne_zero_of_integral
      (ContRepresentation.continuous_subrepresentation_apply hcont) μ h

end TauCeti.Examples.RightTranslation
