import Mathlib.LinearAlgebra.Matrix.PosDef

/-!
# Calibration-marginalized covariance positivity

For a linear-Gaussian calibration model, analytic marginalization produces an
effective covariance of the form `C + M * Σ * Mᴴ`. This module proves the
generic positive-semidefinite and positive-definite preservation statements.

The proof does not verify a particular detector calibration, the likelihood
derivation, or any physical model.
-/

namespace HsHVerification.AriadneCalibrationCovarianceGate

variable {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n] [DecidableEq n]

private theorem posSemidef_add
    {A B : Matrix m m ℝ}
    (hA : A.PosSemidef) (hB : B.PosSemidef) :
    (A + B).PosSemidef := by
  apply Matrix.PosSemidef.of_dotProduct_mulVec_nonneg
  · exact hA.1.add hB.1
  · intro x
    rw [Matrix.add_mulVec, dotProduct_add]
    exact add_nonneg (hA.dotProduct_mulVec_nonneg x) (hB.dotProduct_mulVec_nonneg x)

theorem calibration_term_posSemidef
    {M : Matrix m n ℝ} {Σ : Matrix n n ℝ}
    (hΣ : Σ.PosSemidef) :
    (M * Σ * Mᴴ).PosSemidef :=
  hΣ.mul_mul_conjTranspose_same M

theorem marginalized_covariance_posSemidef
    {C : Matrix m m ℝ} {M : Matrix m n ℝ} {Σ : Matrix n n ℝ}
    (hC : C.PosSemidef) (hΣ : Σ.PosSemidef) :
    (C + M * Σ * Mᴴ).PosSemidef :=
  posSemidef_add hC (calibration_term_posSemidef hΣ)

theorem marginalized_covariance_posDef
    {C : Matrix m m ℝ} {M : Matrix m n ℝ} {Σ : Matrix n n ℝ}
    (hC : C.PosDef) (hΣ : Σ.PosSemidef) :
    (C + M * Σ * Mᴴ).PosDef :=
  hC.add_posSemidef (calibration_term_posSemidef hΣ)

#print axioms calibration_term_posSemidef
#print axioms marginalized_covariance_posSemidef
#print axioms marginalized_covariance_posDef

end HsHVerification.AriadneCalibrationCovarianceGate
