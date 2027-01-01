/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.NashBlowup.Normalized
public import Mathlib.AlgebraicGeometry.Morphisms.Etale
import TauCeti.AlgebraicGeometry.NashBlowup.Setting
import TauCeti.AlgebraicGeometry.Normalization.GenericPoints
import TauCeti.AlgebraicGeometry.Normalization.Nagata
import TauCeti.Topology.NoetherianSpace.Decomposition
import TauCeti.AlgebraicGeometry.Grassmannian.Relative.Functor
import TauCeti.RingTheory.Grassmannian.ClosedCondition
import TauCeti.AlgebraicGeometry.Grassmannian.Relative.IdealLocus.BaseChange
import TauCeti.AlgebraicGeometry.IdealSheaf.Gluing
import TauCeti.AlgebraicGeometry.IdealSheaf.Restriction
import TauCeti.AlgebraicGeometry.Grassmannian.Relative.Properties
import TauCeti.RingTheory.Grassmannian.Comap
import TauCeti.AlgebraicGeometry.Modules.Differentials.Rank
import TauCeti.AlgebraicGeometry.Modules.Differentials.Stalk
import TauCeti.AlgebraicGeometry.Modules.Differentials.Pullback
import TauCeti.AlgebraicGeometry.Normalization.Normal
import TauCeti.AlgebraicGeometry.IdealSheaf.Pullback
import TauCeti.AlgebraicGeometry.IdealSheaf.Image.Basic
import TauCeti.AlgebraicGeometry.Modules.Differentials.Spec
import TauCeti.AlgebraicGeometry.VectorBundle.Stalk
import TauCeti.AlgebraicGeometry.VectorBundle.Affine.Basic
import TauCeti.AlgebraicGeometry.Modules.Tilde.Dual
import TauCeti.AlgebraicGeometry.VectorBundle.OpenCover
import TauCeti.AlgebraicGeometry.Normalization.Finite
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Ideal.Kernel
import TauCeti.Algebra.Category.ModuleCat.Differentials.Presheaf
import TauCeti.Algebra.Category.ModuleCat.FiniteProjective.Dualizable
import TauCeti.Algebra.HopfAlgebra.BaseChange
import TauCeti.Topology.Sheaves.Homeomorph
import TauCeti.AlgebraicGeometry.Grassmannian.Smooth
import TauCeti.AlgebraicGeometry.Grassmannian.Proper
import TauCeti.RingTheory.Grassmannian.ValuationRing
import TauCeti.RingTheory.Grassmannian.Chart.Locus
import TauCeti.RingTheory.Grassmannian.Localization
import TauCeti.CategoryTheory.Comma.Over.Aut
import TauCeti.AlgebraicGeometry.IdealSheaf.PointIdeals
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.PureRelativeDimension
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.SourceDescent
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.RelativeDimension
import TauCeti.AlgebraicGeometry.Scheme.FunctionField
import TauCeti.AlgebraicGeometry.Morphisms.Syntomic.PureRelativeDimension
import TauCeti.AlgebraicGeometry.Morphisms.Syntomic.Smooth
import TauCeti.RingTheory.Syntomic.Localization
import TauCeti.RingTheory.Syntomic.Composition
import TauCeti.RingTheory.Syntomic.Smooth
import TauCeti.RingTheory.Smooth.KrullDimension
import TauCeti.RingTheory.Jacobson.FiniteType
import TauCeti.AlgebraicGeometry.Morphisms.StandardSyntomic
import TauCeti.AlgebraicGeometry.Scheme.DiscreteValuationStalk
import TauCeti.RingTheory.Derivation.Localization
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Submodule
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Submodule
import TauCeti.AlgebraicGeometry.VectorBundle.Dual.Basic
import TauCeti.AlgebraicGeometry.LineBundle.Endomorphisms
import TauCeti.CategoryTheory.Core
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Invertible.TensorProduct.Closure
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Associator
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.FiniteType
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Images
import TauCeti.AlgebraicGeometry.Modules.Restriction.FiniteType
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Pushforward.QuasiSeparated
import TauCeti.RingTheory.DiscreteValuationRing.FractionRing
import TauCeti.RingTheory.FittingIdeal.Content
import TauCeti.AlgebraicGeometry.Scheme.AffinePoints
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.StandardSmooth
import TauCeti.AlgebraicGeometry.Scheme.IntegrallyClosed
import TauCeti.RingTheory.DiscreteValuationRing.IntegrallyClosed
import TauCeti.AlgebraicGeometry.Scheme.LocalDimension
import TauCeti.AlgebraicGeometry.SchemeTheoreticImage.Basic
import TauCeti.RingTheory.AlgebraicIndependent.TranscendenceBasis
import TauCeti.AlgebraicGeometry.Pullback.SpecMap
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
import TauCeti.Algebra.Category.ModuleCat.CartanMap.Basic
import TauCeti.CategoryTheory.GrothendieckGroup.ProjectiveResolution
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Sum
import TauCeti.Algebra.Category.FGModuleCat.Zero
import TauCeti.Algebra.Homology.ShortComplex.Opposite
import TauCeti.CategoryTheory.Preadditive.Mono
import TauCeti.CategoryTheory.Abelian.Projective.Dimension.Basic
import TauCeti.CategoryTheory.Preadditive.Projective.Basic
import TauCeti.RingTheory.FittingIdeal.BaseChange
import TauCeti.RingTheory.FittingIdeal.Generators
import TauCeti.RingTheory.Kaehler.FormallyEtale
import TauCeti.RingTheory.Kaehler.Polynomial
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.FieldTheory.IntermediateField.FieldRange
import TauCeti.FieldTheory.SeparableDegree
import TauCeti.AlgebraicGeometry.Morphisms.UniversallyInjective.Basic
import TauCeti.AlgebraicGeometry.Morphisms.FiniteType.Basic
import TauCeti.Topology.JacobsonSpace
import TauCeti.AlgebraicGeometry.Cover.Open
import TauCeti.AlgebraicGeometry.Morphisms.FinitePresentation
import TauCeti.LinearAlgebra.Basis.Flag
import TauCeti.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import TauCeti.LinearAlgebra.SymmetricAlgebra.FiniteType
import TauCeti.AlgebraicGeometry.Scheme.KrullDimension
import TauCeti.RingTheory.KrullDimension.Equidimensional
import TauCeti.RingTheory.Ideal.MinimalPrime.TensorProduct
import TauCeti.RingTheory.Ideal.GoingDown
import TauCeti.RingTheory.TensorProduct.IsDomain
import TauCeti.AlgebraicGeometry.IdealSheaf.BaseChange
import TauCeti.AlgebraicGeometry.IdealSheaf.Comap
import TauCeti.AlgebraicGeometry.IdealSheaf.Locality
import TauCeti.AlgebraicGeometry.IdealSheaf.OfIdealTop
import TauCeti.AlgebraicGeometry.IdealSheaf.Section
import TauCeti.AlgebraicGeometry.IdealSheaf.Product.Finite
import TauCeti.AlgebraicGeometry.IdealSheaf.Product
import TauCeti.AlgebraicGeometry.IdealSheaf.VanishingIdeal
import TauCeti.Topology.NoetherianSpace.ClosedPoints
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Rank
import TauCeti.RingTheory.Flat.Rank.Basic
import TauCeti.RingTheory.RingHom.FiniteLocallyFree
import TauCeti.AlgebraicGeometry.ResidueDegree
import TauCeti.AlgebraicGeometry.Modules.FinitePresentation.Basic
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Presentation
import TauCeti.AlgebraicGeometry.Modules.FiniteType
import TauCeti.AlgebraicGeometry.Morphisms.Finite.Basic
import TauCeti.AlgebraicGeometry.Morphisms.Finite.TargetLocal
import TauCeti.AlgebraicGeometry.Morphisms.Flat.Basic
import TauCeti.CategoryTheory.MorphismProperty.Composition
import TauCeti.CategoryTheory.Endomorphism.Power.Basic
import TauCeti.RingTheory.Flat.Localization
import TauCeti.RingTheory.Artinian.Finrank
import TauCeti.RingTheory.IsTensorProduct.Pushout
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Colimits
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Cokernels
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Kernels
import TauCeti.AlgebraicGeometry.Modules.Biprod
import TauCeti.Algebra.Category.ModuleCat.Sheaf.LocalDuality
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.FinitePresentationDescent
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.FiniteLocallyFree
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FiniteLocallyFree
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Restriction.Closed
import TauCeti.CategoryTheory.Monoidal.Rigid.Preadditive
import TauCeti.AlgebraicGeometry.Modules.InternalHom.GlobalSections
import TauCeti.Algebra.Category.ModuleCat.Monoidal.Free
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Pushforward
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Hom
import TauCeti.Algebra.Category.ModuleCat.Sheaf.LocalIsomorphism
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Flat
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Projective
import TauCeti.Algebra.Category.ModuleCat.Presheaf.Flat
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FiniteType
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Biprod
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Monoidal
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FinitePresentation
import TauCeti.CategoryTheory.Monoidal.Closed.Preadditive
import TauCeti.CategoryTheory.Monoidal.Functor.Restriction
import TauCeti.CategoryTheory.Retract.Whiskering
import TauCeti.CategoryTheory.Shift.CommShift.Basic
import TauCeti.Topology.Category.TopCat.Opens
import TauCeti.Algebra.Category.ModuleCat.Presheaf.TensorProduct.Stalk.Equiv
import TauCeti.Topology.Sheaves.Stalks
import TauCeti.CategoryTheory.Limits.ConcreteCategory.ZeroObjects
import TauCeti.CategoryTheory.Sites.CoverLifting
import TauCeti.CategoryTheory.Monoidal.Rigid.Functor
import TauCeti.CategoryTheory.Monoidal.Closed.Basic
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Restriction
import TauCeti.AlgebraicGeometry.Modules.Restriction.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.ExtensionByZero
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.LinearAlgebra.Matrix.BaseChange
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Adjunction.Mates
import TauCeti.AlgebraicGeometry.Modules.Pushforward.Basic
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Exactness
import TauCeti.CategoryTheory.Sites.Limits
import TauCeti.CategoryTheory.Sites.Whiskering
import TauCeti.CategoryTheory.Sites.GlobalSections
import TauCeti.CategoryTheory.Sites.ConstantSheaf
import TauCeti.CategoryTheory.Limits.Final
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.CategoryTheory.Sites.ExactImageSieve
import TauCeti.Algebra.Homology.ShortComplex.FunctorCategory
import TauCeti.AlgebraicGeometry.AffineScheme.Basic
import TauCeti.CategoryTheory.Comma.Over
import TauCeti.AlgebraicGeometry.Morphisms.OpenImmersion
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.Algebra.Category.ModuleCat.Presheaf.IsMonoidalW
import TauCeti.CategoryTheory.MorphismProperty.Colimits
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Square
import TauCeti.LinearAlgebra.TensorProduct.Invariant
import TauCeti.LinearAlgebra.SymmetricAlgebra.Functoriality
import TauCeti.Algebra.WordFiltration.Basic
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
import TauCeti.Topology.Closure
import TauCeti.Algebra.Module.SpanRank
import TauCeti.LinearAlgebra.SymmetricAlgebra.Basic
import TauCeti.Algebra.Module.Projective.Schanuel
import TauCeti.LinearAlgebra.TensorProduct.Kernel
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.RingTheory.Ideal.MinimalPrime.Localization
import TauCeti.RingTheory.Length
import TauCeti.RingTheory.KrullDimension.Regular
import TauCeti.Order.KrullDimension
import TauCeti.RingTheory.TensorProduct.Quotient
import TauCeti.RingTheory.TensorProduct.MvPolynomial
import TauCeti.Topology.LocallyConstant.Fiber
import TauCeti.LinearAlgebra.Dual.Basic
import TauCeti.Topology.LocallyConstant.Basic
import TauCeti.Algebra.Module.LocalizedModule.Submodule
import TauCeti.LinearAlgebra.Basis.Basic
import TauCeti.LinearAlgebra.Submodule.Quotient
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.Algebra.Coalgebra.BaseChange
import TauCeti.LinearAlgebra.TensorProduct.Tower
import TauCeti.Algebra.Algebra.Operations
import TauCeti.LinearAlgebra.Span.Basic
import TauCeti.RingTheory.Ideal.Maps
import TauCeti.LinearAlgebra.Determinant.Basic
import TauCeti.LinearAlgebra.BilinearForm.Basic
import TauCeti.LinearAlgebra.QuadraticForm.Basic
import TauCeti.LinearAlgebra.Multilinear.Span
import TauCeti.Algebra.Ring.Units
import TauCeti.Algebra.Module.Submodule.Pointwise
import TauCeti.Algebra.Module.Submodule.Map

/-!
# Checks for the normalized Nash blowup

* The normalized Nash blowup is normal, its normalization map is finite and surjective, and its map
  to `X` is proper, for every scheme `X` locally of finite type over a field and every `d`. No other
  hypothesis on `X` is needed.
* If the Nash blowup is reduced, the normalization map is a modification.
* The normalization map is an isomorphism exactly over the normal locus of the Nash blowup.
* The normalized Nash blowup of `Spec k` in dimension `0` is `Spec k`.
* The normalized Nash blowup of `Spec k` in dimension `1` is empty.
-/

public section

open AlgebraicGeometry CategoryTheory TauCeti.AlgebraicGeometry

universe u

namespace TauCeti.NormalizedNashBlowupExample

variable (k : Type u) [Field k]

section General

variable (X : Scheme.{u}) [X.Over (Spec (.of k))] [LocallyOfFiniteType (X ↘ Spec (.of k))] (d : ℕ)

-- **Check.** The normalized Nash blowup is normal.
example : IsNormalScheme (normalizedNashBlowup k X d) :=
  inferInstance

-- **Check.** The normalization map is finite and surjective.
example : IsFinite (normalizedNashBlowupToNashBlowup k X d) ∧
    Surjective (normalizedNashBlowupToNashBlowup k X d) :=
  ⟨inferInstance, inferInstance⟩

-- **Check.** The map from the normalized Nash blowup to `X` is proper.
example : IsProper (normalizedNashBlowupHom k X d) :=
  inferInstance

-- **Check.** If the Nash blowup is reduced, the normalization map is a modification.
example [IsReduced (nashBlowup k X d)] : IsModification (normalizedNashBlowupToNashBlowup k X d) :=
  inferInstance

-- **Check.** The normalization map is an isomorphism exactly over the normal locus.
example {x : nashBlowup k X d} :
    x ∈ (normalizedNashBlowupToNashBlowup k X d).isoLocus ↔
      IsDomain ((nashBlowup k X d).presheaf.stalk x) ∧
        IsIntegrallyClosed ((nashBlowup k X d).presheaf.stalk x) :=
  (nashBlowup k X d).mem_isoLocus_fromNormalization_fromGenericPointScheme_iff

end General

/-- `Spec k` as a scheme over itself. -/
noncomputable local instance overSelf : (Spec (.of k)).Over (Spec (.of k)) := ⟨𝟙 _⟩

/-- `Spec k` is étale over itself. -/
local instance etale_overSelf : Etale (Spec (.of k) ↘ Spec (.of k)) :=
  inferInstanceAs (Etale (𝟙 (Spec (.of k))))

-- **Check.** The normalized Nash blowup of `Spec k` in dimension `0` is `Spec k`.
example : IsIso (normalizedNashBlowupHom k (Spec (.of k)) 0) :=
  inferInstance

-- **Check.** The normalized Nash blowup of `Spec k` in dimension `1` is empty.
example : IsEmpty (normalizedNashBlowup k (Spec (.of k)) 1) :=
  isEmpty_normalizedNashBlowup k _ 1 one_ne_zero

end TauCeti.NormalizedNashBlowupExample
