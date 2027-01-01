/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Sphere
import TauCeti.Geometry.Manifold.ContMDiffMap.Basic
import TauCeti.Geometry.Symplectic.JHolomorphic.Normal.Generalized.Index
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Topology.Sheaves.Init
import Mathlib.Combinatorics.Matroid.Init
import TauCeti.Geometry.Symplectic.Manifold.CauchyRiemann.Index
import TauCeti.Geometry.Manifold.VectorBundle.ComplexStructure.Quotient
import TauCeti.Geometry.Symplectic.JHolomorphic.RiemannSurface
import TauCeti.Geometry.Symplectic.Manifold.CauchyRiemann
import TauCeti.Geometry.Manifold.VectorBundle.ComplexStructure
import TauCeti.Geometry.Manifold.TwoForm.Closed
import TauCeti.Geometry.Manifold.TwoForm.Pullback
import TauCeti.Geometry.Symplectic.CompatibleMetric
import TauCeti.Geometry.Manifold.DifferentialForm.Pullback.LocalDiffeomorph
import TauCeti.Topology.VectorBundle.Dual
import TauCeti.Topology.VectorBundle.Orientation.Complex.FiberwiseEquiv
import TauCeti.Topology.VectorBundle.Orientation.FiberwiseEquiv
import TauCeti.Topology.VectorBundle.Orientation.PositiveSection
import TauCeti.Analysis.Convex.Orientation
import TauCeti.Topology.VectorBundle.MayerVietoris.DirectedUnion
import TauCeti.AlgebraicTopology.Cohomology.DirectedUnion
import TauCeti.Topology.VectorBundle.MayerVietoris.Basic
import TauCeti.AlgebraicTopology.Cohomology.Local.Linear
import TauCeti.AlgebraicTopology.Cohomology.ProdThomPair.Basic
import TauCeti.LinearAlgebra.Submodule.LineExtension
import TauCeti.Topology.VectorBundle.Contractible
import TauCeti.Topology.VectorBundle.HomotopyInvariance
import TauCeti.Topology.VectorBundle.OrthonormalTrivialization
import TauCeti.Topology.FiberBundle.Proper
import TauCeti.Geometry.Manifold.DifferentialForm.Squared
import TauCeti.Analysis.Complex.RiemannSurface.Genus
import TauCeti.Analysis.Complex.RiemannSurface.Divisor.GenusZero
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Covering
import TauCeti.Topology.Covering.Convex
import TauCeti.Analysis.Complex.RiemannSurface.Branch.FiberCount
import TauCeti.Geometry.Manifold.Morse.CWModel.Puncture
import TauCeti.Geometry.Manifold.Morse.Cell.Adjunction
import TauCeti.Geometry.Manifold.Morse.Cell.Comparison
import TauCeti.Topology.CWComplex.Classical.AdjunctionModel
import TauCeti.Topology.CWComplex.Classical.Sigma
import TauCeti.Topology.Homotopy.Extension.Pushout
import TauCeti.Geometry.Manifold.Morse.Cell.Attachment
import TauCeti.Geometry.Manifold.Morse.AdmissibleCharts
import TauCeti.Geometry.Manifold.Morse.NormalizedChart
import TauCeti.Geometry.Manifold.Morse.ModelTransport
import TauCeti.Geometry.Manifold.Morse.HandleRetraction
import TauCeti.Analysis.Calculus.Morse.HandleRetraction.Basic
import TauCeti.Geometry.Manifold.Morse.MilnorFunction
import TauCeti.Geometry.Manifold.Morse.Deformation
import TauCeti.Geometry.Manifold.IntegralCurve.GlobalFlow
import TauCeti.Dynamics.Flow.Diffeomorph
import TauCeti.Geometry.Manifold.IntegralCurve.Monotone
import TauCeti.Geometry.Manifold.DifferentialForm.Naturality
import TauCeti.Analysis.Complex.RiemannSurface.Cohomology.FiniteDimensional
import TauCeti.Geometry.Manifold.DifferentialForm.Wedge.Smooth.Bundle
import TauCeti.Geometry.Manifold.DifferentialForm.Continuity
import TauCeti.Geometry.Manifold.VectorBundle.ContinuousAlternatingMap
import TauCeti.Geometry.Manifold.DifferentialForm.Support
import TauCeti.Analysis.Calculus.DifferentialForm.Regularity
import TauCeti.Analysis.Calculus.ContDiff.ContinuousAlternatingMap
import TauCeti.Analysis.Calculus.ContDiff.ContinuousMultilinearMap
import TauCeti.Analysis.Calculus.ContDiff.LinearIsometry
import TauCeti.Geometry.Manifold.DifferentialForm.Chart
import TauCeti.Analysis.Calculus.DifferentialForm.Const
import TauCeti.Analysis.Calculus.DifferentialForm.Pullback.Basic
import TauCeti.Analysis.Calculus.DifferentialForm.Basic
import TauCeti.Topology.VectorBundle.ContinuousAlternatingMap
import TauCeti.Analysis.Normed.Module.Alternating.Wedge
import TauCeti.Analysis.Normed.Module.Alternating.Curry
import TauCeti.Topology.Algebra.Module.Alternating.Wedge.Assoc
import TauCeti.Topology.Algebra.Module.Alternating.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CauchyRiemann.LocalFrame
import TauCeti.Geometry.Manifold.VectorBundle.CauchyRiemann.Connection
import TauCeti.Geometry.Manifold.VectorBundle.CauchyRiemann.Smooth
import TauCeti.Geometry.Manifold.VectorBundle.Prod
import TauCeti.LinearAlgebra.Eigenspace.ComplexStructure
import TauCeti.Geometry.Manifold.VectorBundle.Section.Coordinates
import TauCeti.Analysis.Sobolev.Wkp.Leibniz
import TauCeti.Analysis.Sobolev.Leibniz
import TauCeti.MeasureTheory.Covering.Besicovitch
import TauCeti.Analysis.Distribution.TestFunction.LineDeriv
import TauCeti.Topology.Sheaves.Cech.Cocycle.Class
import TauCeti.Topology.Sheaves.Cech.Flasque
import TauCeti.Topology.Sheaves.Cech.Sheafification
import TauCeti.Topology.Sheaves.Cech.LocallyZero
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Refinement
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.RealProjective
import TauCeti.Geometry.Sphere.Connected
import TauCeti.Topology.Algebra.Projectivization
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Surface.Basic
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Manifold
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Torus
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Product
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Singular
import TauCeti.AlgebraicTopology.Cellular.Projective
import TauCeti.AlgebraicTopology.Cellular.Comparison
import TauCeti.AlgebraicTopology.Cellular.Coproduct
import TauCeti.AlgebraicTopology.Cellular.SkeletonNeighborhood
import TauCeti.AlgebraicTopology.Singular.Twisted.Equivalence
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.Excision
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.Family.Basic
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.Equivalence
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.HomotopyInvariance
import TauCeti.AlgebraicTopology.Singular.Twisted.Small.QuasiIso
import TauCeti.AlgebraicTopology.Singular.Twisted.Excision
import TauCeti.AlgebraicTopology.Singular.Twisted.Small.Relative
import TauCeti.Geometry.Sphere.Circle
import TauCeti.Topology.CWComplex.Classical.Sphere.Subtype
import TauCeti.AlgebraicTopology.Cohomology.Local.Basic
import TauCeti.AlgebraicTopology.Cohomology.HomotopyInvariance
import TauCeti.AlgebraicTopology.Cohomology.UniversalCoefficient
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Noncompact
import TauCeti.AlgebraicTopology.Singular.CompactSupport
import TauCeti.Analysis.Complex.RiemannSurface.Divisor.FiniteDimensional
import TauCeti.Geometry.Manifold.Sheaf.ContMDiff
import TauCeti.Analysis.Complex.RiemannSurface.LocalDegree
import TauCeti.Analysis.Convex.PathConnected
import TauCeti.Geometry.Manifold.Complex.Chart
import TauCeti.Analysis.Complex.Conformal.LocalDegree
import TauCeti.Analysis.Complex.Conformal.Rouche
import TauCeti.Analysis.Analytic.ZeroCount
import TauCeti.Analysis.Contour.Argument.Divisor
import TauCeti.Analysis.Contour.Argument.Cycle
import TauCeti.Analysis.Contour.Residue.LogDeriv
import TauCeti.Analysis.Contour.Residue.SimplePole
import TauCeti.Analysis.Contour.Argument.Principle
import TauCeti.Analysis.Meromorphic.Divisor
import TauCeti.Analysis.Complex.IsolatedZero
import TauCeti.AlgebraicTopology.Singular.LocalHomology.TopHomology
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Section
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Compact
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Neighborhood
import TauCeti.Order.Filter.Basic
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Union
import TauCeti.AlgebraicTopology.Singular.LocalHomology.MayerVietoris
import TauCeti.AlgebraicTopology.Singular.MayerVietoris.Relative
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Relative.MayerVietoris
import TauCeti.Topology.MayerVietoris
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Coefficients
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Derivative
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Linear
import TauCeti.Analysis.Normed.Operator.PositiveDeterminant
import TauCeti.Analysis.Matrix.PositiveDeterminant
import TauCeti.Analysis.Matrix.ContDiff
import TauCeti.Topology.Algebra.Module.FiniteDimension.ToMatrix
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Orientation.Local
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Restrict
import TauCeti.Geometry.Manifold.ModelTransport.Finrank
import TauCeti.Topology.OpenPartialHomeomorph.ClosedBall
import TauCeti.Geometry.Manifold.IsManifold.Interior.Connected
import TauCeti.Geometry.Manifold.IsManifold.Interior.Boundary
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Sigma
import TauCeti.Geometry.Manifold.ContMDiff.Sigma
import TauCeti.CategoryTheory.Sites.Homology
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Coefficients
import TauCeti.Topology.Sheaves.Cech.Basic
import TauCeti.AlgebraicTopology.CechNerve.Basic
import TauCeti.CategoryTheory.Limits.FormalCoproducts.Cech
import TauCeti.Geometry.Manifold.LocalDiffeomorph.RestrictScalars
import TauCeti.Analysis.Calculus.ContDiff.FTaylorSeries
import TauCeti.Analysis.Calculus.UniformLimitsDeriv
import TauCeti.Geometry.Manifold.Boundary.Basic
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
import TauCeti.AlgebraicTopology.Singular.Additivity
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Pairing
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.MapCoefficients
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Terminal
import TauCeti.AlgebraicTopology.Singular.Basic
import TauCeti.Algebra.Module.LinearMap.Index
import TauCeti.Geometry.Symplectic.Finrank
import TauCeti.LinearAlgebra.TotallyReal.Finrank
import TauCeti.Algebra.Module.LinearMap.Basic
import TauCeti.Analysis.Calculus.LineDeriv.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Basic
import TauCeti.Geometry.Manifold.IntegralCurve.Flow
import TauCeti.Geometry.Manifold.IntegralCurve.Extension
import TauCeti.Analysis.ODE.UniformTime
import TauCeti.Geometry.Manifold.ContMDiff.MFDeriv
import TauCeti.Topology.Algebra.Module.BilinearForm
import TauCeti.Analysis.Normed.Operator.Completion
import TauCeti.Algebra.Homology.UniversalCoefficient.Naturality
import TauCeti.Algebra.Homology.HomologicalComplex.Projective.LinearYoneda
import TauCeti.Algebra.Homology.Functor.Resolution
import TauCeti.Algebra.Homology.EulerCharacteristic.ChainComplex
import TauCeti.Algebra.Homology.DerivedCategory.KProjective
import TauCeti.Algebra.Homology.HomologySequenceBiprod
import TauCeti.CategoryTheory.Sites.IsSheafFor
import TauCeti.Topology.Sheaves.Flasque.Basic
import TauCeti.CategoryTheory.Sites.SheafCohomology.Terminal
import TauCeti.CategoryTheory.Abelian.DiagramLemmas.CokernelComp
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Glue
import TauCeti.AlgebraicTopology.FundamentalGroupoid.CoverGeneration
import TauCeti.Topology.Homotopy.DeformationRetract
import TauCeti.Topology.Homeomorph.Extend
import TauCeti.Topology.CWComplex.Classical.Skeleton.CellDeformation
import TauCeti.AlgebraicTopology.Sphere.CubeQuotient
import TauCeti.Topology.CWComplex.Classical.Trans
import TauCeti.Topology.CWComplex.Comparison
import TauCeti.Topology.CWComplex.Classical.Image
import TauCeti.Topology.Separation.Sigma
import TauCeti.Analysis.Normed.Lp.MeasurableSpace
import TauCeti.Topology.CWComplex.Classical.CompactSupport
import TauCeti.Topology.Category.TopCat.Pushout
import TauCeti.Topology.Category.TopCat.ClosedEmbedding
import TauCeti.Topology.Category.TopCat.Limits.Basic
import TauCeti.Topology.Coherent
import TauCeti.Topology.Homeomorph.Sigma
import TauCeti.Topology.Homotopy.HomotopyGroup.HomotopyEquiv
import TauCeti.Topology.Homotopy.Cube.OpenBox
import TauCeti.Geometry.Convex.ConvexSpace.PathConnectedSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.ContractibleSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.LocallyPathConnectedSpaceStdSimplex
import TauCeti.Topology.Algebra.NormalizeWeights
import TauCeti.Topology.CWComplex.Classical.Skeleton.Induction
import TauCeti.Topology.CWComplex.Classical.OpenCells.Basic
import TauCeti.Topology.CWComplex.Classical.Quotient
import TauCeti.Topology.Homotopy.Extension.Ball
import TauCeti.Algebra.Homology.ShortComplex.Colimit
import TauCeti.Algebra.Homology.ModuleCat.Biprod
import TauCeti.Algebra.Homology.Ext.Presentation
import TauCeti.CategoryTheory.Abelian.CommSq.Basic
import TauCeti.Algebra.Category.ModuleCat.Finrank
import TauCeti.AlgebraicTopology.SimplicialSet.Horn
import TauCeti.CategoryTheory.Monoidal.Closed.Cartesian
import TauCeti.CategoryTheory.Monoidal.Closed.Curry
import TauCeti.Algebra.Homology.ModuleCat.QuasiIso
import TauCeti.Algebra.Category.ModuleCat.RatAddCircle
import TauCeti.LinearAlgebra.Eigenspace.TensorProduct.Basic
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.Analysis.Normed.Module.Ball.Action
import TauCeti.Analysis.Contour.Residue.Cycle
import TauCeti.Analysis.Contour.HomologyCauchy
import TauCeti.Analysis.Analytic.Order
import TauCeti.Topology.Algebra.Module.LocalFactorization
import TauCeti.Analysis.InnerProductSpace.SingularValues
import TauCeti.Analysis.InnerProductSpace.RangeProjection
import TauCeti.Analysis.InnerProductSpace.Adjoint
import TauCeti.Data.Finsupp.Antitone
import TauCeti.Data.Finsupp.Card
import TauCeti.LinearAlgebra.Eigenspace.Comp
import TauCeti.Analysis.InnerProductSpace.CourantFischer.Basic
import TauCeti.Analysis.Calculus.FDeriv.Smul
import TauCeti.AlgebraicTopology.Sphere.Puncture
import TauCeti.Topology.Homotopy.StarConvexComplement
import TauCeti.Analysis.Normed.Module.Ball.Radial.PuncturedBall
import TauCeti.Topology.Homotopy.HomotopyEquiv.Basic
import TauCeti.MeasureTheory.Function.Lp.Precomposition
import TauCeti.Analysis.Calculus.SegmentIncrement
import TauCeti.MeasureTheory.Function.Lp.CompMeasurePreserving.Equiv
import TauCeti.Topology.Instances.ENNReal
import TauCeti.Analysis.Contour.LogDerivFTC
import TauCeti.Analysis.Calculus.LogDeriv
import TauCeti.Analysis.InnerProductSpace.Orthonormal.Coordinates
import TauCeti.LinearAlgebra.Complex.Realification.Index
import TauCeti.Analysis.Complex.Euclidean.Matrix
import TauCeti.LinearAlgebra.Orientation.Basic
import TauCeti.MeasureTheory.Function.LocallyIntegrable
import TauCeti.Analysis.Normed.Module.Ball
import TauCeti.Analysis.Normed.Module.RCLike.Real
import TauCeti.Analysis.Convex.Star
import TauCeti.MeasureTheory.Function.Lp.LIntegralRpow
import TauCeti.Topology.Homeomorph.Semiconj
import TauCeti.Geometry.Manifold.ModelTransport.Homeomorph
import TauCeti.Analysis.Calculus.ContDiff.Matrix
import TauCeti.Geometry.Manifold.IntegralCurve.Basic
import TauCeti.Analysis.Calculus.Bilinear
import TauCeti.Analysis.Calculus.ParametricFDeriv
import TauCeti.Analysis.Calculus.SecondDerivative
import TauCeti.Topology.Algebra.Support
import TauCeti.Geometry.Manifold.VectorBundle.Pullback
import TauCeti.Topology.VectorBundle.Pullback.Hom
import TauCeti.Geometry.Manifold.VectorBundle.Trivial
import TauCeti.Topology.FiberBundle.Pullback.Atlas
import TauCeti.Analysis.Normed.Module.Seminorm.Comparison
import TauCeti.Geometry.Manifold.VectorField.LieBracket
import TauCeti.Geometry.Manifold.MFDeriv.Constancy
import TauCeti.Geometry.Manifold.LocalDiffeomorph.OpenSubset
import TauCeti.Geometry.Manifold.VectorBundle.LocalFrame
import TauCeti.Topology.PartialHomeomorph.Basic
import TauCeti.Geometry.Manifold.IsManifold.Interior.Chart
import TauCeti.Geometry.Manifold.Diffeomorph.Basic
import TauCeti.Geometry.Manifold.MFDeriv.ModelChart
import TauCeti.Analysis.Calculus.FDeriv.Equiv
import TauCeti.Topology.Algebra.Module.Alternating.TopDegree
import TauCeti.Topology.Algebra.Module.Equiv.Pi
import TauCeti.Analysis.Normed.Module.Complexification
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Composition
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Constructions
import TauCeti.Geometry.Manifold.ContMDiff.Defs
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import TauCeti.Topology.FiberBundle.Trivialization
import TauCeti.Topology.VectorBundle.Smul
import TauCeti.Geometry.Manifold.MFDeriv.NormedSpace
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Preferred
import TauCeti.Geometry.Manifold.ContMDiff.RestrictScalars
import TauCeti.Geometry.Manifold.ModelWithCorners.RestrictScalars.Chart
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Geometry.Manifold.ContMDiff.Atlas
import TauCeti.Geometry.Manifold.ContMDiff.Subtype
import TauCeti.CategoryTheory.Limits.Constructions.EventuallyConstant
import TauCeti.Algebra.Category.Grp.FilteredColimits
import TauCeti.Topology.Algebra.ConstMulAction
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.LinearAlgebra.Complex.Determinant
import TauCeti.Analysis.Calculus.FDeriv.Submodule
import TauCeti.Analysis.Calculus.Gradient
import TauCeti.Analysis.Calculus.FDeriv.ContinuousLinearMap
import TauCeti.MeasureTheory.Function.LpSeminorm.Comp
import TauCeti.Topology.MetricSpace.Holder
import TauCeti.Analysis.Complex.Circle.Basic
import TauCeti.Analysis.Calculus.InverseFunctionTheorem
import TauCeti.Analysis.Calculus.ContinuousLinearMapInverse
import TauCeti.Analysis.Normed.Module.ContinuousInverse
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.LeftInverse
import TauCeti.Analysis.Calculus.FDeriv.Prod
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Invertible
import TauCeti.Topology.Algebra.Module.Equiv.SMul
import TauCeti.CategoryTheory.Monoidal.Closed.InternalCurrying
import TauCeti.CategoryTheory.Subfunctor.Basic
import TauCeti.Analysis.Normed.Algebra.NoSmallSubgroups
import TauCeti.Analysis.Real.Sqrt
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.LinearAlgebra.QuadraticForm.Signature
import TauCeti.LinearAlgebra.Submodule.Prod.Basic
import TauCeti.LinearAlgebra.Dimension.Submodule
import TauCeti.LinearAlgebra.Eigenspace.Anticommute
import TauCeti.LinearAlgebra.QuadraticForm.Radical
import TauCeti.LinearAlgebra.BilinearForm.Orthogonal
import TauCeti.LinearAlgebra.SymplecticGroup
import TauCeti.LinearAlgebra.Matrix.ToQuadraticForm
import TauCeti.LinearAlgebra.Matrix.IdealEntries
import TauCeti.Algebra.Category.ModuleCat.Projective.Dimension
import TauCeti.Algebra.Category.ModuleCat.FiniteLength.Basic
import TauCeti.Algebra.Category.ModuleCat.Quotient
import TauCeti.Algebra.Homology.Embedding.Restriction.Homology
import TauCeti.Algebra.Homology.Linear
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.LinearAlgebra.ExteriorPower.Invertible
import TauCeti.LinearAlgebra.ExteriorPower.BaseChange
import TauCeti.LinearAlgebra.ExteriorAlgebra.BaseChange
import TauCeti.RingTheory.PicardGroup.RankOne
import TauCeti.LinearAlgebra.Determinant.ConstantRank
import TauCeti.RingTheory.Spectrum.Prime.FreeLocus
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.Algebra.Module.LocalizedModule.Map
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.EqToHom
import TauCeti.RingTheory.Flat.Rank.Basic
import TauCeti.RingTheory.Artinian.Finrank
import TauCeti.Data.Set.Function
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.CategoryTheory.Sites.Linear
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Basic
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.Algebra.Homology.ShortComplex.ModuleCat
import TauCeti.CategoryTheory.Sites.ConstantSheaf
import TauCeti.CategoryTheory.Limits.Final
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.CategoryTheory.Sites.Abelian.LocallySurjective
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sets.OpenCover
import TauCeti.CategoryTheory.Thin
import TauCeti.LinearAlgebra.Dimension.FinrankOne
import TauCeti.LinearAlgebra.End.Split
import TauCeti.Order.Hom.PowersetCard
import TauCeti.GroupTheory.Perm.Fin
import TauCeti.LinearAlgebra.Submodule.Compl
import TauCeti.LinearAlgebra.QuadraticForm.PosDef
import TauCeti.LinearAlgebra.BilinearForm.PosSemidef
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.Data.List.Sort
import TauCeti.Data.List.GetD
import TauCeti.RingTheory.LocalRing.Residue
import TauCeti.RingTheory.Jacobson.MulOpposite
import TauCeti.LinearAlgebra.Pi.Map
import TauCeti.Data.Set.Lattice
import TauCeti.Algebra.Module.SpanRank
import TauCeti.LinearAlgebra.Prod
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.Topology.Constructions.Basic
import TauCeti.Algebra.GroupWithZero.Fin.Tuple
import TauCeti.Topology.PathComponent
import TauCeti.Topology.Connected.Basic
import TauCeti.LinearAlgebra.Quotient.Prod
import TauCeti.Data.Fin.PartialProd
import TauCeti.Data.List.Zip
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.LinearAlgebra.Dual.FiniteProjective
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.LinearAlgebra.LinearEquiv.Basic
import TauCeti.Algebra.Ring.NegOnePow
import TauCeti.Algebra.BigOperators.Finset.Fiber.Basic
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Algebra.Module.Equiv.Basic
import TauCeti.RingTheory.Ideal.Maps
import TauCeti.Data.Fin.SuccAbove
import TauCeti.Algebra.Group.Equiv.Pi
import TauCeti.Data.Finset.Pi
import TauCeti.Logic.Function.Extend
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.Logic.Equiv.Pi
import TauCeti.LinearAlgebra.Determinant.Prod
import TauCeti.LinearAlgebra.Alternating.Basic
import TauCeti.Algebra.Ring.Units
import TauCeti.Data.Nat.Factorial.Basic
import TauCeti.GroupTheory.Perm.Basic
import TauCeti.Data.Int.Cast.Basic
import TauCeti.Data.Fin.Basic
import TauCeti.Algebra.Module.Submodule.Map
import TauCeti.RingTheory.LocalRing.Basic
import TauCeti.Algebra.BigOperators.Finset.Range
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Example: the linearized index of the identity of the Riemann sphere

The identity of `OnePoint ℂ` is a pseudoholomorphic curve without critical points in a surface, so
its linearized operator has index `3 χ(S²) + 2 Z(du) = 3 · 2 + 0 = 6`. This is the value
`m χ + 2 c₁ = 1 · 2 + 2 · 2` of the closed index formula with `c₁(TS²)[S²] = 2`, and the real
dimension of the space of holomorphic vector fields on the sphere. A formula with `c₁` in place of
`2 c₁` would give `4`.
-/

open Bundle Module MeasureTheory TauCeti TauCeti.SmoothAlmostComplexStructure
open scoped Manifold ContDiff ENNReal TauCeti.ComplexManifold

-- The linearized operator of the identity of the Riemann sphere has index `6`,
-- for every model fibre `G` of the complex line bundle `T(OnePoint ℂ)`, such as `ℂ`.
example (G : Type) [NormedAddCommGroup G] [NormedSpace ℂ G] [FiniteDimensional ℂ G]
    [Fact (finrank ℝ ℂ = 2 * finrank ℂ G)]
    (A : FiniteBundleAtlas ℂ (OnePoint ℂ) G
      ((ofComplexManifold ℂ (OnePoint ℂ)).pullbackComplexStructure
        (ContMDiffMap.id : C^∞⟮𝓘(ℝ, ℂ), OnePoint ℂ; 𝓘(ℝ, ℂ), OnePoint ℂ⟯)).Fiber)
    {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : 1 < p) (hp_top : p ≠ ⊤) :
    let hid := isPseudoholomorphic_id (ofComplexManifold ℂ (OnePoint ℂ))
    letI := VectorBundle.restrictScalars ℝ ℂ G
      ((ofComplexManifold ℂ (OnePoint ℂ)).pullbackComplexStructure
        (ContMDiffMap.id : C^∞⟮𝓘(ℝ, ℂ), OnePoint ℂ; 𝓘(ℝ, ℂ), OnePoint ℂ⟯)).Fiber
    letI : AddCommGroup (zeroOneSobolevSections A volume p 0) := Submodule.addCommGroup _
    ((isRealCauchyRiemannOperator_linearizedCauchyRiemannOperator
        ContMDiffMap.id _ G hid).sobolevL A
        (contMDiffCovariantDerivativeOn_linearizedCauchyRiemannOperator
          ContMDiffMap.id _ G hid) volume p).index = 6 := by
  intro hid
  have hne : ∃ x₁ x₂ : OnePoint ℂ,
      (ContMDiffMap.id : C^∞⟮𝓘(ℝ, ℂ), OnePoint ℂ; 𝓘(ℝ, ℂ), OnePoint ℂ⟯) x₁ ≠
        (ContMDiffMap.id : C^∞⟮𝓘(ℝ, ℂ), OnePoint ℂ; 𝓘(ℝ, ℂ), OnePoint ℂ⟯) x₂ :=
    exists_pair_ne (OnePoint ℂ)
  have hZ : totalCriticalPointOrder 𝓘(ℝ, ℂ)
      (ContMDiffMap.id : C^∞⟮𝓘(ℝ, ℂ), OnePoint ℂ; 𝓘(ℝ, ℂ), OnePoint ℂ⟯) = 0 :=
    (totalCriticalPointOrder_eq_zero_iff (ContMDiffMap.contMDiff _) hid hne).2 fun x ↦ by
      rw [ContMDiffMap.coe_id, mfderiv_id]
      exact Function.injective_id
  refine (index_sobolevL_linearizedCauchyRiemannOperator_of_finrank_eq_two hid hne G
    Complex.finrank_real_complex A hp hp_top).trans ?_
  rw [hZ, eulerChar_onePoint, Complex.finrank_real_complex]
  norm_num
