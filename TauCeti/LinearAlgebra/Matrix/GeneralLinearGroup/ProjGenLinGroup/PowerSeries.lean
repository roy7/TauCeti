/-
Copyright (c) 2026 jcguu95. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: jcguu95
-/
module

import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.ProjGenLinGroup.Transvection.Generation
import TauCeti.RingTheory.PowerSeries.Hensel
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Elementary
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.RingTheory.PowerSeries.Basic

/-!
# Projective transvections over formal power series

For a field K, projective transvections generate PGL₂(K⟦X⟧) exactly when every unit
of K is a square and ringChar K ≠ 2.
-/

public section

namespace Matrix.ProjGenLinGroup

/-- Over formal power series over a field, projective transvections generate the full
projective general linear group exactly when every constant unit is square and the field's
characteristic is not two. -/
theorem closure_toPGL_transvection_powerSeries_eq_top_iff (K : Type*) [Field K] :
    Subgroup.closure (Set.range fun t : TransvectionStruct (Fin 2) (PowerSeries K) ↦
      SpecialLinearGroup.toPGL t.toSpecialLinearGroup) = ⊤ ↔
        (∀ a : Kˣ, IsSquare a) ∧ ringChar K ≠ 2 := by
  rw [closure_toPGL_transvection_eq_top_iff_isSquare (PowerSeries K)
    (SpecialLinearGroup.elementary_eq_top_of_finite_maximalSpectrum _ _)]
  rw [TauCeti.forall_isSquare_powerSeries_units_iff]
  constructor
  · rintro ⟨hK, h2⟩
    refine ⟨hK, ?_⟩
    intro hc
    apply h2.ne_zero
    simpa only [hc, Nat.cast_ofNat] using CharP.cast_eq_zero K (ringChar K)
  · rintro ⟨hK, hc⟩
    exact ⟨hK, (Ring.two_ne_zero hc).isUnit⟩


end Matrix.ProjGenLinGroup
