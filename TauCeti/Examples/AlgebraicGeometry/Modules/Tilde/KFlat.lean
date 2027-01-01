/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.Modules.Tilde.KFlat
import TauCeti.CategoryTheory.Abelian.GrothendieckAxioms.Colim
import Mathlib.Data.Rat.Floor
import Mathlib.Data.Nat.Totient
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.KFlat
import TauCeti.Algebra.Homology.CochainComplex.ProjectiveResolution
import TauCeti.CategoryTheory.Localization.DerivabilityStructure.OfFunctorialResolutions
import TauCeti.Algebra.Homology.Bifunctor.Colimit
import TauCeti.Algebra.Homology.TotalComplex.Colimit
import TauCeti.Algebra.Homology.Monoidal.Homology.Connecting
import TauCeti.Algebra.Homology.Single.Coproduct
import TauCeti.Algebra.Homology.TotalComplex.Additive
import TauCeti.Algebra.Homology.Bifunctor.TwoTermSupport
import TauCeti.Algebra.Homology.Monoidal.Summand
import TauCeti.Algebra.Homology.Monoidal.Basic
import TauCeti.Algebra.Homology.Bifunctor.Single
import TauCeti.Algebra.Homology.Bifunctor.Homotopy
import TauCeti.Algebra.Homology.ShortComplex.Colimit
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Algebra.Homology.Monoidal.Homology.Tensor
import TauCeti.AlgebraicGeometry.Modules.Tilde.Monoidal
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.Algebra.Homology.CochainComplex.Opposite
import TauCeti.Algebra.Homology.ShortComplex.Splitting
import TauCeti.Algebra.Homology.Embedding.StupidTrunc
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.AlgebraicGeometry.Modules.AffineGlobalSections
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Colimits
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
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Biprod
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Monoidal
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FinitePresentation
import TauCeti.CategoryTheory.Monoidal.Closed.Preadditive
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Restriction.Basic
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
import TauCeti.AlgebraicGeometry.Modules.Restriction.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.ExtensionByZero
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Adjunction.Mates
import TauCeti.AlgebraicGeometry.Modules.Pushforward.Basic
import TauCeti.AlgebraicGeometry.Modules.Sheaf
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Exactness
import TauCeti.CategoryTheory.Sites.Limits
import TauCeti.CategoryTheory.Sites.Whiskering
import TauCeti.CategoryTheory.Sites.GlobalSections
import TauCeti.CategoryTheory.Sites.ConstantSheaf
import TauCeti.CategoryTheory.Limits.Final
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.CategoryTheory.Sites.ExactImageSieve
import TauCeti.Algebra.Homology.ShortComplex.FunctorCategory
import TauCeti.CategoryTheory.Comma.Over
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.Algebra.Category.ModuleCat.Presheaf.IsMonoidalW
import TauCeti.CategoryTheory.MorphismProperty.Colimits
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic

/-!
# Unbounded affine K-flat resolution checks

These examples exercise the native free cellular resolution and its natural augmentation on
arbitrary unbounded complexes. The degreewise associated sheaf of a complex of free modules with
zero differentials is K-flat, and the complex with one copy of `ℤ` in every integer degree gives
an example unbounded in both directions.
-/

noncomputable section

open CategoryTheory Limits MonoidalCategory AlgebraicGeometry HomologicalComplex CochainComplex
open TauCeti.AlgebraicGeometry

universe u

section FreeResolution

variable (R : CommRingCat.{u}) (K L : CochainComplex (ModuleCat.{u} R) ℤ)

example : IsKFlat ((kFlatResolutionFunctor
    (forget (ModuleCat.{u} R) ⋙ ModuleCat.free R) (ModuleCat.adj R).counit).obj K) :=
  inferInstance

example : QuasiIso ((kFlatResolutionNatTrans
    (forget (ModuleCat.{u} R) ⋙ ModuleCat.free R) (ModuleCat.adj R).counit).app K) :=
  inferInstance

example : IsKFlat (((tilde.functor R).mapHomologicalComplex (.up ℤ)).obj
    ((kFlatResolutionFunctor
      (forget (ModuleCat.{u} R) ⋙ ModuleCat.free R) (ModuleCat.adj R).counit).obj K)) :=
  inferInstance

example : QuasiIso (((tilde.functor R).mapHomologicalComplex (.up ℤ)).map
    ((kFlatResolutionNatTrans
      (forget (ModuleCat.{u} R) ⋙ ModuleCat.free R) (ModuleCat.adj R).counit).app K)) :=
  inferInstance

-- Naturality of the mapped augmentation, using the native resolution's action on morphisms.
example (f : K ⟶ L) :
    let E := forget (ModuleCat.{u} R) ⋙ ModuleCat.free R
    let p := (ModuleCat.adj R).counit
    let F := (tilde.functor R).mapHomologicalComplex (.up ℤ)
    F.map ((kFlatResolutionFunctor E p).map f) ≫ F.map ((kFlatResolutionNatTrans E p).app L) =
      F.map ((kFlatResolutionNatTrans E p).app K) ≫ F.map f := by
  intro E p F
  exact (Functor.whiskerRight (kFlatResolutionNatTrans E p) F).naturality f

-- Arbitrarily large bases in each degree; no upper or lower support bound.
example (I : ℤ → Type u) : IsKFlat (((tilde.functor R).mapHomologicalComplex (.up ℤ)).obj
    (graded (.up ℤ) fun n ↦ (ModuleCat.free R).obj (I n))) := by
  have := hasExactColimitsOfShape_discrete_of_nat (Spec R).Modules ℤ
  exact (tilde.functor R).isKFlat_map_graded _

end FreeResolution

-- A copy of `ℤ` in every degree becomes a copy of the structure sheaf in every degree.
-- Infer additivity over an abstract ring before specializing to the concrete bundled ring.
example :
    let R : CommRingCat.{0} := .of ℤ
    letI : (tilde.functor R).Additive :=
      (fun S : CommRingCat.{0} ↦ (inferInstance : (tilde.functor S).Additive)) R
    IsKFlat (((tilde.functor R).mapHomologicalComplex (.up ℤ)).obj
      (graded (.up ℤ) fun _ ↦ ModuleCat.of R R)) := by
  -- the same holds over every ring, where instances are found without help
  suffices h : ∀ R : CommRingCat.{0}, IsKFlat (((tilde.functor R).mapHomologicalComplex
      (.up ℤ)).obj (graded (.up ℤ) fun _ ↦ ModuleCat.of R R)) from h _
  intro R
  -- `R` is the free module on one generator, so its associated sheaf is flat
  let e : (ModuleCat.free R).obj PUnit ≅ ModuleCat.of R R :=
    (Finsupp.uniqueLinearEquiv R R PUnit.unit).toModuleIso
  have : PreservesFiniteLimits (tensorLeft
      (C := (Spec R).Modules) ((tilde.functor R).obj (ModuleCat.of R R))) :=
    preservesFiniteLimits_of_natIso
      ((curriedTensor (Spec R).Modules).mapIso ((tilde.functor R).mapIso e))
  have := hasExactColimitsOfShape_discrete_of_nat (Spec R).Modules ℤ
  exact (tilde.functor R).isKFlat_map_graded _
