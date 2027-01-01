/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.Geometry.Manifold.Projectivization.LineBundle.Cohomology.Dimension
import TauCeti.Geometry.Manifold.Projectivization.LineBundle.Cohomology.Sum
import TauCeti.Geometry.Manifold.Projectivization.LineBundle.Cohomology
import TauCeti.Analysis.Complex.RiemannSurface.Divisor.Sphere.Twist
import TauCeti.Geometry.Manifold.Instances.OnePoint.Projectivization
import TauCeti.LinearAlgebra.Projectivization.OnePoint
import TauCeti.Analysis.Calculus.ContDiff.FinInsertNth
import TauCeti.Analysis.Complex.RiemannSurface.Divisor.Sphere.Basic
import TauCeti.Geometry.Manifold.Complex.StructureSheaf.Sphere
import TauCeti.Geometry.Manifold.Complex.StructureSheaf.Leray
import TauCeti.Geometry.Manifold.Complex.StructureSheaf.Dolbeault
import TauCeti.Analysis.Complex.Wirtinger.DolbeaultLemma
import TauCeti.Geometry.Manifold.Sheaf.Smooth.Cech
import TauCeti.Topology.Sheaves.Cech.OneVanishing
import TauCeti.Topology.Sheaves.Cech.DegreeOne
import TauCeti.Topology.Sheaves.Leray.Colimit
import TauCeti.Topology.Sheaves.Leray.One
import TauCeti.Analysis.Complex.RiemannSurface.Cohomology.FiniteDimensional
import TauCeti.Analysis.Complex.Wirtinger.Holomorphic
import TauCeti.Geometry.Manifold.VectorBundle.Prod
import TauCeti.Topology.Sheaves.Cech.Cocycle.Class
import TauCeti.Topology.Sheaves.Cech.Flasque
import TauCeti.Topology.Sheaves.Cech.Sheafification
import TauCeti.Topology.Sheaves.Cech.LocallyZero
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Refinement
import TauCeti.Analysis.Complex.RiemannSurface.Divisor.FiniteDimensional
import TauCeti.Geometry.Manifold.Sheaf.ContMDiff
import TauCeti.Analysis.Complex.RiemannSurface.LocalDegree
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
import TauCeti.Topology.Sheaves.SupportedCohomology.UnderlyingAbelian
import TauCeti.CategoryTheory.Sites.Homology
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Leray.Naturality
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Pullback
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Injective
import TauCeti.CategoryTheory.Preadditive.FreeYoneda
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Coefficients
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.Comparison
import TauCeti.CategoryTheory.Sites.SheafCohomology.Cech.MayerVietoris
import TauCeti.AlgebraicTopology.CechNerve.Basic
import TauCeti.AlgebraicTopology.CosimplicialObject.Homotopy
import TauCeti.CategoryTheory.Limits.FormalCoproducts.Cech
import TauCeti.Geometry.Manifold.IsManifold.RestrictScalars
import TauCeti.Algebra.Homology.Functor.Resolution
import TauCeti.Algebra.Homology.ShortComplex.Limit
import TauCeti.CategoryTheory.Sites.IsSheafFor
import TauCeti.Topology.Sheaves.Flasque.Module
import TauCeti.Topology.Sheaves.Functors
import TauCeti.Topology.Sheaves.Flasque.Basic
import TauCeti.CategoryTheory.Sites.SheafCohomology.LongExactSequence
import TauCeti.Analysis.Contour.Residue.Cycle
import TauCeti.Analysis.Contour.HomologyCauchy
import TauCeti.Analysis.Analytic.Order
import TauCeti.Topology.Algebra.Module.LocalFactorization
import TauCeti.Analysis.Contour.LogDerivFTC
import TauCeti.Analysis.Calculus.LogDeriv
import TauCeti.Geometry.Manifold.VectorBundle.Hom.Basic
import TauCeti.Topology.VectorBundle.RestrictScalars
import TauCeti.Geometry.Manifold.VectorBundle.Trivial
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Basic
import TauCeti.Geometry.Manifold.LocalDiffeomorph.OpenSubset
import TauCeti.Geometry.Manifold.VectorBundle.LocalFrame
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic
import TauCeti.Topology.VectorBundle.Trivialization
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Preferred
import TauCeti.Analysis.Calculus.ContDiff.Pi
import TauCeti.Geometry.Manifold.ExtChartAt
import TauCeti.Geometry.Manifold.ContMDiff.Subtype
import TauCeti.Topology.Algebra.ConstMulAction
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.Algebra.Homology.HomologySequenceLemmas
import TauCeti.Algebra.Homology.HomotopyCategory.ShiftSequence
import TauCeti.CategoryTheory.Shift.ShiftMap
import TauCeti.Topology.OpenPartialHomeomorph.Constructions
import TauCeti.Analysis.Calculus.InverseFunctionTheorem
import TauCeti.Analysis.Calculus.ContinuousLinearMapInverse
import TauCeti.AlgebraicTopology.AlternatingCofaceMapComplex
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.Algebra.Category.ModuleCat.Biproducts
import TauCeti.CategoryTheory.Limits.Shapes.BinaryProducts
import TauCeti.CategoryTheory.Sites.Linear
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Basic
import TauCeti.Algebra.Homology.ModuleCat.Basic
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Sites.Whiskering
import TauCeti.Algebra.Homology.ShortComplex.FunctorCategory
import TauCeti.CategoryTheory.Sites.Abelian.LocallySurjective
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.Presheaf
import TauCeti.Topology.Sets.OpenCover
import TauCeti.CategoryTheory.Thin
import TauCeti.Algebra.GroupWithZero.Fin.Tuple
import TauCeti.RingTheory.MvPolynomial.Homogeneous.Basic
import TauCeti.RingTheory.Nullstellensatz
import TauCeti.Topology.PathComponent
import TauCeti.Algebra.Ring.NegOnePow
import TauCeti.Logic.Function.Extend

/-!
# Twisting `𝒪(-3) ⊕ 𝒪` on the projective line

At twist `n` the two line bundles have degrees `n - 3` and `n`. Their first cohomology
has dimension `max(2 - n, 0)`, so one class survives at `n = 1` and none at `n = 2`.
-/

open CategoryTheory Limits Projectivization TauCeti
open scoped Manifold

/-- The first cohomology of `𝒪(n-3) ⊕ 𝒪(n)` has dimension `2 - n` and vanishes exactly
when `2 ≤ n`. -/
example (n : ℕ) :
    let k := fun b : Bool ↦ if b then (n : ℤ) - 3 else n
    let H := holomorphicSectionCechCohomology 𝓘(ℂ, Fin 1 → ℂ) (Bool → ℂ)
      (twistSumCore (𝕜 := ℂ) (n := 1) k).Fiber 1
    Module.finrank ℂ H = 2 - n ∧ (IsZero H ↔ 2 ≤ n) := by
  intro k H
  have h : Module.finrank ℂ H = 2 - n := by
    simp [H, k]
    omega
  rw [ModuleCat.isZero_iff_subsingleton, ← Module.finrank_zero_iff (R := ℂ), h]
  exact ⟨rfl, Nat.sub_eq_zero_iff_le⟩

/-- The surviving class at the first twist comes from the `𝒪(-2)` summand. -/
example : Module.finrank ℂ (holomorphicSectionCechCohomology 𝓘(ℂ, Fin 1 → ℂ) ℂ
    (twistCore (𝕜 := ℂ) (n := 1) (-2)).Fiber 1) = 1 := by
  simp
