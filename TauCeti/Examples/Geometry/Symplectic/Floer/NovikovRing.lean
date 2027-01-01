/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Algebra.Homology.ModuleCat.GradedMatrix.BaseChange
public import TauCeti.AlgebraicTopology.Singular.Coefficients.FlatBaseChange
public import TauCeti.Geometry.Symplectic.Floer.Examples.ComplexProjectiveSpace.FubiniStudy
public import TauCeti.Geometry.Symplectic.Floer.NovikovRing
public import TauCeti.RingTheory.NovikovSeries.Flat
public import TauCeti.RingTheory.NovikovSeries.TopologicalRing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.Normed.Algebra.GelfandRadius
public import Mathlib.Basic.Real.Basic
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import TauCeti.Geometry.Manifold.Instances.ComplexProjectiveSpace.Chern
import TauCeti.RingTheory.NovikovSeries.Equiv
import TauCeti.RingTheory.NovikovSeries.LaurentSeries
import TauCeti.Topology.VectorBundle.Complex.ChernCocycle
import TauCeti.Topology.VectorBundle.Complex.RealStructure
import TauCeti.Topology.VectorBundle.Complex.LinearPart
import TauCeti.GroupTheory.SpecificGroups.Cyclic.Int
import TauCeti.RingTheory.NovikovSeries.Field
import TauCeti.Geometry.Manifold.Instances.ComplexProjectiveSpace.Line.Basic
import TauCeti.Geometry.Manifold.Instances.ComplexProjectiveSpace.FubiniStudy
import TauCeti.Geometry.Symplectic.Manifold.Descent
import TauCeti.Geometry.Manifold.DifferentialForm.Pullback.ConnectedFiber
import TauCeti.Geometry.Manifold.DifferentialForm.Integration.FubiniStudySphere
import TauCeti.Geometry.Symplectic.Manifold.Surface
import TauCeti.Geometry.Manifold.Orientation.TopForm.Existence
import TauCeti.Geometry.Manifold.Instances.ComplexProjectiveSpace.Generator
import TauCeti.Geometry.Manifold.GroupAction.Quotient.Submersion
import TauCeti.Geometry.Manifold.DifferentialForm.Pullback.ModelSpace
import TauCeti.Topology.VectorBundle.Complex.SmulI
import TauCeti.Geometry.Symplectic.Lagrangian.CompatibleMetric
import TauCeti.Geometry.Symplectic.Lagrangian.Constructions
import TauCeti.Geometry.Manifold.Riemannian.VolumeForm
import TauCeti.Geometry.Manifold.VectorBundle.ComplexStructure
import TauCeti.Geometry.Manifold.Orientation.TopForm.Pullback
import TauCeti.Geometry.Symplectic.Manifold.AlmostComplex.Polar
import TauCeti.Geometry.Manifold.Instances.OnePoint.Tangent.Basic
import TauCeti.Geometry.Manifold.TwoForm.Closed
import TauCeti.Geometry.Manifold.TwoForm.Pullback
import TauCeti.Analysis.Calculus.DifferentialForm.NullDirection
import TauCeti.Analysis.InnerProductSpace.FunctionalCalculusComparison
import TauCeti.Analysis.Matrix.GeneralLinearGroup.Connected
import TauCeti.Topology.Algebra.Matrix.Realify
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Unitary
import TauCeti.Analysis.InnerProductSpace.Polar.Isometry
import TauCeti.Analysis.InnerProductSpace.FanDominance
import TauCeti.Analysis.InnerProductSpace.DiagonalSum
import TauCeti.Topology.Algebra.Module.Spaces.CompactConvergenceCLM
import TauCeti.Geometry.Manifold.DifferentialForm.Pullback.LocalDiffeomorph
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.Square
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.ComplexProjectiveSpace
import TauCeti.Topology.MappingSpace.HomotopyGroup
import TauCeti.Topology.MappingSpace.Fibration
import TauCeti.Topology.Homotopy.Extension.Sphere
import TauCeti.Topology.Homotopy.Cube.Sphere
import TauCeti.Topology.Homotopy.Extension.Collapse
import TauCeti.Topology.Circle.Normalize
import TauCeti.Topology.Homotopy.SerreFibration.Section
import TauCeti.LinearAlgebra.Density.Orientation
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.Absolute
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.Sphere
import TauCeti.Topology.Homotopy.SerreFibration.RelativeCube
import TauCeti.Topology.MappingSpace.Group
import TauCeti.Topology.Homotopy.HomotopyEquiv.PathComponent
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.Comparison
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.Isomorphism
import TauCeti.AlgebraicTopology.Singular.Cubical.Based.HomotopyClass
import TauCeti.AlgebraicTopology.Singular.Cubical.Based.Retraction
import TauCeti.Topology.PathSpace.Moore.Comparison.Trans
import TauCeti.Topology.UnitInterval.NNReal
import TauCeti.Topology.Algebra.GroupAction.Orbit.Trivialization
import TauCeti.Topology.Algebra.Group.Quotient.LocalSection
import TauCeti.Topology.Homotopy.HurewiczFibration.LocallyTrivial
import TauCeti.Topology.Homotopy.HurewiczFibration.Numerable
import TauCeti.Topology.Homotopy.SerreFibration.FiberBundle
import TauCeti.AlgebraicTopology.Singular.Cubical.CoherentHomotopy
import TauCeti.Topology.Homotopy.HomotopyGroup.TransAt
import TauCeti.Topology.VectorBundle.Contractible
import TauCeti.Topology.VectorBundle.HomotopyInvariance
import TauCeti.Topology.VectorBundle.OrthonormalTrivialization
import TauCeti.Topology.FiberBundle.Proper
import TauCeti.Analysis.Calculus.ContDiff.FinInsertNth
import TauCeti.Geometry.Manifold.DifferentialForm.Integration.Interval.Basic
import TauCeti.Geometry.Manifold.DifferentialForm.Integration.Chart.Interior
import TauCeti.Geometry.Manifold.DifferentialForm.Squared
import TauCeti.Analysis.InnerProductSpace.TwoDim
import TauCeti.Geometry.Manifold.DifferentialForm.Integration.Regularity
import TauCeti.Geometry.Manifold.DifferentialForm.Integration.Pullback
import TauCeti.Geometry.Manifold.DifferentialForm.Integration.CompactSupport
import TauCeti.Geometry.Manifold.DifferentialForm.Integration.Operations
import TauCeti.Geometry.Manifold.DifferentialForm.Integration.Chart.Basis
import TauCeti.MeasureTheory.Integral.Bochner.Alternating
import TauCeti.Geometry.Manifold.Boundary.Derivative
import TauCeti.Geometry.Manifold.Boundary.TransitionNormal
import TauCeti.Geometry.Manifold.Boundary.OfHomeomorph
import TauCeti.Geometry.Manifold.DifferentialForm.Naturality
import TauCeti.Geometry.Manifold.DifferentialForm.Wedge.Smooth.Bundle
import TauCeti.Geometry.Manifold.DifferentialForm.Continuity
import TauCeti.Geometry.Manifold.VectorBundle.ContinuousAlternatingMap
import TauCeti.Analysis.Calculus.DifferentialForm.Regularity
import TauCeti.Analysis.Calculus.ContDiff.ContinuousAlternatingMap
import TauCeti.Analysis.Calculus.ContDiff.ContinuousMultilinearMap
import TauCeti.Analysis.Calculus.ContDiff.LinearIsometry
import TauCeti.Geometry.Manifold.DifferentialForm.Pullback.Chart
import TauCeti.Geometry.Manifold.DifferentialForm.Chart
import TauCeti.Analysis.Calculus.DifferentialForm.Const
import TauCeti.Analysis.Calculus.DifferentialForm.Pullback.Basic
import TauCeti.Analysis.Calculus.DifferentialForm.Basic
import TauCeti.Topology.VectorBundle.ContinuousAlternatingMap
import TauCeti.Analysis.Normed.Module.Alternating.Wedge
import TauCeti.Analysis.Normed.Module.Alternating.Curry
import TauCeti.Topology.Algebra.Module.Alternating.Wedge.Assoc
import TauCeti.Topology.Algebra.Module.Alternating.Basic
import TauCeti.MeasureTheory.Measure.Haar.EuclideanSpace
import TauCeti.LinearAlgebra.Eigenspace.ComplexStructure
import TauCeti.Geometry.Manifold.VectorBundle.Section.Coordinates
import TauCeti.Analysis.Normed.Operator.ComplexLinearPart
import TauCeti.Topology.Algebra.Projectivization
import TauCeti.AlgebraicTopology.Singular.Twisted.Equivalence
import TauCeti.AlgebraicTopology.Singular.Twisted.HomotopyInvariance.Basic
import TauCeti.AlgebraicTopology.Cohomology.HomotopyInvariance
import TauCeti.AlgebraicTopology.Singular.Cubical.CrossProduct.Complex
import TauCeti.AlgebraicTopology.Singular.ModuleChains.Contractible
import TauCeti.AlgebraicTopology.Singular.Cubical.Normalization
import TauCeti.AlgebraicTopology.Singular.Cubical.Cone
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Basic
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Restrict
import TauCeti.AlgebraicTopology.Singular.Triple
import TauCeti.Geometry.Manifold.Boundary.Invariance
import TauCeti.Geometry.Manifold.IsManifold.Interior.Boundary
import TauCeti.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Subalgebra
import TauCeti.RingTheory.NovikovSeries.Count.Basic
import TauCeti.Algebra.Torsor.Sigma
import TauCeti.Analysis.InnerProductSpace.Gram.Rigidity
import TauCeti.Analysis.InnerProductSpace.LinearCombination
import TauCeti.Algebra.Order.Hom.Basic
import TauCeti.Geometry.Manifold.LocalDiffeomorph.RestrictScalars
import TauCeti.Topology.Homotopy.Quotient
import TauCeti.Analysis.Calculus.ContDiff.FTaylorSeries
import TauCeti.Analysis.Calculus.UniformLimitsDeriv
import TauCeti.Topology.ContinuousMap.Glue.Halves
import TauCeti.Topology.Category.TopCat.Pullback
import TauCeti.Topology.Homotopy.Lifting.OpenBox
import TauCeti.Topology.Homotopy.Lifting.Relative
import TauCeti.Geometry.Manifold.Boundary.Basic
import TauCeti.MeasureTheory.Function.L1Space.Integrable
import TauCeti.AlgebraicTopology.Singular.InvarianceOfDomain
import TauCeti.AlgebraicTopology.Singular.JordanBrouwer
import TauCeti.AlgebraicTopology.Singular.DirectedUnion
import TauCeti.Topology.Sets.Compacts
import TauCeti.CategoryTheory.Abelian.CommSq.ShortExact
import TauCeti.Order.CompleteLattice.MulticoequalizerDiagram
import TauCeti.AlgebraicTopology.Singular.Subdivision.Small.Equiv
import TauCeti.AlgebraicTopology.Singular.Subdivision.Small.Basic
import TauCeti.Analysis.Normed.Affine.Centroid
import TauCeti.LinearAlgebra.AffineSpace.Centroid
import TauCeti.Geometry.Convex.ConvexSpace.Dist
import TauCeti.Geometry.Convex.ConvexSpace.Barycenter
import TauCeti.AlgebraicTopology.Singular.Subspace
import TauCeti.Topology.Sets.FinTwo
import TauCeti.AlgebraicTopology.Sphere.Zero
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.HomotopyInvariance
import TauCeti.AlgebraicTopology.SimplicialObject.ChainHomotopy
import TauCeti.AlgebraicTopology.Singular.Homotopy.Basic
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Terminal
import TauCeti.AlgebraicTopology.Singular.Basic
import TauCeti.Analysis.Normed.Operator.Extend
import TauCeti.Geometry.Symplectic.Finrank
import TauCeti.LinearAlgebra.TotallyReal.Finrank
import TauCeti.Algebra.Module.LinearMap.Basic
import TauCeti.Geometry.Manifold.GroupAction.GermKernel
import TauCeti.Analysis.Calculus.BochnerLinearization
import TauCeti.Topology.Algebra.ProperAction.GermKernel
import TauCeti.Topology.Algebra.ProperAction.Slice
import TauCeti.Geometry.Manifold.ContMDiff.MFDeriv
import TauCeti.Geometry.Manifold.Riemannian.Basic
import TauCeti.LinearAlgebra.Complex.RealForm
import TauCeti.Analysis.Normed.Operator.Completion
import TauCeti.Algebra.Homology.HomologicalComplex.Projective.LinearYoneda
import TauCeti.Algebra.Homology.Kronecker
import TauCeti.Algebra.Homology.HomologySequenceBiprod
import TauCeti.Algebra.Homology.Monoidal.Summand
import TauCeti.Algebra.Homology.Monoidal.Basic
import TauCeti.CategoryTheory.Abelian.DiagramLemmas.CokernelComp
import TauCeti.LinearAlgebra.Determinant.TensorProduct
import TauCeti.Topology.Homotopy.Homotopic.PathComponent
import TauCeti.Algebra.Group.ZMultiples
import TauCeti.AlgebraicTopology.UniversalCover.Deck.FundamentalGroup.Basic
import TauCeti.Algebra.Group.MulOpposite
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Quotient.Covering
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Quotient.Basic
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Fiber.Transport
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Quotient.ActingGroup
import TauCeti.AlgebraicTopology.FundamentalGroup.Product
import TauCeti.Topology.Homotopy.Extension.Prod
import TauCeti.Topology.Covering.Quotient
import TauCeti.Topology.Covering.Comp
import TauCeti.Topology.Maps.FiniteSheets
import TauCeti.Topology.Covering.Homeomorph
import TauCeti.Topology.Homotopy.Extension.Cube
import TauCeti.Analysis.Normed.Lp.MeasurableSpace
import TauCeti.Topology.UnitInterval.PathConnected
import TauCeti.Topology.Homotopy.HomotopyGroup.HomotopyEquiv
import TauCeti.Topology.Homotopy.Cube.OpenBox
import TauCeti.Topology.Homotopy.HomotopyGroup.PathComponent
import TauCeti.Topology.ContinuousMap.Sigma
import TauCeti.Topology.Homotopy.HomotopyGroup.Basic
import TauCeti.Topology.Homotopy.HomotopyGroup.Homotopy
import TauCeti.Topology.Homotopy.GenLoop.Homotopic
import TauCeti.Topology.Homotopy.Homotopic.With
import TauCeti.Geometry.Convex.ConvexSpace.PathConnectedSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.ContractibleSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.LocallyPathConnectedSpaceStdSimplex
import TauCeti.Topology.Algebra.NormalizeWeights
import TauCeti.Topology.Homotopy.Extension.Ball
import TauCeti.Topology.Homotopy.Affine
import TauCeti.Topology.Homotopy.Extension.NDRPair
import TauCeti.Topology.ContinuousMap.ApplyProdMk
import TauCeti.Algebra.Homology.Bifunctor.Basic
import TauCeti.Algebra.Homology.Monoidal.Tensor.Differential
import TauCeti.Topology.Algebra.Nonarchimedean.GeometricSeries
import TauCeti.Topology.Algebra.InfiniteSum.NeumannSeries
import TauCeti.Algebra.Homology.ShortComplex.Colimit
import TauCeti.Algebra.Homology.ModuleCat.Biprod
import TauCeti.CategoryTheory.Abelian.CommSq.Basic
import TauCeti.AlgebraicTopology.SimplicialSet.Horn
import TauCeti.CategoryTheory.Monoidal.Closed.Cartesian
import TauCeti.CategoryTheory.Monoidal.Closed.Curry
import TauCeti.Algebra.Homology.ModuleCat.QuasiIso
import TauCeti.LinearAlgebra.Determinant.Semilinear
import TauCeti.Algebra.Category.ModuleCat.RatAddCircle
import TauCeti.Algebra.Homology.Embedding.HomEquiv
import TauCeti.LinearAlgebra.Eigenspace.TensorProduct.Basic
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Topology.LocallyConstant.Preconnected
import TauCeti.Topology.Algebra.Nonarchimedean.LinearTopology
import TauCeti.RingTheory.LaurentSeries.Convergence
import TauCeti.RingTheory.HahnSeries.EventualCoeff
import TauCeti.Algebra.Order.BigOperators.Majorization.AddSingle
import TauCeti.RepresentationTheory.Compact.UnitaryModel
import TauCeti.Analysis.InnerProductSpace.Positive.Definite
import TauCeti.RepresentationTheory.Compact.Unitarizable
import TauCeti.MeasureTheory.Integral.ContinuousMap
import TauCeti.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.RepresentationTheory.Continuous.Conjugate
import TauCeti.Analysis.InnerProductSpace.ConjOperator
import TauCeti.Analysis.InnerProductSpace.Isometry
import TauCeti.RepresentationTheory.Continuous.TensorProduct
import TauCeti.Analysis.InnerProductSpace.TensorProduct.Basic
import TauCeti.Analysis.InnerProductSpace.SesquilinearForm
import TauCeti.RepresentationTheory.PermutationForm
import TauCeti.Analysis.InnerProductSpace.SingularValues
import TauCeti.Analysis.InnerProductSpace.RangeProjection
import TauCeti.Analysis.InnerProductSpace.Adjoint
import TauCeti.Data.Finsupp.Antitone
import TauCeti.Data.Finsupp.Card
import TauCeti.LinearAlgebra.Eigenspace.Comp
import TauCeti.Analysis.InnerProductSpace.HilbertBasis.Basic
import TauCeti.Data.Fin.Tuple.Sort
import TauCeti.Data.Set.Finite
import TauCeti.Analysis.InnerProductSpace.CourantFischer.Basic
import TauCeti.AlgebraicTopology.Sphere.Puncture
import TauCeti.Topology.Homotopy.StarConvexComplement
import TauCeti.Analysis.Normed.Module.Ball.Radial.PuncturedBall
import TauCeti.Analysis.InnerProductSpace.Orthonormal.Coordinates
import TauCeti.LinearAlgebra.Complex.Realification.Index
import TauCeti.Analysis.Complex.Euclidean.Matrix
import TauCeti.LinearAlgebra.Orientation.Basic
import TauCeti.Analysis.Convex.Measure
import TauCeti.Geometry.Convex.ConvexSpace.AffineMap
import TauCeti.Analysis.Normed.Module.Ball
import TauCeti.Analysis.Normed.Module.RCLike.Real
import TauCeti.MeasureTheory.Measure.Haar.Unique
import TauCeti.Topology.ContinuousMap.Precomp
import TauCeti.Topology.Homeomorph.Semiconj
import TauCeti.Geometry.Lie.Exponential.Derivative.Basic
import TauCeti.Geometry.Lie.Exponential.Smoothness
import TauCeti.Analysis.ODE.SmoothParameter
import TauCeti.Analysis.Calculus.ImplicitFunction.Basic
import TauCeti.Analysis.Calculus.ContinuousMap.Basic
import TauCeti.Geometry.Lie.Exponential.ParameterDependence
import TauCeti.Analysis.Calculus.Deriv.ContinuousLinearMap
import TauCeti.Geometry.Manifold.IntegralCurve.Basic
import TauCeti.MeasureTheory.Group.Measure
import TauCeti.Geometry.Manifold.VectorBundle.Pullback
import TauCeti.Topology.VectorBundle.Pullback.Hom
import TauCeti.Topology.FiberBundle.Pullback.Atlas
import TauCeti.Geometry.Lie.InvariantVectorField.Basic
import TauCeti.Analysis.Normed.Module.Seminorm.Comparison
import TauCeti.Geometry.Manifold.VectorField.LieBracket
import TauCeti.Geometry.Manifold.VectorField.Regularity
import TauCeti.Geometry.Manifold.MFDeriv.Constancy
import TauCeti.Geometry.Manifold.VectorBundle.LocalFrame
import TauCeti.Geometry.Manifold.Submersion.Basic
import TauCeti.Topology.PartialHomeomorph.Basic
import TauCeti.Geometry.Manifold.Diffeomorph.Basic
import TauCeti.Analysis.Calculus.FDeriv.Equiv
import TauCeti.Topology.Algebra.Module.Alternating.TopDegree
import TauCeti.Topology.Algebra.Module.Trace
import TauCeti.Topology.Algebra.Module.Equiv.Pi
import TauCeti.Analysis.InnerProductSpace.Projection.Basic
import TauCeti.Analysis.InnerProductSpace.Positive.Basic
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.RealAlgebra
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Composition
import TauCeti.Geometry.Manifold.ContMDiff.Prod
import TauCeti.Geometry.Manifold.ContMDiff.Defs
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import TauCeti.Topology.VectorBundle.Trivialization
import TauCeti.Topology.FiberBundle.Trivialization
import TauCeti.Topology.VectorBundle.Smul
import TauCeti.Geometry.Manifold.MFDeriv.NormedSpace
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Preferred
import TauCeti.Geometry.Manifold.ContMDiff.RestrictScalars
import TauCeti.Geometry.Manifold.ModelWithCorners.RestrictScalars.Chart
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Geometry.Manifold.Immersion.Basic
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Geometry.Manifold.ContMDiff.Atlas
import TauCeti.Geometry.Manifold.ContMDiff.Subtype
import TauCeti.Algebra.Homology.Monoidal.Homology.Tensor
import TauCeti.Topology.Algebra.UnitaryGroup
import TauCeti.Topology.Algebra.Star.Unitary
import TauCeti.Topology.Algebra.ConstMulAction
import TauCeti.Topology.CompactOpen
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.LinearAlgebra.Complex.Determinant
import TauCeti.Analysis.Calculus.FDeriv.Submodule
import TauCeti.Analysis.Calculus.InverseFunctionTheorem
import TauCeti.Analysis.Calculus.ContinuousLinearMapInverse
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.FiniteDimensional
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.AlgebraicTopology.FundamentalGroup.Basic
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Basic
import TauCeti.Topology.IsLocalHomeomorph.Basic
import TauCeti.Topology.SeparatedMap
import TauCeti.CategoryTheory.Monoidal.Closed.InternalCurrying
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unitary
import TauCeti.CategoryTheory.Subfunctor.Basic
import TauCeti.Analysis.Normed.Algebra.NoSmallSubgroups
import TauCeti.LinearAlgebra.Dimension.Submodule
import TauCeti.LinearAlgebra.Eigenspace.Anticommute
import TauCeti.LinearAlgebra.BilinearForm.Dual.Basis
import TauCeti.LinearAlgebra.BilinearForm.Orthogonal
import TauCeti.LinearAlgebra.SymplecticGroup
import TauCeti.LinearAlgebra.Matrix.OrthogonalGroup.Basic
import TauCeti.RepresentationTheory.Dual
import TauCeti.LinearAlgebra.Matrix.IdealEntries
import TauCeti.Algebra.Homology.Embedding.Restriction.Homology
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.LinearAlgebra.Multilinear.Quotient
import TauCeti.Algebra.Module.LocalizedModule.Map
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.EqToHom
import TauCeti.Algebra.Star.PartialIsometry
import TauCeti.Topology.Sets.Opens
import TauCeti.Logic.Function.Fiber
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.Topology.Category.TopCat.Opens
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.LinearAlgebra.Dimension.FinrankOne
import TauCeti.RepresentationTheory.Simple.Basic
import TauCeti.CategoryTheory.Skeletal
import TauCeti.RepresentationTheory.Rep.Subrepresentation
import TauCeti.RepresentationTheory.Subrepresentation.Eigenvector
import TauCeti.RepresentationTheory.Subrepresentation.Semisimple
import TauCeti.RepresentationTheory.Invariants
import TauCeti.RepresentationTheory.Irreducible
import TauCeti.LinearAlgebra.Submodule.Compl
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.Algebra.Group.Torsion
import TauCeti.RingTheory.PicardGroup.Contraction
import TauCeti.LinearAlgebra.Pi.Map
import TauCeti.Data.Set.Lattice
import TauCeti.LinearAlgebra.Prod
import TauCeti.Algebra.Module.Torsion.Localization
import TauCeti.Algebra.Module.Torsion.PrimaryComponent
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.RingTheory.Flat.Pi
import TauCeti.Algebra.GroupWithZero.Fin.Tuple
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.Topology.Algebra.ProperAction.Orbit
import TauCeti.Topology.Algebra.TopologicallyNilpotent.Basic
import TauCeti.Topology.Constructions.SumProd
import TauCeti.Data.Setoid.Basic
import TauCeti.GroupTheory.GroupAction.Closure
import TauCeti.Data.Matrix.Basis
import TauCeti.LinearAlgebra.LinearEquiv.Basic
import TauCeti.Algebra.BigOperators.Finset.Fiber.Basic
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.Algebra.Lie.Basic
import TauCeti.LinearAlgebra.Dual.Lemmas
import TauCeti.Data.Fin.SuccAbove
import TauCeti.Algebra.Group.Equiv.Pi
import TauCeti.Data.Finset.Pi
import TauCeti.Logic.Function.Extend
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.Logic.Equiv.Pi
import TauCeti.LinearAlgebra.BilinearForm.Basic
import TauCeti.LinearAlgebra.QuadraticForm.Basic
import TauCeti.LinearAlgebra.Determinant.Prod
import TauCeti.LinearAlgebra.BilinearMap.Multilinear
import TauCeti.Algebra.Ring.Units
import TauCeti.LinearAlgebra.Matrix.ConjTranspose
import TauCeti.Data.Nat.Factorial.Basic
import TauCeti.GroupTheory.Perm.Basic
import TauCeti.Data.Int.Cast.Basic
import TauCeti.Data.Fin.Basic
import TauCeti.GroupTheory.QuotientGroup.KerEquiv

/-!
# Checks for the Floer Novikov ring

The flatness and homology readout checks are the integral ones. The integral Floer Novikov ring
`Λ_ℤ` is flat over `ℤ` (`TauCeti.NovikovSeries.flat`), so singular homology with coefficients in
`Λ_ℤ` is `Λ_ℤ ⊗[ℤ] Hₙ(X; ℤ)`. This is the readout
`H_{i+n}(X; Λ_ℤ) ≅ H_{i+n}(X; ℤ) ⊗ Λ_ℤ` of the completed `c₁`-zero PSS comparison of
Barraud–Damian–Humilière–Oancea over the integers. For the same reason the homology of an integral
complex of graded matrices, such as a Morse complex, with its entries read in `Λ_ℤ`, is
`Λ_ℤ ⊗[ℤ]` its integral homology, which is the readout
`TauCeti.Floer.homologyFloerComplexIsoTensorOfChernEqZero` of Floer homology over `ℤ`.

The Floer Novikov ring is completed in the direction of the valuation `ν = -ω`: a series may have
infinitely many terms only as `ν` tends to `+∞`. On `CPⁿ⁺¹` with its Fubini–Study form, the class
`ℓ` of a line has area `1`, so the monomial `t = e^ℓ` has `ν(t) = -1` and `t⁻¹ = e^(-ℓ)` has
`ν(t⁻¹) = 1`. The geometric series `∑ₖ t⁻ᵏ` converges, while over nontrivial coefficients
`∑ₖ tᵏ` does not (`TauCeti.NovikovSeries.summable_single_nsmul_pow_iff`). So
`(1 - t⁻¹)⁻¹ = ∑ₖ t⁻ᵏ`, and `1 - t = -(1 - t⁻¹) t` is a unit as well, with inverse `-∑ₖ t⁻⁽ᵏ⁺¹⁾`
(`TauCeti.NovikovSeries.ringInverse_one_sub_single_of_neg`). The completion in the opposite
direction, `ν = ω`, inverts `1 - t` through `∑ₖ tᵏ` instead: the convergent expansion, not the
unit itself, pins the direction of completion.

The period filtration `F^a` of the Floer Novikov ring, by support in `ν ≥ a`, is separated
(`TauCeti.NovikovSeries.iInf_periodFiltration`). For a trivial period group it is the trivial
filtration: `F^a` is the whole ring for `a ≤ 0` and `0` for `a > 0`.
-/

public section

noncomputable section

open AlgebraicTopology TensorProduct

namespace TauCeti.Examples.FloerNovikovRing

open NovikovSeries

/-- The integral Floer Novikov ring is flat over `ℤ`. -/
example {S : Type*} [AddGroup S] (ω : S →+ ℝ) (c : S →+ ℤ) :
    Module.Flat ℤ (Floer.NovikovRing ℤ ω c) :=
  inferInstance

/-- Singular homology with coefficients in the integral Floer Novikov ring `Λ_ℤ` is the extension
of scalars of integral singular homology: `Λ_ℤ ⊗[ℤ] Hₙ(X; ℤ) ≅ Hₙ(X; Λ_ℤ)`. -/
example {S : Type} [AddCommGroup S] (ω : S →+ ℝ) (c : S →+ ℤ) (X : TopCat.{0}) (n : ℕ) :
    ModuleCat.of (Floer.NovikovRing ℤ ω c)
        (Floer.NovikovRing ℤ ω c ⊗[ℤ] ((singularChains ℤ).obj X).homology n) ≅
      ((singularChains (Floer.NovikovRing ℤ ω c)).obj X).homology n :=
  singularHomologyTensorIso ℤ (Floer.NovikovRing ℤ ω c) X n

/-- The homology of an integral complex of graded matrices with its entries read in the integral
Floer Novikov ring `Λ_ℤ` is `Λ_ℤ ⊗[ℤ]` its integral homology: no hypothesis is needed over `ℤ`. -/
example {S : Type} [AddCommGroup S] (ω : S →+ ℝ) (c : S →+ ℤ) {ι : Type} [Fintype ι]
    (e : ι → ℤ) (M : Matrix ι ι ℤ) (hM : ∀ i k, M i k ≠ 0 → e k = e i + 1) (hMM : M * M = 0)
    (a : ℤ) :
    ModuleCat.of (Floer.NovikovRing ℤ ω c)
        (Floer.NovikovRing ℤ ω c ⊗[ℤ] (gradedMatrixComplex e M hM hMM).homology a) ≅
      (gradedMatrixComplex e (M.map (algebraMap ℤ (Floer.NovikovRing ℤ ω c)))
        (gradedMatrix_degree_map hM (map_zero _))
        (gradedMatrix_map_mul_map_eq_zero hMM _)).homology a :=
  gradedMatrixComplexHomologyTensorIso _ e M hM hMM a

/-! ### The direction of completion

Let `γ` be a class of area `1` in the period group, such as the class of a line in `CPⁿ⁺¹` with
its Fubini–Study form
(`TauCeti.Floer.SphericalPeriodGroup.area_projectiveSpaceGenerator_fubiniStudyForm`), and
`t = e^γ`. -/

section Direction

variable {S R : Type*} [AddGroup S] [Ring R] {ω : S →+ ℝ} {c : S →+ ℤ}
  {γ : Floer.PeriodGroup ω c}

/-- The monomial `t⁻¹ = e^(-γ)` has valuation `ν(t⁻¹) = 1`. -/
example (hγ : Floer.PeriodGroup.area ω c γ = 1) : (-Floer.PeriodGroup.area ω c) (-γ) = 1 := by
  simp [hγ]

/-- The geometric series `∑ₖ t⁻ᵏ` converges in the Floer Novikov ring. -/
example (hγ : Floer.PeriodGroup.area ω c γ = 1) :
    Summable fun k : ℕ => (single (k • -γ) (1 : R) : Floer.NovikovRing R ω c) := by
  simpa using summable_single_nsmul_pow (N := -Floer.PeriodGroup.area ω c) (g := -γ)
    (by simp [hγ]) (1 : R)

/-- The geometric series `∑ₖ tᵏ` does not converge in the Floer Novikov ring. -/
example [Nontrivial R] (hγ : Floer.PeriodGroup.area ω c γ = 1) :
    ¬ Summable fun k : ℕ => (single (k • γ) (1 : R) : Floer.NovikovRing R ω c) := by
  simpa using (summable_single_nsmul_pow_iff (N := -Floer.PeriodGroup.area ω c) (g := γ)
    (r := (1 : R))).not.2 (by simp [hγ, not_isNilpotent_one])

/-- `(1 - t⁻¹)⁻¹ = ∑ₖ t⁻ᵏ` in the Floer Novikov ring. -/
example (hγ : Floer.PeriodGroup.area ω c γ = 1) :
    Ring.inverse (1 - single (-γ) 1 : Floer.NovikovRing R ω c) = ∑' k : ℕ, single (k • -γ) 1 := by
  simpa using ringInverse_one_sub_single (N := -Floer.PeriodGroup.area ω c) (g := -γ)
    (by simp [hγ]) (1 : R)

/-- `1 - t` is a unit of the Floer Novikov ring, with inverse `-∑ₖ t⁻⁽ᵏ⁺¹⁾`, although over
nontrivial coefficients the geometric series `∑ₖ tᵏ` diverges. -/
example (hγ : Floer.PeriodGroup.area ω c γ = 1) :
    Ring.inverse (1 - single γ 1 : Floer.NovikovRing R ω c) =
      -∑' k : ℕ, single ((k + 1) • -γ) 1 := by
  simpa using ringInverse_one_sub_single_of_neg (N := -Floer.PeriodGroup.area ω c) (g := γ)
    (by simp [hγ]) (1 : Rˣ)

/-- The completion in the opposite direction, with valuation `ν = ω`, inverts `1 - t` through the
other geometric series, `(1 - t)⁻¹ = ∑ₖ tᵏ`. -/
example (hγ : Floer.PeriodGroup.area ω c γ = 1) :
    Ring.inverse (1 - single γ 1 : NovikovSeries R (Floer.PeriodGroup ω c)
      (Floer.PeriodGroup.area ω c)) = ∑' k : ℕ, single (k • γ) 1 := by
  simpa using ringInverse_one_sub_single (N := Floer.PeriodGroup.area ω c) (g := γ)
    (by simp [hγ]) (1 : R)

/-- The period filtration of the Floer Novikov ring is separated. -/
example : ⨅ C, periodFiltration R (-Floer.PeriodGroup.area ω c) C = ⊥ :=
  iInf_periodFiltration R _

end Direction

/-- On `CPⁿ⁺¹` with its Fubini–Study form, for `t = e^ℓ` the monomial of the class `ℓ` of a line,
`1 - t` is a unit of the Floer Novikov ring with inverse `-∑ₖ t⁻⁽ᵏ⁺¹⁾`. -/
example {n : ℕ} {R : Type*} [Ring R] :
    Ring.inverse (1 - single (Floer.SphericalPeriodGroup.projectiveSpaceGenerator
        (homologySphereIntegralHom (ComplexProjectiveSpace.isSmoothForm_fubiniStudyForm (n + 1))
          (ComplexProjectiveSpace.mextDeriv_fubiniStudyForm (n + 1)))
        (SmoothTwoForm.IsNondegenerate.homologyFirstChernHom
          (ComplexProjectiveSpace.isSymplectic_fubiniStudyForm (n := n + 1)).isNondegenerate)
        (ComplexProjectiveSpace.affineUnitVector 1 0) n.add_one_ne_zero) (1 : R) :
          Floer.NovikovRing R _ _) =
      -∑' k : ℕ, single ((k + 1) • -Floer.SphericalPeriodGroup.projectiveSpaceGenerator
        (homologySphereIntegralHom (ComplexProjectiveSpace.isSmoothForm_fubiniStudyForm (n + 1))
          (ComplexProjectiveSpace.mextDeriv_fubiniStudyForm (n + 1)))
        (SmoothTwoForm.IsNondegenerate.homologyFirstChernHom
          (ComplexProjectiveSpace.isSymplectic_fubiniStudyForm (n := n + 1)).isNondegenerate)
        (ComplexProjectiveSpace.affineUnitVector 1 0) n.add_one_ne_zero) 1 := by
  simpa using ringInverse_one_sub_single_of_neg (by simp) (1 : Rˣ)

/-! ### The period filtration for a trivial period group -/

/-- For a trivial period group the period filtration `F^a` of the Floer Novikov ring is the whole
ring for `a ≤ 0`. -/
example {S R : Type*} [AddGroup S] [Ring R] (ω : S →+ ℝ) (c : S →+ ℤ)
    [Subsingleton (Floer.PeriodGroup ω c)] {C : ℝ} (hC : C ≤ 0) :
    periodFiltration R (-Floer.PeriodGroup.area ω c) C = ⊤ :=
  periodFiltration_eq_top_of_forall_le fun h => by simpa [Subsingleton.elim h 0] using hC

/-- For a trivial period group the period filtration `F^a` of the Floer Novikov ring is `0` for
`a > 0`. -/
example {S R : Type*} [AddGroup S] [Ring R] (ω : S →+ ℝ) (c : S →+ ℤ)
    [Subsingleton (Floer.PeriodGroup ω c)] {C : ℝ} (hC : 0 < C) :
    periodFiltration R (-Floer.PeriodGroup.area ω c) C = ⊥ :=
  periodFiltration_eq_bot_of_forall_lt fun h => by simpa [Subsingleton.elim h 0] using hC

end TauCeti.Examples.FloerNovikovRing
