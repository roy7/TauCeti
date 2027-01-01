/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.Algebra.Category.FGModuleCat.Ext.Comparison
import TauCeti.Algebra.Category.FGModuleCat.Residue.Ext
import TauCeti.Algebra.Category.FGModuleCat.Residue.Translate
import TauCeti.Algebra.Category.ModuleCat.AuslanderReiten.Formula
import TauCeti.Data.ZMod.LocalRing
import TauCeti.Data.ZMod.Nilpotent
import TauCeti.Algebra.Category.FGModuleCat.Residue.AlmostSplit
import TauCeti.Algebra.Module.AuslanderReiten.PresentationNaturality
import TauCeti.LinearAlgebra.Dual.ModuleMap
import TauCeti.CategoryTheory.Exact.YonedaExt.Injective
import TauCeti.CategoryTheory.Exact.YonedaExt.AlmostSplit
import TauCeti.Algebra.Module.AuslanderReiten.Injective
import TauCeti.Algebra.Module.AuslanderReiten.Inverse
import TauCeti.Algebra.Module.AuslanderReiten.Indecomposable
import TauCeti.Algebra.Module.AuslanderReiten.ProjectiveSummand
import TauCeti.Algebra.Category.ModuleCat.ProjectiveStable.Reflection
import TauCeti.Algebra.Module.AuslanderReiten.Full
import TauCeti.Algebra.Module.AuslanderReiten.Faithful
import TauCeti.RingTheory.MatlisDuality.Indecomposable
import TauCeti.Algebra.Module.AuslanderReiten.DoubleTranspose.Naturality
import TauCeti.Algebra.Category.ModuleCat.Projective.Stable
import TauCeti.Algebra.Module.MinimalProjectivePresentation.Finite
import TauCeti.CategoryTheory.Exact.YonedaExt.Projective
import TauCeti.CategoryTheory.Exact.YonedaExt.LongExact
import TauCeti.CategoryTheory.Exact.Bicartesian
import TauCeti.CategoryTheory.Abelian.CommSq.Basic
import TauCeti.CategoryTheory.AlmostSplit.Uniqueness
import TauCeti.Algebra.Homology.ShortComplex.LocalEnd
import TauCeti.CategoryTheory.Preadditive.MorphismIdeal.Linear
import TauCeti.CategoryTheory.Quotient.Basic
import TauCeti.Algebra.Category.ModuleCat.Indecomposable
import TauCeti.CategoryTheory.Functor.Indecomposable
import TauCeti.CategoryTheory.Preadditive.MorphismIdeal.Biproduct
import TauCeti.Algebra.Module.ProjectiveCover.Semiperfect
import TauCeti.Algebra.Module.ProjectiveCover.Simple
import TauCeti.RingTheory.Idempotents.Semiperfect
import TauCeti.RingTheory.Idempotents.Corner.Local
import TauCeti.RingTheory.Idempotents.Corner.Jacobson
import TauCeti.Algebra.Module.Projective.Local
import TauCeti.RingTheory.Idempotents.Conjugate
import TauCeti.RingTheory.Idempotents.Hom
import TauCeti.RingTheory.MatlisDuality.ArtinAlgebra
import TauCeti.Algebra.Module.Dual.ProjectiveInjective
import TauCeti.RingTheory.MatlisDuality.Semilocal
import TauCeti.Algebra.Module.Injective.Cogenerator.Basic
import TauCeti.Algebra.Module.Injective.Envelope.Existence
import TauCeti.Algebra.Module.Injective.Dual
import TauCeti.CategoryTheory.Preadditive.Indecomposable
import TauCeti.Algebra.Module.Submodule.Essential
import TauCeti.Order.Atoms
import TauCeti.Algebra.Homology.Ext.Realization
import TauCeti.RingTheory.Idempotents.Projective
import TauCeti.RingTheory.Idempotents.Quotient.Principal
import TauCeti.CategoryTheory.Preadditive.Endomorphism
import TauCeti.RingTheory.Artinian.FiniteLength
import TauCeti.Algebra.Homology.ShortComplex.Opposite
import TauCeti.CategoryTheory.Preadditive.Mono
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.Algebra.Module.LinearMap.Defs
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.Algebra.Module.LinearMap.EndQuotient
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Basic
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.RingTheory.LocalRing.Residue
import TauCeti.RingTheory.Jacobson.MulOpposite
import TauCeti.Algebra.Module.Projective.Schanuel
import TauCeti.RingTheory.Length
import TauCeti.Algebra.Module.Torsion.QuotientLinearMap
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Order.CompactlyGenerated
import TauCeti.Algebra.Module.Injective.SelfInjective
import TauCeti.Algebra.Module.Injective.Hom
import TauCeti.Algebra.Module.Equiv.Basic
import TauCeti.Algebra.Ring.Units
import TauCeti.RingTheory.Idempotents.Primitive.Decomposition
import TauCeti.RingTheory.Idempotents.Module
import TauCeti.Algebra.Module.Submodule.Map
import TauCeti.LinearAlgebra.Dimension.DirectSum
import TauCeti.RingTheory.KrullSchmidt.Existence
import TauCeti.RingTheory.KrullSchmidt.Uniqueness
import TauCeti.Logic.Equiv.Option
import TauCeti.RingTheory.KrullSchmidt.Exchange
import TauCeti.LinearAlgebra.Projection
import TauCeti.Order.SupIndep
import TauCeti.Algebra.Group.Idempotent
import TauCeti.LinearAlgebra.End.Basic
import TauCeti.RingTheory.LocalRing.Basic
import TauCeti.Algebra.Module.Submodule.Superfluous
import TauCeti.RingTheory.Jacobson.Module

/-!
# Tests: the Auslander–Reiten translate over `ℤ/p²ℤ`

For a prime `p`, the Auslander–Reiten translate of the residue field `ℤ/pℤ` over `ℤ/p²ℤ` is
`ℤ/pℤ`, computed with any coefficient module `E` of Matlis duality. This is the case
`R = ℤ/p²ℤ`, `ε = p` of `FGModuleCat.nonempty_arTranslate_residueFG_iso`.

Both sides of the Auslander–Reiten formula `(A/ℐ)(N, τM) ≅ D Ext¹(M, N)`
(`ModuleCat.auslanderReitenFormula`) for `A = ℤ/p²ℤ` and `M = N = ℤ/pℤ` have length one. The
underlying module `Ext¹(ℤ/pℤ, ℤ/pℤ)` is the residue field (`TauCeti.residueExt1Equiv`), so it has
length one, and its Matlis dual `D Ext¹` has the same length
(`TauCeti.length_linearMap_of_forall_isMaximal`).
-/

open CategoryTheory IsLocalRing

namespace TauCeti

variable (p : ℕ) [Fact p.Prime]

/-- **`τ (ℤ/pℤ) ≅ ℤ/pℤ` over `ℤ/p²ℤ`**, for every coefficient module `E` of Matlis duality. The
residue sequence `0 ⟶ ℤ/pℤ ⟶ ℤ/p²ℤ ⟶ ℤ/pℤ ⟶ 0` is almost split, so its left-hand end is the
translate of its right-hand end. -/
example (E : Type) [AddCommGroup E] [Module (ZMod (p ^ 2)) E] [Module.Injective (ZMod (p ^ 2)) E]
    [Module.Finite (ZMod (p ^ 2)) E] (hE : ∀ 𝔪 : Ideal (ZMod (p ^ 2)), 𝔪.IsMaximal →
      Module.length (ZMod (p ^ 2)) (ZMod (p ^ 2) ⧸ 𝔪 →ₗ[ZMod (p ^ 2)] E) = 1) :
    Nonempty (FGModuleCat.arTranslate.{0, 0, 0} (ZMod (p ^ 2)) E (residueFG (ZMod (p ^ 2))) ≅
      residueFG (ZMod (p ^ 2))) :=
  FGModuleCat.nonempty_arTranslate_residueFG_iso (ZMod.maximalIdeal_prime_pow_eq_span p 2)
    (by rw [← sq]; exact ZMod.natCast_pow_eq_zero_of_le p le_rfl)
    (ZMod.natCast_self_pow_ne_zero (Fact.out : p.Prime).one_lt one_lt_two) E hE

/-- **Both sides of the Auslander–Reiten formula have length one** for `M = N = ℤ/pℤ`, for every
finite projective presentation of `ℤ/pℤ` computing `τ`. The left side is `Hom(ℤ/pℤ, τ(ℤ/pℤ))`
modulo injectives; the right side is the Matlis dual `D Ext¹(ℤ/pℤ, ℤ/pℤ)`. The underlying module
`Ext¹(ℤ/pℤ, ℤ/pℤ)`, computed in all modules, also has length one: it is the residue field. -/
example (E : Type) [AddCommGroup E] [Module (ZMod (p ^ 2)) E]
    [Module.Injective (ZMod (p ^ 2)) E] (hE : ∀ 𝔪 : Ideal (ZMod (p ^ 2)), 𝔪.IsMaximal →
      Module.length (ZMod (p ^ 2)) (ZMod (p ^ 2) ⧸ 𝔪 →ₗ[ZMod (p ^ 2)] E) = 1)
    (P : FiniteProjectivePresentation (residueFG (ZMod (p ^ 2))).obj) :
    Module.length (ZMod (p ^ 2))
        ((ExactStructure.abelian _).injectivelyTrivialIdeal.quotientFunctor.obj
            (residueFG (ZMod (p ^ 2))).obj ⟶
          (ExactStructure.abelian _).injectivelyTrivialIdeal.quotientFunctor.obj
            (ModuleCat.matlisDualTranspose (ZMod (p ^ 2)) E P)) = 1 ∧
      Module.length (ZMod (p ^ 2)) ((ExactStructure.abelian _).Ext1
        (residueFG (ZMod (p ^ 2))).obj (residueFG (ZMod (p ^ 2))).obj →ₗ[ZMod (p ^ 2)] E) = 1 ∧
      Module.length (ZMod (p ^ 2)) ((ExactStructure.abelian (ModuleCat.{0} (ZMod (p ^ 2)))).Ext1
        (residueFG (ZMod (p ^ 2))).obj (residueFG (ZMod (p ^ 2))).obj) = 1 := by
  have hExt : Module.length (ZMod (p ^ 2))
      ((ExactStructure.abelian (ModuleCat.{0} (ZMod (p ^ 2)))).Ext1
        (residueFG (ZMod (p ^ 2))).obj (residueFG (ZMod (p ^ 2))).obj) = 1 := by
    -- `ℤ/pℤ ≅ Ext¹(ℤ/pℤ, ℤ/pℤ)` in finitely generated modules, then in all modules.
    rw [← ((residueExt1Equiv (ZMod.maximalIdeal_prime_pow_eq_span p 2)
        (ZMod.natCast_mul_self_eq_zero p)
        (ZMod.natCast_self_pow_ne_zero (Fact.out : p.Prime).one_lt one_lt_two)).trans
        (FGModuleCat.ext1LinearEquiv (ZMod (p ^ 2)) _ _)).length_eq]
    exact Ideal.length_quotient_eq_one _
  rw [(ModuleCat.auslanderReitenFormula (ZMod (p ^ 2)) E P _).length_eq,
    length_linearMap_of_forall_isMaximal hE, hExt]
  exact ⟨rfl, rfl, rfl⟩

end TauCeti
