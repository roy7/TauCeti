/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.RingTheory.Prismatic.Crystalline
public import TauCeti.RingTheory.Prismatic.Flat.Bounded
import Mathlib.Combinatorics.Matroid.Init
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Algebra.Order.Algebra
public import Mathlib.Data.Nat.Notation
import TauCeti.RingTheory.Localization.Away.MayerVietoris
import TauCeti.RingTheory.Localization.Away.Presentation
import TauCeti.Algebra.Homology.DerivedCategory.HomFromProjective.Basic
import TauCeti.Algebra.Homology.ModuleCat.KInjective
import TauCeti.Algebra.Homology.ModelCategory.KInjective.Tower.Basic
import TauCeti.Algebra.Homology.Single.Projective
import TauCeti.Algebra.Homology.DerivedCategory.KProjective
import TauCeti.Algebra.Homology.DerivedCategory.Coproduct
import TauCeti.Algebra.Homology.HomotopyCategory.Coproduct
import TauCeti.CategoryTheory.Triangulated.Orthogonal.Basic
import TauCeti.CategoryTheory.ObjectProperty.Orthogonal
import TauCeti.RingTheory.AdicCompletion.Topology
import TauCeti.Algebra.Category.ModuleCat.Tower.KInjective
import TauCeti.Algebra.Category.ModuleCat.Tower.Subsequence.LimOne
import TauCeti.Algebra.Category.ModuleCat.Tower.TowerLim
import TauCeti.Algebra.Homology.HomotopyCategory.KInjective
import TauCeti.Algebra.Homology.LinearHomComplex.Cohomology
import TauCeti.Algebra.Homology.HomotopyCategory.HomComplex.Cohomology
import TauCeti.Algebra.Homology.ShortComplex.Limit
import TauCeti.Algebra.Homology.Monoidal.KFlat.HomologicalFunctor
import TauCeti.Algebra.Homology.Monoidal.KFlat.LeftDerivedTensor.Linear
import TauCeti.Algebra.Homology.DerivedCategory.Linear
import TauCeti.Algebra.Homology.Monoidal.Linear
import TauCeti.Algebra.Homology.Monoidal.KFlat.Tensor
import TauCeti.Algebra.Homology.Monoidal.KFlat.Resolution
import TauCeti.CategoryTheory.Localization.DerivabilityStructure.OfFunctorialResolutions
import TauCeti.CategoryTheory.Localization.DerivabilityStructure.Derives
import TauCeti.Algebra.Homology.Bifunctor.Colimit
import TauCeti.Algebra.Homology.TotalComplex.Colimit
import TauCeti.Algebra.Homology.Monoidal.Homology.Connecting
import TauCeti.Algebra.Homology.Single.Coproduct
import TauCeti.Algebra.Homology.TotalComplex.Additive
import TauCeti.Algebra.Homology.Bifunctor.TwoTermSupport
import TauCeti.Algebra.Homology.Monoidal.Summand
import TauCeti.Algebra.Homology.Monoidal.Basic
import TauCeti.Algebra.Category.ModuleCat.Products
import TauCeti.Algebra.Homology.Bifunctor.Associator
import TauCeti.Algebra.Homology.Bifunctor.Support
import TauCeti.Algebra.Homology.Bifunctor.Homotopy
import TauCeti.RingTheory.WittVector.Complete
import TauCeti.Algebra.Homology.ShortComplex.Colimit
import TauCeti.Algebra.Homology.Ext.Presentation
import TauCeti.CategoryTheory.ObjectProperty.Shift
import TauCeti.Algebra.Homology.HomotopyCategory.HomComplex.Basic
import TauCeti.RingTheory.AdicCompletion.Principal
import TauCeti.RingTheory.WittVector.Frobenius.Basic
import TauCeti.RingTheory.WittVector.Units
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Topology.Algebra.Valued.NormedValued
import TauCeti.RingTheory.Valuation.Integers
import TauCeti.Algebra.Category.ModuleCat.Monoidal.Tor.Basic
import TauCeti.Algebra.Category.ModuleCat.Projective.QuotientResolution
import TauCeti.Algebra.Homology.Monoidal.Homology.Tensor
import TauCeti.CategoryTheory.Monoidal.Preadditive
import TauCeti.CategoryTheory.Linear.Int
import TauCeti.Algebra.Homology.EssentiallySmall
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.Analysis.Normed.Ring.Units
import TauCeti.Topology.Algebra.Group.Units.TotallyDisconnected
import TauCeti.Topology.Algebra.Group.Connected
import TauCeti.Topology.Algebra.IsOpenUnits
import TauCeti.RingTheory.AdicCompletion.Pow
import TauCeti.Algebra.Homology.ShortComplex.Splitting
import TauCeti.Algebra.Homology.Homotopy
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.Algebra.Homology.Embedding.StupidTrunc
import TauCeti.RingTheory.Ideal.TensorProduct
import TauCeti.Algebra.Module.Submodule.LinearMap.Basic
import TauCeti.Algebra.Category.ModuleCat.Monoidal.Free
import TauCeti.CategoryTheory.Monoidal.Limits
import TauCeti.CategoryTheory.Shift.CommShift.Basic
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.Algebra.Homology.ModuleCat.Basic
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Limits.Final
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.RingTheory.Polynomial.Ideal
import TauCeti.RingTheory.PicardGroup.Submodule
import TauCeti.LinearAlgebra.End.TensorProduct
import TauCeti.LinearAlgebra.End.LocallyNilpotent.Commute
import TauCeti.RingTheory.Ideal.Quotient.Operations
import TauCeti.Algebra.Module.SpanRank
import TauCeti.LinearAlgebra.TensorProduct.Torsion
import TauCeti.LinearAlgebra.TensorProduct.Kernel
import TauCeti.Topology.Algebra.Nonarchimedean.AdicTopology.Basic
import TauCeti.Topology.ConnectedComponents
import TauCeti.Topology.PathComponent
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Algebra.TopologicallyNilpotent.Basic
import TauCeti.Algebra.Exact.Pi
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic

/-!
# Examples of completely flat modules over bounded prisms

* For `M = A`, the results on completely flat modules over a bounded prism `(A, I)` recover the
  classical `(p, I)`-adic completeness of `A` and the bounded `p`-power torsion of `A ⧸ I ^ n`.
* Derived completeness of `M` cannot be omitted: over the prism `(ℤ_p, (p))`, the module `ℚ_p` is
  completely flat, but it is neither classically nor derived `p`-complete.
-/

public section

open TauCeti TauCeti.DerivedDeRham

universe u

variable {p : ℕ} [Fact p.Prime]

section Ring

variable {A : Type u} [CommRing A] [DeltaRing p A] {P : Prism p A}

/-- For `M = A`: a bounded prism is classically `(p, I)`-adically complete. -/
example (hP : P.IsBounded) : IsAdicComplete (Ideal.span {(p : A)} ⊔ P.ideal) A :=
  hP.isAdicComplete_of_isCompletelyFlatModule (M := .of A A) (isCompletelyFlatModule_of_flat _)
    P.isDerivedComplete

/-- For `M = A`: `A ⧸ I ^ n` has bounded `p`-power torsion. -/
example (hP : P.IsBounded) : ∃ k : ℕ, ∀ n m (x : A), (p : A) ^ m * x ∈ P.ideal ^ n →
    (p : A) ^ (k * n) * x ∈ P.ideal ^ n := by
  simpa using hP.exists_forall_pow_smul_mem_pow_smul_top (M := .of A A)
    (isCompletelyFlatModule_of_flat _) P.isDerivedComplete

end Ring

/-- `ℚ_p` is completely flat over the bounded prism `(ℤ_p, (p))`, but not classically complete. -/
example : IsCompletelyFlatModule ℤ_[p] (Ideal.span {(p : ℤ_[p])} ⊔ (Prism.padicInt (p := p)).ideal)
      (.of ℤ_[p] ℚ_[p]) ∧
    ¬IsAdicComplete (Ideal.span {(p : ℤ_[p])} ⊔ (Prism.padicInt (p := p)).ideal) ℚ_[p] := by
  have : Module.Flat ℤ_[p] ℚ_[p] := IsLocalization.flat ℚ_[p] (nonZeroDivisors ℤ_[p])
  refine ⟨isCompletelyFlatModule_of_flat _, fun h ↦ one_ne_zero (α := ℚ_[p]) ?_⟩
  -- `1` is divisible by every power of `p`.
  refine h.toIsHausdorff.haus 1 fun n ↦ ?_
  rw [SModEq.zero]
  have hp : (p : ℚ_[p]) ≠ 0 := by exact_mod_cast (Fact.out : p.Prime).ne_zero
  have h1 : (p : ℤ_[p]) ^ n • ((p : ℚ_[p]) ^ n)⁻¹ = 1 := by
    rw [Algebra.smul_def, map_pow, map_natCast, mul_inv_cancel₀ (pow_ne_zero n hp)]
  rw [← h1]
  exact Submodule.smul_mem_smul (Ideal.pow_mem_pow
    (Ideal.mem_sup_left (Ideal.mem_span_singleton_self _)) n) Submodule.mem_top

/-- Over `(ℤ_p, (p))`, `ℚ_p` is not derived `p`-complete, so the theorems do not apply to it. -/
example : ¬IsDerivedComplete (Ideal.span {(p : ℤ_[p])} ⊔ (Prism.padicInt (p := p)).ideal)
    ℚ_[p] := by
  intro h
  refine not_subsingleton ℚ_[p] <| h.subsingleton_of_smul_top_eq_top
    ((Submodule.fg_span_singleton _).sup (Prism.padicInt (p := p)).fg_ideal) <|
      top_unique fun x _ ↦ ?_
  have hp : (p : ℚ_[p]) ≠ 0 := by exact_mod_cast (Fact.out : p.Prime).ne_zero
  have h1 : (p : ℤ_[p]) • ((p : ℚ_[p])⁻¹ * x) = x := by
    rw [Algebra.smul_def, map_natCast, mul_inv_cancel_left₀ hp]
  rw [← h1]
  exact Submodule.smul_mem_smul (Ideal.mem_sup_left (Ideal.mem_span_singleton_self _))
    Submodule.mem_top
