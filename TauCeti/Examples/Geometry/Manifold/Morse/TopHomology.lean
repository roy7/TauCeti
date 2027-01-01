/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.AlgebraicTopology.Cellular.RealProjective.Cohomology.Basic
import TauCeti.Geometry.Manifold.Morse.Projectivization
import TauCeti.Geometry.Manifold.Morse.TopHomology
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.MeasureTheory.Covering.Besicovitch
import TauCeti.Geometry.Manifold.Morse.Cell.Band
import TauCeti.AlgebraicTopology.Singular.Triple.Free
import TauCeti.AlgebraicTopology.Cellular.RealProjective.Homology
import TauCeti.AlgebraicTopology.Cellular.RealProjective.Basic
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Involution
import TauCeti.AlgebraicTopology.Cellular.Regular
import TauCeti.AlgebraicTopology.Cellular.Dimension
import TauCeti.AlgebraicTopology.Cellular.TopHomology
import TauCeti.AlgebraicTopology.Cellular.LocalDegree
import TauCeti.Analysis.Calculus.ContDiff.FinInsertNth
import TauCeti.Geometry.Manifold.Morse.Exhaustion
import TauCeti.AlgebraicTopology.Singular.Sublevel
import TauCeti.AlgebraicTopology.Singular.FilteredSpace.Finrank
import TauCeti.AlgebraicTopology.Singular.Triple.Finrank
import TauCeti.AlgebraicTopology.Singular.FilteredSpace.SerreClass
import TauCeti.Geometry.Manifold.Morse.Cell.Homology
import TauCeti.AlgebraicTopology.Cellular.AttachedToBase
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.MorseInequalities
import TauCeti.Geometry.Manifold.Morse.RelCWComplex
import TauCeti.Geometry.Manifold.Morse.Cell.Attachment
import TauCeti.Geometry.Manifold.Morse.AdmissibleCharts
import TauCeti.Geometry.Manifold.Morse.NormalizedChart
import TauCeti.Geometry.Manifold.Morse.ModelTransport
import TauCeti.Geometry.Manifold.Morse.HandleRetraction
import TauCeti.Analysis.Calculus.Morse.HandleRetraction.Basic
import TauCeti.Geometry.Manifold.Morse.MilnorFunction
import TauCeti.Geometry.Manifold.Morse.Deformation.Homology
import TauCeti.Geometry.Manifold.Morse.Deformation
import TauCeti.Geometry.Manifold.IntegralCurve.GlobalFlow
import TauCeti.Dynamics.Flow.Diffeomorph
import TauCeti.Geometry.Manifold.IntegralCurve.Monotone
import TauCeti.Geometry.Sphere.Connected
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Singular
import TauCeti.AlgebraicTopology.Cellular.Projective
import TauCeti.AlgebraicTopology.Cellular.Comparison
import TauCeti.AlgebraicTopology.Cellular.SkeletonNeighborhood
import TauCeti.AlgebraicTopology.Singular.Twisted.Equivalence
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.Excision
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.Family.Basic
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.Equivalence
import TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.HomotopyInvariance
import TauCeti.AlgebraicTopology.Singular.Twisted.Small.QuasiIso
import TauCeti.AlgebraicTopology.Singular.Twisted.Excision
import TauCeti.AlgebraicTopology.Singular.Twisted.Small.Relative
import TauCeti.AlgebraicTopology.Cohomology.HomotopyInvariance
import TauCeti.AlgebraicTopology.SimplicialSet.AlexanderWhitney.Cup
import TauCeti.AlgebraicTopology.Cohomology.UniversalCoefficient
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Sphere
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Noncompact
import TauCeti.AlgebraicTopology.Singular.CompactSupport
import TauCeti.AlgebraicTopology.SimplicialObject.AlexanderWhitney
import TauCeti.AlgebraicTopology.SimplexCategory.Subinterval
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.SimplicialObject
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
import TauCeti.Geometry.Manifold.IsManifold.RestrictScalars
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
import TauCeti.Geometry.Manifold.IntegralCurve.Flow
import TauCeti.Geometry.Manifold.IntegralCurve.Extension
import TauCeti.Analysis.ODE.UniformTime
import TauCeti.Topology.Algebra.Module.BilinearForm
import TauCeti.Algebra.Homology.UniversalCoefficient.Naturality
import TauCeti.Algebra.Homology.SpectralObject.Finrank
import TauCeti.Algebra.Homology.HomologicalComplex.Projective.LinearYoneda
import TauCeti.Algebra.Homology.EulerCharacteristic.MorseInequalities
import TauCeti.Algebra.Homology.EulerCharacteristic.ChainComplex
import TauCeti.Algebra.Homology.DerivedCategory.KProjective
import TauCeti.Algebra.Homology.SpectralSequence.Reindex
import TauCeti.Algebra.Homology.SpectralSequence.Filtered.TopColumn
import TauCeti.Algebra.Homology.SpectralObject.Edge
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
import TauCeti.Algebra.Homology.ModuleCat.Finrank
import TauCeti.Algebra.Homology.HomotopyCategory.Triangulated
import TauCeti.Algebra.Homology.PrincipalIdealRing
import TauCeti.Algebra.Homology.HomologySequenceBiprod
import TauCeti.Algebra.Homology.ModuleCat.HomologyOfDEqZero
import TauCeti.Algebra.Homology.DerivedCategory.MappingCone
import TauCeti.Algebra.Homology.HomotopyCategory.ShortExact
import TauCeti.Algebra.Homology.Monoidal.Summand
import TauCeti.Algebra.Homology.Monoidal.Basic
import TauCeti.Algebra.Homology.ShortComplex.LeftHomology
import TauCeti.CategoryTheory.Abelian.DiagramLemmas.CokernelComp
import TauCeti.CategoryTheory.Monoidal.Linear
import TauCeti.Algebra.Category.ModuleCat.Ext.QuotSMulTop
import TauCeti.RingTheory.Regular.Category
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Glue
import TauCeti.AlgebraicTopology.FundamentalGroupoid.CoverGeneration
import TauCeti.Topology.Homotopy.DeformationRetract
import TauCeti.Topology.Homeomorph.Extend
import TauCeti.Topology.CWComplex.Classical.Skeleton.CellDeformation
import TauCeti.AlgebraicTopology.Sphere.CubeQuotient
import TauCeti.Topology.CWComplex.Classical.Skeleton.Colimit
import TauCeti.Topology.CWComplex.Classical.Finite
import TauCeti.Analysis.Normed.Lp.MeasurableSpace
import TauCeti.Topology.CWComplex.Classical.CompactSupport
import TauCeti.Topology.Homotopy.HomotopyGroup.HomotopyEquiv
import TauCeti.Topology.Homotopy.Cube.OpenBox
import TauCeti.Geometry.Convex.ConvexSpace.PathConnectedSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.ContractibleSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.LocallyPathConnectedSpaceStdSimplex
import TauCeti.Topology.Algebra.NormalizeWeights
import TauCeti.Topology.CWComplex.Classical.Skeleton.Induction
import TauCeti.Topology.CWComplex.Classical.Quotient
import TauCeti.Topology.Homotopy.Extension.Ball
import TauCeti.Algebra.Homology.ExactSequence
import TauCeti.CategoryTheory.Filtration.Comparison
import TauCeti.Algebra.Homology.Bifunctor.Basic
import TauCeti.Algebra.Homology.Monoidal.Tensor.Differential
import TauCeti.Algebra.Category.ModuleCat.SpanSingleton
import TauCeti.Algebra.Homology.ShortComplex.Colimit
import TauCeti.Algebra.Homology.ModuleCat.Biprod
import TauCeti.Algebra.Homology.Ext.Presentation
import TauCeti.Algebra.Homology.HomotopyCofiber
import TauCeti.CategoryTheory.Abelian.CommSq.Basic
import TauCeti.Algebra.Category.ModuleCat.Finrank
import TauCeti.AlgebraicTopology.SimplicialSet.Horn
import TauCeti.CategoryTheory.Monoidal.Closed.Cartesian
import TauCeti.CategoryTheory.Monoidal.Closed.Curry
import TauCeti.Algebra.Homology.ModuleCat.QuasiIso
import TauCeti.Algebra.Homology.HomotopyCategory.HomComplex.Basic
import TauCeti.Algebra.Category.ModuleCat.RatAddCircle
import TauCeti.Algebra.Homology.Embedding.ExtendHomology.Sequence
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.Analysis.Normed.Module.Ball.Action
import TauCeti.AlgebraicTopology.Sphere.Puncture
import TauCeti.Topology.Homotopy.StarConvexComplement
import TauCeti.Analysis.Normed.Module.Ball.Radial.PuncturedBall
import TauCeti.Topology.Homotopy.HomotopyEquiv.Basic
import TauCeti.Topology.Algebra.SeparationQuotient.Basic
import TauCeti.Analysis.Normed.Module.Ball
import TauCeti.Analysis.Normed.Module.RCLike.Real
import TauCeti.Topology.Homeomorph.Semiconj
import TauCeti.Geometry.Manifold.ModelTransport.Homeomorph
import TauCeti.Geometry.Manifold.IntegralCurve.Basic
import TauCeti.Analysis.Calculus.Bilinear
import TauCeti.Analysis.Calculus.SecondDerivative
import TauCeti.Geometry.Manifold.LocalDiffeomorph.OpenSubset
import TauCeti.Geometry.Manifold.VectorBundle.LocalFrame
import TauCeti.Topology.PartialHomeomorph.Basic
import TauCeti.Geometry.Manifold.IsManifold.Interior.Chart
import TauCeti.Geometry.Manifold.Diffeomorph.Basic
import TauCeti.Geometry.Manifold.MFDeriv.ModelChart
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import TauCeti.Geometry.Manifold.MFDeriv.NormedSpace
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Preferred
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Topology.Algebra.Module.FiniteDimension
import TauCeti.Analysis.Convex.Segment.Basic
import TauCeti.CategoryTheory.Limits.Constructions.EventuallyConstant
import TauCeti.CategoryTheory.ObjectProperty.Homology
import TauCeti.CategoryTheory.Monoidal.Preadditive
import TauCeti.CategoryTheory.Linear.Int
import TauCeti.Topology.Algebra.ConstMulAction
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.Algebra.Module.Equiv.SpanSingleton
import TauCeti.Algebra.Homology.Embedding.ExtendHomology.Basic
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.Analysis.Complex.Circle.Basic
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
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
import TauCeti.LinearAlgebra.QuadraticForm.Radical
import TauCeti.LinearAlgebra.Matrix.ToQuadraticForm
import TauCeti.CategoryTheory.Abelian.Subobject
import TauCeti.CategoryTheory.Subobject.Limits
import TauCeti.Algebra.Category.ModuleCat.Projective.Dimension
import TauCeti.Algebra.Category.ModuleCat.FiniteLength.Basic
import TauCeti.Algebra.Category.ModuleCat.Quotient
import TauCeti.LinearAlgebra.FreeModule.PID
import TauCeti.Algebra.BigOperators.AlternatingSum
import TauCeti.Algebra.Homology.Embedding.Restriction.Homology
import TauCeti.Algebra.Homology.Linear
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.Algebra.Module.LocalizedModule.Map
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.EqToHom
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Basic
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.Algebra.Category.ModuleCat.End
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.Algebra.Homology.ShortComplex.ModuleCat
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.LinearAlgebra.Dimension.FinrankOne
import TauCeti.GroupTheory.Perm.Fin
import TauCeti.LinearAlgebra.QuadraticForm.PosDef
import TauCeti.LinearAlgebra.BilinearForm.PosSemidef
import TauCeti.RingTheory.LocalRing.Residue
import TauCeti.RingTheory.Jacobson.MulOpposite
import TauCeti.Data.Set.Lattice
import TauCeti.Algebra.Module.SpanRank
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.Algebra.GroupWithZero.Fin.Tuple
import TauCeti.Topology.PathComponent
import TauCeti.Topology.Connected.Basic
import TauCeti.Data.Fin.PartialProd
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.LinearAlgebra.Dual.FiniteProjective
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.Algebra.Module.LinearMap.End
import TauCeti.Algebra.Ring.NegOnePow
import TauCeti.Algebra.Polynomial.BigOperators
import TauCeti.Algebra.BigOperators.Finset.Fiber.Basic
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Algebra.Module.Equiv.Basic
import TauCeti.LinearAlgebra.Pi
import TauCeti.Algebra.Group.Equiv.Pi
import TauCeti.Data.Finset.Pi
import TauCeti.Logic.Function.Extend
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.Logic.Equiv.Pi
import TauCeti.Algebra.Ring.Units
import TauCeti.GroupTheory.Perm.Basic
import TauCeti.Data.Int.Cast.Basic
import TauCeti.Algebra.Module.Submodule.Map
import TauCeti.LinearAlgebra.LinearMap.Ker
import TauCeti.LinearAlgebra.LinearMap.Range
import TauCeti.RingTheory.LocalRing.Basic

/-!
# Examples: integral cohomology in the degree of the largest Morse index

If every critical point of a Morse function on a compact boundaryless manifold `M` has index at
most `d`, then `H_d(M; ℤ)` is free abelian
(`TauCeti.IsMorse.free_singularHomology_of_compactSpace_of_manifoldMorseIndex_le`) and the integral
cohomology of `M` vanishes above degree `d`
(`TauCeti.IsMorse.isZero_singularCohomology_of_compactSpace_of_manifoldMorseIndex_le`). This file
checks on real projective space that `Hᵈ(M; ℤ)` itself need not be torsion-free.

Let `N = n + 1` with `n` odd, so that `N ≥ 2` is even, and let `f` be the moment function
`[x] ↦ (∑ i, i * x i ^ 2) / ∑ i, x i ^ 2` on the `N`-manifold `ℝℙᴺ = ℙ ℝ (Fin (N + 1) → ℝ)`
(`TauCeti.projectiveMomentFunction` with the standard weights). It is a Morse function, and every
critical point has index at most `N`, the dimension. So `H_N(ℝℙᴺ; ℤ)` is free (it is `0`) and the
integral cohomology vanishes above degree `N`. Yet `H^N(ℝℙᴺ; ℤ) ≅ ℤ/2`, which is not torsion-free:
by the universal coefficient theorem it is `Ext¹(H_{N-1}(ℝℙᴺ; ℤ), ℤ) = Ext¹(ℤ/2, ℤ)`
(`TauCeti.RealProjectiveSpace.singularCohomologySuccIntLinearEquivOfOdd`).

## References

* J. Milnor, *Morse Theory*, Annals of Mathematics Studies 51, Princeton University Press, 1963,
  Theorem 3.5.
* A. Hatcher, [*Algebraic Topology*](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf),
  Section 3.1, Theorem 3.2.
-/

open AlgebraicTopology CategoryTheory Limits Module
open scoped Manifold LinearAlgebra.Projectivization

namespace TauCeti

variable {n : ℕ}

-- The moment function on `ℝℙⁿ⁺¹` with the standard weights is a Morse function, and every
-- critical point has index at most the dimension `n + 1`.
example : IsMorse 𝓘(ℝ, Fin (n + 1) → ℝ)
      (projectiveMomentFunction ℝ fun i : Fin (n + 2) ↦ ((i : ℕ) : ℝ)) ∧
    ∀ x ∈ criticalPoints 𝓘(ℝ, Fin (n + 1) → ℝ)
      (projectiveMomentFunction ℝ fun i : Fin (n + 2) ↦ ((i : ℕ) : ℝ)),
      manifoldMorseIndex 𝓘(ℝ, Fin (n + 1) → ℝ)
        (projectiveMomentFunction ℝ fun i : Fin (n + 2) ↦ ((i : ℕ) : ℝ)) x ≤ n + 1 :=
  ⟨isMorse_projectiveMomentFunction_natCast, fun _ _ ↦
    manifoldMorseIndex_le_finrank.trans (Module.finrank_fin_fun ℝ).le⟩

-- So the integral homology of `ℝℙⁿ⁺¹` in degree `n + 1` is free abelian ...
example : Module.Free ℤ (((singularHomologyFunctor (ModuleCat.{0} ℤ) (n + 1)).obj
      (ModuleCat.of ℤ ℤ)).obj (TopCat.of (ℙ ℝ (Fin (n + 2) → ℝ)))) :=
  IsMorse.free_singularHomology_of_compactSpace_of_manifoldMorseIndex_le
    isMorse_projectiveMomentFunction_natCast
    (fun _ _ ↦ manifoldMorseIndex_le_finrank.trans (Module.finrank_fin_fun ℝ).le) _

-- ... and its integral cohomology vanishes above degree `n + 1`.
example {m : ℕ} (hm : n + 1 < m) :
    IsZero ((TopCat.of (ℙ ℝ (Fin (n + 2) → ℝ))).singularCohomology (ModuleCat.of ℤ ℤ) ℤ
      (ModuleCat.of ℤ ℤ) m) :=
  IsMorse.isZero_singularCohomology_of_compactSpace_of_manifoldMorseIndex_le
    isMorse_projectiveMomentFunction_natCast
    (fun _ _ ↦ manifoldMorseIndex_le_finrank.trans (Module.finrank_fin_fun ℝ).le) _ _ hm

open RealProjectiveSpace

-- For odd `n`, the integral cohomology of `ℝℙⁿ⁺¹` in the top degree `n + 1` is `ℤ/2` ...
example (hn : Odd n) :
    Nonempty ((TopCat.of (ℙ ℝ (Fin (n + 2) → ℝ))).singularCohomology (ModuleCat.of ℤ ℤ) ℤ
      (ModuleCat.of ℤ ℤ) (n + 1) ≃ₗ[ℤ] ZMod 2) :=
  ⟨((homeomorphProjectivization (n + 1)).toHomotopyEquiv.singularCohomologyIso
    (ModuleCat.of ℤ ℤ) ℤ (ModuleCat.of ℤ ℤ) (n + 1)).toLinearEquiv ≪≫ₗ
      singularCohomologySuccIntLinearEquivOfOdd hn (lt_add_one n)⟩

-- ... so it is not torsion-free.
example (hn : Odd n) :
    ¬ IsAddTorsionFree ((TopCat.of (ℙ ℝ (Fin (n + 2) → ℝ))).singularCohomology
      (ModuleCat.of ℤ ℤ) ℤ (ModuleCat.of ℤ ℤ) (n + 1)) := fun _ ↦ by
  let e := ((homeomorphProjectivization (n + 1)).toHomotopyEquiv.singularCohomologyIso
    (ModuleCat.of ℤ ℤ) ℤ (ModuleCat.of ℤ ℤ) (n + 1)).toLinearEquiv.symm
  exact not_isAddTorsionFree_singularCohomology_succ_int hn (lt_add_one n)
    (e.injective.isAddTorsionFree e.toLinearMap.toAddMonoidHom)

end TauCeti
