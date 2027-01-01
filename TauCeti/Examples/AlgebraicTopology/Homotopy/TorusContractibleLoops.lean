/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicTopology.UniversalCover.Torus.LoopSpace
public import TauCeti.Topology.MappingSpace.FreeLoop.Basic
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
import Mathlib.Data.Sym.Sym2.Init
import Mathlib.Tactic.NormNum.GCD
import TauCeti.Topology.Homotopy.GenLoop.Contractible
import TauCeti.Topology.Path.Segment
import TauCeti.Topology.Covering.LoopSpace
import TauCeti.Topology.Homotopy.LoopSpaceFibration
import TauCeti.Topology.PathSpace.Moore.Homotopy
import TauCeti.Topology.PathSpace.Moore.Covering
import TauCeti.Topology.MappingSpace.Evaluation
import TauCeti.Topology.MappingSpace.Group
import TauCeti.Topology.PathSpace.Moore.Comparison.Trans
import TauCeti.Topology.UnitInterval.NNReal
import TauCeti.Topology.Homotopy.OpenBoxLifting
import TauCeti.Topology.ContinuousMap.Glue.Halves
import TauCeti.Topology.Category.TopCat.Pullback
import TauCeti.Topology.Homotopy.Lifting.OpenBox
import TauCeti.Topology.Homotopy.Lifting.Relative
import TauCeti.Topology.Covering.Pi
import TauCeti.Topology.Circle.AddCircle
import TauCeti.Topology.Homotopy.GenLoop.Covering
import TauCeti.Topology.Covering.Quotient
import TauCeti.Topology.Covering.Comp
import TauCeti.Topology.Maps.FiniteSheets
import TauCeti.Topology.Covering.Homeomorph
import TauCeti.Topology.Homotopy.HomotopyGroup.HomotopyEquiv
import TauCeti.Topology.Homotopy.Cube.OpenBox
import TauCeti.Topology.Homotopy.HomotopyGroup.LoopSpace
import TauCeti.Topology.Homotopy.HomotopyGroup.Basic
import TauCeti.Topology.Homotopy.HomotopyGroup.Homotopy
import TauCeti.Topology.Homotopy.GenLoop.Homotopic
import TauCeti.Topology.Homotopy.Homotopic.With
import TauCeti.Topology.Homotopy.Extension.Ball
import TauCeti.Topology.ContinuousMap.ApplyProdMk
import TauCeti.Topology.ContinuousMap.Precomp
import TauCeti.Topology.CompactOpen
import TauCeti.Topology.IsLocalHomeomorph.Basic
import TauCeti.Topology.SeparatedMap
import TauCeti.Topology.Homeomorph.Pi
import TauCeti.Topology.PathComponent
import TauCeti.Topology.Homeomorph.SetCongr

/-!
# Checks of the cotangent criterion on tori

The cotangent criterion of Barraud–Damian–Humilière–Oancea (Proposition 5.9) asks for a class in
the kernel of the map `i_{Q*}` induced by the constant loops `i_Q : Q → 𝓛₀Q`. For the torus
`Tʳ = Fin r → Circle`, `i_Q` is a homotopy equivalence, so the criterion has nothing to detect
there. This file checks the three steps of that argument.

* `𝓛₀Tʳ ≅ Tʳ × Ω₀Tʳ`: a contractible free loop in the topological group `Tʳ` is its value at `1`
  times a contractible loop at `1` (`TauCeti.contractibleLoopsGroupHomeomorph`).
* `Ω₀Tʳ` is contractible: through the covering `ℝʳ → Tʳ` it is the loop space of `ℝʳ`
  (`Circle.contractibleSpace_pathComponent_refl_pi`).
* So evaluation at `1` is a homotopy equivalence `𝓛₀Tʳ ≃ₕ Tʳ` whose homotopy inverse is the
  inclusion `i_Q` of the constant loops (`TauCeti.contractibleLoopsGroupHomotopyEquiv`).

## References

* J.-F. Barraud, M. Damian, V. Humilière, A. Oancea, *Floer homology with DG coefficients.
  Applications to cotangent bundles*, arXiv:2404.07953, Proposition 5.9.
-/

open TauCeti

variable (r : ℕ)

/-- `𝓛₀Tʳ ≅ Tʳ × Ω₀Tʳ`. -/
example :
    Nonempty ((Fin r → Circle) × pathComponent (Path.refl (1 : Fin r → Circle)) ≃ₜ
      contractibleLoops (Fin r → Circle)) :=
  ⟨contractibleLoopsGroupHomeomorph (Fin r → Circle)⟩

/-- `Ω₀Tʳ` is contractible. -/
example : ContractibleSpace (pathComponent (Path.refl (1 : Fin r → Circle))) :=
  inferInstance

/-- The constant loops `i_Q : Tʳ → 𝓛₀Tʳ` are a homotopy equivalence, with homotopy inverse the
evaluation at `1`. -/
example :
    ∃ e : ContinuousMap.HomotopyEquiv (Fin r → Circle) (contractibleLoops (Fin r → Circle)),
      ⇑e = constContractibleLoop ∧ ⇑e.symm = basepointContractibleLoop :=
  ⟨(contractibleLoopsGroupHomotopyEquiv (Fin r → Circle)).symm,
    funext contractibleLoopsGroupHomotopyEquiv_symm_apply, funext fun f ↦ by simp⟩
