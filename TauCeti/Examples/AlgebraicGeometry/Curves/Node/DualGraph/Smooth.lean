/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.Curves.Node.DualGraph.Smooth
public import TauCeti.AlgebraicGeometry.Cohomology.ProjectiveLine.Basic
public import TauCeti.AlgebraicGeometry.Curves.ProjectiveLine.Basic
public import TauCeti.AlgebraicGeometry.Curves.ProjectiveLine.Prestable
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.Algebra
import TauCeti.AlgebraicGeometry.Curves.Node.Normalization.Basic
import TauCeti.AlgebraicGeometry.Curves.Node.Blowup
import TauCeti.AlgebraicGeometry.Curves.Node.FiniteEtale
import TauCeti.RingTheory.Node.TangentCone
import TauCeti.RingTheory.Node.ExceptionalFiber
import TauCeti.RingTheory.Node.PlaneCurve
import TauCeti.AlgebraicGeometry.Curves.Node.Fiber
import TauCeti.RingTheory.Node.Hessian
import TauCeti.RingTheory.Node.Cotangent.Basic
import TauCeti.AlgebraicGeometry.Curves.SingularLocus.Smooth
import TauCeti.RingTheory.Syntomic.FittingIdeal
import TauCeti.RingTheory.Smooth.CotangentRank
import TauCeti.AlgebraicGeometry.Curves.Node.Locality
import TauCeti.AlgebraicGeometry.Curves.Node.SingularLocus
import TauCeti.AlgebraicGeometry.Curves.Node.Basic
import TauCeti.RingTheory.Node.Differential
import TauCeti.RingTheory.Node.Derivation
import TauCeti.AlgebraicGeometry.Curves.SingularLocus.Etale
import TauCeti.AlgebraicGeometry.Blowup.Modification
import TauCeti.AlgebraicGeometry.Blowup.Pullback
import TauCeti.AlgebraicGeometry.Blowup.ExceptionalDivisor
import TauCeti.AlgebraicGeometry.Blowup.Restriction
import TauCeti.AlgebraicGeometry.Blowup.BaseChange
import TauCeti.AlgebraicGeometry.Blowup.AwayFromCenter
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ReesAlgebra
import TauCeti.AlgebraicGeometry.RelativeProj.Proper
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.GradedAlgebra.SymmetricAlgebra.Sections
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.GradedAlgebra.Sections
import TauCeti.AlgebraicGeometry.RelativeProj.ClosedImmersion
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.GradedAlgebra.SymmetricAlgebra.Surjective
import TauCeti.RingTheory.GradedAlgebra.Degree.One
import TauCeti.AlgebraicGeometry.Modules.SymmetricPower.Affine
import TauCeti.AlgebraicGeometry.Modules.SymmetricPower.Localization
import TauCeti.AlgebraicGeometry.Modules.Tilde.Presheaf
import TauCeti.AlgebraicGeometry.Modules.SymmetricPower.Restriction
import TauCeti.AlgebraicGeometry.Modules.Pullback.Comparison
import TauCeti.AlgebraicGeometry.Modules.GradedAlgebra.Localization
import TauCeti.RingTheory.FittingIdeal.LocalRing
import TauCeti.AlgebraicGeometry.Modules.Pullback.Monoidal.Composition
import TauCeti.AlgebraicGeometry.Modules.Pullback.Monoidal.Identity
import TauCeti.AlgebraicGeometry.IdealSheaf.Conductor.Cohomology
import TauCeti.AlgebraicGeometry.IdealSheaf.Conductor.Cokernel
import TauCeti.AlgebraicGeometry.Modules.StructureSheafSequence.Basic
import TauCeti.RingTheory.Flat.Annihilator
import TauCeti.RingTheory.Localization.Away.CommonIdeal
import TauCeti.AlgebraicGeometry.Normalization.Modification
import TauCeti.RingTheory.Adjoin.Inverse
import TauCeti.AlgebraicGeometry.Curves.TwoChartModel.FiniteMap
import TauCeti.AlgebraicGeometry.Normalization.IsIso
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Pullback
import TauCeti.AlgebraicGeometry.LineBundle.LocalBasis
import TauCeti.AlgebraicGeometry.Modules.FittingIdeal.Pullback
import TauCeti.AlgebraicGeometry.Modules.Differentials.Spec
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.SchematicDensity
import TauCeti.AlgebraicGeometry.Morphisms.Flat.NonZeroDivisors
import TauCeti.AlgebraicGeometry.Curves.Finite
import TauCeti.AlgebraicGeometry.Curves.Morphism
import TauCeti.AlgebraicGeometry.Modules.SchemeTheoreticSupport
import TauCeti.AlgebraicGeometry.Modules.LocallyBijective
import TauCeti.AlgebraicGeometry.Cohomology.ProjectiveSpace.Vanishing
import TauCeti.AlgebraicGeometry.Cohomology.ProjectiveSpectrum
import TauCeti.AlgebraicGeometry.Cohomology.FiniteCover
import TauCeti.AlgebraicGeometry.SpecialFiber.Basic
import TauCeti.AlgebraicGeometry.Cohomology.SectionsQuotient.Linear
import TauCeti.AlgebraicGeometry.Cohomology.MayerVietoris
import TauCeti.CategoryTheory.Sites.SheafCohomology.MayerVietoris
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
import TauCeti.AlgebraicGeometry.Cohomology.Affine
import TauCeti.Topology.Sheaves.Cech.Basic
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Exact
import TauCeti.AlgebraicTopology.CechNerve.Basic
import TauCeti.AlgebraicTopology.CosimplicialObject.Homotopy
import TauCeti.CategoryTheory.Limits.FormalCoproducts.Cech
import TauCeti.AlgebraicGeometry.Scheme.Place.Proper
import TauCeti.AlgebraicGeometry.Scheme.Place.Injective
import TauCeti.FieldTheory.FunctionField.Place.Extension.Existence
import TauCeti.FieldTheory.FunctionField.AffineModel.IntegralClosure
import TauCeti.FieldTheory.FunctionField.AffineModel.Prime
import TauCeti.FieldTheory.FunctionField.RiemannRoch.Genus
import TauCeti.FieldTheory.FunctionField.Divisor.ProductFormula
import TauCeti.AlgebraicGeometry.WeilDivisor.PicZeroQuotient
import TauCeti.FieldTheory.FunctionField.RiemannRoch.Principal
import TauCeti.FieldTheory.FunctionField.Place.Zeros
import TauCeti.AlgebraicGeometry.WeilDivisor.Degree.Order
import TauCeti.AlgebraicGeometry.WeilDivisor.Order
import TauCeti.AlgebraicGeometry.Curves.Smooth.Basic
import TauCeti.AlgebraicGeometry.Normalization.Finite
import TauCeti.AlgebraicGeometry.ValuativeCriterion
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Proper
import TauCeti.FieldTheory.FunctionField.Place.Existence
import TauCeti.FieldTheory.FunctionField.Place.Approximation
import TauCeti.FieldTheory.FunctionField.Place.Degree
import TauCeti.FieldTheory.IntermediateField.Adjoin.Inv
import TauCeti.FieldTheory.FunctionField.Place.OfValuationSubring
import TauCeti.Algebra.Polynomial.CommonXPower
import TauCeti.RingTheory.Valuation.Polynomial.LocalSubring
import TauCeti.Algebra.Module.LocalizedModule.DirectSum
import TauCeti.Algebra.Homology.Functor.Resolution
import TauCeti.Algebra.Category.ModuleCat.Sheaf.SymmetricPower.Pullback.Stalk
import TauCeti.LinearAlgebra.SymmetricAlgebra.Localization
import TauCeti.Algebra.Category.ModuleCat.Sheaf.SymmetricPower.Stalk
import TauCeti.Algebra.Category.ModuleCat.Sheaf.SymmetricPower.Sections
import TauCeti.Algebra.Category.ModuleCat.Sheaf.SymmetricPower.Restriction
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Ideal.Kernel
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Pushforward.Comparison
import TauCeti.CategoryTheory.Sites.IsSheafFor
import TauCeti.CategoryTheory.Sites.SheafCohomology.LongExactSequence
import TauCeti.Algebra.Category.ModuleCat.Presheaf.SymmetricPower.Stalk
import TauCeti.Algebra.Category.ModuleCat.SymmetricPower.RestrictScalars
import TauCeti.Algebra.Category.ModuleCat.Monoidal.GradedRing
import TauCeti.Algebra.Category.ModuleCat.Monoidal.Basic
import TauCeti.Algebra.Category.ModuleCat.Differentials.Presheaf
import TauCeti.LinearAlgebra.Dimension.Tower
import TauCeti.RingTheory.Valuation.IsTrivialOn
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Smooth
import TauCeti.RingTheory.Valuation.Approximation
import TauCeti.RingTheory.DedekindDomain.AdicValuation.Basic
import TauCeti.CategoryTheory.Comma.Over.Aut
import TauCeti.AlgebraicGeometry.Scheme.FunctionField
import TauCeti.RingTheory.Syntomic.Localization
import TauCeti.RingTheory.Syntomic.Composition
import TauCeti.RingTheory.Syntomic.Smooth
import TauCeti.AlgebraicGeometry.Morphisms.StandardSyntomic
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.Regular
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.Locus.Basic
import TauCeti.RingTheory.Smooth.Jacobian
import TauCeti.RingTheory.LocalRing.Coordinates
import TauCeti.RingTheory.Kaehler.Hypersurface
import TauCeti.RingTheory.Derivation.Localization
import TauCeti.RingTheory.RegularLocalRing.UniqueFactorization
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Submodule
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Submodule
import TauCeti.CategoryTheory.Monoidal.EqToHom
import TauCeti.Algebra.Category.ModuleCat.Sheaf.InternalHom.Quasicoherent
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Invertible.Dual
import TauCeti.AlgebraicGeometry.LineBundle.Endomorphisms
import TauCeti.CategoryTheory.Core
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Invertible.TensorProduct.Closure
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Associator
import TauCeti.AlgebraicGeometry.Modules.Pullback.Identity
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Pullback.Identity
import TauCeti.CategoryTheory.Bicategory.Adjunction.Basic
import TauCeti.CategoryTheory.Monoidal.Action.Basic
import TauCeti.CategoryTheory.Monoidal.Skeleton
import TauCeti.AlgebraicGeometry.Modules.Pullback.GlobalSections
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.AlgebraicGeometry.Morphisms.QuasiCompact
import TauCeti.FieldTheory.FunctionField.ConstantField
import TauCeti.AlgebraicGeometry.Modules.Algebra.Pushforward.Basic
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.FiniteType
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Images
import TauCeti.AlgebraicGeometry.Modules.Restriction.FiniteType
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Pushforward.QuasiSeparated
import TauCeti.RingTheory.GradedAlgebra.FiniteType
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
import TauCeti.CategoryTheory.Monoidal.Closed.Kernels
import TauCeti.RingTheory.DiscreteValuationRing.FractionRing
import TauCeti.RingTheory.IntegralClosure.IntegrallyClosed
import TauCeti.AlgebraicGeometry.Morphisms.FinitePresentation.Basic
import TauCeti.RingTheory.FittingIdeal.Content
import TauCeti.RingTheory.GradedAlgebra.Homogeneous.Units
import TauCeti.Data.ZMod.Quotient.Group
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.StandardSmooth
import TauCeti.RingTheory.Kaehler.Conormal
import TauCeti.AlgebraicGeometry.Geometrically.Integral
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.AlgebraicGeometry.Morphisms.LocallyQuasiFinite
import TauCeti.AlgebraicGeometry.Scheme.IntegrallyClosed
import TauCeti.FieldTheory.AlgebraicClosure
import TauCeti.RingTheory.DiscreteValuationRing.IntegrallyClosed
import TauCeti.AlgebraicGeometry.RationalPoint.Basic
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ClosedImmersion
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Integral
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.KrullDimension
import TauCeti.AlgebraicGeometry.IrreducibleOfConnectedDomainStalk
import TauCeti.RingTheory.AlgebraicIndependent.TranscendenceBasis
import TauCeti.AlgebraicGeometry.Pullback.SpecMap
import TauCeti.RingTheory.Unramified.LocalRing
import TauCeti.RingTheory.QuasiFinite.Height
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
import TauCeti.Algebra.Homology.Linear
import TauCeti.RingTheory.Depth.Basic
import TauCeti.RingTheory.Ideal.AssociatedPrime.Localization
import TauCeti.RingTheory.Regular.LinearMap
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.RingTheory.Ideal.AssociatedPrime.Basic
import TauCeti.RingTheory.FittingIdeal.BaseChange
import TauCeti.RingTheory.FittingIdeal.Generators
import TauCeti.RingTheory.Kaehler.FormallyEtale
import TauCeti.RingTheory.Kaehler.Polynomial
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.FieldTheory.IntermediateField.Adjoin.Transcendental
import TauCeti.RingTheory.Algebraic.LinearIndependent
import TauCeti.FieldTheory.IntermediateField.FieldRange
import TauCeti.FieldTheory.SeparableDegree
import TauCeti.RingTheory.Ideal.MinimalPrime.Basic
import TauCeti.AlgebraicGeometry.IdealSheaf.Affine
import TauCeti.AlgebraicGeometry.Geometrically.Irreducible
import TauCeti.AlgebraicGeometry.Morphisms.Etale.Basic
import TauCeti.AlgebraicGeometry.Morphisms.FormallyUnramified.Basic
import TauCeti.RingTheory.Derivation.Ideal
import TauCeti.CategoryTheory.EqToHom
import TauCeti.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import TauCeti.CategoryTheory.Monoidal.Mon
import TauCeti.CategoryTheory.Monoidal.Grp.OfMap
import TauCeti.LinearAlgebra.SymmetricAlgebra.FiniteType
import TauCeti.RingTheory.Ideal.TensorProduct
import TauCeti.Algebra.Module.Submodule.LinearMap.Basic
import TauCeti.AlgebraicGeometry.Scheme.KrullDimension
import TauCeti.RingTheory.KrullDimension.Equidimensional
import TauCeti.RingTheory.Ideal.MinimalPrime.TensorProduct
import TauCeti.RingTheory.Ideal.GoingDown
import TauCeti.RingTheory.TensorProduct.IsDomain
import TauCeti.RingTheory.Localization.TensorProduct
import TauCeti.AlgebraicGeometry.IdealSheaf.Comap
import TauCeti.AlgebraicGeometry.IdealSheaf.Locality
import TauCeti.AlgebraicGeometry.Morphisms.Proper
import TauCeti.Topology.NoetherianSpace.ClosedPoints
import TauCeti.AlgebraicGeometry.Morphisms.Separated
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Rank
import TauCeti.RingTheory.Flat.Rank.Basic
import TauCeti.RingTheory.RingHom.FiniteLocallyFree
import TauCeti.AlgebraicGeometry.ResidueDegree
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Presentation
import TauCeti.AlgebraicGeometry.Morphisms.Finite.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.TargetLocal
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Basic
import TauCeti.CategoryTheory.MorphismProperty.Composition
import TauCeti.CategoryTheory.Endomorphism.Power.Basic
import TauCeti.RingTheory.Flat.Localization
import TauCeti.RingTheory.QuasiFinite.Basic
import TauCeti.RingTheory.LocalRing.Localization
import TauCeti.RingTheory.Artinian.Finrank
import TauCeti.RingTheory.IsTensorProduct.Pushout
import TauCeti.AlgebraicGeometry.Noetherian
import TauCeti.Topology.NoetherianSpace.ConnectedComponents
import TauCeti.AlgebraicGeometry.Modules.AffineGlobalSections
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Colimits
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Kernels
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Dualizable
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
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Restriction
import TauCeti.CategoryTheory.Monoidal.Rigid.Functor
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Restriction
import TauCeti.Algebra.Category.ModuleCat.Sheaf.ExtensionByZero
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.ObjectProperty.FullSubcategory
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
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
import TauCeti.CategoryTheory.Sites.ExactImageSieve
import TauCeti.Algebra.Homology.ShortComplex.FunctorCategory
import TauCeti.CategoryTheory.Sites.Abelian.LocallySurjective
import TauCeti.AlgebraicGeometry.Morphisms.OpenImmersion
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.Algebra.Category.ModuleCat.Presheaf.IsMonoidalW
import TauCeti.CategoryTheory.MorphismProperty.Colimits
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Square
import TauCeti.CategoryTheory.Skeletal
import TauCeti.LinearAlgebra.SymmetricAlgebra.Grading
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
import TauCeti.Topology.KrullDimension.Basic
import TauCeti.Algebra.Module.SpanRank
import TauCeti.LinearAlgebra.SymmetricAlgebra.Basic
import TauCeti.Algebra.Module.Projective.Schanuel
import TauCeti.LinearAlgebra.TensorProduct.Torsion
import TauCeti.LinearAlgebra.TensorProduct.Kernel
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.RingTheory.Ideal.Colon
import TauCeti.RingTheory.Length
import TauCeti.RingTheory.KrullDimension.Regular
import TauCeti.Order.KrullDimension
import TauCeti.RingTheory.Localization.Annihilator
import TauCeti.RingTheory.TensorProduct.IsBaseChange
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Topology.LocallyConstant.Fiber
import TauCeti.Topology.ConnectedComponents
import TauCeti.Topology.PathComponent
import TauCeti.LinearAlgebra.Dual.Basic
import TauCeti.Topology.LocallyConstant.Basic
import TauCeti.RingTheory.Adjoin.Polynomial.Basic
import TauCeti.Algebra.Module.LinearMap.End
import TauCeti.Algebra.Module.LocalizedModule.Submodule
import TauCeti.Algebra.Ring.NegOnePow
import TauCeti.Algebra.Polynomial.DivX
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Algebra.Algebra.Operations
import TauCeti.LinearAlgebra.Span.Basic
import TauCeti.LinearAlgebra.Dual.Lemmas
import TauCeti.Algebra.Ring.Subgroup
import TauCeti.LinearAlgebra.Determinant.Basic
import TauCeti.LinearAlgebra.BilinearForm.Basic
import TauCeti.LinearAlgebra.QuadraticForm.Basic
import TauCeti.LinearAlgebra.Multilinear.Span
import TauCeti.Algebra.Ring.Units
import TauCeti.Algebra.Module.Submodule.Pointwise
import TauCeti.Algebra.Module.Submodule.Map
import TauCeti.Algebra.GradedFunLike

/-!
# The dual graph of the projective line

Over a separably closed field `k`, the projective line `ℙ¹_k` is a smooth prestable curve of
genus zero. Its dual graph has one vertex and no edges, and with `n` markings the log-canonical
degree of that vertex is `n - 2`. So `ℙ¹_k` with no markings has log-canonical degree `-2`, and
its dual graph is stable exactly when it carries at least three markings. These are the
dual-graph degrees from which the stability of constant maps from `ℙ¹` is read off.
-/

public section

noncomputable section

open CategoryTheory AlgebraicGeometry TauCeti.AlgebraicGeometry

namespace TauCeti.Examples.DualGraphSmooth

universe u

variable (k : Type u) [Field k] [IsSepClosed k]

/-- **The projective line with `n` markings has log-canonical degree `n - 2`.** -/
example {n : ℕ} (p : Fin n → (projectiveLine k ↘ Spec (.of k)).smoothLocus)
    (v : ((projectiveLine k).dualGraph p).Vertex) :
    ((projectiveLine k).dualGraph p).logCanonicalDegree v = n - 2 := by
  rw [Scheme.logCanonicalDegree_dualGraph_of_smoothLocus_eq_top _ p
      (Scheme.Hom.smoothLocus_eq_top _),
    projectiveLine.genus_eq_zero, Fintype.card_fin]
  push_cast
  ring

/-- **The projective line with no markings has log-canonical degree `-2`**, so its dual graph is
not stable. -/
example : ¬ ((projectiveLine k).dualGraph (Fin.elim0 :
    Fin 0 → (projectiveLine k ↘ Spec (.of k)).smoothLocus)).IsStable := by
  rw [Scheme.isStable_dualGraph_iff_of_smoothLocus_eq_top _ _ (Scheme.Hom.smoothLocus_eq_top _),
    projectiveLine.genus_eq_zero]
  simp

/-- **The dual graph of the projective line is stable exactly when it carries at least three
markings.** -/
example {n : ℕ} (p : Fin n → (projectiveLine k ↘ Spec (.of k)).smoothLocus) :
    ((projectiveLine k).dualGraph p).IsStable ↔ 3 ≤ n := by
  rw [Scheme.isStable_dualGraph_iff_of_smoothLocus_eq_top _ p (Scheme.Hom.smoothLocus_eq_top _),
    projectiveLine.genus_eq_zero, Fintype.card_fin]
  omega

end TauCeti.Examples.DualGraphSmooth
