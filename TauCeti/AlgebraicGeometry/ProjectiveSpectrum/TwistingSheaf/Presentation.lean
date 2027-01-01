/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.Modules.FinitePresentation.Abelian
public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.GlobalGeneration
public import TauCeti.AlgebraicGeometry.Modules.Tensor.Product
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Invertible.FinitePresentation
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.LocalTriviality
public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.Basic
public import Mathlib.AlgebraicGeometry.Noetherian
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Colimits
import TauCeti.AlgebraicGeometry.LineBundle.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FinitePresentation
import Mathlib.Combinatorics.Matroid.Init
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.Ample
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.TensorProduct
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.NonvanishingLocus
import TauCeti.AlgebraicGeometry.Modules.Restriction.FinitePresentation
import TauCeti.AlgebraicGeometry.LineBundle.Twisted.Sections
import TauCeti.AlgebraicGeometry.LineBundle.Stalk
import TauCeti.AlgebraicGeometry.Modules.Pullback.Monoidal.Basic
import TauCeti.CategoryTheory.Monoidal.EqToHom
import TauCeti.AlgebraicGeometry.Modules.Pullback.InternalHom.Coherence
import TauCeti.AlgebraicGeometry.VectorBundle.InternalHom.Pullback
import TauCeti.AlgebraicGeometry.VectorBundle.InternalHom.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.InternalHom.Quasicoherent
import TauCeti.AlgebraicGeometry.Modules.Tensor.GlobalSections
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Invertible.Dual
import TauCeti.CategoryTheory.Core
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Invertible.TensorProduct.Closure
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Associator
import TauCeti.AlgebraicGeometry.Modules.Pullback.Identity
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Pullback.Identity
import TauCeti.CategoryTheory.Bicategory.Adjunction.Basic
import TauCeti.CategoryTheory.Monoidal.Action.Basic
import TauCeti.CategoryTheory.Monoidal.Skeleton
import TauCeti.AlgebraicGeometry.Modules.Pullback.ResidueField
import TauCeti.AlgebraicGeometry.Modules.Pullback.BaseChange
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.GeneratingSections
import TauCeti.AlgebraicGeometry.Modules.Restriction.FiniteType
import TauCeti.CategoryTheory.Pi.Basic
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.SymmetricAlgebra.Basic
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ClosedImmersion
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Integral
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.KrullDimension
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.LinearAlgebra.SymmetricAlgebra.FiniteType
import TauCeti.AlgebraicGeometry.Scheme.GenericPoint.Basic
import TauCeti.AlgebraicGeometry.Scheme.CodimensionOnePoint
import TauCeti.Topology.NoetherianSpace.ClosedPoints
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Stalk
import TauCeti.AlgebraicGeometry.ResidueDegree
import TauCeti.AlgebraicGeometry.Modules.FinitePresentation.Basic
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Presentation
import TauCeti.AlgebraicGeometry.Modules.FiniteType
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Kernels
import TauCeti.AlgebraicGeometry.Modules.FinitePresentation.Instances
import TauCeti.AlgebraicGeometry.Modules.Biprod
import TauCeti.Algebra.Category.ModuleCat.Sheaf.LocalDuality
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.FinitePresentationDescent
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.FiniteLocallyFree
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FiniteLocallyFree
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Restriction.Closed
import TauCeti.CategoryTheory.Monoidal.Rigid.Preadditive
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.AlgebraicGeometry.Modules.InternalHom.GlobalSections
import TauCeti.Algebra.Category.ModuleCat.Monoidal.Free
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Pushforward
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Hom
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Restriction.Adjunction
import TauCeti.LinearAlgebra.PiTensorProduct.Fin
import TauCeti.Algebra.Category.ModuleCat.Sheaf.LocalIsomorphism
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Flat
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Projective
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Flat
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Coherent.Presentation
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FiniteType
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Biprod
import TauCeti.CategoryTheory.Monoidal.Closed.Preadditive
import TauCeti.CategoryTheory.Monoidal.Functor.Restriction
import TauCeti.CategoryTheory.Retract.Whiskering
import TauCeti.CategoryTheory.Shift.CommShift.Basic
import TauCeti.Algebra.Category.ModuleCat.Presheaf.TensorProduct.Stalk.Equiv
import TauCeti.Topology.Sheaves.Stalks
import TauCeti.CategoryTheory.Limits.ConcreteCategory.ZeroObjects
import TauCeti.CategoryTheory.Sites.CoverLifting
import TauCeti.CategoryTheory.Monoidal.Rigid.Functor
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Restriction
import TauCeti.Algebra.Category.ModuleCat.Sheaf.ExtensionByZero
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.CategoryTheory.ObjectProperty.Kernels
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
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
import TauCeti.CategoryTheory.Comma.Over
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.Algebra.Category.ModuleCat.Presheaf.IsMonoidalW
import TauCeti.CategoryTheory.MorphismProperty.Colimits
import TauCeti.CategoryTheory.Skeletal
import TauCeti.LinearAlgebra.SymmetricAlgebra.Grading
import TauCeti.RingTheory.LocalRing.Module
import TauCeti.LinearAlgebra.Unimodular
import TauCeti.RingTheory.LocalRing.Residue
import TauCeti.LinearAlgebra.SymmetricAlgebra.Basic
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.IsBaseChange
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Topology.LocallyConstant.Fiber
import TauCeti.LinearAlgebra.Dual.Basic
import TauCeti.Topology.LocallyConstant.Basic
import TauCeti.Algebra.Group.Action.Pow
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.Algebra.Algebra.Operations
import TauCeti.LinearAlgebra.Dual.Lemmas
import TauCeti.Algebra.Ring.Units
import TauCeti.RingTheory.LocalRing.Basic
import TauCeti.Algebra.GradedFunLike

/-!
# Finite presentations by twisting sheaves on `Proj`

On a compact, locally Noetherian projective spectrum `Proj 𝒜` covered by degree-one standard opens
`D₊(f i)` (in particular on `Proj (Sym_R M)` for a finite module `M` over a Noetherian ring `R`),
Serre's global generation theorem presents any quasi-coherent sheaf `F` of finite type as a
quotient of `𝒪^{⊕I} ⊗ 𝒪(-r)` for all sufficiently large `r`
(`AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf`). Since
`𝒪^{⊕I} ⊗ 𝒪(-r)` is finitely presented on `Proj 𝒜` and the category of finitely presented
modules is abelian on a locally Noetherian scheme
(`AlgebraicGeometry.Scheme.Modules.isFinitePresentation_kernel`), the kernel of such an
epimorphism is again finitely presented (hence quasi-coherent of finite type).

## Main results

* `AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf_kernel`: for all
  sufficiently large `r`, `F` receives an epimorphism from `𝒪^{⊕I} ⊗ 𝒪(-r)` with finite `I` whose
  kernel is finitely presented.
-/

public section

noncomputable section

open CategoryTheory Limits MonoidalCategory AlgebraicGeometry TauCeti
open TauCeti.AlgebraicGeometry.Scheme.Modules

namespace AlgebraicGeometry.Proj

universe u

variable {A : Type u} {σ : Type*} [CommRing A] [SetLike σ A] [AddSubgroupClass σ A]
  {𝒜 : ℕ → σ} [GradedRing 𝒜]

/-- On `Proj 𝒜` (when compact, locally Noetherian, and covered by degree-one standard opens), any
finite-type quasi-coherent sheaf `F` admits, for all sufficiently large `r`, an epimorphism
`𝒪^{⊕I} ⊗ 𝒪(-r) ⟶ F` with finite `I` whose kernel is finitely presented. -/
theorem eventually_exists_epi_free_tensor_twistingSheaf_kernel
    [CompactSpace (Proj 𝒜)] [IsLocallyNoetherian (Proj 𝒜)]
    {ι : Type*} (f : ι → A) (hf : ∀ i, f i ∈ 𝒜 1) (hcover : ⨆ i, basicOpen 𝒜 (f i) = ⊤)
    (F : (Proj 𝒜).Modules) [F.IsQuasicoherent] [F.IsFiniteType] :
    ∀ᶠ r : ℕ in Filter.atTop, ∃ (I : Type u) (_ : Finite I)
      (π : ((SheafOfModules.free I : (Proj 𝒜).Modules) ⊗ twistingSheaf 𝒜 (-(r : ℤ)) :
        (Proj 𝒜).Modules) ⟶ F),
      Epi π ∧ (kernel π).IsFinitePresentation := by
  have hf' (a : Set.range f) : (a : A) ∈ 𝒜 1 := by
    obtain ⟨_, i, rfl⟩ := a
    exact hf i
  have hcover' : ⨆ a : Set.range f, basicOpen 𝒜 (a : A) = ⊤ :=
    (iSup_range' (basicOpen 𝒜) f).trans hcover
  filter_upwards [eventually_exists_epi_free_tensor_twistingSheaf f hf hcover F]
    with r ⟨I, hI, π, hπ⟩
  have : Epi π := hπ
  have := isInvertible_twistingSheaf_of_iSup_eq_top _ hf' hcover' (-(r : ℤ))
  -- `SheafOfModules.free I` has syntactic type `SheafOfModules (Proj 𝒜).ringCatSheaf` while
  -- `Scheme.Modules` is semireducible, so `inferInstance` at reducible transparency does not
  -- trigger `Scheme.Modules.isFinitePresentation_tensorObj`.
  have : (((SheafOfModules.free I : (Proj 𝒜).Modules) ⊗ twistingSheaf 𝒜 (-(r : ℤ)) :
      (Proj 𝒜).Modules)).IsFinitePresentation :=
    Scheme.Modules.isFinitePresentation_tensorObj (Proj 𝒜) _ _
  exact ⟨I, hI, π, hπ, Scheme.Modules.isFinitePresentation_kernel π⟩

end AlgebraicGeometry.Proj

end
