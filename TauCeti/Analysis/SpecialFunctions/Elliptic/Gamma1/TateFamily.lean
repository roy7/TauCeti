/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.ModularCurve.MultiplicativeLevel.TateCurve
public import TauCeti.Analysis.SpecialFunctions.Elliptic.Gamma1.Moduli
public import TauCeti.Analysis.SpecialFunctions.Elliptic.TateUniformization
public import TauCeti.NumberTheory.ModularForms.QExpansion.CuspAlgebra
import TauCeti.AlgebraicGeometry.EllipticCurve.TateCurve.Coordinates.Expansion
import TauCeti.Analysis.SpecialFunctions.Elliptic.CuspAlgebra
import TauCeti.Analysis.Complex.Periodic.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.RingTheory.RootsOfUnity.Complex
import TauCeti.AlgebraicGeometry.ModularCurve.HomLevel
import TauCeti.AlgebraicGeometry.Limits.Affine.Product
import TauCeti.AlgebraicGeometry.EllipticCurve.TateCurve.Laurent
import TauCeti.RingTheory.IntegralClosure.PeriodQuotient
import TauCeti.AlgebraicGeometry.EllipticCurve.TateCurve.Injectivity
import TauCeti.AlgebraicGeometry.EllipticCurve.TateCurve.XCoordinate
import TauCeti.AlgebraicGeometry.EllipticCurve.TateCurve.Theta.Product
import TauCeti.AlgebraicGeometry.EllipticCurve.TateCurve.Coordinates.Evaluation
import TauCeti.AlgebraicGeometry.EllipticCurve.TateCurve.AnnulusEvaluation
import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.Geom.DrinfeldBasis.Naive
import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.Geom.ExactOrder.Naive
import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.Geom.ExactOrder.Subgroup
import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.TateNormalForm
import TauCeti.NumberTheory.ModularForms.CongruenceSubgroups.Units
import TauCeti.Analysis.SpecialFunctions.Elliptic.LatticeClassification
import TauCeti.Analysis.SpecialFunctions.Elliptic.AdditionTheorem
import TauCeti.NumberTheory.ModularForms.LevelOne.QExpansion
import TauCeti.NumberTheory.ModularForms.QExpansion.PolynomialRelation
import TauCeti.Analysis.Meromorphic.BivariatePolynomial
import TauCeti.Analysis.Meromorphic.LaurentSeries.Algebraic
import TauCeti.Analysis.Analytic.PowerSubstitution
import TauCeti.Analysis.Complex.UpperHalfPlane.ProperAction
import TauCeti.Topology.Algebra.Matrix.ProjectiveSpecialLinearGroup
import TauCeti.Analysis.Complex.UpperHalfPlane.PSL.Manifold
import TauCeti.Analysis.Complex.UpperHalfPlane.Growth
import TauCeti.RingTheory.LaurentSeries.BoundedDenominators
import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.Geom.MulBy.Rank
import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.Geom.MulBy.Finite
import TauCeti.NumberTheory.ArithmeticFunction.Sigma.Congruence
import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.FieldPoints.Naturality
import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.Geom.BaseChange.GroupLaw
import TauCeti.RingTheory.MvPolynomial.ToricIdeal.Basic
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
import TauCeti.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Basic
import TauCeti.Analysis.Meromorphic.Order
import TauCeti.Analysis.Complex.UnitDisc.Basic
import TauCeti.AlgebraicGeometry.GroupScheme.Torsion.Basic
import TauCeti.AlgebraicGeometry.GroupScheme.KilledByRank
import TauCeti.AlgebraicGeometry.GroupScheme.Kernel.Basic
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Section
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.FinitePresentation
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Sum
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.Restrict
import TauCeti.RingTheory.Smooth.Section
import TauCeti.RingTheory.Unramified.Section.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Flat.NonZeroDivisors
import TauCeti.RingTheory.Flat.QuotientRegular
import TauCeti.AlgebraicGeometry.EllipticCurve.Projective.AdditionLaw.Unit
import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.Addition.Comm
import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.Addition.Points
import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.Geom.Glue
import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.VariableChange.Basic
import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.ZeroSection
import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.Smooth.Basic
import TauCeti.AlgebraicGeometry.Curves.Smooth.Basic
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.CoordinateRing
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.Formula.TwoTorsion
import TauCeti.RingTheory.GradedAlgebra.HomogeneousLocalization.Dehomogenization
import TauCeti.Algebra.Polynomial.Bivariate.Evaluation
import TauCeti.Analysis.SpecialFunctions.Elliptic.Period.Pair
import TauCeti.Algebra.Module.ZLattice.Complex
import TauCeti.Algebra.Module.ZLattice.Scaling
import TauCeti.Algebra.Module.ZLattice.Covolume
import TauCeti.MeasureTheory.Group.FundamentalDomain
import TauCeti.Algebra.Module.ZLattice.Quotient
import TauCeti.Topology.Algebra.Group.DiscontinuousSubgroup
import TauCeti.Algebra.Module.ZLattice.Rank
import TauCeti.RingTheory.LaurentSeries.IntegrallyClosed
import TauCeti.RingTheory.HahnSeries.Twist
import TauCeti.RingTheory.HahnSeries.EmbDomain
import TauCeti.RingTheory.LaurentSeries.Convergence
import TauCeti.RingTheory.HahnSeries.EventualCoeff
import TauCeti.AlgebraicGeometry.Morphisms.ClosedImmersion.FinitePresentation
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
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.RelativeDimension
import TauCeti.AlgebraicGeometry.Scheme.FunctionField
import TauCeti.RingTheory.Smooth.KrullDimension
import TauCeti.RingTheory.Jacobson.FiniteType
import TauCeti.AlgebraicGeometry.Scheme.DiscreteValuationStalk
import TauCeti.RingTheory.Smooth.Jacobian
import TauCeti.RingTheory.LocalRing.Coordinates
import TauCeti.RingTheory.Kaehler.Hypersurface
import TauCeti.RingTheory.LocalRing.Hessian
import TauCeti.CategoryTheory.Adjunction.Representable
import TauCeti.Analysis.Complex.UpperHalfPlane.MoebiusAction
import TauCeti.Topology.Algebra.InfiniteSum.NatInt
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
import TauCeti.RingTheory.Valuation.Discrete.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unitary
import TauCeti.RingTheory.IntegralClosure.IntegrallyClosed
import TauCeti.AlgebraicGeometry.Morphisms.FinitePresentation.Basic
import TauCeti.RingTheory.FittingIdeal.Content
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.StandardSmooth
import TauCeti.Algebra.Group.Submonoid.Closure
import TauCeti.AlgebraicGeometry.GroupScheme.Surjective.Basic
import TauCeti.CategoryTheory.Monoidal.Cartesian.Action
import TauCeti.Algebra.AlgebraicGroup.ConstantGroup.BaseChange
import TauCeti.AlgebraicGeometry.RationalPoint.Basic
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ClosedImmersion
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Integral
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.KrullDimension
import TauCeti.LinearAlgebra.Matrix.BilinearForm
import TauCeti.RingTheory.AlgebraicIndependent.TranscendenceBasis
import TauCeti.Algebra.AlgebraicGroup.DiagonalizableGroup.BaseChange
import TauCeti.Algebra.MonoidAlgebra.Exactness
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Basic
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Lift
import TauCeti.Topology.Algebra.Group.Subgroup
import TauCeti.Topology.Algebra.Group.Basic
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.AlgebraicGeometry.AffineGroupScheme.BaseChange.Coordinate
import TauCeti.CategoryTheory.Monoidal.Cartesian.Basic
import TauCeti.Algebra.Polynomial.Bivariate.Basic
import TauCeti.RingTheory.Smooth.Regular
import TauCeti.RingTheory.RegularLocalRing.Flat
import TauCeti.RingTheory.KrullDimension.Fiber
import TauCeti.RingTheory.LocalRing.Quotient
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Flat
import TauCeti.RingTheory.Ideal.Cotangent.BaseChange
import TauCeti.RingTheory.RegularLocalRing.Descent
import TauCeti.RingTheory.Flat.ProjectiveDimension
import TauCeti.Algebra.Module.PseudoCoherent.TwoOutOfThree
import TauCeti.CategoryTheory.Abelian.Injective.Dimension.Basic
import TauCeti.Algebra.Category.ModuleCat.Projective.Dimension
import TauCeti.Algebra.Category.ModuleCat.FiniteLength.Basic
import TauCeti.Algebra.Category.ModuleCat.Quotient
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.RingTheory.Kaehler.FormallyEtale
import TauCeti.RingTheory.Kaehler.Polynomial
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.FieldTheory.IntermediateField.FieldRange
import TauCeti.FieldTheory.SeparableDegree
import TauCeti.AlgebraicGeometry.IdealSheaf.Affine
import TauCeti.AlgebraicGeometry.Morphisms.Etale.Basic
import TauCeti.RingTheory.Derivation.Ideal
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unipotent.Basic
import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Quotient.Basic
import TauCeti.RingTheory.Flat.Projective
import TauCeti.CategoryTheory.Monoidal.Cartesian.Mon
import TauCeti.CategoryTheory.Monoidal.Mon
import TauCeti.CategoryTheory.Monoidal.Grp.OfMap
import TauCeti.LinearAlgebra.SymmetricAlgebra.FiniteType
import TauCeti.Algebra.HopfAlgebra.Basic
import TauCeti.AlgebraicGeometry.ResidueField
import TauCeti.AlgebraicGeometry.Scheme.GenericPoint.Basic
import TauCeti.AlgebraicGeometry.Scheme.KrullDimension
import TauCeti.RingTheory.KrullDimension.Equidimensional
import TauCeti.RingTheory.Ideal.MinimalPrime.TensorProduct
import TauCeti.RingTheory.Ideal.GoingDown
import TauCeti.RingTheory.TensorProduct.IsDomain
import TauCeti.AlgebraicGeometry.IdealSheaf.BaseChange
import TauCeti.AlgebraicGeometry.IdealSheaf.Comap
import TauCeti.AlgebraicGeometry.IdealSheaf.Locality
import TauCeti.AlgebraicGeometry.IdealSheaf.Section
import TauCeti.AlgebraicGeometry.IdealSheaf.Product.Finite
import TauCeti.AlgebraicGeometry.IdealSheaf.Product
import TauCeti.AlgebraicGeometry.Morphisms.Proper
import TauCeti.Topology.NoetherianSpace.ClosedPoints
import TauCeti.AlgebraicGeometry.Morphisms.Separated
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Rank
import TauCeti.RingTheory.Flat.Rank.Basic
import TauCeti.RingTheory.RingHom.FiniteLocallyFree
import TauCeti.AlgebraicGeometry.ResidueDegree
import TauCeti.AlgebraicGeometry.Morphisms.Finite.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.TargetLocal
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Basic
import TauCeti.CategoryTheory.MorphismProperty.Composition
import TauCeti.CategoryTheory.Endomorphism.Power.Basic
import TauCeti.RingTheory.Flat.Localization
import TauCeti.AlgebraicGeometry.Morphisms.Affine.BaseChange
import TauCeti.RingTheory.Artinian.Finrank
import TauCeti.RingTheory.IsTensorProduct.Pushout
import TauCeti.CategoryTheory.Monoidal.Functor
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.CategoryTheory.Limits.Shapes.Pullback.EqToHom
import TauCeti.CategoryTheory.Limits.Shapes.Pullback.Kernel
import TauCeti.CategoryTheory.Limits.Shapes.Pullback.Map
import TauCeti.RingTheory.Localization.Away.Basic
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Square
import TauCeti.Algebra.MonoidAlgebra.RightInvariant
import TauCeti.LinearAlgebra.SymmetricAlgebra.Grading
import TauCeti.RingTheory.MvPolynomial.Ideal
import TauCeti.RingTheory.Polynomial.Ideal
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.Algebra.BigOperators.Finset.Pairs
import TauCeti.RingTheory.LocalRing.Module
import TauCeti.LinearAlgebra.Unimodular
import TauCeti.RingTheory.LocalRing.Residue
import TauCeti.RingTheory.Jacobson.MulOpposite
import TauCeti.RingTheory.FiniteType.PointSeparation
import TauCeti.RingTheory.KrullDimension.FiniteType
import TauCeti.RingTheory.KrullDimension.Integral
import TauCeti.RingTheory.IntegralClosure.GoingDown
import TauCeti.RingTheory.KrullDimension.Quotient
import TauCeti.Topology.KrullDimension.ClosedCover
import TauCeti.Topology.KrullDimension.Irreducible
import TauCeti.Topology.KrullDimension.Basic
import TauCeti.Algebra.Module.SpanRank
import TauCeti.Algebra.AlgebraicGroup.Product
import TauCeti.LinearAlgebra.SymmetricAlgebra.Basic
import TauCeti.Algebra.Module.Projective.Schanuel
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Point.Action
import TauCeti.RingTheory.TensorProduct.AlgEquiv
import TauCeti.Algebra.Group.Subgroup.FiniteRange
import TauCeti.Algebra.AlgebraicGroup.KilledByRank
import TauCeti.Algebra.HopfAlgebra.TensorShear
import TauCeti.Algebra.Module.LocalizedModule.BaseChange
import TauCeti.Algebra.Module.Torsion.Map
import TauCeti.Data.Rat.NumDenDvd
import TauCeti.RingTheory.Ideal.MinimalPrime.Localization
import TauCeti.RingTheory.Localization.Ideal
import TauCeti.RingTheory.Length
import TauCeti.RingTheory.KrullDimension.Regular
import TauCeti.Order.KrullDimension
import TauCeti.RingTheory.TensorProduct.IsBaseChange
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Naturality
import TauCeti.RingTheory.Nilpotent.Units
import TauCeti.RingTheory.PowerSeries.Substitution
import TauCeti.Algebra.GroupWithZero.Fin.Tuple
import TauCeti.RingTheory.MvPolynomial.Homogeneous.Basic
import TauCeti.Algebra.Field.Basic
import TauCeti.RingTheory.MvPolynomial.WeightedHomogeneous
import TauCeti.Algebra.MvPolynomial.PDeriv
import TauCeti.RingTheory.Nullstellensatz
import TauCeti.Topology.Algebra.Module.Quotient
import TauCeti.Topology.Algebra.Group.Quotient.Basic
import TauCeti.Topology.Algebra.GroupAction.Quotient
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Algebra.ContinuousMonoidHom.Basic
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.LinearAlgebra.Dual.Basic
import TauCeti.Topology.Discrete
import TauCeti.Data.Setoid.Basic
import TauCeti.RingTheory.Idempotents.Connected.Spectrum
import TauCeti.Algebra.Bialgebra.GroupLike.Map
import TauCeti.LinearAlgebra.BilinearForm.Dual.Lattice
import TauCeti.Algebra.Module.Lattice
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Basis
import TauCeti.LinearAlgebra.Matrix.Trace.IsIntegral
import TauCeti.Algebra.Module.LocalizedModule.Submodule
import TauCeti.Algebra.Polynomial.BigOperators
import TauCeti.RingTheory.TensorProduct.LiftEquiv
import TauCeti.Algebra.Coalgebra.BaseChange
import TauCeti.Algebra.Group.Prod
import TauCeti.Algebra.Algebra.Operations
import TauCeti.LinearAlgebra.Span.Basic
import TauCeti.Algebra.Algebra.Equiv
import TauCeti.Algebra.Module.Equiv.Basic
import TauCeti.LinearAlgebra.Dual.Lemmas
import TauCeti.RingTheory.Ideal.Maps
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.LinearAlgebra.Determinant.Basic
import TauCeti.LinearAlgebra.BilinearForm.Basic
import TauCeti.LinearAlgebra.QuadraticForm.Basic
import TauCeti.LinearAlgebra.Multilinear.Span
import TauCeti.LinearAlgebra.Matrix.Adjugate.Basic
import TauCeti.LinearAlgebra.Matrix.Module
import TauCeti.Algebra.Ring.Units
import TauCeti.LinearAlgebra.Matrix.ConjTranspose
import TauCeti.Data.Matrix.Basic
import TauCeti.Algebra.Module.Submodule.Pointwise
import TauCeti.Algebra.Module.Submodule.Map
import TauCeti.Algebra.Group.Subgroup.Map
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd
import TauCeti.Algebra.GradedFunLike
import TauCeti.Algebra.DirectSum.Internal
import TauCeti.Algebra.GroupWithZero.Basic
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# The marked Tate curve over the functions meromorphic at `i∞`

Let `A` be the algebra of holomorphic functions on the upper half-plane of period `M` which are
meromorphic at `i∞` (`TauCeti.UpperHalfPlane.periodicCuspMeromorphicSubalgebra`). The points `z` of
the upper half-plane give homomorphisms `A → ℂ`, and the Laurent expansion in `exp (2 π i z / M)`
gives a homomorphism `A → ℂ⸨X⸩`.

Let `γ ∈ SL₂(ℤ)` have bottom row `(c, d)`, and let `M c = N b`. This file constructs a marked
elliptic curve over `A` (`TauCeti.exists_map_eval_eq_and_map_laurentQExpansionAlgHom_eq`) with the
following two kinds of fibres.

* At `z` it is the curve `E_z = ℂ / (ℤ z + ℤ)` with the marking of level `N` which carries
  `exp (2 π i / N)` to `(c z + d) / N`, in the coordinates of the complex Tate curve.
* Along the Laurent expansion it is the Tate curve over `ℂ⸨X⸩` with parameter `q = X ^ M` and the
  marking which carries `exp (2 π i / N)` to the point of `exp (2 π i d / N) X ^ b`.

So the algebraic Tate curve is the expansion at `i∞` of the analytic family of the `E_z`, together
with its level structures. A rule which is natural in the base ring takes a value in `A` at this
curve, and its values at the complex fibres are therefore the values of a function whose
Laurent expansion is its value at the Tate curve.

The coefficients of the curve are given by the integral power series `a₄` and `a₆` of the Tate curve
in `q = exp (2 π i z / M) ^ M` (`TauCeti.hasSum_coeff_tateCurve_a₄`,
`TauCeti.hasSum_coeff_tateCurve_a₆`). The coordinates of the marked point are given by the power
series in `exp (2 π i z / M)` of `TauCeti.exists_hasSum_tateUniformizationX_pow` and
`TauCeti.exists_hasSum_tateUniformizationY_pow`, which compute the Tate coordinates over `ℂ` and
over `ℂ⸨X⸩` at the same time.

## References

* N. M. Katz, *p-adic properties of modular schemes and modular forms*, in *Modular functions of
  one variable III*, Lecture Notes in Math. 350, Springer, 1973, §1 and Appendix 1.
* P. Deligne and J.-P. Serre, *Formes modulaires de poids 1*, Ann. Sci. École Norm. Sup. (4) 7
  (1974), §2.
-/

public section

open Complex UpperHalfPlane WeierstrassCurve CategoryTheory AlgebraicGeometry PowerSeries
open TauCeti.MuMarkedWeierstrassCurve TauCeti.LaurentSeries
open TauCeti.UpperHalfPlane hiding laurentQExpansionAlgHom
open TauCeti.UpperHalfPlane.periodicCuspMeromorphicSubalgebra
open scoped MatrixGroups LaurentSeries

namespace TauCeti

variable {N : ℕ} [NeZero N] (M : ℕ) [NeZero M]

/-- The curve of the family. -/
private theorem exists_weierstrassCurve_map_eval_eq :
    ∃ W : WeierstrassCurve (periodicCuspMeromorphicSubalgebra M), W.IsElliptic ∧
      (∀ z : ℍ, W.map (eval (h := M) z : periodicCuspMeromorphicSubalgebra M →+* ℂ) =
        complexTateCurve (cexp (2 * Real.pi * I * z))) ∧
      W.map (laurentQExpansionAlgHom M : periodicCuspMeromorphicSubalgebra M →+* ℂ⸨X⸩) =
        (letI := xAdicNormedField ℂ
        letI := xAdicNormedField_completeSpace (K := ℂ)
        letI := xAdicNormedField_isUltrametricDist (K := ℂ)
        tateCurveAt (unitX ^ M) (xAdicNormedField_norm_unitX_pow_lt_one M)) := by
  obtain ⟨a, ha, hΦa⟩ := exists_eval_eq_and_laurentQExpansionAlgHom_eq_evalIntSeries M _
    fun z ↦ hasSum_coeff_tateCurve_a₄ (norm_exp_two_pi_I_lt_one z)
  obtain ⟨b, hb, hΦb⟩ := exists_eval_eq_and_laurentQExpansionAlgHom_eq_evalIntSeries M _
    fun z ↦ hasSum_coeff_tateCurve_a₆ (norm_exp_two_pi_I_lt_one z)
  have hW (z : ℍ) : (⟨1, 0, 0, a, b⟩ : WeierstrassCurve (periodicCuspMeromorphicSubalgebra M)).map
      (eval (h := M) z : periodicCuspMeromorphicSubalgebra M →+* ℂ) =
        complexTateCurve (cexp (2 * Real.pi * I * z)) := by
    ext
    · simp
    · simp
    · simp
    · rw [map_a₄, AlgHom.coe_toRingHom, ha]
    · rw [map_a₆, AlgHom.coe_toRingHom, hb]
  refine ⟨⟨1, 0, 0, a, b⟩, (isElliptic_iff_forall_eval _).mpr fun z ↦ ?_, hW, ?_⟩
  · rw [hW]
    exact isElliptic_complexTateCurve (Complex.exp_ne_zero _) (norm_exp_two_pi_I_lt_one z)
  · let _ := xAdicNormedField ℂ
    let _ := xAdicNormedField_completeSpace (K := ℂ)
    let _ := xAdicNormedField_isUltrametricDist (K := ℂ)
    rw [tateCurveAt_def]
    ext : 1
    · simp [tateCurve_a₁]
    · simp [tateCurve_a₂]
    · simp [tateCurve_a₃]
    · rw [map_a₄, AlgHom.coe_toRingHom, hΦa, map_a₄]
    · rw [map_a₆, AlgHom.coe_toRingHom, hΦb, map_a₆]

/-! ### The marked point -/

/-- The root of unity `exp (2 π i / N)`, as a unit of `ℂ`. -/
private noncomputable abbrev cuspRoot (N : ℕ) [NeZero N] : ℂˣ :=
  (Complex.isPrimitiveRoot_exp N (NeZero.ne N)).toRootsOfUnity

/-- The value of the root of unity `cuspRoot N`. -/
private theorem val_cuspRoot (N : ℕ) [NeZero N] : (cuspRoot N : ℂ) = cexp (2 * Real.pi * I / N) :=
  IsPrimitiveRoot.val_toRootsOfUnity_coe _

/-- In the coordinates of the complex Tate curve, `E_z` with the point `(c z + d) / N` is the Tate
curve with the point of parameter `exp (2 π i d / N) exp (2 π i z / M) ^ b`. -/
private theorem exists_smul_ofPoint_eq (hN : N ≠ 1) (γ : SL(2, ℤ)) {b : ℤ}
    (hb : M * γ 1 0 = N * b) (z : ℍ) {q t : ℂˣ} (hq : (q : ℂ) = cexp (2 * Real.pi * I * z))
    (ht : t = cuspRoot N ^ γ 1 1 * Units.mk0 _ (Function.Periodic.qParam_ne_zero (h := M) z) ^ b) :
    ∃ (h : (complexTateCurve q).toAffine.Nonsingular (tateUniformizationX q t)
        (tateUniformizationY q t))
      (hP : (⟨complexTateCurve q, .some _ _ h⟩ : PointedWeierstrassCurve ℂ) ∈
        PointedWeierstrassCurve.exactOrder ℂ N),
      complexTateVariableChange •
          ofPoint (Complex.isPrimitiveRoot_exp N (NeZero.ne N)).isPrimitiveSection
            ⟨_, mk_weierstrassPoint_denom_div_mem_exactOrder γ z⟩ =
        ofPoint (Complex.isPrimitiveRoot_exp N (NeZero.ne N)).isPrimitiveSection ⟨_, hP⟩ := by
  have hM : (M : ℂ) ≠ 0 := by exact_mod_cast NeZero.ne M
  have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast NeZero.ne N
  have ht' : (t : ℂ) = cexp (2 * Real.pi * I * (denom γ z / N)) := by
    have hb' : (M : ℂ) * γ 1 0 = N * b := by exact_mod_cast hb
    simp only [ht, Units.val_mul, Units.val_zpow_eq_zpow_val, val_cuspRoot, Units.val_mk0,
      Function.Periodic.qParam, ModularGroup.denom_apply]
    rw [← Complex.exp_intCast_mul, ← Complex.exp_intCast_mul, ← Complex.exp_add]
    congr 1
    push_cast
    field_simp
    linear_combination (-(z : ℂ)) * hb'
  have htq : t ∉ Subgroup.zpowers q :=
    (mem_zpowers_iff_mem_lattice_periodPair z hq ht').not.mpr (denom_div_notMem_lattice hN γ z)
  have h := nonsingular_complexTateCurve q t (hq ▸ norm_exp_two_pi_I_lt_one z) htq
  have he : complexTateVariableChange •
      (⟨z.periodPair.weierstrassCurve, z.periodPair.weierstrassPoint (denom γ z / N)⟩ :
        PointedWeierstrassCurve ℂ) = ⟨complexTateCurve q, .some _ _ h⟩ := by
    rw [complexTateVariableChange_smul_mk_weierstrassPoint z hq,
      ← complexTateUniformization_mk_of_notMem_zpowers z hq htq h]
    congr
    exact Units.ext ht'.symm
  refine ⟨h, he ▸ SubMulAction.smul_mem _ _ (mk_weierstrassPoint_denom_div_mem_exactOrder γ z), ?_⟩
  rw [← map_smul]
  exact congrArg _ (Subtype.ext he)

/-! ### The family -/

omit [NeZero M] in
/-- The coordinates of the marked point of the family. In the degenerate case `M = 0` they are
`0`. -/
private theorem exists_eval_eq_tateUniformization (d b : ℤ) :
    ∃ x y : periodicCuspMeromorphicSubalgebra M,
      (∀ z : ℍ, eval z x = tateUniformizationX
          (Units.mk0 _ (Function.Periodic.qParam_ne_zero (h := M) z) ^ M)
          (cuspRoot N ^ d * Units.mk0 _ (Function.Periodic.qParam_ne_zero (h := M) z) ^ b) ∧
        eval z y = tateUniformizationY
          (Units.mk0 _ (Function.Periodic.qParam_ne_zero (h := M) z) ^ M)
          (cuspRoot N ^ d * Units.mk0 _ (Function.Periodic.qParam_ne_zero (h := M) z) ^ b)) ∧
      (letI := xAdicNormedField ℂ
       laurentQExpansionAlgHom M x =
            tateUniformizationX (unitX ^ M) (tateCuspParameter (cuspRoot N) d b) ∧
          laurentQExpansionAlgHom M y =
            tateUniformizationY (unitX ^ M) (tateCuspParameter (cuspRoot N) d b)) := by
  let _ := xAdicNormedField ℂ
  obtain rfl | hM := eq_or_ne M 0
  · exact ⟨0, 0, by simp⟩
  have : NeZero M := ⟨hM⟩
  let _ := xAdicNormedField_completeSpace (K := ℂ)
  obtain ⟨Gx, hx⟩ := exists_hasSum_tateUniformizationX_pow.{0, 0} (cuspRoot N ^ d) M b
  obtain ⟨Gy, hy⟩ := exists_hasSum_tateUniformizationY_pow.{0, 0} (cuspRoot N ^ d) M b
  have hε : ‖((cuspRoot N ^ d : ℂˣ) : ℂ)‖ = 1 := by
    rw [Units.val_zpow_eq_zpow_val, norm_zpow, val_cuspRoot,
      (Complex.isPrimitiveRoot_exp N (NeZero.ne N)).norm'_eq_one (NeZero.ne N), one_zpow]
  have hw (z : ℍ) : ‖Function.Periodic.qParam M z‖ < 1 :=
    Function.Periodic.norm_qParam_lt_one (Nat.cast_pos.mpr (NeZero.pos M)) z.im_pos
  have hC : ‖(HahnSeries.C ((cuspRoot N ^ d : ℂˣ) : ℂ) : ℂ⸨X⸩)‖ = 1 :=
    xAdicNormedField_norm_C (cuspRoot N ^ d).ne_zero
  have hu : tateCuspParameter (cuspRoot N) d b =
      Units.map ((HahnSeries.C : ℂ →+* ℂ⸨X⸩) : ℂ →* ℂ⸨X⸩) (cuspRoot N ^ d) * unitX ^ b := by
    rw [tateCuspParameter_def]
    congr 1
    exact Units.ext (by simp [algebraMap_eq_C])
  obtain ⟨x, hx₁, hx₂⟩ := exists_eval_eq_and_laurentQExpansionAlgHom_eq_of_hasSum
    (Nat.cast_pos.mpr (NeZero.pos M))
    (fun z ↦ hx ℂ (RingHom.id ℂ) (Units.mk0 _ (Function.Periodic.qParam_ne_zero z)) hε (hw z))
    (hx ℂ⸨X⸩ HahnSeries.C unitX hC xAdicNormedField_norm_unitX_lt_one)
  obtain ⟨y, hy₁, hy₂⟩ := exists_eval_eq_and_laurentQExpansionAlgHom_eq_of_hasSum
    (Nat.cast_pos.mpr (NeZero.pos M))
    (fun z ↦ hy ℂ (RingHom.id ℂ) (Units.mk0 _ (Function.Periodic.qParam_ne_zero z)) hε (hw z))
    (hy ℂ⸨X⸩ HahnSeries.C unitX hC xAdicNormedField_norm_unitX_lt_one)
  have hid : Units.map ((RingHom.id ℂ : ℂ →+* ℂ) : ℂ →* ℂ) (cuspRoot N ^ d) = cuspRoot N ^ d :=
    Units.ext (by simp)
  simp only [hid] at hx₁ hy₁
  exact ⟨x, y, fun z ↦ ⟨hx₁ z, hy₁ z⟩, hu ▸ hx₂, hu ▸ hy₂⟩

/-- **The family of marked Tate curves.** Let `γ ∈ SL₂(ℤ)` have bottom row `(c, d)` and let
`M c = N b`. Over the algebra of holomorphic functions on `ℍ` of period `M` which are meromorphic
at `i∞` there is a marked elliptic curve whose fibre at every `z` is `E_z` with the marking which
carries `exp (2 π i / N)` to `(c z + d) / N`, in the coordinates of the complex Tate curve, and
whose base change along the Laurent expansion in `exp (2 π i z / M)` is the Tate curve over `ℂ⸨X⸩`
with parameter `X ^ M` and the marking which carries `exp (2 π i / N)` to the point of
`exp (2 π i d / N) X ^ b`. -/
theorem exists_map_eval_eq_and_map_laurentQExpansionAlgHom_eq (γ : SL(2, ℤ)) {b : ℤ}
    (hb : M * γ 1 0 = N * b) :
    ∃ X : MuMarkedWeierstrassCurve (periodicCuspMeromorphicSubalgebra M) N,
      (∀ z : ℍ, X.map (eval (h := M) z : periodicCuspMeromorphicSubalgebra M →+* ℂ) =
        complexTateVariableChange •
          ofPoint (Complex.isPrimitiveRoot_exp N (NeZero.ne N)).isPrimitiveSection
            ⟨_, mk_weierstrassPoint_denom_div_mem_exactOrder γ z⟩) ∧
      X.map (laurentQExpansionAlgHom M : periodicCuspMeromorphicSubalgebra M →+* ℂ⸨X⸩) =
        tateMarkedCurve ((Complex.isPrimitiveRoot_exp N (NeZero.ne N)).isPrimitiveSection.pullback
          (Spec.map (CommRingCat.ofHom (algebraMap ℂ ℂ⸨X⸩)))) M
          (tateCuspParameter (Complex.isPrimitiveRoot_exp N (NeZero.ne N)).toRootsOfUnity
            (γ 1 1) b) (orderOf_mk_tateCuspParameter_row _ γ hb) := by
  classical
  obtain ⟨W, hell, hWz, hWΦ⟩ := exists_weierstrassCurve_map_eval_eq M
  obtain rfl | hN := eq_or_ne N 1
  · refine ⟨ofCurve W, fun z ↦ eq_of_curve_eq ?_, eq_of_curve_eq ?_⟩
    · rw [map_curve, ofCurve_curve, smul_curve, ofPoint_curve, hWz]
      exact (complexTateVariableChange_smul_weierstrassCurve z rfl).symm
    · rw [map_curve, ofCurve_curve, tateMarkedCurve_curve_eq_tateCurveAt, hWΦ]
  obtain ⟨x, y, hxy, hxΦ, hyΦ⟩ := exists_eval_eq_tateUniformization (N := N) M (γ 1 1) b
  have hq (z : ℍ) : ((Units.mk0 _ (Function.Periodic.qParam_ne_zero (h := M) z) ^ M : ℂˣ) : ℂ) =
      cexp (2 * Real.pi * I * z) := by
    have h := TauCeti.Periodic.qParam_nat_mul_pow (h := 1) (NeZero.ne M) z
    rw [mul_one] at h
    rw [Units.val_pow_eq_pow_val, Units.val_mk0, h]
    simp [Function.Periodic.qParam]
  choose hns hP hfib using fun z ↦ exists_smul_ofPoint_eq M hN γ hb z (hq z) rfl
  have hWz' (z : ℍ) : W.map (eval (h := M) z : periodicCuspMeromorphicSubalgebra M →+* ℂ) =
      complexTateCurve ((Units.mk0 _ (Function.Periodic.qParam_ne_zero (h := M) z) ^ M : ℂˣ) : ℂ) :=
    (hWz z).trans (by rw [hq])
  have hE : W.toAffine.Equation x y := by
    refine (equation_iff_forall_eval W).mpr fun z ↦ ?_
    rw [hWz' z, (hxy z).1, (hxy z).2]
    exact (hns z).1
  have hord : W.toEllipticCurveGeom.IsOfExactOrder (W.affineSection hE) N := by
    refine (isOfExactOrder_affineSection_iff_forall_eval W hE).mpr fun z ↦ ?_
    rw [hWz' z, (hxy z).1, (hxy z).2]
    exact ⟨hns z, ((PointedWeierstrassCurve.mem_exactOrder_iff _).mp (hP z)).2⟩
  have hζ := (Complex.isPrimitiveRoot_exp N (NeZero.ne N)).isPrimitiveSection
  refine ⟨ofSection (hζ.pullback (Spec.map (CommRingCat.ofHom
    (algebraMap ℂ (periodicCuspMeromorphicSubalgebra M))))) _ _ hord, fun z ↦ ?_, ?_⟩
  · rw [hfib z]
    refine map_ofSection_affineSection hζ _ hE hord _ ?_ (hWz' z) (hxy z).1 (hxy z).2 _ _
    rw [GroupScheme.muSectionPullback_algebraMap]
    simp
  · obtain ⟨h, hP', he⟩ := exists_tateMarkedCurve_eq_ofPoint (hζ.pullback
      (Spec.map (CommRingCat.ofHom (algebraMap ℂ ℂ⸨X⸩)))) M
      (orderOf_mk_tateCuspParameter_row _ γ hb) hN
    rw [he]
    exact map_ofSection_affineSection _ _ hE hord _
      (GroupScheme.muSectionPullback_algebraMap _ (laurentQExpansionAlgHom M)) hWΦ hxΦ hyΦ h hP'

end TauCeti
