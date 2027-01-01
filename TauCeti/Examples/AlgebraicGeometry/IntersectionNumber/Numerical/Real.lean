/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.Chow.SurfaceIntersection.Fiber.Basic
public import TauCeti.AlgebraicGeometry.IntersectionNumber.Numerical.Real
public import TauCeti.AlgebraicGeometry.LineBundle.ProjectiveLine.Intersection
import Mathlib.Analysis.Real.Sqrt
import TauCeti.AlgebraicGeometry.IntersectionNumber.Numerical.Comparison
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.Algebra
public import Mathlib.Data.Fin.VecNotation
import TauCeti.AlgebraicGeometry.Chow.SurfaceIntersection.Restriction
import TauCeti.AlgebraicGeometry.IntersectionNumber.FieldTower
import TauCeti.AlgebraicGeometry.LineBundle.GenusZero.Basic
import TauCeti.AlgebraicGeometry.Curves.Degree.Pullback.Zero
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveLine.TwistingSheaf.Basic
import TauCeti.AlgebraicGeometry.Curves.Image.Basic
import TauCeti.AlgebraicGeometry.IntersectionNumber.Numerical.Pullback
import TauCeti.RingTheory.MvPolynomial.Evaluation.IntegerLattice
import TauCeti.AlgebraicGeometry.LineBundle.LocalRing
import TauCeti.AlgebraicGeometry.WeilDivisor.AbelJacobi.DegreeSplitting
import TauCeti.AlgebraicGeometry.Curves.Degree.Pullback.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.ProjectionFormula
import TauCeti.AlgebraicGeometry.Morphisms.Affine.Degree
import TauCeti.RingTheory.Intersection.ProjectionFormula
import TauCeti.AlgebraicGeometry.CartierDivisor.Effective.Degree
import TauCeti.AlgebraicGeometry.CartierDivisor.Effective.Difference
import TauCeti.AlgebraicGeometry.Cohomology.Spec
import TauCeti.AlgebraicGeometry.Cohomology.ProjectiveLine.Basic
import TauCeti.RingTheory.Adjoin.Inverse
import TauCeti.AlgebraicGeometry.Curves.TwoChartModel.FiniteMap
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Degree.EulerCharacteristic
import TauCeti.AlgebraicGeometry.IdealSheaf.EulerCharacteristic
import TauCeti.AlgebraicGeometry.IdealSheaf.MayerVietoris
import TauCeti.AlgebraicGeometry.Limits.Pushout
import TauCeti.AlgebraicGeometry.VectorBundle.Affine.Semilocal
import TauCeti.AlgebraicGeometry.IdealSheaf.Tensor.Sequence
import TauCeti.AlgebraicGeometry.IdealSheaf.Rank
import TauCeti.AlgebraicGeometry.Morphisms.ClosedImmersion.Rank
import TauCeti.AlgebraicGeometry.Curves.Degree.Basic
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Finite
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Pullback
import TauCeti.AlgebraicGeometry.LineBundle.LocalBasis
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.FinitePresentation
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Stalk
import TauCeti.AlgebraicGeometry.Morphisms.Flat.NonZeroDivisors
import TauCeti.AlgebraicGeometry.Birational.Composition
import TauCeti.AlgebraicGeometry.Curves.Finite
import TauCeti.AlgebraicGeometry.Curves.Morphism
import TauCeti.AlgebraicGeometry.Cohomology.Proper.Induction
import TauCeti.AlgebraicGeometry.VectorBundle.Affine.Basic
import TauCeti.AlgebraicGeometry.Modules.Tilde.Dual
import TauCeti.AlgebraicGeometry.VectorBundle.ProjectionFormula
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.Pullback
import TauCeti.AlgebraicGeometry.Modules.AffineRestriction
import TauCeti.AlgebraicGeometry.Cohomology.Biproduct
import TauCeti.AlgebraicGeometry.Cohomology.ProjectiveSpace.HigherCohomology
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.Quasicoherent
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.BasicOpen
import TauCeti.AlgebraicGeometry.Cohomology.ProjectiveSpace.Vanishing
import TauCeti.AlgebraicGeometry.Cohomology.ProjectiveSpectrum
import TauCeti.AlgebraicGeometry.Cohomology.FiniteCover
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.TensorProduct
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.NonvanishingLocus
import TauCeti.RingTheory.Flat.QuotientRegular
import TauCeti.AlgebraicGeometry.Cohomology.SectionsQuotient.Linear
import TauCeti.AlgebraicGeometry.Cohomology.MayerVietoris
import TauCeti.CategoryTheory.Sites.SheafCohomology.MayerVietoris
import TauCeti.AlgebraicGeometry.Curves.TwoChartModel.Classification
import TauCeti.AlgebraicGeometry.Curves.TwoChartModel.AlgHom
import TauCeti.AlgebraicGeometry.Birational.AlgHom
import TauCeti.AlgebraicGeometry.Birational.RationalMap.ValuationRing
import TauCeti.FieldTheory.FunctionField.HolomorphyRing.Extension
import TauCeti.AlgebraicGeometry.Curves.TwoChartModel.Curve
import TauCeti.AlgebraicGeometry.Curves.TwoChartModel.Proper
import TauCeti.AlgebraicGeometry.Curves.TwoChartModel.Separated
import TauCeti.AlgebraicGeometry.Gluing.Separated
import TauCeti.AlgebraicGeometry.Curves.TwoChartModel.UniversallyClosed
import TauCeti.AlgebraicGeometry.Gluing.Pushout
import TauCeti.FieldTheory.FunctionField.HolomorphyRing.Localization
import TauCeti.RingTheory.Localization.Subalgebra.Membership
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.RiemannRoch.Finiteness
import TauCeti.AlgebraicGeometry.Cohomology.Affine
import TauCeti.Topology.Sheaves.Cech.Basic
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Exact
import TauCeti.AlgebraicTopology.CechNerve.Basic
import TauCeti.AlgebraicTopology.CosimplicialObject.Homotopy
import TauCeti.CategoryTheory.Limits.FormalCoproducts.Cech
import TauCeti.AlgebraicGeometry.Cohomology.ConstantField
import TauCeti.AlgebraicGeometry.Cohomology.FieldTower
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.ResidueSequence.Basic
import TauCeti.AlgebraicGeometry.Cohomology.Skyscraper
import TauCeti.AlgebraicGeometry.Scheme.ClosedPoint
import TauCeti.AlgebraicGeometry.CartierDivisor.Picard
import TauCeti.AlgebraicGeometry.LineBundle.RationalTrivialization
import TauCeti.AlgebraicGeometry.LineBundle.Germ
import TauCeti.AlgebraicGeometry.CartierDivisor.TensorProduct
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.Cartier.Inverse
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.TensorProduct
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.LinearEquivalence
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.LocalTriviality
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.Invertible
import TauCeti.AlgebraicGeometry.Scheme.Regular
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.PrincipalParts.RepartitionCohomology
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.Place
import TauCeti.AlgebraicGeometry.Scheme.Place.Injective
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.Germ
import TauCeti.AlgebraicGeometry.Cohomology.Flasque
import TauCeti.Topology.LocallyFinsupp.Finsupp
import TauCeti.FieldTheory.FunctionField.Place.Extension.Existence
import TauCeti.FieldTheory.FunctionField.AffineModel.IntegralClosure
import TauCeti.FieldTheory.FunctionField.Repartition.IndexOfSpecialty
import TauCeti.FieldTheory.FunctionField.Repartition.Cokernel
import TauCeti.FieldTheory.FunctionField.Repartition.Quotient
import TauCeti.FieldTheory.FunctionField.AffineModel.Prime
import TauCeti.AlgebraicGeometry.WeilDivisor.Principal.Congr
import TauCeti.FieldTheory.FunctionField.RiemannRoch.Principal
import TauCeti.FieldTheory.FunctionField.Place.Zeros
import TauCeti.AlgebraicGeometry.WeilDivisor.Degree.Order
import TauCeti.AlgebraicGeometry.Curves.Smooth.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.GeometricallyIntegral
import TauCeti.AlgebraicGeometry.ValuativeCriterion
import TauCeti.FieldTheory.FunctionField.Place.Existence
import TauCeti.FieldTheory.FunctionField.Place.Approximation
import TauCeti.FieldTheory.FunctionField.Place.Degree
import TauCeti.FieldTheory.IntermediateField.Adjoin.Inv
import TauCeti.FieldTheory.FunctionField.Place.OfValuationSubring
import TauCeti.Algebra.Polynomial.CommonXPower
import TauCeti.RingTheory.Valuation.Polynomial.LocalSubring
import TauCeti.Algebra.Homology.Functor.Resolution
import TauCeti.Algebra.Group.ForwardDiff.List
import TauCeti.Algebra.Category.Ring.Pullback.Units
import TauCeti.Algebra.Category.MonCat.Pullback
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Ideal.Kernel
import TauCeti.CategoryTheory.Sites.IsSheafFor
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Flasque
import TauCeti.Topology.Sheaves.Flasque.Basic
import TauCeti.CategoryTheory.Sites.SheafCohomology.LongExactSequence
import TauCeti.LinearAlgebra.Dimension.Tower
import TauCeti.RingTheory.Valuation.IsTrivialOn
import TauCeti.RingTheory.OrderOfVanishing.Basic
import TauCeti.Algebra.Category.ModuleCat.FiniteProjective.Dualizable
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Smooth
import TauCeti.RingTheory.Valuation.Approximation
import TauCeti.RingTheory.DedekindDomain.AdicValuation.Basic
import TauCeti.AlgebraicGeometry.Morphisms.ClosedImmersion.FinitePresentation
import TauCeti.RingTheory.Length.Endomorphism
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.RelativeDimension
import TauCeti.AlgebraicGeometry.Scheme.FunctionField
import TauCeti.RingTheory.Smooth.KrullDimension
import TauCeti.RingTheory.Jacobson.FiniteType
import TauCeti.AlgebraicGeometry.Scheme.Regular.Scheme
import TauCeti.RingTheory.RegularLocalRing.UniqueFactorization
import TauCeti.AlgebraicGeometry.LineBundle.GlobalGeneration.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Submodule
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Submodule
import TauCeti.AlgebraicGeometry.LineBundle.Stalk
import TauCeti.AlgebraicGeometry.LineBundle.Power
import TauCeti.AlgebraicGeometry.Modules.Pullback.Monoidal.Basic
import TauCeti.CategoryTheory.Monoidal.EqToHom
import TauCeti.AlgebraicGeometry.Modules.Pullback.InternalHom.Coherence
import TauCeti.AlgebraicGeometry.VectorBundle.InternalHom.Pullback
import TauCeti.AlgebraicGeometry.VectorBundle.InternalHom.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.InternalHom.Quasicoherent
import TauCeti.AlgebraicGeometry.Modules.Tensor.GlobalSections
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Invertible.Dual
import TauCeti.CategoryTheory.Core
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Invertible.TensorProduct.Closure
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Associator
import TauCeti.AlgebraicGeometry.Modules.Pullback.Identity
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Pullback.Identity
import TauCeti.CategoryTheory.Bicategory.Adjunction.Basic
import TauCeti.CategoryTheory.Monoidal.Action.Basic
import TauCeti.CategoryTheory.Monoidal.Skeleton
import TauCeti.AlgebraicGeometry.Modules.Pullback.ResidueField
import TauCeti.AlgebraicGeometry.Modules.Pullback.BaseChange
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.AlgebraicGeometry.Morphisms.QuasiCompact
import TauCeti.AlgebraicGeometry.Geometrically.GlobalSections
import TauCeti.AlgebraicGeometry.Geometrically.FunctionField
import TauCeti.FieldTheory.FunctionField.ConstantExtension.TensorProduct
import TauCeti.FieldTheory.FunctionField.ConstantExtension.Basis
import TauCeti.FieldTheory.FunctionField.ConstantExtension.Basic
import TauCeti.FieldTheory.FunctionField.ConstantField
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.FiniteType
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Images
import TauCeti.AlgebraicGeometry.Modules.Restriction.FiniteType
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Pushforward.QuasiSeparated
import TauCeti.CategoryTheory.Abelian.RightDerived
import TauCeti.Algebra.Homology.HomotopyCategory.Functor
import TauCeti.Algebra.Homology.HomotopyCategory.Linear
import TauCeti.Algebra.Homology.HomotopyCategory.PreservesHomology
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.Algebra.Homology.Single.Kernel
import TauCeti.RingTheory.RegularLocalRing.Normal
import TauCeti.RingTheory.CohenMacaulay.Normal
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Generator
import TauCeti.RingTheory.IntegralClosure.LocalRing
import TauCeti.RingTheory.Ideal.Annihilator
import TauCeti.RingTheory.SerreCondition.Localization
import TauCeti.RingTheory.Valuation.Discrete.UnitPart
import TauCeti.RingTheory.Valuation.LinearIndependent
import TauCeti.RingTheory.Valuation.AbsoluteValue
import TauCeti.RingTheory.Valuation.Polynomial.Basic
import TauCeti.CategoryTheory.Pi.Basic
import TauCeti.CategoryTheory.Monoidal.Closed.Kernels
import TauCeti.RingTheory.IntegralClosure.IntegrallyClosed
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.StandardSmooth
import TauCeti.AlgebraicGeometry.Geometrically.Integral
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.AlgebraicGeometry.Scheme.IntegrallyClosed
import TauCeti.FieldTheory.AlgebraicClosure
import TauCeti.FieldTheory.Minpoly.IsIntegrallyClosedIn
import TauCeti.RingTheory.DiscreteValuationRing.IntegrallyClosed
import TauCeti.AlgebraicGeometry.RationalPoint.Basic
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ClosedImmersion
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Integral
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.KrullDimension
import TauCeti.RingTheory.AlgebraicIndependent.TranscendenceBasis
import TauCeti.AlgebraicGeometry.Pullback.SpecMap
import TauCeti.RingTheory.TensorProduct.Reduced
import TauCeti.RingTheory.Smooth.Regular
import TauCeti.RingTheory.RegularLocalRing.Flat
import TauCeti.RingTheory.KrullDimension.Fiber
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Flat
import TauCeti.RingTheory.Ideal.Cotangent.BaseChange
import TauCeti.RingTheory.RegularLocalRing.Descent
import TauCeti.RingTheory.Flat.ProjectiveDimension
import TauCeti.Algebra.Module.PseudoCoherent.TwoOutOfThree
import TauCeti.CategoryTheory.Abelian.Injective.Dimension.Basic
import TauCeti.Algebra.Category.ModuleCat.Projective.Dimension
import TauCeti.Algebra.Category.ModuleCat.FiniteLength.Basic
import TauCeti.Algebra.Category.ModuleCat.Quotient
import TauCeti.Algebra.Category.ModuleCat.CartanMap.Basic
import TauCeti.CategoryTheory.GrothendieckGroup.ProjectiveResolution
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Sum
import TauCeti.Algebra.Category.FGModuleCat.Zero
import TauCeti.Algebra.Homology.ShortComplex.Opposite
import TauCeti.CategoryTheory.Preadditive.Mono
import TauCeti.Algebra.Homology.Linear
import TauCeti.RingTheory.Depth.Basic
import TauCeti.RingTheory.Ideal.AssociatedPrime.Localization
import TauCeti.RingTheory.Regular.LinearMap
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.RingTheory.Ideal.AssociatedPrime.Basic
import TauCeti.RingTheory.Kaehler.FormallyEtale
import TauCeti.RingTheory.Kaehler.Polynomial
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.FieldTheory.IntermediateField.Adjoin.Transcendental
import TauCeti.FieldTheory.IntermediateField.LinearDisjoint
import TauCeti.LinearAlgebra.LinearIndependent.Algebra
import TauCeti.RingTheory.AlgebraTower
import TauCeti.RingTheory.Algebraic.LinearIndependent
import TauCeti.FieldTheory.IntermediateField.FieldRange
import TauCeti.FieldTheory.SeparableDegree
import TauCeti.RingTheory.Localization.FractionRing
import TauCeti.AlgebraicGeometry.IdealSheaf.Affine
import TauCeti.LinearAlgebra.SymmetricAlgebra.FiniteType
import TauCeti.AlgebraicGeometry.Scheme.KrullDimension
import TauCeti.RingTheory.KrullDimension.Equidimensional
import TauCeti.RingTheory.Ideal.MinimalPrime.TensorProduct
import TauCeti.RingTheory.Ideal.GoingDown
import TauCeti.RingTheory.TensorProduct.IsDomain
import TauCeti.RingTheory.Localization.TensorProduct
import TauCeti.AlgebraicGeometry.IdealSheaf.BaseChange
import TauCeti.AlgebraicGeometry.IdealSheaf.Comap
import TauCeti.AlgebraicGeometry.IdealSheaf.Locality
import TauCeti.AlgebraicGeometry.IdealSheaf.Section
import TauCeti.AlgebraicGeometry.IdealSheaf.Product.Finite
import TauCeti.AlgebraicGeometry.IdealSheaf.Product
import TauCeti.AlgebraicGeometry.Morphisms.Proper
import TauCeti.Topology.NoetherianSpace.ClosedPoints
import TauCeti.AlgebraicGeometry.Morphisms.ClosedImmersion.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Rank
import TauCeti.RingTheory.Flat.Rank.Basic
import TauCeti.RingTheory.RingHom.FiniteLocallyFree
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Stalk
import TauCeti.AlgebraicGeometry.ResidueDegree
import TauCeti.AlgebraicGeometry.Modules.FinitePresentation.Basic
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Presentation
import TauCeti.AlgebraicGeometry.Modules.FiniteType
import TauCeti.AlgebraicGeometry.Morphisms.Finite.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.TargetLocal
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Basic
import TauCeti.CategoryTheory.MorphismProperty.Composition
import TauCeti.CategoryTheory.Endomorphism.Power.Basic
import TauCeti.RingTheory.Flat.Localization
import TauCeti.RingTheory.Artinian.Finrank
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Colimits
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Cokernels
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Kernels
import TauCeti.AlgebraicGeometry.Modules.FinitePresentation.Instances
import TauCeti.Algebra.Category.ModuleCat.Sheaf.LocalDuality
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.FinitePresentationDescent
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.FiniteLocallyFree
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FiniteLocallyFree
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Restriction.Closed
import TauCeti.CategoryTheory.Monoidal.Rigid.Preadditive
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.AlgebraicGeometry.Modules.InternalHom.GlobalSections
import TauCeti.Algebra.Category.ModuleCat.Monoidal.Free
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Pushforward
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Hom
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Restriction.Adjunction
import TauCeti.LinearAlgebra.PiTensorProduct.Fin
import TauCeti.Algebra.Category.ModuleCat.Sheaf.LocalIsomorphism
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Flat
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Projective
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Flat
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FiniteType
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Biprod
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FinitePresentation
import TauCeti.CategoryTheory.Monoidal.Closed.Preadditive
import TauCeti.CategoryTheory.Monoidal.Functor.Restriction
import TauCeti.CategoryTheory.Retract.Whiskering
import TauCeti.CategoryTheory.Shift.CommShift.Basic
import TauCeti.CategoryTheory.Sites.Continuous
import TauCeti.CategoryTheory.Sites.Linear
import TauCeti.Topology.Sheaves.ClosedEmbedding
import TauCeti.Algebra.Category.ModuleCat.Presheaf.TensorProduct.Stalk.Equiv
import TauCeti.Topology.Sheaves.Stalks
import TauCeti.CategoryTheory.Limits.ConcreteCategory.ZeroObjects
import TauCeti.CategoryTheory.Sites.CoverLifting
import TauCeti.CategoryTheory.Monoidal.Rigid.Functor
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Restriction
import TauCeti.Algebra.Category.ModuleCat.Sheaf.ExtensionByZero
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.CategoryTheory.Adjunction.Mates
import TauCeti.AlgebraicGeometry.Modules.Pushforward.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Exactness
import TauCeti.CategoryTheory.Sites.Limits
import TauCeti.CategoryTheory.Sites.Whiskering
import TauCeti.CategoryTheory.Sites.GlobalSections
import TauCeti.CategoryTheory.Limits.Final
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.CategoryTheory.Sites.ExactImageSieve
import TauCeti.Algebra.Homology.ShortComplex.FunctorCategory
import TauCeti.CategoryTheory.Sites.Abelian.LocallySurjective
import TauCeti.AlgebraicGeometry.Morphisms.OpenImmersion
import TauCeti.RingTheory.Localization.Away.Basic
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.Algebra.Category.ModuleCat.Presheaf.IsMonoidalW
import TauCeti.CategoryTheory.MorphismProperty.Colimits
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Square
import TauCeti.CategoryTheory.Skeletal
import TauCeti.GroupTheory.Divisible.Basic
import TauCeti.RingTheory.MvPolynomial.RestrictSupport
import TauCeti.LinearAlgebra.SymmetricAlgebra.Grading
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
import TauCeti.Algebra.Module.SpanRank
import TauCeti.LinearAlgebra.SymmetricAlgebra.Basic
import TauCeti.Algebra.Module.Projective.Schanuel
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.RingTheory.Ideal.Colon
import TauCeti.RingTheory.Ideal.MinimalPrime.Localization
import TauCeti.RingTheory.Length
import TauCeti.RingTheory.KrullDimension.Regular
import TauCeti.Order.KrullDimension
import TauCeti.RingTheory.TensorProduct.IsBaseChange
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Data.Finsupp.Multiset
import TauCeti.Topology.LocallyConstant.Fiber
import TauCeti.LinearAlgebra.Dual.Basic
import TauCeti.LinearAlgebra.Finsupp.Supported
import TauCeti.Topology.LocallyConstant.Basic
import TauCeti.RingTheory.Adjoin.Polynomial.Basic
import TauCeti.Algebra.Ring.NegOnePow
import TauCeti.Algebra.BigOperators.Finprod
import TauCeti.Data.Finsupp.Order
import TauCeti.Data.Finsupp.MapDomain
import TauCeti.Algebra.Polynomial.DivX
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Algebra.Group.Prod
import TauCeti.Algebra.Algebra.Operations
import TauCeti.LinearAlgebra.Span.Basic
import TauCeti.LinearAlgebra.Dual.Lemmas
import TauCeti.Algebra.Ring.Subgroup
import TauCeti.Algebra.Ring.Units
import TauCeti.RingTheory.GradedAlgebra.DirectSum
import TauCeti.Algebra.Module.Submodule.Pointwise
import TauCeti.Algebra.Module.Submodule.Map
import TauCeti.Algebra.GradedFunLike

/-!
# Examples: numerical intersection numbers of real classes

Let `X = C ×_k C'` be a projective surface with fibre classes `a = [{P} × C']` and
`b = [C × {P'}]` over rational points, for instance the two rulings of `ℙ¹ ×_k ℙ¹`. Then
`(a²) = (b²) = 0` and `(a · b) = 1`, so the real class `√2 a + b` has self-intersection `2√2` and
`a + b` has self-intersection `2`, although no diagonal term contributes. The formal combination
`[a] + [b] - [a ⊗ b]`, which represents `0`, has self-intersection `0`.

On `ℙ¹` the real class `-𝒪(1)` has degree `-1`.
-/

public section

open CategoryTheory AlgebraicGeometry TauCeti TauCeti.AlgebraicGeometry LineBundleClass

universe u

variable (k : Type u) [Field k]

/-! ### Two isotropic classes meeting once -/

section Surface

variable {X : Scheme.{u}} [X.Over (Spec (.of k))]

variable {a b : LineBundleClass X} (haa : eulerIntersectionNumber k ![a, a] = 0)
  (hbb : eulerIntersectionNumber k ![b, b] = 0) (hab : eulerIntersectionNumber k ![a, b] = 1)

include haa hbb hab

/-- `((√2 a + b)²) = 2 √2`. -/
example :
    formalEulerIntersectionForm k (fun _ : Fin 2 ↦ .single a √2 + .single b 1) = 2 * √2 := by
  simp [formalEulerIntersectionForm_single_add_single, haa, hbb, hab]

/-- `((a + b)²) = 2`, from the two terms off the diagonal. -/
example :
    formalEulerIntersectionForm k (fun _ : Fin 2 ↦ .single a 1 + .single b 1) = 2 := by
  simp [formalEulerIntersectionForm_single_add_single, haa, hbb, hab]

omit haa hbb hab in
/-- The formal relation `[a] + [b] - [a ⊗ b]` has self-intersection zero on a proper scheme of
dimension at most two, whatever the numbers of `a` and `b` are. -/
example [IsProper (X ↘ Spec (.of k))] (hX : topologicalKrullDim X ≤ Fintype.card (Fin 2)) :
    formalEulerIntersectionForm k
      (fun _ : Fin 2 ↦ (.single a 1 + .single b 1 - .single (a * b) 1 : LineBundleClass X →₀ ℝ)) =
        0 := by
  rw [formalEulerIntersectionForm_eq_of_formalToRealPicard_eq k hX (η := 0)
    fun _ ↦ by simp [TensorProduct.tmul_add]]
  exact (formalEulerIntersectionForm k).map_zero

/-- The class of `a ⊗ b` is `a + b`, so it has the same self-intersection `2`. -/
example [IsProper (X ↘ Spec (.of k))] (hX : topologicalKrullDim X ≤ Fintype.card (Fin 2)) :
    formalEulerIntersectionForm k
      (fun _ : Fin 2 ↦ (.single (a * b) 1 : LineBundleClass X →₀ ℝ)) = 2 := by
  rw [formalEulerIntersectionForm_eq_of_formalToRealPicard_eq k hX
    (η := fun _ ↦ .single a 1 + .single b 1)
    fun _ ↦ by simp [TensorProduct.tmul_add]]
  simp [formalEulerIntersectionForm_single_add_single, haa, hbb, hab]

end Surface

/-! ### Products of curves -/

/-- On a product `C ×_k C'` of curves that is projective of dimension at most two, for instance
`ℙ¹ ×_k ℙ¹`, the fibre classes `a` and `b` over rational points of the two factors have
`((√2 a + b)²) = 2 √2` and `((a + b)²) = 2`. -/
example {X C C' : Scheme.{u}} [X.Over (Spec (.of k))] [X.IsProjectiveOver k]
    [C.Over (Spec (.of k))] [C'.Over (Spec (.of k))] {f : X ⟶ C} {g : X ⟶ C'}
    (h : IsPullback f g (C ↘ Spec (.of k)) (C' ↘ Spec (.of k))) [g.IsOver (Spec (.of k))]
    (hX : topologicalKrullDim X ≤ 2) (hC : topologicalKrullDim C ≤ 1)
    (hC' : topologicalKrullDim C' ≤ 1)
    {I : C.IdealSheafData} [IsIso (I.subschemeι ≫ C ↘ Spec (.of k))]
    {I' : C'.IdealSheafData} [IsIso (I'.subschemeι ≫ C' ↘ Spec (.of k))]
    (hI : I.IsEffectiveCartier) (hI' : I'.IsEffectiveCartier)
    (hF : (I.comap f).IsEffectiveCartier) (hF' : (I'.comap g).IsEffectiveCartier) :
    let a := (LineBundleClass.mk hF.toInvertibleSheaf)⁻¹
    let b := (LineBundleClass.mk hF'.toInvertibleSheaf)⁻¹
    formalEulerIntersectionForm k (fun _ : Fin 2 ↦ .single a √2 + .single b 1) = 2 * √2 ∧
      formalEulerIntersectionForm k (fun _ : Fin 2 ↦ .single a 1 + .single b 1) = 2 := by
  intro a b
  have haa : eulerIntersectionNumber k ![a, a] = 0 := by
    rw [eulerIntersectionNumber_eq_classIntersectionNumber k hX,
      Chow.classIntersectionNumber_inv_mk_toInvertibleSheaf_self_eq_zero_of_isPullback k h hI hF
        hC']
  have hbb : eulerIntersectionNumber k ![b, b] = 0 := by
    rw [eulerIntersectionNumber_eq_classIntersectionNumber k hX,
      Chow.classIntersectionNumber_inv_mk_toInvertibleSheaf_self_eq_zero_of_isPullback k h.flip hI'
        hF' hC]
  have hab : eulerIntersectionNumber k ![a, b] = 1 := by
    rw [eulerIntersectionNumber_eq_classIntersectionNumber k hX,
      Chow.classIntersectionNumber_inv_mk_toInvertibleSheaf_comap_comap_eq_one_of_isPullback k h
        hI' hF hF' hC']
  constructor <;> simp [formalEulerIntersectionForm_single_add_single, haa, hbb, hab]

/-! ### Scaling, and a negative class on the projective line -/

/-- `((t ω)^r) = t^r (ω^r)` for every real `t`. -/
example {X : Scheme.{u}} [X.Over (Spec (.of k))] {r : ℕ} (t : ℝ) (ω : LineBundleClass X →₀ ℝ) :
    formalEulerIntersectionForm k (fun _ : Fin r ↦ t • ω) =
      t ^ r * formalEulerIntersectionForm k fun _ : Fin r ↦ ω := by
  simpa using (formalEulerIntersectionForm k).map_smul_univ (fun _ : Fin r ↦ t) fun _ ↦ ω

/-- The real class `-𝒪(1)` on `ℙ¹` has degree `-1`. -/
example : formalEulerIntersectionForm k
    (fun _ : Fin 1 ↦ .single (projectiveLine.twistingSheafClass k 1) (-1)) = -1 := by
  rw [formalEulerIntersectionForm_single, projectiveLine.eulerIntersectionNumber_twistingSheafClass]
  simp
