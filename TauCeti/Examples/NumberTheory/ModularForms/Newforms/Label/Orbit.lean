/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.NumberTheory.ModularForms.Newforms.Label.Orbit
import TauCeti.Examples.NumberTheory.ModularForms.Newforms.Nebentypus
public import TauCeti.NumberTheory.ModularForms.Newforms.Label.Newspace
import Mathlib.CategoryTheory.Category.Init
import TauCeti.NumberTheory.ModularForms.Newforms.DirectSum
import TauCeti.NumberTheory.ArithmeticFunction.Moebius
import TauCeti.NumberTheory.ModularForms.Newforms.Embedding.Nebentypus
import TauCeti.NumberTheory.DirichletCharacter.Primitive
import TauCeti.NumberTheory.MulChar.Lemmas
import TauCeti.NumberTheory.ModularForms.TrivialNebentypus
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.CoefficientFormula
import TauCeti.LinearAlgebra.Dual.FiniteAlgebra
import TauCeti.NumberTheory.ModularForms.ModularSymbols.Period.Hecke
import TauCeti.NumberTheory.ModularForms.ModularSymbols.Hecke.Composition
import TauCeti.NumberTheory.HeckeRing.GL2.Gamma1.CoprimeMul
import TauCeti.NumberTheory.HeckeRing.GLn.CoprimeMul
import TauCeti.NumberTheory.ModularForms.ModularSymbols.Period.Injective
import TauCeti.RingTheory.MvPolynomial.Trace
import TauCeti.NumberTheory.ModularForms.ResToImagAxis
import TauCeti.NumberTheory.ModularForms.Cusps.ModularGroup
import TauCeti.Analysis.Asymptotics.MvPolynomial
import TauCeti.NumberTheory.ModularForms.Newforms.FullEigenform
import TauCeti.NumberTheory.ModularForms.Newforms.Decomposition
import TauCeti.NumberTheory.ModularForms.Newforms.OrthogonalBasis
import TauCeti.NumberTheory.ModularForms.Newforms.Hecke.Stability
import TauCeti.NumberTheory.ModularForms.Newforms.Nebentypus
import TauCeti.NumberTheory.ModularForms.CharacterDecomp
import TauCeti.NumberTheory.ModularForms.Newforms.PeterssonAdjoint
import TauCeti.NumberTheory.ModularForms.Petersson.Eigenbasis
import TauCeti.NumberTheory.ModularForms.Petersson.Normal
import TauCeti.NumberTheory.ModularForms.Petersson.Hecke
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Diamond
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Trace
import TauCeti.NumberTheory.ModularForms.Newforms.StrongMultiplicityOne.Basic
import TauCeti.NumberTheory.ModularForms.Newforms.EigenvectorVanishing
import TauCeti.NumberTheory.ModularForms.Newforms.Coefficient
import TauCeti.NumberTheory.ModularForms.HeckeSlash.BadPrime.Eigenvector
import TauCeti.NumberTheory.ModularForms.Newforms.EigenFromPrimes
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Composite
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Prime.Power
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.EigenFromPrimes
import TauCeti.NumberTheory.ModularForms.Newforms.RingEigenvalue
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Degeneracy
import TauCeti.NumberTheory.ModularForms.HeckeSlash.LevelSupported
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Eigenvector
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Prime.Recurrence
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Scalar
import TauCeti.Data.Nat.Factorization.PrimePowerProd.DivisorTable
import TauCeti.NumberTheory.HeckeRing.GL2.Gamma0.Diagonal.ScalarMul
import TauCeti.NumberTheory.ModularForms.Parity
import TauCeti.NumberTheory.ModularForms.Newforms.Old.AtPrime
import TauCeti.NumberTheory.ModularForms.Fricke.OldSpace
import TauCeti.NumberTheory.ModularForms.Petersson.AtkinLehner
import TauCeti.NumberTheory.ModularForms.Fricke.CharacterSpace
import TauCeti.NumberTheory.ModularForms.Newforms.PrimeDecomposition
import TauCeti.NumberTheory.ModularForms.Newforms.MainLemma
import TauCeti.NumberTheory.ModularForms.Newforms.AtkinLehner
import TauCeti.NumberTheory.ModularForms.Petersson.Trace
import TauCeti.NumberTheory.ModularForms.Petersson.Unitary
import TauCeti.NumberTheory.ModularForms.WithCenter
import TauCeti.NumberTheory.ModularForms.Newforms.CoprimeFilter.Dichotomy
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.Coefficient
import TauCeti.NumberTheory.ModularForms.Newforms.CoprimeFilter.Descent
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.CuspForm
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.Cusps
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.LevelRaise.Basic
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.LevelRaise
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.LevelRaise.Commute
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.LevelCommute
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.Action
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.MoebiusZMod
import TauCeti.NumberTheory.ModularForms.Newforms.SquarefreeDecomposition
import TauCeti.NumberTheory.ModularForms.Newforms.SupportAwayFromLevel
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Prime.Basic
import TauCeti.NumberTheory.HeckeRing.GL2.Gamma0.Diagonal.PrimeCosets
import TauCeti.NumberTheory.HeckeRing.GL2.Gamma0.AtkinLehner
import TauCeti.NumberTheory.HeckeRing.GLn.TransposeAntiInvolution
import TauCeti.NumberTheory.HeckeRing.GL2.Gamma0.ElementaryDivisors
import TauCeti.NumberTheory.HeckeRing.GL2.Gamma0.BadPrimeCoset
import TauCeti.NumberTheory.HeckeRing.LinearExtension
import TauCeti.NumberTheory.HeckeRing.Multiplicity.Equiv
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Composition
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Composition
import TauCeti.NumberTheory.HeckeRing.Multiplicity.Handedness
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Cusps
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Holomorphic
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.One
import TauCeti.NumberTheory.HeckeRing.GL2.Gamma0.UpperUnit
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Recurrence
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Diagonal.QExpansion
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Diagonal.Basic
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Prime
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.DoubleCoset
import TauCeti.NumberTheory.HeckeRing.GL2.Gamma0.DoubleCoset
import TauCeti.NumberTheory.HeckeRing.Normalizer
import TauCeti.GroupTheory.DoubleCoset.Normalizer
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Cusps
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Form
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Invariance
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Holomorphic
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Independence
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Reindex
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.Cusps
import TauCeti.NumberTheory.ModularForms.Cusps.Rat.Slash
import TauCeti.NumberTheory.ModularForms.BoundedAtCusp
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.Invariance
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.QExpansion
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.Holomorphic
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.Infty
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.Periodic
import TauCeti.NumberTheory.HeckeRing.Multiplicity.Support
import TauCeti.NumberTheory.HeckeRing.Multiplicity.Unit
import TauCeti.GroupTheory.DoubleCoset.RightCoset
import TauCeti.NumberTheory.ModularForms.Newforms.CoprimeFilter.Basic
import TauCeti.NumberTheory.ModularForms.Twist.Basic
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.CharacterSpace
import TauCeti.NumberTheory.ModularForms.ConductorDichotomy
import TauCeti.NumberTheory.ModularForms.Cusps.Rat.Basic
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.Basic
import TauCeti.NumberTheory.ModularForms.CongruenceSubgroups.Units
import TauCeti.NumberTheory.ModularForms.Norm.Trace
import TauCeti.NumberTheory.Modular
import TauCeti.Analysis.Complex.UpperHalfPlane.Measure
import TauCeti.NumberTheory.ModularForms.QExpansion.Order
import TauCeti.Analysis.Complex.UpperHalfPlane.QExpansion.Order
import TauCeti.Analysis.Complex.Periodic.Basic
import TauCeti.Analysis.Complex.UpperHalfPlane.Manifold
import TauCeti.NumberTheory.DirichletCharacter.Quadratic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.DoubleCoset
import TauCeti.Order.Filter.ZeroAndBoundedAtFilter
import TauCeti.Data.Nat.Factorization.GcdSplit
import TauCeti.NumberTheory.DirichletCharacter.Basic
import TauCeti.Analysis.Complex.UpperHalfPlane.Topology
import TauCeti.Analysis.Normed.Field.AtInfinity
import TauCeti.NumberTheory.MulChar.Basic
import TauCeti.MeasureTheory.Group.FundamentalDomain
import TauCeti.RingTheory.Polynomial.Dickson
import TauCeti.Analysis.Analytic.Order
import TauCeti.Topology.Algebra.Module.LocalFactorization
import TauCeti.Analysis.Calculus.DSlope.Basic
import TauCeti.Analysis.Complex.UpperHalfPlane.MoebiusAction
import TauCeti.Data.Nat.Prime.Basic
import TauCeti.Data.ZMod.ChineseRemainder
import TauCeti.RepresentationTheory.Coset
import TauCeti.RepresentationTheory.Augmentation.Basic
import TauCeti.LinearAlgebra.Basis.SumCoords
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unitary
import TauCeti.GroupTheory.DoubleCoset.Inv
import TauCeti.GroupTheory.DoubleCoset.Basic
import TauCeti.GroupTheory.DoubleCoset.Identity
import TauCeti.LinearAlgebra.Charpoly.Quotient
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Transpose
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Lift
import TauCeti.LinearAlgebra.Eigenspace.Separation
import TauCeti.RepresentationTheory.FreeOfBasis
import TauCeti.Algebra.MonoidAlgebra.Basis
import TauCeti.LinearAlgebra.Eigenspace.JointEigenvector.Basic
import TauCeti.LinearAlgebra.Eigenspace.JointEigenvector.Invariant
import TauCeti.RepresentationTheory.FDRep.Basic
import TauCeti.RepresentationTheory.Rep.TensorShortExact
import TauCeti.RingTheory.MvPolynomial.RestrictSupport
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.LinearAlgebra.Matrix.Triangular
import TauCeti.Algebra.BigOperators.Finset.Pairs
import TauCeti.RingTheory.MvPolynomial.Homogeneous.Basic
import TauCeti.Algebra.MvPolynomial.PDeriv
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.GroupTheory.GroupAction.ConjAct
import TauCeti.GroupTheory.Coset.Card
import TauCeti.Data.Nat.Factorization.Basic
import TauCeti.Algebra.BigOperators.Finset.Fiber.Basic
import TauCeti.Algebra.Ring.Idempotent.Units
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.LinearAlgebra.Matrix.Adjugate.Basic
import TauCeti.LinearAlgebra.Matrix.Module
import TauCeti.LinearAlgebra.Matrix.ConjTranspose
import TauCeti.Data.Matrix.Basic
import TauCeti.Data.ZMod.FinEquiv
import TauCeti.LinearAlgebra.Dimension.DirectSum
import TauCeti.Algebra.Group.Subgroup.Map
import TauCeti.Data.ZMod.Units

/-!
# Checks for the labels `N.k.a.x` of newforms

The label prefix `11.2.a` names the new part of `S₂(11, 1)`
(`TauCeti.NewformLabelPrefix.newspace_mk_zero`), which has dimension `1`
(`TauCeti.Examples.Nebentypus.newDimension_eleven`). So exactly one newform `f` has this prefix
(`TauCeti.NewformLabelPrefix.finrank_newspace_eq_one_iff`): it is the only newform of level `11`,
weight `2` and trivial nebentypus. Its Galois conjugates have its prefix, so they are `f`, and its
Galois orbit is `{f}`. So its first trace coefficient is `[K_f : ℚ] = 1`, and its label is
`11.2.a.a`.
-/

public section

open Module HeckeRing.GL2

namespace TauCeti.Examples.NewformLabelOrbit

/-- The newspace named by the label prefix `11.2.a` is the new part of `S₂(11, 1)`, of
dimension `1`. -/
theorem finrank_newspace_eleven :
    finrank ℂ ((⟨11, 2, 0⟩ : NewformLabelPrefix).newspace 11 2) = 1 := by
  rw [NewformLabelPrefix.newspace_mk_zero, ← newDimension_def 11, Nebentypus.newDimension_eleven]

/-- **`11.2.a.a`**: the newspace of `11.2.a` has dimension `1`, so it holds exactly one newform
`f`, the only newform of level `11`, weight `2` and trivial nebentypus. Its Galois conjugates have
its prefix, so `f` is a fixed point and its Galois orbit is `{f}`. So its first trace coefficient
is `[K_f : ℚ] = 1`, and its label is `11.2.a.a`. -/
example : ∃ f : Newform 11 2, (∀ g : Newform 11 2, g.χ = 1 ↔ g = f) ∧ f.traceCoeff 1 = 1 ∧
    toString f.label = "11.2.a.a" := by
  obtain ⟨f, hf, hu⟩ := NewformLabelPrefix.finrank_newspace_eq_one_iff.mp finrank_newspace_eleven
  have hχ : f.χ = 1 := Newform.labelPrefix_eq_mk_zero_iff.mp hf
  -- the Galois conjugates of `f` have its prefix, so they are `f`
  have hfix : f ∈ MulAction.fixedPoints (ℂ ≃ₐ[ℚ] ℂ) (Newform 11 2) :=
    MulAction.mem_fixedPoints.mpr fun σ ↦ hu _ ((Newform.labelPrefix_smul σ f).trans hf)
  have : Fintype (MulAction.orbit (ℂ ≃ₐ[ℚ] ℂ) f) := Fintype.ofFinite _
  have horbit : Nat.card (MulAction.orbit (ℂ ≃ₐ[ℚ] ℂ) f) = 1 := by
    rw [Nat.card_eq_fintype_card, ← MulAction.mem_fixedPoints_iff_card_orbit_eq_one]
    exact hfix
  refine ⟨f, fun g ↦ ⟨fun hg ↦ hu g (Newform.labelPrefix_eq_mk_zero_iff.mpr hg),
    fun hg ↦ hg ▸ hχ⟩, ?_, ?_⟩
  · rw [Newform.traceCoeff_one, ← Newform.natCard_orbit, horbit, Nat.cast_one]
  · rw [Newform.label_eq_mk_zero_zero_of_chi_eq_one_of_forall_mem_orbit hχ fun g hg ↦ by
      rw [hu g (hg.trans hf)]; exact MulAction.mem_orbit_self f, NewformLabel.toString_eq,
      Nat.letterCode_of_lt (n := 0) (by decide)]
    -- `decide` cannot unfold `Nat.repr`, so the decimal digits come from core's lemmas
    simp only [Nat.toString_eq_repr, Int.toString_eq_repr, Int.repr_eq_ite, Int.reduceLE,
      ite_true, Int.reduceToNat, Nat.repr_eq_repr_append_repr (n := 11) (by decide),
      Nat.repr_of_lt (n := 1) (by decide), Nat.repr_of_lt (n := 2) (by decide),
      Nat.digitChar_eq_one.mpr rfl, Nat.digitChar_eq_two.mpr rfl]
    decide

end TauCeti.Examples.NewformLabelOrbit
