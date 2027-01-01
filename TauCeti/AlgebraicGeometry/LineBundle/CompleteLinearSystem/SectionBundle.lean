/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Axel Delaval, Jie Xu, Shitan Xu
-/
module

public import Mathlib.AlgebraicGeometry.Morphisms.Proper
public import TauCeti.AlgebraicGeometry.LineBundle.Basic
public import TauCeti.AlgebraicGeometry.VectorBundle.FiniteLocallyFree
import TauCeti.AlgebraicGeometry.Cohomology.HigherDirectImage.Proper.Basic
import Mathlib.Combinatorics.Matroid.Init
import TauCeti.AlgebraicGeometry.Cohomology.HigherDirectImage.Spec
import TauCeti.AlgebraicGeometry.Cohomology.HigherDirectImage.Scalars
import TauCeti.CategoryTheory.Sites.SheafCohomology.MayerVietoris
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
import TauCeti.CategoryTheory.Abelian.RightDerived
import TauCeti.Algebra.Homology.HomotopyCategory.Functor
import TauCeti.Algebra.Homology.HomotopyCategory.Linear
import TauCeti.Algebra.Homology.HomotopyCategory.PreservesHomology
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.CategoryTheory.Preadditive.Yoneda
import TauCeti.Algebra.Homology.Linear
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.AlgebraicGeometry.Scheme.SpecOver
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Colimits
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
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Restriction
import TauCeti.CategoryTheory.Monoidal.Rigid.Functor
import TauCeti.CategoryTheory.Monoidal.Closed.Basic
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Restriction
import TauCeti.AlgebraicGeometry.Modules.Restriction.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.ExtensionByZero
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.CategoryTheory.Adjunction.Mates
import TauCeti.AlgebraicGeometry.Modules.Pushforward.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Exactness
import TauCeti.CategoryTheory.Sites.Whiskering
import TauCeti.CategoryTheory.Sites.GlobalSections
import TauCeti.CategoryTheory.Sites.ConstantSheaf
import TauCeti.CategoryTheory.Limits.Final
import TauCeti.CategoryTheory.Sites.ExactImageSieve
import TauCeti.Algebra.Homology.ShortComplex.FunctorCategory
import TauCeti.CategoryTheory.Comma.Over
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.Algebra.Category.ModuleCat.Presheaf.IsMonoidalW
import TauCeti.CategoryTheory.MorphismProperty.Colimits
import TauCeti.Algebra.Ring.NegOnePow

/-!
# The bundle of sections of a line bundle over a field

On a proper scheme over a field, the direct image of an invertible sheaf is finite locally
free. The underlying sheaf of the bundle of sections is this direct image.
-/

public noncomputable section

open CategoryTheory _root_.AlgebraicGeometry
open Scheme.Modules TauCeti.AlgebraicGeometry.Scheme.Modules

namespace TauCeti.AlgebraicGeometry.InvertibleSheaf

universe u

variable {k : Type u} [Field k] {X : Scheme.{u}} [X.Over (Spec (.of k))]
local notation "S" => Spec (CommRingCat.of k)
local notation "f" => X ↘ Spec (CommRingCat.of k)

variable [IsProper (X ↘ Spec (.of k))] (L : InvertibleSheaf X)

/-- The direct image of an invertible sheaf on a proper scheme over a field, viewed as a
finite locally free sheaf of sections over the field. -/
def sectionBundle : FiniteLocallyFreeSheaf S :=
  ⟨(pushforward f).obj L.obj,
    (isFiniteLocallyFree S).prop_of_iso ((f).higherDirectImageZeroIso.app L.obj)
      (L.obj.isFiniteLocallyFree_higherDirectImage_of_isProper_of_field (k := k) 0)⟩

/-- The underlying sheaf of the bundle of sections is the ordinary direct image. -/
@[simp]
theorem sectionBundle_obj : (L.sectionBundle (k := k)).obj = (pushforward f).obj L.obj :=
  by unfold sectionBundle; rfl

end TauCeti.AlgebraicGeometry.InvertibleSheaf
