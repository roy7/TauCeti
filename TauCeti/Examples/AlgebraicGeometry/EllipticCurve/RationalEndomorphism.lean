/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Algebra.QuadraticAlgebra.Basic
public import TauCeti.Algebra.Ring.Semireal
public import TauCeti.AlgebraicGeometry.EllipticCurve.CurveX3SubX
public import TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.Hom.ComplexMultiplication
public import TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.Hom.Differential.Scalar
public import TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.Hom.RationalEndomorphism
public import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.Algebra
import TauCeti.NumberTheory.Zsqrtd.Basic
import TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.FormalSeries.Neg
import TauCeti.RingTheory.FormalGroup.NSMul.BaseChange
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.FunctionField.LaurentExpansion.Differential
import TauCeti.AlgebraicGeometry.EllipticCurve.FormalGroup.InvariantDifferential
import TauCeti.AlgebraicGeometry.EllipticCurve.FormalGroup.Add.Fin2
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.FunctionField.Divisor.InvariantDifferential
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.FunctionField.GenericPoint.Reduction
import TauCeti.RingTheory.ClassGroup.ExtendedRelNorm
import TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.IntermediateRing.PointIdeal
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.FunctionField.PowerTower
import TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.MulByInt.Hom
import TauCeti.AlgebraicGeometry.EllipticCurve.FormalGroup.Add.Unit
import TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.InfinityPlace.Basic
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.FunctionField.AdjoinTower
import TauCeti.FieldTheory.IntermediateField.ExtendRight
import TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.MapsInfinity
import TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.GenericPoint
import TauCeti.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.ZSMul
import TauCeti.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Universal
import TauCeti.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Cusp
import TauCeti.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Invariant
import TauCeti.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.NormEDS
import TauCeti.NumberTheory.EllipticDivisibilitySequence.Complement
import TauCeti.NumberTheory.EllipticDivisibilitySequence.Invariant.NormEDS
import TauCeti.NumberTheory.EllipticDivisibilitySequence.Universal
import TauCeti.NumberTheory.EllipticDivisibilitySequence.Six
import TauCeti.AlgebraicGeometry.EllipticCurve.NormalForms
import TauCeti.RingTheory.MvPowerSeries.NonZeroDivisors
import TauCeti.FieldTheory.FunctionField.Differential.LocalOrder
import TauCeti.FieldTheory.FunctionField.Place.Extension.Equiv
import TauCeti.FieldTheory.FunctionField.Place.Extension.IntegralBasis.AlmostEverywhere
import TauCeti.FieldTheory.FunctionField.Different.Complementary
import TauCeti.FieldTheory.FunctionField.Place.Extension.Existence
import TauCeti.FieldTheory.FunctionField.AffineModel.Extension
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.FunctionField.Genus
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.FunctionField.InfinityPlace.Unique
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.FunctionField.Norm
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.FunctionField.Separable
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.FunctionField.GeneratedByY
import TauCeti.FieldTheory.FunctionField.SeparablyGenerated
import TauCeti.FieldTheory.Separable.TranscendenceDegreeOne
import TauCeti.FieldTheory.Separable.FixedField
import TauCeti.FieldTheory.RatFunc.PowerTower
import TauCeti.FieldTheory.FunctionField.Consequences.PointSeparation
import TauCeti.FieldTheory.FunctionField.Consequences.WeierstrassGaps
import TauCeti.FieldTheory.FunctionField.Consequences.HighDegree
import TauCeti.FieldTheory.FunctionField.Differential.Dimension
import TauCeti.FieldTheory.FunctionField.Repartition.IndexOfSpecialty
import TauCeti.FieldTheory.FunctionField.Repartition.Cokernel
import TauCeti.FieldTheory.FunctionField.Repartition.Quotient
import TauCeti.FieldTheory.FunctionField.RiemannRoch.RatFunc
import TauCeti.FieldTheory.FunctionField.Divisor.RatFunc
import TauCeti.FieldTheory.FunctionField.Place.RatFunc.Residue
import TauCeti.FieldTheory.FunctionField.RiemannRoch.AffineClassNumber
import TauCeti.FieldTheory.FunctionField.AffineModel.Prime
import TauCeti.FieldTheory.FunctionField.Place.BoundedDegree
import TauCeti.FieldTheory.FunctionField.Place.Extension.Degree
import TauCeti.FieldTheory.FunctionField.RiemannRoch.DegreeZero
import TauCeti.AlgebraicGeometry.WeilDivisor.PicZeroQuotient
import TauCeti.FieldTheory.FunctionField.RiemannRoch.Principal
import TauCeti.FieldTheory.FunctionField.Place.Zeros
import TauCeti.AlgebraicGeometry.WeilDivisor.Degree.Order
import TauCeti.AlgebraicGeometry.WeilDivisor.Order
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.Point.VariableChange
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.CoordinateRingMap
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.Formula.TwoTorsion
import TauCeti.FieldTheory.FunctionField.Place.Existence
import TauCeti.FieldTheory.FunctionField.Place.Approximation
import TauCeti.FieldTheory.FunctionField.Place.Degree
import TauCeti.FieldTheory.IntermediateField.Adjoin.Inv
import TauCeti.FieldTheory.FunctionField.Place.OfValuationSubring
import TauCeti.Algebra.Polynomial.CommonXPower
import TauCeti.RingTheory.Valuation.Polynomial.LocalSubring
import TauCeti.Algebra.GroupWithZero.Hom
import TauCeti.NumberTheory.FrobeniusNumber
import TauCeti.FieldTheory.FunctionField.Place.RatFunc.Order
import TauCeti.LinearAlgebra.Dimension.Tower
import TauCeti.RingTheory.Valuation.IsTrivialOn
import TauCeti.RingTheory.Polynomial.HeightOneSpectrum
import TauCeti.RingTheory.Trace.Dual
import TauCeti.RingTheory.Valuation.Approximation
import TauCeti.RingTheory.DedekindDomain.AdicValuation.Basic
import TauCeti.RingTheory.HahnSeries.Twist
import TauCeti.RingTheory.LaurentSeries.Derivative
import TauCeti.RingTheory.LaurentSeries.HasseDeriv
import TauCeti.RingTheory.HahnSeries.EmbDomain
import TauCeti.RingTheory.LaurentSeries.Convergence
import TauCeti.RingTheory.HahnSeries.EventualCoeff
import TauCeti.RingTheory.HahnSeries.PowerSeries
import TauCeti.RingTheory.PowerSeries.Derivative
import TauCeti.FieldTheory.FunctionField.ConstantField
import TauCeti.FieldTheory.Separable.Regular
import TauCeti.FieldTheory.Separable.GeometricallyReduced
import TauCeti.RingTheory.MvPowerSeries.Derivative
import TauCeti.RingTheory.Valuation.LinearIndependent
import TauCeti.RingTheory.Valuation.Ramification.Group
import TauCeti.RingTheory.DedekindDomain.Different.Basic
import TauCeti.RingTheory.Valuation.AbsoluteValue
import TauCeti.RingTheory.Valuation.Discrete.Basic
import TauCeti.RingTheory.Valuation.Polynomial.Basic
import TauCeti.RingTheory.IntegralClosure.IntegrallyClosed
import TauCeti.FieldTheory.AlgebraicClosure
import TauCeti.FieldTheory.Minpoly.IsIntegrallyClosedIn
import TauCeti.RingTheory.AlgebraicIndependent.TranscendenceBasis
import TauCeti.Algebra.Group.FreeAbelianCharacter
import TauCeti.RingTheory.Kaehler.FormallyEtale
import TauCeti.RingTheory.Kaehler.Polynomial
import TauCeti.FieldTheory.IntermediateField.Adjoin.Transcendental
import TauCeti.FieldTheory.IntermediateField.LinearDisjoint
import TauCeti.LinearAlgebra.LinearIndependent.Algebra
import TauCeti.RingTheory.AlgebraTower
import TauCeti.RingTheory.Algebraic.LinearIndependent
import TauCeti.FieldTheory.IntermediateField.FieldRange
import TauCeti.FieldTheory.SeparableDegree
import TauCeti.RingTheory.Kaehler.BaseChange
import TauCeti.RingTheory.TensorProduct.IsDomain
import TauCeti.RingTheory.Localization.Away.Basic
import TauCeti.RingTheory.Kaehler.Separable
import TauCeti.RingTheory.Polynomial.Resultant.AdjoinRoot
import TauCeti.RingTheory.Polynomial.Resultant.Basic
import TauCeti.RingTheory.FiniteType.PointSeparation
import TauCeti.Algebra.Module.Torsion.Map
import TauCeti.Data.Rat.NumDenDvd
import TauCeti.RingTheory.MvPowerSeries.Order
import TauCeti.RingTheory.MvPowerSeries.Substitution
import TauCeti.RingTheory.MvPowerSeries.Basic
import TauCeti.RingTheory.Polynomial.DegreeLT
import TauCeti.RingTheory.MvPowerSeries.Inverse
import TauCeti.LinearAlgebra.Dual.Transfer
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Algebra.Polynomial.LinearFactor.Basic
import TauCeti.Algebra.Algebra.Equiv
import TauCeti.Algebra.Algebra.Hom
import TauCeti.Algebra.GroupWithZero.Basic
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Examples of differential scalars of endomorphisms

Checks on differential scalars of endomorphisms:

* For any elliptic curve over `ℚ`, the differential scalars of `0`, `1` and `-2` are the
  expected integers, and `-2` has degree `4`.

For the curve `y² = x³ - x`:

* Over `ℚ(i)`, the Gaussian endomorphism has differential scalar `i`, so it is not
  multiplication by an integer.
* The Gaussian endomorphism over `ℚ(i)` is not the base change of an endomorphism over `ℚ`.
* The curve `y² = x³ - x` has geometric complex multiplication, but every endomorphism defined
  over `ℚ` is an integer.
-/

public section

namespace TauCeti.Examples.RationalEndomorphism

section Examples

open TauCeti.CurveX3SubX TauCeti.Isogeny
open TauCeti.Isogeny.Hom

variable (W : WeierstrassCurve.Affine ℚ) [W.IsElliptic]

example : (0 : Hom W W).differentialScalar = 0 := by simp

example : (1 : Hom W W).differentialScalar = 1 := by simp

example : ((-2 : ℤ) : Hom W W).differentialScalar = -2 := by
  rw [W.differentialScalar_intCast]
  norm_num

example : ((-2 : ℤ) : Hom W W).degree = 4 := by
  rw [W.degree_intCast]
  norm_num

/-- The Gaussian quadratic algebra `ℚ(i) = QuadraticAlgebra ℚ (-1) 0`. -/
abbrev QI := QuadraticAlgebra ℚ (-1) 0

/-- Over `ℚ(i)`, the Gaussian endomorphism of `y² = x³ - x` has differential scalar `i`. -/
example :
    ((CurveX3SubX.curve QI).toAffine.gaussianIntCMAction (by simp)
        (QuadraticAlgebra.omega : QI)
        QuadraticAlgebra.omega_sq_eq_neg_one_neg_one_zero Zsqrtd.sqrtd :
      Hom (CurveX3SubX.curve QI).toAffine (CurveX3SubX.curve QI).toAffine).differentialScalar =
      (QuadraticAlgebra.omega : QI) :=
  (CurveX3SubX.curve QI).toAffine.differentialScalar_gaussianIntCMAction_sqrtd (by simp)
    QuadraticAlgebra.omega_sq_eq_neg_one_neg_one_zero

/-- Over `ℚ(i)`, the Gaussian endomorphism of `y² = x³ - x` is not multiplication by an
integer. -/
example :
    ((CurveX3SubX.curve QI).toAffine.gaussianIntCMAction (by simp)
        (QuadraticAlgebra.omega : QI)
        QuadraticAlgebra.omega_sq_eq_neg_one_neg_one_zero Zsqrtd.sqrtd :
      Hom (CurveX3SubX.curve QI).toAffine (CurveX3SubX.curve QI).toAffine) ∉
      Set.range (Int.cast :
        ℤ → Hom (CurveX3SubX.curve QI).toAffine (CurveX3SubX.curve QI).toAffine) := by
  rintro ⟨n, hn⟩
  have hscalar := congrArg (differentialScalar :
    Hom (CurveX3SubX.curve QI).toAffine (CurveX3SubX.curve QI).toAffine → QI) hn
  rw [(CurveX3SubX.curve QI).toAffine.differentialScalar_gaussianIntCMAction_sqrtd (by simp)
      QuadraticAlgebra.omega_sq_eq_neg_one_neg_one_zero,
    (CurveX3SubX.curve QI).toAffine.differentialScalar_intCast] at hscalar
  exact QuadraticAlgebra.omega_notMem_range_algebraMap (R := ℚ) (-1) 0
    ⟨(n : ℚ), by simpa using hscalar⟩

/-- The base change of `y² = x³ - x` to `ℚ(i)`. -/
abbrev curveQI := ((CurveX3SubX.curve ℚ).map (algebraMap ℚ QI)).toAffine

/-- The Gaussian endomorphism of `y² = x³ - x` over `ℚ(i)` is not the base change of an
endomorphism over `ℚ`. -/
example :
    ¬ ∃ f : Hom (CurveX3SubX.curve ℚ).toAffine (CurveX3SubX.curve ℚ).toAffine,
      f.map (algebraMap ℚ QI) =
        (curveQI.gaussianIntCMAction (by simp [curveQI]) (QuadraticAlgebra.omega : QI)
          QuadraticAlgebra.omega_sq_eq_neg_one_neg_one_zero Zsqrtd.sqrtd :
            Hom curveQI curveQI) := by
  rintro ⟨f, hf⟩
  have hscalar := congrArg (differentialScalar : Hom curveQI curveQI → QI) hf
  rw [differentialScalar_map,
    curveQI.differentialScalar_gaussianIntCMAction_sqrtd (by simp [curveQI])
      QuadraticAlgebra.omega_sq_eq_neg_one_neg_one_zero] at hscalar
  exact QuadraticAlgebra.omega_notMem_range_algebraMap (R := ℚ) (-1) 0
    ⟨f.differentialScalar, hscalar⟩

/-- `y² = x³ - x` has geometric complex multiplication, but every endomorphism defined over `ℚ`
is an integer. -/
example :
    (CurveX3SubX.curve ℚ).HasGeometricCM ∧
      Function.Bijective (Int.castRingHom (Hom (CurveX3SubX.curve ℚ).toAffine
        (CurveX3SubX.curve ℚ).toAffine)) := by
  constructor
  · exact (CurveX3SubX.curve ℚ).hasGeometricCM_of_a₆_eq_zero (CurveX3SubX.curve_a₆ ℚ)
  · exact WeierstrassCurve.intCastRingHom_bijective_of_isFormallyReal _

end Examples

end TauCeti.Examples.RationalEndomorphism

end
