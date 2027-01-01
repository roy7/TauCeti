/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

import TauCeti.RingTheory.Huber.DualNumber
import TauCeti.RingTheory.Huber.Padic.Field
public import Mathlib.Topology.Instances.TrivSqZeroExt
public import TauCeti.RingTheory.Huber.Uniform
public import Mathlib.Algebra.DualNumber
public import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.Combinatorics.Matroid.Init
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Nonuniformity of the dual numbers over the p-adic field

`not_isUniform_dualNumber` shows that the dual numbers over `ℚ_[p]` are not uniform:
the nonzero square-zero element `ε` rules out reducedness.
-/

public section

namespace TauCeti.Huber.Padic

/-- For prime `p`, the dual numbers over `ℚ_[p]` with the product topology are not uniform. -/
theorem not_isUniform_dualNumber (p : ℕ) [Fact p.Prime] : ¬ IsUniform (DualNumber ℚ_[p]) :=
  TauCeti.Huber.not_isUniform_dualNumber (isPseudoUniformizer_natCast (p := p) ℚ_[p])

end TauCeti.Huber.Padic
