/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.Algebra.Cluster.Seed.Laurent.Semifield
import TauCeti.Algebra.Cluster.Seed.Separation
import TauCeti.Algebra.Cluster.Laurent.Specialization
import TauCeti.Algebra.Cluster.YSeed.Separation
import TauCeti.Algebra.Cluster.Seed.Specialization.Semifield.Transport
import TauCeti.Algebra.Cluster.Seed.Normalized
import TauCeti.Algebra.Cluster.ExchangeData.YSeed
import TauCeti.Algebra.Cluster.Seed.UniversalCoefficients.FrozenOrder
import TauCeti.Algebra.Cluster.Seed.UniversalCoefficients.WordSpecialization
import TauCeti.Algebra.Cluster.Seed.Laurent.Common
import TauCeti.Algebra.Cluster.Seed.UpperBound.Invariance
import TauCeti.Algebra.Cluster.Seed.PairExchange.Local
import TauCeti.Algebra.Cluster.Seed.PairExchange.Interacting
import TauCeti.Algebra.Cluster.Seed.Laurent.Basic
import TauCeti.LinearAlgebra.Finsupp.LSum
import TauCeti.Algebra.Cluster.ExchangeMatrix.Divisibility
import TauCeti.Algebra.MonoidAlgebra.Valuation
import TauCeti.Algebra.Cluster.BasedChart.Opposite
import TauCeti.Algebra.Cluster.BasedChart.Laurent
import TauCeti.Algebra.Cluster.BasedChart.Expansion
import TauCeti.Algebra.Cluster.BasedChart.Exchange
import TauCeti.Algebra.Cluster.OneExchange.Independence
import TauCeti.Algebra.Ring.Subsemiring.Pointwise
import TauCeti.RingTheory.Localization.Subalgebra.AdjoinInv
import TauCeti.LinearAlgebra.LinearIndependent.Powers
import TauCeti.Algebra.Group.Finsupp
import TauCeti.Algebra.MonoidAlgebra.Grading
import TauCeti.Algebra.MonoidAlgebra.Supported
import TauCeti.Algebra.MonoidAlgebra.Units
import TauCeti.Algebra.Group.UniqueProds.Submonoid
import TauCeti.Data.ZMod.Quotient.Group
import TauCeti.RingTheory.Localization.Defs
import TauCeti.GroupTheory.MonoidLocalization.Basic
import TauCeti.LinearAlgebra.Matrix.BilinearForm
import TauCeti.Algebra.Group.FreeAbelianCharacter
import TauCeti.RingTheory.AlgebraTower
import TauCeti.Algebra.MonoidAlgebra.Basis
import TauCeti.Algebra.MonoidAlgebra.Basic
import TauCeti.Algebra.Group.Submonoid.Units
import TauCeti.Algebra.Module.LinearMap.End
import TauCeti.RingTheory.GradedAlgebra.Basic
import TauCeti.Algebra.Algebra.Subalgebra.Basic
import TauCeti.Algebra.Group.Submonoid.MulAction
import TauCeti.Algebra.DirectSum.Internal

/-!
# Rank-one examples of normalized Laurent mutation and admissibility

For the zero rank-one exchange matrix, the formal normalized Laurent representative after one
mutation is computed from the normalized exchange relation, and a realization of the universal
tropical coefficient sending the generator to `-1` over `ℚ` gives an inadmissible seed.
-/

public section

namespace TauCeti.Seed

open CoefficientSemifield ExchangeMatrix

/-- Rank-one zero exchange matrix: mutating once at `()` yields
`MonoidAlgebra.of ℤ P (y () + 1)⁻¹ • (MonoidAlgebra.of ℤ P (y ()) • X(())⁻¹ + X(())⁻¹)`, where
`X(())⁻¹` is the Laurent monomial `single (-single () 1) 1` and the sum `y () + 1` is formed in the
coefficient semifield `P`. -/
example (P : Type*) [CoefficientSemifield P] (y : Unit → P) :
    let B : ExchangeMatrix (Function.Embedding.refl Unit) :=
      ⟨0, fun _ ↦ 1, ⟨fun _ ↦ zero_lt_one, fun _ _ ↦ by simp⟩⟩
    B.normalizedLaurent y [()] () =
      MonoidAlgebra.of ℤ P (y () + 1)⁻¹ •
        (MonoidAlgebra.of ℤ P (y ()) •
            AddMonoidAlgebra.single (-Finsupp.single () (1 : ℤ)) (1 : MonoidAlgebra ℤ P) +
          AddMonoidAlgebra.single (-Finsupp.single () (1 : ℤ)) (1 : MonoidAlgebra ℤ P)) := by
  intro B
  have : IsEmpty {x : Unit // x ≠ ()} := ⟨fun ⟨(), h⟩ ↦ h rfl⟩
  have hex := B.normalizedLaurent_append_singleton_mul y [] ()
  simp only [List.nil_append, YSeed.mutationWord_nil, ExchangeMatrix.mutationWord_nil,
    normalizedLaurent_nil] at hex
  have huniv : (Finset.univ : Finset {x : Unit // x ≠ ()}) = ∅ := Finset.univ_eq_empty
  simp only [huniv, Finset.prod_empty] at hex
  have hmul : B.normalizedLaurent y [()] () =
      (B.normalizedLaurent y [()] () * LaurentRing.X ()) *
        AddMonoidAlgebra.single (-Finsupp.single () (1 : ℤ)) (1 : MonoidAlgebra ℤ P) := by
    simpa only [LaurentRing.val_unitX, LaurentRing.val_inv_unitX, Finsupp.single_neg] using
      (Units.mul_inv_cancel_right (B.normalizedLaurent y [()] ()) (LaurentRing.unitX ())).symm
  rw [hmul, hex]
  simp only [Algebra.smul_def, add_mul, mul_add, mul_one]
  simp [AddMonoidAlgebra.single_mul_single]

/-- Realizing the universal tropical coefficient of the zero rank-one exchange matrix by sending
the tropical generator `y ()` to `-1` over `ℚ` gives an inadmissible seed: the ordinary rational
sum `(φ (y ()) : ℚ) + 1` vanishes, so the realized exchange numerator at the zero column vanishes
and the proposed mutated coordinate is zero, failing the unit condition. -/
example :
    let B : ExchangeMatrix (Function.Embedding.refl Unit) :=
      ⟨0, fun _ ↦ 1, ⟨fun _ ↦ zero_lt_one, fun _ _ ↦ by simp⟩⟩
    let φ : Trop Unit →* ℚˣ := Trop.eval fun _ : Unit ↦ (-1 : ℚˣ)
    let y : Unit → Trop Unit := fun _ ↦ Trop.generator ()
    let d := ExchangeData.ofNormalizedBinomials B y
    let s : Seed (CoefficientSystem.ofCoefficientSemifield φ) (Function.Embedding.refl Unit) 1
        (TotalQuotient (LaurentRing ℚ Unit)) :=
      Seed.ofTotalQuotient d (ExchangeData.isNormalized_ofNormalizedBinomials _ _ _)
    ¬ s.Admissible := by
  intro B φ y d s hadm
  rw [admissible_iff_isUnit_algebraMap_add_one_of_state_eq_ofNormalizedBinomials s
    (Seed.ofTotalQuotient_state _ _)] at hadm
  have hu := hadm () (fun _ ↦ rfl)
  have hφy : (φ (y ()) : ℚ) = -1 := by
    simp [φ, y, Trop.eval_generator]
  rw [hφy, neg_add_cancel, map_zero] at hu
  exact zero_ne_one (isUnit_zero_iff.mp hu)

end TauCeti.Seed
