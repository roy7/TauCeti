/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import TauCeti.AlgebraicGeometry.Birational.Graph.Degree
public import TauCeti.Examples.AlgebraicGeometry.Birational.TopologicalDegree
public import TauCeti.AlgebraicGeometry.Birational.Graph.Basic
import Mathlib.Basic.NNReal.Defs
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import TauCeti.AlgebraicGeometry.Morphisms.Modification.Composition
import TauCeti.AlgebraicGeometry.Birational.TopologicalDegree.Finiteness
import TauCeti.AlgebraicGeometry.Morphisms.Finite.Flat.Degree
import TauCeti.AlgebraicGeometry.Morphisms.Affine.Degree
import TauCeti.AlgebraicGeometry.Birational.FunctionField.Determination
import TauCeti.AlgebraicGeometry.Birational.PartialIso
import TauCeti.AlgebraicGeometry.Birational.InversePartialIso
import TauCeti.AlgebraicGeometry.Morphisms.Modification.FunctionField
import TauCeti.RingTheory.MvPolynomial.Expand
import TauCeti.RingTheory.RingHom.Basis
import TauCeti.AlgebraicGeometry.Scheme.FunctionField
import TauCeti.AlgebraicGeometry.Morphisms.Immersion
import TauCeti.AlgebraicGeometry.SchemeTheoreticImage.Basic
import TauCeti.RingTheory.AlgebraicIndependent.TranscendenceBasis
import TauCeti.FieldTheory.IntermediateField.FieldRange
import TauCeti.FieldTheory.SeparableDegree
import TauCeti.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import TauCeti.AlgebraicGeometry.Scheme.GenericPoint.Basic
import TauCeti.AlgebraicGeometry.Scheme.KrullDimension
import TauCeti.RingTheory.KrullDimension.Equidimensional
import TauCeti.RingTheory.Ideal.MinimalPrime.TensorProduct
import TauCeti.RingTheory.Ideal.GoingDown
import TauCeti.RingTheory.TensorProduct.IsDomain
import TauCeti.AlgebraicGeometry.IdealSheaf.VanishingIdeal
import TauCeti.Topology.NoetherianSpace.ClosedPoints
import TauCeti.CategoryTheory.Comma.Over
import TauCeti.CategoryTheory.Limits.Lattice
import TauCeti.Topology.Sheaves.DisjointGluing
import TauCeti.RingTheory.FiniteType.PointSeparation
import TauCeti.RingTheory.KrullDimension.FiniteType
import TauCeti.RingTheory.KrullDimension.Integral
import TauCeti.RingTheory.IntegralClosure.GoingDown
import TauCeti.RingTheory.KrullDimension.Quotient
import TauCeti.Topology.KrullDimension.ClosedCover
import TauCeti.Topology.KrullDimension.Irreducible
import TauCeti.Topology.KrullDimension.Basic
import TauCeti.Order.KrullDimension
import TauCeti.Data.Finsupp.DivMod

/-!
# Regression examples: the degrees of the projections of the graph of `z ↦ z²`

For `f = (z ↦ z²)` on the affine line over a field `K`, with graph `Γ_f` and projections
`π_1 : Γ_f → 𝔸¹` and `π_2 : Γ_f → 𝔸¹`:

* `π_1` has topological degree `1`: it is an isomorphism over the domain of definition of `f`,
  which is the whole line;
* `π_2` has topological degree `2 = e(f)`, in every characteristic, although `π_1` is birational:
  the second projection computes the degree of `f`, not of the graph.

For the linear projection `𝔸² → 𝔸¹`, `π_2` is dominant but not generically finite, so its
topological degree is the junk value `0`, that of the projection itself.
-/

public section

open CategoryTheory AlgebraicGeometry Scheme.RationalMap

universe u

namespace TauCeti.GraphDegreeExamples

open TauCeti.TopologicalDegreeExamples

variable (K : Type u) [Field K]

/-- The first projection of the graph of `z ↦ z²` has topological degree `1`. -/
theorem topologicalDegree_graphFst_squareMap :
    (graphFst (squareMap K).toRationalMap).toRationalMap.topologicalDegree = 1 :=
  topologicalDegree_graphFst _

/-- The second projection of the graph of `z ↦ z²` has topological degree `2 = e(f)`. -/
theorem topologicalDegree_graphSnd_squareMap :
    (graphSnd (squareMap K).toRationalMap).toRationalMap.topologicalDegree = 2 := by
  rw [topologicalDegree_graphSnd, topologicalDegree_squareMap]

-- In characteristic `2` as well, where `K(z) / K(z²)` is purely inseparable.
example : (graphSnd (squareMap (ZMod 2)).toRationalMap).toRationalMap.topologicalDegree = 2 :=
  topologicalDegree_graphSnd_squareMap _

/-- For the linear projection `𝔸² → 𝔸¹`, `(x, y) ↦ x`, the second projection of the graph has
the junk topological degree `0` of the projection itself: `π_2` is dominant but not generically
finite. -/
theorem topologicalDegree_graphSnd_projection :
    (graphSnd (projection K).toRationalMap).toRationalMap.topologicalDegree = 0 := by
  rw [topologicalDegree_graphSnd, topologicalDegree_projection]

end TauCeti.GraphDegreeExamples
