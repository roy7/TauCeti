/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import Mathlib.Algebra.Field.ZMod
public import TauCeti.Geometry.Manifold.Morse.Perfect
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Covering.Besicovitch
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Polynomial.Basic
import TauCeti.Geometry.Manifold.Morse.FundamentalGroup
import TauCeti.Geometry.Manifold.Morse.Polynomial
import TauCeti.Analysis.Calculus.Morse.Pi
import TauCeti.Analysis.SpecialFunctions.Trigonometric.Deriv
import TauCeti.AlgebraicTopology.Singular.Torus.AddCircle
import TauCeti.AlgebraicTopology.FundamentalGroup.RelCWComplex
import TauCeti.AlgebraicTopology.Singular.Torus.Basic
import TauCeti.AlgebraicTopology.Cellular.RealProjective.Homology
import TauCeti.AlgebraicTopology.Cellular.RealProjective.Basic
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Involution
import TauCeti.AlgebraicTopology.Cellular.Regular
import TauCeti.AlgebraicTopology.Cellular.LocalDegree
import TauCeti.Analysis.Calculus.ContDiff.FinInsertNth
import TauCeti.Geometry.Manifold.Morse.Exhaustion
import TauCeti.Geometry.Manifold.Morse.Inequalities
import TauCeti.AlgebraicTopology.Singular.Sublevel
import TauCeti.AlgebraicTopology.Singular.FilteredSpace.Finrank
import TauCeti.AlgebraicTopology.Singular.Triple.Finrank
import TauCeti.AlgebraicTopology.Singular.FilteredSpace.SerreClass
import TauCeti.Geometry.Manifold.Morse.RelCWComplex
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
import TauCeti.Geometry.Manifold.Instances.Sphere.Basic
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
import TauCeti.Geometry.Sphere.Circle
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Sphere
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Noncompact
import TauCeti.AlgebraicTopology.Singular.CompactSupport
import TauCeti.AlgebraicTopology.Singular.Kunneth.Basic
import TauCeti.AlgebraicTopology.Singular.KoszulBraiding
import TauCeti.AlgebraicTopology.SimplicialSet.KoszulBraiding
import TauCeti.AlgebraicTopology.SimplicialSet.EilenbergZilber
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
import TauCeti.AlgebraicTopology.Singular.Homotopy.Invariance
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.HomotopyInvariance
import TauCeti.AlgebraicTopology.SimplicialObject.ChainHomotopy
import TauCeti.AlgebraicTopology.Singular.Homotopy.Basic
import TauCeti.AlgebraicTopology.Singular.Additivity
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Pairing
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.MapCoefficients
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.Terminal
import TauCeti.AlgebraicTopology.Singular.Basic
import TauCeti.Geometry.Manifold.Instances.Quotient
import TauCeti.Geometry.Manifold.IntegralCurve.Flow
import TauCeti.Geometry.Manifold.IntegralCurve.Extension
import TauCeti.Analysis.ODE.UniformTime
import TauCeti.Topology.Algebra.Module.BilinearForm
import TauCeti.Algebra.Homology.SpectralObject.Finrank
import TauCeti.Algebra.Homology.Monoidal.Homology.Braiding
import TauCeti.Algebra.Homology.Monoidal.Homology.Associativity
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
import TauCeti.Algebra.Homology.HomotopyCategory.Triangulated
import TauCeti.Algebra.Homology.Semisimple
import TauCeti.Algebra.Homology.PrincipalIdealRing
import TauCeti.Algebra.Homology.Split
import TauCeti.Algebra.Homology.HomologySequenceBiprod
import TauCeti.Algebra.Homology.Boundaries
import TauCeti.Algebra.Homology.ModuleCat.HomologyOfDEqZero
import TauCeti.Algebra.Homology.DerivedCategory.MappingCone
import TauCeti.Algebra.Homology.HomotopyCategory.ShortExact
import TauCeti.Algebra.Homology.Monoidal.Summand
import TauCeti.Algebra.Homology.Monoidal.Basic
import TauCeti.Algebra.Homology.ShortComplex.LeftHomology
import TauCeti.CategoryTheory.Abelian.DiagramLemmas.CokernelComp
import TauCeti.CategoryTheory.Monoidal.Linear
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Glue
import TauCeti.AlgebraicTopology.FundamentalGroupoid.CoverGeneration
import TauCeti.Topology.Circle.AddCircle
import TauCeti.Topology.Homotopy.DeformationRetract
import TauCeti.Topology.Homeomorph.Extend
import TauCeti.AlgebraicTopology.FundamentalGroup.HomotopyEquiv
import TauCeti.Topology.CWComplex.Classical.Skeleton.Compression
import TauCeti.Analysis.Convex.Radial.Push
import TauCeti.Analysis.Convex.Gauge.Translate
import TauCeti.Analysis.LocallyConvex.Bounded
import TauCeti.Topology.CWComplex.Classical.Skeleton.CellDeformation
import TauCeti.Topology.Homotopy.AvoidPoint
import TauCeti.AlgebraicTopology.Sphere.CubeQuotient
import TauCeti.Topology.CWComplex.Classical.Skeleton.Colimit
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
import TauCeti.Algebra.Homology.Bifunctor.Homotopy
import TauCeti.Algebra.Homology.Monoidal.Tensor.Differential
import TauCeti.Algebra.Homology.ShortComplex.Colimit
import TauCeti.Algebra.Homology.ModuleCat.Biprod
import TauCeti.Algebra.Homology.HomotopyCofiber
import TauCeti.CategoryTheory.Abelian.CommSq.Basic
import TauCeti.Algebra.Category.ModuleCat.Finrank
import TauCeti.AlgebraicTopology.SimplicialSet.Horn
import TauCeti.CategoryTheory.Monoidal.Closed.Cartesian
import TauCeti.CategoryTheory.Monoidal.Closed.Curry
import TauCeti.Algebra.Homology.ModuleCat.QuasiIso
import TauCeti.Algebra.Homology.HomotopyCategory.HomComplex.Basic
import TauCeti.Algebra.Homology.Embedding.ExtendHomology.Sequence
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.AlgebraicTopology.Sphere.Puncture
import TauCeti.Topology.Homotopy.StarConvexComplement
import TauCeti.Analysis.Normed.Module.Ball.Radial.PuncturedBall
import TauCeti.Topology.Homotopy.HomotopyEquiv.Basic
import TauCeti.Topology.Algebra.SeparationQuotient.Basic
import TauCeti.Analysis.Normed.Module.Ball
import TauCeti.Analysis.Normed.Module.RCLike.Real
import TauCeti.Topology.Homeomorph.Semiconj
import TauCeti.Geometry.Manifold.Algebra.LieGroup
import TauCeti.Geometry.Manifold.ModelTransport.Diffeomorph
import TauCeti.Geometry.Manifold.IntegralCurve.Basic
import TauCeti.Analysis.Calculus.Bilinear
import TauCeti.Analysis.Calculus.SecondDerivative
import TauCeti.Analysis.Calculus.FDeriv.Pi.Basic
import TauCeti.Geometry.Manifold.LocalDiffeomorph.OpenSubset
import TauCeti.Geometry.Manifold.VectorBundle.LocalFrame
import TauCeti.Topology.PartialHomeomorph.Basic
import TauCeti.Geometry.Manifold.IsManifold.Interior.Chart
import TauCeti.Geometry.Manifold.Diffeomorph.Basic
import TauCeti.Geometry.Manifold.MFDeriv.ModelChart
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Composition
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import TauCeti.Geometry.Manifold.MFDeriv.NormedSpace
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Preferred
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Geometry.Manifold.Immersion.Basic
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Topology.Algebra.Module.FiniteDimension
import TauCeti.Topology.OpenPartialHomeomorph.Composition
import TauCeti.Logic.Equiv.PartialEquiv
import TauCeti.Analysis.Convex.Segment.Basic
import TauCeti.Algebra.Homology.Monoidal.Homology.Tensor
import TauCeti.CategoryTheory.Limits.Constructions.EventuallyConstant
import TauCeti.CategoryTheory.ObjectProperty.Homology
import TauCeti.CategoryTheory.Monoidal.Preadditive
import TauCeti.CategoryTheory.Linear.Int
import TauCeti.Topology.Algebra.ConstMulAction
import TauCeti.Algebra.Module.Equiv.SpanSingleton
import TauCeti.Algebra.Homology.Embedding.ExtendHomology.Basic
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.Analysis.Calculus.IteratedGradient.Basic
import TauCeti.Analysis.Complex.Circle.Basic
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
import TauCeti.Analysis.Calculus.FDeriv.Prod
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Invertible
import TauCeti.Topology.Algebra.Module.Equiv.SMul
import TauCeti.AlgebraicTopology.FundamentalGroup.Basic
import TauCeti.Topology.IsLocalHomeomorph.Basic
import TauCeti.Topology.SeparatedMap
import TauCeti.CategoryTheory.Monoidal.Closed.InternalCurrying
import TauCeti.CategoryTheory.Subfunctor.Basic
import TauCeti.Analysis.Normed.Algebra.NoSmallSubgroups
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.LinearAlgebra.QuadraticForm.Signature
import TauCeti.LinearAlgebra.Submodule.Prod.Basic
import TauCeti.LinearAlgebra.QuadraticForm.Radical
import TauCeti.LinearAlgebra.Matrix.ToQuadraticForm
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.CategoryTheory.Monoidal.Cartesian.Basic
import TauCeti.CategoryTheory.Abelian.Subobject
import TauCeti.CategoryTheory.Subobject.Limits
import TauCeti.LinearAlgebra.FreeModule.PID
import TauCeti.Algebra.Homology.Embedding.Restriction.Homology
import TauCeti.Algebra.Homology.Linear
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.Algebra.Module.LocalizedModule.Map
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.EqToHom
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.LinearAlgebra.Matrix.BaseChange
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
import TauCeti.Data.Set.Lattice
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
import TauCeti.GroupTheory.Perm.Basic
import TauCeti.Data.Int.Cast.Basic
import TauCeti.LinearAlgebra.LinearMap.Ker
import TauCeti.LinearAlgebra.LinearMap.Range

/-!
# Examples: the Morse polynomials of the two-torus and of the real projective plane

For a Morse function on a compact manifold with critical counts `cⱼ` and Betti numbers `bⱼ` over a
division ring, the strong Morse inequalities say `∑ cⱼ tʲ = ∑ bⱼ tʲ + (1 + t) Q(t)` for a
polynomial `Q` with natural coefficients (`TauCeti.morse_inequalities`), and `Q` is determined by
the counts and the Betti numbers (`TauCeti.forall_criticalCount_eq_bettiNumber_add_coeff_iff`).
This file computes both sides on two surfaces.

* **The two-torus.** The cosine function `cos (2π x₀ / p₀) + cos (2π x₁ / p₁)` on the torus
  `T² = ∀ i : Fin 2, AddCircle (p i)` (`TauCeti.torusCos`) has one minimum, two saddles and one
  maximum, so its Morse polynomial `∑ cⱼ tʲ` is `1 + 2t + t²`. Over every field this is also the
  Betti polynomial of `T²`, so `Q = 0`.
* **The real projective plane.** Let `f` be a Morse function on `ℝP²` with one critical point of
  each index `0`, `1` and `2`, such as the moment function `[x] ↦ (x₁² + 2 x₂²) / ‖x‖²`, the
  quadratic coordinate function with the three weights `0, 1, 2`. The same counts `1 + t + t²`
  meet different Betti polynomials: over `ℚ` the Betti polynomial of `ℝP²` is `1` and `Q = t`,
  `1 + t + t² = 1 + (1 + t) t`, while over `ZMod 2` it is `1 + t + t²` and `Q = 0`, so `f` is
  perfect over `ZMod 2` but not over `ℚ`. The same `Q` is given by the ranks of the cellular
  differentials of the standard cell structure of `ℝP²`, which has one cell in each dimension
  `0`, `1` and `2` (`TauCeti.criticalCount_eq_bettiNumber_add_coeff_of_cwComplex`): over `ℚ`,
  `d₁ = 0` and `d₂` is multiplication by twice a unit, of ranks `0` and `1`, so `Q = 0 + 1 · t`,
  while over `ZMod 2` both differentials vanish.

## References

* J. Milnor, *Morse Theory*, Annals of Mathematics Studies 51, Princeton University Press, 1963,
  Section 5.
-/

public section

open Polynomial
open scoped Manifold LinearAlgebra.Projectivization

namespace TauCeti.Examples.MorsePolynomialTorusProjectivePlane

open TauCeti

/-! ### The two-torus -/

section Torus

/-- The coefficients of `1 + 2t + t² = (1 + t)²` are the binomial coefficients `(2 choose j)`. -/
theorem coeff_one_add_two_mul_X_add_X_sq (j : ℕ) :
    (1 + 2 * X + X ^ 2 : ℕ[X]).coeff j = (2 : ℕ).choose j := by
  rw [show (1 + 2 * X + X ^ 2 : ℕ[X]) = (X + 1) ^ 2 by ring, coeff_X_add_one_pow, Nat.cast_id]

variable (p : Fin 2 → ℝ) [∀ i, Fact (0 < p i)]

-- The cosine function on `T²` has one critical point of index `0`, two of index `1` and one of
-- index `2`: its Morse polynomial is `1 + 2t + t²`.
example (j : ℕ) :
    criticalCount (ModelWithCorners.pi fun _ : Fin 2 ↦ 𝓘(ℝ)) (torusCos p) j =
      ((1 + 2 * X + X ^ 2 : ℕ[X]).coeff j : ℕ∞) := by
  rw [criticalCount_torusCos, coeff_one_add_two_mul_X_add_X_sq, Fintype.card_fin]

-- Over every field the Betti polynomial of `T²` is `1 + 2t + t²` too: it agrees with the critical
-- counts of the cosine function, which is perfect.
example (k : Type) [Field k] (j : ℕ) :
    bettiNumber k (∀ i, AddCircle (p i)) j = (1 + 2 * X + X ^ 2 : ℕ[X]).coeff j := by
  have h := (isPerfectMorse_torusCos p k).criticalCount_eq j
  rw [criticalCount_torusCos, Fintype.card_fin, ← bettiNumber_def, Nat.cast_inj] at h
  rw [← h, coeff_one_add_two_mul_X_add_X_sq]

-- So the cosine function on `T²` is perfect over every field: its polynomial `Q` is `0`.
example (k : Type) [Field k] {Q : ℕ[X]} :
    (∀ j : ℕ, criticalCount (ModelWithCorners.pi fun _ : Fin 2 ↦ 𝓘(ℝ)) (torusCos p) j =
      ((bettiNumber k (∀ i, AddCircle (p i)) j + ((1 + X) * Q).coeff j : ℕ) : ℕ∞)) ↔ Q = 0 :=
  (isPerfectMorse_torusCos p k).forall_criticalCount_eq_bettiNumber_add_coeff_iff_eq_zero

end Torus

/-! ### The real projective plane -/

section ProjectivePlane

-- Over `ℚ` the Betti polynomial of `ℝP²` is `1`: `H₁(ℝP²; ℚ)` and `H₂(ℝP²; ℚ)` vanish.
example (j : ℕ) : bettiNumber ℚ (ℙ ℝ (Fin 3 → ℝ)) j = (1 : ℕ[X]).coeff j := by
  rw [bettiNumber_def,
    RealProjectiveSpace.finrank_singularHomology_projectivization_of_two_ne_zero
      (two_ne_zero : (2 : ℚ) ≠ 0),
    coeff_one]
  simp [show ¬Odd 2 by decide]

-- Over `ZMod 2` the Betti polynomial of `ℝP²` is `1 + t + t²`.
example (j : ℕ) :
    bettiNumber (ZMod 2) (ℙ ℝ (Fin 3 → ℝ)) j = (1 + X + X ^ 2 : ℕ[X]).coeff j := by
  rw [bettiNumber_def,
    RealProjectiveSpace.finrank_singularHomology_projectivization_of_two_eq_zero
      (by decide : (2 : ZMod 2) = 0)]
  rcases j with _ | _ | _ | j <;> simp [coeff_one, coeff_X, coeff_X_pow]

-- The moment function with the weights `0, 1, 2` is a Morse function on `ℝP²` with one critical
-- point of each index `0`, `1` and `2`.
example : IsMorse 𝓘(ℝ, Fin 2 → ℝ) (projectiveMomentFunction ℝ fun i : Fin 3 ↦ ((i : ℕ) : ℝ)) ∧
    ∀ j ≤ 2, criticalCount 𝓘(ℝ, Fin 2 → ℝ)
      (projectiveMomentFunction ℝ fun i : Fin 3 ↦ ((i : ℕ) : ℝ)) j = 1 :=
  have hw : Function.Injective fun i : Fin 3 ↦ ((i : ℕ) : ℝ) :=
    Nat.cast_injective.comp Fin.val_injective
  ⟨isMorse_projectiveMomentFunction hw, fun j hj ↦ by
    simp [criticalCount_projectiveMomentFunction_real hw, hj]⟩

variable {f : ℙ ℝ (Fin 3 → ℝ) → ℝ}

-- For a function on `ℝP²` with one critical point of each index, the Morse polynomial over `ℚ`
-- is `Q = t`: `1 + t + t² = 1 + (1 + t) t`.
example (hc : ∀ j ≤ 2, criticalCount 𝓘(ℝ, Fin 2 → ℝ) f j = 1) {Q : ℕ[X]} :
    (∀ j : ℕ, criticalCount 𝓘(ℝ, Fin 2 → ℝ) f j =
      ((bettiNumber ℚ (ℙ ℝ (Fin 3 → ℝ)) j + ((1 + X) * Q).coeff j : ℕ) : ℕ∞)) ↔ Q = X := by
  rw [forall_criticalCount_projectivization_real_eq_bettiNumber_add_coeff_iff hc
    (two_ne_zero : (2 : ℚ) ≠ 0)]
  simp [Finset.sum_filter, Finset.sum_range_succ]

-- The same `Q` is read off the standard cell structure of `ℝP²`, with one cell in each dimension
-- `0`, `1` and `2`: over `ℚ` its cellular differentials `d₁` and `d₂` have ranks `0` and `1`, `d₂`
-- being multiplication by twice a unit, so the rank description gives `Q = 0 + 1 · t = t`.
example (hc : ∀ j ≤ 2, criticalCount 𝓘(ℝ, Fin 2 → ℝ) f j = 1) {Q : ℕ[X]} :
    (∀ j : ℕ, criticalCount 𝓘(ℝ, Fin 2 → ℝ) f j =
      ((bettiNumber ℚ (ℙ ℝ (Fin 3 → ℝ)) j + ((1 + X) * Q).coeff j : ℕ) : ℕ∞)) ↔ Q = X := by
  rw [forall_criticalCount_projectivization_real_eq_bettiNumber_add_coeff_iff_eq_sum_finrank_range
    hc]
  simp [Finset.sum_range_succ, monomial_one_one_eq_X,
    RealProjectiveSpace.finrank_range_cellularChainComplex_d_of_two_ne_zero
      (two_ne_zero : (2 : ℚ) ≠ 0)]

-- Over `ZMod 2` both cellular differentials of `ℝP²` vanish, so the rank description gives
-- `Q = 0`.
example (hc : ∀ j ≤ 2, criticalCount 𝓘(ℝ, Fin 2 → ℝ) f j = 1) {Q : ℕ[X]} :
    (∀ j : ℕ, criticalCount 𝓘(ℝ, Fin 2 → ℝ) f j =
      ((bettiNumber (ZMod 2) (ℙ ℝ (Fin 3 → ℝ)) j + ((1 + X) * Q).coeff j : ℕ) : ℕ∞)) ↔ Q = 0 := by
  rw [forall_criticalCount_projectivization_real_eq_bettiNumber_add_coeff_iff_eq_sum_finrank_range
    hc]
  refine Eq.congr_right (Finset.sum_eq_zero fun i _ ↦ ?_)
  rw [RealProjectiveSpace.cellularChainComplex_d_eq_zero_of_two_eq_zero (ZMod 2) (by decide),
    ModuleCat.hom_zero, LinearMap.range_zero, finrank_bot, monomial_zero_right]

-- Over `ZMod 2` such a Morse function is perfect, so its Morse polynomial is `Q = 0`:
-- `1 + t + t² = (1 + t + t²) + (1 + t) · 0`.
example (hf : IsMorse 𝓘(ℝ, Fin 2 → ℝ) f)
    (hc : ∀ j ≤ 2, criticalCount 𝓘(ℝ, Fin 2 → ℝ) f j = 1) {Q : ℕ[X]} :
    (∀ j : ℕ, criticalCount 𝓘(ℝ, Fin 2 → ℝ) f j =
      ((bettiNumber (ZMod 2) (ℙ ℝ (Fin 3 → ℝ)) j + ((1 + X) * Q).coeff j : ℕ) : ℕ∞)) ↔ Q = 0 :=
  (hf.isPerfectMorse_projectivization_real hc
    (by decide : (2 : ZMod 2) = 0)).forall_criticalCount_eq_bettiNumber_add_coeff_iff_eq_zero

-- Over `ℚ` no Morse function on `ℝP²` is perfect.
example : ¬IsPerfectMorse 𝓘(ℝ, Fin 2 → ℝ) ℚ f :=
  not_isPerfectMorse_projectivization_real (by decide) two_ne_zero f

end ProjectivePlane

end TauCeti.Examples.MorsePolynomialTorusProjectivePlane
