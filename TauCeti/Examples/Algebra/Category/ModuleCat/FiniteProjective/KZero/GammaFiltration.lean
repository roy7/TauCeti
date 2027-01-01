/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Algebra.Category.ModuleCat.FiniteProjective.KZero.GammaFiltration.Picard
public import TauCeti.Algebra.Category.ModuleCat.FiniteProjective.KZero.Lambda
import TauCeti.RingTheory.LambdaRing.Gamma.ZerothQuotient
import TauCeti.CategoryTheory.GrothendieckGroup.Monoidal.Lambda
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Complete
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Elementary
import TauCeti.RingTheory.MvPolynomial.Homogeneous.DirectSum
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Stability
import TauCeti.RingTheory.MvPolynomial.Symmetric.Sum
import TauCeti.Algebra.Category.ModuleCat.FiniteProjective.KZero.Semilocal
import TauCeti.Algebra.Module.Projective.Semilocal
import TauCeti.Topology.LocallyConstant.ClopenRingHom
import TauCeti.LinearAlgebra.ExteriorPower.ProjectiveDeterminant.Picard
import TauCeti.RingTheory.PicardGroup.TensorPower
import TauCeti.CategoryTheory.GrothendieckGroup.Split.Zero
import TauCeti.LinearAlgebra.InvariantBasisNumber
import TauCeti.RingTheory.Idempotents.Clopen.RankModule
import TauCeti.LinearAlgebra.ExteriorPower.ProjectiveDeterminant.BaseChange
import TauCeti.RingTheory.MvPolynomial.Symmetric.PowerSum.Basic
import TauCeti.RingTheory.MvPolynomial.Symmetric.Adjacent
import TauCeti.GroupTheory.Perm.AdjacentSwap.Closure
import TauCeti.Combinatorics.Young.BenderKnuth
import TauCeti.RingTheory.PowerSeries.Derivative
import TauCeti.LinearAlgebra.Finsupp.VectorSpace
import TauCeti.GroupTheory.Perm.FiberSubgroup
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Branching
import TauCeti.Combinatorics.Enumerative.Partition.Conjugate
import TauCeti.Data.List.Lex
import TauCeti.GroupTheory.Perm.SwapFactors
import TauCeti.RingTheory.Idempotents.Projective
import TauCeti.RingTheory.Idempotents.Quotient.Principal
import TauCeti.LinearAlgebra.TensorProduct.Prod
import TauCeti.Algebra.Order.BigOperators.Sum.Min
import TauCeti.RingTheory.Idempotents.Product
import TauCeti.CategoryTheory.GrothendieckGroup.ProjectiveResolution
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Sum
import TauCeti.Algebra.Category.FGModuleCat.Zero
import TauCeti.Algebra.Homology.ShortComplex.Opposite
import TauCeti.CategoryTheory.Preadditive.Mono
import TauCeti.LinearAlgebra.ExteriorPower.Invertible
import TauCeti.LinearAlgebra.ExteriorPower.BaseChange
import TauCeti.LinearAlgebra.ExteriorAlgebra.BaseChange
import TauCeti.LinearAlgebra.TensorPower.Basic
import TauCeti.LinearAlgebra.PiTensorProduct.Map
import TauCeti.RingTheory.PicardGroup.RankOne
import TauCeti.LinearAlgebra.Determinant.ConstantRank
import TauCeti.RingTheory.Spectrum.Prime.FreeLocus
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.Algebra.Module.Projective.FreeComplement
import TauCeti.RingTheory.Flat.Rank.Basic
import TauCeti.RingTheory.Artinian.Finrank
import TauCeti.LinearAlgebra.PiTensorProduct.Fin
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.RingTheory.MvPolynomial.Symmetric.FundamentalTheorem
import TauCeti.LinearAlgebra.End.Split
import TauCeti.RingTheory.PowerSeries.Rescale
import TauCeti.Order.Hom.PowersetCard
import TauCeti.Algebra.Module.GradedModule.Quotient
import TauCeti.LinearAlgebra.TensorProduct.Balanced.Pi
import TauCeti.LinearAlgebra.Matrix.Idempotent.Basic
import TauCeti.LinearAlgebra.Matrix.Triangular
import TauCeti.Algebra.BigOperators.Finset.Pairs
import TauCeti.Data.List.Sort
import TauCeti.Data.List.GetD
import TauCeti.RingTheory.PicardGroup.Contraction
import TauCeti.RingTheory.LocalRing.Module
import TauCeti.LinearAlgebra.Unimodular
import TauCeti.RingTheory.LocalRing.Residue
import TauCeti.Algebra.MonoidAlgebra.Basic
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.RingTheory.MvPolynomial.WeightedHomogeneous
import TauCeti.Algebra.MvPolynomial.Rename
import TauCeti.Algebra.MvPolynomial.Monomial
import TauCeti.Data.Finsupp.Multiset
import TauCeti.Data.List.Zip
import TauCeti.Topology.LocallyConstant.Basic
import TauCeti.Data.List.ProdOfFn
import TauCeti.LinearAlgebra.TensorProduct.Decomposition
import TauCeti.RingTheory.PowerSeries.CoeffProd
import TauCeti.LinearAlgebra.Matrix.ToLin
import TauCeti.LinearAlgebra.ExtendByZero
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.Algebra.Algebra.Prod
import TauCeti.LinearAlgebra.Dual.Lemmas
import TauCeti.RingTheory.Ideal.Maps
import TauCeti.LinearAlgebra.Pi
import TauCeti.Algebra.Group.Equiv.Pi
import TauCeti.Data.Finset.Pi
import TauCeti.Logic.Function.Extend
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.Data.Matrix.Block
import TauCeti.Logic.Equiv.Pi
import TauCeti.LinearAlgebra.Alternating.Basic
import TauCeti.Algebra.Ring.Units
import TauCeti.Data.Matrix.Mul
import TauCeti.Data.Int.Cast.Basic
import TauCeti.RingTheory.Idempotents.Module
import TauCeti.LinearAlgebra.Dimension.DirectSum
import TauCeti.Algebra.Group.Idempotent
import TauCeti.LinearAlgebra.End.Basic
import TauCeti.RingTheory.LocalRing.Basic
import TauCeti.LinearAlgebra.Submodule.Independent
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Checks for the rank augmentation of projective `K₀`

These checks run the rank λ-section and the γ-filtration of projective `K₀`
(`TauCeti.Algebra.Category.ModuleCat.FiniteProjective.KZero.GammaFiltration.Basic` and
`TauCeti.Algebra.Category.ModuleCat.FiniteProjective.KZero.GammaFiltration.Picard`) on small rings.

* Over a field every positive step of the γ-filtration vanishes, as it does over every semilocal
  ring.
* The zero ring has empty spectrum, so `H` is zero, and `K₀` is zero as well, since the rank is
  injective when reduced `K₀` vanishes.
* For a clopen set `U` of `Spec R`, the class `x` of rank `1 + χ_U`, which is `2` on `U` and `1`
  off it, has `λ² x = [P_U]`. The rank section is a λ-section, and pointwise
  `(2 choose 2) = 1` and `(1 choose 2) = 0`. It has Adams weight zero: `ψᵏ x = x` for `k ≥ 1`.
* On `Spec (k × k)`, for a field or more generally a domain `k`, the clopen set of the idempotent
  `(1, 0)` contains the prime `0 × k` but not the prime `k × 0`. So the class `x` above has rank
  `2` at one point and `1` at the other, and `λ² x = [P_U]` is not zero.
* For a line bundle `L`, the class `[L] - 1` lies in `F²` only if `L` is trivial, and `gr¹ ≃ Pic R`
  sends it to `L`. The class `[R]` itself does not lie in `F²` unless `R = 0`: its determinant is
  trivial but its rank is `1`, so the condition on the rank cannot be dropped.
-/

public noncomputable section

open TopologicalSpace

universe u

namespace TauCeti.FiniteProjectiveModules.GammaFiltrationChecks

/-- Over a field, every positive step of the γ-filtration of projective `K₀` vanishes. -/
example (k : Type u) [Field k] {n : ℕ} (hn : n ≠ 0) :
    (exteriorLambda k).gammaFiltration (reducedK0 k) n = ⊥ :=
  gammaFiltration_reducedK0_eq_bot k hn

/-- The zero ring has empty spectrum, so `H` is zero, and so is `K₀`: the zero ring has no maximal
ideals, so reduced `K₀` vanishes and the rank is injective. -/
example : Subsingleton (LocallyConstant (PrimeSpectrum PUnit.{u + 1}) ℤ) ∧
    Subsingleton (SplitK0.{u} (finiteProjectiveModules PUnit.{u + 1}).FullSubcategory) := by
  have : IsEmpty (PrimeSpectrum PUnit.{u + 1}) :=
    ⟨fun p ↦ p.isPrime.ne_top (Subsingleton.elim _ _)⟩
  have : IsEmpty (MaximalSpectrum PUnit.{u + 1}) :=
    ⟨fun m ↦ m.isMaximal.ne_top (Subsingleton.elim _ _)⟩
  have hH : Subsingleton (LocallyConstant (PrimeSpectrum PUnit.{u + 1}) ℤ) :=
    ⟨fun _ _ ↦ LocallyConstant.ext isEmptyElim⟩
  exact ⟨hH, (rank_injective _).subsingleton⟩

/-- `λ²` of the class of rank `1 + χ_U` is the class of `P_U`. -/
theorem lambda_two_rankSection_one_add_charFn (R : Type u) [CommRing R]
    (U : Clopens (PrimeSpectrum R)) :
    (exteriorLambda R).lambda 2 (rankSection R (1 + LocallyConstant.charFn ℤ U.isClopen)) =
      SplitK0.of.{u} (clopenProjective R U) := by
  rw [← coe_rankSectionLambdaHom, ← PreLambdaHom.map_lambda, coe_rankSectionLambdaHom,
    ← rankSection_charFn]
  congr 1
  ext p
  -- Pointwise, `λ²` is `(2 choose 2) = 1` on `U` and `(1 choose 2) = 0` off it.
  by_cases hp : p ∈ (U : Set (PrimeSpectrum R))
  · simpa [hp, LocallyConstant.coe_charFn] using Ring.choose_natCast (R := ℤ) 2 2
  · simpa [hp, LocallyConstant.coe_charFn] using Ring.choose_natCast (R := ℤ) 1 2

/-- The class of rank `1 + χ_U` has Adams weight zero. -/
example (R : Type u) [CommRing R] (U : Clopens (PrimeSpectrum R)) {k : ℕ} (hk : k ≠ 0) :
    (exteriorLambda R).adams k (rankSection R (1 + LocallyConstant.charFn ℤ U.isClopen)) =
      rankSection R (1 + LocallyConstant.charFn ℤ U.isClopen) :=
  adams_rankSection R hk _

/-- The class of `[L] - 1` in `gr¹` corresponds to `L`. -/
example (R : Type u) [CommRing R] (L : CommRing.Pic R) :
    gammaFiltrationOneQuotientTwoEquivPic R (Submodule.Quotient.mk
      ⟨SplitK0.of.{u} (of R L) - 1, of_invertible_sub_one_mem_gammaFiltration_one L⟩) =
        .ofMul L := by
  simp

/-- For a nontrivial line bundle `L`, the class `[L] - 1` is not in `F²`. -/
example (R : Type u) [CommRing R] {L : CommRing.Pic R} (hL : L ≠ 1) :
    SplitK0.of.{u} (of R L) - 1 ∉ (exteriorLambda R).gammaFiltration (reducedK0 R) 2 := by
  rwa [of_invertible_sub_one_mem_gammaFiltration_two_iff, CommRing.Pic.mk_eq_self]

/-- Over a nonzero ring, `1 = [R]` has trivial determinant but is not in `F²`. -/
example (R : Type u) [CommRing R] [Nontrivial R] :
    det R 1 = 0 ∧ 1 ∉ (exteriorLambda R).gammaFiltration (reducedK0 R) 2 := by
  refine ⟨det_one, fun h ↦ ?_⟩
  obtain ⟨p⟩ : Nonempty (PrimeSpectrum R) := inferInstance
  simpa using LocallyConstant.congr_fun (mem_gammaFiltration_two_iff.1 h).1 p

variable (k : Type u) [CommRing k]

/-- The clopen set of `Spec (k × k)` of the idempotent `(1, 0)`. -/
def firstComponent : Clopens (PrimeSpectrum (k × k)) :=
  PrimeSpectrum.isIdempotentElemEquivClopens ⟨(1, 0), isIdempotentElem_iff.2 (by simp)⟩

variable [IsDomain k]

/-- The prime `0 × k`, the kernel of the first projection. -/
def fstPoint : PrimeSpectrum (k × k) :=
  ⟨RingHom.ker (RingHom.fst k k), RingHom.ker_isPrime _⟩

/-- The prime `k × 0`, the kernel of the second projection. -/
def sndPoint : PrimeSpectrum (k × k) :=
  ⟨RingHom.ker (RingHom.snd k k), RingHom.ker_isPrime _⟩

theorem fstPoint_mem_firstComponent : fstPoint k ∈ firstComponent k := by
  rw [← SetLike.mem_coe, firstComponent, PrimeSpectrum.coe_isIdempotentElemEquivClopens_apply,
    SetLike.mem_coe, PrimeSpectrum.mem_basicOpen]
  simp [fstPoint]

theorem sndPoint_notMem_firstComponent : sndPoint k ∉ firstComponent k := by
  rw [← SetLike.mem_coe, firstComponent, PrimeSpectrum.coe_isIdempotentElemEquivClopens_apply,
    SetLike.mem_coe, PrimeSpectrum.mem_basicOpen, not_not]
  simp [sndPoint]

/-- On `Spec (k × k)`, the class of rank `1 + χ_U` for the first component `U` has rank `2` at
`0 × k` and rank `1` at `k × 0`. -/
example :
    rank (k × k) (rankSection (k × k)
        (1 + LocallyConstant.charFn ℤ (firstComponent k).isClopen)) (fstPoint k) = 2 ∧
      rank (k × k) (rankSection (k × k)
        (1 + LocallyConstant.charFn ℤ (firstComponent k).isClopen)) (sndPoint k) = 1 := by
  simp [LocallyConstant.coe_charFn, fstPoint_mem_firstComponent,
    sndPoint_notMem_firstComponent]

/-- On `Spec (k × k)`, `λ²` of the class of rank `1 + χ_U` is not zero: it is `[P_U]`, which has
rank one at `0 × k`. -/
example :
    (exteriorLambda (k × k)).lambda 2
      (rankSection (k × k) (1 + LocallyConstant.charFn ℤ (firstComponent k).isClopen)) ≠ 0 := by
  rw [lambda_two_rankSection_one_add_charFn]
  intro h
  have := LocallyConstant.congr_fun (congrArg (rank (k × k)) h) (fstPoint k)
  simp [LocallyConstant.coe_charFn, fstPoint_mem_firstComponent] at this

end TauCeti.FiniteProjectiveModules.GammaFiltrationChecks
