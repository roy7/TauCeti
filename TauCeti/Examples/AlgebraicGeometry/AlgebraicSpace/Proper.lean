/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.AlgebraicSpace.Proper
public import TauCeti.Examples.AlgebraicGeometry.AlgebraicSpace.Separated
import Mathlib.AlgebraicGeometry.QuasiAffine
import TauCeti.AlgebraicGeometry.AlgebraicSpace.Fpqc.Cover
import TauCeti.AlgebraicGeometry.Sites.Etale.MorphismProperty
import TauCeti.CategoryTheory.IsomorphismClasses
import TauCeti.CategoryTheory.Sums.Basic
import TauCeti.CategoryTheory.Bicategory.NaturalTransformation.Cat
import TauCeti.AlgebraicGeometry.AlgebraicSpace.AtlasRelation
import TauCeti.CategoryTheory.Abelian.GrothendieckAxioms.Sheaf
import TauCeti.CategoryTheory.Sites.Precoverage
import TauCeti.CategoryTheory.Sites.QuotientSheaf.Represented
import TauCeti.CategoryTheory.Sites.KernelPair
import TauCeti.AlgebraicGeometry.AlgebraicSpace.Pullback
import TauCeti.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import TauCeti.CategoryTheory.Aut.Conjugation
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
import TauCeti.AlgebraicGeometry.Cover.Open
import TauCeti.CategoryTheory.MorphismProperty.Limits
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
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.CategoryTheory.Limits.Shapes.Pullback.EqToHom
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
# Examples for proper morphisms of algebraic spaces

* The notions agree with those for schemes.
* The affine line over a field is separated, locally of finite type and quasi-compact, and not
  universally closed.
* Let `k` be a field of characteristic different from `2`. The folded line over `k`, an algebraic
  space which is not a scheme (Stacks, Example 65.14.1 (02Z1)), is quasi-compact over every
  quasi-separated scheme, and is proper over no scheme.

## References

* [Stacks Project, Example 65.14.1](https://stacks.math.columbia.edu/tag/02Z1)
-/

public section

open CategoryTheory Limits AlgebraicGeometry TauCeti.AlgebraicGeometry Spaces Polynomial

universe u

-- For morphisms of schemes, the notions are the usual ones.
example {X Y : Scheme.{u}} (f : X ⟶ Y) : QuasiCompactSpace (yoneda.map f) ↔ QuasiCompact f := by
  simp

example {X Y : Scheme.{u}} (f : X ⟶ Y) :
    UniversallyClosedSpace (yoneda.map f) ↔ UniversallyClosed f := by
  simp

example {X Y : Scheme.{u}} (f : X ⟶ Y) : IsProperSpace (yoneda.map f) ↔ IsProper f := by
  simp

-- The second projection of a fibre product along a proper morphism of algebraic spaces is proper.
example {F G H : AlgSpace.{u}} (f : F ⟶ H) (g : G ⟶ H) (hf : IsProperSpace f.hom) :
    IsProperSpace (pullback.snd f g).hom :=
  (IsProperSpace.inverseImage AlgSpace.toPresheaf).pullback_snd f g hf

namespace TauCeti.AlgebraicGeometry.Spaces.ProperExample

open SeparatedExample

variable (k : Type u) [Field k]

/-- The affine line over a field is not universally closed. -/
theorem not_universallyClosed_affineLineToSpec : ¬ UniversallyClosed (affineLineToSpec k) :=
  -- Otherwise its ring of functions would be a field.
  fun _ ↦ Polynomial.not_isField k <|
    (Scheme.ΓSpecIso (.of k[X])).symm.commRingCatIsoToRingEquiv.toMulEquiv.isField
      (isField_of_universallyClosed k (affineLineToSpec k))

-- The affine line is separated, locally of finite type and quasi-compact, but not proper.
example : IsSeparatedSpace (yoneda.map (affineLineToSpec k)) ∧
    LocallyOfFiniteTypeSpace (yoneda.map (affineLineToSpec k)) ∧
      QuasiCompactSpace (yoneda.map (affineLineToSpec k)) ∧
        ¬ IsProperSpace (yoneda.map (affineLineToSpec k)) := by
  have : LocallyOfFiniteType (affineLineToSpec k) := by
    rw [HasRingHomProperty.Spec_iff (P := @LocallyOfFiniteType), CommRingCat.hom_ofHom,
      RingHom.finiteType_algebraMap]
    infer_instance
  refine ⟨IsSeparatedSpace.yoneda_map_iff.2 inferInstance,
    LocallyOfFiniteTypeSpace.yoneda_map_iff.2 this,
    QuasiCompactSpace.yoneda_map_iff.2 inferInstance, fun h ↦ ?_⟩
  exact not_universallyClosed_affineLineToSpec k
    (UniversallyClosedSpace.yoneda_map_iff.1 h.universallyClosedSpace)

variable {k}

/-- In characteristic different from `2`, the folded line is quasi-compact over every
quasi-separated scheme. -/
theorem quasiCompactSpace_foldedLine (h2 : (2 : k) ≠ 0) {S : Scheme.{u}}
    [QuasiSeparatedSpace S] (f : foldedLine k ⟶ yoneda.obj S) : QuasiCompactSpace f := by
  -- The affine line is an étale atlas of the folded line.
  have ha := quotientSpace.etaleAtlas_π (EtaleEquivRel.coprodDesc_gmToAffineLine h2.isUnit)
  have := ha.surjectiveOnPoints.compactSpace
  exact .of_compactSpace ⟨_, _, ha⟩ f

/-- In characteristic different from `2`, the folded line is not proper over any scheme. -/
theorem not_isProperSpace_foldedLine (h2 : (2 : k) ≠ 0) {S : Scheme.{u}}
    (f : foldedLine k ⟶ yoneda.obj S) : ¬ IsProperSpace f :=
  fun hf ↦ not_isSeparatedSpace_foldedLine h2 f hf.isSeparatedSpace

end TauCeti.AlgebraicGeometry.Spaces.ProperExample
