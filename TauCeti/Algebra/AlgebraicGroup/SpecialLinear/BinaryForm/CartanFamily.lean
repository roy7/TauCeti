/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Algebra.AlgebraicGroup.SpecialLinear.BinaryForm.SplitSimpleFamily
public import TauCeti.Algebra.Coalgebra.Comodule.Finite.Monoidal
public import TauCeti.CategoryTheory.Monoidal.CartanFamily
import TauCeti.Algebra.AlgebraicGroup.Reductive.CartanFamily
import TauCeti.Algebra.AlgebraicGroup.SpecialLinear.BinaryForm.ClebschGordan
public import TauCeti.Algebra.AlgebraicGroup.SpecialLinear.BinaryForm.Basic
public import TauCeti.Algebra.Coalgebra.Comodule.Finite.Product
import Mathlib.Data.Nat.Choose.Multinomial
import TauCeti.Algebra.AlgebraicGroup.SpecialLinear.BinaryForm.Determinant
import TauCeti.Algebra.Coalgebra.Comodule.Finite.CartanFamily
import TauCeti.CategoryTheory.Semisimple.SplitSimpleFamily
import TauCeti.CategoryTheory.Linear.Biproduct
import TauCeti.CategoryTheory.Preadditive.IdentityDecomposition
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.CategoryTheory.Monoidal.SubquotientHull
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Iso
import TauCeti.CategoryTheory.Simple.Basic
import TauCeti.Algebra.AlgebraicGroup.Representation.ProjectiveOrbit.Coaction
import TauCeti.Algebra.Polynomial.Homogenize.Basic
import TauCeti.Algebra.Polynomial.Homogenize.Evaluation
import TauCeti.CategoryTheory.Abelian.Injective.Basic
import TauCeti.RingTheory.Flat.Semisimple
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts.Retract
import TauCeti.CategoryTheory.Monoidal.TensorPow.MonoidalFunctor
import TauCeti.Algebra.Coalgebra.Comodule.Finite.FiberFunctor
import TauCeti.Algebra.AlgebraicGroup.Representation.ProjectiveOrbit.Basic
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Unimodular
import TauCeti.Algebra.Coalgebra.MulOpposite
import TauCeti.Algebra.AlgebraicGroup.GeneralLinear.SmoothConnected
import TauCeti.Algebra.AlgebraicGroup.GeneralLinear.Coordinate.BaseChange
import TauCeti.Algebra.AlgebraicGroup.GeneralLinear.HopfIdealPoints.Functor
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Lift
import TauCeti.Algebra.AlgebraicGroup.Radical.Basic
import TauCeti.GroupTheory.Solvable.Basic
import TauCeti.Algebra.AlgebraicGroup.Smooth.GeometricallyReduced
import TauCeti.AlgebraicGeometry.AffineGroupScheme.GeometricallyReduced
import TauCeti.AlgebraicGeometry.AffineGroupScheme.Smooth
import TauCeti.Algebra.Category.FGModuleCat.Zero
import TauCeti.RingTheory.Smooth.GeometricallyReduced
import TauCeti.Algebra.Coalgebra.Comodule.Finite.Abelian
import TauCeti.CategoryTheory.ObjectProperty.Biproducts
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Order
import TauCeti.Algebra.AlgebraicGroup.Connected.BaseChange
import TauCeti.Algebra.AlgebraicGroup.Connected.AlgebraicallyClosed
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Central.Basic
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.TensorIdeal
import TauCeti.Algebra.AlgebraicGroup.Representation.Tannaka.Unit
import TauCeti.Algebra.Coalgebra.Subcomodule.DirectedUnion
import TauCeti.LinearAlgebra.Submodule.DirectedUnion
import TauCeti.Algebra.AlgebraicGroup.Representation.Tannaka.Multiplication
import TauCeti.Algebra.Bialgebra.ComoduleAlgebra.Multiplication
import TauCeti.LinearAlgebra.JordanChevalley.Functoriality
import TauCeti.LinearAlgebra.JordanChevalley.Prod
import TauCeti.LinearAlgebra.End.Prod
import TauCeti.LinearAlgebra.JordanChevalley.TensorProduct
import TauCeti.Algebra.AlgebraicGroup.Representation.Comodule.Morphism
import TauCeti.Algebra.Coalgebra.Comodule.TensorProduct.Coevaluation
import TauCeti.Algebra.Coalgebra.Comodule.TensorProduct.Contraction
import TauCeti.Algebra.Coalgebra.Comodule.Abelian
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unipotent.Basic
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.FromMatrix
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.FiniteType
import TauCeti.Algebra.Coalgebra.Subcomodule.Noetherian
import TauCeti.Algebra.Coalgebra.Subcomodule.Core
import TauCeti.AlgebraicGeometry.AffineGroupScheme.ClosedImmersion
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Dual
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Regular
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Product
import TauCeti.LinearAlgebra.GeneralLinearGroup.Intertwining
import TauCeti.Algebra.AlgebraicGroup.CommHopfAlgCat.SchemePoints
import TauCeti.RingTheory.Flat.Projective
import TauCeti.LinearAlgebra.SymmetricAlgebra.Reduced
import TauCeti.LinearAlgebra.SymmetricAlgebra.Smooth
import TauCeti.Algebra.HopfAlgebra.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.TargetLocal
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Basic
import TauCeti.CategoryTheory.MorphismProperty.Composition
import TauCeti.CategoryTheory.Endomorphism.Power.Basic
import TauCeti.RingTheory.Flat.Localization
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.CategoryTheory.Monoidal.Rigid.Functor
import TauCeti.CategoryTheory.Monoidal.NaturalTransformation
import TauCeti.CategoryTheory.Monoidal.Rigid.Basic
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Basic
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.CategoryTheory.ObjectProperty.Kernels
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.CategoryTheory.Adjunction.Mates
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Corestrict
import TauCeti.Algebra.Coalgebra.Comodule.PointAction
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Finite
import TauCeti.Algebra.HopfAlgebra.Augmentation
import TauCeti.AlgebraicGeometry.Scheme.SpecAlgHom
import TauCeti.LinearAlgebra.SymmetricAlgebra.BasisComparison
import TauCeti.RingTheory.MvPolynomial.Finrank
import TauCeti.RingTheory.MvPolynomial.RestrictSupport
import TauCeti.Algebra.Coalgebra.Comodule.SymmetricAlgebra.Basic
import TauCeti.Algebra.Coalgebra.Comodule.Algebra.PointsAction
import TauCeti.RingTheory.GradedAlgebra.DecomposeTensor
import TauCeti.LinearAlgebra.SymmetricAlgebra.Grading
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.GroupTheory.Commutator.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Map
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.Algebra.BigOperators.Finset.Pairs
import TauCeti.LinearAlgebra.Matrix.Nonsingular.Inverse
import TauCeti.LinearAlgebra.End.TensorProduct
import TauCeti.LinearAlgebra.End.LocallyNilpotent.Commute
import TauCeti.Algebra.AlgebraicGroup.Product
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Point.Action
import TauCeti.RingTheory.TensorProduct.AlgEquiv
import TauCeti.Algebra.Group.Subgroup.FiniteRange
import TauCeti.Algebra.Coalgebra.Comodule.Evaluation
import TauCeti.LinearAlgebra.Contraction
import TauCeti.Algebra.Coalgebra.Subcomodule.Corestrict
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Comul
import TauCeti.Algebra.Coalgebra.Comodule.EvalBaseChange
import TauCeti.Algebra.Coalgebra.Subcomodule.Projection
import TauCeti.Algebra.Coalgebra.Subcomodule.Transport
import TauCeti.Algebra.Coalgebra.Comodule.OfInjective
import TauCeti.Algebra.Coalgebra.Comodule.CodRestrictOfInjective
import TauCeti.Algebra.Module.LocalizedModule.BaseChange
import TauCeti.RingTheory.TensorProduct.IsBaseChange
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Naturality
import TauCeti.RingTheory.Nilpotent.Units
import TauCeti.RingTheory.PowerSeries.Substitution
import TauCeti.RingTheory.MvPolynomial.Homogeneous.Basic
import TauCeti.Algebra.MvPolynomial.PDeriv
import TauCeti.RingTheory.Idempotents.Connected.Spectrum
import TauCeti.Algebra.Polynomial.Degree.Operations
import TauCeti.LinearAlgebra.PerfectPairing.Basis
import TauCeti.Algebra.Coalgebra.Basic
import TauCeti.RingTheory.TensorProduct.LiftEquiv
import TauCeti.Algebra.Coalgebra.BaseChange
import TauCeti.Algebra.Ring.Commutator
import TauCeti.Algebra.Ring.Commute
import TauCeti.Algebra.Algebra.Operations
import TauCeti.Algebra.Group.Subgroup.Map

/-!
# The binary forms are a Cartan family in characteristic zero

Let `k` be a field of characteristic zero. The irreducible representations of `SL₂` over `k` are the
binary forms `R_d` of degree `d`, indexed by the monoid `ℕ` of dominant weights, and multiplication
of polynomials `R_a ⊗ R_b → R_(a + b)` exhibits the Cartan product as a quotient. So the binary
forms are a Cartan family (`TauCeti.IsCartanFamily`).

The general criteria for Cartan families recover known properties of `SL₂` in characteristic zero.
Since `ℕ` is generated by `1`, it is of finite type (`TauCeti.IsCartanFamily.finiteType`). Since `ℕ`
is torsion-free, it is connected (`TauCeti.IsCartanFamily.geometricallyConnected`) and, being of
finite type, reductive (`TauCeti.IsCartanFamily.reductive`).

## Main results

* `TauCeti.SpecialLinear.isCartanFamily_binaryForms`: the binary forms are a Cartan family.

## References

* W. Fulton, J. Harris, *Representation Theory*, §§11.1–11.2.
-/

public section

open CategoryTheory Limits

namespace TauCeti.SpecialLinear

universe u

variable (k : Type u) [Field k] [CharZero k]

attribute [local instance] polynomialComodule Comodule.tensor

/-- **The binary forms are a Cartan family.** Over a field of characteristic zero, the binary forms
of degrees `0, 1, 2, …` are the simple representations of `SL₂`, every finite-dimensional
representation is a finite direct sum of them, and the forms of degree `a + b` are a quotient of the
tensor product of the forms of degrees `a` and `b`. -/
theorem isCartanFamily_binaryForms :
    IsCartanFamily fun d : ℕ ↦
      (FGComoduleCat.of (binaryForms k d) :
        FGComoduleCat.{u, u, u} k (coordinateHopfAlgebra k 2)) :=
  (isSplitSimpleFamily_binaryForms k).isCartanFamily fun a b ↦
    have : Epi (FGComoduleCat.ofHom (binaryFormsMulHom k a b)) :=
      ConcreteCategory.epi_of_surjective _ binaryFormsMulHom_surjective
    (subquotientHull _).prop_of_epi (FGComoduleCat.ofHom (binaryFormsMulHom k a b))
      subquotientHull_self

/-- Since `1` generates the monoid `ℕ`, the linear forms alone tensor-generate the representations
of `SL₂` in characteristic zero. -/
example : IsTensorGenerator (⨁ fun _ : Unit ↦
    (FGComoduleCat.of (binaryForms k 1) :
      FGComoduleCat.{u, u, u} k (coordinateHopfAlgebra k 2))) :=
  (isCartanFamily_binaryForms k).isTensorGenerator_biproduct_of_addSubmonoidClosure_eq_top
    (g := fun _ : Unit ↦ 1) (by simp)

/-- The criterion for Cartan families shows that `SL₂` is reductive in characteristic zero. -/
example : reductiveCommHopfAlgProperty k ⟨coordinateHopfAlgebra k 2,
    (isCartanFamily_binaryForms k).finiteType⟩ :=
  IsCartanFamily.reductive (isCartanFamily_binaryForms k)
    fun _ ↦ IsAddTorsionFree.nsmul_left_injective

end TauCeti.SpecialLinear
