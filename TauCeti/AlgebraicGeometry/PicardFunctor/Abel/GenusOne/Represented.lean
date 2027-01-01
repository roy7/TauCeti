/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Axel Delaval, Jie Xu, Shitan Xu
-/
module

public import TauCeti.AlgebraicGeometry.PicardFunctor.Abel.GenusOne.Basic
public import TauCeti.AlgebraicGeometry.PicardFunctor.Abel.Represented
public import TauCeti.AlgebraicGeometry.Scheme.Normal
import TauCeti.AlgebraicGeometry.Cohomology.FlatBaseChange
import TauCeti.AlgebraicGeometry.GroupScheme.Separated
import TauCeti.AlgebraicGeometry.Morphisms.Integral.FieldPoints
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.GeometricallyIntegral
import TauCeti.AlgebraicGeometry.PicardFunctor.Abel.Finite
import TauCeti.AlgebraicGeometry.Curves.Picard.Smooth
import TauCeti.AlgebraicGeometry.Scheme.Regular.Scheme
import TauCeti.CategoryTheory.Monoidal.Cartesian.Grp.RepresentableBy
import TauCeti.CategoryTheory.Yoneda
public import TauCeti.AlgebraicGeometry.Pullback.FirstProjection
import TauCeti.CategoryTheory.Comma.Over
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.Algebra
import TauCeti.AlgebraicGeometry.PicardFunctor.Abel.PointSeparation
import TauCeti.AlgebraicGeometry.RationalPoint.PointSeparation
import TauCeti.AlgebraicGeometry.Morphisms.Integral.Normal
import TauCeti.AlgebraicGeometry.RationalPoint.IdealSheaf
import TauCeti.AlgebraicGeometry.Curves.Picard.Thickening
import TauCeti.AlgebraicGeometry.LineBundle.Thickening
import TauCeti.CategoryTheory.Sites.NonabelianCohomology.Abelian.GrpObj
import TauCeti.AlgebraicGeometry.PicardFunctor.Degree.AtPoint
import TauCeti.AlgebraicGeometry.PicardFunctor.MultiplicativeAbel
import TauCeti.AlgebraicGeometry.PicardFunctor.PicZero.BaseChange
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Degree.One
import TauCeti.AlgebraicGeometry.RationalPoint.Degree
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.ZeroLocus
import TauCeti.AlgebraicGeometry.PicardFunctor.Rigidified.Sheaf
import TauCeti.AlgebraicGeometry.PicardFunctor.Rigidified.Descent
import TauCeti.AlgebraicGeometry.LineBundle.LocalRing
import TauCeti.AlgebraicGeometry.LineBundle.FieldExtension
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.PointSeparation
import TauCeti.AlgebraicGeometry.WeilDivisor.AbelJacobi.DegreeSplitting
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.FormallySmooth
import TauCeti.AlgebraicGeometry.LineBundle.BaseChange
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Degree.EulerCharacteristic
import TauCeti.AlgebraicGeometry.IdealSheaf.EulerCharacteristic
import TauCeti.AlgebraicGeometry.IdealSheaf.MayerVietoris
import TauCeti.AlgebraicGeometry.Limits.Pushout
import TauCeti.AlgebraicGeometry.VectorBundle.Affine.Semilocal
import TauCeti.AlgebraicGeometry.IdealSheaf.Tensor.Sequence
import TauCeti.AlgebraicGeometry.IdealSheaf.Rank
import TauCeti.AlgebraicGeometry.Morphisms.ClosedImmersion.Rank
import TauCeti.AlgebraicGeometry.Curves.Degree.Basic
import TauCeti.AlgebraicGeometry.Pullback.FieldValued
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Finite
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Pullback
import TauCeti.AlgebraicGeometry.LineBundle.LocalBasis
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.FinitePresentation
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.Restrict
import TauCeti.RingTheory.Smooth.Section
import TauCeti.RingTheory.Unramified.Section.Basic
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.TensorProduct
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Stalk
import TauCeti.AlgebraicGeometry.Morphisms.Flat.NonZeroDivisors
import TauCeti.AlgebraicGeometry.Cohomology.Proper.Induction
import TauCeti.AlgebraicGeometry.VectorBundle.Affine.Basic
import TauCeti.AlgebraicGeometry.Modules.Tilde.Dual
import TauCeti.AlgebraicGeometry.VectorBundle.ProjectionFormula
import TauCeti.AlgebraicGeometry.Cohomology.Biproduct
import TauCeti.RingTheory.Flat.QuotientRegular
import TauCeti.AlgebraicGeometry.Curves.Genus.BaseChange
import TauCeti.AlgebraicGeometry.Scheme.Sections.BaseChange
import TauCeti.CategoryTheory.Sites.SheafCohomology.MayerVietoris
import TauCeti.AlgebraicGeometry.Curves.AffineCover
import TauCeti.AlgebraicGeometry.Curves.TwoChartModel.Classification
import TauCeti.AlgebraicGeometry.Curves.TwoChartModel.AlgHom
import TauCeti.AlgebraicGeometry.Birational.AlgHom
import TauCeti.AlgebraicGeometry.Birational.RationalMap.ValuationRing
import TauCeti.AlgebraicGeometry.Birational.RationalMap.Basic
import TauCeti.FieldTheory.FunctionField.HolomorphyRing.Extension
import TauCeti.AlgebraicGeometry.Curves.TwoChartModel.Curve
import TauCeti.AlgebraicGeometry.Curves.TwoChartModel.Proper
import TauCeti.AlgebraicGeometry.Curves.TwoChartModel.Separated
import TauCeti.AlgebraicGeometry.Gluing.Separated
import TauCeti.AlgebraicGeometry.Curves.TwoChartModel.UniversallyClosed
import TauCeti.AlgebraicGeometry.Gluing.Pushout
import TauCeti.FieldTheory.FunctionField.HolomorphyRing.Localization
import TauCeti.RingTheory.Localization.Subalgebra.Membership
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.SerreDuality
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
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.Place
import TauCeti.AlgebraicGeometry.Scheme.Place.Injective
import TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.Germ
import TauCeti.AlgebraicGeometry.Cohomology.Flasque
import TauCeti.Topology.LocallyFinsupp.Finsupp
import TauCeti.FieldTheory.FunctionField.Place.Extension.Existence
import TauCeti.FieldTheory.FunctionField.AffineModel.IntegralClosure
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
import TauCeti.FieldTheory.FunctionField.Place.Extension.Fibre
import TauCeti.FieldTheory.FunctionField.Place.Extension.Degree
import TauCeti.FieldTheory.FunctionField.RiemannRoch.DegreeZero
import TauCeti.AlgebraicGeometry.WeilDivisor.Principal.Congr
import TauCeti.FieldTheory.FunctionField.RiemannRoch.Principal
import TauCeti.FieldTheory.FunctionField.Place.Zeros
import TauCeti.AlgebraicGeometry.WeilDivisor.Degree.Order
import TauCeti.AlgebraicGeometry.Curves.Smooth.Basic
import TauCeti.AlgebraicGeometry.ValuativeCriterion
import TauCeti.FieldTheory.FunctionField.Place.Existence
import TauCeti.FieldTheory.FunctionField.Place.Approximation
import TauCeti.FieldTheory.FunctionField.Place.Degree
import TauCeti.FieldTheory.IntermediateField.Adjoin.Inv
import TauCeti.FieldTheory.FunctionField.Place.OfValuationSubring
import TauCeti.Algebra.Polynomial.CommonXPower
import TauCeti.RingTheory.Valuation.Polynomial.LocalSubring
import TauCeti.Algebra.Homology.Functor.Resolution
import TauCeti.NumberTheory.FrobeniusNumber
import TauCeti.Algebra.Category.Ring.Pullback.Units
import TauCeti.Algebra.Category.MonCat.Pullback
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Ideal.Kernel
import TauCeti.CategoryTheory.Sites.IsSheafFor
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Flasque
import TauCeti.Topology.Sheaves.Flasque.Basic
import TauCeti.CategoryTheory.Sites.SheafCohomology.LongExactSequence
import TauCeti.Topology.ContinuousMap.Sigma
import TauCeti.Algebra.Category.Grp.Basic
import TauCeti.FieldTheory.FunctionField.Place.RatFunc.Order
import TauCeti.LinearAlgebra.Dimension.Tower
import TauCeti.RingTheory.Valuation.IsTrivialOn
import TauCeti.RingTheory.Polynomial.HeightOneSpectrum
import TauCeti.RingTheory.OrderOfVanishing.Basic
import TauCeti.Algebra.Category.ModuleCat.FiniteProjective.Dualizable
import TauCeti.RingTheory.Valuation.Approximation
import TauCeti.RingTheory.DedekindDomain.AdicValuation.Basic
import TauCeti.Topology.Sheaves.Homeomorph
import TauCeti.AlgebraicGeometry.Morphisms.ClosedImmersion.FinitePresentation
import TauCeti.AlgebraicGeometry.GroupScheme.Torsor
import TauCeti.AlgebraicGeometry.Descent.Representable
import TauCeti.CategoryTheory.Monoidal.Mod.Faithful
import TauCeti.CategoryTheory.Sites.NonabelianCohomology.PreTorsor
import TauCeti.CategoryTheory.Limits.Types.Sections
import TauCeti.AlgebraicGeometry.Scheme.FunctionField
import TauCeti.RingTheory.Smooth.KrullDimension
import TauCeti.RingTheory.Jacobson.FiniteType
import TauCeti.RingTheory.RegularLocalRing.UniqueFactorization
import TauCeti.AlgebraicGeometry.Descent.Fpqc
import TauCeti.AlgebraicGeometry.LineBundle.RelativelyAmple
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Submodule
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Submodule
import TauCeti.AlgebraicGeometry.LineBundle.Stalk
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
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.AlgebraicGeometry.Morphisms.QuasiCompact
import TauCeti.CategoryTheory.EffectiveEpi.Refinement
import TauCeti.AlgebraicGeometry.Descent.QuasiAffine
import TauCeti.AlgebraicGeometry.Descent.Gluing
import TauCeti.AlgebraicGeometry.Morphisms.Flat.StructureSheaf
import TauCeti.AlgebraicGeometry.Geometrically.GlobalSections
import TauCeti.AlgebraicGeometry.Geometrically.FunctionField
import TauCeti.FieldTheory.FunctionField.ConstantExtension.TensorProduct
import TauCeti.FieldTheory.FunctionField.ConstantExtension.Basis
import TauCeti.FieldTheory.FunctionField.ConstantExtension.Basic
import TauCeti.FieldTheory.FunctionField.ConstantField
import TauCeti.AlgebraicGeometry.Descent.Proper
import TauCeti.AlgebraicGeometry.Sites.Big.Representability
import TauCeti.AlgebraicGeometry.Cover.Directed
import TauCeti.CategoryTheory.Adjunction.Representable
import TauCeti.CategoryTheory.EffectiveEpi.Representable
import TauCeti.AlgebraicGeometry.Descent.MorphismProperty
import TauCeti.AlgebraicGeometry.Descent.Invariants
import TauCeti.CategoryTheory.EffectiveEpi.Descent.Basic
import TauCeti.AlgebraicGeometry.RelativeSpec.Affine
import TauCeti.AlgebraicGeometry.Modules.Algebra.Pushforward.Basic
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Pushforward.Finite
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.FiniteType
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Images
import TauCeti.AlgebraicGeometry.Modules.Restriction.FiniteType
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Pushforward.QuasiSeparated
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Descent
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.RingTheory.RegularLocalRing.Normal
import TauCeti.RingTheory.CohenMacaulay.Normal
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Generator
import TauCeti.RingTheory.IntegralClosure.LocalRing
import TauCeti.RingTheory.Ideal.Annihilator
import TauCeti.RingTheory.SerreCondition.Localization
import TauCeti.RingTheory.Valuation.LinearIndependent
import TauCeti.RingTheory.Valuation.AbsoluteValue
import TauCeti.RingTheory.Valuation.Polynomial.Basic
import TauCeti.CategoryTheory.Pi.Basic
import TauCeti.CategoryTheory.Monoidal.Closed.Kernels
import TauCeti.RingTheory.IntegralClosure.IntegrallyClosed
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.StandardSmooth
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.AlgebraicGeometry.Scheme.IntegrallyClosed
import TauCeti.FieldTheory.AlgebraicClosure
import TauCeti.FieldTheory.Minpoly.IsIntegrallyClosedIn
import TauCeti.RingTheory.DiscreteValuationRing.IntegrallyClosed
import TauCeti.CategoryTheory.EquivalenceRelation
import TauCeti.CategoryTheory.Monoidal.Cartesian.Mod
import TauCeti.AlgebraicGeometry.Sites.FppfAlgClosed
import TauCeti.AlgebraicGeometry.RationalPoint.Basic
import TauCeti.RingTheory.AlgebraicIndependent.TranscendenceBasis
import TauCeti.Algebra.Group.FreeAbelianCharacter
import TauCeti.AlgebraicGeometry.Pullback.SpecMap
import TauCeti.CategoryTheory.Monoidal.Cartesian.Basic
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
import TauCeti.FieldTheory.RatFunc.Transcendental
import TauCeti.FieldTheory.IntermediateField.Adjoin.Transcendental
import TauCeti.FieldTheory.IntermediateField.LinearDisjoint
import TauCeti.LinearAlgebra.LinearIndependent.Algebra
import TauCeti.RingTheory.AlgebraTower
import TauCeti.RingTheory.Algebraic.LinearIndependent
import TauCeti.FieldTheory.IntermediateField.FieldRange
import TauCeti.FieldTheory.SeparableDegree
import TauCeti.RingTheory.Localization.FractionRing
import TauCeti.AlgebraicGeometry.IdealSheaf.Affine
import TauCeti.AlgebraicGeometry.Sites.Fpqc
import TauCeti.AlgebraicGeometry.Sites.Etale.Subcanonical
import TauCeti.AlgebraicGeometry.Sites.Etale.Over.Basic
import TauCeti.AlgebraicGeometry.Morphisms.UniversallyInjective.Basic
import TauCeti.CategoryTheory.Sites.Equivalence
import TauCeti.AlgebraicGeometry.Sites.Fppf.Covering
import TauCeti.CategoryTheory.Sites.ComparableTopologies
import TauCeti.CategoryTheory.Monoidal.Cartesian.Mon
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
import TauCeti.AlgebraicGeometry.Morphisms.Affine.BaseChange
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
import TauCeti.CategoryTheory.Sites.Over.Basic
import TauCeti.CategoryTheory.Sites.Canonical
import TauCeti.Topology.Category.TopCat.Opens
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
import TauCeti.CategoryTheory.Limits.Shapes.Pullback.EqToHom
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
import TauCeti.RingTheory.Polynomial.Resultant.AdjoinRoot
import TauCeti.RingTheory.Polynomial.Resultant.Basic
import TauCeti.RingTheory.MvPolynomial.Ideal
import TauCeti.RingTheory.Polynomial.Ideal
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
import TauCeti.Algebra.Module.Projective.Schanuel
import TauCeti.CategoryTheory.Sites.LocallyBijective
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.RingTheory.Ideal.Colon
import TauCeti.RingTheory.Ideal.MinimalPrime.Localization
import TauCeti.RingTheory.Localization.Ideal
import TauCeti.RingTheory.Length
import TauCeti.RingTheory.KrullDimension.Regular
import TauCeti.Order.KrullDimension
import TauCeti.RingTheory.Localization.Annihilator
import TauCeti.RingTheory.TensorProduct.IsBaseChange
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Data.Finsupp.Multiset
import TauCeti.RingTheory.Polynomial.DegreeLT
import TauCeti.Topology.LocallyConstant.Fiber
import TauCeti.Topology.LocallyConstant.Basic
import TauCeti.Algebra.Ring.NegOnePow
import TauCeti.Algebra.BigOperators.Finprod
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Algebra.Polynomial.LinearFactor.Basic
import TauCeti.Algebra.Group.Prod
import TauCeti.LinearAlgebra.Span.Basic
import TauCeti.LinearAlgebra.Dual.Lemmas
import TauCeti.Algebra.Ring.Subgroup
import TauCeti.Algebra.Ring.Units
import TauCeti.RingTheory.GradedAlgebra.DirectSum
import TauCeti.Algebra.Module.Submodule.Pointwise
import TauCeti.Algebra.Module.Submodule.Map
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# The represented Abel–Jacobi isomorphism in genus one

For a pointed smooth proper geometrically connected curve of genus one over a field, the
Abel–Jacobi morphism into a representative of the degree-zero Picard fppf sheaf is an
isomorphism if the representative is normal or locally of finite type over the field.

## Main results

* `exists_comp_abelJacobi_eq_of_genus_le_one`: a field-valued point lifts along Abel–Jacobi over any
  base scheme if its fibre has genus at most one.
* `isIso_abelJacobi_of_genus_eq_one`: the normal representative case.
* `isIso_abelJacobi_of_genus_eq_one_of_locallyOfFiniteType`: the representative locally of
  finite type case.

## References

* J. S. Milne, *Jacobian Varieties*, Section 2.
-/

public section

open AlgebraicGeometry CategoryTheory Limits Opposite Module
open scoped TauCeti.AlgebraicGeometry.PullbackFirstProjection
  TauCeti.AlgebraicGeometry.FieldValuedPullback

universe u

namespace TauCeti.AlgebraicGeometry

/-- A field-valued point of a degree-zero Picard representative lifts through the Abel–Jacobi
morphism if the fibre over its image in the base has genus at most one. -/
theorem exists_comp_abelJacobi_eq_of_genus_le_one {S X : Scheme.{u}} (f : X ⟶ S)
    [IsProper f] [SmoothOfRelativeDimension 1 f] [GeometricallyConnected f]
    {x₀ : S ⟶ X} (hx₀ : x₀ ≫ f = 𝟙 S) {J : Over S}
    (hPic : ((relativePicardDegreeZeroFppfSheaf f).obj ⋙ forget AddCommGrpCat).RepresentableBy J)
    {K : Type u} [Field K] (y : Spec (.of K) ⟶ J.left)
    (hg : finrank K
      (Scheme.Modules.Cohomology (InvertibleSheaf.trivial (pullback (y ≫ J.hom) f)).obj 1) ≤ 1) :
    ∃ x : Spec (.of K) ⟶ X, x ≫ (abelJacobi f hx₀ hPic).left = y := by
  let q : Over.mk (y ≫ J.hom) ⟶ J := Over.homMk y rfl
  obtain ⟨x, hx⟩ :=
    (Functor.RepresentableBy.uliftYoneda (Over.mk f)).exists_comp_eq_of_homEquiv_comp
      hPic (abelJacobiMapToPicZeroFppf f hx₀) (abelJacobi f hx₀ hPic)
      (fun x ↦ by
        rw [Functor.RepresentableBy.uliftYoneda_homEquiv_apply]
        exact homEquiv_comp_abelJacobi f hx₀ hPic x) q
      (abelJacobiMapToPicZeroFppf_app_surjective_of_genus_le_one f hx₀ (y ≫ J.hom) hg)
  exact ⟨x.left, congrArg (fun z ↦ z.left) hx⟩

variable {k : Type u} [Field k] (X : Scheme.{u}) [X.Over (Spec (.of k))]
  [IsProper (X ↘ Spec (.of k))] [SmoothOfRelativeDimension 1 (X ↘ Spec (.of k))]
  [GeometricallyConnected (X ↘ Spec (.of k))]

local notation "f" => (X ↘ Spec (CommRingCat.of k))

variable {x₀ : Spec (.of k) ⟶ X} (hx₀ : x₀ ≫ (X ↘ Spec (.of k)) = 𝟙 _)

variable {J : Over (Spec (.of k))}
  (hPic : ((relativePicardDegreeZeroFppfSheaf (X ↘ Spec (.of k))).obj ⋙
    forget AddCommGrpCat).RepresentableBy J)

/-- For a pointed smooth proper geometrically connected curve of genus one over a field,
the Abel–Jacobi map to any normal degree-zero Picard representative is an
isomorphism. -/
theorem isIso_abelJacobi_of_genus_eq_one [IsNormalScheme J.left]
    (hg : finrank k (Scheme.Modules.Cohomology (InvertibleSheaf.trivial X).obj 1) = 1) :
    IsIso (abelJacobi f hx₀ hPic).left := by
  have : IsIntegral X := GeometricallyIntegral.isIntegral_of_subsingleton f
  have : IsIntegral (Over.mk f).left := inferInstanceAs (IsIntegral X)
  have := QuasiCompact.compactSpace_of_compactSpace f
  have := quasiSeparatedSpace_of_quasiSeparated f
  have hgenus (K : Type u) [Field K] (ξ : Spec (.of K) ⟶ Spec (.of k)) :
      finrank K (Scheme.Modules.Cohomology (InvertibleSheaf.trivial (pullback ξ f)).obj 1) = 1 :=
    (finrank_cohomology_trivial_pullback k K ξ 1).trans hg
  let := CommGrpObj.ofRepresentableBy J _ hPic.toMultiplicative
  have : IsSeparated J.hom := isSeparated_of_grpObj J
  have := isFinite_abelJacobi f hx₀ hPic fun K _ ξ ↦
    Module.nontrivial_of_finrank_eq_succ (hgenus K ξ)
  exact (abelJacobi f hx₀ hPic).left.isIso_of_isIntegralHom_of_fieldValuedPoint_lifts
    (fun K _ y ↦ exists_comp_abelJacobi_eq_of_genus_le_one f hx₀ hPic y (hgenus K (y ≫ J.hom)).le)

/-- For a pointed smooth proper geometrically connected genus-one curve over a field, the
Abel–Jacobi morphism to a degree-zero Picard representative locally of finite type
is an isomorphism. -/
theorem isIso_abelJacobi_of_genus_eq_one_of_locallyOfFiniteType
    [LocallyOfFiniteType J.hom]
    (hg : finrank k (Scheme.Modules.Cohomology (InvertibleSheaf.trivial X).obj 1) = 1) :
    IsIso (abelJacobi f hx₀ hPic).left := by
  let D := hPic.ofIso (relativePicardDegreeZeroFppfSheafIso f)
  let : HasPicardComponent f 0 := D.isRepresentable
  let e := D.uniqueUpToIso (picardComponentRepresentableBy f 0)
  have hcomp : e.inv.left ≫ J.hom = (picardComponent f 0).hom := Over.w e.inv
  have : LocallyOfFiniteType (picardComponent f 0).hom := hcomp ▸ inferInstance
  have : Smooth (picardComponent f 0).hom := smooth_picardComponent_zero_of_geometricallyConnected f
  have he : e.hom.left ≫ (picardComponent f 0).hom = J.hom := Over.w e.hom
  have : Smooth J.hom := he ▸ inferInstance
  have : IsRegular J.left := IsRegular.of_smooth J.hom
  exact isIso_abelJacobi_of_genus_eq_one X hx₀ hPic hg

end TauCeti.AlgebraicGeometry
