/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.AlgebraicSpace.Etale
public import TauCeti.AlgebraicGeometry.AlgebraicSpace.QuotientSheaf.Space
import Mathlib.Data.ZMod.Basic
import Mathlib.RingTheory.Flat.TorsionFree
import Mathlib.RingTheory.Jacobson.Ring
import Mathlib.RingTheory.Polynomial.Basic
import TauCeti.AlgebraicGeometry.AlgebraicSpace.LocallyQuasiFinite
import TauCeti.RingTheory.Jacobson.DimensionLEOne
import TauCeti.AlgebraicGeometry.Sites.Etale.MorphismProperty
import TauCeti.AlgebraicGeometry.AlgebraicSpace.AtlasRelation
import TauCeti.CategoryTheory.Abelian.GrothendieckAxioms.Sheaf
import TauCeti.CategoryTheory.Sites.Precoverage
import TauCeti.CategoryTheory.Sites.QuotientSheaf.Represented
import TauCeti.CategoryTheory.Sites.KernelPair
import TauCeti.AlgebraicGeometry.AlgebraicSpace.Pullback
import TauCeti.AlgebraicGeometry.Sites.MorphismProperty
import TauCeti.CategoryTheory.MorphismProperty.Representable.Basic
import TauCeti.AlgebraicGeometry.Descent.Fppf
import TauCeti.AlgebraicGeometry.Descent.MorphismProperty
import TauCeti.AlgebraicGeometry.Descent.Invariants
import TauCeti.CategoryTheory.EffectiveEpi.Descent.Basic
import TauCeti.AlgebraicGeometry.RelativeSpec.Affine
import TauCeti.AlgebraicGeometry.Modules.Algebra.Pushforward.Basic
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Pushforward.Finite
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Pushforward.QuasiSeparated
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Descent
import TauCeti.AlgebraicGeometry.Modules.FinitePresentation.Basic
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Presentation
import TauCeti.AlgebraicGeometry.Modules.FiniteType
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Basic
import TauCeti.CategoryTheory.MorphismProperty.Composition
import TauCeti.CategoryTheory.Endomorphism.Power.Basic
import TauCeti.RingTheory.Flat.Localization
import TauCeti.AlgebraicGeometry.Modules.AffineGlobalSections
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Colimits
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
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Biprod
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Monoidal
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FinitePresentation
import TauCeti.CategoryTheory.Monoidal.Closed.Preadditive
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Restriction.Basic
import TauCeti.CategoryTheory.Monoidal.Functor.Restriction
import TauCeti.CategoryTheory.Retract.Whiskering
import TauCeti.CategoryTheory.Shift.CommShift.Basic
import TauCeti.CategoryTheory.Sites.Canonical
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
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Adjunction.Mates
import TauCeti.AlgebraicGeometry.Modules.Pushforward.Basic
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.AlgebraicGeometry.AffineScheme.Basic
import TauCeti.CategoryTheory.Comma.Over
import TauCeti.CategoryTheory.Limits.Shapes.Pullback.Map
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.Algebra.Category.ModuleCat.Presheaf.IsMonoidalW
import TauCeti.CategoryTheory.MorphismProperty.Colimits
import TauCeti.CategoryTheory.Sites.LocallyBijective
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.IsBaseChange
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic

/-!
# Examples for flat, smooth, étale and finitely presented morphisms of algebraic spaces

Identities of algebraic spaces and étale atlases are étale, and the second projection of a fibre
product along a smooth morphism is smooth. The implications between the properties are strict:

* the affine line over a field is smooth and not étale;
* `Spec ℚ ⟶ Spec ℤ` is flat and not locally of finite type;
* `Spec 𝔽₂ ⟶ Spec ℤ` is locally of finite presentation and not flat.
-/

public section

open CategoryTheory Limits AlgebraicGeometry TauCeti.AlgebraicGeometry Spaces

universe u

-- The identity of every algebraic space is étale.
example (F : AlgSpace.{u}) : IsEtaleSpace (𝟙 F.obj) :=
  .id F.property.exists_etaleAtlas

-- An étale atlas is an étale morphism of algebraic spaces, hence smooth and flat.
example {F : SchemePresheaf.{u}} {U : Scheme.{u}} {a : yoneda.obj U ⟶ F} (ha : EtaleAtlas a) :
    IsEtaleSpace a ∧ FlatSpace a :=
  have h : IsEtaleSpace a := .of_etale ha.etale
  ⟨h, h.smoothSpace.flatSpace⟩

-- The projection onto the quotient by an étale equivalence relation is étale.
example {R U : Scheme.{u}} {s t : R ⟶ U} (h : EtaleEquivRel s t) :
    IsEtaleSpace (quotientSpace.π s t) :=
  .of_etale (quotientSpace.etaleAtlas_π h).etale

-- The second projection of a fibre product along a smooth morphism of algebraic spaces is smooth.
example {F G H : AlgSpace.{u}} (f : F ⟶ H) (g : G ⟶ H) (hf : SmoothSpace f.hom) :
    SmoothSpace (pullback.snd f g).hom :=
  (SmoothSpace.inverseImage AlgSpace.toPresheaf).pullback_snd f g hf

-- A morphism between algebraic spaces étale over a third one is étale.
example {F G H : AlgSpace.{u}} (f : F ⟶ G) (g : G ⟶ H) (hfg : IsEtaleSpace (f ≫ g).hom)
    (hg : IsEtaleSpace g.hom) : IsEtaleSpace f.hom :=
  .of_comp F.property.exists_etaleAtlas hfg hg

-- The affine line over a field is smooth and not étale.
example (k : Type u) [Field k] :
    SmoothSpace (yoneda.map (Spec.map (CommRingCat.ofHom (algebraMap k (Polynomial k))))) ∧
      ¬ IsEtaleSpace (yoneda.map (Spec.map (CommRingCat.ofHom (algebraMap k (Polynomial k))))) := by
  refine ⟨?_, fun h ↦ ?_⟩
  · rw [SmoothSpace.yoneda_map_iff, HasRingHomProperty.Spec_iff (P := @Smooth),
      CommRingCat.hom_ofHom, RingHom.smooth_algebraMap]
    exact ⟨inferInstanceAs (Algebra.FormallySmooth k (Polynomial k)),
      inferInstanceAs (Algebra.FinitePresentation k (Polynomial k))⟩
  · have h := LocallyQuasiFiniteSpace.of_etale h
    rw [LocallyQuasiFiniteSpace.yoneda_map_iff,
      HasRingHomProperty.Spec_iff (P := @LocallyQuasiFinite), CommRingCat.hom_ofHom,
      RingHom.quasiFinite_algebraMap, Algebra.QuasiFinite.iff_of_isArtinianRing] at h
    exact Polynomial.not_finite h.2

-- The inclusion of the generic point of `Spec ℤ` is flat and not locally of finite type.
example : FlatSpace (yoneda.map (Spec.map (CommRingCat.ofHom (algebraMap ℤ ℚ)))) ∧
    ¬ LocallyOfFiniteTypeSpace
      (yoneda.map (Spec.map (CommRingCat.ofHom (algebraMap ℤ ℚ)))) := by
  rw [FlatSpace.yoneda_map_iff, LocallyOfFiniteTypeSpace.yoneda_map_iff,
    HasRingHomProperty.Spec_iff (P := @Flat),
    HasRingHomProperty.Spec_iff (P := @LocallyOfFiniteType), CommRingCat.hom_ofHom,
    RingHom.flat_algebraMap_iff, RingHom.finiteType_algebraMap]
  refine ⟨IsLocalization.flat ℚ (nonZeroDivisors ℤ), fun h ↦ Int.not_isField ?_⟩
  have : Module.Finite ℤ ℚ := finite_of_finite_type_of_isJacobsonRing ℤ ℚ
  exact isField_of_isIntegral_of_isField (algebraMap ℤ ℚ).injective_int (Field.toIsField ℚ)

-- The inclusion of the closed point `(2)` of `Spec ℤ` is locally of finite presentation and not
-- flat, so it is not smooth.
example :
    LocallyOfFinitePresentationSpace
        (yoneda.map (Spec.map (CommRingCat.ofHom (algebraMap ℤ (ZMod 2))))) ∧
      ¬ FlatSpace (yoneda.map (Spec.map (CommRingCat.ofHom (algebraMap ℤ (ZMod 2))))) := by
  rw [FlatSpace.yoneda_map_iff, LocallyOfFinitePresentationSpace.yoneda_map_iff,
    HasRingHomProperty.Spec_iff (P := @Flat),
    HasRingHomProperty.Spec_iff (P := @LocallyOfFinitePresentation), CommRingCat.hom_ofHom,
    RingHom.flat_algebraMap_iff, RingHom.finitePresentation_algebraMap]
  refine ⟨Algebra.FinitePresentation.of_finiteType.1 inferInstance, fun h ↦ ?_⟩
  have h2 := Module.Flat.isSMulRegular_of_nonZeroDivisors (M := ZMod 2)
    (mem_nonZeroDivisors_of_ne_zero (two_ne_zero (α := ℤ)))
  exact one_ne_zero (h2 (by decide : (2 : ℤ) • (1 : ZMod 2) = (2 : ℤ) • 0))
