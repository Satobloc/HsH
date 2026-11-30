import Mathlib

/-!
Source-bounded formalization of the group-level centering equation in
Chen et al., arXiv:2609.02122, Methods M1, equation (2).

The result is conditional on a balanced complete panel: every participant
contributes the same T rounds, and the run mean is the arithmetic mean over
all N × T participant-round cells. It checks only the algebraic consequence
of the transcribed equation; it does not validate the source transcription,
the released implementation, missing-data handling, embeddings, or empirical
interpretation.
-/

namespace HsHVerification.GroupConsensusCentering

noncomputable section

def participantMean {N T : ℕ} (y : Fin N → Fin T → ℝ) (i : Fin N) : ℝ :=
  (∑ t : Fin T, y i t) * (T : ℝ)⁻¹

def runMean {N T : ℕ} (y : Fin N → Fin T → ℝ) : ℝ :=
  (∑ i : Fin N, ∑ t : Fin T, y i t) * ((N : ℝ) * (T : ℝ))⁻¹

def centeredGroupMean {N T : ℕ} (y : Fin N → Fin T → ℝ) (t : Fin T) : ℝ :=
  (∑ i : Fin N, (y i t - participantMean y i + runMean y)) / (N : ℝ)

def rawGroupMean {N T : ℕ} (y : Fin N → Fin T → ℝ) (t : Fin T) : ℝ :=
  (∑ i : Fin N, y i t) / (N : ℝ)

theorem balanced_centering_cancels
    {N T : ℕ} (hN : 0 < N) (hT : 0 < T)
    (y : Fin N → Fin T → ℝ) (t : Fin T) :
    centeredGroupMean y t = rawGroupMean y t := by
  classical
  have hN0 : (N : ℝ) ≠ 0 := by
    exact_mod_cast (Nat.ne_of_gt hN)
  have hT0 : (T : ℝ) ≠ 0 := by
    exact_mod_cast (Nat.ne_of_gt hT)
  let S : ℝ := ∑ i : Fin N, ∑ s : Fin T, y i s
  have hpart :
      (∑ i : Fin N, (∑ s : Fin T, y i s) * (T : ℝ)⁻¹) =
      S * (T : ℝ)⁻¹ := by
    simp [S, Finset.sum_mul]
  have hconst :
      (∑ i : Fin N, S * ((N : ℝ) * (T : ℝ))⁻¹) =
      (N : ℝ) * (S * ((N : ℝ) * (T : ℝ))⁻¹) := by
    simp
  unfold centeredGroupMean rawGroupMean participantMean runMean
  rw [Finset.sum_add_distrib, Finset.sum_sub_distrib]
  change
    (∑ i : Fin N, y i t -
      ∑ i : Fin N, (∑ s : Fin T, y i s) * (T : ℝ)⁻¹ +
      ∑ i : Fin N, (∑ j : Fin N, ∑ s : Fin T, y j s) *
        ((N : ℝ) * (T : ℝ))⁻¹) / (N : ℝ)
      = (∑ i : Fin N, y i t) / (N : ℝ)
  rw [hpart, hconst]
  dsimp [S]
  field_simp [hN0, hT0]
  ring

#print axioms balanced_centering_cancels

end

end HsHVerification.GroupConsensusCentering
