/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Geometry.Symplectic.Cotangent.Bundle.MomentMap
public import TauCeti.Geometry.Symplectic.Cotangent.Rotation.SpecialOrthogonal
public import TauCeti.Geometry.Symplectic.Hamiltonian.MomentMap.Level
public import TauCeti.Geometry.Symplectic.Hamiltonian.Reduction.ReducedSpace

import TauCeti.Geometry.Lie.Subgroup.Stabilizer
import TauCeti.LinearAlgebra.Matrix.SpecialOrthogonalGroup.Axis
import TauCeti.Topology.Algebra.Module.FiniteDimension
import TauCeti.Topology.Algebra.UnitaryGroup
import TauCeti.Topology.Algebra.ProperAction.Basic
public import TauCeti.Geometry.Symplectic.Cotangent.Rotation
public import TauCeti.Geometry.Symplectic.Hamiltonian.EquivariantMomentMap.LevelAction
public import TauCeti.Geometry.Lie.Subgroup.Unitary.SpecialOrthogonal
import TauCeti.Topology.FiberBundle.Separation
import Mathlib.RingTheory.PicardGroup
import Mathlib.Combinatorics.Matroid.Init
import Mathlib.RingTheory.Flat.TorsionFree
import TauCeti.LinearAlgebra.Matrix.SpecialOrthogonalGroup.Frame
import TauCeti.Geometry.Symplectic.Hamiltonian.MomentMap.ReducedForm
import TauCeti.Geometry.Symplectic.Hamiltonian.MomentMap.Submanifold
import TauCeti.Geometry.Symplectic.Cotangent.Bundle.LinearAction
import TauCeti.Geometry.Manifold.GroupAction.InvariantForm
import TauCeti.Geometry.Symplectic.Cotangent.Bundle.Lift
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Cotangent
import TauCeti.Geometry.Manifold.GroupAction.Restrict
import TauCeti.Geometry.Symplectic.Hamiltonian.EquivariantMomentMap.Prod
import TauCeti.Geometry.Lie.Adjoint.Representation.Coadjoint.Prod
import TauCeti.Geometry.Symplectic.Hamiltonian.EquivariantMomentMap.Pullback
import TauCeti.Geometry.Symplectic.Hamiltonian.EquivariantMomentMap.Restrict
import TauCeti.Geometry.Lie.FundamentalVectorField.SpecialOrthogonal
import TauCeti.Geometry.Lie.Adjoint.Representation.Coadjoint.Orbit
import TauCeti.Geometry.Symplectic.Manifold.Descent
import TauCeti.Geometry.Manifold.DifferentialForm.Pullback.ConnectedFiber
import TauCeti.LinearAlgebra.BilinearForm.PolarizationForm
import TauCeti.Geometry.Lie.FundamentalVectorField.OrbitMap
import TauCeti.Geometry.Manifold.DifferentialForm.Pullback.ModelSpace
import TauCeti.Geometry.Manifold.DifferentialForm.Flow
import TauCeti.Geometry.Lie.Tangent.Commutator
import TauCeti.Geometry.Lie.Exponential.Matrix.SpecialOrthogonal
import TauCeti.Geometry.Manifold.RegularValue.Level.Open
import TauCeti.Geometry.Symplectic.Lagrangian.Constructions
import TauCeti.Geometry.Manifold.DifferentialForm.VectorField
import TauCeti.Geometry.Manifold.Orientation.TopForm.Pullback
import TauCeti.Geometry.Manifold.TwoForm.Closed
import TauCeti.Geometry.Manifold.TwoForm.Pullback
import TauCeti.Analysis.Calculus.DifferentialForm.NullDirection
import TauCeti.Geometry.Symplectic.Liouville.Linear.Basic
import TauCeti.Geometry.Manifold.DifferentialForm.Pullback.LocalDiffeomorph
import TauCeti.Geometry.Manifold.ModelTransport.Immersion
import TauCeti.Geometry.Manifold.VectorBundle.Section.Manifold
import TauCeti.Geometry.Manifold.VectorBundle.Section.ZeroChart
import TauCeti.Analysis.Fredholm.LevelSet.Smooth
import TauCeti.Analysis.Fredholm.Criteria
import TauCeti.LinearAlgebra.Density.Orientation
import TauCeti.Topology.VectorBundle.Dual
import TauCeti.Topology.FiberBundle.Countable
import TauCeti.Topology.FiberBundle.LocallyCompact
import TauCeti.Geometry.Manifold.DifferentialForm.Squared
import TauCeti.Dynamics.Flow.Diffeomorph
import TauCeti.Geometry.Manifold.Instances.Sphere.Basic
import TauCeti.Geometry.Manifold.DifferentialForm.Naturality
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
import TauCeti.Topology.Algebra.Module.Alternating.Wedge.Assoc
import TauCeti.Topology.Algebra.Module.Alternating.Basic
import TauCeti.Analysis.Fredholm.ClosedRange
import TauCeti.Geometry.Manifold.Orientation.Pullback
import TauCeti.Geometry.Manifold.ContMDiffMap.Chart.ManifoldFamily
import TauCeti.Analysis.Calculus.ContDiff.FTaylorSeries
import TauCeti.Analysis.Calculus.UniformLimitsDeriv
import TauCeti.Geometry.Manifold.Boundary.Basic
import TauCeti.Algebra.Module.LinearMap.Index
import TauCeti.Geometry.Lie.Subgroup.Commutative
import TauCeti.Geometry.Lie.Exponential.CommutativeGroup.Classification
import TauCeti.Algebra.Module.ZLattice.Quotient
import TauCeti.Topology.Algebra.Group.DiscontinuousSubgroup
import TauCeti.Geometry.Manifold.IntegralCurve.Flow
import TauCeti.Geometry.Manifold.IntegralCurve.Extension
import TauCeti.Analysis.ODE.UniformTime
import TauCeti.Geometry.Manifold.GroupAction.GermKernel
import TauCeti.Analysis.Calculus.BochnerLinearization
import TauCeti.Topology.Algebra.ProperAction.GermKernel
import TauCeti.Topology.Algebra.ProperAction.Slice
import TauCeti.Geometry.Manifold.ContMDiff.MFDeriv
import TauCeti.Geometry.Lie.Subgroup.Unitary.Basic
import TauCeti.Geometry.Lie.Exponential.Unitary
import TauCeti.Analysis.Normed.Algebra.Logarithm.Inverse
import TauCeti.Analysis.Normed.Algebra.Logarithm.Basic
import TauCeti.Geometry.Lie.Subgroup.Differential
import TauCeti.Geometry.Lie.Faithfulness
import TauCeti.Geometry.Lie.Tangent.Hom
import TauCeti.Geometry.Lie.Exponential.Generation
import TauCeti.Algebra.Group.AddSubgroup.ToIntSubmodule
import TauCeti.Topology.Circle.AddCircle
import TauCeti.Algebra.Lie.Orthogonal.Basic
import TauCeti.Analysis.InnerProductSpace.Reflection
import TauCeti.RepresentationTheory.PermutationForm
import TauCeti.Analysis.InnerProductSpace.SingularValues
import TauCeti.Analysis.InnerProductSpace.RangeProjection
import TauCeti.Data.Finsupp.Antitone
import TauCeti.Data.Finsupp.Card
import TauCeti.LinearAlgebra.Eigenspace.Comp
import TauCeti.Analysis.InnerProductSpace.CourantFischer.Basic
import TauCeti.Topology.Algebra.SeparationQuotient.Basic
import TauCeti.Analysis.InnerProductSpace.Orthonormal.Coordinates
import TauCeti.LinearAlgebra.Complex.Realification.Index
import TauCeti.LinearAlgebra.Orientation.Basic
import TauCeti.Analysis.Normed.Operator.Mul
import TauCeti.Geometry.Lie.Subgroup.Atlas
import TauCeti.Geometry.Lie.Subgroup.CartanChart
import TauCeti.Geometry.Lie.Subgroup.LocalSeparation
import TauCeti.Geometry.Lie.Subgroup.LimitCriterion
import TauCeti.Geometry.Lie.Adjoint.Infinitesimal
import TauCeti.Geometry.Lie.Adjoint.Smooth
import TauCeti.Geometry.Lie.Adjoint.Exponential.Basic
import TauCeti.Topology.Homeomorph.Semiconj
import TauCeti.Geometry.Lie.Subgroup.Immersion
import TauCeti.Geometry.Lie.Subgroup.LieGroup
import TauCeti.Geometry.Lie.Subgroup.TranslatedChart
import TauCeti.Geometry.Lie.Exponential.Classification
import TauCeti.Geometry.Lie.Exponential.Trotter
import TauCeti.Analysis.Calculus.Deriv.Slope
import TauCeti.Geometry.Lie.Exponential.Derivative.Log
import TauCeti.Geometry.Lie.Exponential.Derivative.Basic
import TauCeti.Geometry.Lie.Exponential.Smoothness
import TauCeti.Analysis.ODE.SmoothParameter
import TauCeti.Analysis.Calculus.ContinuousMap.Basic
import TauCeti.Geometry.Lie.Exponential.ParameterDependence
import TauCeti.Analysis.Calculus.Deriv.ContinuousLinearMap
import TauCeti.Geometry.Manifold.IntegralCurve.Basic
import TauCeti.Geometry.Manifold.VectorBundle.Pullback
import TauCeti.Topology.VectorBundle.RestrictScalars
import TauCeti.Topology.FiberBundle.Pullback.Atlas
import TauCeti.Geometry.Lie.InvariantVectorField.Basic
import TauCeti.Geometry.Manifold.VectorField.LieBracket
import TauCeti.Geometry.Manifold.VectorField.Regularity
import TauCeti.Geometry.Manifold.MFDeriv.Constancy
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Basic
import TauCeti.Geometry.Manifold.LocalDiffeomorph.OpenSubset
import TauCeti.Geometry.Manifold.VectorBundle.LocalFrame
import TauCeti.Geometry.Manifold.VectorBundle.Submersion
import TauCeti.Geometry.Manifold.Submersion.Basic
import TauCeti.Topology.PartialHomeomorph.Basic
import TauCeti.Geometry.Manifold.Diffeomorph.Basic
import TauCeti.Topology.Algebra.Module.Alternating.TopDegree
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Composition
import TauCeti.Geometry.Manifold.ContMDiff.Defs
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import TauCeti.Topology.VectorBundle.Trivialization
import TauCeti.Topology.VectorBundle.Smul
import TauCeti.Geometry.Manifold.MFDeriv.NormedSpace
import TauCeti.Geometry.Manifold.MFDeriv.Basic
import TauCeti.Geometry.Manifold.ContMDiff.RestrictScalars
import TauCeti.Geometry.Manifold.ModelWithCorners.RestrictScalars.Chart
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Geometry.Manifold.Immersion.Basic
import TauCeti.Geometry.Manifold.PullbackGroupoid
import TauCeti.Topology.OpenPartialHomeomorph.Composition
import TauCeti.Logic.Equiv.PartialEquiv
import TauCeti.Topology.Algebra.Star.Unitary
import TauCeti.LinearAlgebra.Complex.Determinant
import TauCeti.Geometry.Lie.Exponential.OneParameter
import TauCeti.Analysis.Calculus.FDeriv.Submodule
import TauCeti.Analysis.Normed.Lp.PiLp.Basic
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
import TauCeti.Analysis.Calculus.InverseFunctionTheorem
import TauCeti.Analysis.Calculus.ContinuousLinearMapInverse
import TauCeti.Analysis.Normed.Module.ContinuousInverse
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.LeftInverse
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Basic
import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Invertible
import TauCeti.Topology.Algebra.Module.Equiv.SMul
import TauCeti.LinearAlgebra.Dimension.Submodule
import TauCeti.LinearAlgebra.QuadraticForm.Radical
import TauCeti.LinearAlgebra.BilinearForm.Isometry
import TauCeti.LinearAlgebra.BilinearForm.Dual.Basis
import TauCeti.LinearAlgebra.BilinearForm.Orthogonal
import TauCeti.LinearAlgebra.Matrix.Alternating.Basic
import TauCeti.RepresentationTheory.Dual
import TauCeti.RepresentationTheory.Tensor.External
import TauCeti.LinearAlgebra.Matrix.IdealEntries
import TauCeti.Topology.Algebra.Group.Basic
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.LinearAlgebra.Multilinear.Quotient
import TauCeti.Algebra.Star.PartialIsometry
import TauCeti.RepresentationTheory.Simple.Basic
import TauCeti.CategoryTheory.Skeletal
import TauCeti.RepresentationTheory.Rep.Subrepresentation
import TauCeti.RepresentationTheory.Subrepresentation.Eigenvector
import TauCeti.RepresentationTheory.Subrepresentation.Semisimple
import TauCeti.RepresentationTheory.Invariants
import TauCeti.RepresentationTheory.Irreducible
import TauCeti.RepresentationTheory.Coinvariants
import TauCeti.Algebra.MonoidAlgebra.RightInvariant
import TauCeti.RepresentationTheory.OfMulAction
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Elementary
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import TauCeti.Algebra.Group.Subgroup.Centralizer
import TauCeti.RingTheory.PicardGroup.Contraction
import TauCeti.LinearAlgebra.Pi.Map
import TauCeti.LinearAlgebra.Prod
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.Topology.ConnectedComponents
import TauCeti.Topology.PathComponent
import TauCeti.Topology.Algebra.Module.Quotient
import TauCeti.Topology.Algebra.Group.Quotient.Basic
import TauCeti.Topology.Algebra.Group.Quotient.RightRel
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.Topology.Algebra.ProperAction.Orbit
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.GroupTheory.GroupAction.FixedPoints
import TauCeti.Topology.Discrete
import TauCeti.Data.Setoid.Basic
import TauCeti.GroupTheory.GroupAction.Closure
import TauCeti.Data.Matrix.Basis
import TauCeti.LinearAlgebra.LinearEquiv.Basic
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.Algebra.Group.Prod
import TauCeti.Algebra.Ring.Invertible
import TauCeti.Algebra.Module.Equiv.Basic
import TauCeti.Data.Fin.SuccAbove
import TauCeti.LinearAlgebra.UnitaryGroup
import TauCeti.LinearAlgebra.CrossProduct
import TauCeti.LinearAlgebra.Matrix.Block
import TauCeti.LinearAlgebra.BilinearForm.Basic
import TauCeti.LinearAlgebra.QuadraticForm.Basic
import TauCeti.LinearAlgebra.Determinant.Prod
import TauCeti.LinearAlgebra.Matrix.Adjugate.Basic
import TauCeti.LinearAlgebra.Matrix.Module
import TauCeti.Algebra.Ring.Units
import TauCeti.LinearAlgebra.Matrix.ConjTranspose
import TauCeti.Data.Nat.Factorial.Basic
import TauCeti.Data.Matrix.Basic
import TauCeti.GroupTheory.GroupAction.Orbit.Basic
import TauCeti.Algebra.Group.Action.Basic
import TauCeti.Data.Fin.Basic
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Reduction of `T*ℝ³` by the rotations at a nonzero angular momentum

The rotation group `SO(3)` acts on `ℝ³` and, by the cotangent lift, on `T*ℝ³`, with the
coadjoint-equivariant moment map `μ(q, p) = ν_(q ⨯₃ p)`, the angular momentum read in the dual of
the Lie algebra of `SO(3)` (`TauCeti.CotangentBundle.momentMap_specialOrthogonalGroup_eq`). This
file works out the Marsden–Weinstein–Meyer reduction of `T*ℝ³` at a nonzero value `c = ν_ℓ`,
`ℓ ≠ 0`: a value that is not fixed by the coadjoint action, so that the stabilizer `G_c` is a
proper subgroup and the level is not coisotropic.

* **The stabilizer and the orbit.** The coadjoint action of `SO(3)` is the rotation of `ℝ³`,
  `Ad*_g ν_m = ν_(g m)` (`TauCeti.coadjointRepresentation_specialOrthogonalThreeDualEquiv`), so
  the stabilizer `G_c` of `c = μ(q, p) = ν_(q ⨯₃ p)` is the group of rotations about the axis
  `q ⨯₃ p` (`mem_stabilizer_coadjointRepresentation_momentMap_specialOrthogonalGroup_iff`), and
  the coadjoint orbit `O` of `c` is the sphere of radius `|q ⨯₃ p|`
  (`range_coadjointRepresentation_momentMap_specialOrthogonalGroup`). The Lie algebra `𝔤_c` of
  `G_c` is the line of infinitesimal rotations about `ℓ`
  (`TauCeti.finrank_lieAnnihilator_specialOrthogonalThreeDualEquiv`).
* **Freeness and regularity.** A rotation fixing `(q, p)` with `q ⨯₃ p ≠ 0` fixes `q`, `q ⨯₃ p`
  and their cross product, a basis of `ℝ³`, so it is the identity
  (`stabilizer_specialOrthogonalGroup_eq_bot`). Hence every nonzero value is a regular value
  (`differential_surjective_momentMap_specialOrthogonalGroup`,
  `forall_differential_surjective_momentMap_specialOrthogonalGroup`), and `G_c` acts freely on
  the level `Z = μ⁻¹(c)` (`isCancelSMul_levelSubMulAction_specialOrthogonalGroup`); `SO(3)` is
  compact, so it acts properly.
* **The level.** The tangent space `T_z Z = ker dμ_z` of the level has dimension `6 - 3 = 3`
  (`finrank_ker_differential_momentMap_specialOrthogonalGroup`), and so does its symplectic
  complement `(T_z Z)^ω = 𝔤 · z`, the orbit tangent space
  (`finrank_orbitTangent_specialOrthogonalGroup`). The null directions `T_z Z ∩ (T_z Z)^ω` of the
  form on the level form a line, of the dimension of `𝔤_c`
  (`finrank_ker_differential_inf_orthogonal_momentMap_specialOrthogonalGroup`). Since `c` is not
  coadjoint-fixed, `dμ_z(ξ_M) = ⁅ξ, c⁆ ≠ 0` for `ξ` not parallel to `ℓ`, so `(T_z Z)^ω ⊄ T_z Z`:
  **the level is not coisotropic**
  (`not_isCoisotropic_ker_differential_momentMap_specialOrthogonalGroup`).
* **The reduced space.** The reduced space `Z / G_c` of the Marsden–Weinstein–Meyer theorem is
  modelled on a space of dimension `dim T*ℝ³ - dim 𝔰𝔬(3) - dim 𝔤_c = 6 - 3 - 1 = 2`
  (`finrank_quotientModelSpace_specialOrthogonalGroup`).

All declarations are in the namespace `TauCeti.CotangentBundle`.

## References

* J. E. Marsden, T. S. Ratiu, *Introduction to Mechanics and Symmetry*, 2nd ed., Texts in Applied
  Mathematics 17, Springer, 1999, Sections 11.4 and 12.1 (the angular momentum as the momentum
  map of cotangent-lifted rotations).
* E. Meinrenken, *Symplectic geometry*, lecture notes, University of Toronto, Theorem 8.3 and
  Remark 8.4 (reduction at values that are not coadjoint-fixed).
-/

public section

noncomputable section

open Module Matrix TauCeti.Matrix.SpecialOrthogonalGroup
open scoped Manifold ContDiff Matrix.Norms.L2Operator

attribute [local instance] Matrix.l2OpNormedAlgebraReal
  LieGroup.minSmoothness_of_isRCLikeNormedField

namespace TauCeti

/-- The rotation group `SO(3)`. -/
local notation "SO₃" => Matrix.specialOrthogonalGroup (Fin 3) ℝ

/-- The model of the rotation group `SO(3)`. -/
local notation "I₃" => Matrix.specialUnitaryGroup.model (Fin 3) ℝ

/-- The Lie algebra of the rotation group `SO(3)`. -/
local notation "𝔰𝔬₃" => GroupLieAlgebra I₃ SO₃

namespace CotangentBundle

/-- The cotangent bundle `T*ℝ³`. -/
local notation "T*ℝ³" => CotangentBundle 𝓘(ℝ, Fin 3 → ℝ) (Fin 3 → ℝ)

/-! ### The coadjoint stabilizers and the free points -/

/-- **The stabilizer `G_c` of a value `c = μ(q, p)` is the group of rotations about the axis
`q ⨯₃ p`**: an element `g` of `SO(3)` fixes `c` under the coadjoint action exactly when
`g (q ⨯₃ p) = q ⨯₃ p`. -/
theorem mem_stabilizer_coadjointRepresentation_momentMap_specialOrthogonalGroup_iff {g : SO₃}
    {z : T*ℝ³} :
    g ∈ (Lie.coadjointRepresentation ℝ I₃ SO₃).stabilizer (momentMap I₃ SO₃ z) ↔
      (g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ
          cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z) =
        cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z) := by
  rw [momentMap_specialOrthogonalGroup_eq,
    mem_stabilizer_coadjointRepresentation_specialOrthogonalThreeDualEquiv_iff]

/-- **The coadjoint orbit of a value `c = μ(q, p)` is the sphere of radius `|q ⨯₃ p|`**: the
orbit `O = {Ad*_g c | g ∈ SO(3)}` consists of the functionals `ν_v` with
`v ⬝ᵥ v = (q ⨯₃ p) ⬝ᵥ (q ⨯₃ p)`. It is a single point exactly when the angular momentum vanishes,
and a two-sphere otherwise. -/
theorem range_coadjointRepresentation_momentMap_specialOrthogonalGroup (z : T*ℝ³) :
    Set.range (fun g ↦ Lie.coadjointRepresentation ℝ I₃ SO₃ g (momentMap I₃ SO₃ z)) =
      specialOrthogonalThreeDualEquiv '' {v | v ⬝ᵥ v =
        cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z) ⬝ᵥ
          cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z)} := by
  rw [momentMap_specialOrthogonalGroup_eq,
    range_coadjointRepresentation_specialOrthogonalThreeDualEquiv]

/-- **The rotations act freely at nonzero angular momentum**: a rotation fixing a covector `p` at
`q` with `q ⨯₃ p ≠ 0` fixes `q`, `q ⨯₃ p` and their cross product, a basis of `ℝ³`, so it is the
identity. -/
theorem stabilizer_specialOrthogonalGroup_eq_bot {z : T*ℝ³}
    (hz : cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z) ≠ 0) :
    MulAction.stabilizer SO₃ z = ⊥ := by
  refine (Subgroup.eq_bot_iff_forall _).2 fun g hg ↦ ?_
  have hgz : g • z = z := MulAction.mem_stabilizer_iff.1 hg
  have hgq : (g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ (modelSpaceDiffeomorph (Fin 3 → ℝ) z).1 =
      (modelSpaceDiffeomorph (Fin 3 → ℝ) z).1 := by
    rw [← fst_modelSpaceDiffeomorph_smul, hgz]
  have hgℓ : (g : Matrix (Fin 3) (Fin 3) ℝ) *ᵥ
      cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z) =
        cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z) := by
    rw [← cotangentAngularMomentum_smul, hgz]
  have hqℓ : (modelSpaceDiffeomorph (Fin 3 → ℝ) z).1 ⬝ᵥ
      cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z) = 0 := by
    rw [cotangentAngularMomentum_apply, dot_self_cross]
  have hq0 : (modelSpaceDiffeomorph (Fin 3 → ℝ) z).1 ≠ 0 := fun h ↦ hz (by
    rw [cotangentAngularMomentum_apply, h, map_zero, LinearMap.zero_apply])
  generalize (modelSpaceDiffeomorph (Fin 3 → ℝ) z).1 = q at hgq hqℓ hq0
  generalize cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z) = ℓ at hz hgℓ hqℓ
  -- Since `q ⊥ ℓ`, `(q ⨯₃ ℓ) ⬝ᵥ (q ⨯₃ ℓ) = |q|² |ℓ|² ≠ 0`, so `g` fixes two independent vectors.
  refine Subtype.ext
    (eq_one_of_mem_specialOrthogonalGroup_of_mulVec_eq_self_of_isRegular_cross_dotProduct
      g.property hgq hgℓ (IsRegular.of_ne_zero ?_))
  rw [cross_dot_cross, hqℓ, dotProduct_comm ℓ q, hqℓ, mul_zero, sub_zero]
  exact mul_ne_zero (mt dotProduct_self_eq_zero.1 hq0) (mt dotProduct_self_eq_zero.1 hz)

/-! ### The level at a nonzero angular momentum -/

/-- The model space `ℝ³ × (ℝ³)*` of `T*ℝ³` has dimension `6`. -/
private theorem finrank_cotangentModel :
    finrank ℝ ((Fin 3 → ℝ) × ((Fin 3 → ℝ) →L[ℝ] ℝ)) = 6 := by
  simp [finrank_prod, ContinuousLinearMap.dual_finrank_eq]

/-- A point where the moment map does not vanish has nonzero angular momentum. -/
theorem cotangentAngularMomentum_ne_zero {z : T*ℝ³} (hz : momentMap I₃ SO₃ z ≠ 0) :
    cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z) ≠ 0 := fun h0 ↦
  hz (by rw [momentMap_specialOrthogonalGroup_eq, h0, map_zero])

/-- **The rotations act locally freely at nonzero angular momentum**: the isotropy algebra of a
covector `p` at `q` with `q ⨯₃ p ≠ 0` is zero. -/
theorem isotropy_fundamental_specialOrthogonalGroup_eq_bot {z : T*ℝ³}
    (hz : cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z) ≠ 0) :
    (InfinitesimalAction.fundamental I₃ SO₃
      (𝓘(ℝ, Fin 3 → ℝ).prod 𝓘(ℝ, (Fin 3 → ℝ) →L[ℝ] ℝ)) T*ℝ³).isotropy z = ⊥ :=
  Lie.isotropy_eq_bot_of_stabilizer_eq_bot (stabilizer_specialOrthogonalGroup_eq_bot hz)

/-- **The orbits of the rotations at nonzero angular momentum are three-dimensional.** By
`TauCeti.SmoothTwoForm.IsMomentMap.orthogonal_ker_differential`, the orbit tangent space `𝔤 · z`
is the symplectic complement `(T_z Z)^ω` of the tangent space `T_z Z = ker dμ_z` of the level. -/
theorem finrank_orbitTangent_specialOrthogonalGroup {z : T*ℝ³}
    (hz : cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z) ≠ 0) :
    finrank ℝ ((InfinitesimalAction.fundamental I₃ SO₃
      (𝓘(ℝ, Fin 3 → ℝ).prod 𝓘(ℝ, (Fin 3 → ℝ) →L[ℝ] ℝ)) T*ℝ³).orbitTangent z) = 3 := by
  rw [InfinitesimalAction.finrank_orbitTangent_of_isotropy_eq_bot _ _
    (isotropy_fundamental_specialOrthogonalGroup_eq_bot hz),
    finrank_groupLieAlgebra_specialOrthogonalGroup_fin_three]

section Level

variable (h : (symplecticForm 𝓘(ℝ, Fin 3 → ℝ) (Fin 3 → ℝ)).IsEquivariantMomentMap
  (momentMap I₃ SO₃))

/-- The cotangent symplectic form of `T*ℝ³` is nondegenerate at every point. -/
private theorem nondegenerate_bilinFormAt (z : T*ℝ³) :
    ((symplecticForm 𝓘(ℝ, Fin 3 → ℝ) (Fin 3 → ℝ)).bilinFormAt z).Nondegenerate :=
  isSymplectic_symplecticForm.isNondegenerate.nondegenerate_bilinFormAt z

/-- **Every nonzero value of the moment map is a regular value**: the differential of the moment
map is onto at every point where the moment map does not vanish. -/
theorem differential_surjective_momentMap_specialOrthogonalGroup {z : T*ℝ³}
    (hz : momentMap I₃ SO₃ z ≠ 0) : Function.Surjective (h.differential z) :=
  h.toIsMomentMap.differential_surjective_of_stabilizer_eq_bot (nondegenerate_bilinFormAt z)
    (stabilizer_specialOrthogonalGroup_eq_bot (cotangentAngularMomentum_ne_zero hz))

/-- **A nonzero value `c` of the moment map is a regular value**: the differential of the moment
map is onto at every point of the level `μ⁻¹(c)`. -/
theorem forall_differential_surjective_momentMap_specialOrthogonalGroup
    {c : Module.Dual ℝ 𝔰𝔬₃} (hc : c ≠ 0) :
    ∀ z, momentMap I₃ SO₃ z = c → Function.Surjective (h.differential z) := fun _ hz ↦
  differential_surjective_momentMap_specialOrthogonalGroup h (by rwa [hz])

/-- **The stabilizer `G_c` of a nonzero value `c` acts freely on the level `μ⁻¹(c)`.** -/
theorem isCancelSMul_levelSubMulAction_specialOrthogonalGroup
    {c : Module.Dual ℝ 𝔰𝔬₃} (hc : c ≠ 0) :
    IsCancelSMul ((Lie.coadjointRepresentation ℝ I₃ SO₃).stabilizer c) (h.levelSubMulAction c) :=
  h.isCancelSMul_levelSubMulAction fun _ hx ↦
    stabilizer_specialOrthogonalGroup_eq_bot (cotangentAngularMomentum_ne_zero (by rwa [hx]))

/-- **The level of a nonzero angular momentum is three-dimensional**: its tangent space
`ker dμ_z` at a point of nonzero angular momentum has dimension `6 - 3 = 3`. -/
theorem finrank_ker_differential_momentMap_specialOrthogonalGroup {z : T*ℝ³}
    (hz : cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z) ≠ 0) :
    finrank ℝ (LinearMap.ker (h.differential z)) = 3 := by
  have hsum := h.toIsMomentMap.finrank_ker_differential_add_finrank (nondegenerate_bilinFormAt z)
    (isotropy_fundamental_specialOrthogonalGroup_eq_bot hz)
  rw [finrank_groupLieAlgebra_specialOrthogonalGroup_fin_three, finrank_cotangentModel] at hsum
  omega

/-- **The null directions of the form on the level are a line**: at a point of nonzero angular
momentum the kernel `T_z Z ∩ (T_z Z)^ω` of the restriction of the symplectic form to the tangent
space `T_z Z = ker dμ_z` of the level has dimension `1`, the dimension of the Lie algebra `𝔤_c`
of the stabilizer `G_c`. -/
theorem finrank_ker_differential_inf_orthogonal_momentMap_specialOrthogonalGroup {z : T*ℝ³}
    (hz : cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z) ≠ 0) :
    finrank ℝ ↥(LinearMap.ker (h.differential z) ⊓
      ((symplecticForm 𝓘(ℝ, Fin 3 → ℝ) (Fin 3 → ℝ)).bilinFormAt z).orthogonal
        (LinearMap.ker (h.differential z))) = 1 := by
  rw [h.toIsMomentMap.finrank_ker_differential_inf_orthogonal (nondegenerate_bilinFormAt z)
    (h.momentCocycle_eq_zero z) (isotropy_fundamental_specialOrthogonalGroup_eq_bot hz),
    momentMap_specialOrthogonalGroup_eq, finrank_lieAnnihilator_specialOrthogonalThreeDualEquiv hz]

/-- **The level of a nonzero angular momentum is not coisotropic.** The value `c = ν_(q ⨯₃ p)` is
not fixed by the coadjoint action, so the symplectic complement `(T_z Z)^ω = 𝔤 · z` of the
tangent space of the level is not contained in it: for `ξ` not parallel to `q ⨯₃ p`,
`dμ(ξ_M) = ⁅ξ, c⁆ ≠ 0`. -/
theorem not_isCoisotropic_ker_differential_momentMap_specialOrthogonalGroup {z : T*ℝ³}
    (hz : cotangentAngularMomentum (modelSpaceDiffeomorph (Fin 3 → ℝ) z) ≠ 0) :
    ¬(isSymplectic_symplecticForm.isNondegenerate.symplecticFormAt z).IsCoisotropic
      (LinearMap.ker (h.differential z)) := by
  rw [h.toIsMomentMap.isCoisotropic_ker_differential_iff isSymplectic_symplecticForm.isNondegenerate
    (h.momentCocycle_eq_zero z), momentMap_specialOrthogonalGroup_eq,
    lieAnnihilator_specialOrthogonalThreeDualEquiv_eq_top_iff]
  exact hz

/-! ### The reduced space -/

/-- **The reduced space of a nonzero value has dimension two.** For a nonzero value `c` of the
moment map, with `G_c` given a Lie group structure `d` modelled on `F`, the reduced space
`μ⁻¹(c) / G_c` of the Marsden–Weinstein–Meyer theorem
(`existsUnique_isSymplectic_mpullback_quotientMk_eq_mpullback`, in the namespace
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap`) is modelled on a space of dimension
`dim T*ℝ³ - dim 𝔰𝔬(3) - dim 𝔤_c = 6 - 3 - 1 = 2`. -/
theorem finrank_quotientModelSpace_specialOrthogonalGroup {c : Module.Dual ℝ 𝔰𝔬₃} (hc : c ≠ 0)
    {n : ℕ} (hn : finrank ℝ ((Fin 3 → ℝ) × ((Fin 3 → ℝ) →L[ℝ] ℝ)) - finrank ℝ 𝔰𝔬₃ = n)
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (d : Lie.EmbeddedLieSubgroupData I₃ ((Lie.coadjointRepresentation ℝ I₃ SO₃).stabilizer c) F)
    (z : h.levelSubMulAction c) :
    finrank ℝ (ProperSMul.QuotientModelSpace F (Fin n → ℝ)) = 2 := by
  have : ContinuousSMul SO₃ T*ℝ³ := ContMDiffSMul.continuousSMul (I := I₃)
    (I' := 𝓘(ℝ, Fin 3 → ℝ).prod 𝓘(ℝ, (Fin 3 → ℝ) →L[ℝ] ℝ)) ∞
  have : ProperSMul SO₃ T*ℝ³ := properSMul_of_compactSpace _ _
  have := isCancelSMul_levelSubMulAction_specialOrthogonalGroup h hc
  have hz : momentMap I₃ SO₃ z = c := h.mem_levelSubMulAction.1 z.property
  have hsum := h.finrank_quotientModelSpace_add_finrank_add_finrank_lieAnnihilator
    (forall_differential_surjective_momentMap_specialOrthogonalGroup h hc) hn d
    isSymplectic_symplecticForm.isNondegenerate z
  rw [← hz, momentMap_specialOrthogonalGroup_eq,
    finrank_lieAnnihilator_specialOrthogonalThreeDualEquiv
      (cotangentAngularMomentum_ne_zero (by rwa [hz])),
    finrank_groupLieAlgebra_specialOrthogonalGroup_fin_three, finrank_cotangentModel] at hsum
  omega

end Level

end CotangentBundle

end TauCeti
