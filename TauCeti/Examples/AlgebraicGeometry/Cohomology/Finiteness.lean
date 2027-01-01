/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.RingTheory.PowerSeries.Inverse
import TauCeti.AlgebraicGeometry.Cohomology.HigherDirectImage.Affine
import TauCeti.AlgebraicGeometry.Cohomology.ProjectiveLine.Pushforward
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveLine.ClosedImmersion
import TauCeti.AlgebraicGeometry.Cohomology.Spec
import TauCeti.AlgebraicGeometry.Modules.Tilde.Pushforward.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Proper
import TauCeti.RingTheory.Flat.NonZeroDivisors
import TauCeti.RingTheory.Adjoin.Inverse
import TauCeti.AlgebraicGeometry.Cohomology.ProjectiveSpace.Vanishing
import TauCeti.AlgebraicGeometry.Cohomology.ProjectiveSpectrum
import TauCeti.AlgebraicGeometry.Cohomology.FiniteCover
import TauCeti.AlgebraicGeometry.Cohomology.PushforwardAcyclic.Linear
import TauCeti.AlgebraicGeometry.Modules.Pushforward.HomologicalComplex
import TauCeti.AlgebraicGeometry.Cohomology.SectionsQuotient.Linear
import TauCeti.AlgebraicGeometry.Cohomology.MayerVietoris
import TauCeti.CategoryTheory.Sites.SheafCohomology.MayerVietoris
import TauCeti.AlgebraicGeometry.Cohomology.InjectiveResolution
import TauCeti.AlgebraicGeometry.Cohomology.Affine
import TauCeti.Topology.Sheaves.Cech.Basic
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Exact
import TauCeti.AlgebraicTopology.CechNerve.Basic
import TauCeti.AlgebraicTopology.CosimplicialObject.Homotopy
import TauCeti.CategoryTheory.Limits.FormalCoproducts.Cech
import TauCeti.Algebra.Homology.Functor.Resolution
import TauCeti.CategoryTheory.Sites.IsSheafFor
import TauCeti.Algebra.Homology.HomologicalComplex.FunctorCategory
import TauCeti.Algebra.Homology.HomologicalComplex.Corepresentable
import TauCeti.CategoryTheory.Sites.SheafCohomology.LongExactSequence
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Smooth
import TauCeti.AlgebraicGeometry.LineBundle.Pullback
import TauCeti.AlgebraicGeometry.LineBundle.Endomorphisms
import TauCeti.CategoryTheory.Core
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Invertible.TensorProduct.Closure
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Associator
import TauCeti.AlgebraicGeometry.Modules.Pullback.Flat
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Pullback.Flat
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.FiniteType
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Images
import TauCeti.AlgebraicGeometry.Modules.Restriction.FiniteType
import TauCeti.Algebra.Homology.HomotopyCategory.Functor
import TauCeti.Algebra.Homology.HomotopyCategory.Linear
import TauCeti.Algebra.Homology.HomotopyCategory.PreservesHomology
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.AlgebraicGeometry.Geometrically.Integral
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.AlgebraicGeometry.RationalPoint.Basic
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ClosedImmersion
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Integral
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.KrullDimension
import TauCeti.AlgebraicGeometry.Scheme.Regular.LocalRing
import TauCeti.CategoryTheory.Preadditive.Yoneda
import TauCeti.Algebra.Homology.Linear
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.LinearAlgebra.SymmetricAlgebra.FiniteType
import TauCeti.AlgebraicGeometry.Scheme.GenericPoint.Basic
import TauCeti.RingTheory.Localization.TensorProduct
import TauCeti.AlgebraicGeometry.Scheme.CodimensionOnePoint
import TauCeti.Topology.NoetherianSpace.ClosedPoints
import TauCeti.AlgebraicGeometry.Morphisms.Separated
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Rank
import TauCeti.RingTheory.Flat.Rank.Basic
import TauCeti.RingTheory.RingHom.FiniteLocallyFree
import TauCeti.AlgebraicGeometry.ResidueDegree
import TauCeti.AlgebraicGeometry.Modules.FinitePresentation.Basic
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Presentation
import TauCeti.AlgebraicGeometry.Modules.FiniteType
import TauCeti.AlgebraicGeometry.Morphisms.Finite.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.TargetLocal
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Basic
import TauCeti.CategoryTheory.MorphismProperty.Composition
import TauCeti.CategoryTheory.Endomorphism.Power.Basic
import TauCeti.RingTheory.Flat.Localization
import TauCeti.RingTheory.Artinian.Finrank
import TauCeti.AlgebraicGeometry.Modules.AffineGlobalSections
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Colimits
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Cokernels
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Kernels
import TauCeti.AlgebraicGeometry.Modules.Tilde.Basic
import TauCeti.AlgebraicGeometry.Modules.FinitePresentation.Instances
import TauCeti.AlgebraicGeometry.Modules.Biprod
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Dualizable
import TauCeti.Algebra.Category.ModuleCat.Sheaf.LocalDuality
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.FinitePresentationDescent
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.FiniteLocallyFree
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FiniteLocallyFree
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Restriction.Closed
import TauCeti.CategoryTheory.Monoidal.Rigid.Preadditive
import TauCeti.AlgebraicGeometry.Modules.InternalHom.GlobalSections
import TauCeti.Algebra.Category.ModuleCat.Monoidal.Free
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Pushforward
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Hom
import TauCeti.Algebra.Category.ModuleCat.Sheaf.LocalIsomorphism
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Flat
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Projective
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Flat
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FiniteType
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Biprod
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Monoidal
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FinitePresentation
import TauCeti.CategoryTheory.Monoidal.Closed.Preadditive
import TauCeti.CategoryTheory.Monoidal.Functor.Restriction
import TauCeti.CategoryTheory.Retract.Whiskering
import TauCeti.CategoryTheory.Shift.CommShift.Basic
import TauCeti.CategoryTheory.Sites.Continuous
import TauCeti.CategoryTheory.Sites.Linear
import TauCeti.Topology.Sheaves.ClosedEmbedding
import TauCeti.Algebra.Category.ModuleCat.Presheaf.TensorProduct.Stalk.Equiv
import TauCeti.Topology.Sheaves.Stalks
import TauCeti.CategoryTheory.Limits.ConcreteCategory.ZeroObjects
import TauCeti.CategoryTheory.Sites.CoverLifting
import TauCeti.CategoryTheory.Monoidal.Rigid.Functor
import TauCeti.CategoryTheory.Monoidal.Closed.Basic
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Restriction
import TauCeti.AlgebraicGeometry.Modules.Restriction.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.ExtensionByZero
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.CategoryTheory.Adjunction.Mates
import TauCeti.AlgebraicGeometry.Modules.Pushforward.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Exactness
import TauCeti.CategoryTheory.Sites.Whiskering
import TauCeti.CategoryTheory.Sites.GlobalSections
import TauCeti.CategoryTheory.Limits.Final
import TauCeti.CategoryTheory.Sites.ExactImageSieve
import TauCeti.Algebra.Homology.ShortComplex.FunctorCategory
import TauCeti.CategoryTheory.Sites.Abelian.LocallySurjective
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.Algebra.Category.ModuleCat.Presheaf.IsMonoidalW
import TauCeti.CategoryTheory.MorphismProperty.Colimits
import TauCeti.LinearAlgebra.SymmetricAlgebra.Grading
import TauCeti.LinearAlgebra.SymmetricAlgebra.Basic
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.RingTheory.Length
import TauCeti.RingTheory.TensorProduct.IsBaseChange
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.LinearAlgebra.Dual.Basic
import TauCeti.RingTheory.Adjoin.Polynomial.Basic
import TauCeti.Algebra.Ring.NegOnePow
import TauCeti.Algebra.Polynomial.DivX
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Algebra.Algebra.Operations
import TauCeti.RingTheory.Ideal.Maps
import TauCeti.Algebra.Module.Submodule.Pointwise
import TauCeti.Algebra.GradedFunLike

/-!
# Tests for the hypotheses of finiteness of coherent cohomology

The coherence of the higher direct images `R^q f_* F` of a coherent sheaf `F` along a proper
morphism `f` to a locally Noetherian scheme needs no flatness of `f` or of `F`, but it does need
properness. These examples test both boundaries, on affine schemes and on the projective line.

* **Properness is used.** For a nonzero ring `R`, the affine line `Spec R[t] ⟶ Spec R` is not
  proper, and the zeroth cohomology `H⁰(Spec R[t], 𝒪) = R[t]` of its structure sheaf is not a
  finite `R`-module.
* **Flatness is not used.** For an element `t` of a ring `A`, the closed immersion
  `i : Spec (A ⧸ (t)) ⟶ Spec A` is finite, hence proper. Its direct image `i_* 𝒪` is the sheaf
  associated with the `A`-module `A ⧸ (t)`, and its positive higher direct images vanish, so
  every `R^q i_* 𝒪` is coherent when `A` is Noetherian. The zeroth cohomology
  `H⁰(Spec (A ⧸ (t)), 𝒪) = A ⧸ (t)` is a finite `A`-module killed by `t`. When `t` is a
  nonzerodivisor and not a unit, as `t` is in the power series ring `k⟦t⟧` over a field, neither
  `i` nor `H⁰` is flat over `A`.
* **A flat proper morphism can carry non-flat cohomology.** For `A = k⟦t⟧`, the projective line
  `ℙ¹_A` is proper and flat over `A`, and the special fibre `ℙ¹_{A/(t)}` is a closed subscheme.
  The direct image `F` of its structure sheaf to `ℙ¹_A` has `H⁰(ℙ¹_A, F) = A ⧸ (t)`, which is not
  flat over `A`, and `Hⁿ(ℙ¹_A, F) = 0` for `n ≥ 1`. The sheaf `F` is nonzero and killed by `t`, so
  it is not flat over the discrete valuation ring `A` either; the examples check only the
  statements about its cohomology.
-/

open CategoryTheory Limits AlgebraicGeometry PowerSeries

namespace TauCeti.AlgebraicGeometry

open Scheme.Modules

universe u

section AffineLine

variable (R : Type u) [CommRing R] [Nontrivial R]

/-- The affine line over a nonzero ring is not proper. -/
example : ¬ IsProper (Spec (.of (Polynomial R)) ↘ Spec (.of R)) := by
  rw [specOverSpec_over, IsProper.SpecMap_iff, CommRingCat.hom_ofHom, RingHom.finite_algebraMap]
  exact Polynomial.not_finite

/-- The global functions `R[t]` on the affine line over a nonzero ring `R` are not a finite
`R`-module, so finiteness of cohomology fails without properness. -/
example :
    ¬ Module.Finite R (Cohomology (InvertibleSheaf.trivial (Spec (.of (Polynomial R)))).obj 0) :=
  fun _ ↦ Polynomial.not_finite (R := R)
    (.equiv (cohomologyZeroTrivialSpecLinearEquiv R (.of (Polynomial R))))

/-- The structure sheaf of the affine line has no higher cohomology. -/
example (q : ℕ) :
    Subsingleton (Cohomology (InvertibleSheaf.trivial (Spec (.of (Polynomial R)))).obj (q + 1)) :=
  inferInstance

end AffineLine

section Quotient

variable {A : Type u} [CommRing A] (t : A)

/-- The closed immersion `Spec (A ⧸ (t)) ⟶ Spec A` is finite. -/
example : IsFinite (Spec (.of (A ⧸ Ideal.span {t})) ↘ Spec (.of A)) := by
  rw [specOverSpec_over, IsFinite.SpecMap_iff, CommRingCat.hom_ofHom,
    Ideal.Quotient.algebraMap_eq]
  exact .of_surjective _ Ideal.Quotient.mk_surjective

/-- The closed immersion `Spec (A ⧸ (t)) ⟶ Spec A` is proper. -/
example : IsProper (Spec (.of (A ⧸ Ideal.span {t})) ↘ Spec (.of A)) := by
  rw [specOverSpec_over, IsProper.SpecMap_iff, CommRingCat.hom_ofHom,
    Ideal.Quotient.algebraMap_eq]
  exact .of_surjective _ Ideal.Quotient.mk_surjective

/-- When `t` is a nonzerodivisor and not a unit, the closed immersion `Spec (A ⧸ (t)) ⟶ Spec A`
is not flat. -/
example (ht : t ∈ nonZeroDivisors A) (ht' : ¬ IsUnit t) :
    ¬ Flat (Spec (.of (A ⧸ Ideal.span {t})) ↘ Spec (.of A)) := by
  rw [specOverSpec_over, Flat.SpecMap_iff, CommRingCat.hom_ofHom, RingHom.flat_algebraMap_iff]
  exact Module.Flat.not_quotient_of_mem_nonZeroDivisors
    (by rwa [ne_eq, Ideal.span_singleton_eq_top]) ht (Ideal.mem_span_singleton_self t)

/-- The direct image of the structure sheaf along `Spec (A ⧸ (t)) ⟶ Spec A` is the sheaf
associated with the `A`-module `A ⧸ (t)`. -/
noncomputable example :
    (pushforward (Spec (.of (A ⧸ Ideal.span {t})) ↘ Spec (.of A))).obj
      (SheafOfModules.unit.{u} (Spec (.of (A ⧸ Ideal.span {t}))).ringCatSheaf) ≅
    tilde ((ModuleCat.restrictScalars
      (CommRingCat.ofHom (algebraMap A (A ⧸ Ideal.span {t}))).hom).obj
        (.of (A ⧸ Ideal.span {t}) (A ⧸ Ideal.span {t}))) :=
  (tildeRestrictScalarsIsoPushforward (CommRingCat.ofHom (algebraMap A (A ⧸ Ideal.span {t})))
    (.of (A ⧸ Ideal.span {t}) (A ⧸ Ideal.span {t}))).symm

/-- The positive higher direct images of the structure sheaf along `Spec (A ⧸ (t)) ⟶ Spec A`
vanish, with no flatness hypothesis. -/
example (q : ℕ) :
    IsZero (((Spec (.of (A ⧸ Ideal.span {t})) ↘ Spec (.of A)).higherDirectImage (q + 1)).obj
      (SheafOfModules.unit.{u} (Spec (.of (A ⧸ Ideal.span {t}))).ringCatSheaf)) :=
  Scheme.Hom.isZero_higherDirectImage_succ_of_isAffineHom _ _ q

/-- Over a Noetherian ring `A`, every higher direct image of the structure sheaf along
`Spec (A ⧸ (t)) ⟶ Spec A` is coherent, with no flatness hypothesis. -/
example [IsNoetherianRing A] (q : ℕ) :
    (((Spec (.of (A ⧸ Ideal.span {t})) ↘ Spec (.of A)).higherDirectImage q).obj
      (SheafOfModules.unit.{u}
        (Spec (.of (A ⧸ Ideal.span {t}))).ringCatSheaf)).IsFinitePresentation := by
  have : IsFinite (Spec (.of (A ⧸ Ideal.span {t})) ↘ Spec (.of A)) := by
    rw [specOverSpec_over, IsFinite.SpecMap_iff, CommRingCat.hom_ofHom,
      Ideal.Quotient.algebraMap_eq]
    exact .of_surjective _ Ideal.Quotient.mk_surjective
  exact Scheme.Hom.isFinitePresentation_higherDirectImage_of_isFinite _ _ q

/-- The zeroth cohomology of the structure sheaf of `Spec (A ⧸ (t))` is killed by `t`. -/
example (x : Cohomology (InvertibleSheaf.trivial (Spec (.of (A ⧸ Ideal.span {t})))).obj 0) :
    t • x = 0 := by
  apply (cohomologyZeroTrivialSpecLinearEquiv A (.of (A ⧸ Ideal.span {t}))).injective
  rw [LinearEquiv.map_smul, map_zero, Algebra.smul_def, Ideal.Quotient.algebraMap_eq,
    Ideal.Quotient.mk_singleton_self, zero_mul]

/-- The zeroth cohomology of the structure sheaf of `Spec (A ⧸ (t))` is a finite `A`-module. -/
example :
    Module.Finite A
      (Cohomology (InvertibleSheaf.trivial (Spec (.of (A ⧸ Ideal.span {t})))).obj 0) :=
  .equiv (cohomologyZeroTrivialSpecLinearEquiv A (.of (A ⧸ Ideal.span {t}))).symm

/-- When `t` is a nonzerodivisor and not a unit, the zeroth cohomology of the structure sheaf of
`Spec (A ⧸ (t))` is not flat over `A`. -/
example (ht : t ∈ nonZeroDivisors A) (ht' : ¬ IsUnit t) :
    ¬ Module.Flat A
      (Cohomology (InvertibleSheaf.trivial (Spec (.of (A ⧸ Ideal.span {t})))).obj 0) :=
  fun _ ↦ Module.Flat.not_quotient_of_mem_nonZeroDivisors
    (by rwa [ne_eq, Ideal.span_singleton_eq_top]) ht (Ideal.mem_span_singleton_self t)
    (.of_linearEquiv (cohomologyZeroTrivialSpecLinearEquiv A (.of (A ⧸ Ideal.span {t}))).symm)

end Quotient

section PowerSeries

variable (k : Type u) [Field k]

/-- The finite closed immersion `Spec (k⟦t⟧ ⧸ (t)) ⟶ Spec k⟦t⟧` is not flat, since `t` is a
nonzerodivisor of `k⟦t⟧` and not a unit. -/
example : ¬ Flat (Spec (.of (k⟦X⟧ ⧸ Ideal.span {(X : k⟦X⟧)})) ↘ Spec (.of k⟦X⟧)) := by
  rw [specOverSpec_over, Flat.SpecMap_iff, CommRingCat.hom_ofHom, RingHom.flat_algebraMap_iff]
  exact Module.Flat.not_quotient_of_mem_nonZeroDivisors
    (maximalIdeal_eq_span_X (k := k) ▸ (IsLocalRing.maximalIdeal.isMaximal _).ne_top)
    (mem_nonZeroDivisors_of_ne_zero X_ne_zero) (Ideal.mem_span_singleton_self _)

/-- The projective line over `k⟦t⟧` is proper over `k⟦t⟧`. -/
example : IsProper (projectiveLine k⟦X⟧ ↘ Spec (.of k⟦X⟧)) :=
  inferInstance

/-- The projective line over `k⟦t⟧` is flat over `k⟦t⟧`. -/
example : Flat (projectiveLine k⟦X⟧ ↘ Spec (.of k⟦X⟧)) :=
  have := SmoothOfRelativeDimension.smooth 1 (projectiveLine k⟦X⟧ ↘ Spec (.of k⟦X⟧))
  inferInstance

/-- The special fibre `ℙ¹_{k⟦t⟧/(t)}` is a closed subscheme of `ℙ¹_{k⟦t⟧}`. -/
example : IsClosedImmersion
    (projectiveLine.baseChangeProjection k⟦X⟧ (k⟦X⟧ ⧸ Ideal.span {(X : k⟦X⟧)})) :=
  inferInstance

/-- The zeroth cohomology on `ℙ¹_{k⟦t⟧}` of the structure sheaf of the special fibre is
`k⟦t⟧ ⧸ (t)`. -/
noncomputable example :
    Cohomology ((pushforward (projectiveLine.baseChangeProjection k⟦X⟧
      (k⟦X⟧ ⧸ Ideal.span {(X : k⟦X⟧)}))).obj
        (InvertibleSheaf.trivial (projectiveLine (k⟦X⟧ ⧸ Ideal.span {(X : k⟦X⟧)}))).obj) 0 ≃ₗ[k⟦X⟧]
      k⟦X⟧ ⧸ Ideal.span {(X : k⟦X⟧)} :=
  projectiveLine.cohomologyZeroPushforwardLinearEquiv _ _

/-- The first cohomology on `ℙ¹_{k⟦t⟧}` of the structure sheaf of the special fibre vanishes. -/
example :
    Subsingleton (Cohomology ((pushforward (projectiveLine.baseChangeProjection k⟦X⟧
      (k⟦X⟧ ⧸ Ideal.span {(X : k⟦X⟧)}))).obj
        (InvertibleSheaf.trivial (projectiveLine (k⟦X⟧ ⧸ Ideal.span {(X : k⟦X⟧)}))).obj) 1) :=
  inferInstance

/-- The zeroth cohomology on `ℙ¹_{k⟦t⟧}` of the structure sheaf of the special fibre is not flat
over `k⟦t⟧`. -/
example :
    ¬ Module.Flat k⟦X⟧ (Cohomology ((pushforward (projectiveLine.baseChangeProjection k⟦X⟧
      (k⟦X⟧ ⧸ Ideal.span {(X : k⟦X⟧)}))).obj
        (InvertibleSheaf.trivial (projectiveLine (k⟦X⟧ ⧸ Ideal.span {(X : k⟦X⟧)}))).obj) 0) :=
  fun _ ↦ Module.Flat.not_quotient_of_mem_nonZeroDivisors
    (maximalIdeal_eq_span_X (k := k) ▸ (IsLocalRing.maximalIdeal.isMaximal _).ne_top)
    (mem_nonZeroDivisors_of_ne_zero X_ne_zero) (Ideal.mem_span_singleton_self _)
    (.of_linearEquiv (projectiveLine.cohomologyZeroPushforwardLinearEquiv k⟦X⟧
      (k⟦X⟧ ⧸ Ideal.span {(X : k⟦X⟧)})).symm)

end PowerSeries

end TauCeti.AlgebraicGeometry
