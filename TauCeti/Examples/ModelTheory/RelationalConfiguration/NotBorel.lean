/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.ModelTheory.RelationalConfiguration.NotBorel
public import TauCeti.ModelTheory.RelationalConfiguration.UnravelOrder
public import TauCeti.ModelTheory.RelationalConfiguration.UnravelTree
import Mathlib.Analysis.Complex.Order
import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Data.Nat.Totient
import Mathlib.Tactic.ContinuousFunctionalCalculus
import TauCeti.NumberTheory.Padics.DenominatorColouring
import TauCeti.ModelTheory.RelationalConfiguration.GraphClass
import TauCeti.ModelTheory.RelationalConfiguration.IncidenceGraph
import TauCeti.ModelTheory.RelationalConfiguration.ClassIso
import TauCeti.ModelTheory.RelationalConfiguration.DenseLinearOrder
import TauCeti.ModelTheory.RelationalConfiguration.BorelIsomorphism
import TauCeti.ModelTheory.RelationalConfiguration.Separation
import TauCeti.ModelTheory.RelationalConfiguration.BFTree
import TauCeti.ModelTheory.Infinitary.SmallPresentation
import TauCeti.ModelTheory.RelationalConfiguration.ScottHeight
import TauCeti.ModelTheory.BackAndForth.AllLevels
import TauCeti.ModelTheory.BackAndForth.ChainLimit
import TauCeti.ModelTheory.BackAndForth.ExtensionSpectrum
import TauCeti.Order.CountableDenseLinearOrder
import TauCeti.ModelTheory.BackAndForth.WellOrder
import TauCeti.ModelTheory.BackAndForth.Interval
import TauCeti.ModelTheory.BackAndForth.LinearOrder
import TauCeti.SetTheory.Ordinal.Principal
import TauCeti.ModelTheory.LanguageMap
import TauCeti.ModelTheory.Order
import TauCeti.MeasureTheory.Constructions.Polish.Perfect
import TauCeti.Combinatorics.SimpleGraph.Clique.Tag
import TauCeti.MeasureTheory.Constructions.BorelSpace.Perm
import TauCeti.ModelTheory.BackAndForth.Countable
import TauCeti.ModelTheory.Semantics
import TauCeti.ModelTheory.BackAndForth.Presentation
import TauCeti.ModelTheory.PartialEquiv
import TauCeti.ModelTheory.Infinitary.Equiv
import TauCeti.MeasureTheory.Constructions.Polish.Analytic
import TauCeti.SetTheory.Cardinal.AlephOne
import TauCeti.SetTheory.Cardinal.Arithmetic
import TauCeti.SetTheory.Cardinal.HasCardinalLT
import TauCeti.SetTheory.Ordinal.ToType
import TauCeti.Data.List.Infix
import TauCeti.Combinatorics.SimpleGraph.Clique.Basic
import TauCeti.ModelTheory.Syntax
import TauCeti.NumberTheory.Padics.PadicVal.Rat
import TauCeti.Data.List.Lex
import TauCeti.Order.Monotone.Basic
import TauCeti.Topology.Algebra.Group.Basic
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.Order.Hom.Set
import TauCeti.Order.Hom.Basic
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Algebra.ContinuousMonoidHom.Basic
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.Algebra.Group.Prod
import TauCeti.Data.Fin.Tuple.Basic
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd

/-!
# Examples: non-Borel isomorphism relations

The coded graphs, the coded linear orders and the coded trees are Borel complete, so their
isomorphism relations are not Borel. The empty class has the empty, Borel, isomorphism relation,
consistently with its not being Borel complete. At depth `0`, the codes of `ω` and of `ω · 2`
witness the failure of uniform back-and-forth separation.
-/

public section

open FirstOrder FirstOrder.Language TauCeti RelationalConfiguration Set

-- Isomorphism of coded graphs is not Borel.
example : ¬ MeasurableSet {p : graphClass × graphClass | classIso graphClass p.1 p.2} :=
  not_measurableSet_classIso_of_borelComplete borelComplete_graphClass

-- Isomorphism of coded linear orders is not Borel.
example : ¬ MeasurableSet {p : linearOrderClass (V := ℕ) × linearOrderClass (V := ℕ) |
    classIso linearOrderClass p.1 p.2} :=
  not_measurableSet_classIso_of_borelComplete borelComplete_linearOrderClass

-- Isomorphism of coded trees is not Borel.
example : ¬ MeasurableSet {p : treeClass (V := ℕ) × treeClass (V := ℕ) |
    classIso treeClass p.1 p.2} :=
  not_measurableSet_classIso_of_borelComplete borelComplete_treeClass

-- The empty class has a Borel isomorphism relation and is not Borel complete.
example : MeasurableSet {p : (∅ : Set (RelationalConfiguration Language.order ℕ)) ×
      (∅ : Set (RelationalConfiguration Language.order ℕ)) | classIso ∅ p.1 p.2} ∧
    ¬ BorelComplete (∅ : Set (RelationalConfiguration Language.order ℕ)) :=
  ⟨Set.Subsingleton.measurableSet fun p ↦ p.1.property.elim, not_borelComplete_empty⟩

-- At depth `0`, two non-isomorphic coded linear orders are back-and-forth equivalent.
example : ∃ c ∈ linearOrderClass (V := ℕ), ∃ d ∈ linearOrderClass (V := ℕ),
    ¬ isoSetoid Language.order ℕ c d ∧ bfEquivSetoid Language.order ℕ (0 : Ordinal.{0}) c d :=
  exists_mem_linearOrderClass_not_isoSetoid_bfEquivSetoid (Ordinal.omega_pos 1)
