/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Algebra.Category.ModuleCat.FiniteProjective.BassK1.Transfer
public import Mathlib.RingTheory.Complex
import TauCeti.Algebra.Category.ModuleCat.FiniteProjective.Free.ScalarChange
import TauCeti.Algebra.Module.Opposite
import TauCeti.CategoryTheory.GrothendieckGroup.ProjectiveResolution
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Sum
import TauCeti.Algebra.Category.FGModuleCat.Zero
import TauCeti.Algebra.Homology.ShortComplex.Opposite
import TauCeti.CategoryTheory.Preadditive.Mono
import TauCeti.Algebra.Colimit.CommonStage
import TauCeti.LinearAlgebra.Matrix.UnitaryGroup.Block
import TauCeti.Algebra.Star.PartialIsometry
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.Algebra.Module.GradedModule.Quotient
import TauCeti.LinearAlgebra.TensorProduct.Balanced.Pi
import TauCeti.LinearAlgebra.Matrix.Idempotent.Basic
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.LinearAlgebra.Matrix.Triangular
import TauCeti.Algebra.BigOperators.Finset.Pairs
import TauCeti.Data.Matrix.Basis
import TauCeti.Data.List.ProdOfFn
import TauCeti.LinearAlgebra.TensorProduct.Decomposition
import TauCeti.LinearAlgebra.Matrix.ToLin
import TauCeti.LinearAlgebra.ExtendByZero
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.Data.Matrix.Block
import TauCeti.Data.Matrix.Mul
import TauCeti.LinearAlgebra.Submodule.Independent

/-!
# The transfer on `K₁` along `ℝ → ℂ`: examples

The transfer `K₁(ℂ) → K₁(ℝ)` is the field norm `z ↦ |z|²` on units, read through the
determinant isomorphisms `K₁(ℂ) ≅ ℂˣ` and `K₁(ℝ) ≅ ℝˣ` of fields. So the transfer of the class of
`i` is trivial and that of `1 + i` is the class of `2`: the transfer is not evaluation at the same
complex scalar, and it is not injective.
-/

public section

open Complex

namespace TauCeti

variable (hfin : letI := (RingHom.op (algebraMap ℝ ℂ)).toModule; Module.Finite ℝᵐᵒᵖ ℂᵐᵒᵖ)
  (hproj : letI := (RingHom.op (algebraMap ℝ ℂ)).toModule; Module.Projective ℝᵐᵒᵖ ℂᵐᵒᵖ)

/-- `ℂ` is finite and projective as a right `ℝ`-module, so the transfer along `ℝ → ℂ` is
defined. -/
example : (letI := (RingHom.op (algebraMap ℝ ℂ)).toModule; Module.Finite ℝᵐᵒᵖ ℂᵐᵒᵖ) ∧
    (letI := (RingHom.op (algebraMap ℝ ℂ)).toModule; Module.Projective ℝᵐᵒᵖ ℂᵐᵒᵖ) :=
  ⟨finite_op_algebraMap_iff.2 inferInstance, projective_op_algebraMap_iff.2 inferInstance⟩

/-- Over `ℂ / ℝ`, the transfer of the class of a unit `z` is the class of `|z|²`. -/
theorem algebraicK1Transfer_complex_ofUnits (z : ℂˣ) :
    (algebraMap ℝ ℂ).algebraicK1Transfer hfin hproj (AlgebraicK1.ofUnits ℂ z) =
      AlgebraicK1.ofUnits ℝ (Units.mk0 (normSq (z : ℂ)) (normSq_pos.2 z.ne_zero).ne') := by
  rw [RingHom.algebraicK1Transfer_ofUnits_of_field]
  congr
  ext
  simp [Algebra.norm_complex_apply]

/-- The transfer of the class of `i` is trivial. -/
example : (algebraMap ℝ ℂ).algebraicK1Transfer hfin hproj
    (AlgebraicK1.ofUnits ℂ (Units.mk0 I I_ne_zero)) = 1 := by
  rw [algebraicK1Transfer_complex_ofUnits, ← map_one (AlgebraicK1.ofUnits ℝ)]
  congr
  ext
  simp

/-- The transfer of the class of `1 + i` is the class of `2`. -/
example : (algebraMap ℝ ℂ).algebraicK1Transfer hfin hproj
    (AlgebraicK1.ofUnits ℂ (Units.mk0 (1 + I) (by simp [Complex.ext_iff]))) =
      AlgebraicK1.ofUnits ℝ (Units.mk0 2 two_ne_zero) := by
  rw [algebraicK1Transfer_complex_ofUnits]
  congr
  norm_num [normSq_apply]

end TauCeti
