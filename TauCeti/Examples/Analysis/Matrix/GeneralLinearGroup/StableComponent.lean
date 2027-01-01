/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Analysis.Matrix.GeneralLinearGroup.StableComponent.FiniteDimensional
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.Normed.Algebra.GelfandRadius
import Mathlib.CategoryTheory.Category.Init
import TauCeti.Analysis.Matrix.GeneralLinearGroup.Polar
import TauCeti.Analysis.CStarAlgebra.Unitary.Polar
import TauCeti.Analysis.Matrix.GeneralLinearGroup.Connected
import TauCeti.Topology.Algebra.Matrix.Realify
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Unitary
import TauCeti.Analysis.Matrix.GeneralLinearGroup.IdentityComponent
import TauCeti.Analysis.Normed.Algebra.Exponential.IdentityComponent
import TauCeti.Topology.Algebra.Matrix.GeneralLinearGroup.Scalar
import TauCeti.Topology.Algebra.Matrix.GeneralLinearGroup.Stable
import TauCeti.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Cartan
import TauCeti.Analysis.Normed.Algebra.Logarithm.Inverse
import TauCeti.Analysis.Normed.Algebra.Logarithm.Basic
import TauCeti.Analysis.CStarAlgebra.CStarMatrix
import TauCeti.LinearAlgebra.Matrix.StarProjection.Basic
import TauCeti.Topology.Algebra.UnitaryGroup
import TauCeti.Topology.Algebra.Star.Unitary
import TauCeti.Analysis.Normed.Ring.Units
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unitary
import TauCeti.Topology.Algebra.Group.Connected
import TauCeti.Topology.Algebra.IsOpenUnits
import TauCeti.LinearAlgebra.SymplecticGroup
import TauCeti.LinearAlgebra.Matrix.OrthogonalGroup.Basic
import TauCeti.LinearAlgebra.Matrix.IdealEntries
import TauCeti.Algebra.Colimit.CommonStage
import TauCeti.Algebra.Star.PartialIsometry
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.Data.Matrix.Composition
import TauCeti.Topology.ConnectedComponents
import TauCeti.Topology.PathComponent
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Algebra.Algebra.StrictPositivity
import TauCeti.LinearAlgebra.Matrix.Trace.Basic
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.Data.Matrix.Block
import TauCeti.LinearAlgebra.Matrix.ConjTranspose

/-!
# Checks for the stable component group of finite-dimensional C⋆-algebras

For a finite-dimensional C⋆-algebra `A` every unitary is joined to `1`, so `K₁(A) = 0`; here for
`ℂ³` and for `M₂(ℂ)`.
-/

public section

-- `CStarMatrix (Fin 2) (Fin 2) ℂ` is a C⋆-algebra for the order on `ℂ`.
open scoped ComplexOrder

namespace TauCeti.StableComponentExample

/-- The stable component group of the finite-dimensional C⋆-algebra `ℂ³` is trivial. -/
example : Subsingleton (StableComponentGroup (Fin 3 → ℂ)) :=
  inferInstance

/-- The stable component group of the finite-dimensional C⋆-algebra `M₂(ℂ)` is trivial. -/
example : Subsingleton (StableComponentGroup (CStarMatrix (Fin 2) (Fin 2) ℂ)) :=
  inferInstance

end TauCeti.StableComponentExample
