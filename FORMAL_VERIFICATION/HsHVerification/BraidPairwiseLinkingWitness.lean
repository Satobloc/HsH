import HsHVerification.BraidPermutationVsHolonomy
import Mathlib

namespace HsHVerification

/-!
A bounded algebraic witness refining the existing endpoint-permutation
comparison.

Let w = [sigma1^2, sigma2^2] in the standard three-strand braid notation.
The adjacent-transposition image of w is the identity, while the existing
integral 2x2 Artin-relation representation has a nonidentity image.

The pure-braid abelianization is identified in the cited standard literature
with the vector of pairwise linking numbers. Since every homomorphism into
an abelian group kills commutators, this witness is invisible to the complete
pairwise-linking vector while remaining nontrivial in the displayed
representation.

This is group algebra only. It does not assert that any SAT/H(s)H worldtube
history realizes this braid, or that the historical scalar B(t) is this
abelianization map.
-/

open Matrix

/-- The commutator of the two adjacent pure generators, in S₃. -/
def pairwiseCommutatorPerm : Equiv.Perm (Fin 3) :=
  perm1 ^ 2 * perm2 ^ 2 * (perm1 ^ 2)⁻¹ * (perm2 ^ 2)⁻¹

/-- The same commutator word in the existing integral matrix representation. -/
def pairwiseCommutatorMatrix : Mat2 :=
  sigma1Mat ^ 2 * sigma2Mat ^ 2 *
    sigma1InvMat ^ 2 * sigma2InvMat ^ 2

theorem sigma1_square_perm : perm1 ^ 2 = 1 := by
  ext i
  fin_cases i <;> decide

theorem sigma2_square_perm : perm2 ^ 2 = 1 := by
  ext i
  fin_cases i <;> decide

/-- The commutator is pure: its endpoint permutation is the identity. -/
theorem pairwise_commutator_perm_eq_one :
    pairwiseCommutatorPerm = 1 := by
  simp [pairwiseCommutatorPerm, sigma1_square_perm, sigma2_square_perm]

/-- Exact matrix image of [sigma1², sigma2²]. -/
theorem pairwise_commutator_matrix_value :
    pairwiseCommutatorMatrix = !![13, 8; 8, 5] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [pairwiseCommutatorMatrix, sigma1Mat, sigma2Mat,
      sigma1InvMat, sigma2InvMat, Matrix.mul_apply, Fin.sum_univ_two]

/-- The displayed matrix image is not the identity. -/
theorem pairwise_commutator_matrix_ne_one :
    pairwiseCommutatorMatrix ≠ (1 : Mat2) := by
  rw [pairwise_commutator_matrix_value]
  intro h
  have h00 := congrArg (fun M : Mat2 => M 0 0) h
  norm_num at h00

/-- Any homomorphism into an abelian group erases a commutator. -/
theorem abelian_hom_erases_commutator
    {G A : Type*} [Group G] [CommGroup A]
    (f : G →* A) (x y : G) :
    f (x * y * x⁻¹ * y⁻¹) = 1 := by
  simp [map_mul, map_inv, mul_comm, mul_left_comm, mul_assoc]

/--
A pure-braid witness invisible to endpoint permutation and to every
abelian-valued summary, but nontrivial in the existing matrix representation.
The pairwise-linking interpretation uses the standard identification
P₃ᵃᵇ ≅ ℤ³; that external identification is not redefined here.
-/
theorem pairwise_linking_summary_is_not_complete :
    pairwiseCommutatorPerm = 1 ∧
      pairwiseCommutatorMatrix ≠ (1 : Mat2) := by
  exact ⟨pairwise_commutator_perm_eq_one,
    pairwise_commutator_matrix_ne_one⟩

#eval pairwiseCommutatorMatrix 0 0
#eval pairwiseCommutatorMatrix 0 1
#eval pairwiseCommutatorPerm 0

#print axioms pairwise_commutator_matrix_value
#print axioms pairwise_commutator_matrix_ne_one
#print axioms abelian_hom_erases_commutator

end HsHVerification
