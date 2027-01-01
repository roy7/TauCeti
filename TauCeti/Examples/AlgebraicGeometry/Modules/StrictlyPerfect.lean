/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.Modules.StrictlyPerfect.Basic
public import Mathlib.Algebra.Homology.HomotopyCategory.Pretriangulated
import Mathlib.Algebra.Polynomial.Basic
import TauCeti.AlgebraicGeometry.Modules.Unit
import Mathlib.Data.Rat.Floor
import Mathlib.Data.Nat.Totient
import TauCeti.AlgebraicGeometry.VectorBundle.Retract
import TauCeti.AlgebraicGeometry.VectorBundle.Affine.Basic
import TauCeti.AlgebraicGeometry.Modules.Tilde.Dual
import TauCeti.AlgebraicGeometry.VectorBundle.OpenCover
import TauCeti.Algebra.Homology.HomotopyCategory.Bounded.Functor
import TauCeti.Algebra.Homology.CochainComplex.SingleFunctors
import TauCeti.Algebra.Homology.HomologicalComplex.Double
import TauCeti.Algebra.Homology.Embedding.CochainComplex
import TauCeti.CategoryTheory.ObjectProperty.LimitsOfShape
import TauCeti.CategoryTheory.ObjectProperty.Small
import TauCeti.Algebra.Homology.HomotopyCofiber
import TauCeti.Algebra.Homology.HomotopyCategory.HomComplex.Basic
import TauCeti.Algebra.Category.ModuleCat.FiniteProjective.Dualizable
import TauCeti.AlgebraicGeometry.VectorBundle.Dual.Basic
import TauCeti.AlgebraicGeometry.LineBundle.Endomorphisms
import TauCeti.CategoryTheory.Core
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Invertible.TensorProduct.Closure
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Associator
import TauCeti.AlgebraicGeometry.Modules.Tilde.Monoidal
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.Algebra.Homology.EssentiallySmall
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.CategoryTheory.ObjectProperty.Extensions
import TauCeti.Algebra.Category.ModuleCat.CartanMap.Basic
import TauCeti.CategoryTheory.GrothendieckGroup.ProjectiveResolution
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Sum
import TauCeti.Algebra.Category.FGModuleCat.Zero
import TauCeti.Algebra.Homology.ShortComplex.Opposite
import TauCeti.CategoryTheory.Preadditive.Mono
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Colimits
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Kernels
import TauCeti.AlgebraicGeometry.Modules.Tilde.Basic
import TauCeti.AlgebraicGeometry.Modules.FinitePresentation.Instances
import TauCeti.AlgebraicGeometry.Modules.Biprod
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
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Biprod
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Monoidal
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FinitePresentation
import TauCeti.CategoryTheory.Monoidal.Closed.Preadditive
import TauCeti.CategoryTheory.Monoidal.Functor.Restriction
import TauCeti.CategoryTheory.Retract.Whiskering
import TauCeti.CategoryTheory.Shift.CommShift.Basic
import TauCeti.Algebra.Category.ModuleCat.Presheaf.TensorProduct.Stalk.Equiv
import TauCeti.Topology.Sheaves.Stalks
import TauCeti.CategoryTheory.Limits.ConcreteCategory.ZeroObjects
import TauCeti.CategoryTheory.Sites.CoverLifting
import TauCeti.CategoryTheory.Monoidal.Rigid.Functor
import TauCeti.CategoryTheory.Monoidal.Closed.Basic
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Restriction
import TauCeti.Algebra.Category.ModuleCat.Sheaf.ExtensionByZero
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.ObjectProperty.Kernels
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Adjunction.Mates
import TauCeti.AlgebraicGeometry.Modules.Pushforward.Basic
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.CategoryTheory.Comma.Over
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.Algebra.Category.ModuleCat.Presheaf.IsMonoidalW
import TauCeti.CategoryTheory.MorphismProperty.Colimits
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.Topology.LocallyConstant.Fiber
import TauCeti.Topology.LocallyConstant.Basic
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic

/-!
# Examples of strict perfectness on schemes

The structure sheaf in degree zero is strictly perfect, as is the two-term complex on the
affine line whose differential is multiplication by the polynomial variable.

On every nonempty scheme `X`, the zero-differential cochain complex `nonposStructureComplex X`
with `𝒪_X` in all nonpositive degrees `i ≤ 0` and `0` in all positive degrees `i > 0` has
finite locally free terms, yet fails to be strictly perfect because it is unbounded below.

Moreover, the mapping cone of the identity of `nonposStructureComplex X` is contractible
(`CochainComplex.mappingCone.homotopyToZeroOfId`), yet still fails to be strictly perfect, so strict
perfectness is not invariant under homotopy equivalence. Every complex on the empty scheme is
strictly perfect.
-/

open CategoryTheory Limits ZeroObject MonoidalCategory HomologicalComplex AlgebraicGeometry

namespace AlgebraicGeometry.Scheme.Modules

universe u

noncomputable section

/-- The cochain complex on `X` with zero differentials, `𝒪_X` in all nonpositive degrees `i ≤ 0`,
and `0` in all positive degrees `i > 0`. On every nonempty scheme, this has finite locally free
terms yet fails to be strictly perfect. -/
public def nonposStructureComplex (X : Scheme.{u}) : CochainComplex X.Modules ℤ where
  X i := if i ≤ 0 then 𝟙_ X.Modules else 0
  d _ _ := 0

@[simp]
public lemma nonposStructureComplex_d (X : Scheme.{u}) (i j : ℤ) :
    (nonposStructureComplex X).d i j = 0 :=
  (rfl)

@[simp]
public lemma nonposStructureComplex_X_of_le (X : Scheme.{u}) {i : ℤ} (hi : i ≤ 0) :
    (nonposStructureComplex X).X i = 𝟙_ X.Modules :=
  ite_eq_left hi

@[simp]
public lemma nonposStructureComplex_X_of_pos (X : Scheme.{u}) {i : ℤ} (hi : 0 < i) :
    (nonposStructureComplex X).X i = 0 :=
  ite_eq_right (not_le.mpr hi)

/-- Every term of `nonposStructureComplex X` is finite locally free. -/
public theorem isFiniteLocallyFree_nonposStructureComplex_X (X : Scheme.{u}) (i : ℤ) :
    isFiniteLocallyFree X ((nonposStructureComplex X).X i) := by
  by_cases hi : i ≤ 0
  · rw [nonposStructureComplex_X_of_le X hi]
    exact (isFiniteLocallyFree X).prop_unit
  · rw [nonposStructureComplex_X_of_pos X (not_le.mp hi)]
    exact (isFiniteLocallyFree X).prop_zero

/-- On any nonempty scheme, `nonposStructureComplex X` has finite locally free terms but is not
strictly perfect because it is unbounded below. -/
@[simp]
public theorem not_isStrictlyPerfect_nonposStructureComplex (X : Scheme.{u}) [Nonempty X] :
    ¬ isStrictlyPerfect X (nonposStructureComplex X) :=
  fun h ↦ CochainComplex.not_bounded_of_forall_le_not_isZero (n := 0)
    (fun i hi ↦ by rw [nonposStructureComplex_X_of_le X hi]; exact not_isZero_unit X)
    ((isStrictlyPerfect_iff _).mp h).1

/-- On a nonempty scheme, the identity cone of `nonposStructureComplex X` is unbounded. -/
@[simp]
public theorem not_isStrictlyPerfect_mappingCone_id_nonposStructureComplex (X : Scheme.{u})
    [Nonempty X] :
    ¬ isStrictlyPerfect X (CochainComplex.mappingCone (𝟙 (nonposStructureComplex X))) :=
  fun h ↦ CochainComplex.not_bounded_of_forall_le_not_isZero (n := 0) (fun i hi h0 ↦ by
    have hterm : IsZero ((nonposStructureComplex X).X i) :=
      ((CochainComplex.mappingCone.isZero_X_iff _ i).mp h0).2
    rw [nonposStructureComplex_X_of_le X hi] at hterm
    exact not_isZero_unit X hterm) ((isStrictlyPerfect_iff _).mp h).1

/-- The identity cone of `nonposStructureComplex X` is contractible: its identity is homotopic to
zero. Together with `not_isStrictlyPerfect_mappingCone_id_nonposStructureComplex`, this shows that
strict perfectness is not invariant under homotopy equivalence. -/
example (X : Scheme.{u}) :
    Homotopy (𝟙 (CochainComplex.mappingCone (𝟙 (nonposStructureComplex X)))) 0 :=
  CochainComplex.mappingCone.homotopyToZeroOfId (nonposStructureComplex X)

/-- `𝒪_X` in degree zero is strictly perfect. -/
example (X : Scheme.{u}) :
    isStrictlyPerfect X ((single X.Modules (.up ℤ) 0).obj (𝟙_ X.Modules)) :=
  isStrictlyPerfect_single 0 (isFiniteLocallyFree X).prop_unit

/-- On the affine line `Spec k[X]`, the two-term complex `𝒪 → 𝒪` in degrees `-1` and `0` whose
differential is multiplication by the variable `X` is strictly perfect. -/
example (k : Type u) [CommRing k] :
    let A := CommRingCat.of (Polynomial k)
    let m : ModuleCat.of A A ⟶ ModuleCat.of A A :=
      ModuleCat.ofHom (LinearMap.mulLeft A (Polynomial.X : A))
    isStrictlyPerfect (Spec A)
      (double ((tilde.functor A).map m) (i₀ := (-1 : ℤ)) (i₁ := 0) (by simp)) :=
  isStrictlyPerfect_double _ _ (TauCeti.AlgebraicGeometry.isFiniteLocallyFree_tilde _)
    (TauCeti.AlgebraicGeometry.isFiniteLocallyFree_tilde _)

/-- On the empty scheme every complex is strictly perfect. -/
example (E : CochainComplex (∅ : Scheme.{u}).Modules ℤ) : isStrictlyPerfect ∅ E :=
  isStrictlyPerfect_of_isEmpty E

end

end AlgebraicGeometry.Scheme.Modules
