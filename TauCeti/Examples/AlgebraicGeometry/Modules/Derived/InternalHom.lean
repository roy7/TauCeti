/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.Modules.Derived.InternalHom
import TauCeti.AlgebraicGeometry.Modules.Derived.Restrict
import TauCeti.AlgebraicGeometry.Modules.Restriction.Coherence
import TauCeti.Algebra.Homology.InternalHomComplex.KInjective
import TauCeti.Algebra.Homology.InternalHomComplex.Unit
import TauCeti.Algebra.Homology.HomotopyCategory.HomComplex.Tensor
import TauCeti.Algebra.Homology.LinearHomComplex.KInjective
import TauCeti.Algebra.Homology.LinearHomComplex.KProjective
import TauCeti.Algebra.Homology.CochainComplex.Separating
import TauCeti.Algebra.Homology.HomologicalComplex.Separating
import TauCeti.Algebra.Homology.HomotopyCategory.HomComplex.Cohomology
import TauCeti.Algebra.Homology.ModelCategory.MonoQuasiIso
import TauCeti.Algebra.Homology.ModelCategory.Injective
import TauCeti.CategoryTheory.Abelian.EpiWithInjectiveKernel
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Pullback.DerivedTensor
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Pullback.KFlat
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Pullback.Free
import TauCeti.Algebra.Homology.CochainComplex.ProjectiveResolution
import TauCeti.Algebra.Homology.Monoidal.KFlat.MapDerivedTensor.Monoidal
import TauCeti.Algebra.Homology.Monoidal.KFlat.LeftDerivedTensor.Triangulated
import TauCeti.Algebra.Homology.Monoidal.KFlat.TorAmplitude
import TauCeti.Algebra.Homology.Monoidal.KFlat.HomologicalFunctor
import TauCeti.Algebra.Homology.Monoidal.KFlat.LeftDerivedTensor.Linear
import TauCeti.Algebra.Homology.DerivedCategory.Linear
import TauCeti.Algebra.Homology.Monoidal.Linear
import TauCeti.Algebra.Homology.Monoidal.KFlat.Tensor
import TauCeti.CategoryTheory.Localization.DerivabilityStructure.OfFunctorialResolutions
import TauCeti.CategoryTheory.Localization.DerivabilityStructure.Derives
import TauCeti.Algebra.Homology.Monoidal.Tensor.Shift
import TauCeti.Algebra.Homology.Bifunctor.Shift
import TauCeti.CategoryTheory.Shift.CommShift.Zero
import TauCeti.Algebra.Homology.Bifunctor.Colimit
import TauCeti.Algebra.Homology.TotalComplex.Colimit
import TauCeti.Algebra.Homology.Monoidal.Homology.Connecting
import TauCeti.Algebra.Homology.Single.Coproduct
import TauCeti.Algebra.Homology.TotalComplex.Additive
import TauCeti.Algebra.Homology.Bifunctor.TwoTermSupport
import TauCeti.Algebra.Homology.Monoidal.Summand
import TauCeti.Algebra.Homology.Monoidal.Basic
import TauCeti.Algebra.Homology.Bifunctor.Associator
import TauCeti.Algebra.Homology.Bifunctor.Single
import TauCeti.Algebra.Homology.Bifunctor.Support
import TauCeti.Algebra.Homology.Bifunctor.Homotopy
import TauCeti.Algebra.Homology.Monoidal.Tensor.Differential
import TauCeti.Algebra.Homology.ShortComplex.Colimit
import TauCeti.CategoryTheory.Shift.CommShift.Localization
import TauCeti.Algebra.Homology.HomotopyCategory.MappingCone.Basic
import TauCeti.Algebra.Homology.HomotopyCofiber
import TauCeti.Algebra.Homology.HomotopyCategory.HomComplex.Basic
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Algebra.Homology.Monoidal.Homology.Tensor
import TauCeti.CategoryTheory.Monoidal.Preadditive
import TauCeti.CategoryTheory.Linear.Int
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Pullback.Flat
import TauCeti.Algebra.Homology.EssentiallySmall
import TauCeti.Algebra.Homology.HomotopyCategory.Functor
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.Algebra.Homology.CochainComplex.Opposite
import TauCeti.Algebra.Homology.ShortComplex.Splitting
import TauCeti.Algebra.Homology.Embedding.StupidTrunc
import TauCeti.Algebra.Category.ModuleCat.Sheaf.LocalIsomorphism
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Flat
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Projective
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Flat
import TauCeti.Algebra.Category.ModuleCat.Presheaf.FreeYoneda
import TauCeti.CategoryTheory.Monoidal.Limits
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Monoidal
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FinitePresentation
import TauCeti.CategoryTheory.Monoidal.Closed.Preadditive
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Restriction.Basic
import TauCeti.CategoryTheory.Monoidal.Functor.Restriction
import TauCeti.CategoryTheory.Retract.Whiskering
import TauCeti.Algebra.Category.ModuleCat.Presheaf.TensorProduct.Stalk.Equiv
import TauCeti.Topology.Sheaves.Stalks
import TauCeti.CategoryTheory.Limits.ConcreteCategory.ZeroObjects
import TauCeti.CategoryTheory.Sites.CoverLifting
import TauCeti.CategoryTheory.Monoidal.Closed.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.ExtensionByZero
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.Algebra.Homology.HomologicalComplex.Basic
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Adjunction.Mates
import TauCeti.AlgebraicGeometry.Modules.Pushforward.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Exactness
import TauCeti.CategoryTheory.Sites.Limits
import TauCeti.CategoryTheory.Sites.Whiskering
import TauCeti.CategoryTheory.Sites.GlobalSections
import TauCeti.CategoryTheory.Sites.ConstantSheaf
import TauCeti.CategoryTheory.Limits.Final
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.CategoryTheory.Sites.ExactImageSieve
import TauCeti.Algebra.Homology.ShortComplex.FunctorCategory
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.Algebra.Category.ModuleCat.Presheaf.IsMonoidalW
import TauCeti.CategoryTheory.MorphismProperty.Colimits

/-!
# The derived internal Hom of `𝒪_X`-modules

For a scheme `X`, the category `X.Modules` of `𝒪_X`-modules is closed monoidal and additive in
each variable (`AlgebraicGeometry.Scheme.Modules.instMonoidalClosed`,
`AlgebraicGeometry.Scheme.Modules.instMonoidalPreadditive`), has all products, and is
Grothendieck abelian, so every unbounded complex has a K-injective replacement
(`TauCeti.hasKInjectiveResolutions_of_isGrothendieckAbelian`). Hence the general constructions
apply to `𝒪_X`-modules:

* the derived internal Hom bifunctor on `D(𝒪_X)`, the internal Hom complex `𝓗om^•(I, J)` between
  K-injective replacements `I` of `K` and `J` of `L`, and its identification with `R𝓗om(K, L)`
  below;
* the internal Hom complex out of the structure sheaf in degree `0` is the target,
  `𝓗om^•(𝒪_X[0], L) ≅ L`, and so is the derived internal Hom, `R𝓗om(𝒪_X[0], L) ≅ L`;
* the global sections `Hom(𝒪_X, -)` of the internal Hom complex representing `R𝓗om(K, L)` have
  cohomology `Hom_{D(𝒪_X)}(K, L[n])` in degree `n`.

The internal Hom complex `𝓗om^•(K, J)` from `K` itself into `J` is `R𝓗om(K, L)` of
[Stacks, Section 20.42 (08DH)]. `TauCeti.derivedInternalHomQObjObjIso` identifies it with the
bifunctor above, given a separating family of objects `G` for which `- ⊗ G` preserves acyclic
complexes. For `𝒪_X`-modules the extensions by zero `j_! 𝒪_U` of the structure sheaf form such a
family: they separate (`SheafOfModules.isSeparating_freeYonedaFunctor`) and are flat, so tensoring
with them preserves acyclic complexes
(`TauCeti.AlgebraicGeometry.Coherent.acyclic_tensorRight_of_ofObj_freeYonedaFunctor_obj`).

## References

* [Stacks Project, Section 20.42 (08DH)](https://stacks.math.columbia.edu/tag/08DH).
-/

public section

noncomputable section

open CategoryTheory Limits MonoidalCategory CochainComplex Opposite AlgebraicGeometry

namespace TauCeti.Examples.DerivedInternalHom

universe w' w u

variable (X : Scheme.{u}) [HasDerivedCategory.{w} X.Modules]

/-- The derived internal Hom bifunctor `𝓗om^•(I, J)` on the derived category of `𝒪_X`-modules,
between K-injective replacements. -/
example : (DerivedCategory X.Modules)ᵒᵖ ⥤ DerivedCategory X.Modules ⥤ DerivedCategory X.Modules :=
  derivedInternalHom X.Modules

/-- The derived internal Hom of a complex `K` of `𝒪_X`-modules is `R𝓗om(K, L) = 𝓗om^•(K, J)`, the
internal Hom complex from `K` itself into the K-injective replacement `J` of `L`. -/
example (K : CochainComplex X.Modules ℤ) (L : DerivedCategory X.Modules) :
    ((derivedInternalHom X.Modules).obj (op (DerivedCategory.Q.obj K))).obj L ≅
      DerivedCategory.Q.obj (internalHomComplex K ((kInjectiveReplacement X.Modules).obj L).as) :=
  derivedInternalHomQObjObjIso (C := X.Modules)
    (P := (ObjectProperty.ofObj (SheafOfModules.freeYonedaFunctor X.ringCatSheaf).obj :
      ObjectProperty X.Modules))
    (SheafOfModules.isSeparating_freeYonedaFunctor _)
    (AlgebraicGeometry.Coherent.acyclic_tensorRight_of_ofObj_freeYonedaFunctor_obj X)
    K L

/-- The internal Hom complex out of `𝒪_X` placed in degree `0` is the target complex. -/
example (L : CochainComplex X.Modules ℤ) :
    internalHomComplex ((singleFunctor X.Modules 0).obj (𝟙_ X.Modules)) L ≅ L :=
  internalHomComplexSingleUnitIso L

/-- The derived internal Hom out of `𝒪_X` placed in degree `0` is the identity. -/
example (L : DerivedCategory X.Modules) :
    ((derivedInternalHom X.Modules).obj
      (op ((DerivedCategory.singleFunctor X.Modules 0).obj (𝟙_ X.Modules)))).obj L ≅ L :=
  (AlgebraicGeometry.Coherent.derivedInternalHomStructureSheafIso X).app L

/-- The `n`-th cohomology of the global sections `Hom(𝒪_X, -)` of the internal Hom complex
representing `R𝓗om(K, L)` is `Hom_{D(𝒪_X)}(K, L[n])`. -/
example [HasDerivedCategory.{w'} (ModuleCat.{u} ℤ)] (K L : DerivedCategory X.Modules) (n : ℤ) :
    ((((linearCoyoneda ℤ X.Modules).obj (op (𝟙_ X.Modules))).mapHomologicalComplex _).obj
      (internalHomComplex ((kInjectiveReplacement X.Modules).obj K).as
        ((kInjectiveReplacement X.Modules).obj L).as)).homology n ≃+ (K ⟶ L⟦n⟧) :=
  globalSectionsDerivedInternalHomHomologyAddEquiv K L n

end TauCeti.Examples.DerivedInternalHom
