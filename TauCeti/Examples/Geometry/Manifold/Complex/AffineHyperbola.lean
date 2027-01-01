/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.AlgebraicTopology.Cellular.Dimension
import TauCeti.Geometry.Manifold.Complex.CWModel
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.MeasureTheory.Covering.Besicovitch
import Mathlib.Combinatorics.Matroid.Init
import TauCeti.Geometry.Manifold.Complex.Pseudoconvex.Morse
import TauCeti.Geometry.Manifold.Complex.Pseudoconvex.Strong
import TauCeti.Geometry.Manifold.Morse.CWModel.Relative
import TauCeti.Geometry.Manifold.Morse.CWModel.Cobordism
import TauCeti.Geometry.Manifold.Complex.SquaredDistance
import TauCeti.Geometry.Manifold.Morse.SquaredDistance
import TauCeti.Analysis.Complex.QuadraticLeviForm
import TauCeti.Analysis.Calculus.Morse.SquaredDistance
import TauCeti.Analysis.Calculus.Morse.NormSq
import TauCeti.Analysis.Fredholm.LevelSet.Inclusion
import TauCeti.Analysis.Fredholm.LevelSet.Manifold
import TauCeti.Analysis.Fredholm.LevelSet.Smooth
import TauCeti.Analysis.Fredholm.Criteria
import TauCeti.AlgebraicTopology.Cellular.TopHomology
import TauCeti.Geometry.Manifold.Morse.CWModel.Proper
import TauCeti.Geometry.Manifold.Morse.Cell.Adjunction
import TauCeti.Geometry.Manifold.Morse.Cell.Comparison
import TauCeti.Topology.CWComplex.Classical.AdjunctionModel
import TauCeti.Topology.CWComplex.Classical.Sigma
import TauCeti.Topology.Homotopy.Extension.Pushout
import TauCeti.Geometry.Manifold.Morse.Generic.Strong
import TauCeti.Geometry.Manifold.Morse.Generic.Relative
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.MorseInequalities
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
import TauCeti.Geometry.Manifold.Morse.Generic.Basic
import TauCeti.Analysis.Calculus.Morse.Generic
import TauCeti.Geometry.Manifold.ContMDiffMap.Chart.Covector
import TauCeti.Geometry.Manifold.Morse.Persistence
import TauCeti.Analysis.Calculus.Morse.Persistence
import TauCeti.Geometry.Manifold.ContMDiffMap.Chart.WithSeminorms
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.FiniteCWType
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
import TauCeti.AlgebraicTopology.Cohomology.HomotopyInvariance
import TauCeti.AlgebraicTopology.Cohomology.UniversalCoefficient
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Restrict
import TauCeti.Geometry.Manifold.Complex.Analytic
import TauCeti.Analysis.Fredholm.ClosedRange
import TauCeti.Analysis.Fredholm.Basic
import TauCeti.Geometry.Manifold.IsManifold.RestrictScalars
import TauCeti.Geometry.Manifold.ContMDiffMap.Chart.ManifoldFamily
import TauCeti.Geometry.Manifold.ContMDiffMap.Chart.Evaluation
import TauCeti.Analysis.InnerProductSpace.SquaredDistance
import TauCeti.Analysis.Calculus.DerivativeTest
import TauCeti.LinearAlgebra.TotallyReal.QuadraticForm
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
import TauCeti.AlgebraicTopology.Singular.Contractible
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Terminal
import TauCeti.AlgebraicTopology.Singular.Basic
import TauCeti.Algebra.Module.LinearMap.Index
import TauCeti.LinearAlgebra.TotallyReal.Finrank
import TauCeti.Algebra.Module.LinearMap.Basic
import TauCeti.Analysis.Calculus.Taylor.Integral
import TauCeti.Geometry.Manifold.IntegralCurve.Flow
import TauCeti.Geometry.Manifold.IntegralCurve.Extension
import TauCeti.Analysis.ODE.UniformTime
import TauCeti.Topology.Algebra.Module.BilinearForm
import TauCeti.Algebra.Homology.UniversalCoefficient.Naturality
import TauCeti.Algebra.Homology.HomologicalComplex.Projective.LinearYoneda
import TauCeti.Algebra.Homology.EulerCharacteristic.MorseInequalities
import TauCeti.Algebra.Homology.EulerCharacteristic.ChainComplex
import TauCeti.Algebra.Homology.DerivedCategory.KProjective
import TauCeti.Algebra.Homology.ModuleCat.Finrank
import TauCeti.Algebra.Homology.PrincipalIdealRing
import TauCeti.Algebra.Homology.HomologySequenceBiprod
import TauCeti.CategoryTheory.Abelian.DiagramLemmas.CokernelComp
import TauCeti.Topology.Homotopy.DeformationRetract
import TauCeti.Topology.Homeomorph.Extend
import TauCeti.Topology.CWComplex.Classical.Skeleton.CellDeformation
import TauCeti.AlgebraicTopology.Sphere.CubeQuotient
import TauCeti.Topology.CWComplex.Classical.Trans
import TauCeti.Topology.CWComplex.Classical.Finite
import TauCeti.Topology.CWComplex.Classical.Image
import TauCeti.Topology.CWComplex.Abstract.Classical
import TauCeti.Topology.Separation.Sigma
import TauCeti.Topology.CWComplex.Abstract.ClosedEmbedding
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
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.Analysis.Normed.Module.Ball.Action
import TauCeti.AlgebraicTopology.Sphere.Puncture
import TauCeti.Topology.Homotopy.Punctured.StarConvex
import TauCeti.Topology.Homotopy.HomotopyEquiv.Basic
import TauCeti.Topology.Algebra.SeparationQuotient.Basic
import TauCeti.Analysis.InnerProductSpace.Orthonormal.Coordinates
import TauCeti.LinearAlgebra.Complex.Realification.Index
import TauCeti.LinearAlgebra.Orientation.Basic
import TauCeti.Analysis.Normed.Module.Ball
import TauCeti.Analysis.Normed.Module.RCLike.Real
import TauCeti.Topology.Homeomorph.Semiconj
import TauCeti.Geometry.Manifold.IntegralCurve.Basic
import TauCeti.Analysis.Calculus.Bilinear
import TauCeti.Analysis.Calculus.SecondDerivative
import TauCeti.Geometry.Manifold.LocalDiffeomorph.OpenSubset
import TauCeti.Geometry.Manifold.VectorBundle.LocalFrame
import TauCeti.Geometry.Manifold.Diffeomorph.Basic
import TauCeti.Geometry.Manifold.MFDeriv.ModelChart
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import TauCeti.Geometry.Manifold.MFDeriv.NormedSpace
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Preferred
import TauCeti.Geometry.Manifold.ContMDiff.RestrictScalars
import TauCeti.Geometry.Manifold.ModelWithCorners.RestrictScalars.Chart
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Topology.Algebra.Module.FiniteDimension
import TauCeti.Analysis.Convex.Segment.Basic
import TauCeti.CategoryTheory.Limits.Constructions.EventuallyConstant
import TauCeti.Topology.Algebra.MvPolynomial.ZeroLocus
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.LinearAlgebra.Complex.Determinant
import TauCeti.Analysis.Calculus.Deriv.Second
import TauCeti.Analysis.SpecialFunctions.Complex.Arg
import TauCeti.LinearAlgebra.Complex.Module
import TauCeti.Analysis.Complex.Circle.Basic
import TauCeti.Analysis.MvPolynomial.Jacobian
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
import TauCeti.Analysis.Calculus.InverseFunctionTheorem
import TauCeti.Analysis.Calculus.ContinuousLinearMapInverse
import TauCeti.Analysis.Calculus.FDeriv.Prod
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Invertible
import TauCeti.Topology.Algebra.Module.Equiv.SMul
import TauCeti.LinearAlgebra.Matrix.ColumnRowPartitioned
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Basic
import TauCeti.CategoryTheory.Monoidal.Closed.InternalCurrying
import TauCeti.CategoryTheory.Subfunctor.Basic
import TauCeti.Analysis.Normed.Algebra.NoSmallSubgroups
import TauCeti.Analysis.Real.Sqrt
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.LinearAlgebra.QuadraticForm.Signature
import TauCeti.LinearAlgebra.Submodule.Prod.Basic
import TauCeti.LinearAlgebra.Dimension.Submodule
import TauCeti.LinearAlgebra.QuadraticForm.Radical
import TauCeti.LinearAlgebra.Matrix.ToQuadraticForm
import TauCeti.Algebra.Category.ModuleCat.Projective.Dimension
import TauCeti.Algebra.Category.ModuleCat.FiniteLength.Basic
import TauCeti.Algebra.Category.ModuleCat.Quotient
import TauCeti.LinearAlgebra.FreeModule.PID
import TauCeti.Algebra.BigOperators.AlternatingSum
import TauCeti.Algebra.Homology.Embedding.Restriction.Homology
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.EqToHom
import TauCeti.Topology.Sets.Opens
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.Topology.Category.TopCat.Opens
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.Algebra.Homology.ShortComplex.ModuleCat
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.LinearAlgebra.Dimension.FinrankOne
import TauCeti.GroupTheory.Perm.Fin
import TauCeti.LinearAlgebra.Submodule.Compl
import TauCeti.LinearAlgebra.QuadraticForm.PosDef
import TauCeti.LinearAlgebra.BilinearForm.PosSemidef
import TauCeti.RingTheory.LocalRing.Residue
import TauCeti.RingTheory.Jacobson.MulOpposite
import TauCeti.LinearAlgebra.Pi.Map
import TauCeti.Data.Set.Lattice
import TauCeti.Algebra.Module.SpanRank
import TauCeti.LinearAlgebra.Prod
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.Algebra.GroupWithZero.Fin.Tuple
import TauCeti.RingTheory.MvPolynomial.Homogeneous.Basic
import TauCeti.Algebra.MvPolynomial.PDeriv
import TauCeti.RingTheory.Nullstellensatz
import TauCeti.Topology.PathComponent
import TauCeti.Topology.Connected.Basic
import TauCeti.LinearAlgebra.Quotient.Prod
import TauCeti.Topology.Algebra.ProperAction.Basic
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.LinearAlgebra.Dual.FiniteProjective
import TauCeti.LinearAlgebra.Dual.Basis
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
import TauCeti.LinearAlgebra.Determinant.Prod
import TauCeti.Algebra.Ring.Units
import TauCeti.GroupTheory.Perm.Basic
import TauCeti.Data.Int.Cast.Basic
import TauCeti.Algebra.Module.Submodule.Map
import TauCeti.RingTheory.LocalRing.Basic
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Examples: CW homotopy model and homology of the smooth affine hyperbola

The smooth affine hyperbola `V = {z ∈ ℂ² | z₀ z₁ = 1}` (`ℂ*`) is a smooth affine complete
intersection of complex dimension `2 - 1 = 1` in `ℂ²`. Applying
`TauCeti.exists_cwComplex_homotopyEquiv_affineZeroLocus` yields a finite-dimensional Hausdorff CW
homotopy model `X ≃ₕ V` with no cells above dimension `1`. Transferring cellular dimension bounds
across that CW homotopy equivalence recovers vanishing of singular homology `Hₖ(V; ℤ)` and
cohomology `Hᵏ(V; ℤ)` for `k > 1`, as well as freeness of `H₁(V; ℤ)`.

## Used results

* `TauCeti.exists_cwComplex_homotopyEquiv_affineZeroLocus`: CW homotopy model of a smooth affine
  complete intersection.
* `ContinuousMap.HomotopyEquiv.isZero_singularHomology_of_isEmpty_cell_gt`,
  `ContinuousMap.HomotopyEquiv.isZero_singularCohomology_of_isEmpty_cell_gt`, and
  `ContinuousMap.HomotopyEquiv.free_singularHomology_of_isEmpty_cell_succ`: homological and
  cohomological consequences of cellular dimension bounds.

## References

* A. Andreotti and T. Frankel, *The Lefschetz theorem on hyperplane sections*, Annals of
  Mathematics (2) 69 (1959), 713–717.
* J. Milnor, *Morse Theory*, Annals of Mathematics Studies 51, Princeton University Press, 1963,
  Section 7, Theorem 7.2.
-/

noncomputable section

open AlgebraicTopology CategoryTheory Function Limits MvPolynomial Set Topology
open Topology.RelCWComplex
open scoped ContinuousMap

namespace TauCeti

/-- **Check: the smooth affine hyperbola `z₀ z₁ = 1` in `ℂ²` (`ℂ*`).** The zero locus is
nonempty, smooth of complex dimension `2 - 1 = 1`, and homotopy equivalent to a Hausdorff CW
complex with no cells above dimension `1`; transferring cellular dimension bounds across that CW
homotopy equivalence recovers `Hₖ = 0` and `Hᵏ = 0` for `k > 1` and freeness of `H₁(-; ℤ)`. -/
example :
    let p : Unit → MvPolynomial (Fin 2) ℂ := fun _ ↦ MvPolynomial.X 0 * MvPolynomial.X 1 - 1
    Nonempty (affineZeroLocus p) ∧
      ∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (_ : CWComplex (univ : Set X)),
        Nonempty (affineZeroLocus p ≃ₕ X) ∧
        (∀ k, 1 < k → IsEmpty (cell (univ : Set X) k)) ∧
        (∀ k, 1 < k → IsZero (((singularHomologyFunctor (ModuleCat.{0} ℤ) k).obj
          (ModuleCat.of ℤ ℤ)).obj (TopCat.of (affineZeroLocus p)))) ∧
        (∀ k, 1 < k → IsZero ((TopCat.of (affineZeroLocus p)).singularCohomology
          (ModuleCat.of ℤ ℤ) ℤ (ModuleCat.of ℤ ℤ) k)) ∧
        Module.Free ℤ (((singularHomologyFunctor (ModuleCat.{0} ℤ) 1).obj
          (ModuleCat.of ℤ ℤ)).obj (TopCat.of (affineZeroLocus p))) := by
  intro p
  have hne : Nonempty (affineZeroLocus p) :=
    ⟨⟨![1, 1], mem_affineZeroLocus.2 fun _ ↦ by simp [p]⟩⟩
  have hp : ∀ z ∈ affineZeroLocus p, Surjective (jacobiMatrixAt p z).mulVec := by
    intro z hz
    rw [mulVec_surjective_jacobiMatrixAt_iff_exists_eval_pderiv_ne_zero]
    have hz_eq : z 0 * z 1 - 1 = 0 := by simpa [p] using mem_affineZeroLocus.1 hz ()
    refine ⟨0, ?_⟩
    have hz1 : z 1 ≠ 0 := by
      intro h0
      rw [h0, mul_zero, zero_sub] at hz_eq
      exact neg_ne_zero.2 one_ne_zero hz_eq
    simpa [p, pderiv_mul, pderiv_X] using hz1
  obtain ⟨X, _, _, _, _, ⟨h⟩, hdim⟩ := exists_cwComplex_homotopyEquiv_affineZeroLocus hp
  have hdim' : ∀ k, 1 < k → IsEmpty (cell (univ : Set X) k) :=
    fun k hk ↦ hdim k (by simpa only [Fintype.card_fin, Fintype.card_unit] using hk)
  let e : affineZeroLocus p ≃ₕ (univ : Set X) :=
    h.trans (Homeomorph.Set.univ X).symm.toHomotopyEquiv
  have : IsEmpty (cell (univ : Set X) (1 + 1)) := hdim' 2 (by omega)
  exact ⟨hne, X, _, ‹_›, ‹_›, ⟨h⟩, hdim',
    fun k hk ↦ e.isZero_singularHomology_of_isEmpty_cell_gt _ hdim' hk,
    fun k hk ↦ e.isZero_singularCohomology_of_isEmpty_cell_gt _ _ hdim' hk,
    e.free_singularHomology_of_isEmpty_cell_succ (ModuleCat.of ℤ ℤ) 1⟩

end TauCeti
