/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import Mathlib.Analysis.Complex.Basic
public import TauCeti.NumberTheory.Padics.UnitsCharacter
public import TauCeti.RepresentationTheory.Smooth.Induction.KlingenLevel
import TauCeti.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Similitude.Borel.KlingenLevel
import TauCeti.RepresentationTheory.Smooth.Induction.Invariants
import TauCeti.Topology.Algebra.Matrix.GeneralLinearGroup.SymplecticSimilitude
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Similitude.Borel.Iwasawa
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.LineHyperplane.Transfer
import TauCeti.RepresentationTheory.Smooth.Abelian
import TauCeti.NumberTheory.LocalField.Units.CompactElements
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
# Klingen invariants of unramified principal series of `GSp₄(ℚ_p)` and `GL₂(ℚ_p)`

Let `a_j` be nonzero complex numbers, one for each diagonal entry of a matrix in `GSp(l ⊕ l, ℚ_p)`.
The character `b ↦ ∏ j, a_j ^ v(b_jj)` of the Borel subgroup is unramified.

* For `GSp₄(ℚ_p)`, the Borel subgroup and the Klingen parahoric subgroup have `4` double cosets, and
  the Klingen invariants of the smooth induction of the character have dimension `4`.
* For `l` with one element, `GSp(l ⊕ l, ℚ_p)` is `GL₂(ℚ_p)` and the Klingen parahoric subgroup is
  the Iwahori subgroup of the matrices that are upper triangular modulo `p`. The invariants have
  dimension `2`.
-/

public section

open Module Representation

namespace TauCeti.Examples.KlingenLevel

open GSp

variable {p : ℕ} [Fact p.Prime]

/-- The Borel subgroup and the Klingen parahoric subgroup of `GSp₄(ℚ_p)` have `4` double cosets. -/
example : Nat.card (DoubleCoset.Quotient (borel (Fin 2) ℚ_[p] : Set (GSp (Fin 2) ℚ_[p]))
    ((klingenLevel (Fin 2) (PadicInt.toZMod (p := p)) 0).map
      (map (Fin 2) (algebraMap ℤ_[p] ℚ_[p])))) = 4 := by
  rw [natCard_doubleCosetQuotient_borel_map_klingenLevel, Fintype.card_fin]

/-- The Klingen invariants of an unramified principal series of `GSp₄(ℚ_p)` have dimension `4`. -/
example (a : Fin 2 ⊕ Fin 2 → ℂˣ) :
    let σ := ofLinearCharacter ((unramifiedTorusCharacter ℚ_[p] a).comp (borelDiag (Fin 2) ℚ_[p]))
    finrank ℂ (invariants (V := (σ.coind (borel (Fin 2) ℚ_[p]).subtype).smoothVectors.toSubmodule)
      ((σ.coind (borel (Fin 2) ℚ_[p]).subtype).smoothVectors.toRepresentation.comp
        ((klingenLevel (Fin 2) (PadicInt.toZMod (p := p)) 0).map
          (map (Fin 2) (algebraMap ℤ_[p] ℚ_[p]))).subtype)) = 4 :=
  finrank_invariants_smoothVectors_coind_borelDiag_klingenLevel_toZMod
    (unramifiedTorusCharacter_unitsMap a) 0

/-- The Iwahori invariants of an unramified principal series of `GL₂(ℚ_p)` have dimension `2`. -/
example (a : Fin 1 ⊕ Fin 1 → ℂˣ) :
    let σ := ofLinearCharacter ((unramifiedTorusCharacter ℚ_[p] a).comp (borelDiag (Fin 1) ℚ_[p]))
    finrank ℂ (invariants (V := (σ.coind (borel (Fin 1) ℚ_[p]).subtype).smoothVectors.toSubmodule)
      ((σ.coind (borel (Fin 1) ℚ_[p]).subtype).smoothVectors.toRepresentation.comp
        ((klingenLevel (Fin 1) (PadicInt.toZMod (p := p)) 0).map
          (map (Fin 1) (algebraMap ℤ_[p] ℚ_[p]))).subtype)) = 2 :=
  finrank_invariants_smoothVectors_coind_borelDiag_klingenLevel_toZMod
    (unramifiedTorusCharacter_unitsMap a) 0

end TauCeti.Examples.KlingenLevel
