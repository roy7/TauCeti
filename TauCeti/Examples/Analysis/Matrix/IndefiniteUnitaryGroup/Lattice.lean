/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import Mathlib.NumberTheory.Real.Irrational
public import TauCeti.Analysis.Matrix.IndefiniteUnitaryGroup.Covolume
public import TauCeti.LinearAlgebra.Matrix.UnitaryGroup.Projective
import TauCeti.Analysis.Complex.Circle.Basic
import TauCeti.MeasureTheory.Group.FundamentalDomain.Trivial
import TauCeti.Analysis.Matrix.IndefiniteUnitaryGroup.ProperAction
public import TauCeti.Analysis.Matrix.IndefiniteUnitaryGroup.HomogeneousSpace
public import TauCeti.Topology.Algebra.GroupAction.FreeLocus
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.Normed.Algebra.GelfandRadius
import TauCeti.Topology.Algebra.ConstMulAction
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import TauCeti.Topology.Algebra.Group.Subgroup
import TauCeti.Topology.Algebra.Group.Basic
import Mathlib.RingTheory.Flat.TorsionFree
import TauCeti.Analysis.Matrix.IndefiniteUnitaryGroup.Haar.Unimodular
import TauCeti.Analysis.Matrix.IndefiniteUnitaryGroup.FreeLocus
import TauCeti.Geometry.Manifold.Complex.Ball.Isometry
import TauCeti.Geometry.Manifold.Complex.Ball.Volume
import TauCeti.Geometry.Manifold.Complex.DdbarForm.Kahler
import TauCeti.Geometry.Symplectic.Manifold.Nijenhuis.Pullback
import TauCeti.Analysis.Matrix.IndefiniteUnitaryGroup.Projective
import TauCeti.Topology.Algebra.Matrix.GeneralLinearGroup.InnerAut
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.InnerAut.Charpoly
import TauCeti.Analysis.Matrix.IndefiniteUnitaryGroup.Haar.Basic
import TauCeti.MeasureTheory.Measure.Haar.Matrix.SkewAdjoint
import TauCeti.Analysis.Matrix.SkewAdjoint
import TauCeti.MeasureTheory.Measure.Lebesgue.Matrix
import TauCeti.LinearAlgebra.Matrix.Hermitian.Congruence
import TauCeti.Analysis.Matrix.IndefiniteUnitaryGroup
import TauCeti.MeasureTheory.Group.HomogeneousSpace
import TauCeti.Geometry.Symplectic.Manifold.AlmostComplex.CompatibleMetric
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Pullback.Average
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Pullback.Basic
import TauCeti.Geometry.Manifold.VectorBundle.ComplexStructure
import TauCeti.Geometry.Manifold.Orientation.TopForm.Pullback
import TauCeti.Geometry.Symplectic.Manifold.AlmostComplex.Polar
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Mean
import TauCeti.Geometry.Manifold.TwoForm.Closed
import TauCeti.Geometry.Manifold.TwoForm.Pullback
import TauCeti.LinearAlgebra.Matrix.IndefiniteUnitaryGroup.Cayley
import TauCeti.Analysis.Complex.QuadraticLeviForm
import TauCeti.Analysis.Calculus.Morse.NormSq
import TauCeti.Analysis.InnerProductSpace.HodgeStar.ComplexStructure
import TauCeti.Geometry.Symplectic.Complex.InnerProductSpace
import TauCeti.Analysis.InnerProductSpace.HodgeStar.Isometry
import TauCeti.Analysis.InnerProductSpace.FunctionalCalculusComparison
import TauCeti.Analysis.InnerProductSpace.Polar.Isometry
import TauCeti.Analysis.InnerProductSpace.FanDominance
import TauCeti.Analysis.InnerProductSpace.DiagonalSum
import TauCeti.Analysis.InnerProductSpace.HodgeStar.Contraction
import TauCeti.Geometry.Manifold.DifferentialForm.Pullback.LocalDiffeomorph
import TauCeti.LinearAlgebra.Density.Orientation
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Existence
import TauCeti.Analysis.Normed.Module.Alternating.Uncurry.AlmostComplexType
import TauCeti.Topology.VectorBundle.Contractible
import TauCeti.Topology.VectorBundle.HomotopyInvariance
import TauCeti.Topology.VectorBundle.OrthonormalTrivialization
import TauCeti.Topology.FiberBundle.Proper
import TauCeti.Analysis.Calculus.ContDiff.FinInsertNth
import TauCeti.MeasureTheory.Group.ProperlyDiscontinuous
import TauCeti.Geometry.Manifold.DifferentialForm.Poincare
import TauCeti.Geometry.Manifold.DifferentialForm.Squared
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
import TauCeti.Analysis.Normed.Module.Alternating.Uncurry.Fin
import TauCeti.Topology.VectorBundle.ContinuousAlternatingMap
import TauCeti.Analysis.Normed.Module.Alternating.Wedge
import TauCeti.Topology.Algebra.Module.Alternating.Wedge.Assoc
import TauCeti.LinearAlgebra.Eigenspace.ComplexStructure
import TauCeti.Geometry.Manifold.VectorBundle.Section.Coordinates
import TauCeti.Analysis.Normed.Algebra.CayleyChart
import TauCeti.Topology.Algebra.Ring.CayleyChart
import TauCeti.Analysis.Normed.Operator.ComplexLinearPart
import TauCeti.Geometry.Manifold.MFDeriv.RestrictScalars
import TauCeti.MeasureTheory.Group.ModularCharacter
import TauCeti.MeasureTheory.Group.Integral
import TauCeti.AlgebraicTopology.Singular.Twisted.Equivalence
import TauCeti.AlgebraicTopology.Singular.Twisted.HomotopyInvariance.Basic
import TauCeti.AlgebraicTopology.Cohomology.HomotopyInvariance
import TauCeti.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Subalgebra
import TauCeti.Analysis.InnerProductSpace.Gram.Rigidity
import TauCeti.Analysis.InnerProductSpace.LinearCombination
import TauCeti.Geometry.Manifold.LocalDiffeomorph.RestrictScalars
import TauCeti.Analysis.Calculus.ContDiff.FTaylorSeries
import TauCeti.Analysis.Calculus.UniformLimitsDeriv
import TauCeti.Analysis.InnerProductSpace.SquaredDistance
import TauCeti.Analysis.Calculus.DerivativeTest
import TauCeti.LinearAlgebra.TotallyReal.QuadraticForm
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.ChangeOfCoordinates
import TauCeti.Geometry.Manifold.Boundary.Basic
import TauCeti.Geometry.Manifold.Measure.Chart.Basic
import TauCeti.MeasureTheory.Measure.WithDensity
import TauCeti.MeasureTheory.Measure.Real
import TauCeti.MeasureTheory.Measure.Glue
import TauCeti.AlgebraicTopology.SimplicialSet.Homology.HomotopyInvariance
import TauCeti.AlgebraicTopology.SimplicialObject.ChainHomotopy
import TauCeti.AlgebraicTopology.Singular.Homotopy.Basic
import TauCeti.AlgebraicTopology.Singular.Empty
import TauCeti.AlgebraicTopology.Singular.Basic
import TauCeti.MeasureTheory.Group.FundamentalDomain
import TauCeti.Analysis.Normed.Operator.Extend
import TauCeti.Geometry.Symplectic.Finrank
import TauCeti.LinearAlgebra.TotallyReal.Finrank
import TauCeti.Algebra.Module.LinearMap.Basic
import TauCeti.Topology.Algebra.Group.DiscontinuousSubgroup
import TauCeti.Analysis.Calculus.Taylor.Integral
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Action
import TauCeti.Geometry.Manifold.GroupAction.GermKernel
import TauCeti.Analysis.Calculus.BochnerLinearization
import TauCeti.Topology.Algebra.ProperAction.GermKernel
import TauCeti.Topology.Algebra.ProperAction.Slice
import TauCeti.Geometry.Manifold.ContMDiff.MFDeriv
import TauCeti.Geometry.Manifold.Riemannian.Section
import TauCeti.Topology.Algebra.Module.BilinearForm
import TauCeti.Algebra.Homology.HomologicalComplex.Projective.LinearYoneda
import TauCeti.Algebra.Ring.Int.Units
import TauCeti.Topology.Category.TopCat.Subspace
import TauCeti.Geometry.Convex.ConvexSpace.PathConnectedSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.ContractibleSpaceStdSimplex
import TauCeti.Geometry.Convex.ConvexSpace.LocallyPathConnectedSpaceStdSimplex
import TauCeti.Topology.Algebra.NormalizeWeights
import TauCeti.LinearAlgebra.BilinearForm.Squares
import TauCeti.AlgebraicTopology.SimplicialSet.Horn
import TauCeti.CategoryTheory.Monoidal.Closed.Cartesian
import TauCeti.CategoryTheory.Monoidal.Closed.Curry
import TauCeti.Algebra.Lie.Orthogonal.Basic
import TauCeti.Algebra.Category.ModuleCat.RatAddCircle
import TauCeti.LinearAlgebra.Eigenspace.TensorProduct.Basic
import TauCeti.CategoryTheory.Limits.Shapes.Products
import TauCeti.Algebra.Order.BigOperators.Majorization.AddSingle
import TauCeti.RepresentationTheory.Compact.UnitaryModel
import TauCeti.Analysis.InnerProductSpace.Positive.Definite
import TauCeti.RepresentationTheory.Compact.Unitarizable
import TauCeti.MeasureTheory.Integral.ContinuousMap
import TauCeti.MeasureTheory.Integral.Bochner.ContinuousLinearMap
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
import TauCeti.Analysis.InnerProductSpace.CourantFischer.Basic
import TauCeti.Analysis.Normed.Operator.LinearIsometry
import TauCeti.Topology.Algebra.SeparationQuotient.Basic
import TauCeti.Analysis.InnerProductSpace.Orthonormal.Coordinates
import TauCeti.LinearAlgebra.Complex.Realification.Index
import TauCeti.Analysis.Complex.Euclidean.Matrix
import TauCeti.LinearAlgebra.Orientation.Basic
import TauCeti.MeasureTheory.Measure.Haar.Unique
import TauCeti.LinearAlgebra.Alternating.Uncurry.Fin
import TauCeti.Topology.Homeomorph.Semiconj
import TauCeti.Analysis.Calculus.Bilinear
import TauCeti.Analysis.Calculus.SecondDerivative
import TauCeti.MeasureTheory.Group.Measure
import TauCeti.Topology.MetricSpace.Pseudo.Lemmas
import TauCeti.Geometry.Manifold.VectorBundle.Pullback
import TauCeti.Topology.VectorBundle.Pullback.Hom
import TauCeti.Geometry.Manifold.VectorBundle.Trivial
import TauCeti.Topology.FiberBundle.Pullback.Atlas
import TauCeti.Analysis.Normed.Module.Seminorm.Comparison
import TauCeti.Geometry.Manifold.VectorField.LieBracket
import TauCeti.Geometry.Manifold.MFDeriv.Constancy
import TauCeti.Geometry.Manifold.VectorBundle.LocalFrame
import TauCeti.Topology.PartialHomeomorph.Basic
import TauCeti.Geometry.Manifold.Diffeomorph.Basic
import TauCeti.Geometry.Manifold.MFDeriv.ModelChart
import TauCeti.Analysis.Calculus.FDeriv.Equiv
import TauCeti.Topology.Algebra.Module.Alternating.TopDegree
import TauCeti.Topology.Algebra.Module.Trace
import TauCeti.Topology.Algebra.Module.Equiv.Pi
import TauCeti.Analysis.InnerProductSpace.Projection.Basic
import TauCeti.Analysis.InnerProductSpace.Positive.Basic
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.RealAlgebra
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Composition
import TauCeti.Geometry.Manifold.ContMDiff.Defs
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import TauCeti.Topology.VectorBundle.Trivialization
import TauCeti.Analysis.Normed.Operator.Banach
import TauCeti.Topology.FiberBundle.Trivialization
import TauCeti.Geometry.Manifold.MFDeriv.NormedSpace
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Preferred
import TauCeti.Geometry.Manifold.ContMDiff.RestrictScalars
import TauCeti.Geometry.Manifold.ModelWithCorners.RestrictScalars.Chart
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Analysis.Normed.Module.FiniteDimension
import TauCeti.Topology.Algebra.Module.FiniteDimension
import TauCeti.Geometry.Manifold.ContMDiff.Atlas
import TauCeti.Geometry.Manifold.ContMDiff.Subtype
import TauCeti.Topology.Algebra.UnitaryGroup
import TauCeti.Topology.Algebra.Star.Unitary
import TauCeti.Analysis.Matrix.DotProduct
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.LinearAlgebra.ExteriorPower.WedgePairing
import TauCeti.LinearAlgebra.Complex.Determinant
import TauCeti.Analysis.Calculus.FDeriv.Submodule
import TauCeti.Analysis.Calculus.Deriv.Second
import TauCeti.Analysis.SpecialFunctions.Complex.Arg
import TauCeti.Analysis.Calculus.InverseFunctionTheorem
import TauCeti.Analysis.Calculus.ContinuousLinearMapInverse
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.FiniteDimensional
import TauCeti.Analysis.Calculus.FDeriv.Prod
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Invertible
import TauCeti.Topology.Algebra.Module.Equiv.SMul
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Basic
import TauCeti.CategoryTheory.Monoidal.Closed.InternalCurrying
import TauCeti.Topology.Algebra.IsOpenUnits
import TauCeti.Analysis.Normed.Algebra.NoSmallSubgroups
import TauCeti.LinearAlgebra.BilinearMap.BaseChange
import TauCeti.LinearAlgebra.QuadraticForm.Signature
import TauCeti.LinearAlgebra.Submodule.Prod.Basic
import TauCeti.LinearAlgebra.Dimension.Submodule
import TauCeti.LinearAlgebra.Eigenspace.Anticommute
import TauCeti.LinearAlgebra.Matrix.Defs
import TauCeti.LinearAlgebra.QuadraticForm.Radical
import TauCeti.LinearAlgebra.BilinearForm.Dual.Basis
import TauCeti.LinearAlgebra.BilinearForm.Orthogonal
import TauCeti.LinearAlgebra.SymplecticGroup
import TauCeti.LinearAlgebra.SesquilinearForm.Separating
import TauCeti.LinearAlgebra.Matrix.ToQuadraticForm
import TauCeti.RepresentationTheory.Dual
import TauCeti.LinearAlgebra.Matrix.IdealEntries
import TauCeti.LinearAlgebra.Matrix.OneSubVecMulVec
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.Algebra.Homology.Linear
import TauCeti.LinearAlgebra.ExteriorAlgebra.Contraction
import TauCeti.CategoryTheory.EqToHom
import TauCeti.Algebra.Star.PartialIsometry
import TauCeti.CategoryTheory.Linear.Endomorphism
import TauCeti.Topology.Category.TopCat.Opens
import TauCeti.Algebra.Homology.ModuleCat.Basic
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Functor.RingEquivEnd
import TauCeti.CategoryTheory.Endomorphism
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.RepresentationTheory.Simple.Basic
import TauCeti.CategoryTheory.Skeletal
import TauCeti.RepresentationTheory.Rep.Subrepresentation
import TauCeti.RepresentationTheory.Subrepresentation.Eigenvector
import TauCeti.RepresentationTheory.Subrepresentation.Semisimple
import TauCeti.RepresentationTheory.Invariants
import TauCeti.RepresentationTheory.Irreducible
import TauCeti.Order.Hom.PowersetCard
import TauCeti.LinearAlgebra.Trace.Idempotent
import TauCeti.LinearAlgebra.Submodule.Compl
import TauCeti.LinearAlgebra.QuadraticForm.PosDef
import TauCeti.LinearAlgebra.BilinearForm.PosSemidef
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Elementary
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.Data.List.Sort
import TauCeti.Data.List.GetD
import TauCeti.RingTheory.PicardGroup.Contraction
import TauCeti.LinearAlgebra.Pi.Map
import TauCeti.LinearAlgebra.Prod
import TauCeti.Algebra.Module.Torsion.PrimaryComponent
import TauCeti.RingTheory.Nilpotent.Units
import TauCeti.Algebra.GroupWithZero.Fin.Tuple
import TauCeti.Algebra.Module.Submodule.OrbitRelQuotient
import TauCeti.Topology.Algebra.GroupAction.Quotient
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Data.List.Zip
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Algebra.ProperAction.Orbit
import TauCeti.Topology.Algebra.ContinuousMonoidHom.Basic
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.Data.Setoid.Basic
import TauCeti.GroupTheory.GroupAction.Closure
import TauCeti.Data.Matrix.Basis
import TauCeti.LinearAlgebra.LinearEquiv.Basic
import TauCeti.LinearAlgebra.End.Aeval
import TauCeti.Algebra.Group.Prod
import TauCeti.Data.Fin.SuccAbove
import TauCeti.Algebra.Group.Equiv.Pi
import TauCeti.Data.Finset.Pi
import TauCeti.Logic.Function.Extend
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.Data.Matrix.Block
import TauCeti.Logic.Equiv.Pi
import TauCeti.LinearAlgebra.BilinearForm.Basic
import TauCeti.LinearAlgebra.QuadraticForm.Basic
import TauCeti.LinearAlgebra.Determinant.Prod
import TauCeti.Algebra.Ring.Units
import TauCeti.LinearAlgebra.Matrix.ConjTranspose
import TauCeti.Data.Nat.Factorial.Basic
import TauCeti.Data.Fin.Basic
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd

/-!
# Examples of discrete subgroups of `PU(1, q)`

These examples check the results on discrete subgroups of `PU(1, q)` and their action on the unit
ball.

* The trivial subgroup is discrete, but it is not a lattice, because `PU(1, q)` is not compact.
* The group generated by the rotation `[diag(1, e^(2πiα))]`, with `α` irrational, is not discrete.
  The stabilizer of the centre is infinite, and the action is not properly discontinuous.
* The group `Γ` generated by the rotation `[diag(1, c)]`, for a root of unity `c ≠ 1`, is discrete.
  It fixes the centre and acts freely on the other points. So the stabilizers of a discrete subgroup
  are finite but not always trivial.
-/

public section

open Matrix Metric MeasureTheory MulAction Set
open scoped ENNReal

namespace TauCeti.LatticeExamples

open Matrix.indefiniteUnitaryGroup Matrix.ProjectiveIndefiniteUnitaryGroup

/-! ### The trivial subgroup -/

/-- The trivial subgroup of `PU(1, q)` is not a lattice, for nonempty `q`. -/
example {q : Type*} [Fintype q] [DecidableEq q] [Nonempty q]
    [MeasurableSpace (TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup (Fin 1) q ℂ)]
    [BorelSpace (TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup (Fin 1) q ℂ)]
    (μ : Measure (TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup (Fin 1) q ℂ))
    [μ.IsHaarMeasure] : ¬ Subgroup.IsLattice ⊥ μ := by
  intro h
  have hs := h.covolume_lt_top
  have : Subsingleton (⊥ : Subgroup
      (TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup (Fin 1) q ℂ)).op :=
    (Subgroup.equivOp _).symm.subsingleton
  rw [(IsFundamentalDomain.univ_of_subsingleton μ).covolume_eq_volume,
    measure_univ_of_isMulLeftInvariant] at hs
  exact hs.ne rfl

/-! ### Rotations -/

variable {q : Type*} [Fintype q] [DecidableEq q]

variable (q) in
/-- The rotations `[diag(1, c)]` of the ball, for `c` of modulus one. -/
noncomputable def rotation :
    unitary ℂ →* TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup (Fin 1) q ℂ :=
  (originStabilizer ℂ q).subtype.comp <|
    (unitaryGroupEquivOriginStabilizer ℂ q).toMulEquiv.toMonoidHom.comp
      (UnitaryGroup.scalarHom q ℂ)

/-- The rotation `[diag(1, c)]` is multiplication by `c` on the ball. -/
@[simp]
theorem coe_rotation_smul (c : unitary ℂ) (w : ball (0 : EuclideanSpace ℂ q) 1) :
    ((rotation q c • w : ball (0 : EuclideanSpace ℂ q) 1) : EuclideanSpace ℂ q) =
      (c : ℂ) • (w : EuclideanSpace ℂ q) := by
  refine (coe_unitaryGroupEquivOriginStabilizer_smul (UnitaryGroup.scalarHom q ℂ c) w).trans ?_
  ext i
  simp [mulVec_diagonal]

/-- Distinct scalars give distinct rotations. -/
theorem rotation_injective [Nonempty q] :
    Function.Injective (rotation q) :=
  Subtype.val_injective.comp <| (unitaryGroupEquivOriginStabilizer ℂ q).injective.comp
    UnitaryGroup.scalarHom_injective

private theorem exists_rotation_eq {c : unitary ℂ}
    {γ : TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup (Fin 1) q ℂ}
    (hγ : γ ∈ Subgroup.zpowers (rotation q c)) : ∃ d, rotation q d = γ := by
  obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.1 hγ
  exact ⟨c ^ n, map_zpow (rotation q) c n⟩

/-- The group generated by a rotation fixes the centre of the ball. -/
theorem stabilizer_origin_eq_top (c : unitary ℂ) :
    stabilizer (Subgroup.zpowers (rotation q c))
      (origin : ball (0 : EuclideanSpace ℂ q) 1) = ⊤ := by
  rw [eq_top_iff]
  rintro ⟨γ, hγ⟩ -
  obtain ⟨d, rfl⟩ := exists_rotation_eq hγ
  refine mem_stabilizer_iff.2 (Subtype.ext ?_)
  rw [Subgroup.smul_def, coe_rotation_smul, coe_origin, smul_zero]

section Infinite

variable [Nonempty q] {c : unitary ℂ} (hc : ¬ IsOfFinOrder c)

include hc

/-- For `c` of infinite order, the group generated by the rotation `[diag(1, c)]` has an infinite
stabilizer at the centre. -/
theorem infinite_stabilizer_origin :
    Infinite (stabilizer (Subgroup.zpowers (rotation q c))
      (origin : ball (0 : EuclideanSpace ℂ q) 1)) := by
  rw [stabilizer_origin_eq_top]
  have : Infinite (Subgroup.zpowers (rotation q c)) := by
    rw [← not_finite_iff_infinite]
    exact fun h ↦ hc <|
      (rotation_injective (q := q)).isOfFinOrder_iff.1 (finite_zpowers.1 (toFinite _))
  exact Subgroup.topEquiv.toEquiv.infinite_iff.2 this

/-- For `c` of infinite order, the group generated by the rotation `[diag(1, c)]` is not
discrete. -/
theorem not_discreteTopology_zpowers_rotation :
    ¬ DiscreteTopology (Subgroup.zpowers (rotation q c)) := fun _ ↦
  not_finite_iff_infinite.2 (infinite_stabilizer_origin (q := q) hc) inferInstance

/-- For `c` of infinite order, the group generated by the rotation `[diag(1, c)]` does not act
properly discontinuously on the ball. -/
theorem not_properlyDiscontinuousSMul_zpowers_rotation :
    ¬ ProperlyDiscontinuousSMul (Subgroup.zpowers (rotation q c))
      (ball (0 : EuclideanSpace ℂ q) 1) := by
  rw [properlyDiscontinuousSMul_ball_iff_discreteTopology]
  exact not_discreteTopology_zpowers_rotation hc

end Infinite

/-- For `α` irrational, `e^(2πiα)` has infinite order. So the preceding results apply to the
rotation by the angle `2πα`. -/
theorem not_isOfFinOrder_exp {α : ℝ} (hα : Irrational α) {c : unitary ℂ}
    (hc : (c : ℂ) = Complex.exp (2 * Real.pi * Complex.I * α)) : ¬ IsOfFinOrder c := by
  have h : (Circle.exp (2 * Real.pi * α) : ℂ) = c := by
    rw [hc, Circle.coe_exp]
    push_cast
    ring_nf
  intro hfin
  -- `unitary ℂ` and `Circle` both embed in the multiplicative monoid of `ℂ`
  have h' : IsOfFinOrder (Circle.exp (2 * Real.pi * α) : ℂ) :=
    h ▸ Submonoid.isOfFinOrder_coe.2 hfin
  exact Circle.isOfFinOrder_exp_two_pi_mul_iff.1
    (Function.Injective.isOfFinOrder_iff (f := Circle.coeHom) Circle.coe_injective |>.1 h') hα

/-! ### Finite cyclic groups of rotations -/

section Finite

variable {c : unitary ℂ} (hc : IsOfFinOrder c)

include hc

/-- For a root of unity `c`, the group generated by the rotation `[diag(1, c)]` is discrete. -/
theorem discreteTopology_zpowers_rotation :
    DiscreteTopology (Subgroup.zpowers (rotation q c)) :=
  have : Finite (Subgroup.zpowers (rotation q c)) :=
    Set.Finite.to_subtype (finite_zpowers.2 ((rotation q).isOfFinOrder hc))
  inferInstance

end Finite

/-- For `c ≠ 1`, the group generated by the rotation `[diag(1, c)]` acts freely exactly on the
complement of the centre of the ball. -/
theorem freeLocus_zpowers_rotation [Nonempty q] {c : unitary ℂ} (hc : c ≠ 1) :
    (freeLocus (Subgroup.zpowers (rotation q c)) (ball (0 : EuclideanSpace ℂ q) 1) :
      Set (ball (0 : EuclideanSpace ℂ q) 1)) = {origin}ᶜ := by
  ext w
  rw [SetLike.mem_coe, mem_freeLocus, mem_compl_iff, mem_singleton_iff]
  constructor
  · rintro h rfl
    rw [stabilizer_origin_eq_top, Subgroup.eq_bot_iff_forall] at h
    have := h ⟨rotation q c, Subgroup.mem_zpowers _⟩ (Subgroup.mem_top _)
    exact hc (rotation_injective ((congrArg Subtype.val this).trans (map_one (rotation q)).symm))
  · intro hw
    rw [Subgroup.eq_bot_iff_forall]
    rintro ⟨γ, hγ⟩ h
    obtain ⟨d, rfl⟩ := exists_rotation_eq hγ
    have h' := congrArg Subtype.val (mem_stabilizer_iff.1 h)
    rw [Subgroup.smul_def, coe_rotation_smul] at h'
    have hw' : (w : EuclideanSpace ℂ q) ≠ 0 := fun h0 ↦ hw (Subtype.ext (h0.trans coe_origin.symm))
    have h1 : (d : ℂ) = 1 :=
      smul_left_injective ℂ hw' (h'.trans (one_smul ℂ _).symm)
    exact Subtype.ext ((congrArg (rotation q) (Subtype.ext h1)).trans (map_one (rotation q)))

/-- The group `{1, [diag(1, -1)]}` acts by `w ↦ -w`, and the stabilizer of the centre has two
elements. -/
example [Nonempty q] :
    Nat.card (stabilizer (Subgroup.zpowers (rotation q (-1)))
      (origin : ball (0 : EuclideanSpace ℂ q) 1)) = 2 := by
  rw [stabilizer_origin_eq_top, Subgroup.card_top, Nat.card_zpowers,
    orderOf_injective (rotation q) rotation_injective]
  refine orderOf_eq_prime (by simp) fun h ↦ ?_
  have h' : (-1 : ℂ) = 1 := congrArg Subtype.val h
  norm_num at h'

end TauCeti.LatticeExamples
