/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.RepresentationTheory.ClassicalGroups.Weight.Charpoly
import TauCeti.RepresentationTheory.ClassicalGroups.Weight.Character
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.LaurentFunctions
import TauCeti.RepresentationTheory.MatrixCoefficients
import TauCeti.RepresentationTheory.ClassicalGroups.Torus
import TauCeti.RepresentationTheory.ClassicalGroups.Diagonal
import TauCeti.LinearAlgebra.PiTensorProduct.GeneralLinear
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Multilinear
import TauCeti.RepresentationTheory.Tensor.Pi.Basic
import TauCeti.Algebra.Group.Action.End
import TauCeti.Algebra.BigOperators.ZPow
import TauCeti.Algebra.GroupWithZero.Units.Basic
import TauCeti.LinearAlgebra.TensorPower.Basic
import TauCeti.LinearAlgebra.SymmetricPower.Basis
import TauCeti.LinearAlgebra.SymmetricPower.Lift
import TauCeti.LinearAlgebra.ExteriorPower.Basic
import TauCeti.LinearAlgebra.PiTensorProduct.Map
import TauCeti.LinearAlgebra.PiTensorProduct.Fin
import TauCeti.LinearAlgebra.Eigenspace.JointEigenvector.Basic
import TauCeti.LinearAlgebra.Eigenspace.JointEigenvector.Invariant
import TauCeti.RepresentationTheory.Character.Twist
import TauCeti.RepresentationTheory.Simple.Basic
import TauCeti.CategoryTheory.Skeletal
import TauCeti.RepresentationTheory.Rep.Subrepresentation
import TauCeti.RepresentationTheory.Subrepresentation.Eigenvector
import TauCeti.RepresentationTheory.Subrepresentation.Semisimple
import TauCeti.RepresentationTheory.Irreducible
import TauCeti.RepresentationTheory.AsAlgebraHom
import TauCeti.Algebra.MonoidAlgebra.MapDomain
import TauCeti.RepresentationTheory.FDRep.Basic
import TauCeti.Algebra.MonoidAlgebra.RightInvariant
import TauCeti.LinearAlgebra.Eigenspace.DiagonalBasis
import TauCeti.LinearAlgebra.Basis.Diagonal
import TauCeti.Order.Hom.PowersetCard
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.Data.List.Sort
import TauCeti.Data.List.GetD
import TauCeti.Data.List.Zip
import TauCeti.LinearAlgebra.Basis.Basic
import TauCeti.Data.Int.Cast.Basic

/-!
# Eigenvalues of representations of `GL 2 ℂ` at two elements

Checks of `TauCeti.IsRationalRep.charpoly_eq_finprod` and
`TauCeti.IsRationalRep.character_eq_finsum` at the shear `!![1, 1; 0, 1]`, which is not
diagonalizable, and at the swap `!![0, 1; 1, 0]`, whose eigenvalues are `1` and `-1`.
-/

open Matrix Polynomial

namespace TauCeti.Examples

/-- Both eigenvalues of the shear are `1`. It acts on `Sym² ℂ²` with characteristic polynomial
`(X - 1) ^ 3`, as the identity does, and its trace there is `3 = h₂(1, 1)`. -/
example :
    let g : GL (Fin 2) ℂ := GeneralLinearGroup.mkOfDetNeZero !![1, 1; 0, 1] (by simp)
    (symPowerRep ℂ 2 2 g).charpoly = (X - 1) ^ 3 ∧ (symPowerRep ℂ 2 2).character g = 3 := by
  intro g
  have hg : (g : Matrix (Fin 2) (Fin 2) ℂ).charpoly =
      ∏ i, (X - C (((1 : Fin 2 → ℂˣ) i : ℂˣ) : ℂ)) := by
    simp [g, GeneralLinearGroup.mkOfDetNeZero, charpoly_fin_two]
    ring
  have h := (isPolynomialRep_symPowerRep 2 2).isRationalRep
  have hdim : Module.finrank ℂ (SymmetricPower ℂ (Fin 2) (Fin 2 → ℂ)) = 3 := by
    rw [SymmetricPower.finrank_eq, Module.finrank_fin_fun, Nat.multichoose_two]
  constructor
  · rw [h.charpoly_eq_finprod g 1 hg, ← h.charpoly_eq_finprod 1 1 (by simp [charpoly_one]),
      map_one, LinearMap.charpoly_one, hdim]
  · rw [h.character_eq_finsum g 1 hg, ← h.character_eq_finsum 1 1 (by simp [charpoly_one]),
      Representation.char_one, hdim]
    norm_num

/-- The eigenvalues of the swap are `1` and `-1`. The weights evaluated at them sum to
`0 = (trace swap) ^ 2` on `ℂ² ⊗ ℂ²`, and to `-1 = det swap` on `Λ² ℂ²`. -/
example :
    ∑ᶠ l : Fin 2 → ℤ, (Module.finrank ℂ (weightSpace (tensorPowerRep ℂ 2 2) l) : ℂ) *
        ((∏ i, (![1, -1] : Fin 2 → ℂˣ) i ^ l i : ℂˣ) : ℂ) = 0 ∧
      ∑ᶠ l : Fin 2 → ℤ, (Module.finrank ℂ (weightSpace (extPowerRep ℂ 2 2) l) : ℂ) *
        ((∏ i, (![1, -1] : Fin 2 → ℂˣ) i ^ l i : ℂˣ) : ℂ) = -1 := by
  let g : GL (Fin 2) ℂ := GeneralLinearGroup.mkOfDetNeZero !![0, 1; 1, 0] (by simp)
  have hg : (g : Matrix (Fin 2) (Fin 2) ℂ).charpoly =
      ∏ i, (X - C (((![1, -1] : Fin 2 → ℂˣ) i : ℂˣ) : ℂ)) := by
    simp [g, GeneralLinearGroup.mkOfDetNeZero, charpoly_fin_two, Fin.prod_univ_two]
    ring
  constructor
  · rw [← (isPolynomialRep_tensorPowerRep 2 2).isRationalRep.character_eq_finsum g _ hg,
      char_tensorPowerRep]
    simp [g, GeneralLinearGroup.mkOfDetNeZero, trace_fin_two]
  · rw [← (isPolynomialRep_extPowerRep 2 2).isRationalRep.character_eq_finsum g _ hg,
      char_extPowerRep_self]
    simp [g, GeneralLinearGroup.mkOfDetNeZero]

end TauCeti.Examples
