/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.AbelianVariety.Selmer.Basic
import TauCeti.AlgebraicGeometry.AbelianVariety.Dimension.Zero
import TauCeti.AlgebraicGeometry.AbelianVariety.Isogeny.Ample
import TauCeti.RepresentationTheory.Homological.ContCohomology.TateShafarevich
import TauCeti.AlgebraicGeometry.AbelianVariety.Isogeny.Etale
import TauCeti.AlgebraicGeometry.AbelianVariety.Isogeny.QuasiInverse
import TauCeti.AlgebraicGeometry.GroupScheme.Rank
import TauCeti.AlgebraicGeometry.GroupScheme.KilledByRank
import TauCeti.AlgebraicGeometry.AbelianVariety.FaithfullyFlat
import TauCeti.AlgebraicGeometry.GroupScheme.FaithfullyFlat
import TauCeti.AlgebraicGeometry.GroupScheme.Kernel.Basic
import TauCeti.AlgebraicGeometry.AbelianVariety.Hom.Iso
import TauCeti.AlgebraicGeometry.Geometrically.Integral.Over
import TauCeti.AlgebraicGeometry.Morphisms.Proper.Over
import TauCeti.CategoryTheory.Monoidal.Cartesian.Pi
import TauCeti.CategoryTheory.Monoidal.Cartesian.Over.MonHom
import TauCeti.Algebra.Module.ZMod.SMulCommClass
import TauCeti.AlgebraicGeometry.GroupScheme.Isogeny.BaseChange
import TauCeti.AlgebraicGeometry.Morphisms.OverTensorUnit
import TauCeti.RepresentationTheory.Homological.ContCohomology.LongExact
import TauCeti.Algebra.Module.ZMod.Extend
import TauCeti.Algebra.Exact.Hom
import TauCeti.RepresentationTheory.Homological.ContCohomology.CompactDiscrete
import TauCeti.Topology.CompactOpen
import TauCeti.RepresentationTheory.Continuous.TopRep.EqToHom
import TauCeti.Topology.Algebra.GroupAction.Discrete
import TauCeti.AlgebraicGeometry.Geometrically.Reduced
import TauCeti.AlgebraicGeometry.GroupAction.LocallyClosed
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.RelativeDimension
import TauCeti.AlgebraicGeometry.Scheme.FunctionField
import TauCeti.RingTheory.Smooth.KrullDimension
import TauCeti.RingTheory.Jacobson.FiniteType
import TauCeti.AlgebraicGeometry.Scheme.DiscreteValuationStalk
import TauCeti.FieldTheory.IntermediateField.Algebraic
import TauCeti.FieldTheory.IntermediateField.Lift
import TauCeti.AlgebraicGeometry.Morphisms.Smooth.StandardSmooth
import TauCeti.AlgebraicGeometry.Geometrically.Integral
import TauCeti.AlgebraicGeometry.RationalPoint.Basic
import TauCeti.RingTheory.AlgebraicIndependent.TranscendenceBasis
import TauCeti.FieldTheory.Galois.FixedField
import TauCeti.FieldTheory.KrullTopology
import TauCeti.Topology.Algebra.Group.Basic
import TauCeti.Topology.Algebra.Group.Neighborhood
import TauCeti.GroupTheory.GroupAction.Effective
import TauCeti.CategoryTheory.Monoidal.Cartesian.Basic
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
import TauCeti.AlgebraicGeometry.Geometrically.Irreducible
import TauCeti.AlgebraicGeometry.Scheme.GenericPoint.Basic
import TauCeti.AlgebraicGeometry.Scheme.KrullDimension
import TauCeti.RingTheory.KrullDimension.Equidimensional
import TauCeti.RingTheory.Ideal.MinimalPrime.TensorProduct
import TauCeti.RingTheory.Ideal.GoingDown
import TauCeti.RingTheory.TensorProduct.IsDomain
import TauCeti.AlgebraicGeometry.IdealSheaf.VanishingIdeal
import TauCeti.Topology.NoetherianSpace.ClosedPoints
import TauCeti.AlgebraicGeometry.ResidueDegree
import TauCeti.AlgebraicGeometry.Morphisms.Affine.BaseChange
import TauCeti.Algebra.Category.ModuleCat.AB
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.ObjectProperty.FiniteProducts
import TauCeti.Algebra.Homology.ShortComplex.PreservesHomology
import TauCeti.CategoryTheory.Limits.Shapes.Pullback.Kernel
import TauCeti.CategoryTheory.Comma.Over
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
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
import TauCeti.Algebra.Module.SpanRank
import TauCeti.Algebra.Module.Projective.Schanuel
import TauCeti.Algebra.AlgebraicGroup.KilledByRank
import TauCeti.Algebra.HopfAlgebra.TensorShear
import TauCeti.Algebra.Group.Hom.Instances
import TauCeti.RingTheory.Ideal.MinimalPrime.Localization
import TauCeti.RingTheory.KrullDimension.Regular
import TauCeti.Order.KrullDimension
import TauCeti.Algebra.AlgebraicGroup.BaseChange.Basic
import TauCeti.Topology.Algebra.MulAction.Discrete
import TauCeti.Topology.Algebra.Module.Quotient
import TauCeti.Topology.Algebra.GroupAction.Quotient
import TauCeti.GroupTheory.QuotientGroup.Basic
import TauCeti.Algebra.BigOperators.Group.List
import TauCeti.Algebra.Group.Subgroup.Pointwise
import TauCeti.GroupTheory.GroupAction.ConjAct
import TauCeti.Algebra.Group.Subgroup.Ker
import TauCeti.Topology.Algebra.Group.Units
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.Topology.Discrete
import TauCeti.Data.Setoid.Basic
import TauCeti.Algebra.BigOperators.Finprod
import TauCeti.Algebra.Group.Hom.Lift
import TauCeti.Algebra.Group.Prod
import TauCeti.LinearAlgebra.Span.Basic
import TauCeti.Algebra.Ring.Units
import TauCeti.Algebra.Module.Submodule.Map
import TauCeti.Algebra.Group.Subgroup.ZPowers
import TauCeti.GroupTheory.OrderOfElement.Basic
import TauCeti.Data.Nat.Factorization.MulDvd
import TauCeti.LinearAlgebra.Quotient.Basic

/-!
# Examples: Selmer groups of abelian varieties

Small cases of the Kummer map and the Selmer group of a homomorphism of abelian varieties.

* The kernel of `[1]` is zero, and the kernel of `[0]` consists of all points.
* For `φ = 𝟙 A`, the quotient `A(L) / φ(A(L))` and the Selmer group are zero.
* `[0]` on an abelian variety of positive dimension is not an isogeny.
* For `φ = [n]` with `n ≠ 0` over a number field, every class of `Sha(A)[n]` comes from the Selmer
  group; the `n`-torsion of the whole group `H¹(K, A)` does not occur in the descent sequence.
* The classical Tate–Shafarevich group of the trivial abelian variety is zero.
-/

public section

open CategoryTheory AlgebraicGeometry
open scoped CategoryTheory.MonObj
open TauCeti TauCeti.ContCohomology TauCeti.GlobalNumberFields
open TauCeti.AlgebraicGeometry TauCeti.AlgebraicGeometry.AbelianVariety

universe u

namespace TauCeti.Examples.AbelianVarietySelmer

variable {K : Type u} [Field K] (A : AbelianVariety K) (L : Type u) [Field L] [Algebra K L]

/-- `[1]` has zero kernel. -/
example : Subsingleton (KerCoeff L (mulBy A 1)) :=
  ⟨fun P Q ↦ Subtype.ext <| by
    have h (R : KerCoeff L (mulBy A 1)) : (R : A.PointCoeff L) = 0 := by
      have hR : pointCoeffMap L (mulBy A 1) (R : A.PointCoeff L) = 0 := R.property
      rwa [pointCoeffMap_mulBy, one_zsmul] at hR
    rw [h P, h Q]⟩

/-- The kernel of `[0]` consists of all points. -/
example (P : A.PointCoeff L) :
    P ∈ (pointCoeffMap L (mulBy A 0) : A.PointCoeff L →+ A.PointCoeff L).ker := by
  rw [AddMonoidHom.mem_ker, AddMonoidHom.coe_ofClass, pointCoeffMap_mulBy, zero_zsmul]

/-- `[0]` on an abelian variety of positive dimension is not an isogeny. -/
example (hA : A.dim ≠ 0) : ¬ IsIsogeny (mulBy A 0) :=
  fun h ↦ hA ((isIsogeny_mulBy_zero_iff A).1 h)

/-- For `φ = 𝟙 A` the Kummer quotient is zero. -/
example : Subsingleton (A.Points L ⧸ (Points.mapHom L (𝟙 A)).range) := by
  rw [QuotientAddGroup.subsingleton_iff, Points.mapHom_id]
  exact AddMonoidHom.range_eq_top.2 Function.surjective_id

/-- For `φ = 𝟙 A` the Selmer group is zero. -/
example {I : Type*} {F : I → Type u} [∀ i, Field (F i)] [∀ i, Algebra K (F i)]
    [∀ i, Algebra L (F i)] [∀ i, IsScalarTower K L (F i)]
    (τ : ∀ i, SeparableClosure L →ₐ[L] SeparableClosure (F i)) (x : selmerGroup (𝟙 A) τ) :
    x = 0 := by
  have h (P : KerCoeff L (𝟙 A)) : 1 • P = 0 := by
    have hP : pointCoeffMap L (𝟙 A) (P : A.PointCoeff L) = 0 := P.property
    rw [one_smul]
    exact Subtype.ext ((DFunLike.congr_fun pointCoeffMap_id (P : A.PointCoeff L)).symm.trans hP)
  refine Subtype.ext ((one_smul ℕ _).symm.trans (nsmul_H1_eq_zero h x.val))

section NumberField

variable [NumberField K]

/-- The descent sequence of `[n]` ends in the `n`-torsion of the classical Tate–Shafarevich
group. -/
example {n : ℤ} (hn : n ≠ 0) {x : A.classicalSha}
    (hx : x ∈ AddSubgroup.torsionBy A.classicalSha n) :
    ∃ y ∈ numberFieldSelmerGroup (mulBy A n),
      explicitCoeff1 _ _ (pointCoeffMap K (mulBy A n)).kerSubtype
        continuous_of_discreteTopology y = (x : H1 (AbsoluteGaloisGroup K) (A.PointCoeff K)) := by
  have := (isIsogeny_mulBy A hn).etale_of_charZero
  obtain ⟨y, hy⟩ := numberFieldSelmerShaMap_surjective (mulBy A n)
    ⟨x, (ker_classicalShaMap_mulBy (A := A) n).ge hx⟩
  exact ⟨y, y.property, by rw [← coe_numberFieldSelmerShaMap, hy]⟩

/-- The trivial abelian variety has no nonzero locally trivial classes. -/
example (x : (trivial K).classicalSha) : x = 0 :=
  Subsingleton.elim _ _

end NumberField

end TauCeti.Examples.AbelianVarietySelmer
