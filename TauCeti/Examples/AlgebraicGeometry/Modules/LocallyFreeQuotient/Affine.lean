/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.Modules.Differentials.LocallyFreeQuotient.Spec
public import Mathlib.Algebra.DualNumber
public import Mathlib.RingTheory.Kaehler.Polynomial
import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.Algebra.Category.Ring.Basic
import TauCeti.RingTheory.LocalRing.Basic
import Mathlib.Basic.NNReal.Defs
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.Locus.OfDim
import TauCeti.AlgebraicGeometry.Modules.Differentials.Stalk
import TauCeti.AlgebraicGeometry.Modules.Differentials.Restriction
import TauCeti.AlgebraicGeometry.Modules.Differentials.Spec
import TauCeti.AlgebraicGeometry.VectorBundle.Affine.Basic
import TauCeti.AlgebraicGeometry.Modules.Tilde.Dual
import TauCeti.AlgebraicGeometry.VectorBundle.OpenCover
import TauCeti.Algebra.Category.ModuleCat.Differentials.Presheaf
import TauCeti.Algebra.Category.ModuleCat.FiniteProjective.Dualizable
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
import TauCeti.AlgebraicGeometry.VectorBundle.Dual.Basic
import TauCeti.AlgebraicGeometry.LineBundle.Endomorphisms
import TauCeti.CategoryTheory.Core
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Invertible.TensorProduct.Closure
import TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Associator
import TauCeti.AlgebraicGeometry.Modules.Tilde.Monoidal
import TauCeti.Algebra.Category.ModuleCat.Colimits
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.StandardSmooth
import TauCeti.AlgebraicGeometry.Scheme.LocalDimension
import TauCeti.RingTheory.AlgebraicIndependent.TranscendenceBasis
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
import TauCeti.RingTheory.Kaehler.FormallyEtale
import TauCeti.RingTheory.Kaehler.Polynomial
import TauCeti.LinearAlgebra.FreeModule.Filtration
import TauCeti.LinearAlgebra.DirectSum.Filtration
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.FieldTheory.IntermediateField.FieldRange
import TauCeti.FieldTheory.SeparableDegree
import TauCeti.AlgebraicGeometry.Morphisms.FiniteType.Basic
import TauCeti.Topology.JacobsonSpace
import TauCeti.AlgebraicGeometry.Morphisms.FinitePresentation
import TauCeti.AlgebraicGeometry.Scheme.GenericPoint.Basic
import TauCeti.AlgebraicGeometry.Scheme.KrullDimension
import TauCeti.RingTheory.KrullDimension.Equidimensional
import TauCeti.RingTheory.Ideal.MinimalPrime.TensorProduct
import TauCeti.RingTheory.Ideal.GoingDown
import TauCeti.RingTheory.TensorProduct.IsDomain
import TauCeti.AlgebraicGeometry.IdealSheaf.VanishingIdeal
import TauCeti.Topology.NoetherianSpace.ClosedPoints
import TauCeti.AlgebraicGeometry.Modules.AffineGlobalSections
import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Colimits
import TauCeti.AlgebraicGeometry.Modules.Tilde.Basic
import TauCeti.AlgebraicGeometry.Modules.FinitePresentation.Instances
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
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Biprod
import TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Monoidal
import TauCeti.Algebra.Category.ModuleCat.Sheaf.FinitePresentation
import TauCeti.CategoryTheory.Monoidal.Closed.Preadditive
import TauCeti.CategoryTheory.Monoidal.Functor.Restriction
import TauCeti.CategoryTheory.Retract.Whiskering
import TauCeti.CategoryTheory.Shift.CommShift.Basic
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
import TauCeti.CategoryTheory.Comma.Over
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.Algebra.Category.ModuleCat.Presheaf.IsMonoidalW
import TauCeti.CategoryTheory.MorphismProperty.Colimits
import TauCeti.RingTheory.LocalRing.MaximalIdeal.Square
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
import TauCeti.Algebra.Module.Projective.Schanuel
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.RingTheory.Ideal.MinimalPrime.Localization
import TauCeti.RingTheory.KrullDimension.Regular
import TauCeti.Order.KrullDimension
import TauCeti.Topology.LocallyConstant.Fiber
import TauCeti.Topology.LocallyConstant.Basic
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Span.Basic
import TauCeti.Algebra.Ring.Units
import TauCeti.Algebra.Module.Submodule.Map

/-!
# Checks for locally free quotients of the differentials of affine schemes

* For the affine plane `𝔸²_k = Spec k[x, y]` and `d = 1`, the two coordinate quotients
  `dx ↦ 1, dy ↦ 0` and `dx ↦ 0, dy ↦ 1` of `Ω_{𝔸²/k} = 𝒪 dx ⊕ 𝒪 dy` onto `𝒪` both witness the
  predicate, and they have the different kernels `𝒪 dy` and `𝒪 dx`: no morphism of sheaves carries
  the first quotient to the second. Here the smooth locus of dimension `1` is empty, and the
  uniqueness of locally free quotients of rank `d`, which assumes that the smooth locus of
  dimension `d` is dense, fails.
* For the dual numbers `X = Spec k[ε]/(ε²)` over a field `k` of characteristic `2`, `Ω_{X/k}` is
  free on `dε`: `a + bε ↦ b` is a derivation, so `dε ↦ 1` is a locally free quotient of rank `1`.
  The predicate records neither the dimension (`X` is zero-dimensional) nor reducedness.
-/

public section

open AlgebraicGeometry CategoryTheory TauCeti.AlgebraicGeometry KaehlerDifferential

namespace TauCeti.LocallyFreeQuotientAffineExample

universe u

noncomputable section

variable (k : Type u) [Field k]

/-- The coordinate ring `k[x, y]` of the affine plane. -/
abbrev planeRing : CommRingCat.{u} := .of (MvPolynomial (Fin 2) k)

/-- The quotient `Ω[k[x, y]⁄k] → k[x, y]` sending `d xⱼ` to `1` if `j = i` and to `0` otherwise:
the `i`-th coordinate in the basis `dx, dy`. -/
def coordinateQuotient (i : Fin 2) : Ω[planeRing k⁄k] →ₗ[planeRing k] (Fin 1 → planeRing k) :=
  LinearMap.pi fun _ ↦ (mvPolynomialBasis k (Fin 2)).coord i

/-- The coordinate quotients are surjective. -/
theorem coordinateQuotient_surjective (i : Fin 2) :
    Function.Surjective (coordinateQuotient k i) := fun v ↦
  ⟨v 0 • mvPolynomialBasis k (Fin 2) i, funext fun j ↦ by
    simp [coordinateQuotient, Subsingleton.elim j 0]⟩

-- **Check.** Each coordinate quotient witnesses the predicate for `𝔸²_k` and `d = 1`.
example (i : Fin 2) : HasLocallyFreeQuotientOfDifferentials k (Spec (planeRing k)) 1 :=
  hasLocallyFreeQuotientOfDifferentials_Spec_of_surjective k _ _
    (coordinateQuotient_surjective k i)

/-- `dy` lies in the kernel of the first coordinate quotient. -/
theorem dy_mem_ker_coordinateQuotient_zero :
    mvPolynomialBasis k (Fin 2) 1 ∈ LinearMap.ker (coordinateQuotient k 0) := by
  rw [LinearMap.mem_ker]
  funext j
  simp [coordinateQuotient]

/-- `dy` does not lie in the kernel of the second coordinate quotient. -/
theorem dy_notMem_ker_coordinateQuotient_one :
    mvPolynomialBasis k (Fin 2) 1 ∉ LinearMap.ker (coordinateQuotient k 1) := fun h ↦ by
  simpa [coordinateQuotient] using congrFun (LinearMap.mem_ker.mp h) 0

-- **Check.** The two coordinate quotients have different kernels.
example : LinearMap.ker (coordinateQuotient k 0) ≠ LinearMap.ker (coordinateQuotient k 1) :=
  fun h ↦ dy_notMem_ker_coordinateQuotient_one k (h ▸ dy_mem_ker_coordinateQuotient_zero k)

-- **Check.** No morphism of sheaves carries the first coordinate quotient to the second.
example : ¬ ∃ φ, differentialsSpecToTilde k _ (coordinateQuotient k 0) ≫ φ =
    differentialsSpecToTilde k _ (coordinateQuotient k 1) := by
  rintro ⟨φ, hφ⟩
  exact dy_notMem_ker_coordinateQuotient_one k
    (ker_le_ker_of_differentialsSpecToTilde_comp_eq k _ _ _ φ hφ
      (dy_mem_ker_coordinateQuotient_zero k))

/-- The ring `k[ε]/(ε²)` of dual numbers. -/
abbrev dualNumberRing : CommRingCat.{u} := .of (DualNumber k)

/-- In characteristic `2`, `a + bε ↦ b` is a `k`-derivation of `k[ε]/(ε²)`: the Leibniz rule
holds up to the term `2bb'ε`. -/
def dualNumberDerivation (h2 : (2 : k) = 0) : Derivation k (DualNumber k) (DualNumber k) where
  toFun x := TrivSqZeroExt.inl x.snd
  map_add' x y := by simp
  map_smul' c x := by ext <;> simp
  map_one_eq_zero' := by simp
  leibniz' x y := by
    ext
    · simp [mul_comm]
    · simp only [TrivSqZeroExt.snd_mul, TrivSqZeroExt.snd_inl, TrivSqZeroExt.fst_inl,
        smul_eq_mul, MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op, TrivSqZeroExt.snd_add,
        LinearMap.coe_mk, AddHom.coe_mk]
      linear_combination (-(x.snd * y.snd)) * h2

/-- The derivation `a + bε ↦ b`. -/
@[simp]
lemma dualNumberDerivation_apply (h2 : (2 : k) = 0) (x : DualNumber k) :
    dualNumberDerivation k h2 x = TrivSqZeroExt.inl x.snd :=
  (rfl)

/-- In characteristic `2`, the quotient `Ω[k[ε]/(ε²)⁄k] → k[ε]/(ε²)` induced by `a + bε ↦ b`,
sending `dε` to `1`. -/
def dualNumberQuotient (h2 : (2 : k) = 0) :
    Ω[dualNumberRing k⁄k] →ₗ[dualNumberRing k] (Fin 1 → dualNumberRing k) :=
  LinearMap.pi fun _ ↦ (dualNumberDerivation k h2).liftKaehlerDifferential

/-- The quotient induced by `a + bε ↦ b` is surjective. -/
theorem dualNumberQuotient_surjective (h2 : (2 : k) = 0) :
    Function.Surjective (dualNumberQuotient k h2) := fun v ↦
  ⟨v 0 • D k (DualNumber k) DualNumber.eps, funext fun j ↦ by
    simp [dualNumberQuotient, Subsingleton.elim j 0]⟩

-- **Check.** Over a field of characteristic `2`, `Ω_{X/k}` for `X = Spec k[ε]/(ε²)` has a locally
-- free quotient of rank `1`.
example (h2 : (2 : k) = 0) :
    HasLocallyFreeQuotientOfDifferentials k (Spec (dualNumberRing k)) 1 :=
  hasLocallyFreeQuotientOfDifferentials_Spec_of_surjective k _ _
    (dualNumberQuotient_surjective k h2)

end

end TauCeti.LocallyFreeQuotientAffineExample
