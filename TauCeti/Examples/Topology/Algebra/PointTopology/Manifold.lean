/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic
import TauCeti.AlgebraicGeometry.AbelianVariety.Product
import TauCeti.AlgebraicGeometry.Group.Cartier
import TauCeti.AlgebraicGeometry.GroupScheme.Equidimensional
import TauCeti.AlgebraicGeometry.GroupScheme.Separated
import TauCeti.Topology.Algebra.PointTopology.Scheme.Manifold.Group
import TauCeti.Topology.Algebra.PointTopology.Scheme.Manifold.Smooth
import TauCeti.Topology.Algebra.PointTopology.Scheme.Proper
import TauCeti.Topology.Algebra.PointTopology.Scheme.SecondCountable
import TauCeti.Topology.Algebra.PointTopology.Scheme.Separation
import TauCeti.Topology.Algebra.PointTopology.Scheme.AnalyticFamily.Chart
import TauCeti.Topology.Algebra.PointTopology.Scheme.AnalyticFamily.FiberProduct
import TauCeti.Topology.Algebra.PointTopology.Scheme.Projective.Basic
import TauCeti.Geometry.Toric.Analytic.Fan.Comparison.SchemePoints
import TauCeti.Geometry.Toric.Algebraic.Fan.ProjectiveSpace.Proj
import TauCeti.Geometry.Toric.Analytic.AffinePoint.PointTopology
import TauCeti.Geometry.Toric.Analytic.Fan.ProjectiveSpace.Compact
import TauCeti.Geometry.Toric.Analytic.Fan.Comparison.TorusAction
import TauCeti.Geometry.Toric.Analytic.Cone.TorusAction.Coaction
import TauCeti.Geometry.Toric.Analytic.Fan.Compact
import TauCeti.Geometry.Toric.Analytic.Fan.Comparison.Naturality
import TauCeti.Geometry.Toric.Analytic.Fan.Map.Holomorphic
import TauCeti.Geometry.Toric.Analytic.Fan.Map.Torus
import TauCeti.Geometry.Toric.Analytic.Fan.Topology
import TauCeti.Geometry.Toric.Analytic.Fan.TorusAction.Holomorphic
import TauCeti.Geometry.Toric.Analytic.Cone.TorusAction.Holomorphic
import TauCeti.Geometry.Toric.Analytic.Cone.Orbit.Face
import TauCeti.Geometry.Toric.Analytic.Cone.TorusAction.Basic
import TauCeti.Geometry.Toric.Algebraic.DualSemigroup.Separation
import TauCeti.Geometry.Toric.Algebraic.DualSemigroup.Face
import TauCeti.Geometry.Toric.Algebraic.Ray.Generation
import TauCeti.Geometry.Convex.Cone.Face.Generation
import TauCeti.Analysis.Calculus.ContDiffZPow
import TauCeti.Geometry.Toric.Algebraic.Ray.Equiv
import TauCeti.Geometry.Toric.Analytic.AffinePoint.Product
import TauCeti.Topology.Algebra.PointTopology.Scheme.Projective.Space
import TauCeti.Topology.Algebra.PointTopology.Scheme.Surjective
import TauCeti.Topology.Maps.Proper.LocalAtTarget
import TauCeti.Topology.Algebra.PointTopology.Scheme.ClosedImmersion
import TauCeti.Topology.Algebra.PointTopology.FiberProduct
import TauCeti.Topology.Algebra.PointTopology.Scheme.Functoriality
import TauCeti.Topology.Algebra.PointTopology.Scheme.SectionValue
import TauCeti.Topology.Algebra.PointTopology.Scheme.Charts
import TauCeti.AlgebraicGeometry.GroupScheme.Reduction
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.EtaleCoordinates
import TauCeti.AlgebraicGeometry.Morphisms.Etale.FormallyEtale
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.FormallySmooth
import TauCeti.AlgebraicGeometry.AbelianVariety.Hom.Iso
import TauCeti.AlgebraicGeometry.Geometrically.Integral.Over
import TauCeti.AlgebraicGeometry.Morphisms.Proper.Over
import TauCeti.CategoryTheory.Monoidal.Cartesian.Pi
import TauCeti.CategoryTheory.Monoidal.Cartesian.Over.MonHom
import TauCeti.AlgebraicGeometry.Chow
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Products
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Segre
import TauCeti.RingTheory.TensorProduct.Generators
import TauCeti.AlgebraicGeometry.Pullback.OpenImmersion
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Polynomial.Immersion
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.AffineModel
import TauCeti.AlgebraicGeometry.Compactification.ProjectiveClosure
import TauCeti.RingTheory.GradedAlgebra.HomogeneousLocalization.Dehomogenization
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Proper
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver.Coproduct
import TauCeti.AlgebraicGeometry.Limits.Coproduct.Basic
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver.Polynomial
import TauCeti.AlgebraicGeometry.Limits.Sigma
import TauCeti.AlgebraicGeometry.Morphisms.Modification.GraphClosure
import TauCeti.AlgebraicGeometry.Scheme.DenseAffineCover
import TauCeti.Geometry.Convex.Cone.Face.Basic
import TauCeti.Geometry.Convex.Cone.Saturation
import TauCeti.Geometry.Manifold.Gluing.GlueData
import TauCeti.Topology.Category.TopCat.GlueData
import TauCeti.Algebra.Module.ZLattice.BaseChange
import TauCeti.Algebra.Group.FreeCommMonoidCharacter
import TauCeti.Topology.ContinuousMap.Sigma
import TauCeti.Algebra.MonoidAlgebra.Localization
import TauCeti.Topology.Sheaves.Homeomorph
import TauCeti.AlgebraicGeometry.AffineSpace.Basic
import TauCeti.Geometry.Manifold.Instances.Comap.Basic
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Basic
import TauCeti.Geometry.Manifold.LocalDiffeomorph.OpenSubset
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Composition
import TauCeti.AlgebraicGeometry.Morphisms.OverTensorUnit
import TauCeti.AlgebraicGeometry.RationalPoint.Image
import TauCeti.AlgebraicGeometry.RationalPoint.Dense
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.RelativeDimension
import TauCeti.AlgebraicGeometry.Scheme.FunctionField
import TauCeti.RingTheory.Smooth.KrullDimension
import TauCeti.RingTheory.Jacobson.FiniteType
import TauCeti.AlgebraicGeometry.Scheme.DiscreteValuationStalk
import TauCeti.RingTheory.GradedAlgebra.FiniteType
import TauCeti.Geometry.Convex.Cone.Alternative
import TauCeti.Analysis.Calculus.InverseFunctionTheorem
import TauCeti.Analysis.Calculus.ContinuousLinearMapInverse
import TauCeti.Topology.Algebra.PointTopology.Localization
import TauCeti.RingTheory.Localization.AlgHom
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.StandardSmooth
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.SymmetricAlgebra.BaseChange
import TauCeti.AlgebraicGeometry.Geometrically.Integral
import TauCeti.Geometry.Convex.Cone.Face.Simplicial
import TauCeti.Geometry.Convex.Cone.Face.Finite
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.LocalEquality
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ChartEquality
import TauCeti.LinearAlgebra.SymmetricAlgebra.HomogeneousLocalization
import TauCeti.AlgebraicGeometry.RationalPoint.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Immersion
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ClosedImmersion
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Integral
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.KrullDimension
import TauCeti.RingTheory.GradedAlgebra.HomogeneousLocalization.Equality
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Naturality
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.GlobalCoordinates
import TauCeti.Topology.Constructible.Jacobson
import TauCeti.AlgebraicGeometry.SchemeTheoreticImage.Basic
import TauCeti.RingTheory.AlgebraicIndependent.TranscendenceBasis
import TauCeti.Algebra.AlgebraicGroup.Smooth.CharZero
import TauCeti.Algebra.Group.FreeAbelianCharacter
import TauCeti.Algebra.BigOperators.ZPow
import TauCeti.AlgebraicGeometry.GroupScheme.BaseChange
import TauCeti.CategoryTheory.Monoidal.Cartesian.Basic
import TauCeti.Algebra.AlgebraicGroup.Smooth.PerfectField
import TauCeti.Algebra.AlgebraicGroup.GeometricallyReduced.PerfectField
import TauCeti.AlgebraicGeometry.AffineGroupScheme.GeometricallyReduced
import TauCeti.AlgebraicGeometry.AffineGroupScheme.Smooth
import TauCeti.RingTheory.Smooth.Regular
import TauCeti.RingTheory.RegularLocalRing.Flat
import TauCeti.RingTheory.KrullDimension.Fiber
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Flat
import TauCeti.RingTheory.Ideal.Cotangent.BaseChange
import TauCeti.RingTheory.RegularLocalRing.Descent
import TauCeti.RingTheory.Flat.ProjectiveDimension
import TauCeti.Algebra.Module.PseudoCoherent.TwoOutOfThree
import TauCeti.CategoryTheory.Abelian.Injective.Dimension.Basic
import TauCeti.Algebra.Category.ModuleCat.Projective.Dimension
import TauCeti.Algebra.Category.ModuleCat.FiniteLength.Basic
import TauCeti.Algebra.Category.ModuleCat.Quotient
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.RingTheory.Kaehler.FormallyEtale
import TauCeti.RingTheory.Kaehler.Polynomial
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.FieldTheory.IntermediateField.FieldRange
import TauCeti.FieldTheory.SeparableDegree
import TauCeti.RingTheory.Smooth.GeometricallyReduced
import TauCeti.AlgebraicGeometry.Geometrically.Irreducible
import TauCeti.AlgebraicGeometry.Morphisms.UniversallyInjective.Basic
import TauCeti.RingTheory.Flat.Projective
import TauCeti.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import TauCeti.LinearAlgebra.SymmetricAlgebra.FiniteType
import TauCeti.Data.Matrix.DotProduct
import TauCeti.Algebra.HopfAlgebra.Basic
import TauCeti.Topology.Constructible.Basic
import TauCeti.Algebra.AlgebraicGroup.Tangent.KrullDimension
import TauCeti.AlgebraicGeometry.TangentSpace.Dimension
import TauCeti.AlgebraicGeometry.TangentSpace.Affine
import TauCeti.AlgebraicGeometry.Scheme.KrullDimension
import TauCeti.RingTheory.KrullDimension.Equidimensional
import TauCeti.RingTheory.Ideal.MinimalPrime.TensorProduct
import TauCeti.RingTheory.Ideal.GoingDown
import TauCeti.RingTheory.TensorProduct.IsDomain
import TauCeti.RingTheory.Localization.TensorProduct
import TauCeti.AlgebraicGeometry.IdealSheaf.BaseChange
import TauCeti.AlgebraicGeometry.IdealSheaf.Comap
import TauCeti.AlgebraicGeometry.IdealSheaf.Locality
import TauCeti.AlgebraicGeometry.IdealSheaf.OfIdealTop
import TauCeti.AlgebraicGeometry.IdealSheaf.Section
import TauCeti.AlgebraicGeometry.IdealSheaf.Product.Finite
import TauCeti.AlgebraicGeometry.IdealSheaf.Product
import TauCeti.Topology.NoetherianSpace.ClosedPoints
import TauCeti.AlgebraicGeometry.Morphisms.Separated
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Rank
import TauCeti.RingTheory.Flat.Rank.Basic
import TauCeti.RingTheory.RingHom.FiniteLocallyFree
import TauCeti.AlgebraicGeometry.ResidueDegree
import TauCeti.AlgebraicGeometry.Morphisms.Finite.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.TargetLocal
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Basic
import TauCeti.CategoryTheory.MorphismProperty.Composition
import TauCeti.CategoryTheory.Endomorphism.Power.Basic
import TauCeti.RingTheory.Flat.Localization
import TauCeti.AlgebraicGeometry.Morphisms.Affine.BaseChange
import TauCeti.RingTheory.Artinian.Finrank
import TauCeti.AlgebraicGeometry.Noetherian
import TauCeti.Topology.NoetherianSpace.ConnectedComponents
import TauCeti.Topology.Category.TopCat.Opens
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Square
import TauCeti.RingTheory.Ideal.Cotangent.Localization
import TauCeti.Algebra.AlgebraicGroup.Hopf.Translation
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Corestrict
import TauCeti.Algebra.Coalgebra.Comodule.PointAction
import TauCeti.Algebra.HopfAlgebra.Augmentation
import TauCeti.AlgebraicGeometry.Scheme.SpecAlgHom
import TauCeti.Algebra.AlgebraicGroup.Tangent.Dimension
import TauCeti.RingTheory.MvPolynomial.Finrank
import TauCeti.RingTheory.MvPolynomial.RestrictSupport
import TauCeti.LinearAlgebra.SymmetricAlgebra.Grading
import TauCeti.RingTheory.LocalRing.Residue
import TauCeti.RingTheory.Jacobson.MulOpposite
import TauCeti.RingTheory.FiniteType.PointSeparation
import TauCeti.RingTheory.KrullDimension.FiniteType
import TauCeti.RingTheory.KrullDimension.Integral
import TauCeti.RingTheory.IntegralClosure.GoingDown
import TauCeti.RingTheory.KrullDimension.Quotient
import TauCeti.Topology.KrullDimension.ClosedCover
import TauCeti.Topology.KrullDimension.Irreducible
import TauCeti.Topology.KrullDimension.Basic
import TauCeti.Algebra.Module.SpanRank
import TauCeti.Algebra.AlgebraicGroup.Tangent.Evaluation
import TauCeti.RingTheory.Derivation.Comp
import TauCeti.LinearAlgebra.SymmetricAlgebra.Basic
import TauCeti.Algebra.Module.Projective.Schanuel
import TauCeti.Algebra.Coalgebra.Subcomodule.Corestrict
import TauCeti.Algebra.Coalgebra.Comodule.MatrixCoefficient.Comul
import TauCeti.Algebra.Coalgebra.Comodule.EvalBaseChange
import TauCeti.Algebra.Coalgebra.Subcomodule.Projection
import TauCeti.Algebra.Coalgebra.Subcomodule.Transport
import TauCeti.Algebra.Coalgebra.Comodule.OfInjective
import TauCeti.RingTheory.Ideal.MinimalPrime.Localization
import TauCeti.RingTheory.Length
import TauCeti.RingTheory.KrullDimension.Regular
import TauCeti.Order.KrullDimension
import TauCeti.RingTheory.TensorProduct.IsBaseChange
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Algebra.GroupWithZero.Fin.Tuple
import TauCeti.RingTheory.MvPolynomial.Homogeneous.Basic
import TauCeti.Algebra.MvPolynomial.PDeriv
import TauCeti.RingTheory.Nullstellensatz
import TauCeti.Topology.ConnectedComponents
import TauCeti.Topology.PathComponent
import TauCeti.Topology.Maps.Proper.Basic
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.LinearAlgebra.Dual.Basis
import TauCeti.LinearAlgebra.Dual.Basic
import TauCeti.Topology.Compactness.LocallyCompact
import TauCeti.Topology.Constructions.SumProd
import TauCeti.Algebra.MvPolynomial.Lift
import TauCeti.Topology.Algebra.MvPolynomial.Aeval
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.TensorProduct.ScalarExtension
import TauCeti.Algebra.Group.Prod
import TauCeti.Algebra.Algebra.Operations
import TauCeti.LinearAlgebra.Span.Basic
import TauCeti.Algebra.Ring.Subgroup
import TauCeti.RingTheory.Ideal.Maps
import TauCeti.Algebra.Ring.Units
import TauCeti.Algebra.Module.Submodule.Pointwise
import TauCeti.Algebra.Module.Submodule.Map
import TauCeti.Algebra.GradedFunLike
import TauCeti.Algebra.DirectSum.Internal

/-!
# Examples of manifolds and Lie groups of points

Checks for the manifold `X(K)` of points of a smooth scheme and the Lie group `G(K)` of points of a
smooth group scheme:

* the base `Spec K` gives the one-point manifold of dimension `0`;
* on affine space the coordinate functions are étale charts around every point;
* the inclusion of an open subscheme is a local diffeomorphism on points;
* the complex points of a smooth group scheme of finite type over `ℂ` are a Hausdorff,
  second-countable complex Lie group of dimension `dim G`, without a choice of dimension;
* the complex points of an affine group scheme of finite type over `ℂ` are a complex Lie group, with
  no smoothness hypothesis;
* the complex points of an abelian variety, which is not affine unless it is trivial, are a compact
  complex Lie group.
-/

open CategoryTheory AlgebraicGeometry IsLocalRing

open scoped ContDiff Manifold TauCeti.PointTopology TauCeti.SchemePointTopology

universe u

namespace TauCeti.SchemePointTopology

variable {K : Type u} [NontriviallyNormedField K] [CompleteSpace K]

/-- The base `Spec K` has one point, and it is an analytic manifold of dimension `0`. -/
example : IsManifold 𝓘(K, Fin 0 → K) ω (Points (R := K) (𝟙 (Spec (.of K)))) ∧
    Nonempty (Unique (Points (R := K) (𝟙 (Spec (.of K))))) :=
  ⟨inferInstance, ⟨inferInstance⟩⟩

/-- On affine space the coordinate functions are an étale chart around every point. -/
example (n : ℕ) (x : Points (R := K) (𝔸(ULift.{u} (Fin n); Spec (.of K)) ↘ Spec (.of K))) :
    ∃ e : OpenPartialHomeomorph _ (Fin n → K), IsEtaleChart e ∧ x ∈ e.source ∧
      ∀ p ∈ e.source, ∀ i, e p i = p.val.sectionValue (AffineSpace.coord (Spec (.of K)) ⟨i⟩) := by
  obtain ⟨e, he, hx, hev, -⟩ := exists_isEtaleChart_of_isEtaleCoordinates
    (f := 𝔸(ULift.{u} (Fin n); Spec (.of K)) ↘ Spec (.of K)) (U := ⊤)
    (z := fun i ↦ AffineSpace.coord (Spec (.of K)) ⟨i⟩)
    (AffineSpace.isEtaleCoordinates_coord (Spec (.of K)) (ULift.{u} (Fin n))) (x := x) trivial
  exact ⟨e, he, hx, fun p hp ↦ (hev p hp).2⟩

/-- The inclusion of an open subscheme is a local diffeomorphism on points. -/
example {n : ℕ} {X : Scheme.{u}} (f : X ⟶ Spec (.of K)) [SmoothOfRelativeDimension n f]
    (U : X.Opens) [SmoothOfRelativeDimension n (U.ι ≫ f)] :
    IsLocalDiffeomorph 𝓘(K, Fin n → K) 𝓘(K, Fin n → K) ω
      (map (R := K) (fX := U.ι ≫ f) (fY := f) U.ι rfl) :=
  isLocalDiffeomorph_map_of_etale _ _

/-- The complex points of a smooth group scheme `G` of finite type over `ℂ` are a Hausdorff,
second-countable complex Lie group, of dimension the dimension of `G`. -/
example (G : Over (Spec (.of ℂ))) [GrpObj G] [Smooth G.hom] [QuasiCompact G.hom] :
    T2Space (Points (R := ℂ) G.hom) ∧ SecondCountableTopology (Points (R := ℂ) G.hom) ∧
      ∃ (n : ℕ) (_ : SmoothOfRelativeDimension n G.hom), topologicalKrullDim G.left = n ∧
        LieGroup 𝓘(ℂ, Fin n → ℂ) ω (Points (R := ℂ) G.hom) := by
  obtain ⟨n, hn, hd⟩ := GroupScheme.exists_smoothOfRelativeDimension G
  exact ⟨inferInstance, inferInstance, n, hn, hd, inferInstance⟩

/-- By Cartier's theorem smoothness is automatic for an affine group scheme of finite type over `ℂ`:
its complex points are a complex Lie group. -/
example (G : Over (Spec (.of ℂ))) [GrpObj G] [IsAffine G.left] [LocallyOfFiniteType G.hom] :
    ∃ (n : ℕ) (_ : SmoothOfRelativeDimension n G.hom),
      LieGroup 𝓘(ℂ, Fin n → ℂ) ω (Points (R := ℂ) G.hom) := by
  have := TauCeti.AlgebraicGeometry.smooth_of_grpObj_of_charZero G
  obtain ⟨n, hn, -⟩ := GroupScheme.exists_smoothOfRelativeDimension G
  exact ⟨n, hn, inferInstance⟩

/-- The complex points of an abelian variety, for instance of an elliptic curve, are a compact
Hausdorff complex Lie group of dimension the dimension of the tangent space at zero. -/
example (A : AlgebraicGeometry.AbelianVariety ℂ) :
    CompactSpace (Points (R := ℂ) A.toOver.hom) ∧ T2Space (Points (R := ℂ) A.toOver.hom) ∧
      LieGroup 𝓘(ℂ, Fin (Module.finrank ℂ A.TangentSpace) → ℂ) ω
        (Points (R := ℂ) A.toOver.hom) :=
  ⟨inferInstance, inferInstance, inferInstance⟩

end TauCeti.SchemePointTopology
