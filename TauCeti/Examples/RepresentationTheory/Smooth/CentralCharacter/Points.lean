/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import Mathlib.NumberTheory.LocalField.Basic
public import TauCeti.NumberTheory.NumberField.Global.AdelicPoints.Basic
public import TauCeti.RepresentationTheory.Smooth.CentralCharacter.Points
import Mathlib.Analysis.Complex.Polynomial.Basic
import TauCeti.Analysis.Complex.Cardinality
import TauCeti.NumberTheory.LocalField.Topology
import TauCeti.NumberTheory.NumberField.Countable
import TauCeti.NumberTheory.NumberField.FinitePlace.Basic
import TauCeti.RepresentationTheory.Smooth.Schur
import TauCeti.RingTheory.DedekindDomain.FiniteAdeleRing.LocallyCompact
import TauCeti.Topology.Algebra.PointTopology.Separation
public import Mathlib.Algebra.Category.CommHopfAlgCat
import TauCeti.RepresentationTheory.Smooth.CentralCharacter
import TauCeti.Topology.Algebra.PointTopology.Prod
import TauCeti.RingTheory.DedekindDomain.Countable
import TauCeti.RingTheory.Noetherian.Countable
import TauCeti.RingTheory.DedekindDomain.AdicValuation.ResidueField.Basic
import TauCeti.Topology.Algebra.RestrictedProduct.TopologicalSpace
import TauCeti.RingTheory.DedekindDomain.AdicValuation.Completion
import TauCeti.Topology.Algebra.ValuationSubring
import TauCeti.RingTheory.AdjoinRoot.Factors
import TauCeti.RingTheory.AdjoinRoot.ChineseRemainder
import TauCeti.Topology.Algebra.Algebra.Subalgebra
import TauCeti.RingTheory.DedekindDomain.ValuationOfNeZero
import TauCeti.Topology.Algebra.ValuativeRel.Nonarchimedean
import TauCeti.GroupTheory.QuotientGroup.PowMonoidHom
import TauCeti.NumberTheory.LocalField.NormedField
import TauCeti.Data.Int.WithZero
import TauCeti.RingTheory.Valuation.AbsoluteValue
import TauCeti.RingTheory.Henselian.Basic
import TauCeti.LinearAlgebra.Submodule.Basic
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.TensorIdeal
import TauCeti.AlgebraicGeometry.AffineGroupScheme.ClosedImmersion
import TauCeti.AlgebraicGeometry.AffineGroupScheme.Basic
import TauCeti.Algebra.AlgebraicGroup.CommHopfAlgCat.SchemePoints
import TauCeti.AlgebraicGeometry.AffineGroupScheme.HopfSpec
import TauCeti.RingTheory.Flat.Projective
import TauCeti.Algebra.HopfAlgebra.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.TargetLocal
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Basic
import TauCeti.CategoryTheory.MorphismProperty.Composition
import TauCeti.CategoryTheory.Endomorphism.Power.Basic
import TauCeti.RingTheory.Flat.Localization
import TauCeti.RepresentationTheory.Simple.Basic
import TauCeti.CategoryTheory.Skeletal
import TauCeti.RepresentationTheory.Rep.Subrepresentation
import TauCeti.RepresentationTheory.Subrepresentation.Eigenvector
import TauCeti.RepresentationTheory.Subrepresentation.Semisimple
import TauCeti.RepresentationTheory.Irreducible
import TauCeti.RepresentationTheory.Stabilizer
import TauCeti.RepresentationTheory.Coinvariants
import TauCeti.Algebra.MonoidAlgebra.RightInvariant
import TauCeti.RepresentationTheory.OfMulAction
import TauCeti.Algebra.AlgebraicGroup.Product
import TauCeti.Topology.Algebra.PointTopology.Group
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Point.Action
import TauCeti.RingTheory.TensorProduct.AlgEquiv
import TauCeti.Algebra.Group.Subgroup.FiniteRange
import TauCeti.RingTheory.Flat.Extensions
import TauCeti.Algebra.Module.LocalizedModule.BaseChange
import TauCeti.RingTheory.TensorProduct.IsBaseChange
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Naturality
import TauCeti.Topology.Algebra.Group.OpenSubgroup.Compact
import TauCeti.Topology.Algebra.Group.OpenSubgroup.Basic
import TauCeti.Topology.Algebra.MulAction.Discrete
import TauCeti.Data.Setoid.Basic
import TauCeti.Algebra.Coalgebra.GroupLike.Map
import TauCeti.Algebra.MvPolynomial.Lift
import TauCeti.Topology.Algebra.MvPolynomial.Aeval
import TauCeti.Algebra.Coalgebra.Convolution
import TauCeti.RingTheory.TensorProduct.LiftEquiv
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Algebra.Coalgebra.BaseChange
import TauCeti.Algebra.Algebra.Hom
import TauCeti.GroupTheory.GroupAction.Orbit.Basic
import TauCeti.Algebra.Group.Action.Basic

/-!
# Schur's lemma and central characters over local fields and finite adeles

The general results on the points of an algebraic group, for complex representations of `G(F)` with
`F` a nonarchimedean local field and of `G(𝔸_{K,f})` with `K` a number field. The hypothesis on the
ring `R` in which points are taken, second countability, is found by instance search for both `F`
and `𝔸_{K,f}`.
-/

public section

open IsDedekindDomain NumberField TauCeti TauCeti.CommHopfAlgCat ValuativeRel

namespace Representation.IsIrreducible

universe u

variable {V : Type*} [AddCommGroup V] [Module ℂ V]

section LocalField

variable {F : Type*} [Field F] [ValuativeRel F] [TopologicalSpace F] [IsNonarchimedeanLocalField F]
  {H : _root_.CommHopfAlgCat.{u} F} [Algebra.FiniteType F H]

/-- **Schur's lemma for the points of an algebraic group.** Every intertwining endomorphism of an
irreducible smooth complex representation of `G(F)` is a scalar. -/
example (ρ : Representation ℂ (WithConv (H →ₐ[F] F)) V) [ρ.IsIrreducible] [ρ.IsSmooth] :
    Function.Bijective (algebraMap ℂ (IntertwiningMap ρ ρ)) :=
  algebraMap_intertwiningMap_bijective_of_isSmooth_of_separableSpace

/-- An irreducible smooth complex representation of `G(F)` has a smooth central character on
`Z(F)`. -/
example (ρ : Representation ℂ (WithConv (H →ₐ[F] F)) V) [ρ.IsIrreducible] [ρ.IsSmooth] :
    ∃! ω : centerPointsSubgroup H (CommAlgCat.of F F) →* ℂˣ, IsSmoothCharacter ω ∧
      ∀ (z : centerPointsSubgroup H (CommAlgCat.of F F)) (v : V),
        ρ (z : WithConv (H →ₐ[F] F)) v = ω z • v :=
  existsUnique_character_centerPointsSubgroup

/-- An irreducible smooth complex representation of `GL₂(F)` has a smooth central character on
`Fˣ`. -/
example (ρ : Representation ℂ (Matrix.GeneralLinearGroup (Fin 2) F) V) [ρ.IsIrreducible]
    [ρ.IsSmooth] : ∃! ω : Fˣ →* ℂˣ, IsSmoothCharacter ω ∧
      ∀ (a : Fˣ) (v : V), ρ (Matrix.GeneralLinearGroup.scalar (Fin 2) a) v = ω a • v :=
  existsUnique_character_scalar

end LocalField

section FiniteAdeles

variable {K : Type*} [Field K] [NumberField K] {H : _root_.CommHopfAlgCat.{u} K}
  [Algebra.FiniteType K H]

/-- An irreducible smooth complex representation of `G(𝔸_{K,f})` has a smooth central character on
`Z(𝔸_{K,f})`. -/
example (ρ : Representation ℂ (AdelicPoints.FiniteAdelicPoints (𝓞 K) K H) V) [ρ.IsIrreducible]
    [ρ.IsSmooth] :
    ∃! ω : centerPointsSubgroup H (CommAlgCat.of K (FiniteAdeleRing (𝓞 K) K)) →* ℂˣ,
      IsSmoothCharacter ω ∧
        ∀ (z : centerPointsSubgroup H (CommAlgCat.of K (FiniteAdeleRing (𝓞 K) K))) (v : V),
          ρ (z : AdelicPoints.FiniteAdelicPoints (𝓞 K) K H) v = ω z • v :=
  existsUnique_character_centerPointsSubgroup

end FiniteAdeles

end Representation.IsIrreducible
