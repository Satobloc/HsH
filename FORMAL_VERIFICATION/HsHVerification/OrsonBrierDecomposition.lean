import Mathlib

/-!
# Brier decomposition for finite forecast groups

Assistant reconstruction from Gebele, Till & Matthes, "Diversity and
Deliberation in Homogeneous LLM Prediction Polls" (REALM 2026), §3.3.

For a finite group of forecasts on one binary outcome, the squared error
of the arithmetic mean equals mean individual Brier error minus the
within-group disagreement term. This is an exact algebraic identity.
It does not imply that disagreement is useful, that errors are independent,
or that aggregation improves out-of-sample accuracy.
-/

namespace HsHVerification.OrsonBrierDecomposition

/-- Arithmetic-mean forecast over a nonempty finite group. -/
def meanForecast {n : ℕ} (p : Fin n → ℚ) : ℚ :=
  (∑ i : Fin n, p i) / (n : ℚ)

/-- Mean individual squared/Brier error for one binary outcome y. -/
def meanIndividualBrier {n : ℕ} (p : Fin n → ℚ) (y : ℚ) : ℚ :=
  (∑ i : Fin n, (p i - y)^2) / (n : ℚ)

/-- The exact disagreement benefit term in the ensemble Brier identity. -/
def disagreementBenefit {n : ℕ} (p : Fin n → ℚ) : ℚ :=
  (∑ i : Fin n, (p i - meanForecast p)^2) / (n : ℚ)

/-- Centered forecasts sum to zero around their arithmetic mean. -/
theorem centered_forecast_sum_zero
    {n : ℕ} (hn : 0 < n) (p : Fin n → ℚ) :
    (∑ i : Fin n, (p i - meanForecast p)) = 0 := by
  have hnq : (n : ℚ) ≠ 0 := by
    exact_mod_cast (Nat.ne_of_gt hn)
  simp [meanForecast, Finset.sum_sub_distrib]
  field_simp [hnq]
  ring

/-- Exact finite-group Brier decomposition.

The result is purely algebraic: it separates mean individual error from
forecast disagreement. It does not identify statistical independence,
calibration, truth, or the predictive value of any member.
-/
theorem brier_decomposition_sum
    {n : ℕ} (hn : 0 < n) (p : Fin n → ℚ) (y : ℚ) :
    (∑ i : Fin n, (p i - y)^2) =
      (n : ℚ) * (meanForecast p - y)^2 +
        (∑ i : Fin n, (p i - meanForecast p)^2) := by
  let m : ℚ := meanForecast p
  have hcenter : (∑ i : Fin n, (p i - m)) = 0 := by
    simpa [m] using centered_forecast_sum_zero hn p
  calc
    (∑ i : Fin n, (p i - y)^2)
        = ∑ i : Fin n, ((p i - m) + (m - y))^2 := by
            apply Finset.sum_congr rfl
            intro i hi
            ring
    _ = (∑ i : Fin n, (p i - m)^2) +
          2 * (m - y) * (∑ i : Fin n, (p i - m)) +
          (n : ℚ) * (m - y)^2 := by
          simp_rw [add_sq]
          rw [Finset.sum_add_distrib, Finset.sum_add_distrib]
          have hmid :
              (∑ i : Fin n, 2 * (p i - m) * (m - y)) =
                2 * (m - y) * (∑ i : Fin n, (p i - m)) := by
            calc
              (∑ i : Fin n, 2 * (p i - m) * (m - y))
                  = ∑ i : Fin n, (2 * (m - y)) * (p i - m) := by
                      apply Finset.sum_congr rfl
                      intro i hi
                      ring
              _ = 2 * (m - y) * (∑ i : Fin n, (p i - m)) := by
                    rw [Finset.mul_sum]
          have hlast :
              (∑ i : Fin n, (m - y)^2) =
                (n : ℚ) * (m - y)^2 := by
            simp
          rw [hmid, hlast]
    _ = (∑ i : Fin n, (p i - m)^2) +
          (n : ℚ) * (m - y)^2 := by
          rw [hcenter]
          ring
    _ = (n : ℚ) * (meanForecast p - y)^2 +
          (∑ i : Fin n, (p i - meanForecast p)^2) := by
          simp [m, add_comm]

/-- Normalized form matching the paper's mean-Brier decomposition. -/
theorem mean_brier_decomposition
    {n : ℕ} (hn : 0 < n) (p : Fin n → ℚ) (y : ℚ) :
    (meanForecast p - y)^2 =
      meanIndividualBrier p y - disagreementBenefit p := by
  have hnq : (n : ℚ) ≠ 0 := by
    exact_mod_cast (Nat.ne_of_gt hn)
  have hsum := brier_decomposition_sum hn p y
  have hdiff :
      (∑ i : Fin n, (p i - y)^2) -
        (∑ i : Fin n, (p i - meanForecast p)^2) =
          (n : ℚ) * (meanForecast p - y)^2 := by
    linarith [hsum]
  calc
    (meanForecast p - y)^2 =
        ((n : ℚ) * (meanForecast p - y)^2) / (n : ℚ) := by
          field_simp [hnq]
    _ = ((∑ i : Fin n, (p i - y)^2) -
          (∑ i : Fin n, (p i - meanForecast p)^2)) / (n : ℚ) := by
          rw [hdiff]
    _ = meanIndividualBrier p y - disagreementBenefit p := by
          simp [meanIndividualBrier, disagreementBenefit]
          field_simp [hnq]

/-- The disagreement term is nonnegative, but need not improve prediction. -/
theorem disagreement_benefit_nonneg
    {n : ℕ} (p : Fin n → ℚ) :
    0 ≤ disagreementBenefit p := by
  unfold disagreementBenefit
  positivity

def sampleForecast : Fin 3 → ℚ :=
  fun i => if i.val = 0 then 1/5 else if i.val = 1 then 1/2 else 4/5

#eval (meanForecast sampleForecast,
  meanIndividualBrier sampleForecast 1,
  disagreementBenefit sampleForecast)

#print axioms centered_forecast_sum_zero
#print axioms brier_decomposition_sum
#print axioms mean_brier_decomposition
#print axioms disagreement_benefit_nonneg

end HsHVerification.OrsonBrierDecomposition
