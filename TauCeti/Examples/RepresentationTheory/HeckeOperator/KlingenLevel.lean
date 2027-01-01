/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import Mathlib.Analysis.Complex.Basic
public import TauCeti.RepresentationTheory.HeckeOperator.KlingenLevel.GSp4
public import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import TauCeti.RepresentationTheory.HeckeOperator.KlingenLevel
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Similitude.Borel.Torus
import TauCeti.RepresentationTheory.Smooth.Induction.KlingenLevel
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Similitude.Borel.KlingenLevel
import TauCeti.RepresentationTheory.Smooth.Induction.Invariants
import TauCeti.Topology.Algebra.Matrix.GeneralLinearGroup.SymplecticSimilitude
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Similitude.Borel.Iwasawa
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Similitude.KlingenLevel.Cocharacter
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.LineHyperplane.Transfer
import TauCeti.RepresentationTheory.Smooth.Abelian
import TauCeti.NumberTheory.Padics.UnitsCharacter
import TauCeti.NumberTheory.LocalField.Units.CompactElements
import TauCeti.GroupTheory.DoubleCoset.RightCoset
import TauCeti.NumberTheory.LocalField.FractionalIdeal
import TauCeti.Topology.LocallyConstant.CompactSupport
import TauCeti.Topology.Sets.CompactOpens
import TauCeti.GroupTheory.DoubleCoset.Finite
import TauCeti.RingTheory.Huber.Normed
import TauCeti.RingTheory.Huber.RingOfDefinition
import TauCeti.RingTheory.Huber.ZeroSequenceOfUnits
import TauCeti.Algebra.Ring.Submonoid
import TauCeti.Analysis.SpecialFunctions.Log.Base
import TauCeti.Analysis.Normed.Unbundled.SmoothingSeminorm
import TauCeti.Topology.Algebra.Group.FirstCountable
import TauCeti.Analysis.Normed.Monoid.MulUnit
import TauCeti.Algebra.Group.Conj
import TauCeti.NumberTheory.LocalField.Units.Decomposition
import TauCeti.NumberTheory.LocalField.Teichmuller
import TauCeti.RingTheory.Valuation.ValuativeRel.Action
import TauCeti.RingTheory.RootsOfUnity.Henselian
import TauCeti.RingTheory.RootsOfUnity.IntegrallyClosed
import TauCeti.GroupTheory.Torsion.Map
import TauCeti.NumberTheory.LocalField.IntegerRing.Basic
import TauCeti.RingTheory.Subring.Torsion
import TauCeti.RingTheory.AdicCompletion.Pi
import TauCeti.Algebra.Order.Floor.Div
import TauCeti.NumberTheory.LocalField.FiniteExtension.Basic
import TauCeti.Data.Int.WithZero
import TauCeti.RingTheory.Valuation.AbsoluteValue
import TauCeti.Analysis.Normed.Ring.Units
import TauCeti.Topology.Algebra.Group.Units.TotallyDisconnected
import TauCeti.Topology.Algebra.Group.Cocompact
import TauCeti.GroupTheory.GroupAction.PiTransport
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unitary
import TauCeti.Topology.Algebra.Group.Connected
import TauCeti.Topology.Algebra.IsOpenUnits
import TauCeti.GroupTheory.DoubleCoset.Map
import TauCeti.GroupTheory.Subgroup.Centralizer
import TauCeti.RingTheory.AdicCompletion.Pow
import TauCeti.RingTheory.DiscreteValuationRing.Basic
import TauCeti.Algebra.CharP.LocalRing
import TauCeti.GroupTheory.DoubleCoset.Orbits
import TauCeti.GroupTheory.GroupAction.Burnside
import TauCeti.GroupTheory.DoubleCoset.Basic
import TauCeti.GroupTheory.DoubleCoset.Identity
import TauCeti.Algebra.Group.Action.End
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Lift
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.UpperTriangular.Lift
import TauCeti.LinearAlgebra.Matrix.UnitriangularP
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.UpperTriangular.Solvable
import TauCeti.LinearAlgebra.Matrix.MulVec.Basic
import TauCeti.Data.Set.BoolIndicator
import TauCeti.LinearAlgebra.Matrix.IdealEntries
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.RingTheory.Unramified.LocalRing
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unipotent.Basic
import TauCeti.RingTheory.LocalRing.Localization
import TauCeti.CategoryTheory.ObjectProperty.Kernels
import TauCeti.RepresentationTheory.Simple.Basic
import TauCeti.CategoryTheory.Skeletal
import TauCeti.RepresentationTheory.Rep.Subrepresentation
import TauCeti.RepresentationTheory.Subrepresentation.Eigenvector
import TauCeti.RepresentationTheory.Subrepresentation.Semisimple
import TauCeti.RepresentationTheory.Irreducible
import TauCeti.RepresentationTheory.AsModule
import TauCeti.Algebra.MonoidAlgebra.MapDomain
import TauCeti.RepresentationTheory.FDRep.Basic
import TauCeti.RepresentationTheory.Stabilizer
import TauCeti.RepresentationTheory.Coinvariants
import TauCeti.Algebra.MonoidAlgebra.RightInvariant
import TauCeti.RepresentationTheory.OfMulAction
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.Algebra.BigOperators.Finset.Pairs
import TauCeti.RingTheory.RootsOfUnity.Finite
import TauCeti.RingTheory.RootsOfUnity.Basic
import TauCeti.RingTheory.Valuation.Basic
import TauCeti.RingTheory.Nilpotent.Units
import TauCeti.Topology.Algebra.Nonarchimedean.AdicTopology.Basic
import TauCeti.Topology.ConnectedComponents
import TauCeti.Topology.PathComponent
import TauCeti.Topology.Algebra.Group.OpenSubgroup.Compact
import TauCeti.Topology.Algebra.Group.OpenSubgroup.Basic
import TauCeti.Topology.Algebra.MulAction.Discrete
import TauCeti.Topology.Algebra.Group.Quotient.RightRel
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.GroupTheory.Coset.Card
import TauCeti.Topology.Algebra.ContinuousMonoidHom.Basic
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.Topology.Algebra.TopologicallyNilpotent.Basic
import TauCeti.Topology.LocallyConstant.Basic
import TauCeti.Topology.LocallyConstant.Compact
import TauCeti.Data.Setoid.Basic
import TauCeti.Data.Matrix.Basis
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Algebra.Group.Prod
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.LinearAlgebra.Matrix.ConjTranspose
import TauCeti.GroupTheory.GroupAction.Orbit.Basic
import TauCeti.Algebra.Group.Action.Basic
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd

/-!
# The Klingen Hecke operator on an unramified principal series of `GSp₄(ℚ₃)`

For `p = 3` and the Hecke parameters `(α, β, γ, δ) = (1, 1, 9, 9)`, the characteristic polynomial of
the double coset operator of `diag(p², p, p, 1)` on the Klingen invariants of the unramified
principal series is `(X - 1/3) (X - 3)² (X - 27)`
(`TauCeti.GSp.charpoly_doubleCosetOperator_klingenLevel_heckeParameterCharacter`). The root
`1/3 = p⁻¹ α β` is isolated, so its eigenspace is the image of the spherical line
(`TauCeti.GSp.bijOn_isolatedRootProjection_klingenLevel_heckeParameterCharacter`), although the root
`3` is repeated.
-/

public section

open Module Polynomial Representation

namespace TauCeti.Examples.KlingenHeckeOperator

open GSp

variable {p : ℕ} [Fact p.Prime]

variable {V : Type*} [AddCommGroup V] [Module ℂ V] {ρ : Representation ℂ (GSp (Fin 2) ℚ_[p]) V}
  {U : Module.End ℂ (invariants (ρ.comp ((klingenLevel (Fin 2) (PadicInt.toZMod (p := p)) 0).map
    (map (Fin 2) (algebraMap ℤ_[p] ℚ_[p]))).subtype))}

/-- For `p = 3` and `(α, β, γ, δ) = (1, 1, 9, 9)` the characteristic polynomial is
`(X - 1/3) (X - 3)² (X - 27)`, with a repeated root. -/
example {c : ℂˣ} (hc : (c : ℂ) = 9) (hp : p = 3)
    (e : ρ.Equiv ((ofLinearCharacter ((heckeParameterCharacter (p := p) 1 c c).comp
      (borelDiag (Fin 2) ℚ_[p]))).coind
        (borel (Fin 2) ℚ_[p]).subtype).smoothVectors.toRepresentation)
    (hU : ∀ v, (U v : V) = ρ.doubleCosetOperator
      ((klingenLevel (Fin 2) (PadicInt.toZMod (p := p)) 0).map
        (map (Fin 2) (algebraMap ℤ_[p] ℚ_[p])))
          (klingenCocharacter (Fin 2) ℚ_[p] (Sum.inl 0) (padicPrimeUnit p)) v) :
    haveI := finite_invariants_klingenLevel_toZMod (heckeParameterCharacter_unitsMap 1 c c) e 0
    U.charpoly = (X - C (1 / 3)) * (X - C 3) ^ 2 * (X - C 27) := by
  have := finite_invariants_klingenLevel_toZMod (heckeParameterCharacter_unitsMap 1 c c) e 0
  have h₁ : (9 : ℂ) / 3 = 3 := by norm_num
  have h₂ : (9 : ℂ) * 9 / 3 = 27 := by norm_num
  rw [charpoly_doubleCosetOperator_klingenLevel_heckeParameterCharacter (α := 1) rfl e hU, hc, hp]
  simp only [Units.val_one, one_mul, Nat.cast_ofNat, h₁, h₂]
  ring

end TauCeti.Examples.KlingenHeckeOperator
