/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.NumberTheory.ModularForms.Newforms.BadPrime.Primes
public import TauCeti.NumberTheory.ModularForms.Newforms.Conductor
import Mathlib.Tactic.Simproc.Factors
import TauCeti.NumberTheory.ModularForms.LevelOne.Newform
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Category.Init
import TauCeti.NumberTheory.ArithmeticFunction.Sigma.Basic
import TauCeti.NumberTheory.ModularForms.LevelOne.TraceFormula.MatrixModule
import TauCeti.NumberTheory.ModularForms.TrivialNebentypus
import TauCeti.NumberTheory.LSeries.EulerProduct
import TauCeti.Topology.Algebra.InfiniteSum.LinearRecurrence
import TauCeti.NumberTheory.ModularForms.LFunction.Basic
import TauCeti.NumberTheory.LSeries.Term
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.CoefficientFormula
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
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.CharacterSpace
import TauCeti.NumberTheory.ModularForms.ConductorDichotomy
import TauCeti.NumberTheory.ModularForms.Cusps.Rat.Basic
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.Basic
import TauCeti.NumberTheory.ModularForms.CongruenceSubgroups.Units
import TauCeti.NumberTheory.ModularForms.SturmBound
import TauCeti.NumberTheory.ModularForms.Norm.Trace
import TauCeti.NumberTheory.Modular
import TauCeti.Analysis.Complex.UpperHalfPlane.Measure
import TauCeti.NumberTheory.ModularForms.LevelOne.QExpansion
import TauCeti.Analysis.Complex.UpperHalfPlane.ProperAction
import TauCeti.Topology.Algebra.Matrix.ProjectiveSpecialLinearGroup
import TauCeti.Analysis.Complex.UpperHalfPlane.PSL.Manifold
import TauCeti.Analysis.Complex.UpperHalfPlane.Growth
import TauCeti.RingTheory.LaurentSeries.BoundedDenominators
import TauCeti.NumberTheory.ModularForms.QExpansion.Order
import TauCeti.Analysis.Complex.UpperHalfPlane.QExpansion.Order
import TauCeti.Analysis.Complex.Periodic.Basic
import TauCeti.Analysis.Meromorphic.Order
import TauCeti.Analysis.Complex.UnitDisc.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.DoubleCoset
import TauCeti.Order.Filter.ZeroAndBoundedAtFilter
import TauCeti.Data.Nat.Factorization.GcdSplit
import TauCeti.NumberTheory.DirichletCharacter.Basic
import TauCeti.Analysis.Complex.UpperHalfPlane.Topology
import TauCeti.Analysis.Normed.Field.AtInfinity
import TauCeti.MeasureTheory.Group.FundamentalDomain
import TauCeti.NumberTheory.Divisors
import TauCeti.RingTheory.HahnSeries.Twist
import TauCeti.RingTheory.HahnSeries.EmbDomain
import TauCeti.RingTheory.LaurentSeries.Convergence
import TauCeti.RingTheory.HahnSeries.EventualCoeff
import TauCeti.RingTheory.HahnSeries.PowerSeries
import TauCeti.RingTheory.PowerSeries.Derivative
import TauCeti.Analysis.Analytic.ExtractZeros
import TauCeti.Analysis.Analytic.Order
import TauCeti.Topology.Algebra.Module.LocalFactorization
import TauCeti.Analysis.Calculus.DSlope.Basic
import TauCeti.Geometry.Manifold.Algebra.SMul.Basic
import TauCeti.Geometry.Manifold.ContMDiff.RestrictScalars
import TauCeti.Geometry.Manifold.ModelWithCorners.RestrictScalars.Chart
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Analysis.Complex.UpperHalfPlane.MoebiusAction
import TauCeti.Topology.Algebra.InfiniteSum.NatInt
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
import TauCeti.RingTheory.Valuation.Discrete.Basic
import TauCeti.Data.ZMod.ChineseRemainder
import TauCeti.Analysis.Normed.Ring.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unitary
import TauCeti.GroupTheory.DoubleCoset.Inv
import TauCeti.GroupTheory.DoubleCoset.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Transpose
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Lift
import TauCeti.Topology.Algebra.Group.Subgroup
import TauCeti.Topology.Algebra.Group.Basic
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.LinearAlgebra.Eigenspace.Separation
import TauCeti.LinearAlgebra.Trace.Submodule
import TauCeti.LinearAlgebra.Trace.Exact
import TauCeti.LinearAlgebra.Eigenspace.JointEigenvector.Basic
import TauCeti.LinearAlgebra.Eigenspace.JointEigenvector.Invariant
import TauCeti.LinearAlgebra.Eigenspace.DiagonalBasis
import TauCeti.LinearAlgebra.Basis.Diagonal
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.LinearAlgebra.Matrix.Triangular
import TauCeti.Algebra.BigOperators.Finset.Pairs
import TauCeti.Data.Rat.NumDenDvd
import TauCeti.GroupTheory.GroupAction.ConjAct
import TauCeti.Topology.Algebra.ContinuousMonoidHom.Basic
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.Data.Setoid.Basic
import TauCeti.LinearAlgebra.Basis.Basic
import TauCeti.Data.Nat.Factorization.Basic
import TauCeti.Algebra.Polynomial.BigOperators
import TauCeti.Algebra.BigOperators.Finset.Fiber.Basic
import TauCeti.Algebra.Ring.Idempotent.Units
import TauCeti.Algebra.Group.Prod
import TauCeti.Algebra.Algebra.Equiv
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.LinearAlgebra.Matrix.Adjugate.Basic
import TauCeti.LinearAlgebra.Matrix.Module
import TauCeti.LinearAlgebra.Matrix.ConjTranspose
import TauCeti.Data.Matrix.Basic
import TauCeti.LinearAlgebra.Trace.Prod
import TauCeti.Data.ZMod.FinEquiv
import TauCeti.Algebra.Group.Subgroup.Map
import TauCeti.Data.ZMod.Units
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# The bad primes of an eigenform away from the level

A Hecke eigenform `f` away from the level `N` need not be new: it comes from a newform of level
`f.conductor ∣ N`, its primitive associate (`EigenformAwayFromLevel.primitiveAssociate`). Its bad
primes are those of the primitive associate, that is, the prime divisors of the primitive level
`f.conductor`, and not those of the ambient level `N`. So raising the level, which keeps the
conductor (`EigenformAwayFromLevel.conductor_levelRaise`), keeps them: a newform of level `11`
viewed at level `22` still has the single bad prime `11`.

## Main definitions

* `HeckeRing.GL2.EigenformAwayFromLevel.badPrimes`: the bad primes of the primitive associate.

## Main results

* `HeckeRing.GL2.EigenformAwayFromLevel.badPrimes_eq_primeFactors`: the bad primes are the prime
  factors of the conductor.
* `HeckeRing.GL2.EigenformAwayFromLevel.mem_badPrimes_iff_dvd`: a prime is bad exactly when it
  divides the conductor.

## References

* [F. Diamond and J. Shurman, *A first course in modular forms*][diamondshurman2005],
  Theorem 5.8.3.
* The LMFDB Collaboration, *The L-functions and modular forms database*, knowl `cmf.bad_prime`,
  <https://www.lmfdb.org/knowledge/show/cmf.bad_prime>.
-/

public section

namespace HeckeRing.GL2

variable {N : ℕ} {k : ℤ}

namespace EigenformAwayFromLevel

/-- The **bad primes** of a Hecke eigenform away from the level: those of its primitive associate,
the prime divisors of its primitive level `f.conductor` (`badPrimes_eq_primeFactors`). -/
noncomputable def badPrimes [NeZero N] (f : EigenformAwayFromLevel N k) : Set ℕ :=
  f.primitiveAssociate.badPrimes

/-- **The bad primes are the prime factors of the primitive level.** -/
@[simp]
theorem badPrimes_eq_primeFactors [NeZero N] (f : EigenformAwayFromLevel N k) :
    f.badPrimes = f.conductor.primeFactors :=
  f.primitiveAssociate.badPrimes_eq_primeFactors

/-- **A prime is bad exactly when it divides the primitive level.** -/
theorem mem_badPrimes_iff_dvd [NeZero N] (f : EigenformAwayFromLevel N k) {p : ℕ} :
    p ∈ f.badPrimes ↔ p.Prime ∧ p ∣ f.conductor :=
  f.primitiveAssociate.mem_badPrimes_iff_dvd

/-- The bad primes divide the ambient level. -/
theorem badPrimes_subset_primeFactors [NeZero N] (f : EigenformAwayFromLevel N k) :
    f.badPrimes ⊆ N.primeFactors := by
  rw [badPrimes_eq_primeFactors]
  exact Finset.coe_subset.mpr (Nat.primeFactors_mono f.conductor_dvd (NeZero.ne N))

end EigenformAwayFromLevel

/-! ### Checks -/

/-- At level `1` there are no bad primes. -/
example (f : EigenformAwayFromLevel 1 k) : f.badPrimes = ∅ := by
  simp

/-- At level `12` the bad primes are `2` and `3`, without multiplicities. -/
example (g : Newform 12 k) : g.toEigenformAwayFromLevel.badPrimes = {2, 3} := by
  simp [Nat.primeFactors]

/-- A newform of level `11` viewed at level `22` still has the single bad prime `11`, not `2`. -/
example (g : Newform 11 k) (d : ℕ) [NeZero d] (h : d * 11 ∣ 22) :
    (g.toEigenformAwayFromLevel.levelRaise d h).badPrimes = {11} := by
  simp only [EigenformAwayFromLevel.badPrimes_eq_primeFactors,
    EigenformAwayFromLevel.conductor_levelRaise, Newform.conductor_toEigenformAwayFromLevel,
    Nat.prime_eleven.primeFactors, Finset.coe_singleton]

open CongruenceSubgroup Matrix.SpecialLinearGroup UpperHalfPlane TauCeti in
/-- Viewed at level two, `Δ(z) + c Δ(2z) = V₁Δ + c V₂Δ` is a good Hecke eigenform with `a₁ = 1` for
every `c`, of conductor `1` and primitive associate `Δ`. Its `a₂` is `-24 + c`, so the good
eigenvalues do not determine the coefficient at the bad prime `2`. -/
example (c : ℂ) (h₁ : 1 * 1 ∣ 2) (h₂ : 2 * 1 ∣ 2) {F : CuspForm ((Gamma1 2).map (mapGL ℝ)) 12}
    (hF : F = CuspForm.levelRaise 1 (Gamma1_map_le_conjAct_scaleGL_of_dvd h₁)
      discriminantNewform.toCuspForm + c • CuspForm.levelRaise 2
        (Gamma1_map_le_conjAct_scaleGL_of_dvd h₂) discriminantNewform.toCuspForm) :
    ∃ f : EigenformAwayFromLevel 2 12, f.toCuspForm = F ∧ (qExpansion 1 F).coeff 1 = 1 ∧
      f.conductor = 1 ∧ ⇑f.primitiveAssociate.toCuspForm = ModularForm.discriminant ∧
      (qExpansion 1 F).coeff 2 = -24 + c := by
  have hcoeff (n : ℕ) : (qExpansion 1 F).coeff n = (qExpansion 1 ModularForm.discriminant).coeff n +
      c * if 2 ∣ n then (qExpansion 1 ModularForm.discriminant).coeff (n / 2) else 0 := by
    have hlin := map_add
      (CuspForm.qExpansionCoeffₗ one_pos (one_mem_strictPeriods_Gamma1_map 2) 12 n)
      (CuspForm.levelRaise 1 (Gamma1_map_le_conjAct_scaleGL_of_dvd h₁)
        discriminantNewform.toCuspForm)
      (c • CuspForm.levelRaise 2 (Gamma1_map_le_conjAct_scaleGL_of_dvd h₂)
        discriminantNewform.toCuspForm)
    rwa [← hF, _root_.map_smul, smul_eq_mul, CuspForm.qExpansionCoeffₗ_apply,
      CuspForm.qExpansionCoeffₗ_apply, CuspForm.qExpansionCoeffₗ_apply,
      CuspForm.qExpansion_levelRaise_one,
      CuspForm.qExpansion_levelRaise_coeff (one_mem_strictPeriods_Gamma1_map 1),
      coe_discriminantNewform] at hlin
  have hc₁ : (qExpansion 1 F).coeff 1 = 1 := by
    simp [hcoeff, ModularForm.discriminant_qExpansion_coeff_one]
  have hF0 : F ≠ 0 := fun h0 ↦ zero_ne_one <| by
    rwa [← CuspForm.qExpansionCoeffₗ_apply one_pos (one_mem_strictPeriods_Gamma1_map 2), h0,
      map_zero] at hc₁
  have hmem : F ∈ Submodule.span ℂ {G : CuspForm ((Gamma1 2).map (mapGL ℝ)) 12 |
      ∃ (d : ℕ) (_ : NeZero d) (h : d * 1 ∣ 2),
        CuspForm.levelRaise d (Gamma1_map_le_conjAct_scaleGL_of_dvd h)
          discriminantNewform.toCuspForm = G} := by
    rw [hF]
    exact add_mem (Submodule.subset_span ⟨1, inferInstance, h₁, rfl⟩)
      (Submodule.smul_mem _ c (Submodule.subset_span ⟨2, inferInstance, h₂, rfl⟩))
  refine ⟨discriminantNewform.toEigenformAwayFromLevel.ofMemSpanLevelRaise (one_dvd 2) hmem hF0,
    by simp, hc₁, ?_, ?_, ?_⟩
  · rw [EigenformAwayFromLevel.conductor_ofMemSpanLevelRaise,
      Newform.conductor_toEigenformAwayFromLevel]
  · rw [EigenformAwayFromLevel.coe_primitiveAssociate_ofMemSpanLevelRaise,
      Newform.coe_primitiveAssociate_toEigenformAwayFromLevel, coe_discriminantNewform]
  · simp [hcoeff, ModularForm.discriminant_qExpansion_coeff_two,
      ModularForm.discriminant_qExpansion_coeff_one]

end HeckeRing.GL2
