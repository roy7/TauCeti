/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.AlgebraicGeometry.Normalization.Modification
import TauCeti.AlgebraicGeometry.Normalization.Regular
import TauCeti.RingTheory.Nagata
import TauCeti.AlgebraicGeometry.Normalization.IsIso
import TauCeti.AlgebraicGeometry.Normalization.Finite
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.Regular
import TauCeti.AlgebraicGeometry.Scheme.DiscreteValuationStalk
import TauCeti.RingTheory.RegularLocalRing.UniqueFactorization
import TauCeti.RingTheory.RegularLocalRing.Normal
import TauCeti.RingTheory.CohenMacaulay.Normal
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Generator
import TauCeti.RingTheory.IntegralClosure.LocalRing
import TauCeti.RingTheory.Ideal.Annihilator
import TauCeti.RingTheory.SerreCondition.Localization
import TauCeti.AlgebraicGeometry.Scheme.IntegrallyClosed
import TauCeti.RingTheory.DiscreteValuationRing.IntegrallyClosed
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
import TauCeti.RingTheory.Depth.Basic
import TauCeti.RingTheory.Ideal.AssociatedPrime.Localization
import TauCeti.RingTheory.Regular.LinearMap
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.RingTheory.Ideal.AssociatedPrime.Basic
import TauCeti.RingTheory.Kaehler.FormallyEtale
import TauCeti.RingTheory.Kaehler.Polynomial
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.Topology.NoetherianSpace.ClosedPoints
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Square
import TauCeti.RingTheory.LocalRing.Residue
import TauCeti.RingTheory.Jacobson.MulOpposite
import TauCeti.RingTheory.KrullDimension.Quotient
import TauCeti.Topology.KrullDimension.Basic
import TauCeti.Algebra.Module.SpanRank
import TauCeti.Algebra.Module.Projective.Schanuel
import TauCeti.RingTheory.Ideal.Colon
import TauCeti.RingTheory.KrullDimension.Regular
import TauCeti.LinearAlgebra.Span.Basic
import TauCeti.Algebra.Ring.Units
import TauCeti.Algebra.Module.Submodule.Map

/-!
# Examples of finite normalizations

On an integral scheme whose affine opens have Nagata rings of sections, the normalization in any
finite extension of the function field is finite, since a Nagata domain is Japanese. With
Japanese rings of sections this discharges the finiteness hypothesis of resolution of curves: for
an integral locally Noetherian scheme of dimension at most one, the normalization in a finite
extension of the function field is regular, and the normalization in the function field itself is
moreover a modification.
-/

open CategoryTheory AlgebraicGeometry TauCeti.AlgebraicGeometry TauCeti.Ring

universe u

variable {Y : Scheme.{u}} [IsIntegral Y] (L : Type u) [Field L] [Algebra Y.functionField L]
  [FiniteDimensional Y.functionField L]

-- Nagata rings of sections suffice for finiteness, as a Nagata domain is Japanese.
example (hY : ∀ U : Y.Opens, IsAffineOpen U → IsNagata Γ(Y, U)) :
    IsFinite (Spec.map (CommRingCat.ofHom (algebraMap Y.functionField L)) ≫
      Y.fromSpecStalk (genericPoint Y)).fromNormalization :=
  isFinite_fromNormalization_of_isJapanese L fun U hU _ ↦ have := hY U hU; inferInstance

-- Resolution of curves in a finite extension of the function field, with no finiteness
-- hypothesis: the normalization is regular.
example [IsLocallyNoetherian Y] (hdim : topologicalKrullDim Y ≤ 1)
    (hY : ∀ U : Y.Opens, IsAffineOpen U → ∀ [Nonempty U], IsJapanese Γ(Y, U)) :
    IsRegular (Spec.map (CommRingCat.ofHom (algebraMap Y.functionField L)) ≫
      Y.fromSpecStalk (genericPoint Y)).normalization :=
  have := isFinite_fromNormalization_of_isJapanese L hY
  isRegular_normalization hdim _

-- Resolution of curves in the function field: the normalization is regular and a modification.
example [IsLocallyNoetherian Y] (hdim : topologicalKrullDim Y ≤ 1)
    (hY : ∀ U : Y.Opens, IsAffineOpen U → ∀ [Nonempty U], IsJapanese Γ(Y, U)) :
    IsRegular (Y.fromSpecStalk (genericPoint Y)).normalization ∧
      IsModification (Y.fromSpecStalk (genericPoint Y)).fromNormalization :=
  have := isFinite_fromNormalization_fromSpecStalk_genericPoint_iff.mpr fun U hU _ ↦
    have := hY U hU; inferInstance
  ⟨isRegular_normalization_fromSpecStalk_genericPoint hdim, inferInstance⟩
