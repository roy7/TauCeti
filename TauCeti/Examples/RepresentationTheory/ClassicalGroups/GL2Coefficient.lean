/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.RepresentationTheory.ClassicalGroups.GL2Coefficient
import TauCeti.RepresentationTheory.ClassicalGroups.Weight.SymmetricPower
import TauCeti.RepresentationTheory.ClassicalGroups.Weight.Dual
import TauCeti.RepresentationTheory.ClassicalGroups.Weight.Basis
import TauCeti.RepresentationTheory.MatrixCoefficients
import TauCeti.RepresentationTheory.ClassicalGroups.Weight.Tensor
import TauCeti.RepresentationTheory.ClassicalGroups.Torus
import TauCeti.RepresentationTheory.ClassicalGroups.Diagonal
import TauCeti.LinearAlgebra.PiTensorProduct.GeneralLinear
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Multilinear
import TauCeti.RepresentationTheory.Tensor.Pi.Basic
import TauCeti.Algebra.Group.Action.End
import TauCeti.Algebra.BigOperators.ZPow
import TauCeti.Algebra.GroupWithZero.Units.Basic
import TauCeti.LinearAlgebra.TensorPower.Basic
import TauCeti.LinearAlgebra.SymmetricPower.Lift
import TauCeti.LinearAlgebra.ExteriorPower.Basic
import TauCeti.LinearAlgebra.PiTensorProduct.Map
import TauCeti.LinearAlgebra.PiTensorProduct.Fin
import TauCeti.LinearAlgebra.Eigenspace.JointEigenvector.Basic
import TauCeti.LinearAlgebra.Eigenspace.JointEigenvector.Invariant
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
# The coefficient `Sym²(Std)` of `GL₂` and its contragredient

Checks of `TauCeti.RepresentationTheory.ClassicalGroups.GL2Coefficient` on
`V_(2,0) = Sym²(Std)`: it has dimension three and scalar weight two, its contragredient has
scalar weight minus two and has its highest weight `(0, -2)` as a weight, and a determinant
twist `V_(a+m,b+m)` changes the scalar weight by `2 m`.
-/

public section

open Matrix Module

namespace TauCeti.Examples

variable {k : Type} [Field k]

/-- `Sym²(Std)` has dimension three. -/
example : finrank k (GL2CoefficientSpace k 2 0) = 3 := by
  have h := finrank_gl2CoefficientRep (k := k) (a := 2) (b := 0) (by norm_num)
  omega

/-- A scalar matrix `z` acts on `Sym²(Std)` by `z ^ 2`. -/
example (z : kˣ) (x : GL2CoefficientSpace k 2 0) :
    gl2CoefficientRep k 2 0 (GeneralLinearGroup.scalar (Fin 2) z) x = ((z ^ 2 : kˣ) : k) • x := by
  simpa using gl2CoefficientRep_scalar (by norm_num) z x

/-- A scalar matrix `z` acts on the contragredient of `Sym²(Std)` by `z ^ (-2)`. -/
example (z : kˣ) (f : Dual k (GL2CoefficientSpace k 2 0)) :
    (gl2CoefficientRep k 2 0).dual (GeneralLinearGroup.scalar (Fin 2) z) f =
      ((z ^ (-2 : ℤ) : kˣ) : k) • f := by
  simpa using gl2CoefficientRep_dual_scalar (by norm_num) z f

/-- `(0, -2)`, the highest weight of the contragredient of `Sym²(Std)`, is a weight of it, over
an infinite field. -/
example [Infinite k] :
    weightSpace (gl2CoefficientRep k 2 0).dual ![0, -2] ≠ ⊥ := by
  simpa using weightSpace_dual_gl2CoefficientRep_highest_ne_bot (k := k) weightChar_injective
    (a := 2) (b := 0) (by norm_num)

/-- A determinant twist `V_(a+m,b+m)` changes the scalar weight by twice its exponent. -/
example {a b : ℤ} (hab : b ≤ a) (m : ℤ) (z : kˣ) (x : GL2CoefficientSpace k (a + m) (b + m)) :
    gl2CoefficientRep k (a + m) (b + m) (GeneralLinearGroup.scalar (Fin 2) z) x =
      ((z ^ (a + b + 2 * m) : kˣ) : k) • x := by
  rw [gl2CoefficientRep_scalar (by omega)]
  congr 3
  ring

end TauCeti.Examples
