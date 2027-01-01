/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Examples.NumberTheory.ModularForms.Integral.EtaTwentyThree
public import TauCeti.NumberTheory.ModularForms.Integral.Lattice
import TauCeti.Combinatorics.Enumerative.Pentagonal.PowerSeries
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.QExpansion
import TauCeti.RingTheory.PowerSeries.SubringCoeff
public import TauCeti.NumberTheory.ModularForms.Integral.Diamond
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import TauCeti.NumberTheory.ModularForms.DedekindEta.Scaled.Transformation
import TauCeti.NumberTheory.ModularForms.Integral.BoundedDenominators
import TauCeti.NumberTheory.ModularForms.LevelOne.ValenceFormula
import TauCeti.NumberTheory.ModularForms.Order.OrbitReduction
import TauCeti.NumberTheory.ModularForms.Norm.Order
import TauCeti.NumberTheory.ModularForms.DedekindEta.Kronecker
import TauCeti.NumberTheory.ArithmeticFunction.Sigma.Basic
import TauCeti.NumberTheory.ModularForms.LevelOne.TraceFormula.MatrixModule
import TauCeti.NumberTheory.ModularForms.TrivialNebentypus
import TauCeti.NumberTheory.ModularForms.LFunction.EulerProduct
import TauCeti.NumberTheory.LSeries.EulerProduct
import TauCeti.Topology.Algebra.InfiniteSum.LinearRecurrence
import TauCeti.NumberTheory.ModularForms.LFunction.Basic
import TauCeti.NumberTheory.LSeries.Term
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.CoefficientFormula
import TauCeti.NumberTheory.Modular.ConjugateTranslation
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
import TauCeti.NumberTheory.ModularForms.Norm.Trace
import TauCeti.NumberTheory.Modular
import TauCeti.NumberTheory.Modular.Orbits
import TauCeti.NumberTheory.ModularForms.ProperlyDiscontinuous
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
import TauCeti.Analysis.Complex.UpperHalfPlane.Manifold
import TauCeti.Analysis.Meromorphic.Order
import TauCeti.Analysis.Complex.UnitDisc.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.DoubleCoset
import TauCeti.Order.Filter.ZeroAndBoundedAtFilter
import TauCeti.Algebra.Ring.Int.Finite
import TauCeti.Data.Nat.Factorization.GcdSplit
import TauCeti.NumberTheory.DirichletCharacter.Basic
import TauCeti.Analysis.Complex.UpperHalfPlane.Topology
import TauCeti.Analysis.Normed.Field.AtInfinity
import TauCeti.MeasureTheory.Group.FundamentalDomain
import TauCeti.Algebra.Module.Lattice.Endomorphism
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
import TauCeti.GroupTheory.DoubleCoset.Fiber
import TauCeti.Geometry.Manifold.Algebra.SMul.Basic
import TauCeti.Geometry.Manifold.ContMDiff.RestrictScalars
import TauCeti.Geometry.Manifold.ModelWithCorners.RestrictScalars.Chart
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Topology.Algebra.ConstMulAction
import TauCeti.Analysis.Complex.UpperHalfPlane.MoebiusAction
import TauCeti.Topology.Algebra.InfiniteSum.NatInt
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
import TauCeti.RingTheory.Valuation.Discrete.Basic
import TauCeti.Data.ZMod.ChineseRemainder
import TauCeti.Analysis.Normed.Ring.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unitary
import TauCeti.GroupTheory.GroupAction.Burnside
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
import TauCeti.Algebra.Module.Lattice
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
# Checks for the integral lattice of cusp forms

* Let `b₁, …, b_r` be a `ℂ`-basis of `S_k(Γ₁(N))` and `D ≠ 0` an integer such that `D` times
  each coefficient at `∞` of each diamond translate of each `bᵢ` is an integer. Then
  `D b₁, …, D b_r` lie in the Deligne–Serre lattice `L` (`TauCeti.CuspForm.diamondIntegral`), their
  complex span still has dimension `r`, and `L` has rank `r`
  (`TauCeti.CuspForm.finrank_diamondIntegral`). The zero subgroup spans `0`, which fails this
  when `r > 0`.
* On a form with integral coefficients and `a₂ = -1`, the operator `U₂` gives first coefficient
  `a₂ = -1`, and each of its coefficients `a_{2m}` is an integer, being a coefficient of the form.
* The eta product `η(z) η(23z)` gives a nonzero element of the weight-one lattice at level `23`.
  At period `23`, its diamond translate by `5` starts `-q²³ + q⁴⁶ + ⋯`.
-/

public section

open Module Submodule CongruenceSubgroup Matrix.SpecialLinearGroup UpperHalfPlane HeckeRing.GL2
open scoped MatrixGroups

namespace TauCeti.Examples.IntegralLattice

/-- Let `b` be a basis of `S_k(Γ₁(N))` and `D ≠ 0` a common denominator of the coefficients at
`∞` of the diamond translates of the `bᵢ`. Then the forms `D bᵢ` lie in the Deligne–Serre lattice
`L` and span a space of dimension `r`, and `L` has rank `r`. The zero subgroup spans a space of
dimension `0`. -/
example {N : ℕ} [NeZero N] {k : ℤ} {r : ℕ}
    (b : Basis (Fin r) ℂ (CuspForm ((Gamma1 N).map (mapGL ℝ)) k)) {D : ℤ} (hD : D ≠ 0)
    (hb : ∀ i (d : (ZMod N)ˣ) n,
      (D : ℂ) * (qExpansion 1 (diamondOpCusp k d (b i))).coeff n ∈ (Int.castRingHom ℂ).range) :
    (∀ i, (D : ℂ) • b i ∈ CuspForm.diamondIntegral (Int.castRingHom ℂ).range N k) ∧
      finrank ℂ (span ℂ (Set.range fun i ↦ (D : ℂ) • b i)) = r ∧
      finrank ℤ (CuspForm.diamondIntegral (Int.castRingHom ℂ).range N k) = r ∧
      finrank ℂ (span ℂ ((⊥ : Submodule ℤ (CuspForm ((Gamma1 N).map (mapGL ℝ)) k)) :
        Set (CuspForm ((Gamma1 N).map (mapGL ℝ)) k))) = 0 := by
  have hL (i : Fin r) : (D : ℂ) • b i ∈ CuspForm.diamondIntegral (Int.castRingHom ℂ).range N k :=
    CuspForm.mem_diamondIntegral_iff.mpr fun d n ↦ by
      rw [← CuspForm.qExpansionCoeffₗ_apply one_pos (one_mem_strictPeriods_Gamma1_map N),
        map_smul, map_smul, CuspForm.qExpansionCoeffₗ_apply, smul_eq_mul]
      exact hb i d n
  have htop : span ℂ (Set.range fun i ↦ (D : ℂ) • b i) = ⊤ :=
    Basis.units_smul_span_eq_top b.span_eq (w := fun _ ↦ .mk0 (D : ℂ) (Int.cast_ne_zero.mpr hD))
  refine ⟨hL, ?_, ?_, by simp⟩
  · rw [htop, finrank_top, finrank_eq_card_basis b, Fintype.card_fin]
  · rw [CuspForm.finrank_diamondIntegral, finrank_eq_card_basis b, Fintype.card_fin]

/-- On a form with integral coefficients and `a₂ = -1`, `U₂` gives first coefficient `-1`, and
integral coefficients. -/
example {Γ : Subgroup (GL (Fin 2) ℝ)} {k : ℤ} (hΓ : (1 : ℝ) ∈ Γ.strictPeriods)
    (f : ModularForm Γ k) (h₂ : (qExpansion 1 f).coeff 2 = -1)
    (hf : ∀ n, (qExpansion 1 f).coeff n ∈ (Int.castRingHom ℂ).range) :
    (qExpansion 1 (heckeSlashUpperTri k 2 f)).coeff 1 = -1 ∧
      ∀ m, (qExpansion 1 (heckeSlashUpperTri k 2 f)).coeff m ∈ (Int.castRingHom ℂ).range := by
  refine ⟨?_, fun m ↦ ?_⟩
  · rw [qExpansion_coeff_heckeSlashUpperTri' k 2 hΓ two_pos, mul_one, h₂]
  · rw [qExpansion_coeff_heckeSlashUpperTri' k 2 hΓ two_pos]
    exact hf _

end TauCeti.Examples.IntegralLattice

open PowerSeries TauCeti.ModularForm

namespace TauCeti.Examples.EtaTwentyThree

/-- Every diamond translate of `η(z) η(23z)` has integral coefficients at infinity. -/
theorem etaTwentyThree_mem_diamondIntegral :
    etaTwentyThree ∈ CuspForm.diamondIntegral (Int.castRingHom ℂ).range 23 1 := by
  refine CuspForm.mem_diamondIntegral_of_mem_cuspFormCharSpace
    etaTwentyThree_mem_cuspFormCharSpace (etaQuotientChar_mem _ _ _ _) ?_
  apply (PowerSeries.mem_map_range (Int.castRingHom ℂ)).mp
  let P := pentagonalSeries ℤ
  refine ⟨X * (P * expand 23 (by decide) P), ?_⟩
  simp only [P, map_mul, map_X, map_expand, map_pentagonalSeries, qExpansion_etaTwentyThree]

/-- At period `23`, the diamond translate by `5` starts `-q²³ + q⁴⁶ + ⋯`.
The level period places the coefficients at multiples of `23`, and the character
value `χ(5) = -1` reverses their signs. -/
example :
    let g := diamondOpCusp 1 (ZMod.unitOfCoprime 5 (by decide)) etaTwentyThree
    let F := qExpansion 23 g
    F.coeff 1 = 0 ∧ F.coeff 23 = -1 ∧ F.coeff 46 = 1 := by
  let u : (ZMod 23)ˣ := ZMod.unitOfCoprime 5 (by decide)
  let χ := etaQuotientChar 23 (fun _ ↦ 1) 1 sum_exponents dvd_sum_divisor_mul_exponents
    dvd_sum_codivisor_mul_exponents
  have hu : (χ u : ℂ) = -1 := by
    rw [etaQuotientChar_twentythree_apply u 5 (by simp [u]), kroneckerSym_neg_twentythree_five,
      Int.cast_neg, Int.cast_one]
  have hp := one_mem_strictPeriods_Gamma1_map 23
  have h23 : (23 : ℝ) ∈ ((Gamma1 23).map (mapGL ℝ)).strictPeriods := by
    simpa using nsmul_mem hp 23
  have hexp : qExpansion 23 etaTwentyThree =
      expand 23 (by decide) (qExpansion 1 etaTwentyThree) :=
    ModularFormClass.qExpansion_natCast_eq_expand (m := 23) etaTwentyThree hp
  dsimp only
  rw [CuspForm.qExpansion_diamondOpCusp_of_mem_cuspFormCharSpace
    etaTwentyThree_mem_cuspFormCharSpace u (by norm_num) h23, hu, hexp]
  obtain ⟨_, h1, h2, _⟩ := qExpansion_etaTwentyThree_coeff
  norm_num [coeff_smul, coeff_expand, h1, h2]

/-- In contrast to level one, the weight-one Deligne–Serre lattice has positive rank at
level `23`, witnessed by the nonzero eta product. -/
example : 0 < Module.finrank ℤ (CuspForm.diamondIntegral (Int.castRingHom ℂ).range 23 1) := by
  let f : CuspForm.diamondIntegral (Int.castRingHom ℂ).range 23 1 :=
    ⟨etaTwentyThree, etaTwentyThree_mem_diamondIntegral⟩
  have hf : f ≠ 0 := by
    apply (Submodule.coe_eq_zero (x := f)).not.mp
    simpa only [f, Submodule.coe_mk] using etaTwentyThree_ne_zero
  have := nontrivial_of_ne f 0 hf
  exact Module.finrank_pos

end TauCeti.Examples.EtaTwentyThree
