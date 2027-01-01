/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.Stack.DeligneMumford
public import TauCeti.AlgebraicGeometry.Stack.Inertia
import TauCeti.AlgebraicGeometry.Stack.Algebraic.FiberProduct
import TauCeti.AlgebraicGeometry.Stack.Representable.Cancel
import TauCeti.AlgebraicGeometry.Stack.Representable.Property.Comp
import TauCeti.AlgebraicGeometry.Stack.Yoneda
import TauCeti.AlgebraicGeometry.Stack.Representable.Diagonal
import TauCeti.CategoryTheory.Bicategory.Functor.TwoFiberProduct.Diagonal.Pi
import TauCeti.AlgebraicGeometry.Stack.Representable.Comp
import TauCeti.AlgebraicGeometry.Stack.Representable.Equivalence
import TauCeti.CategoryTheory.Bicategory.Functor.TwoFiberProduct.RightEquiv
import TauCeti.CategoryTheory.Sites.Descent.RelativeGerbe.Base
import TauCeti.CategoryTheory.Sites.Descent.RelativeGerbe.Moduli
import TauCeti.CategoryTheory.Sites.Descent.Gerbe.LocalCovers
import TauCeti.CategoryTheory.Sites.Descent.Over
import TauCeti.CategoryTheory.Comma.Over.IteratedSlice
import TauCeti.CategoryTheory.Sites.CoverPreserving
import TauCeti.CategoryTheory.Sites.Descent.LocalImage
import TauCeti.CategoryTheory.FiberedCategory.Grothendieck
import TauCeti.CategoryTheory.Sites.Descent.Discrete.TwoFiberProduct
import TauCeti.AlgebraicGeometry.AlgebraicSpace.OfPullback
import TauCeti.AlgebraicGeometry.Sites.Etale.MorphismProperty
import TauCeti.CategoryTheory.Sites.IsSheafFor
import TauCeti.CategoryTheory.IsomorphismClasses
import TauCeti.CategoryTheory.Sums.Basic
import TauCeti.CategoryTheory.Limits.Shapes.Pullback.Categorical.Equivalence
import TauCeti.CategoryTheory.FiberedCategory.Fiber
import TauCeti.CategoryTheory.FiberedCategory.Fibered.Basic
import TauCeti.CategoryTheory.Limits.Shapes.Pullback.Categorical.Groupoid
import TauCeti.AlgebraicGeometry.AlgebraicSpace.Pullback
import TauCeti.CategoryTheory.Sites.Descent.DescentData
import TauCeti.CategoryTheory.Aut.Conjugation
import TauCeti.CategoryTheory.Center.Basic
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
import TauCeti.CategoryTheory.Adjunction.Mates
import TauCeti.AlgebraicGeometry.Modules.Pushforward.Basic
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.CategoryTheory.Sites.EpiMono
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
# Checks for algebraic and Deligne-Mumford stacks

* An étale morphism of schemes is an étale atlas exactly when it is surjective.
* For schemes `U` and `V` over an algebraic stack `X`, the 2-fibre product `U ×_X V` is a
  Deligne-Mumford stack.
* The base change of a Deligne-Mumford stack over a scheme `S` along a morphism of schemes `T ⟶ S`
  is a Deligne-Mumford stack.
* The inertia of an algebraic stack is an algebraic stack, and that of a Deligne-Mumford stack is a
  Deligne-Mumford stack.
-/

public section

open CategoryTheory
open scoped Pseudofunctor.StrongTrans

universe u

namespace TauCeti.AlgebraicGeometry.DeligneMumfordExample

open _root_.AlgebraicGeometry StackInGroupoids

/-- An étale morphism of schemes induces an étale atlas exactly when it is surjective. -/
example {U V : Scheme.{u}} (j : U ⟶ V) [Etale j] :
    EtaleAtlas (X := (ofScheme V).toSchPseudofunctor) (U := U)
      (ofSheafMap (Scheme.fppfTopology.yoneda.map j)) ↔ Surjective j :=
  (etaleAtlas_ofSheafMap_yoneda_map_iff j).trans (and_iff_right inferInstance)

/-- For schemes `U` and `V` over an algebraic stack `X`, the 2-fibre product `U ×_X V` is a
Deligne-Mumford stack. -/
example {X : StackInGroupoids.{u}} (hX : IsAlgebraicStack X) {U V : Scheme.{u}}
    (a : (ofScheme U).toSchPseudofunctor ⟶ X.toSchPseudofunctor)
    (b : (ofScheme V).toSchPseudofunctor ⟶ X.toSchPseudofunctor) :
    IsDeligneMumford (twoFiberProduct (X := ofScheme U) (Y := ofScheme V) a b) :=
  (IsDeligneMumford.ofScheme U).twoFiberProduct (.ofScheme V) hX.diagonal a b

/-- The base change of a Deligne-Mumford stack over a scheme `S` to a scheme over `S` is a
Deligne-Mumford stack. -/
example {X : StackInGroupoids.{u}} (hX : IsDeligneMumford X) {S T : Scheme.{u}}
    (f : X.toSchPseudofunctor ⟶ (ofScheme S).toSchPseudofunctor)
    (t : (ofScheme T).toSchPseudofunctor ⟶ (ofScheme S).toSchPseudofunctor) :
    IsDeligneMumford (twoFiberProduct (Y := ofScheme T) (Z := ofScheme S) f t) :=
  hX.twoFiberProduct (.ofScheme T) (IsDeligneMumford.ofScheme S).diagonal f t

/-- The inertia of an algebraic stack is an algebraic stack: it is representable by algebraic spaces
over it. -/
example {X : StackInGroupoids.{u}} (hX : IsAlgebraicStack X) : IsAlgebraicStack (inertia X) :=
  hX.of_isRepresentableBySpaces (inertia.representable X hX.diagonal)

/-- The inertia of a Deligne-Mumford stack is a Deligne-Mumford stack. -/
example {X : StackInGroupoids.{u}} (hX : IsDeligneMumford X) : IsDeligneMumford (inertia X) :=
  hX.of_isRepresentableBySpaces (inertia.representable X hX.diagonal)

end TauCeti.AlgebraicGeometry.DeligneMumfordExample
