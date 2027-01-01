/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import TauCeti.Examples.Analysis.Complex.ModularForms.CongruenceSubgroups.Dimension
import TauCeti.Examples.NumberTheory.ModularForms.Newforms.Nebentypus
import TauCeti.NumberTheory.ModularForms.EisensteinSeries.Dimension
import TauCeti.NumberTheory.ModularForms.EisensteinSeries.WeightTwo.Dimension
import TauCeti.NumberTheory.ModularForms.LevelOne.Eigenbasis
import TauCeti.NumberTheory.ModularForms.Parity
import TauCeti.NumberTheory.ModularForms.TrivialNebentypus
import Mathlib.Topology.Sheaves.Init
import TauCeti.NumberTheory.ModularForms.Newforms.DirectSum
import TauCeti.NumberTheory.ModularForms.EisensteinSeries.Span
import TauCeti.NumberTheory.ModularForms.EisensteinSeries.Projection
import TauCeti.NumberTheory.ModularForms.EisensteinSeries.ConstantTerm
import TauCeti.NumberTheory.ModularForms.EisensteinSeries.WeightTwo.ConstantTerm
import TauCeti.NumberTheory.ModularForms.EisensteinSeries.Count
import TauCeti.NumberTheory.ModularForms.EisensteinSeries.Independence
import TauCeti.NumberTheory.ModularForms.EisensteinSeries.E2.Bounds
import TauCeti.NumberTheory.ArithmeticFunction.Moebius
import TauCeti.NumberTheory.ModularForms.Cusps.LevelRaise
import TauCeti.Analysis.Complex.ModularForms.CongruenceSubgroups.Dimension
import TauCeti.Analysis.Complex.ModularForms.CongruenceSubgroups.AutomorphyDivisor
import TauCeti.Analysis.Complex.ModularForms.CongruenceSubgroups.Degree
import TauCeti.NumberTheory.ModularForms.CongruenceSubgroups.Cusp.Gamma1
import TauCeti.Analysis.Complex.Fuchsian.LevelOne.Signature
import TauCeti.Analysis.Complex.Fuchsian.Compactification.Degree
import TauCeti.Analysis.Complex.Fuchsian.Compactification.InteriorDegree
import TauCeti.Analysis.Complex.Fuchsian.Compactification.Cusp.LocalMultiplicity
import TauCeti.Analysis.Complex.Fuchsian.FreeLocus
import TauCeti.NumberTheory.ModularForms.EisensteinSeries.WeightTwo.QExpansion
import TauCeti.NumberTheory.ModularForms.LevelOne.ValenceFormula
import TauCeti.NumberTheory.ModularForms.Order.OrbitReduction
import TauCeti.NumberTheory.ModularForms.Norm.Order
import TauCeti.Analysis.Complex.Fuchsian.Compactification.Elliptic.LocalMultiplicity
import TauCeti.Analysis.Complex.Fuchsian.Conj
import TauCeti.Analysis.Complex.Fuchsian.Compactification.Holomorphic
import TauCeti.Analysis.Complex.Fuchsian.Compactification.Cusp.Index
import TauCeti.Analysis.Complex.Fuchsian.Compactification.Cusp.Ramification
import TauCeti.Analysis.Complex.Fuchsian.Compactification.Elliptic.Ramification
import TauCeti.Analysis.Complex.Fuchsian.Cusp.FiniteIndex
import TauCeti.Analysis.Complex.Fuchsian.Cusp.Finite
import TauCeti.NumberTheory.ArithmeticFunction.Sigma.Basic
import TauCeti.NumberTheory.ModularForms.LevelOne.TraceFormula.MatrixModule
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Nebentypus.CoefficientFormula
import TauCeti.NumberTheory.ModularForms.Newforms.Decomposition
import TauCeti.NumberTheory.ModularForms.Newforms.OrthogonalBasis
import TauCeti.NumberTheory.ModularForms.Newforms.Hecke.Stability
import TauCeti.NumberTheory.ModularForms.Newforms.Nebentypus
import TauCeti.NumberTheory.ModularForms.CharacterDecomp
import TauCeti.NumberTheory.ModularForms.Newforms.PeterssonAdjoint
import TauCeti.NumberTheory.ModularForms.Petersson.Eigenbasis
import TauCeti.NumberTheory.ModularForms.Petersson.Normal
import TauCeti.NumberTheory.ModularForms.Petersson.Hecke
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Diamond
import TauCeti.NumberTheory.ModularForms.HeckeSlash.Trace
import TauCeti.NumberTheory.ModularForms.Newforms.StrongMultiplicityOne.Basic
import TauCeti.NumberTheory.ModularForms.Newforms.EigenvectorVanishing
import TauCeti.NumberTheory.ModularForms.Newforms.Coefficient
import TauCeti.NumberTheory.ModularForms.Newforms.EigenFromPrimes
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
import TauCeti.NumberTheory.ModularForms.Newforms.Old.AtPrime
import TauCeti.NumberTheory.ModularForms.Fricke.OldSpace
import TauCeti.NumberTheory.ModularForms.Petersson.AtkinLehner
import TauCeti.NumberTheory.ModularForms.Fricke.CharacterSpace
import TauCeti.NumberTheory.ModularForms.Newforms.PrimeDecomposition
import TauCeti.NumberTheory.ModularForms.Newforms.MainLemma
import TauCeti.NumberTheory.ModularForms.Newforms.AtkinLehner
import TauCeti.NumberTheory.ModularForms.Petersson.Trace
import TauCeti.NumberTheory.ModularForms.Petersson.Unitary
import TauCeti.NumberTheory.ModularForms.WithCenter
import TauCeti.NumberTheory.ModularForms.Newforms.CoprimeFilter.Dichotomy
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.Coefficient
import TauCeti.NumberTheory.ModularForms.Newforms.CoprimeFilter.Descent
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.CuspForm
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.Cusps
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.LevelRaise.Basic
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.LevelRaise
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.LevelRaise.Commute
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.LevelCommute
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.Action
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.MoebiusZMod
import TauCeti.NumberTheory.ModularForms.Newforms.SquarefreeDecomposition
import TauCeti.NumberTheory.ModularForms.Newforms.SupportAwayFromLevel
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
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.QExpansion
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.Holomorphic
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.Infty
import TauCeti.NumberTheory.ModularForms.HeckeSlash.UpperTri.Periodic
import TauCeti.NumberTheory.HeckeRing.Multiplicity.Support
import TauCeti.NumberTheory.HeckeRing.Multiplicity.Unit
import TauCeti.GroupTheory.DoubleCoset.RightCoset
import TauCeti.NumberTheory.ModularForms.Newforms.CoprimeFilter.Basic
import TauCeti.NumberTheory.ModularForms.CuspFormSubmodule
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.CharacterSpace
import TauCeti.NumberTheory.ModularForms.ConductorDichotomy
import TauCeti.NumberTheory.ModularForms.Cusps.Rat.Basic
import TauCeti.NumberTheory.ModularForms.Newforms.Descent.Basic
import TauCeti.NumberTheory.ModularForms.CongruenceSubgroups.Units
import TauCeti.NumberTheory.ModularForms.SturmBound
import TauCeti.NumberTheory.ModularForms.Norm.Trace
import TauCeti.Analysis.Complex.Fuchsian.LevelOne.Extension
import TauCeti.Analysis.Complex.Fuchsian.Descent
import TauCeti.Analysis.Complex.Fuchsian.LevelOne.Basic
import TauCeti.NumberTheory.Modular.Orbits
import TauCeti.NumberTheory.ModularForms.ProperlyDiscontinuous
import TauCeti.Analysis.Complex.UpperHalfPlane.LocalMultiplicity
import TauCeti.Analysis.Complex.Fuchsian.Compactification.Meromorphic
import TauCeti.Analysis.Complex.Fuchsian.Cusp.Quotient
import TauCeti.Analysis.Complex.UpperHalfPlane.Measure
import TauCeti.MeasureTheory.Group.ProperlyDiscontinuous
import TauCeti.Analysis.Complex.Fuchsian.MeromorphicDescent
import TauCeti.Analysis.Complex.Fuchsian.Ramification
import TauCeti.Analysis.Complex.RootsOfUnity.Descent
import TauCeti.Analysis.Complex.UpperHalfPlane.Elliptic
import TauCeti.Analysis.Complex.UpperHalfPlane.Rotation
import TauCeti.Topology.MetricSpace.ProperlyDiscontinuous
import TauCeti.Analysis.Complex.UpperHalfPlane.Meromorphic
import TauCeti.NumberTheory.ModularForms.LevelOne.QExpansion
import TauCeti.NumberTheory.TsumDivisorsAntidiagonal
import TauCeti.Analysis.Meromorphic.BivariatePolynomial
import TauCeti.Analysis.Meromorphic.LaurentSeries.Algebraic
import TauCeti.Analysis.Analytic.PowerSubstitution
import TauCeti.Analysis.Complex.UpperHalfPlane.PSL.Manifold
import TauCeti.Analysis.Complex.UpperHalfPlane.Growth
import TauCeti.RingTheory.LaurentSeries.BoundedDenominators
import TauCeti.NumberTheory.ModularForms.QExpansion.Order
import TauCeti.Analysis.Complex.UpperHalfPlane.QExpansion.Order
import TauCeti.Analysis.Complex.Periodic.Basic
import TauCeti.Analysis.Complex.RiemannSurface.Differential.Pullback
import TauCeti.Analysis.Complex.RiemannSurface.Cohomology.FiniteDimensional
import TauCeti.Geometry.Manifold.VectorBundle.Prod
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
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Sphere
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
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Noncompact
import TauCeti.AlgebraicTopology.Singular.CompactSupport
import TauCeti.Analysis.Complex.RiemannSurface.Divisor.FiniteDimensional
import TauCeti.Geometry.Manifold.Sheaf.ContMDiff
import TauCeti.Analysis.Complex.RiemannSurface.FunctionField.Comap
import TauCeti.Analysis.Complex.RiemannSurface.LocalDegree
import TauCeti.Geometry.Manifold.Complex.Chart
import TauCeti.Analysis.Complex.Conformal.ImageSimplyConnected
import TauCeti.Analysis.Complex.Conformal.LocalDegree
import TauCeti.Analysis.Complex.Conformal.Rouche
import TauCeti.Analysis.Analytic.ZeroCount
import TauCeti.Analysis.Contour.Argument.Divisor
import TauCeti.Analysis.Contour.Argument.Cycle
import TauCeti.Analysis.Contour.Residue.LogDeriv
import TauCeti.Analysis.Contour.Residue.SimplePole
import TauCeti.Analysis.Contour.Argument.Principle
import TauCeti.Analysis.Meromorphic.Divisor
import TauCeti.Analysis.Meromorphic.Order
import TauCeti.Analysis.Complex.IsolatedZero
import TauCeti.AlgebraicTopology.Singular.LocalHomology.FundamentalClass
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
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Restrict
import TauCeti.Geometry.Manifold.ModelTransport.Finrank
import TauCeti.Topology.OpenPartialHomeomorph.ClosedBall
import TauCeti.Geometry.Manifold.IsManifold.Interior.Connected
import TauCeti.Geometry.Manifold.IsManifold.Interior.Boundary
import TauCeti.Analysis.Complex.UnitDisc.Basic
import TauCeti.CategoryTheory.Sites.Homology
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.DoubleCoset
import TauCeti.Order.Filter.ZeroAndBoundedAtFilter
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Coefficients
import TauCeti.Topology.Sheaves.Cech.Basic
import TauCeti.AlgebraicTopology.CechNerve.Basic
import TauCeti.CategoryTheory.Limits.FormalCoproducts.Cech
import TauCeti.Analysis.PSeries
import TauCeti.Geometry.Manifold.IsManifold.RestrictScalars
import TauCeti.Analysis.SpecialFunctions.Elliptic.Period.Pair
import TauCeti.RingTheory.RootsOfUnity.PowFiber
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
import TauCeti.AlgebraicTopology.Singular.Homotopy.Invariance
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.HomotopyInvariance
import TauCeti.AlgebraicTopology.SimplicialObject.ChainHomotopy
import TauCeti.AlgebraicTopology.Singular.Homotopy.Basic
import TauCeti.AlgebraicTopology.Singular.Additivity
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Pairing
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.MapCoefficients
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Terminal
import TauCeti.AlgebraicTopology.Singular.Basic
import TauCeti.Data.Nat.Factorization.GcdSplit
import TauCeti.NumberTheory.DirichletCharacter.Basic
import TauCeti.NumberTheory.LegendreSymbol.QuadraticCongruence
import TauCeti.Analysis.Complex.UpperHalfPlane.Topology
import TauCeti.Analysis.Normed.Field.AtInfinity
import TauCeti.Algebra.Module.ZLattice.Complex
import TauCeti.Algebra.Module.ZLattice.Scaling
import TauCeti.Algebra.Module.ZLattice.Covolume
import TauCeti.MeasureTheory.Group.FundamentalDomain
import TauCeti.Algebra.Module.ZLattice.Quotient
import TauCeti.Topology.Algebra.Group.DiscontinuousSubgroup
import TauCeti.Algebra.Module.ZLattice.Rank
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
import TauCeti.Topology.CWComplex.Classical.Skeleton.CellDeformation
import TauCeti.AlgebraicTopology.Sphere.CubeQuotient
import TauCeti.Topology.CWComplex.Comparison
import TauCeti.Topology.CWComplex.Classical.Image
import TauCeti.Topology.Separation.Sigma
import TauCeti.Topology.CWComplex.Classical.CompactSupport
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
import TauCeti.CategoryTheory.Abelian.CommSq.Basic
import TauCeti.Algebra.Category.ModuleCat.Finrank
import TauCeti.AlgebraicTopology.SimplicialSet.Horn
import TauCeti.CategoryTheory.Monoidal.Closed.Cartesian
import TauCeti.CategoryTheory.Monoidal.Closed.Curry
import TauCeti.Algebra.Homology.ModuleCat.QuasiIso
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.RingTheory.HahnSeries.Twist
import TauCeti.RingTheory.HahnSeries.EmbDomain
import TauCeti.RingTheory.LaurentSeries.Convergence
import TauCeti.RingTheory.HahnSeries.EventualCoeff
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.Analysis.Normed.Module.Ball.Action
import TauCeti.RingTheory.HahnSeries.PowerSeries
import TauCeti.RingTheory.PowerSeries.Derivative
import TauCeti.Analysis.Contour.Residue.Cycle
import TauCeti.Analysis.Contour.HomologyCauchy
import TauCeti.Analysis.Analytic.ExtractZeros
import TauCeti.Analysis.Analytic.Order
import TauCeti.Topology.Algebra.Module.LocalFactorization
import TauCeti.Analysis.Calculus.DSlope.Basic
import TauCeti.AlgebraicTopology.Sphere.Puncture
import TauCeti.Topology.Homotopy.StarConvexComplement
import TauCeti.Analysis.Normed.Module.Ball.Radial.PuncturedBall
import TauCeti.Topology.Homotopy.HomotopyEquiv.Basic
import TauCeti.Analysis.Contour.LogDerivFTC
import TauCeti.Analysis.Calculus.LogDeriv
import TauCeti.Topology.Algebra.SeparationQuotient.Basic
import TauCeti.Analysis.Normed.Module.Ball
import TauCeti.Analysis.Normed.Module.RCLike.Real
import TauCeti.Topology.Algebra.InfiniteSum.Sigma
import TauCeti.GroupTheory.DoubleCoset.Fiber
import TauCeti.Geometry.Manifold.ModelTransport.Homeomorph
import TauCeti.Geometry.Manifold.VectorBundle.Hom.Basic
import TauCeti.Topology.VectorBundle.RestrictScalars
import TauCeti.Geometry.Manifold.VectorBundle.Trivial
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Basic
import TauCeti.Geometry.Manifold.LocalDiffeomorph.OpenSubset
import TauCeti.Geometry.Manifold.VectorBundle.LocalFrame
import TauCeti.Topology.PartialHomeomorph.Basic
import TauCeti.Geometry.Manifold.IsManifold.Interior.Chart
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import TauCeti.Topology.VectorBundle.Trivialization
import TauCeti.Analysis.SpecialFunctions.Log.Base
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Preferred
import TauCeti.Geometry.Manifold.Algebra.SMul.Basic
import TauCeti.Geometry.Manifold.ContMDiff.RestrictScalars
import TauCeti.Geometry.Manifold.ModelWithCorners.RestrictScalars.Chart
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Topology.Algebra.Module.FiniteDimension
import TauCeti.Geometry.Manifold.ExtChartAt
import TauCeti.Geometry.Manifold.ContMDiff.Subtype
import TauCeti.CategoryTheory.Limits.Constructions.EventuallyConstant
import TauCeti.Algebra.Category.Grp.FilteredColimits
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.Analysis.Complex.UpperHalfPlane.MoebiusAction
import TauCeti.Topology.Algebra.InfiniteSum.NatInt
import TauCeti.Analysis.Complex.Circle.Basic
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
import TauCeti.Analysis.Calculus.InverseFunctionTheorem
import TauCeti.Analysis.Calculus.ContinuousLinearMapInverse
import TauCeti.RingTheory.Valuation.Discrete.Basic
import TauCeti.Data.ZMod.ChineseRemainder
import TauCeti.Analysis.Normed.Ring.Basic
import TauCeti.Topology.IsLocalHomeomorph.Basic
import TauCeti.Topology.SeparatedMap
import TauCeti.CategoryTheory.Monoidal.Closed.InternalCurrying
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Unitary
import TauCeti.CategoryTheory.Subfunctor.Basic
import TauCeti.Analysis.Normed.Algebra.NoSmallSubgroups
import TauCeti.Analysis.SpecialFunctions.Hyperbolic
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.GroupTheory.GroupAction.Burnside
import TauCeti.GroupTheory.DoubleCoset.Inv
import TauCeti.GroupTheory.DoubleCoset.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Transpose
import TauCeti.LinearAlgebra.Matrix.BilinearForm
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Lift
import TauCeti.Topology.Algebra.Group.Basic
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.Algebra.Homology.Embedding.Restriction.Homology
import TauCeti.Algebra.Homology.Linear
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.Algebra.Module.LocalizedModule.Map
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.EqToHom
import TauCeti.LinearAlgebra.Eigenspace.Separation
import TauCeti.LinearAlgebra.Trace.Submodule
import TauCeti.LinearAlgebra.Trace.Exact
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.CategoryTheory.Sites.Linear
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.LinearAlgebra.Matrix.BaseChange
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
import TauCeti.LinearAlgebra.Eigenspace.JointEigenvector.Basic
import TauCeti.LinearAlgebra.Eigenspace.JointEigenvector.Invariant
import TauCeti.Analysis.SpecialFunctions.Exp.Periodic
import TauCeti.LinearAlgebra.Eigenspace.DiagonalBasis
import TauCeti.LinearAlgebra.Basis.Diagonal
import TauCeti.GroupTheory.Perm.Fin
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Map
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.LinearAlgebra.Matrix.Triangular
import TauCeti.Algebra.BigOperators.Finset.Pairs
import TauCeti.Data.Set.Lattice
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.Algebra.Field.LinearFractional
import TauCeti.Data.Rat.NumDenDvd
import TauCeti.Algebra.GroupWithZero.Fin.Tuple
import TauCeti.Topology.PathComponent
import TauCeti.Topology.Connected.Basic
import TauCeti.Topology.Algebra.Module.Quotient
import TauCeti.Topology.Algebra.Group.Quotient.Basic
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Data.Fin.PartialProd
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.GroupTheory.GroupAction.ConjAct
import TauCeti.Topology.Homeomorph.Quotient
import TauCeti.Topology.Homeomorph.SetCongr
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.Topology.Algebra.ContinuousMonoidHom.Basic
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.LinearAlgebra.Dual.FiniteProjective
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.Topology.Discrete
import TauCeti.Data.Setoid.Basic
import TauCeti.LinearAlgebra.Basis.Basic
import TauCeti.Data.Nat.Factorization.Basic
import TauCeti.Algebra.Ring.NegOnePow
import TauCeti.Algebra.Polynomial.BigOperators
import TauCeti.Algebra.BigOperators.Finset.Fiber.Basic
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Algebra.Ring.Idempotent.Units
import TauCeti.Algebra.Group.Prod
import TauCeti.Algebra.Algebra.Equiv
import TauCeti.Logic.Function.Extend
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.LinearAlgebra.Matrix.Adjugate.Basic
import TauCeti.LinearAlgebra.Matrix.Module
import TauCeti.LinearAlgebra.Matrix.ConjTranspose
import TauCeti.Data.Matrix.Basic
import TauCeti.GroupTheory.Perm.Basic
import TauCeti.Data.Int.Cast.Basic
import TauCeti.LinearAlgebra.Trace.Prod
import TauCeti.Data.ZMod.FinEquiv
import TauCeti.Algebra.Module.Submodule.Pointwise
import TauCeti.LinearAlgebra.Dimension.DirectSum
import TauCeti.Algebra.Group.Subgroup.Map
import TauCeti.Data.ZMod.Units
import TauCeti.Algebra.BigOperators.Finset.Range
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Checks for the trivial nebentypus

* In odd weight `k` the trivial character has `χ(-1) = 1`, while a nonzero form of weight `k`
  needs `χ(-1) = (-1)ᵏ = -1`. So every form with trivial character is zero, and the zero form
  lies in every character space.
* At level one every form has trivial nebentypus. In weight four the decomposition
  `M₄(1, 1) = S₄(1, 1) ⊕ E₄(1, 1)`
  (`TauCeti.isCompl_eisensteinSubspace_range_cuspToModFormCharSpace`) has dimensions
  `1 = 0 + 1`.
* At level `11` and weight two the forms of trivial nebentypus are the forms on `Γ₀(11)`
  (`TauCeti.modFormCharSpaceOneEquiv`). The decomposition `M₂(11, 1) = S₂(11, 1) ⊕ E₂(11, 1)`
  (`TauCeti.isCompl_weightTwoEisensteinSubspace_range_cuspToModFormCharSpace`) has dimensions
  `2 = 1 + 1`: `X₀(11)` has genus `1` and two cusps.
-/

public section

open ModularForm TauCeti CongruenceSubgroup Matrix.SpecialLinearGroup
open scoped MatrixGroups

namespace TauCeti.Examples.TrivialNebentypus

/-- In odd weight the trivial character has `χ(-1) = 1 ≠ (-1)ᵏ`, so a form with trivial
character is zero (`TauCeti.modFormCharSpace_one_eq_bot_of_odd`). The zero form lies in every
character space. -/
example (N : ℕ) {k : ℤ} (hk : Odd k) :
    (((1 : (ZMod N)ˣ →* ℂˣ) (-1) : ℂˣ) : ℂ) = 1 ∧ (1 : ℂ) ≠ (-1) ^ k ∧
      (∀ f ∈ modFormCharSpace (N := N) k 1, f = 0) ∧
      ∀ χ : (ZMod N)ˣ →* ℂˣ, (0 : ModularForm ((Gamma1 N).map (mapGL ℝ)) k) ∈
        modFormCharSpace k χ := by
  have hne : (1 : ℂ) ≠ (-1) ^ k := by
    rw [hk.neg_one_zpow]
    norm_num
  exact ⟨by simp, hne, fun f hf ↦ by simpa using (modFormCharSpace_one_eq_bot_of_odd hk).le hf,
    fun χ ↦ Submodule.zero_mem _⟩

/-- At level one and weight four, `M₄(1, 1)` is all of `M₄(SL(2, ℤ))`, of dimension `1`. Its cusp
part is `0`, as `S₄(SL(2, ℤ)) = 0`, so its Eisenstein part has dimension `1`. -/
example : Module.finrank ℂ (modFormCharSpace (N := 1) ((4 : ℕ) : ℤ) 1) = 1 ∧
    Module.finrank ℂ (LinearMap.range (cuspToModFormCharSpace (N := 1) ((4 : ℕ) : ℤ) 1)) = 0 ∧
    Module.finrank ℂ (eisensteinSubspace (N := 1) (k := 4) 1 (by norm_num)) = 1 := by
  have hM : Module.finrank ℂ (modFormCharSpace (N := 1) ((4 : ℕ) : ℤ) 1) = 1 := by
    rw [modFormCharSpace_one_level_one, finrank_top,
      (modularFormGamma1OneEquiv ((4 : ℕ) : ℤ)).finrank_eq]
    exact Module.finrank_eq_of_rank_eq levelOne_weight_four_rank_one
  have hS : Module.finrank ℂ
      (LinearMap.range (cuspToModFormCharSpace (N := 1) ((4 : ℕ) : ℤ) 1)) = 0 := by
    have hzero : Module.finrank ℂ (CuspForm 𝒮ℒ ((4 : ℕ) : ℤ)) = 0 :=
      Module.finrank_eq_zero_of_rank_eq_zero
        (CuspForm.rank_eq_zero_of_weight_lt_twelve (by norm_num))
    refine Nat.eq_zero_of_le_zero ((LinearMap.finrank_range_le _).trans ?_)
    rw [← hzero, ← (cuspFormGamma1OneEquiv ((4 : ℕ) : ℤ)).finrank_eq]
    exact Submodule.finrank_le _
  have h := Submodule.finrank_add_eq_of_isCompl
    (isCompl_eisensteinSubspace_range_cuspToModFormCharSpace (N := 1) (k := 4) 1 (by norm_num))
  refine ⟨hM, hS, ?_⟩
  omega

/-- At level `11` and weight two, `M₂(11, 1)` is `M₂(Γ₀(11))`, of dimension `2`. Its cusp part is
`S₂(Γ₀(11))`, of dimension `1`, so its Eisenstein part has dimension `1`. -/
example : Module.finrank ℂ (modFormCharSpace (N := 11) 2 1) = 2 ∧
    Module.finrank ℂ (LinearMap.range (cuspToModFormCharSpace (N := 11) 2 1)) = 1 ∧
    Module.finrank ℂ (weightTwoEisensteinSubspace (N := 11) 1) = 1 := by
  have hM : Module.finrank ℂ (modFormCharSpace (N := 11) 2 1) = 2 := by
    rw [(modFormCharSpaceOneEquiv 11 2).finrank_eq]
    exact Examples.Dimension.finrank_modularForm_Gamma0_eleven_two
  have hS : Module.finrank ℂ (LinearMap.range (cuspToModFormCharSpace (N := 11) 2 1)) = 1 := by
    rw [LinearMap.finrank_range_of_inj (cuspToModFormCharSpace_injective 2 1),
      Examples.Nebentypus.finrank_cuspFormCharSpace_one_eleven]
  have h := Submodule.finrank_add_eq_of_isCompl
    (isCompl_weightTwoEisensteinSubspace_range_cuspToModFormCharSpace (N := 11) 1)
  refine ⟨hM, hS, ?_⟩
  omega

end TauCeti.Examples.TrivialNebentypus
