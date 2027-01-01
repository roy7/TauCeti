/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicTopology.DGLocalSystem.Path.BrownModel.ConstantLoop
public import TauCeti.AlgebraicTopology.Homotopy.LoopSpace.ConstantLoopKernel
public import TauCeti.AlgebraicTopology.Homotopy.LoopSpace.NonTorsionKernel
public import TauCeti.AlgebraicTopology.PathComponent
public import TauCeti.AlgebraicTopology.Sphere.HomotopyGroup
public import TauCeti.AlgebraicTopology.UniversalCover.Torus.EilenbergMacLane
import TauCeti.Geometry.Sphere.Connected
public import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Combinatorics.SimpleGraph.Init
import TauCeti.AlgebraicTopology.DGLocalSystem.Path.BrownModel.PathComponent
import TauCeti.AlgebraicTopology.Singular.Cubical.Additivity
import TauCeti.AlgebraicTopology.Homotopy.LoopSpace.ModTwoVanishing
import TauCeti.AlgebraicTopology.Homotopy.LoopSpace.Acyclic
import TauCeti.AlgebraicTopology.Homotopy.LoopSpace.PowerTorsion
import TauCeti.AlgebraicTopology.Homotopy.LoopSpace.SerreClass
import TauCeti.Topology.MappingSpace.Sphere.FreeLoop
import TauCeti.AlgebraicTopology.Singular.FilteredSpace.Comparison
import TauCeti.AlgebraicTopology.Singular.Cubical.MonoidAlgebra.CoefficientPairing.CochainMap
import TauCeti.AlgebraicTopology.Singular.Cubical.MonoidAlgebra.CochainComplex
import TauCeti.AlgebraicTopology.DGLocalSystem.Path.BrownModel.Independence
import TauCeti.AlgebraicTopology.DGLocalSystem.Path.BrownModel.QuasiIso
import TauCeti.AlgebraicTopology.DGLocalSystem.Path.BrownModel.PositiveCell
import TauCeti.AlgebraicTopology.Singular.Cubical.CrossProduct.Relative
import TauCeti.AlgebraicTopology.DGLocalSystem.Path.BrownModel.Skeleton
import TauCeti.AlgebraicTopology.DGLocalSystem.Path.BrownModel.BasepointChange
import TauCeti.AlgebraicTopology.DGLocalSystem.Path.BrownModel.ZeroCell
import TauCeti.AlgebraicTopology.Homotopy.LoopSpace.ConnectedMap
import TauCeti.Topology.Homotopy.HomotopyGroup.ConnectedMap.Loop
import TauCeti.AlgebraicTopology.DGLocalSystem.Path.ReplacementCell
import TauCeti.Topology.PathSpace.Moore.CornerPaths
import TauCeti.AlgebraicTopology.DGLocalSystem.LoopAlgebra.WeakHomotopyEquivalence
import TauCeti.Topology.PathSpace.Moore.Replacement.Point
import TauCeti.AlgebraicTopology.Homotopy.LoopSpace.FreeLoop
import TauCeti.Topology.MappingSpace.HomotopyGroup
import TauCeti.Topology.MappingSpace.Fibration
import TauCeti.Topology.Homotopy.Extension.Sphere
import TauCeti.Topology.Homotopy.Extension.Collapse
import TauCeti.AlgebraicTopology.DGLocalSystem.Path.Pullback
import TauCeti.AlgebraicTopology.Singular.Cubical.Comparison.Relative.FiberHomotopy.Cube
import TauCeti.AlgebraicTopology.DGLocalSystem.Path.Excision
import TauCeti.AlgebraicTopology.Singular.Fibration.Cubical.Skeleton
import TauCeti.AlgebraicTopology.Singular.Fibration.Cubical.Cells
import TauCeti.AlgebraicTopology.Singular.Cubical.Comparison.Relative.Additivity
import TauCeti.AlgebraicTopology.Singular.Cubical.Comparison.Relative.FiberHomotopy.RankOne
import TauCeti.AlgebraicTopology.Singular.Cubical.Comparison.Relative.FiberHomotopy.Basic
import TauCeti.AlgebraicTopology.Singular.Cubical.Comparison.Relative.Kunneth
import TauCeti.AlgebraicTopology.Singular.Cubical.MonoidAlgebra.Relative.QuasiIso
import TauCeti.AlgebraicTopology.DGLocalSystem.Path.ZeroCell
import TauCeti.AlgebraicTopology.DGLocalSystem.Path.BasepointChange
import TauCeti.AlgebraicTopology.DGLocalSystem.Path.From
import TauCeti.AlgebraicTopology.Singular.Cubical.MonoidAlgebra.ZeroSkeleton
import TauCeti.AlgebraicTopology.Singular.Cubical.Comparison.Relative.Cube.Free
import TauCeti.AlgebraicTopology.DGLocalSystem.FiberHomotopyEquiv
import TauCeti.AlgebraicTopology.DGLocalSystem.Transport
import TauCeti.AlgebraicTopology.Singular.Cubical.MonoidAlgebra.HomotopyInvariance
import TauCeti.Topology.PathSpace.Moore.Replacement.FiberHomotopyEquiv
import TauCeti.Topology.PathSpace.Moore.Replacement.Restrict
import TauCeti.AlgebraicTopology.Singular.Cubical.MonoidAlgebra.Prism
import TauCeti.AlgebraicTopology.Singular.Cubical.MonoidAlgebra.TrivialAction
import TauCeti.AlgebraicTopology.Singular.Cubical.CrossProduct.Assoc
import TauCeti.AlgebraicTopology.Homotopy.LoopSpace.Aspherical
import TauCeti.AlgebraicTopology.Singular.Homotopy.HomotopyDiscrete
import TauCeti.Topology.Homotopy.HomotopyGroup.TotallyDisconnected
import TauCeti.Topology.Homotopy.SerreFibration.Section
import TauCeti.Analysis.SpecialFunctions.Trigonometric.UnitInterval
import TauCeti.Topology.Instances.AddCircle.UnitInterval
import TauCeti.AlgebraicTopology.UniversalCover.Circle.EilenbergMacLane
import TauCeti.AlgebraicTopology.UniversalCover.Circle.HigherHomotopy
import TauCeti.Topology.Homotopy.HomotopyGroup.TopologicalVectorSpace
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.PowerTorsion
import TauCeti.AlgebraicTopology.EilenbergMacLane.PowerTorsion
import TauCeti.AlgebraicTopology.ClassifyingSpace.Exponent
import TauCeti.AlgebraicTopology.ClassifyingSpace.Torsion
import TauCeti.RepresentationTheory.Homological.GroupHomology.LocallyFinite
import TauCeti.AlgebraicTopology.Homotopy.ModTwoVanishing
import TauCeti.AlgebraicTopology.Homotopy.AcyclicCover
import TauCeti.Topology.Homotopy.MappingPath.WeakHomotopyEquivalence
import TauCeti.Topology.Homotopy.SerreFibration.FundamentalGroup
import TauCeti.Topology.Homotopy.MappingPath.Lift
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.TwoDivisible
import TauCeti.AlgebraicTopology.Singular.Coefficients.TwoDivisible
import TauCeti.AlgebraicTopology.EilenbergMacLane.Homology
import TauCeti.AlgebraicTopology.ClassifyingSpace.UniquelyDivisible
import TauCeti.AlgebraicTopology.ClassifyingSpace.LocalizationAway
import TauCeti.RepresentationTheory.Homological.GroupHomology.LocalizationAway
import TauCeti.RepresentationTheory.Homological.GroupHomology.InfiniteCyclic
import TauCeti.AlgebraicTopology.ClassifyingSpace.Prod
import TauCeti.AlgebraicTopology.ClassifyingSpace.Homology.Basic
import TauCeti.AlgebraicTopology.Singular.Twisted.EquivariantMap
import TauCeti.AlgebraicTopology.LocalCoefficient.QuotientCovering.Trivialization
import TauCeti.AlgebraicTopology.Singular.Coinvariants
import TauCeti.AlgebraicTopology.Singular.Transfer.Degree
import TauCeti.RepresentationTheory.Homological.ChangeOfGroups
import TauCeti.RepresentationTheory.Homological.GroupHomology.Naturality
import TauCeti.RepresentationTheory.Homological.GroupHomology.Resolution
import TauCeti.AlgebraicTopology.Singular.Kunneth.Sequence
import TauCeti.RepresentationTheory.Homological.GroupHomology.DirectedUnion
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.One.ULift
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.One.Naturality
import TauCeti.AlgebraicTopology.Singular.Fibration.Comparison
import TauCeti.AlgebraicTopology.Homotopy.CWApproximation.Sigma
import TauCeti.Topology.Homotopy.HomotopyGroup.WeakHomotopyEquivalence.Sigma
import TauCeti.AlgebraicTopology.Singular.Fibration.Disk
import TauCeti.AlgebraicTopology.Singular.Fibration.Deformation
import TauCeti.AlgebraicTopology.Homotopy.Relative.Deformation
import TauCeti.AlgebraicTopology.Singular.Fibration.Skeleton
import TauCeti.AlgebraicTopology.Homotopy.Relative.SerreFibration
import TauCeti.AlgebraicTopology.Singular.SerreClass
import TauCeti.CategoryTheory.Abelian.SerreClass.MorphismProperty
import TauCeti.CategoryTheory.Abelian.GrothendieckAxioms.ObjectProperty
import TauCeti.Topology.Homotopy.SerreFibration.WeakHomotopyEquivalence
import TauCeti.Topology.Homotopy.SerreFibration.Connected
import TauCeti.Topology.Homotopy.SerreFibration.RelativeCube
import TauCeti.AlgebraicTopology.EilenbergMacLane.LoopSpace
import TauCeti.AlgebraicTopology.EilenbergMacLane.HomotopyEquiv
import TauCeti.Topology.Homotopy.MappingPath.PathFibration
import TauCeti.Topology.PathSpace.Prepend
import TauCeti.AlgebraicTopology.Singular.FilteredSpace.Skeleton
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.Isomorphism
import TauCeti.AlgebraicTopology.Singular.Cubical.Based.HomotopyClass
import TauCeti.AlgebraicTopology.Singular.Cubical.Based.Retraction
import TauCeti.AlgebraicTopology.Homotopy.LoopSpace.ReducedHomology
import TauCeti.Topology.PathSpace.Moore.Comparison.Trans
import TauCeti.Topology.UnitInterval.NNReal
import TauCeti.Analysis.Quaternion.Basic
import TauCeti.LinearAlgebra.Submodule.LineExtension
import TauCeti.AlgebraicTopology.Singular.Homotopy.ConnectedMap
import TauCeti.AlgebraicTopology.Singular.Homotopy.RelHomotopyGroup
import TauCeti.AlgebraicTopology.Singular.Homotopy.WeakHomotopyEquivalence
import TauCeti.AlgebraicTopology.Singular.Cubical.LocalCoefficients.Compression
import TauCeti.AlgebraicTopology.Singular.Cubical.CoherentHomotopy
import TauCeti.AlgebraicTopology.Singular.Cubical.LocalCoefficients.Comparison.Homotopy
import TauCeti.AlgebraicTopology.Singular.Cubical.Comparison.Relative.Cube.Generator
import TauCeti.AlgebraicTopology.Singular.Cubical.Comparison.Relative.Cube.Face
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.Cubical.Relative
import TauCeti.Topology.Homotopy.HomotopyGroup.TransAt
import TauCeti.AlgebraicTopology.Singular.IntervalGenerator
import TauCeti.AlgebraicTopology.Disk.CubeBoundary
import TauCeti.AlgebraicTopology.SemilocallySimplyConnected.Subspace
import TauCeti.AlgebraicTopology.FundamentalGroup.Incompressible
import TauCeti.AlgebraicTopology.Cellular.Homology
import TauCeti.AlgebraicTopology.Cellular.SkeletonNeighborhood
import TauCeti.AlgebraicTopology.Singular.Twisted.Equivalence
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.Excision
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.Family.Basic
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.Equivalence
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.HomotopyInvariance
import TauCeti.AlgebraicTopology.Singular.Twisted.Small.QuasiIso
import TauCeti.AlgebraicTopology.Singular.Twisted.Excision
import TauCeti.AlgebraicTopology.Singular.Twisted.Small.Relative
import TauCeti.Topology.CWComplex.Classical.Sphere.Basic
import TauCeti.AlgebraicTopology.Singular.Cubical.Kunneth
import TauCeti.AlgebraicTopology.Singular.Cubical.Comparison.Relative.Homotopy
import TauCeti.AlgebraicTopology.Singular.Cubical.Comparison.HomotopyInvariance
import TauCeti.AlgebraicTopology.Singular.ModuleChains.Contractible
import TauCeti.AlgebraicTopology.Singular.Cubical.Normalization
import TauCeti.AlgebraicTopology.Singular.KoszulBraiding
import TauCeti.AlgebraicTopology.SimplicialSet.KoszulBraiding
import TauCeti.AlgebraicTopology.SimplicialSet.EilenbergZilber
import TauCeti.AlgebraicTopology.SimplicialObject.AlexanderWhitney
import TauCeti.AlgebraicTopology.SimplexCategory.Subinterval
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.SimplicialObject
import TauCeti.AlgebraicTopology.Singular.MayerVietoris.Relative
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Relative.MayerVietoris
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Coefficients
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Restrict
import TauCeti.CategoryTheory.Limits.Shapes.SingleObj
import TauCeti.Topology.Homotopy.Quotient
import TauCeti.Topology.ContinuousMap.Glue.Halves
import TauCeti.Topology.Homotopy.Lifting.OpenBox
import TauCeti.Topology.Homotopy.Lifting.Relative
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
import TauCeti.Algebra.Module.LocalizedModule.Away.Int
import TauCeti.Algebra.Module.ZMod.TensorProduct
import TauCeti.Algebra.Homology.Monoidal.Homology.Kunneth.Flat
import TauCeti.Algebra.Homology.Monoidal.Homology.Braiding
import TauCeti.Algebra.Homology.Monoidal.Homology.Associativity
import TauCeti.Algebra.Homology.HomologicalComplex.SerreClass
import TauCeti.Algebra.Homology.DerivedCategory.KProjective
import TauCeti.Algebra.Homology.DG.Twisted.RowFinite.SpectralSequence.FirstDifferential
import TauCeti.Algebra.Homology.DG.Twisted.RowFinite.Attach.Filtration
import TauCeti.Algebra.Homology.DG.Twisted.RowFinite.Attach.Relative
import TauCeti.Algebra.Homology.DG.Twisted.RowFinite.Attach.QuasiIso
import TauCeti.Algebra.Homology.ModuleCat.Shift.Sequence
import TauCeti.Algebra.Homology.SpectralSequence.Filtered.TopColumn
import TauCeti.Algebra.Homology.SpectralObject.Edge
import TauCeti.Algebra.Homology.DG.Twisted.RowFinite.Lifting
import TauCeti.Algebra.Homology.SpectralSequence.Filtered.Exhaustive
import TauCeti.Algebra.Homology.SpectralSequence.Filtered.Comparison
import TauCeti.Algebra.Homology.SpectralObject.ConvergingComparison
import TauCeti.Algebra.Homology.SpectralObject.ConvergingSpectralSequence
import TauCeti.Algebra.Homology.SpectralSequence.Convergence.Comparison
import TauCeti.Algebra.Homology.SpectralObject.Basic
import TauCeti.Algebra.Homology.SpectralObject.PageHomology
import TauCeti.Algebra.Homology.SpectralObject.EpiMono
import TauCeti.Algebra.Homology.SpectralSequence.Filtered.FirstPage
import TauCeti.Algebra.Homology.SpectralSequence.Comparison
import TauCeti.Algebra.Homology.SpectralSequence.Degeneration
import TauCeti.Algebra.Homology.SpectralSequence.SerreClass
import TauCeti.Algebra.Homology.ShortComplex.SerreClass
import TauCeti.Algebra.Homology.HomotopyCategory.Triangulated
import TauCeti.Algebra.Homology.DG.Twisted.RowFinite.QuasiIso
import TauCeti.Algebra.Homology.ModuleCat.Subobject
import TauCeti.Algebra.Homology.DG.Module.Augmentation
import TauCeti.Algebra.Homology.DG.Module.Right.Restriction.Cohomology
import TauCeti.Algebra.Homology.DG.Bimodule.TensorProduct.Lift
import TauCeti.Algebra.Homology.ModuleCat.Tensor.Basic
import TauCeti.Algebra.Homology.DG.Module.TensorProduct.Complex
import TauCeti.RingTheory.GradedAlgebra.AlgHom
import TauCeti.Algebra.Homology.HomologySequenceBiprod
import TauCeti.Algebra.Homology.Boundaries
import TauCeti.Algebra.Homology.ModuleCat.ShortExact
import TauCeti.Algebra.Homology.DerivedCategory.MappingCone
import TauCeti.Algebra.Homology.HomotopyCategory.ShortExact
import TauCeti.Algebra.Homology.Monoidal.Summand
import TauCeti.Algebra.Homology.Monoidal.Basic
import TauCeti.Algebra.Homology.ShortComplex.LeftHomology
import TauCeti.CategoryTheory.Abelian.DiagramLemmas.CokernelComp
import TauCeti.CategoryTheory.Monoidal.Linear
import TauCeti.AlgebraicTopology.UniversalCover.Circle.FundamentalGroup
import TauCeti.Algebra.Group.ZMultiples
import TauCeti.AlgebraicTopology.UniversalCover.Deck.FundamentalGroup.Basic
import TauCeti.Algebra.Group.MulOpposite
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Quotient.Covering
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Quotient.Basic
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Fiber.Transport
import TauCeti.AlgebraicTopology.ClassifyingSpace.CWComplex
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.CWComplex.OrderedMap
import TauCeti.AlgebraicTopology.ClassifyingSpace.WeakContractibility
import TauCeti.AlgebraicTopology.SimplicialComplex.Join.WeakContractibility
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Cone
import TauCeti.AlgebraicTopology.SimplicialComplex.Join.Basic
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Restriction
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Compact
import TauCeti.Topology.Homotopy.HomotopyGroup.FundamentalGroupAction
import TauCeti.AlgebraicTopology.SemilocallySimplyConnected.Covering
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.LocallyPathConnected
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Homotopy
import TauCeti.AlgebraicTopology.UniversalCover.Deck.Quotient.ActingGroup
import TauCeti.AlgebraicTopology.EilenbergMacLane.Covering
import TauCeti.Topology.Homotopy.HomotopyGroup.Covering
import TauCeti.Topology.Homotopy.GenLoop.Covering
import TauCeti.AlgebraicTopology.UniversalCover.Classification.Pointed.Basic
import TauCeti.Topology.Homotopy.DeformationRetract
import TauCeti.Topology.Homeomorph.Extend
import TauCeti.Topology.CWComplex.Classical.Zero
import TauCeti.AlgebraicTopology.FundamentalGroup.HomotopyEquiv
import TauCeti.AlgebraicTopology.EilenbergMacLane.WeakHomotopyEquivalence
import TauCeti.AlgebraicTopology.Homotopy.CellAttachment
import TauCeti.AlgebraicTopology.Homotopy.Relative.Skeleton
import TauCeti.Topology.CWComplex.Classical.Skeleton.Compression
import TauCeti.Analysis.Convex.Radial.Push
import TauCeti.Analysis.Convex.Gauge.Translate
import TauCeti.Analysis.LocallyConvex.Bounded
import TauCeti.Topology.CWComplex.Classical.Skeleton.CellDeformation
import TauCeti.Topology.Homotopy.AvoidPoint
import TauCeti.Topology.CWComplex.Abstract.AttachCells
import TauCeti.Topology.CWComplex.Abstract.Trans
import TauCeti.Topology.CWComplex.Classical.Trans
import TauCeti.AlgebraicTopology.FundamentalGroup.BasepointChange
import TauCeti.Topology.Homotopy.Extension.Prod
import TauCeti.AlgebraicTopology.UniversalCover.Covering
import TauCeti.Topology.Covering.Comp
import TauCeti.Topology.Maps.FiniteSheets
import TauCeti.Topology.Covering.Homeomorph
import TauCeti.Topology.Homotopy.Monodromy.Functoriality
import TauCeti.AlgebraicTopology.Homotopy.Whitehead
import TauCeti.AlgebraicTopology.Homotopy.Relative.ConnectedMap
import TauCeti.AlgebraicTopology.Homotopy.Relative.Disk
import TauCeti.Topology.CWComplex.Classical.Compression
import TauCeti.Topology.CWComplex.Classical.Skeleton.Homotopy
import TauCeti.Topology.Homotopy.Extension.Cube
import TauCeti.AlgebraicTopology.Homotopy.Relative.Exact
import TauCeti.AlgebraicTopology.Homotopy.Relative.Compression
import TauCeti.Topology.CWComplex.Classical.Cylinder
import TauCeti.Topology.CWComplex.Classical.Image
import TauCeti.Topology.MetricSpace.Isometry.Basic
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Relabel.Basic
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Finite
import TauCeti.AlgebraicTopology.SimplicialComplex.Simplex.Realization
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Coordinates
import TauCeti.Topology.Separation.Sigma
import TauCeti.Topology.CWComplex.Abstract.OpenCell
import TauCeti.Topology.CWComplex.Abstract.ClosedEmbedding
import TauCeti.Topology.UnitInterval.PathConnected
import TauCeti.Topology.Category.TopCat.OpenEmbedding
import TauCeti.CategoryTheory.Limits.Types.Pushouts
import TauCeti.Topology.Category.TopCat.ClosedEmbedding
import TauCeti.Topology.Category.TopCat.Limits.Basic
import TauCeti.Topology.Coherent
import TauCeti.Topology.Homeomorph.Sigma
import TauCeti.Topology.Category.TopCat.WeakEquivalence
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
import TauCeti.Topology.Homotopy.Extension.CWComplex
import TauCeti.Topology.CWComplex.Classical.Subcomplex
import TauCeti.Topology.CWComplex.Classical.Skeleton.Induction
import TauCeti.Topology.CWComplex.Classical.OpenCells.Basic
import TauCeti.Topology.CWComplex.Classical.Quotient
import TauCeti.Topology.Homotopy.Extension.Ball
import TauCeti.Topology.Homotopy.Affine
import TauCeti.Topology.Homotopy.Extension.NDRPair
import TauCeti.Topology.ContinuousMap.ApplyProdMk
import TauCeti.Algebra.Category.ModuleCat.ZModCoefficientSequence
import TauCeti.Algebra.Homology.ExactSequence
import TauCeti.CategoryTheory.Filtration.Comparison
import TauCeti.Algebra.Category.ModuleCat.Products
import TauCeti.Algebra.Homology.Bifunctor.Homotopy
import TauCeti.Algebra.Homology.Monoidal.Tensor.Differential
import TauCeti.RingTheory.GradedAlgebra.SignedDerivation.Basic
import TauCeti.Algebra.Homology.ShortComplex.Colimit
import TauCeti.Algebra.Homology.ModuleCat.Biprod
import TauCeti.Algebra.Homology.HomotopyCofiber
import TauCeti.Algebra.Homology.ComplexShape.Basic
import TauCeti.Algebra.Category.ModuleCat.Annihilated
import TauCeti.CategoryTheory.Abelian.CommSq.Basic
import TauCeti.AlgebraicTopology.SimplicialSet.Horn
import TauCeti.CategoryTheory.Monoidal.Closed.Cartesian
import TauCeti.CategoryTheory.Monoidal.Closed.Curry
import TauCeti.Algebra.Homology.ModuleCat.QuasiIso
import TauCeti.Algebra.Homology.HomotopyCategory.HomComplex.Basic
import TauCeti.RepresentationTheory.Homological.GroupHomology.Transfer.Basic
import TauCeti.RepresentationTheory.Homological.GroupHomology.Functoriality
import TauCeti.RepresentationTheory.Homological.GroupHomology.Shapiro
import TauCeti.Algebra.Homology.Embedding.HomEquiv
import TauCeti.Algebra.Homology.Embedding.ExtendHomology.Sequence
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.Analysis.Normed.Module.Ball.Action
import TauCeti.AlgebraicTopology.Sphere.Puncture
import TauCeti.Topology.Homotopy.Punctured.StarConvex
import TauCeti.Topology.Algebra.SeparationQuotient.Basic
import TauCeti.Analysis.Normed.Module.Ball
import TauCeti.Analysis.Normed.Module.RCLike.Real
import TauCeti.Analysis.Convex.Star
import TauCeti.Topology.ContinuousMap.Precomp
import TauCeti.RepresentationTheory.FiniteIndex
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Topology.Algebra.Module.FiniteDimension
import TauCeti.Analysis.Convex.Segment.Basic
import TauCeti.Algebra.Homology.Monoidal.Homology.Tensor
import TauCeti.Algebra.Homology.Single.Basic
import TauCeti.CategoryTheory.ObjectProperty.Homology
import TauCeti.Algebra.Group.Conj
import TauCeti.CategoryTheory.Monoidal.Preadditive
import TauCeti.CategoryTheory.Linear.Int
import TauCeti.Topology.CompactOpen
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.Algebra.Homology.Embedding.ExtendHomology.Basic
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.Analysis.Complex.Circle.Basic
import TauCeti.Topology.Homotopy.Covering
import TauCeti.AlgebraicTopology.FundamentalGroup.Basic
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Basic
import TauCeti.Topology.IsLocalHomeomorph.Basic
import TauCeti.Topology.SeparatedMap
import TauCeti.RepresentationTheory.Coset
import TauCeti.RepresentationTheory.Homological.GroupCohomology.Resolution
import TauCeti.LinearAlgebra.Basis.SumCoords
import TauCeti.CategoryTheory.Monoidal.Closed.InternalCurrying
import TauCeti.CategoryTheory.Subfunctor.Basic
import TauCeti.Analysis.Normed.Algebra.NoSmallSubgroups
import TauCeti.GroupTheory.Subgroup.Centralizer
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.LinearAlgebra.Charpoly.Quotient
import TauCeti.GroupTheory.Abelianization.Basic
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.CategoryTheory.Monoidal.Cartesian.Basic
import TauCeti.CategoryTheory.Abelian.Subobject
import TauCeti.CategoryTheory.Subobject.Limits
import TauCeti.Algebra.Category.ModuleCat.Projective.Dimension
import TauCeti.Algebra.Category.ModuleCat.FiniteLength.Basic
import TauCeti.Algebra.Category.ModuleCat.Quotient
import TauCeti.LinearAlgebra.FreeModule.PID
import TauCeti.Algebra.Homology.Embedding.Restriction.Homology
import TauCeti.Algebra.Homology.HomologicalComplex.Augmented
import TauCeti.Algebra.Homology.Single.Cokernel
import TauCeti.Algebra.Homology.Linear
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.Algebra.Module.LocalizedModule.Map
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.EqToHom
import TauCeti.RepresentationTheory.FreeOfBasis
import TauCeti.Algebra.MonoidAlgebra.Basis
import TauCeti.Topology.Sets.Opens
import TauCeti.Data.Set.Function
import TauCeti.Algebra.Module.LocalizedModule.Away.Basic
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.Topology.Category.TopCat.Opens
import TauCeti.CategoryTheory.Monoidal.Closed.Basic
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Basic
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.Algebra.Homology.ShortComplex.ModuleCat
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.LinearAlgebra.DirectSum.Finsupp
import TauCeti.LinearAlgebra.Dimension.FinrankOne
import TauCeti.RingTheory.Localization.PrincipalIdealRing
import TauCeti.RepresentationTheory.FDRep.Basic
import TauCeti.Algebra.MonoidAlgebra.RightInvariant
import TauCeti.RepresentationTheory.OfMulAction
import TauCeti.RepresentationTheory.Rep.TensorShortExact
import TauCeti.GroupTheory.Perm.Fin
import TauCeti.RingTheory.LocalRing.Residue
import TauCeti.RingTheory.Jacobson.MulOpposite
import TauCeti.Data.Set.Lattice
import TauCeti.Algebra.Module.SpanRank
import TauCeti.Algebra.Module.LocalizedModule.Basic
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.GroupTheory.OrderOfElement.Cauchy
import TauCeti.Topology.Connected.Basic
import TauCeti.LinearAlgebra.Quotient.Prod
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Homeomorph.SetCongr
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.LinearAlgebra.Dual.FiniteProjective
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.LinearAlgebra.Finsupp.LinearCombination
import TauCeti.Data.Setoid.Basic
import TauCeti.Order.WellFounded.Basic
import TauCeti.Data.List.ProdOfFn
import TauCeti.LinearAlgebra.TensorProduct.Decomposition
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Data.Fin.Tuple.Basic
import TauCeti.Data.Fin.SuccAbove
import TauCeti.Logic.Function.Extend
import TauCeti.Data.Finset.Sum
import TauCeti.Algebra.Ring.Units
import TauCeti.GroupTheory.Perm.Basic
import TauCeti.Data.Int.Cast.Basic
import TauCeti.GroupTheory.GroupAction.Orbit.Basic
import TauCeti.Algebra.Group.Action.Basic
import TauCeti.Algebra.Module.Submodule.Map
import TauCeti.RingTheory.LocalRing.Basic
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd
import TauCeti.Algebra.GradedFunLike
import TauCeti.LinearAlgebra.Submodule.Independent
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Checks of the kernel of the constant loops on tori, spheres and two points

Let `Q` be a space with a point `x`, `𝓛₀Q` its contractible free loops and `i_Q : Q → 𝓛₀Q` the
constant loops. For the DG local system of the path fibration of `𝓛₀Q`, Barraud, Damian,
Humilière and Oancea identify `i_{Q*}` with the map induced on homology by the inclusion
`P_{⋆→Q} 𝓛₀Q → P_{⋆→𝓛₀Q} 𝓛₀Q` of the total spaces, whose kernel is the reduced homology of the
double loop space `Ω²Q` (`TauCeti.kernelBasedConstContractibleMoorePathsInclusionIso`). Lemma 3.41
of their paper says that a path-connected `Q` is aspherical exactly when `Ω²Q` has the homology of
a point (`TauCeti.isAspherical_iff_doubleLoopSpace_singularHomology`), and Proposition 5.11
produces elements of this kernel from the first nontrivial higher homotopy group. This file checks
these statements on examples.

* **Tori.** `T^r = Fin r → Circle` is aspherical (`Circle.isAspherical_pi`), so `Ω²T^r` is path
  connected with vanishing positive-degree homology, the inclusion of path spaces is injective on
  homology, and `i_{T^r}` induces isomorphisms on ordinary homology.
* **The choice of coefficients matters.** On ordinary homology, the homology with coefficients
  pulled back along the augmentation of the loop chains, `i_{Q*}` is split injective for every
  `Q`, since evaluation at the basepoint is a retraction
  (`TauCeti.isSplitMono_constContractibleLoop`). For `Q = S²` its kernel is
  therefore zero, although `π₂(S²) ≠ 0`; with the coefficients of the path fibration, the kernel of
  the inclusion of path spaces in degree zero contains a copy of `ℤ`, so it is not injective. A
  form of Proposition 5.11 for unspecified coefficients would be false.
* **Lemma 3.41 on `S²` and `S³`.** `Ω²S²` is not path connected, since `π₂(S²) ≅ ℤ`, so `S²` is not
  aspherical. `Ω²S³` is path connected, but `π₃(S³) ≅ ℤ` is annihilated by no power of `2`, so
  by the third case of Proposition 5.11 for `d = 2` some class in the kernel of the inclusion of
  path spaces is not killed by `2`.
* **The kernel of `i_{S³*}` is `H₁(Ω²S³) = π₃(S³) = ℤ`.** Since `π₂(S³) = 0`, the first homology
  of `Ω²S³` is `π₃(S³) ≅ ℤ`. Computed through Brown models of `S³` and of `𝓛₀S³` and any
  continuation cocycle lifting the constant loops, the kernel of the direct map `i_{S³*}` in
  degree `-1` is infinite cyclic, so `i_{S³*}` is not injective there. Such Brown models and
  cocycles exist, so this does not hold vacuously. This is the kernel that the cotangent criterion
  of Barraud–Damian–Humilière–Oancea compares with the kernel of the shriek map `π_{U!}` of a
  domain `U ⊆ D*S³`; for a codisc tube around the graph of a one-form, which misses the zero
  section, `π_{U!}` with classical coefficients is bijective (`TauCeti.Examples.ThreeSphereTube`).
* **The third case needs `π₂(Q) = 0` in the source's proof.** On `S²` the contractible loops
  `Ω₀S²` have fundamental group `π₂(S²) ≅ ℤ`, so they are not simply connected, and Serre's
  Hurewicz theorem modulo a class of groups, which the source applies to `Ω₀Q`, does not apply.
  On `S²` the first case holds instead: a copy of `ℤ` in degree zero.
* **The third case asks for a group annihilated by no power of `d`.** For `d = 2` the group `ℤ/4`
  is not `2`-torsion, but `2²` kills it. So if every higher homotopy group of `Q` is `ℤ/4` or
  trivial, the third alternative of `TauCeti.HomotopyGroupsDetectDegree` fails for `d = 2`, although
  such a `Q` satisfies the weaker reading "some `π_ℓ(Q)`, `ℓ ≥ 3`, is not `d`-torsion".
* **Path-connectedness is needed in Lemma 3.41.** For the two-point space `Bool`, every path is
  constant, so `Ω²Bool` is a point and has the homology of a point, and the inclusion of path
  spaces is injective on homology. But `Bool` is not path connected, hence not aspherical. So
  neither Lemma 3.41 nor its form through the kernel of the inclusion of path spaces holds without
  its hypothesis that the space is path connected.

## References

* J.-F. Barraud, M. Damian, V. Humilière, A. Oancea, *Floer homology with DG coefficients.
  Applications to cotangent bundles*, arXiv:2404.07953, Lemma 3.41, Proposition 5.11 and its
  proof.
-/

public section

noncomputable section

open CategoryTheory Limits AlgebraicTopology Metric Module
open scoped Topology Topology.Homotopy

namespace TauCeti

/-! ### Tori -/

/-- **The double loop space of a torus has the homology of a point**: `Ω²T^r` is path connected,
and its integral homology vanishes in every positive degree, since `T^r` is aspherical. -/
example (r : ℕ) :
    PathConnectedSpace (Ω (Ω (Fin r → Circle) 1) (Path.refl 1)) ∧
      ∀ m ≠ 0, IsZero (((singularChains ℤ).obj
        (TopCat.of (Ω (Ω (Fin r → Circle) 1) (Path.refl 1)))).homology m) :=
  (isAspherical_iff_doubleLoopSpace_singularHomology 1).1 (Circle.isAspherical_pi 1)

/-- **On a torus the kernel of the inclusion of path spaces vanishes**: the inclusion
`P_{⋆→T^r} 𝓛₀T^r → P_{⋆→𝓛₀T^r} 𝓛₀T^r` is injective on homology in every degree. -/
example (r n : ℕ) :
    Function.Injective (((singularHomologyFunctor (ModuleCat.{0} ℤ) n).obj (ModuleCat.of ℤ ℤ)).map
      (TopCat.ofHom (basedConstContractibleMoorePathsInclusion (Fin r → Circle) 1))).hom :=
  (Circle.isAspherical_pi 1).injective_singularHomologyMap_basedConstContractibleMoorePathsInclusion
    n

/-- **On a torus the constant loops induce isomorphisms on ordinary homology**, since they are a
weak homotopy equivalence `T^r → 𝓛₀T^r`. -/
example (r n : ℕ) (M : ModuleCat.{0} ℤ) :
    IsIso (((singularHomologyFunctor (ModuleCat.{0} ℤ) n).obj M).map
      (TopCat.ofHom (constContractibleLoop (Q := Fin r → Circle)))) :=
  (Circle.isAspherical_pi 1).isIso_singularHomologyMap_constContractibleLoop M n

/-! ### The two-sphere: the choice of coefficients matters -/

section TwoSphere

variable (x : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)

/-- **With ordinary coefficients, `i_{S²*}` is injective**: the constant loops `S² → 𝓛₀S²` are
injective on integral homology in every degree, although `π₂(S²) ≠ 0`. -/
example (n : ℕ) :
    Function.Injective (((singularHomologyFunctor (ModuleCat.{0} ℤ) n).obj (ModuleCat.of ℤ ℤ)).map
      (TopCat.ofHom (constContractibleLoop (Q := sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))).hom :=
  (ModuleCat.mono_iff_injective _).1 inferInstance

/-- **With the coefficients of the path fibration, the kernel of `i_{S²*}` contains `ℤ` in degree
zero**: there is an injective linear map from `ℤ` into `H₀(P_{⋆→S²} 𝓛₀S²; ℤ)` whose image is
killed by the inclusion of path spaces. -/
example :
    ∃ f : ℤ →ₗ[ℤ] ((singularHomologyFunctor (ModuleCat.{0} ℤ) 0).obj (ModuleCat.of ℤ ℤ)).obj
        (TopCat.of (BasedConstContractibleMoorePaths (sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) x)),
      Function.Injective f ∧ ∀ r, (((singularHomologyFunctor (ModuleCat.{0} ℤ) 0).obj
        (ModuleCat.of ℤ ℤ)).map (TopCat.ofHom (basedConstContractibleMoorePathsInclusion
          (sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) x))).hom (f r) = 0 :=
  have := nontrivial_homotopyGroup_sphere (n := 0) finrank_euclideanSpace_fin x
  exists_injective_singularHomology_basedConstContractibleMoorePaths_zero x

/-- **With the coefficients of the path fibration, `i_{S²*}` is not injective**: the inclusion of
path spaces `P_{⋆→S²} 𝓛₀S² → P_{⋆→𝓛₀S²} 𝓛₀S²` is not injective on `H₀(-; ℤ)`. -/
example :
    ¬Function.Injective (((singularHomologyFunctor (ModuleCat.{0} ℤ) 0).obj
      (ModuleCat.of ℤ ℤ)).map (TopCat.ofHom (basedConstContractibleMoorePathsInclusion
        (sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) x))).hom := by
  intro h
  have := nontrivial_homotopyGroup_sphere (n := 0) finrank_euclideanSpace_fin x
  obtain ⟨f, hf, hf0⟩ := exists_injective_singularHomology_basedConstContractibleMoorePaths_zero
    (R := ℤ) x
  exact one_ne_zero (hf ((h ((hf0 1).trans (map_zero _).symm)).trans (map_zero f).symm))

/-- **`Ω²S²` is not path connected**, since its path components are `π₂(S²) ≅ ℤ`; so `S²` is not
aspherical, as Lemma 3.41 predicts. -/
example : ¬PathConnectedSpace (Ω (Ω (sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) x) (Path.refl x)) ∧
    ¬IsAspherical (sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) x := by
  have := nontrivial_homotopyGroup_sphere (n := 0) finrank_euclideanSpace_fin x
  rw [pathConnectedSpace_doubleLoopSpace_iff]
  exact ⟨not_subsingleton _, fun h ↦ not_subsingleton _ (h.subsingleton_homotopyGroup 0)⟩

/-- **The contractible loops of `S²` have fundamental group `ℤ`**: `π₁(Ω₀S²) ≅ π₂(S²) ≅ ℤ`, through
the inclusion of the path component `Ω₀S²` of the constant loop into `ΩS²`. -/
example : Nonempty (FundamentalGroup (pathComponent (Path.refl x)) (pathComponentSelf _) ≃*
    Multiplicative ℤ) :=
  ⟨(FundamentalGroup.pathComponentMulEquiv _ _).trans <|
    HomotopyGroup.fundamentalGroupLoopSpaceMulEquiv.trans <| AddEquiv.toMultiplicativeRight
      (homotopyGroupSphereAddEquivOfFinrankEq (n := 0) finrank_euclideanSpace_fin x)⟩

/-- **The contractible loops of `S²` are not simply connected**, since `π₂(S²)` is nontrivial. So
the third case of Proposition 5.11, whose proof applies Serre's Hurewicz theorem modulo a class to
`Ω₀Q`, cannot run its argument on `S²`. -/
example : ¬SimplyConnectedSpace (pathComponent (Path.refl x)) := by
  have := nontrivial_homotopyGroup_sphere (n := 0) finrank_euclideanSpace_fin x
  rw [simplyConnectedSpace_pathComponent_iff,
    HomotopyGroup.fundamentalGroupLoopSpaceMulEquiv.toEquiv.subsingleton_congr]
  exact not_subsingleton _

end TwoSphere

/-! ### The three-sphere: the third case of Proposition 5.11 -/

section ThreeSphere

variable (x : sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)

/-- **`Ω²S³` is path connected**, since `π₂(S³) = 0`. -/
example : PathConnectedSpace (Ω (Ω (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) x) (Path.refl x)) :=
  (pathConnectedSpace_doubleLoopSpace_iff x).2
    (subsingleton_homotopyGroup_sphere_of_lt (finrank_euclideanSpace_fin (n := 4)) (by simp) x)

/-- **On `S³` the kernel of the inclusion of path spaces is not `2`-torsion**: some integral
homology class of `P_{⋆→S³} 𝓛₀S³` killed by the inclusion into `P_{⋆→𝓛₀S³} 𝓛₀S³` is not killed by
`2`. The homotopy groups of `S³` detect the degree `2` through the third case of Proposition 5.11:
`π₃(S³) ≅ ℤ` is annihilated by no power `2 ^ m`, since no such power of its generator is trivial. -/
example : ∃ i, ∃ z : ((singularHomologyFunctor (ModuleCat.{0} ℤ) i).obj (ModuleCat.of ℤ ℤ)).obj
      (TopCat.of (BasedConstContractibleMoorePaths (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) x)),
    (((singularHomologyFunctor (ModuleCat.{0} ℤ) i).obj (ModuleCat.of ℤ ℤ)).map
        (TopCat.ofHom (basedConstContractibleMoorePathsInclusion
          (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) x))).hom z = 0 ∧ (2 : ℤ) • z ≠ 0 := by
  let e := homotopyGroupSphereAddEquivOfFinrankEq (n := 1) (finrank_euclideanSpace_fin (n := 4)) x
  have hd : HomotopyGroupsDetectDegree (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) x 2 :=
    .of_forall_exists_zpow_pow_ne_one (ℓ := 0) fun m _ ↦ ⟨Additive.toMul (e.symm 1), fun h ↦ by
      have h' := congrArg (fun a ↦ e (Additive.ofMul a)) h
      simp at h'⟩
  exact hd.exists_smul_ne_zero_singularHomology_basedConstContractibleMoorePaths

/-- **`H₁(Ω²S³; ℤ) ≅ π₃(S³) ≅ ℤ`**: the double loop space of `S³` is path connected, so its first
homology is the abelianized fundamental group `π₁(Ω²S³) ≅ π₃(S³)`, which is infinite cyclic. -/
example : Nonempty (((singularChains ℤ).obj
    (TopCat.of (Ω (Ω (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) x) (Path.refl x)))).homology 1 ≃+
      ℤ) :=
  have := (pathConnectedSpace_doubleLoopSpace_iff x).2
    (subsingleton_homotopyGroup_sphere_of_lt (finrank_euclideanSpace_fin (n := 4)) (by simp) x)
  ⟨((pathLoopSpaceFirstHomologyAddEquiv (Path.refl x)).symm.trans
      (HomotopyGroup.pathLoopSpaceMulEquiv
        (X := sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) 1).toAdditive).trans
    (homotopyGroupSphereAddEquivOfFinrankEq (n := 1) (finrank_euclideanSpace_fin (n := 4)) x)⟩

/-- **The kernel of `i_{S³*}` is `π₃(S³) ≅ ℤ` in degree `-1`.** Let `𝓕 = C_*(Ω𝓛₀S³)` be the DG
local system of the inclusion of the constant loop at `x` into the contractible loops `𝓛₀S³`, and
compute `i_{S³*} : H(S³; i^* 𝓕) → H(𝓛₀S³; 𝓕)` through Brown models `M` and `N` over `ℤ` and a
continuation cocycle `ν` lifting the constant loops up to a homotopy `k`. Since `π₂(S³) = 0`, the
kernel of `i_{S³*}` in cohomological degree `-1`, that is in homological degree `1`, is
`π₃(S³) ≅ ℤ`, the double loop space homology `H₁(Ω²S³)` of the previous example. This holds for
every choice of `M`, `N`, `ν` and `k`. -/
private def threeSphereKernelAddEquiv {H : Type*} {P S : Type} {ind : P → ℤ} {indS : S → ℤ}
    {M : BrownModel (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) x H ℤ P ind}
    {N : BrownModel (contractibleLoops (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
      (constContractibleLoop x) H ℤ S indS}
    (ν : RowFiniteContinuationCocycle
      (M.cocycle.map (loopChainMap ℤ constContractibleLoop rfl)) N.cocycle)
    {k : P → cubicalChainModule
      (MoorePathFrom (contractibleLoops (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
        (constContractibleLoop x)) H ℤ}
    (hk_mem : ∀ y, k y ∈ cubicalChainModuleGrading
      (MoorePathFrom (contractibleLoops (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
        (constContractibleLoop x)) H ℤ (-ind y - 1))
    (hk : ∀ y, cubicalChainModuleDifferential
        (MoorePathFrom (contractibleLoops (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
          (constContractibleLoop x)) H ℤ (k y) +
        rowFiniteSignedMap (R := ℤ)
          (A := loopChainAlgebra (contractibleLoops (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
            (constContractibleLoop x) ℤ)
          (𝒜 := cubicalChainGrading
            (MooreLoopSpace (contractibleLoops (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
              (constContractibleLoop x)) ℤ) k
          ((M.cocycle.map (loopChainMap ℤ constContractibleLoop rfl)).m y) =
      cubicalChainModuleLinearMap ℤ (MoorePathFrom.map constContractibleLoop rfl)
          (M.comparison y) -
        Finsupp.linearCombination
          (loopChainAlgebra (contractibleLoops (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
            (constContractibleLoop x) ℤ) N.comparison (ν.ν y)) :
    ↑(kernel (HomologicalComplex.homologyMap (ν.directMap (fibrationLocalSystem ℤ
      (ContinuousMap.const Unit (constContractibleLoop x)) (constContractibleLoop x)))
        (-(0 + 1 : ℕ))) : ModuleCat.{0} ℤ) ≃+ ℤ :=
  (BrownModel.kernelHomologyMapDirectMapConstContractibleLoopAddEquiv ν hk_mem hk 0
      fun j hj ↦ subsingleton_homotopyGroup_sphere_of_lt (finrank_euclideanSpace_fin (n := 4))
        (by simp; omega) x).symm.trans
    (homotopyGroupSphereAddEquivOfFinrankEq (n := 1) (finrank_euclideanSpace_fin (n := 4)) x)

/-- **The kernel of `i_{S³*}` is nonzero, and the data computing it exist.** `S³` and its
contractible loops have Brown models over `ℤ` (`TauCeti.nonempty_brownModel`), and the constant
loops lift to a continuation cocycle between them
(`TauCeti.BrownModel.exists_rowFiniteContinuationCocycle_map_homotopy`), so the isomorphism
`ker i_{S³*} ≅ ℤ` in degree `-1` above is not vacuous. With these data, `i_{S³*}` is not
injective on `H(S³; i^* 𝓕)` in degree `-1`. -/
example : ∃ (P S : Type) (ind : P → ℤ) (indS : S → ℤ)
    (M : BrownModel (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) x Unit ℤ P ind)
    (N : BrownModel (contractibleLoops (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
      (constContractibleLoop x) Unit ℤ S indS)
    (ν : RowFiniteContinuationCocycle
      (M.cocycle.map (loopChainMap ℤ constContractibleLoop rfl)) N.cocycle),
    Nonempty (↑(kernel (HomologicalComplex.homologyMap (ν.directMap (fibrationLocalSystem ℤ
      (ContinuousMap.const Unit (constContractibleLoop x)) (constContractibleLoop x)))
        (-(0 + 1 : ℕ))) : ModuleCat.{0} ℤ) ≃+ ℤ) ∧
      ¬Function.Injective (HomologicalComplex.homologyMap (ν.directMap (fibrationLocalSystem ℤ
        (ContinuousMap.const Unit (constContractibleLoop x)) (constContractibleLoop x)))
          (-(0 + 1 : ℕ))).hom := by
  obtain ⟨P, ind, ⟨M⟩⟩ := nonempty_brownModel Unit ℤ x
  obtain ⟨S, indS, ⟨N⟩⟩ := nonempty_brownModel Unit ℤ (constContractibleLoop x)
  obtain ⟨ν, k, hk_mem, hk⟩ :=
    M.exists_rowFiniteContinuationCocycle_map_homotopy N constContractibleLoop rfl
  let e := threeSphereKernelAddEquiv x ν hk_mem hk
  refine ⟨P, S, ind, indS, M, N, ν, ⟨e⟩, fun hinj ↦ ?_⟩
  -- The kernel of an injective map is zero, but `e` identifies it with `ℤ`.
  have := (ModuleCat.mono_iff_injective _).2 hinj
  exact one_ne_zero (e.symm.injective
    (@Subsingleton.elim _ (ModuleCat.subsingleton_of_isZero (isZero_kernel_of_mono _)) _ _))

end ThreeSphere

/-! ### `ℤ/4`: annihilated by a power of `2`, but not by `2` -/

/-- **`ℤ/4` is not `2`-torsion, but it is annihilated by `2²`.** So it lies in the class of groups
annihilated by some power of `2`. -/
example : ¬Module.IsTorsionBy ℤ (ZMod 4) 2 ∧
    AddCommGrpCat.isKilledBySomePower 2 (AddCommGrpCat.of (ZMod 4)) := by
  refine ⟨fun h ↦ absurd (h (x := 1)) (by decide),
    (AddCommGrpCat.prop_isKilledBySomePower_iff _ _).2 ⟨2, fun a ↦ ?_⟩⟩
  fin_cases a <;> decide

/-- **Higher homotopy groups of exponent dividing `4` fail the third alternative for `d = 2`.** If
every element of every `π_{ℓ+3}(Q, x)` satisfies `a⁴ = 1`, as when each of these groups is `ℤ/4`
or trivial, then the power `2²` kills them all, so the third alternative of
`TauCeti.HomotopyGroupsDetectDegree Q x 2` fails, although `ℤ/4` is not `2`-torsion. -/
example {Q : Type} [TopologicalSpace Q] (x : Q) (h : ∀ ℓ, ∀ a : π_ (ℓ + 3) Q x, a ^ 4 = 1) :
    ¬∃ ℓ : ℕ, ∀ m : ℕ, 1 ≤ m → ∃ a : π_ (ℓ + 3) Q x, a ^ ((2 : ℤ) ^ m) ≠ 1 := fun ⟨ℓ, hℓ⟩ ↦
  not_forall_exists_zpow_pow_ne_one_of_isKilledBySomePower
    ((AddCommGrpCat.prop_isKilledBySomePower_iff _ _).2
      ⟨2, fun (a : Additive (π_ (ℓ + 3) Q x)) ↦ by
        rw [← ofMul_toMul a, ← ofMul_zpow]
        simp [h]⟩) dvd_rfl hℓ

/-! ### Two points: path-connectedness is needed -/

section TwoPoints

/-- Every loop in `Bool` is constant, and so is every loop of loops. -/
local instance : TotallyDisconnectedSpace (Ω Bool false) :=
  ⟨fun _ _ _ ↦ Set.subsingleton_of_subsingleton⟩

/-- `Bool` is not path connected, hence not aspherical. -/
private theorem not_isAspherical_bool : ¬IsAspherical Bool false := fun h ↦
  Bool.false_ne_true <| have := h.pathConnectedSpace
    isPreconnected_univ.subsingleton (Set.mem_univ _) (Set.mem_univ _)

/-- **Lemma 3.41 needs path-connectedness**: without the hypothesis that the space is path
connected, asphericity is not equivalent to the double loop space having the homology of a point.
The two-point space is a counterexample: its double loop space is a point, and it is not
aspherical. -/
example : ¬∀ (X : Type) [TopologicalSpace X] (x : X), IsAspherical X x ↔
    PathConnectedSpace (Ω (Ω X x) (Path.refl x)) ∧
      ∀ m ≠ 0,
        IsZero (((singularChains ℤ).obj (TopCat.of (Ω (Ω X x) (Path.refl x)))).homology m) := by
  refine fun h ↦ not_isAspherical_bool <| (h Bool false).2 ⟨inferInstance, fun m hm ↦ ?_⟩
  rw [← singularHomologyFunctor_obj_obj]
  exact isZero_singularHomologyFunctor_of_contractibleSpace _ _ hm

/-- **The characterization of asphericity through the kernel of the inclusion of path spaces needs
path-connectedness**: on the two-point space the inclusion `P_{⋆→Q} 𝓛₀Q → P_{⋆→𝓛₀Q} 𝓛₀Q` is
injective on integral homology in every degree, since its kernel is the reduced homology of the
double loop space, which is a point; but the space is not aspherical. -/
example : ¬∀ (Q : Type) [TopologicalSpace Q] (x : Q), IsAspherical Q x ↔ ∀ n, Function.Injective
      (((singularHomologyFunctor (ModuleCat.{0} ℤ) n).obj (ModuleCat.of ℤ ℤ)).map
        (TopCat.ofHom (basedConstContractibleMoorePathsInclusion Q x))).hom := by
  refine fun h ↦ not_isAspherical_bool <| (h Bool false).2 fun n ↦ ?_
  rw [← ModuleCat.mono_iff_injective]
  exact Preadditive.mono_of_isZero_kernel _
    ((kernelBasedConstContractibleMoorePathsInclusionIso (ModuleCat.of ℤ ℤ) Bool false
      n).isZero_iff.2 (isZero_reducedSingularHomologyFunctor_of_contractibleSpace _ _ n))

end TwoPoints

end TauCeti
