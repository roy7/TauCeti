/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.NumberTheory.NumberField.Global.Adeles.BorelSpace
public import TauCeti.Topology.Algebra.Matrix.GeneralLinearGroup.Unique
import TauCeti.Topology.Algebra.RestrictedProduct.Away.Decomposition
import TauCeti.Topology.Algebra.RestrictedProduct.Finite
import TauCeti.Topology.Algebra.RestrictedProduct.ContinuousRng
import TauCeti.Topology.Algebra.RestrictedProduct.Sum
import TauCeti.Topology.MetricSpace.Polish.LocallyCompact
import TauCeti.Topology.Compactification.OnePoint.SecondCountable
import TauCeti.Topology.MetricSpace.Polish.OpenEmbedding
import TauCeti.NumberTheory.NumberField.Global.Adeles.Basic
import TauCeti.RingTheory.DedekindDomain.FiniteAdeleRing.LocallyCompact
import TauCeti.RingTheory.DedekindDomain.Countable
import TauCeti.RingTheory.Noetherian.Countable
import TauCeti.Topology.Algebra.RestrictedProduct.SecondCountable
import TauCeti.RingTheory.DedekindDomain.AdicValuation.ResidueField.Basic
import TauCeti.RingTheory.DedekindDomain.FiniteAdeleRing.Basic
import TauCeti.Topology.Algebra.RestrictedProduct.TopologicalSpace
import TauCeti.Topology.Algebra.Algebra.Subalgebra
import TauCeti.MeasureTheory.Constructions.BorelSpace.Basic
import TauCeti.Topology.Homeomorph.Pi
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units

/-!
# `GL₁` of the adeles and the ideles

For `n = 1`, the matrix-units topology and Borel structure of `GL₁(𝔸_F)` agree with those of the
ideles `𝔸_Fˣ`, through the entry of a `1 × 1` matrix.
-/

public section

namespace TauCeti.Examples

open NumberField

variable (F : Type*) [Field F] [NumberField F]

/-- `GL₁(𝔸_F)` and the ideles are isomorphic topological groups, through the matrix entry. -/
noncomputable example : GL (Fin 1) (AdeleRing (𝓞 F) F) ≃ₜ* IdeleGroup (𝓞 F) F :=
  Matrix.GeneralLinearGroup.uniqueContinuousMulEquiv _ _

/-- The same map is a measurable equivalence for the Borel structures of `GL₁(𝔸_F)` and of the
ideles. -/
noncomputable example : GL (Fin 1) (AdeleRing (𝓞 F) F) ≃ᵐ IdeleGroup (𝓞 F) F :=
  (Matrix.GeneralLinearGroup.uniqueContinuousMulEquiv _ _).toHomeomorph.toMeasurableEquiv

/-- The measurable equivalence reads off the matrix entry. -/
example (g : GL (Fin 1) (AdeleRing (𝓞 F) F)) :
    ((Matrix.GeneralLinearGroup.uniqueContinuousMulEquiv _ _).toHomeomorph.toMeasurableEquiv g :
        AdeleRing (𝓞 F) F) =
      (g : Matrix (Fin 1) (Fin 1) (AdeleRing (𝓞 F) F)) 0 0 := by
  simp [ContinuousMulEquiv.toHomeomorph_eq_ofClass]

end TauCeti.Examples
