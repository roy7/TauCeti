/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.Modules.Derived.DQCoh.Generator
public import TauCeti.AlgebraicGeometry.Modules.Perfect.DirectImage
import TauCeti.AlgebraicGeometry.Modules.Derived.Locality
import TauCeti.CategoryTheory.Retract.Basic
import TauCeti.AlgebraicGeometry.Modules.StrictlyPerfect.LocalLifting
import TauCeti.AlgebraicGeometry.VectorBundle.Retract
import TauCeti.AlgebraicGeometry.Modules.Restriction.Lifting
import TauCeti.AlgebraicGeometry.Modules.Restriction.ExtensionByZero.Basic
import TauCeti.AlgebraicGeometry.Modules.Restriction.Coherence
import TauCeti.AlgebraicGeometry.VectorBundle.Affine.Basic
import TauCeti.AlgebraicGeometry.Modules.Tilde.Dual
import TauCeti.AlgebraicGeometry.VectorBundle.OpenCover
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.WeakSerre
import TauCeti.Algebra.Homology.DerivedCategory.RightDerivedFunctor.Adjunction
import TauCeti.Algebra.Homology.DerivedCategory.KProjective
import TauCeti.Algebra.Homology.DerivedCategory.Coproduct
import TauCeti.Algebra.Homology.HomotopyCategory.Coproduct
import TauCeti.Algebra.Homology.HomotopyCategory.Bounded.Functor
import TauCeti.Algebra.Homology.CochainComplex.SingleFunctors
import TauCeti.Algebra.Homology.HomotopyCategory.KInjective
import TauCeti.Algebra.Homology.LinearHomComplex.Cohomology
import TauCeti.Algebra.Homology.HomotopyCategory.HomComplex.Cohomology
import TauCeti.Algebra.Homology.ModelCategory.MonoQuasiIso
import TauCeti.Algebra.Homology.ModelCategory.Injective
import TauCeti.CategoryTheory.Abelian.EpiWithInjectiveKernel
import TauCeti.Algebra.Homology.ShortComplex.Colimit
import TauCeti.Algebra.Homology.HomologicalComplex.Double
import TauCeti.Algebra.Homology.Embedding.CochainComplex
import TauCeti.CategoryTheory.ObjectProperty.LimitsOfShape
import TauCeti.CategoryTheory.ObjectProperty.Small
import TauCeti.Algebra.Homology.HomotopyCofiber
import TauCeti.Algebra.Homology.DerivedCategory.Homology.In
import TauCeti.Algebra.Homology.HomotopyCategory.HomComplex.Basic
import TauCeti.Algebra.Category.ModuleCat.FiniteProjective.Dualizable
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.AlgebraicGeometry.VectorBundle.Dual.Basic
import TauCeti.AlgebraicGeometry.LineBundle.Endomorphisms
import TauCeti.CategoryTheory.Core
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Invertible.TensorProduct.Closure
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Associator
import TauCeti.AlgebraicGeometry.Modules.Tilde.Monoidal
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.Algebra.Homology.DerivedCategory.RightDerivedFunctor.Homology
import TauCeti.Algebra.Homology.DerivedCategory.ExactFunctor
import TauCeti.Algebra.Homology.EssentiallySmall
import TauCeti.CategoryTheory.Functor.Derived.RightDerived.Basic
import TauCeti.CategoryTheory.Abelian.Injective.Extend
import TauCeti.CategoryTheory.Abelian.RightDerived
import TauCeti.Algebra.Homology.HomotopyCategory.Functor
import TauCeti.Algebra.Homology.HomotopyCategory.Linear
import TauCeti.Algebra.Homology.HomotopyCategory.PreservesHomology
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.Algebra.Homology.Single.Kernel
import TauCeti.CategoryTheory.ObjectProperty.Extensions
import TauCeti.CategoryTheory.Limits.Shapes.ZeroMorphisms
import TauCeti.Algebra.Category.ModuleCat.CartanMap.Basic
import TauCeti.CategoryTheory.GrothendieckGroup.ProjectiveResolution
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Sum
import TauCeti.Algebra.Category.FGModuleCat.Zero
import TauCeti.Algebra.Homology.ShortComplex.Opposite
import TauCeti.CategoryTheory.Preadditive.Mono
import TauCeti.Algebra.Homology.Linear
import TauCeti.Algebra.Homology.DerivedCategory.TStructure
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Colimits
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Cokernels
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Kernels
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
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Exactness
import TauCeti.CategoryTheory.Sites.Limits
import TauCeti.CategoryTheory.Sites.Whiskering
import TauCeti.CategoryTheory.Sites.GlobalSections
import TauCeti.CategoryTheory.Sites.ConstantSheaf
import TauCeti.CategoryTheory.Limits.Final
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.CategoryTheory.Sites.ExactImageSieve
import TauCeti.Algebra.Homology.ShortComplex.FunctorCategory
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
# Tests for the gluing of generators along two opens

The gluing step `Scheme.isZero_of_forall_shift_totalDirectImage_biprod_hom_eq_zero` on a
quasi-separated scheme with `U` quasi-compact, and its two degenerate cases.

* For `U = ⊥` and `V = ⊤`, every object vanishes on `V ⊓ U` and on `U`. So the hypothesis on `K`
  says that `K` generates, and the conclusion holds for every `Q`.
* For `V ≤ U`, an object of `D(𝒪_V)` that vanishes on `V ⊓ U` is zero, and the conclusion says that
  `Q` generates.
-/

open CategoryTheory Limits DerivedCategory AlgebraicGeometry AlgebraicGeometry.Scheme
open Scheme.Modules

namespace TauCeti.AlgebraicGeometry.Coherent

universe w₁ w₂ w₃ u

variable {X : Scheme.{u}} [HasDerivedCategory.{w₁} X.Modules]

section Gluing

variable {U V : X.Opens} [HasDerivedCategory.{w₂} U.toScheme.Modules]
  [HasDerivedCategory.{w₂} V.toScheme.Modules] [HasDerivedCategory.{w₃} (V ⊓ U).toScheme.Modules]

/-- On a quasi-separated scheme covered by a quasi-compact open `U` and an open `V`, the object
`K' ⊞ Q` of the gluing step is perfect and generates `D_QCoh(𝒪_X)`. -/
example [QuasiSeparatedSpace X] [CompactSpace U] (hUV : U ⊔ V = ⊤)
    {K : DerivedCategory V.toScheme.Modules} (hKperf : isPerfect V K)
    (hK : IsZero ((X.homOfLE (inf_le_left : V ⊓ U ≤ V)).derivedRestrict.obj K))
    (hKgen : ∀ N, DQCoh V N →
      IsZero ((X.homOfLE (inf_le_left : V ⊓ U ≤ V)).derivedRestrict.obj N) →
      (∀ (n : ℤ) (a : K⟦n⟧ ⟶ N), a = 0) → IsZero N)
    {Q : DerivedCategory X.Modules} (hQ : isPerfect X Q)
    {P₀ : DerivedCategory U.toScheme.Modules} (r : Retract P₀ (U.ι.derivedRestrict.obj Q))
    (hP₀ : ∀ N, DQCoh U N → (∀ (n : ℤ) (a : P₀⟦n⟧ ⟶ N), a = 0) → IsZero N) :
    isPerfect X (V.ι.totalDirectImage.obj K ⊞ Q) ∧ ∀ E, DQCoh X E →
      (∀ (n : ℤ) (a : (V.ι.totalDirectImage.obj K ⊞ Q)⟦n⟧ ⟶ E), a = 0) → IsZero E :=
  ⟨(isPerfect X).prop_biprod_of_isClosedUnderBinaryProducts
    ((isPerfect_totalDirectImage_obj_iff hUV hK).2 hKperf) hQ,
    fun _ ↦ isZero_of_forall_shift_totalDirectImage_biprod_hom_eq_zero hUV hK hKgen r hP₀⟩

/-- For `V ≤ U`, the gluing step says that `Q` generates `D_QCoh(𝒪_X)` if a direct summand of its
restriction to `U` generates `D_QCoh(𝒪_U)`: the object `K` is zero, because `V ⊓ U ⟶ V` is an
isomorphism. -/
example [QuasiCompact U.ι] (hUV : U ⊔ V = ⊤) (hVU : V ≤ U)
    {K : DerivedCategory V.toScheme.Modules}
    (hK : IsZero ((X.homOfLE (inf_le_left : V ⊓ U ≤ V)).derivedRestrict.obj K))
    {Q : DerivedCategory X.Modules} {P₀ : DerivedCategory U.toScheme.Modules}
    (r : Retract P₀ (U.ι.derivedRestrict.obj Q))
    (hP₀ : ∀ N, DQCoh U N → (∀ (n : ℤ) (a : P₀⟦n⟧ ⟶ N), a = 0) → IsZero N) :
    IsZero K ∧ ∀ E, DQCoh X E → (∀ (n : ℤ) (a : Q⟦n⟧ ⟶ E), a = 0) → IsZero E := by
  have : IsIso (X.homOfLE (inf_le_left : V ⊓ U ≤ V)) :=
    ⟨X.homOfLE (le_inf le_rfl hVU), by simp, by simp⟩
  have hK₀ : IsZero K := .of_full_of_faithful_of_isZero _ _ hK
  refine ⟨hK₀, fun E hE h ↦ isZero_of_forall_shift_totalDirectImage_biprod_hom_eq_zero hUV hK
    (fun _ _ hN _ ↦ .of_full_of_faithful_of_isZero _ _ hN) r hP₀ hE fun n ↦ ?_⟩
  exact ((Retract.ofIso (isoZeroBiprod (V.ι.totalDirectImage.map_isZero hK₀)).symm).map
    (shiftFunctor _ n)).hom_eq_zero (h n)

end Gluing

section Bot

variable [HasDerivedCategory.{w₂} (⊥ : X.Opens).toScheme.Modules]
  [HasDerivedCategory.{w₂} (⊤ : X.Opens).toScheme.Modules]
  [HasDerivedCategory.{w₃} (⊤ ⊓ ⊥ : X.Opens).toScheme.Modules]

/-- For `U = ⊥` and `V = ⊤`, the gluing step says that the sum of a generator of `D_QCoh(𝒪_X)` with
every object `Q` is a generator. -/
example {K : DerivedCategory (⊤ : X.Opens).toScheme.Modules}
    (hK : ∀ N, DQCoh (⊤ : X.Opens) N → (∀ (n : ℤ) (a : K⟦n⟧ ⟶ N), a = 0) → IsZero N)
    (Q : DerivedCategory X.Modules) {E : DerivedCategory X.Modules} (hE : DQCoh X E)
    (h : ∀ (n : ℤ) (a : ((⊤ : X.Opens).ι.totalDirectImage.obj K ⊞ Q)⟦n⟧ ⟶ E), a = 0) :
    IsZero E := by
  have : IsEmpty (⊥ : X.Opens).toScheme := ⟨fun x ↦ TopologicalSpace.Opens.mem_bot.1 x.property⟩
  have : IsEmpty (⊤ ⊓ ⊥ : X.Opens).toScheme :=
    ⟨fun x ↦ TopologicalSpace.Opens.mem_bot.1 x.property.2⟩
  have : QuasiCompact (⊥ : X.Opens).ι := ⟨fun _ _ _ ↦ (Set.toFinite _).isCompact⟩
  exact isZero_of_forall_shift_totalDirectImage_biprod_hom_eq_zero (U := ⊥) (V := ⊤) (by simp)
    (isZero_derivedCategory_of_isEmpty _) (fun N hN _ ↦ hK N hN) (.refl _)
    (fun _ _ _ ↦ isZero_derivedCategory_of_isEmpty _) hE h

end Bot

end TauCeti.AlgebraicGeometry.Coherent
