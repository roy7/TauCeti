/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.NumberTheory.ModularForms.LevelOne.Discriminant.Eigenform
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Category.Init
import TauCeti.NumberTheory.ModularForms.TrivialNebentypus
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Composite
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Prime.Power
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.EigenFromPrimes
import TauCeti.NumberTheory.ModularForms.Newforms.RingEigenvalue
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Degeneracy
import TauCeti.NumberTheory.ModularForms.HeckeSlash.LevelSupported
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Eigenvector
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Prime.Recurrence
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Scalar
import TauCeti.Data.Nat.Factorization.PrimePowerProd.DivisorTable
import TauCeti.NumberTheory.HeckeRing.GL2.Gamma0.Diagonal.ScalarMul
import TauCeti.NumberTheory.ModularForms.Parity
import TauCeti.NumberTheory.ModularForms.Petersson.Trace
import TauCeti.NumberTheory.ModularForms.WithCenter
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Prime.Basic
import TauCeti.NumberTheory.HeckeRing.GL2.Gamma0.Diagonal.PrimeCosets
import TauCeti.NumberTheory.HeckeRing.GL2.Gamma0.AtkinLehner
import TauCeti.NumberTheory.HeckeRing.GLn.TransposeAntiInvolution
import TauCeti.NumberTheory.HeckeRing.LinearExtension
import TauCeti.NumberTheory.HeckeRing.Multiplicity.Equiv
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Composition
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Composition
import TauCeti.NumberTheory.HeckeRing.Multiplicity.Handedness
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Cusps
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.Holomorphic
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.One
import TauCeti.NumberTheory.HeckeRing.GL2.Gamma0.UpperUnit
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Recurrence
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Diagonal.QExpansion
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Diagonal.Basic
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Prime
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.DoubleCoset
import TauCeti.NumberTheory.HeckeRing.GL2.Gamma0.DoubleCoset
import TauCeti.NumberTheory.HeckeRing.Normalizer
import TauCeti.GroupTheory.DoubleCoset.Normalizer
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Cusps
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Form
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Invariance
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Holomorphic
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Independence
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Reindex
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.Cusps
import TauCeti.NumberTheory.ModularForms.Cusps.Rat.Slash
import TauCeti.NumberTheory.ModularForms.BoundedAtCusp
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.Invariance
import TauCeti.NumberTheory.HeckeRing.GL2.Gamma0.UpperTriFactorization
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.QExpansion
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.Holomorphic
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.Infty
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.Periodic
import TauCeti.NumberTheory.HeckeRing.Multiplicity.Support
import TauCeti.NumberTheory.HeckeRing.Multiplicity.Unit
import TauCeti.GroupTheory.DoubleCoset.RightCoset
import TauCeti.NumberTheory.ModularForms.Cusps.Rat.Basic
import TauCeti.NumberTheory.ModularForms.CongruenceSubgroups.Units
import TauCeti.NumberTheory.ModularForms.Cusps.Basic
import TauCeti.NumberTheory.Modular
import TauCeti.Analysis.Complex.UpperHalfPlane.Measure
import TauCeti.NumberTheory.ModularForms.LevelOne.QExpansion
import TauCeti.Analysis.Complex.UpperHalfPlane.ProperAction
import TauCeti.Topology.Algebra.Matrix.ProjectiveSpecialLinearGroup
import TauCeti.Analysis.Complex.UpperHalfPlane.PSL.Manifold
import TauCeti.Analysis.Complex.UpperHalfPlane.Growth
import TauCeti.RingTheory.LaurentSeries.BoundedDenominators
import TauCeti.Analysis.Complex.Periodic.Basic
import TauCeti.Analysis.Meromorphic.Order
import TauCeti.Analysis.Complex.UnitDisc.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.DoubleCoset
import TauCeti.Order.Filter.ZeroAndBoundedAtFilter
import TauCeti.Data.Nat.Factorization.GcdSplit
import TauCeti.Analysis.Complex.UpperHalfPlane.Topology
import TauCeti.Analysis.Normed.Field.AtInfinity
import TauCeti.MeasureTheory.Group.FundamentalDomain
import TauCeti.RingTheory.HahnSeries.Twist
import TauCeti.RingTheory.HahnSeries.EmbDomain
import TauCeti.RingTheory.LaurentSeries.Convergence
import TauCeti.RingTheory.HahnSeries.EventualCoeff
import TauCeti.RingTheory.HahnSeries.PowerSeries
import TauCeti.RingTheory.PowerSeries.Derivative
import TauCeti.Analysis.Analytic.ExtractZeros
import TauCeti.Analysis.Analytic.Order
import TauCeti.Topology.Algebra.Module.LocalFactorization
import TauCeti.Analysis.Calculus.DSlope.Basic
import TauCeti.Geometry.Manifold.Algebra.SMul.Basic
import TauCeti.Geometry.Manifold.ContMDiff.RestrictScalars
import TauCeti.Geometry.Manifold.ModelWithCorners.RestrictScalars.Chart
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Analysis.Complex.UpperHalfPlane.MoebiusAction
import TauCeti.Topology.Algebra.InfiniteSum.NatInt
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
import TauCeti.RingTheory.Valuation.Discrete.Basic
import TauCeti.Analysis.Normed.Ring.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unitary
import TauCeti.GroupTheory.DoubleCoset.Inv
import TauCeti.GroupTheory.DoubleCoset.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Transpose
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Basic
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Lift
import TauCeti.Topology.Algebra.Group.Subgroup
import TauCeti.Topology.Algebra.Group.Basic
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.LinearAlgebra.Matrix.Triangular
import TauCeti.Algebra.BigOperators.Finset.Pairs
import TauCeti.Data.Rat.NumDenDvd
import TauCeti.Topology.Algebra.ContinuousMonoidHom.Basic
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.Data.Setoid.Basic
import TauCeti.Data.Nat.Factorization.Basic
import TauCeti.Algebra.Polynomial.BigOperators
import TauCeti.Algebra.BigOperators.Finset.Fiber.Basic
import TauCeti.Algebra.Group.Prod
import TauCeti.Algebra.Algebra.Equiv
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.LinearAlgebra.Matrix.Adjugate.Basic
import TauCeti.LinearAlgebra.Matrix.Module
import TauCeti.LinearAlgebra.Matrix.ConjTranspose
import TauCeti.Data.Matrix.Basic
import TauCeti.Data.ZMod.FinEquiv
import TauCeti.Algebra.Group.Subgroup.Map
import TauCeti.Data.ZMod.Units
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Checks for the normalization of the Hecke eigenvalues of `Δ`

The first coefficients of `Δ` are `(τ(1), τ(2), τ(3), τ(4), τ(6)) = (1, -24, 252, -1472, -6048)`.
They fix the arithmetic normalization of the Hecke eigenvalues: the prime-power recurrence, with
the power `p ^ (k - 1)` of weight `12`, gives `τ(4) = τ(2)² - 2¹¹ = 576 - 2048`, and coprime
multiplicativity gives `τ(6) = τ(2) τ(3) = -24 · 252`
(`TauCeti.ModularForm.discriminant_qExpansion_coeff_four` and `_six`).
-/

open UpperHalfPlane ModularForm TauCeti.ModularForm

namespace TauCeti.Examples.DiscriminantEigenform

/-- `(τ(1), τ(2), τ(3), τ(4), τ(6)) = (1, -24, 252, -1472, -6048)`. -/
example : (qExpansion 1 discriminant).coeff 1 = 1 ∧ (qExpansion 1 discriminant).coeff 2 = -24 ∧
    (qExpansion 1 discriminant).coeff 3 = 252 ∧ (qExpansion 1 discriminant).coeff 4 = -1472 ∧
    (qExpansion 1 discriminant).coeff 6 = -6048 :=
  ⟨discriminant_qExpansion_coeff_one, discriminant_qExpansion_coeff_two,
    discriminant_qExpansion_coeff_three, discriminant_qExpansion_coeff_four,
    discriminant_qExpansion_coeff_six⟩

end TauCeti.Examples.DiscriminantEigenform
