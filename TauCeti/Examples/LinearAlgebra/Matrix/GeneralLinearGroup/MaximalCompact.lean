/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.MaximalCompact
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unitary
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.UpperTriangular.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Algebra.Star.Unitary
import TauCeti.Analysis.Matrix.Compact
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.InvariantMatrices
import TauCeti.Analysis.RCLike.Units
import TauCeti.Analysis.Matrix.Polar
import TauCeti.Analysis.Matrix.Rpow
import TauCeti.Analysis.Matrix.Spectrum
import TauCeti.RepresentationTheory.Compact.UnitaryModel
import TauCeti.Analysis.InnerProductSpace.Positive.Definite
import TauCeti.RepresentationTheory.Compact.Unitarizable
import TauCeti.MeasureTheory.Integral.ContinuousMap
import TauCeti.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import TauCeti.Analysis.Matrix.EuclideanLin
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.Analysis.Normed.Module.Ball.Action
import TauCeti.RepresentationTheory.Continuous.Conjugate
import TauCeti.Analysis.InnerProductSpace.ConjOperator
import TauCeti.Analysis.InnerProductSpace.Isometry
import TauCeti.RepresentationTheory.Continuous.TensorProduct
import TauCeti.Analysis.InnerProductSpace.TensorProduct.Basic
import TauCeti.Analysis.InnerProductSpace.SesquilinearForm
import TauCeti.MeasureTheory.Measure.Haar.Unique
import TauCeti.MeasureTheory.Group.Measure
import TauCeti.Topology.Algebra.Module.Trace
import TauCeti.Topology.Algebra.UnitaryGroup
import TauCeti.Topology.Algebra.Star.Unitary
import TauCeti.Analysis.Normed.Lp.PiLp.Basic
import TauCeti.RepresentationTheory.Dual
import TauCeti.Topology.Algebra.Group.Subgroup
import TauCeti.Topology.Algebra.Group.Basic
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unipotent.Basic
import TauCeti.Algebra.Star.PartialIsometry
import TauCeti.RepresentationTheory.Simple.Basic
import TauCeti.CategoryTheory.Skeletal
import TauCeti.RepresentationTheory.Rep.Subrepresentation
import TauCeti.RepresentationTheory.Subrepresentation.Eigenvector
import TauCeti.RepresentationTheory.Subrepresentation.Semisimple
import TauCeti.RepresentationTheory.Invariants
import TauCeti.RepresentationTheory.Irreducible
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Elementary
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.Algebra.BigOperators.Finset.Pairs
import TauCeti.RingTheory.PicardGroup.Contraction
import TauCeti.RingTheory.Nilpotent.Units
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.Topology.Algebra.ContinuousMonoidHom.Basic
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.GroupTheory.GroupAction.Closure
import TauCeti.Data.Matrix.Basis
import TauCeti.LinearAlgebra.LinearEquiv.Basic
import TauCeti.Algebra.Algebra.StrictPositivity
import TauCeti.Algebra.Group.Prod
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.LinearAlgebra.BilinearForm.Basic
import TauCeti.LinearAlgebra.QuadraticForm.Basic
import TauCeti.LinearAlgebra.Matrix.ConjTranspose
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd

/-!
# Compact subgroups meet the positive upper-triangular group trivially: checks

Checks for `Matrix.GeneralLinearGroup.inf_posUpperTriangularGroup_eq_bot_of_isCompact`.

* `n = 0`: the general linear group is trivial, so both subgroups are `⊥`.
* `n = 1`: `A N` is the group `ℝ_{>0}` of positive real scalars in `ℂˣ`, and the circle group
  `U(1)` meets it trivially.
* `n = 2`, `K = U(2)`: the unitary group meets `A N` trivially.
* Positivity is load-bearing: `diag(1, -1)` is unitary and upper triangular with real diagonal,
  but it is not the identity, so a compact subgroup can meet the group of all invertible upper
  triangular matrices nontrivially.

## Main declarations

* `TauCeti.CompactPosUpperTriangular.diagOneNegOne`: the invertible matrix `diag(1, -1)`.
* `TauCeti.CompactPosUpperTriangular.diagOneNegOne_mem_inf`: it is unitary and upper triangular.
* `TauCeti.CompactPosUpperTriangular.diagOneNegOne_ne_one`: it is not the identity.

## References

* A. W. Knapp, *Lie Groups Beyond an Introduction*, first edition, Birkhäuser (1996),
  Chapter VI, §4, Theorem 6.46 (the compact/triangular intersection in the Iwasawa decomposition).
-/

public noncomputable section

open Matrix Matrix.GeneralLinearGroup
open scoped ComplexOrder

namespace TauCeti.CompactPosUpperTriangular

/-- For `n = 0` every subgroup of the trivial group `GL (Fin 0) ℂ` meets `A N` trivially. -/
example (K : Subgroup (GL (Fin 0) ℂ)) : K ⊓ posUpperTriangularGroup (Fin 0) ℂ = ⊥ :=
  Subsingleton.elim _ _

/-- For `n = 1`, `A N` consists of the positive real scalars. -/
example (g : GL (Fin 1) ℂ) : g ∈ posUpperTriangularGroup (Fin 1) ℂ ↔ 0 < g 0 0 := by
  simp [PosUpperTriangularGroup.mem_iff, Matrix.IsUpperTriangular, Matrix.BlockTriangular,
    Fin.forall_fin_one]

/-- For `n = 1`, the circle group `U(1)` meets the positive real scalars trivially. -/
example : unitarySubgroup (GL (Fin 1) ℂ) ⊓ posUpperTriangularGroup (Fin 1) ℂ = ⊥ :=
  inf_posUpperTriangularGroup_eq_bot_of_isCompact isCompact_unitarySubgroup

/-- For `K = U(2)`, `K ∩ A N = {1}`. -/
example : unitarySubgroup (GL (Fin 2) ℂ) ⊓ posUpperTriangularGroup (Fin 2) ℂ = ⊥ :=
  inf_posUpperTriangularGroup_eq_bot_of_isCompact isCompact_unitarySubgroup

/-- The invertible diagonal matrix `diag(1, -1)`. -/
def diagOneNegOne : GL (Fin 2) ℂ := GeneralLinearGroup.diagonal ![1, -1]

/-- The matrix `diag(1, -1)` is unitary and upper triangular. -/
theorem diagOneNegOne_mem_inf :
    diagOneNegOne ∈ unitarySubgroup (GL (Fin 2) ℂ) ⊓ upperTriangularGroup (Fin 2) ℂ := by
  refine ⟨mem_unitarySubgroup_GL_iff_mem_unitaryGroup.mpr ?_, ?_⟩
  · rw [mem_unitaryGroup_iff, diagOneNegOne, GeneralLinearGroup.coe_diagonal_apply]
    ext i j
    fin_cases i <;> fin_cases j <;> simp
  · rw [diagOneNegOne, ← UpperTriangularGroup.coe_diagonalHom]
    exact (UpperTriangularGroup.diagonalHom _).property

/-- The matrix `diag(1, -1)` is not the identity, so positivity of the diagonal is needed. -/
theorem diagOneNegOne_ne_one : diagOneNegOne ≠ 1 := by
  intro h
  have h11 := congrArg (fun g : GL (Fin 2) ℂ ↦ (g : Matrix (Fin 2) (Fin 2) ℂ) 1 1) h
  norm_num [diagOneNegOne, GeneralLinearGroup.coe_diagonal_apply] at h11

end TauCeti.CompactPosUpperTriangular
