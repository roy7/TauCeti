/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Topology.Algebra.PointTopology.Scheme.AnalyticFamily.AbelianScheme.Tangent.Space
import TauCeti.AlgebraicGeometry.AbelianVariety.End.TangentSpace
public import Mathlib.Basic.Complex.Basic
import TauCeti.Topology.Algebra.PointTopology.Scheme.AnalyticFamily.TangentMap
import TauCeti.RingTheory.LocalRing.DualNumber
import TauCeti.AlgebraicGeometry.AbelianVariety.Hom.TangentSpace
import TauCeti.Topology.Algebra.PointTopology.Scheme.AnalyticFamily.AbelianScheme
import TauCeti.Topology.Algebra.PointTopology.Scheme.AbelianScheme
import TauCeti.Topology.Algebra.PointTopology.Scheme.SectionValue
import TauCeti.Topology.Algebra.PointTopology.Scheme.Charts
import TauCeti.AlgebraicGeometry.AbelianScheme.TangentSpace
import TauCeti.AlgebraicGeometry.GroupScheme.Reduction
import TauCeti.AlgebraicGeometry.AbelianVariety.Hom.Iso
import TauCeti.AlgebraicGeometry.Geometrically.Integral.Over
import TauCeti.AlgebraicGeometry.Morphisms.Proper.Over
import TauCeti.CategoryTheory.Monoidal.Cartesian.Pi
import TauCeti.CategoryTheory.Monoidal.Cartesian.Over.MonHom
import TauCeti.Algebra.Module.ZLattice.Quotient.Torsion
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.PureRelativeDimension
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.SourceDescent
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.RelativeDimension
import TauCeti.AlgebraicGeometry.Scheme.FunctionField
import TauCeti.AlgebraicGeometry.Morphisms.Syntomic.PureRelativeDimension
import TauCeti.AlgebraicGeometry.Morphisms.Syntomic.Smooth
import TauCeti.RingTheory.Syntomic.Localization
import TauCeti.RingTheory.Syntomic.Composition
import TauCeti.RingTheory.Syntomic.Smooth
import TauCeti.RingTheory.Smooth.KrullDimension
import TauCeti.RingTheory.Jacobson.FiniteType
import TauCeti.AlgebraicGeometry.Morphisms.StandardSyntomic
import TauCeti.AlgebraicGeometry.Scheme.DiscreteValuationStalk
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.Locus.Basic
import TauCeti.Topology.Algebra.PointTopology.Localization
import TauCeti.RingTheory.Localization.AlgHom
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.StandardSmooth
import TauCeti.AlgebraicGeometry.Geometrically.Integral
import TauCeti.AlgebraicGeometry.RationalPoint.Basic
import TauCeti.RingTheory.AlgebraicIndependent.TranscendenceBasis
import TauCeti.AlgebraicGeometry.GroupScheme.BaseChange
import TauCeti.RingTheory.Smooth.Regular
import TauCeti.RingTheory.RegularLocalRing.Flat
import TauCeti.RingTheory.KrullDimension.Fiber
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Flat
import TauCeti.RingTheory.Ideal.Cotangent.BaseChange
import TauCeti.RingTheory.RegularLocalRing.Descent
import TauCeti.RingTheory.Flat.ProjectiveDimension
import TauCeti.Algebra.Module.PseudoCoherent.TwoOutOfThree
import TauCeti.CategoryTheory.Abelian.Injective.Dimension.Basic
import TauCeti.Algebra.Category.ModuleCat.Projective.Dimension
import TauCeti.Algebra.Category.ModuleCat.FiniteLength.Basic
import TauCeti.Algebra.Category.ModuleCat.Quotient
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.RingTheory.Kaehler.FormallyEtale
import TauCeti.RingTheory.Kaehler.Polynomial
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.FieldTheory.IntermediateField.FieldRange
import TauCeti.FieldTheory.SeparableDegree
import TauCeti.CategoryTheory.Monoidal.Cartesian.Over
import TauCeti.AlgebraicGeometry.Scheme.KrullDimension
import TauCeti.RingTheory.KrullDimension.Equidimensional
import TauCeti.RingTheory.Ideal.MinimalPrime.TensorProduct
import TauCeti.RingTheory.Ideal.GoingDown
import TauCeti.RingTheory.TensorProduct.IsDomain
import TauCeti.AlgebraicGeometry.IdealSheaf.VanishingIdeal
import TauCeti.Topology.NoetherianSpace.ClosedPoints
import TauCeti.AlgebraicGeometry.ResidueDegree
import TauCeti.AlgebraicGeometry.Morphisms.Affine.BaseChange
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.CategoryTheory.Limits.Shapes.Pullback.EqToHom
import TauCeti.CategoryTheory.Comma.Over
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Square
import TauCeti.AlgebraicGeometry.Scheme.SpecAlgHom
import TauCeti.RingTheory.LocalRing.Residue
import TauCeti.RingTheory.Jacobson.MulOpposite
import TauCeti.RingTheory.FiniteType.PointSeparation
import TauCeti.RingTheory.KrullDimension.FiniteType
import TauCeti.RingTheory.KrullDimension.Integral
import TauCeti.RingTheory.IntegralClosure.GoingDown
import TauCeti.RingTheory.KrullDimension.Quotient
import TauCeti.Topology.KrullDimension.ClosedCover
import TauCeti.Topology.KrullDimension.Irreducible
import TauCeti.Topology.KrullDimension.Basic
import TauCeti.Algebra.Module.SpanRank
import TauCeti.Topology.Algebra.Group.Separation
import TauCeti.Algebra.Module.Projective.Schanuel
import TauCeti.RingTheory.Ideal.MinimalPrime.Localization
import TauCeti.RingTheory.KrullDimension.Regular
import TauCeti.Order.KrullDimension
import TauCeti.Topology.Algebra.PointTopology.Functoriality
import TauCeti.Algebra.MvPolynomial.Lift
import TauCeti.Topology.Algebra.MvPolynomial.Aeval
import TauCeti.LinearAlgebra.Span.Basic
import TauCeti.Algebra.Algebra.Hom
import TauCeti.Algebra.Ring.Units
import TauCeti.Algebra.Module.Submodule.Map

/-!
# Tests for the tangent space of a complex abelian scheme

Let `A` be an abelian scheme over `Spec ℂ` with exponential map `exp : T₀A → A(ℂ)` and period
lattice `Λ ⊆ T₀A`.

* The isomorphism `T₀A / Λ ≃ A(ℂ)` sends the class of `v` to `exp v`, and the double of that class
  to the square of the point `exp v`.
* The tangent map of the endomorphism `[2]` of `A` is `v ↦ 2v`.
* In relative dimension zero, `T₀A = 0` and `Λ = 0`.
-/

public section

open CategoryTheory AlgebraicGeometry MonObj
open TauCeti.AlgebraicGeometry

namespace TauCeti.Examples.AbelianScheme

variable (A : TauCeti.AlgebraicGeometry.AbelianScheme (Spec (.of ℂ)))

/-- The isomorphism `T₀A / Λ ≃ A(ℂ)` sends the class of `v` to `exp v`. -/
example (v : A.toAbelianVariety.TangentSpace) :
    A.tangentSpaceQuotientEquiv (QuotientAddGroup.mk v) = A.tangentExp v := by
  simp

/-- Doubling on `T₀A / Λ` is squaring on `A(ℂ)`. -/
example (v : A.toAbelianVariety.TangentSpace) :
    (A.tangentSpaceQuotientEquiv (QuotientAddGroup.mk ((2 : ℤ) • v))).toMul =
      (A.tangentExp v).toMul ^ (2 : ℤ) := by
  simp only [AbelianScheme.tangentSpaceQuotientEquiv_mk, map_zsmul, toMul_zsmul]

/-- The tangent map of the endomorphism `[2]` of `A` is multiplication by two. -/
example (v : A.toAbelianVariety.TangentSpace) :
    haveI : IsCommMonObj A.toOver := A.toAbelianVariety.isCommMonObj
    AbelianVariety.tangentSpaceMap (AbelianScheme.toAbelianVarietyHom
        ((AbelianScheme.homEquivIsMonHom A A).symm ⟨A.mulBy 2, inferInstance⟩)) v =
      (2 : ℤ) • v := by
  rw [AbelianScheme.toAbelianVarietyHom_mulBy, AbelianVariety.tangentSpaceMap_mulBy_apply]

/-- In relative dimension zero the tangent space vanishes. -/
example (hA : A.relativeDimension (IsLocalRing.closedPoint ℂ) = 0) :
    Subsingleton A.toAbelianVariety.TangentSpace :=
  Module.finrank_zero_iff.1 (A.finrank_tangentSpace_toAbelianVariety.trans hA)

/-- In relative dimension zero the period lattice vanishes. -/
example (hA : A.relativeDimension (IsLocalRing.closedPoint ℂ) = 0) :
    A.tangentPeriodLattice = ⊥ :=
  AbelianScheme.tangentPeriodLattice_eq_bot_iff.2 hA

end TauCeti.Examples.AbelianScheme
