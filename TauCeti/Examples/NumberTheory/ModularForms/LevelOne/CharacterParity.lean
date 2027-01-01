/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.NumberTheory.ModularForms.DedekindEta.Power
import TauCeti.NumberTheory.ModularForms.LevelOne.CharacterParity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import TauCeti.NumberTheory.Modular.Abelianization
import TauCeti.NumberTheory.Modular.Amalgam
import TauCeti.Analysis.Complex.Fuchsian.LevelOne.Triangle.Group
import TauCeti.Analysis.Complex.Fuchsian.TriangleOrder.Group
import TauCeti.Analysis.Complex.Fuchsian.Polygon.Poincare
import TauCeti.Analysis.Complex.Fuchsian.FundamentalPolygon
import TauCeti.Analysis.Complex.Fuchsian.Polygon.LocallyFinite
import TauCeti.Analysis.Complex.Fuchsian.TriangleOrder.Signature
import TauCeti.Analysis.Complex.Fuchsian.Cusp.VertexCycle
import TauCeti.Analysis.Complex.Fuchsian.Compactification.Polygon
import TauCeti.Analysis.Complex.Fuchsian.Elliptic.Polygon
import TauCeti.Analysis.Complex.Fuchsian.TriangleOrder.Polygon
import TauCeti.Analysis.Complex.UpperHalfPlane.Polygon.Convex.Triangle.Basic
import TauCeti.Analysis.Complex.UpperHalfPlane.Polygon.Convex.IdealVertex.Reflection
import TauCeti.Analysis.Complex.UpperHalfPlane.Isometry
import TauCeti.Analysis.Complex.UpperHalfPlane.Polygon.Convex.Truncation
import TauCeti.Analysis.Complex.UpperHalfPlane.Polygon.SidePairing.Vertex.Stabilizer
import TauCeti.Analysis.Complex.UpperHalfPlane.Polygon.SidePairing.CycleOrder
import TauCeti.Analysis.Complex.UpperHalfPlane.Polygon.SidePairing.ParabolicCycle
import TauCeti.Analysis.Complex.UpperHalfPlane.Polygon.SidePairing.Ideal
import TauCeti.Analysis.Complex.UpperHalfPlane.Polygon.SidePairing.Tessellation
import TauCeti.Analysis.Complex.UpperHalfPlane.Polygon.SidePairing.Vertex.Sector
import TauCeti.Analysis.Complex.UpperHalfPlane.Polygon.SidePairing.Geometry
import TauCeti.Analysis.Complex.UpperHalfPlane.Polygon.Convex.Sides
import TauCeti.Analysis.Complex.UpperHalfPlane.Triangle.Convex
import TauCeti.Geometry.Euclidean.Angle.Oriented.Basic
import TauCeti.NumberTheory.Modular.Relations
import TauCeti.NumberTheory.ModularForms.Basic
import TauCeti.Analysis.Complex.Fuchsian.Compactification.Compactness
import TauCeti.Analysis.Complex.Fuchsian.LevelOne.Basic
import TauCeti.NumberTheory.Modular.Stabilizer
import TauCeti.NumberTheory.Modular.Orbits
import TauCeti.NumberTheory.ModularForms.ProperlyDiscontinuous
import TauCeti.Analysis.Complex.Fuchsian.Cusp.Quotient
import TauCeti.Analysis.Complex.UpperHalfPlane.Measure
import TauCeti.MeasureTheory.Group.ProperlyDiscontinuous
import TauCeti.Analysis.Complex.RootsOfUnity.Descent
import TauCeti.Analysis.Complex.UpperHalfPlane.Elliptic
import TauCeti.Analysis.Complex.UpperHalfPlane.Rotation
import TauCeti.Topology.MetricSpace.ProperlyDiscontinuous
import TauCeti.Analysis.Complex.Fuchsian.ProperAction
import TauCeti.Topology.Algebra.Matrix.ProjectiveSpecialLinearGroup
import TauCeti.Analysis.Complex.UpperHalfPlane.PSL.Manifold
import TauCeti.Analysis.Complex.UnitDisc.Basic
import TauCeti.RingTheory.RootsOfUnity.PowFiber
import TauCeti.Analysis.Complex.UpperHalfPlane.Topology
import TauCeti.Analysis.Normed.Field.AtInfinity
import TauCeti.MeasureTheory.Group.FundamentalDomain
import TauCeti.Analysis.Analytic.Order
import TauCeti.Topology.Algebra.Module.LocalFactorization
import TauCeti.Geometry.Manifold.Algebra.SMul.Basic
import TauCeti.Geometry.Manifold.ContMDiff.RestrictScalars
import TauCeti.Geometry.Manifold.ModelWithCorners.RestrictScalars.Chart
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Topology.Algebra.ConstMulAction
import TauCeti.Analysis.Complex.UpperHalfPlane.MoebiusAction
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
import TauCeti.Analysis.SpecialFunctions.Trigonometric.Angle
import TauCeti.Analysis.SpecialFunctions.Hyperbolic
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Basic
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Lift
import TauCeti.Topology.Algebra.Group.Subgroup
import TauCeti.Topology.Algebra.Group.Basic
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.Analysis.SpecialFunctions.Exp.Periodic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Map
import TauCeti.Algebra.Field.LinearFractional
import TauCeti.Topology.Algebra.GroupAction.Quotient
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Homeomorph.Quotient
import TauCeti.Topology.Homeomorph.SetCongr
import TauCeti.Topology.Algebra.ContinuousMonoidHom.Basic
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.Data.Setoid.Basic
import TauCeti.Algebra.Group.Prod
import TauCeti.Algebra.Group.Subgroup.Map
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd

/-!
# Checks for the weight parity of a character of `SL(2, ℤ)`

* `η^{2k}` transforms in weight `k` with the character `(ε²)ᵏ`, where `ε` is the eta multiplier,
  and it vanishes nowhere. So the parity criterion gives `((ε²)ᵏ(T))⁶ = (-1)ᵏ`; for `k = 1` this
  is `(e^{π i / 6})⁶ = -1`.
* For the trivial character the criterion reads `1 = (-1)ᵏ`: a function of odd weight on which
  `-1` acts trivially vanishes.
-/

public section

open ModularGroup TauCeti.ModularForm
open scoped MatrixGroups ModularForm UpperHalfPlane

namespace TauCeti.Examples.CharacterParity

/-- The character `(ε²)ᵏ` of `η^{2k}` satisfies `((ε²)ᵏ(T))⁶ = (-1)ᵏ`. -/
example (k : ℤ) : ((etaMultiplierSqHom ^ k) T : ℂ) ^ 6 = (-1) ^ k := by
  refine apply_T_pow_six_eq_neg_one_zpow (f := fun τ : ℍ ↦ η τ ^ (2 * k)) ?_ fun h ↦ ?_
  · rw [eta_zpow_two_mul_slash, pow_apply, Units.val_zpow_eq_zpow_val, coe_etaMultiplierSqHom,
      zpow_mul]
    norm_cast
  · exact zpow_ne_zero _ (_root_.ModularForm.eta_ne_zero UpperHalfPlane.I.im_pos)
      (congrFun h UpperHalfPlane.I)

/-- In weight `1`, the criterion for the character `ε²` of `η²` is `(e^{π i / 6})⁶ = -1`. -/
example : (Complex.exp (Real.pi * Complex.I / 6)) ^ 6 = -1 := by
  have h := apply_T_pow_six_eq_neg_one_zpow (k := 1) (χ := etaMultiplierSqHom)
    (f := fun τ : ℍ ↦ η τ ^ (2 * (1 : ℤ))) (by simp)
    fun h ↦ zpow_ne_zero _ (_root_.ModularForm.eta_ne_zero UpperHalfPlane.I.im_pos)
      (congrFun h UpperHalfPlane.I)
  rwa [coe_etaMultiplierSqHom, etaMultiplier_T_sq, zpow_one] at h

/-- For the trivial character, an odd weight forces `f = 0`. -/
example {k : ℤ} (hk : Odd k) {f : ℍ → ℂ} (h : f ∣[k] (-1 : SL(2, ℤ)) = f) : f = 0 :=
  eq_zero_of_apply_T_pow_six_ne (χ := 1) (by simpa using h) (by norm_num [hk.neg_one_zpow])

end TauCeti.Examples.CharacterParity
