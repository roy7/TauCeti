/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Topology.Algebra.PointTopology.Scheme.AnalyticFamily.AbelianScheme.TateModule
public import Mathlib.Basic.Complex.Basic
import TauCeti.Topology.Algebra.PointTopology.Scheme.AnalyticFamily.Uniformization.TateModule
import TauCeti.Topology.Algebra.PointTopology.Scheme.AnalyticFamily.AbelianScheme
import TauCeti.Topology.Algebra.PointTopology.Scheme.AbelianScheme
import TauCeti.Topology.Algebra.PointTopology.Scheme.SectionValue
import TauCeti.AlgebraicGeometry.AbelianScheme.Rigidity.LocallyNoetherian
import TauCeti.Topology.Algebra.PointTopology.Scheme.Charts
import TauCeti.AlgebraicGeometry.GroupScheme.Reduction
import TauCeti.AlgebraicGeometry.AbelianScheme.GlobalSections
import TauCeti.AlgebraicGeometry.Cohomology.Proper.StructureSheaf
import TauCeti.AlgebraicGeometry.Cohomology.FlatBaseChange
import TauCeti.AlgebraicGeometry.Scheme.Sections.BaseChange
import TauCeti.CategoryTheory.Sites.SheafCohomology.MayerVietoris
import TauCeti.AlgebraicGeometry.Cohomology.Affine
import TauCeti.Topology.Sheaves.Cech.Basic
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Exact
import TauCeti.AlgebraicTopology.CechNerve.Basic
import TauCeti.AlgebraicTopology.CosimplicialObject.Homotopy
import TauCeti.CategoryTheory.Limits.FormalCoproducts.Cech
import TauCeti.CategoryTheory.Monoidal.Cartesian.Over.MonHom
import TauCeti.Algebra.Module.ZLattice.Quotient.Torsion
import TauCeti.Algebra.Module.Torsion.TateModule.Snake
import TauCeti.Algebra.Module.Torsion.TateModule.Adic
import TauCeti.Algebra.Homology.Functor.Resolution
import TauCeti.Algebra.Module.Submodule.Pointwise.IdealSpanSingletonPow
import TauCeti.Algebra.Category.ModuleCat.Tower.ProZero
import TauCeti.CategoryTheory.Sites.IsSheafFor
import TauCeti.CategoryTheory.Sites.SheafCohomology.LongExactSequence
import TauCeti.RingTheory.AdicCompletion.Principal
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.GeometricallyReduced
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
import TauCeti.AlgebraicGeometry.LineBundle.Pullback
import TauCeti.AlgebraicGeometry.LineBundle.Endomorphisms
import TauCeti.CategoryTheory.Core
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Invertible.TensorProduct.Closure
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Associator
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.RingTheory.AdicCompletion.AlgHom
import TauCeti.Topology.Algebra.PointTopology.Localization
import TauCeti.RingTheory.Localization.AlgHom
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.StandardSmooth
import TauCeti.RingTheory.AdicCompletion.Pow
import TauCeti.AlgebraicGeometry.Geometrically.Integral
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.AlgebraicGeometry.RationalPoint.Basic
import TauCeti.RingTheory.AlgebraicIndependent.TranscendenceBasis
import TauCeti.FieldTheory.KrullTopology
import TauCeti.Topology.Algebra.Group.Basic
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.AlgebraicGeometry.GroupScheme.BaseChange
import TauCeti.CategoryTheory.Monoidal.Cartesian.Basic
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
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.RingTheory.Kaehler.FormallyEtale
import TauCeti.RingTheory.Kaehler.Polynomial
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.FieldTheory.IntermediateField.FieldRange
import TauCeti.FieldTheory.SeparableDegree
import TauCeti.RingTheory.Smooth.GeometricallyReduced
import TauCeti.CategoryTheory.Monoidal.Cartesian.Over
import TauCeti.AlgebraicGeometry.Scheme.GenericPoint.Basic
import TauCeti.AlgebraicGeometry.Scheme.KrullDimension
import TauCeti.RingTheory.KrullDimension.Equidimensional
import TauCeti.RingTheory.Ideal.MinimalPrime.TensorProduct
import TauCeti.RingTheory.Ideal.GoingDown
import TauCeti.RingTheory.TensorProduct.IsDomain
import TauCeti.AlgebraicGeometry.IdealSheaf.VanishingIdeal
import TauCeti.Topology.NoetherianSpace.ClosedPoints
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Rank
import TauCeti.RingTheory.Flat.Rank.Basic
import TauCeti.RingTheory.RingHom.FiniteLocallyFree
import TauCeti.AlgebraicGeometry.ResidueDegree
import TauCeti.AlgebraicGeometry.Morphisms.Finite.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.TargetLocal
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Basic
import TauCeti.CategoryTheory.MorphismProperty.Composition
import TauCeti.CategoryTheory.Endomorphism.Power.Basic
import TauCeti.RingTheory.Flat.Localization
import TauCeti.AlgebraicGeometry.Morphisms.Affine.BaseChange
import TauCeti.RingTheory.Artinian.Finrank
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
import TauCeti.CategoryTheory.Monoidal.Functor.Restriction
import TauCeti.CategoryTheory.Retract.Whiskering
import TauCeti.CategoryTheory.Shift.CommShift.Basic
import TauCeti.CategoryTheory.Sites.Continuous
import TauCeti.CategoryTheory.Sites.Linear
import TauCeti.Topology.Sheaves.ClosedEmbedding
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
import TauCeti.CategoryTheory.Limits.Shapes.Pullback.EqToHom
import TauCeti.CategoryTheory.Adjunction.Mates
import TauCeti.AlgebraicGeometry.Modules.Pushforward.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Exactness
import TauCeti.CategoryTheory.Sites.Limits
import TauCeti.CategoryTheory.Sites.Whiskering
import TauCeti.CategoryTheory.Sites.GlobalSections
import TauCeti.CategoryTheory.Limits.Final
import TauCeti.CategoryTheory.Sites.ExactImageSieve
import TauCeti.Algebra.Homology.ShortComplex.FunctorCategory
import TauCeti.CategoryTheory.Sites.Abelian.LocallySurjective
import TauCeti.CategoryTheory.Comma.Over
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.Algebra.Category.ModuleCat.Presheaf.IsMonoidalW
import TauCeti.CategoryTheory.MorphismProperty.Colimits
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
import TauCeti.Algebra.Module.Torsion.Snake
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.RingTheory.Ideal.MinimalPrime.Localization
import TauCeti.RingTheory.Length
import TauCeti.RingTheory.KrullDimension.Regular
import TauCeti.Order.KrullDimension
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.GroupTheory.GroupAction.ConjAct
import TauCeti.Topology.Algebra.ContinuousMonoidHom.Basic
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.Topology.Algebra.PointTopology.Functoriality
import TauCeti.Algebra.MvPolynomial.Lift
import TauCeti.Topology.Algebra.MvPolynomial.Aeval
import TauCeti.Algebra.Module.LinearMap.End
import TauCeti.Algebra.Ring.NegOnePow
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Algebra.Group.Prod
import TauCeti.LinearAlgebra.Span.Basic
import TauCeti.Algebra.Algebra.Hom
import TauCeti.RingTheory.Ideal.Maps
import TauCeti.Algebra.Ring.Units
import TauCeti.Algebra.Module.Submodule.Pointwise
import TauCeti.Algebra.Module.Submodule.Map
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd
import TauCeti.Algebra.Module.Torsion.Basic
import TauCeti.Algebra.GroupWithZero.Basic

/-!
# Tests for the torsion and the Tate module of a complex abelian scheme

Let `A` be an abelian scheme over `Spec ℂ` with period lattice `Λ`.

* For `n = 1` the group `A(ℂ)[1] ≃ Λ / Λ` is zero.
* Multiplication by `ℓ` from `A(ℂ)[ℓʳ⁺¹]` to `A(ℂ)[ℓʳ]` is the reduction of lattice classes modulo
  `ℓʳ`: if `x` is the point of the period `l`, so is `ℓ x`.
* Multiplication by two on `A` acts on `ℤ_ℓ ⊗ Λ` as multiplication by two.
* In relative dimension zero, `Λ = 0` and the Tate module vanishes.
-/

public section

open CategoryTheory AlgebraicGeometry MonObj
open TauCeti.AlgebraicGeometry
open scoped TensorProduct Pointwise

namespace TauCeti.Examples.AbelianScheme

variable (A : TauCeti.AlgebraicGeometry.AbelianScheme (Spec (.of ℂ)))

/-- The group of points killed by `1` is zero. -/
example : Subsingleton (AddSubgroup.torsionBy (A.toAbelianVariety.Points ℂ) 1) :=
  have : Subsingleton (QuotSMulTop (1 : ℤ) A.periodLattice) :=
    Submodule.Quotient.subsingleton_iff.2 (one_smul _ _)
  (A.torsionPeriodLatticeEquiv one_ne_zero).toEquiv.subsingleton

/-- Multiplication by `ℓ` from `A(ℂ)[ℓʳ⁺¹]` to `A(ℂ)[ℓʳ]` reduces lattice classes modulo `ℓʳ`. -/
example {ℓ : ℤ} (hℓ : ℓ ≠ 0) (r : ℕ)
    (x : AddSubgroup.torsionBy (A.toAbelianVariety.Points ℂ) (ℓ * ℓ ^ r))
    (y : AddSubgroup.torsionBy (A.toAbelianVariety.Points ℂ) (ℓ ^ r))
    (hy : (y : A.toAbelianVariety.Points ℂ) = ℓ • (x : A.toAbelianVariety.Points ℂ))
    {l : A.periodLattice}
    (hx : A.torsionPeriodLatticeEquiv (mul_ne_zero hℓ (pow_ne_zero r hℓ)) x =
      Submodule.Quotient.mk l) :
    A.torsionPeriodLatticeEquiv (pow_ne_zero r hℓ) y = Submodule.Quotient.mk l := by
  rw [AbelianScheme.torsionPeriodLatticeEquiv_apply_eq_factor_of_eq_smul
    (mul_ne_zero hℓ (pow_ne_zero r hℓ)) x y hy, hx]
  exact Submodule.factor_mk _ l

/-- The endomorphism `[2]` of `A` acts on `ℤ_ℓ ⊗ Λ` as multiplication by two. -/
example (ℓ : ℕ) [Fact ℓ.Prime] (x : A.toAbelianVariety.tateModule ℓ) :
    A.tateModuleEquiv ℓ (AbelianVariety.tateMap ℓ (AbelianScheme.toAbelianVarietyHom
        ((AbelianScheme.homEquivIsMonHom A A).symm ⟨A.mulBy 2, inferInstance⟩)) x) =
      (2 : ℤ) • A.tateModuleEquiv ℓ x := by
  rw [AbelianScheme.tateModuleEquiv_tateMap, AbelianScheme.periodLatticeMap_mulBy,
    LinearMap.baseChange_smul, LinearMap.baseChange_id, LinearMap.smul_apply, LinearMap.id_apply]

/-- In relative dimension zero the Tate module vanishes. -/
example (ℓ : ℕ) [Fact ℓ.Prime] (hA : A.relativeDimension (IsLocalRing.closedPoint ℂ) = 0) :
    Subsingleton (A.toAbelianVariety.tateModule ℓ) :=
  have : Subsingleton A.periodLattice :=
    (Submodule.subsingleton_iff_eq_bot).2 (A.periodLattice_eq_bot_iff.2 hA)
  (A.tateModuleEquiv ℓ).toEquiv.subsingleton

end TauCeti.Examples.AbelianScheme
