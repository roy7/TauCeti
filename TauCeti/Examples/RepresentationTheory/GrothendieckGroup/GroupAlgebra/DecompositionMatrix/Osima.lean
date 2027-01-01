/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import Mathlib.Data.Fin.VecNotation
public import TauCeti.Combinatorics.SimpleGraph.Connectivity.Connected
public import TauCeti.RepresentationTheory.GrothendieckGroup.GroupAlgebra.DecompositionMatrix.Osima
public import TauCeti.RepresentationTheory.LinearCharacter.Basic
public import TauCeti.RepresentationTheory.Symmetric.SignCharacter
import Mathlib.Algebra.CharP.Two
import TauCeti.RepresentationTheory.AsModule
import TauCeti.RepresentationTheory.LinearCharacter.BaseChange
public import TauCeti.LinearAlgebra.Matrix.ColumnGraph
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.Combinatorics.Matroid.Init
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.Algebra
import TauCeti.RepresentationTheory.GrothendieckGroup.GroupAlgebra.DecompositionMatrix.Reciprocity
import TauCeti.RepresentationTheory.GrothendieckGroup.GroupAlgebra.StableLattice
import TauCeti.RepresentationTheory.GrothendieckGroup.Cartan.Hom
import TauCeti.RepresentationTheory.GrothendieckGroup.EulerDuality
import TauCeti.RepresentationTheory.BrauerCharacter.Lattice
import TauCeti.RepresentationTheory.FDRep.Prod
import TauCeti.RepresentationTheory.Rep.Prod
import TauCeti.RepresentationTheory.GrothendieckGroup.GroupAlgebra.Universal
import TauCeti.Algebra.Category.ModuleCat.FiniteProjective.KZero.Transfer.Basic
import TauCeti.Algebra.Homology.EulerCharacteristic.ExtEuler.Map
import TauCeti.LinearAlgebra.SesquilinearForm.NumericalQuotient.Functoriality
import TauCeti.RingTheory.Idempotents.Simple.Basic
import TauCeti.Algebra.Module.Projective.Top
import TauCeti.Algebra.Module.ProjectiveCover.Multiplicity
import TauCeti.Algebra.Module.ProjectiveCover.Length
import TauCeti.Algebra.Module.ProjectiveCover.Simple
import TauCeti.Algebra.Module.Projective.Local
import TauCeti.Algebra.Category.FGModuleCat.CompositionFactors
import TauCeti.RepresentationTheory.Lattice
import TauCeti.GroupTheory.Perm.SwapFactors
import TauCeti.Algebra.Group.Submonoid.Finiteness
import TauCeti.RingTheory.Idempotents.Quotient.Principal
import TauCeti.GroupTheory.Coxeter.ExchangeCondition
import TauCeti.GroupTheory.Coxeter.Dihedral
import TauCeti.GroupTheory.Coxeter.StrongExchange
import TauCeti.GroupTheory.Coxeter.Basic
import TauCeti.GroupTheory.Coxeter.Matrix
import TauCeti.LinearAlgebra.BilinearMap.IntLinear
import TauCeti.RepresentationTheory.Charpoly
import TauCeti.Algebra.Category.ModuleCat.Algebra
import TauCeti.RingTheory.Artinian.FiniteLength
import TauCeti.CategoryTheory.GrothendieckGroup.ProjectiveResolution
import TauCeti.CategoryTheory.Limits.Shapes.Biproduct.Sum
import TauCeti.Algebra.Category.FGModuleCat.Zero
import TauCeti.Algebra.Homology.ShortComplex.Opposite
import TauCeti.CategoryTheory.Preadditive.Mono
import TauCeti.Algebra.Category.ModuleCat.Equivalence
import TauCeti.Algebra.Category.ModuleCat.Subobject
import TauCeti.CategoryTheory.Subobject.Equivalence
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.RingTheory.Jacobson.Semiprimary
import TauCeti.RingTheory.TwoSidedIdeal.Operations
import TauCeti.RingTheory.CompositionSeries.Additivity
import TauCeti.RepresentationTheory.Character.Basic
import TauCeti.Algebra.Module.LinearMap.EndQuotient
import TauCeti.CategoryTheory.ObjectProperty.Retract
import TauCeti.CategoryTheory.Adjunction.Additive
import TauCeti.Algebra.Homology.ShortComplex.ShortExact
import TauCeti.CategoryTheory.Limits.Shapes.Kernels
import TauCeti.RepresentationTheory.Simple.Basic
import TauCeti.CategoryTheory.Skeletal
import TauCeti.RepresentationTheory.Rep.Subrepresentation
import TauCeti.RepresentationTheory.Subrepresentation.Eigenvector
import TauCeti.RepresentationTheory.Subrepresentation.Semisimple
import TauCeti.RepresentationTheory.Invariants
import TauCeti.RepresentationTheory.Irreducible
import TauCeti.Algebra.MonoidAlgebra.MapDomain
import TauCeti.Algebra.MonoidAlgebra.Augmentation.Basic
import TauCeti.Algebra.MonoidAlgebra.RightInvariant
import TauCeti.LinearAlgebra.Eigenspace.Split
import TauCeti.GroupTheory.Perm.Inversion
import TauCeti.Algebra.Module.GradedModule.Quotient
import TauCeti.LinearAlgebra.TensorProduct.Balanced.Pi
import TauCeti.LinearAlgebra.Matrix.Idempotent.Basic
import TauCeti.LinearAlgebra.Matrix.Triangular
import TauCeti.Algebra.BigOperators.Finset.Pairs
import TauCeti.Algebra.Module.LocalizedModule.Lift
import TauCeti.RingTheory.LocalRing.Residue
import TauCeti.RingTheory.Jacobson.MulOpposite
import TauCeti.Algebra.Module.Submodule.Quotient.Basic
import TauCeti.LinearAlgebra.TensorProduct.Quotient
import TauCeti.Data.List.ProdOfFn
import TauCeti.LinearAlgebra.TensorProduct.Decomposition
import TauCeti.LinearAlgebra.Matrix.ToLin
import TauCeti.LinearAlgebra.ExtendByZero
import TauCeti.RingTheory.TensorProduct.Maps
import TauCeti.LinearAlgebra.TensorProduct.Basis
import TauCeti.LinearAlgebra.TensorProduct.Submodule.Basic
import TauCeti.LinearAlgebra.Exact
import TauCeti.LinearAlgebra.Dimension.RankNullity
import TauCeti.Order.CompactlyGenerated
import TauCeti.Data.Matrix.Block
import TauCeti.Algebra.Ring.Units
import TauCeti.Data.Matrix.Mul
import TauCeti.LinearAlgebra.Trace.Basic
import TauCeti.Data.Int.Cast.Basic
import TauCeti.RingTheory.Idempotents.Primitive.Decomposition
import TauCeti.RingTheory.Idempotents.Module
import TauCeti.Algebra.Module.Submodule.Map
import TauCeti.LinearAlgebra.Dimension.DirectSum
import TauCeti.GroupTheory.Coset.Basic
import TauCeti.RingTheory.KrullSchmidt.Existence
import TauCeti.RingTheory.KrullSchmidt.Uniqueness
import TauCeti.Logic.Equiv.Option
import TauCeti.RingTheory.KrullSchmidt.Exchange
import TauCeti.LinearAlgebra.Projection
import TauCeti.Order.SupIndep
import TauCeti.Algebra.Group.Idempotent
import TauCeti.LinearAlgebra.End.Basic
import TauCeti.RingTheory.LocalRing.Basic
import TauCeti.Algebra.Module.Submodule.Superfluous
import TauCeti.RingTheory.Jacobson.Module
import TauCeti.LinearAlgebra.Submodule.Independent

/-!
# Examples: linked characters and Osima's formula

Checks for the Brauer graph (`TauCeti.brauerLinkageGraph`) and for the hypothesis of Osima's
formula that the set of characters is a union of connected components.

* In residue characteristic `2` the trivial and the sign character of `S₃` both reduce to the
  trivial representation (`Representation.nonempty_equiv_baseChange_ofLinearCharacter`), so both
  have decomposition number `1` at the trivial module
  (`TauCeti.decompositionMatrix_eq_one_of_linearEquiv`). Hence they are linked, and the set `{1}`
  is not a union of components.
* For `S₃` at `p = 2` the decomposition matrix, with rows the characters `1, sgn, std` and columns
  the Brauer characters of the trivial and the two-dimensional simple module, is
  `!![1, 0; 1, 0; 0, 1]`. This matrix is entered here as data; it is not computed from the
  modules. The graph `Matrix.columnGraph` of its transpose has the single edge joining `1` and
  `sgn`. With the character values at `g = 1` and at the `3`-cycles, Osima's formula holds for the
  component `{1, sgn}` and fails for `{1}`.
-/

public section

open scoped MonoidAlgebra Matrix

namespace TauCeti.Examples.BrauerLinkageGraph

/-! ### Linear characters with the same reduction -/

section Linear

variable {O : Type*} [CommRing O] [IsLocalRing O]

-- In residue characteristic `2` the trivial and the sign characters of `S₃` are linked by the
-- trivial module.
example [CharP (IsLocalRing.ResidueField O) 2] :
    (brauerLinkageGraph (fun b : Bool ↦ Representation.ofLinearCharacter
        (bif b then signLinearCharacter O (Fin 3) else 1))
      (fun _ : Unit ↦ (Representation.trivial (IsLocalRing.ResidueField O) (Equiv.Perm (Fin 3))
        (IsLocalRing.ResidueField O)).asModule)).Adj false true := by
  have h (b : Bool) : (Units.map (algebraMap O (IsLocalRing.ResidueField O) :
      O →* IsLocalRing.ResidueField O)).comp
        (bif b then signLinearCharacter O (Fin 3) else 1) = 1 := by
    ext g
    cases b
    · simp
    · rcases Int.units_eq_one_or (Equiv.Perm.sign g) with hg | hg <;>
        simp [hg, CharTwo.neg_eq]
  have hD (b : Bool) : decompositionMatrix (fun b : Bool ↦ Representation.ofLinearCharacter
        (bif b then signLinearCharacter O (Fin 3) else 1))
      (fun _ : Unit ↦ (Representation.trivial (IsLocalRing.ResidueField O) (Equiv.Perm (Fin 3))
        (IsLocalRing.ResidueField O)).asModule) b () = 1 := by
    obtain ⟨e⟩ := Representation.nonempty_equiv_baseChange_ofLinearCharacter
      (A := IsLocalRing.ResidueField O) (bif b then signLinearCharacter O (Fin 3) else 1)
    rw [h b, Representation.ofLinearCharacter_one] at e
    exact decompositionMatrix_eq_one_of_linearEquiv (Representation.asModuleLinearEquivOfEquiv e)
  exact brauerLinkageGraph_adj.2 ⟨Bool.false_ne_true, (),
    (hD false).trans_ne one_ne_zero, (hD true).trans_ne one_ne_zero⟩

end Linear

/-! ### The numbers for `S₃` at `p = 2` -/

/-- The decomposition matrix of `S₃` at `p = 2`, rows `1, sgn, std`. -/
def decomp : Matrix (Fin 3) (Fin 2) ℤ := !![1, 0; 1, 0; 0, 1]

/-- The values of `1, sgn, std` at `1`, at the `3`-cycles and at the transpositions. -/
def ordinary : Matrix (Fin 3) (Fin 3) ℤ := !![1, 1, 1; 1, 1, -1; 2, -1, 0]

/-- The Brauer characters of `S₃` at `p = 2` on the `2`-regular classes, of `1` and of the
`3`-cycles. -/
def brauer : Matrix (Fin 2) (Fin 2) ℤ := !![1, 1; 2, -1]

/-- The trivial and sign characters are linked, and the standard character is isolated. -/
theorem columnGraph_transpose_decomp_adj (c d : Fin 3) :
    decompᵀ.columnGraph.Adj c d ↔ (c = 0 ∧ d = 1) ∨ (c = 1 ∧ d = 0) := by
  rw [Matrix.columnGraph_adj, Fin.exists_fin_two]
  revert c d
  decide

-- `{1, sgn}` is a union of connected components.
example : ∃ 𝒞 : Set decompᵀ.columnGraph.ConnectedComponent, ⋃ C ∈ 𝒞, C.supp = {0, 1} := by
  simp only [SimpleGraph.exists_biUnion_supp_eq_iff, columnGraph_transpose_decomp_adj,
    Set.mem_insert_iff, Set.mem_singleton_iff]
  decide

-- `{1}` is not a union of connected components.
example : ¬ ∃ 𝒞 : Set decompᵀ.columnGraph.ConnectedComponent, ⋃ C ∈ 𝒞, C.supp = {0} := by
  simp only [SimpleGraph.exists_biUnion_supp_eq_iff, columnGraph_transpose_decomp_adj,
    Set.mem_singleton_iff]
  decide

-- On the `2`-regular classes the ordinary characters are given by the decomposition matrix.
example (c : Fin 3) (g : Fin 2) :
    ordinary c g.castSucc = ∑ i, decomp c i * brauer i g := by
  revert c g
  decide

/-- The projective characters `Φ i = ∑ c, decomp c i * χ c`: `1 + sgn` and `std`. -/
def projective (i : Fin 2) (x : Fin 3) : ℤ := ∑ c, decomp c i * ordinary c x

-- **Osima's formula for the component `{1, sgn}`**, whose only Brauer character is the trivial one.
example (g : Fin 2) (x : Fin 3) :
    ordinary 0 g.castSucc * ordinary 0 x + ordinary 1 g.castSucc * ordinary 1 x =
      brauer 0 g * projective 0 x := by
  revert g x
  decide

-- For the set `{1}`, which is not a union of components, the formula fails already at `g = x = 1`:
-- the left side is `1` and the right side is `2`.
example : ordinary 0 0 * ordinary 0 0 = 1 ∧ brauer 0 0 * projective 0 0 = 2 := by
  decide

end TauCeti.Examples.BrauerLinkageGraph
