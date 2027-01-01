/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.Depletion
public import TauCeti.NumberTheory.ModularForms.Twist.Basic
import TauCeti.NumberTheory.DirichletCharacter.Basic
import TauCeti.NumberTheory.ModularForms.Cusps.Basic
import TauCeti.NumberTheory.ModularForms.LevelOne.Newform
import TauCeti.NumberTheory.ModularForms.QExpansion.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import TauCeti.NumberTheory.ArithmeticFunction.Sigma.Basic
import TauCeti.NumberTheory.ModularForms.LevelOne.TraceFormula.MatrixModule
import TauCeti.NumberTheory.ModularForms.TrivialNebentypus
import TauCeti.NumberTheory.ModularForms.LFunction.EulerProduct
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
# Depletion, and twists by imprimitive characters

The `d`-depletion `f - V_d U_d f` of a modular form `f` for `Γ₁(N)`
(`TauCeti/NumberTheory/ModularForms/HeckeSlash/UpperTri/Depletion.lean`) deletes the
`q`-expansion terms whose index is divisible by `d`, and lands at level `Γ₁(L)` whenever
`N * d ∣ L` and `d * d ∣ L`. These are exactly the conditions under which
`TauCeti/NumberTheory/ModularForms/Twist/Basic.lean` places the twist `f ⊗ Φ` of `f` by a function
`Φ` modulo `d` at level `Γ₁(L)`.

The twist by a Dirichlet character `ψ` uses its zero extension, so it already deletes the
coefficients at the indices sharing a prime with the modulus. Raising the modulus of `ψ` by a
prime `p` therefore deletes the multiples of `p` as well, and that is the `p`-depletion:

`f ⊗ ψ' = (f ⊗ ψ) - V_p U_p (f ⊗ ψ)`, for `ψ'` the character `ψ` read modulo `M p`.

Both sides are compared as functions on `ℍ`, since the two constructions land at their own
levels. If `ψ` is induced from a character `ψ₀` of modulus `r ∣ m`, write `m = r p₁ ⋯ pₛ` with
primes `pᵢ`. Applying the identity once for each `pᵢ`, the twist `f ⊗ ψ` is the iterated
depletion of `f ⊗ ψ₀` at `p₁, …, pₛ`. A depletion at a prime that already divides the modulus
changes nothing (`coe_depletion_twist_of_not_coprime`), and depleting twice at the same index
is depleting once (`coe_depletion_depletion`), so only the primes dividing `m` but not `r` act,
each once. The first case, `ψ₀ = 1` modulo `1`, says that the twist by the trivial character
modulo `p` is the `p`-depletion. It is not `f`: the trivial character modulo `2` has conductor
`1`, but it vanishes at the even integers.

## Main results

* `ModularForm.coe_twist_changeLevel_mul_eq_coe_depletion_twist`,
  `CuspForm.coe_twist_changeLevel_mul_eq_coe_depletion_twist`: raising the modulus of the character
  by a prime `p` replaces the twist by its `p`-depletion.
* `ModularForm.coe_depletion_twist_of_not_coprime`, `CuspForm.coe_depletion_twist_of_not_coprime`:
  depleting at an index `d` not coprime to the modulus of the character does not change the twist.
* `ModularForm.coe_twist_one_eq_coe_depletion`, `CuspForm.coe_twist_one_eq_coe_depletion`: the
  twist by the trivial character modulo a prime `p` is the `p`-depletion.

## References

* A. O. L. Atkin, W.-C. W. Li, *Twists of newforms and pseudo-eigenvalues of `W`-operators*,
  Invent. Math. 48 (1978), 221–243, §3.
* [G. Shimura, *Introduction to the arithmetic theory of automorphic functions*][shimura1971],
  Proposition 3.64.
-/

public noncomputable section

open Matrix.SpecialLinearGroup UpperHalfPlane CongruenceSubgroup HeckeRing.GL2

open scoped MatrixGroups ModularForm

namespace TauCeti

variable {N L M d p : ℕ} {k : ℤ}

/-! ### Twists by imprimitive characters -/

/-- **Raising the modulus of the character by a prime depletes the twist.** For a Dirichlet
character `ψ` modulo `M` and a prime `p`, the twist of `f` by `ψ` read modulo `M * p` is the
`p`-depletion of the twist of `f` by `ψ`: the zero extension modulo `M * p` vanishes at the
multiples of `p` and agrees with `ψ` elsewhere. The two sides are compared as functions, each at
its own level. -/
theorem _root_.ModularForm.coe_twist_changeLevel_mul_eq_coe_depletion_twist [NeZero M]
    [NeZero p] {L' L'' : ℕ} [NeZero L''] (hp : p.Prime) (ψ : DirichletCharacter ℂ M)
    (hNL : N * M ∣ L) (hML : M * M ∣ L) (hNL' : N * (M * p) ∣ L') (hML' : M * p * (M * p) ∣ L')
    (hLL'' : L * p ∣ L'') (hpL'' : p * p ∣ L'')
    (f : _root_.ModularForm ((Gamma1 N).map (mapGL ℝ)) k) :
    ⇑(ModularForm.twist (DirichletCharacter.changeLevel (dvd_mul_right M p) ψ) hNL' hML' f) =
      ⇑(ModularForm.depletion p hLL'' hpL'' (ModularForm.twist ψ hNL hML f)) := by
  refine ModularFormClass.coe_eq_of_qExpansion_eq one_pos (one_mem_strictPeriods_Gamma1_map L')
    (one_mem_strictPeriods_Gamma1_map L'') (PowerSeries.ext fun n ↦ ?_)
  rw [ModularForm.qExpansion_twist_coeff, ModularForm.qExpansion_depletion_coeff,
    ModularForm.qExpansion_twist_coeff,
    DirichletCharacter.changeLevel_mul_prime_natCast hp]
  split_ifs <;> simp

/-- **Depleting at an index not coprime to the modulus does not change the twist.** If `d` is
not coprime to `M` (for instance a divisor `d ≠ 1` of `M`), the twist of `f` by a character
modulo `M` already vanishes at the multiples of `d`, which share a factor with `M`. -/
theorem _root_.ModularForm.coe_depletion_twist_of_not_coprime [NeZero M] [NeZero d] {L' : ℕ}
    [NeZero L'] (hdM : ¬ d.Coprime M) (ψ : DirichletCharacter ℂ M) (hNL : N * M ∣ L)
    (hML : M * M ∣ L) (hLL' : L * d ∣ L') (hdL' : d * d ∣ L')
    (f : _root_.ModularForm ((Gamma1 N).map (mapGL ℝ)) k) :
    ⇑(ModularForm.depletion d hLL' hdL' (ModularForm.twist ψ hNL hML f)) =
      ⇑(ModularForm.twist ψ hNL hML f) := by
  refine ModularFormClass.coe_eq_of_qExpansion_eq one_pos (one_mem_strictPeriods_Gamma1_map L')
    (one_mem_strictPeriods_Gamma1_map L) (PowerSeries.ext fun n ↦ ?_)
  rw [ModularForm.qExpansion_depletion_coeff]
  split_ifs with hdn
  · rw [ModularForm.qExpansion_twist_coeff,
      ψ.map_nonunit (fun hu ↦ hdM (Nat.Coprime.coprime_dvd_left hdn
        ((ZMod.isUnit_iff_coprime n M).mp hu))), zero_mul]
  · rfl

/-- **The twist by the trivial character modulo a prime `p` is the `p`-depletion.** The trivial
character modulo `p` has conductor `1`, but its zero extension vanishes at the multiples of `p`,
so the twist deletes those coefficients of `f` and keeps the others. -/
theorem _root_.ModularForm.coe_twist_one_eq_coe_depletion [NeZero p] {L' : ℕ}
    [NeZero L'] (hp : p.Prime) (hNL : N * p ∣ L) (hpL : p * p ∣ L) (hNL' : N * p ∣ L')
    (hpL' : p * p ∣ L') (f : _root_.ModularForm ((Gamma1 N).map (mapGL ℝ)) k) :
    ⇑(ModularForm.twist (1 : DirichletCharacter ℂ p) hNL hpL f) =
      ⇑(ModularForm.depletion p hNL' hpL' f) := by
  refine ModularFormClass.coe_eq_of_qExpansion_eq one_pos (one_mem_strictPeriods_Gamma1_map L)
    (one_mem_strictPeriods_Gamma1_map L') (PowerSeries.ext fun n ↦ ?_)
  rw [ModularForm.qExpansion_twist_coeff, ModularForm.qExpansion_depletion_coeff,
    DirichletCharacter.one_natCast]
  split_ifs with hn hpn hpn
  · exact absurd (hn.symm.eq_one_of_dvd hpn) hp.one_lt.ne'
  · rw [one_mul]
  · rw [zero_mul]
  · exact absurd ((Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hp).mpr hpn))) hn

/-- **Depleting a twisted cusp form at an index not coprime to the modulus does not change
it.** The cusp-form reading of `ModularForm.coe_depletion_twist_of_not_coprime`. -/
theorem _root_.CuspForm.coe_depletion_twist_of_not_coprime [NeZero M] [NeZero d] {L' : ℕ}
    [NeZero L'] (hdM : ¬ d.Coprime M) (ψ : DirichletCharacter ℂ M) (hNL : N * M ∣ L)
    (hML : M * M ∣ L) (hLL' : L * d ∣ L') (hdL' : d * d ∣ L')
    (f : _root_.CuspForm ((Gamma1 N).map (mapGL ℝ)) k) :
    ⇑(CuspForm.depletion d hLL' hdL' (CuspForm.twist ψ hNL hML f)) =
      ⇑(CuspForm.twist ψ hNL hML f) := by
  rw [CuspForm.coe_depletion, CuspForm.coe_twist, ← ModularForm.twist_coe_cuspForm]
  exact ModularForm.coe_depletion_twist_of_not_coprime hdM ψ hNL hML hLL' hdL' _

/-- **Raising the modulus of the character by a prime depletes the twist of a cusp form.** The
cusp-form reading of `ModularForm.coe_twist_changeLevel_mul_eq_coe_depletion_twist`. -/
theorem _root_.CuspForm.coe_twist_changeLevel_mul_eq_coe_depletion_twist [NeZero M]
    [NeZero p] {L' L'' : ℕ} [NeZero L''] (hp : p.Prime) (ψ : DirichletCharacter ℂ M)
    (hNL : N * M ∣ L) (hML : M * M ∣ L) (hNL' : N * (M * p) ∣ L') (hML' : M * p * (M * p) ∣ L')
    (hLL'' : L * p ∣ L'') (hpL'' : p * p ∣ L'')
    (f : _root_.CuspForm ((Gamma1 N).map (mapGL ℝ)) k) :
    ⇑(CuspForm.twist (DirichletCharacter.changeLevel (dvd_mul_right M p) ψ) hNL' hML' f) =
      ⇑(CuspForm.depletion p hLL'' hpL'' (CuspForm.twist ψ hNL hML f)) := by
  rw [CuspForm.coe_twist, CuspForm.coe_depletion, ← ModularForm.twist_coe_cuspForm]
  exact ModularForm.coe_twist_changeLevel_mul_eq_coe_depletion_twist hp ψ hNL hML hNL' hML'
    hLL'' hpL'' _

/-- **The twist of a cusp form by the trivial character modulo a prime `p` is its
`p`-depletion.** -/
theorem _root_.CuspForm.coe_twist_one_eq_coe_depletion [NeZero p] {L' : ℕ}
    [NeZero L'] (hp : p.Prime) (hNL : N * p ∣ L) (hpL : p * p ∣ L) (hNL' : N * p ∣ L')
    (hpL' : p * p ∣ L') (f : _root_.CuspForm ((Gamma1 N).map (mapGL ℝ)) k) :
    ⇑(CuspForm.twist (1 : DirichletCharacter ℂ p) hNL hpL f) =
      ⇑(CuspForm.depletion p hNL' hpL' f) := by
  rw [CuspForm.coe_twist, CuspForm.coe_depletion]
  exact ModularForm.coe_twist_one_eq_coe_depletion hp hNL hpL hNL' hpL' _

/-! ### Checks -/

/-- The trivial character modulo `2` has conductor `1` but vanishes at the even integers. The twist
of `Δ` by it, at level `4`, is the `2`-depletion `(1 - V₂U₂)Δ`, which turns
`q - 24q² + 252q³ + ⋯` into `q + 252q³ + ⋯`; with `a₂ = 0` it is not `Δ`. -/
example (hNL : 1 * 2 ∣ 4) (hML : 2 * 2 ∣ 4) :
    ⇑(CuspForm.twist (1 : DirichletCharacter ℂ 2) hNL hML discriminantNewform.toCuspForm) =
      ⇑(CuspForm.depletion 2 hNL hML discriminantNewform.toCuspForm) ∧
    (qExpansion 1 (CuspForm.depletion 2 hNL hML discriminantNewform.toCuspForm)).coeff 1 = 1 ∧
    (qExpansion 1 (CuspForm.depletion 2 hNL hML discriminantNewform.toCuspForm)).coeff 2 = 0 ∧
    (qExpansion 1 (CuspForm.depletion 2 hNL hML discriminantNewform.toCuspForm)).coeff 3 =
      252 := by
  refine ⟨CuspForm.coe_twist_one_eq_coe_depletion Nat.prime_two hNL hML hNL hML _, ?_, ?_, ?_⟩
  · simp [ModularForm.discriminant_qExpansion_coeff_one]
  · simp
  · simp [ModularForm.discriminant_qExpansion_coeff_three]

/-- A quadratic character `ψ` has `ψ² = 1` on units, but the raw double twist `(f ⊗ ψ) ⊗ ψ` still
deletes the coefficients at the indices not prime to the modulus of `ψ`, the primes dividing it
among them. -/
example {m L' : ℕ} [NeZero m] (ψ : DirichletCharacter ℂ m) (hψ : ψ ^ 2 = 1) (hNL : N * m ∣ L)
    (hmL : m * m ∣ L) (hLL' : L * m ∣ L') (hmL' : m * m ∣ L')
    (f : _root_.CuspForm ((Gamma1 N).map (mapGL ℝ)) k) (n : ℕ) :
    (qExpansion 1 (CuspForm.twist ψ hLL' hmL' (CuspForm.twist ψ hNL hmL f))).coeff n =
      if n.Coprime m then (qExpansion 1 f).coeff n else 0 := by
  rw [CuspForm.qExpansion_twist_coeff, CuspForm.qExpansion_twist_coeff, ← mul_assoc]
  split_ifs with hn
  · rw [← sq, ← MulChar.pow_apply' ψ two_ne_zero, hψ,
      MulChar.one_apply ((ZMod.isUnit_iff_coprime n m).mpr hn), one_mul]
  · rw [MulChar.map_nonunit ψ (mt (ZMod.isUnit_iff_coprime n m).mp hn), zero_mul, zero_mul]

end TauCeti
