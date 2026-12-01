import Mathlib

namespace HsHVerification.MeridianTemporalPhaseGate

/--
A single-valued real coordinate that is periodic with a positive period
cannot be strictly monotone.

This is a generic mathematical constraint for a closed trajectory: if a
real-valued coordinate returns to its initial value after one full cycle,
it cannot increase strictly through that entire cycle. This does not identify
the coordinate with physical time, and it does not exclude circle-valued
phase, local time charts, or a non-periodic history parameter.
-/
theorem no_strictMono_periodic_real_coordinate
    (f : ℝ → ℝ) (period : ℝ)
    (hperiod_pos : 0 < period)
    (hperiodic : ∀ x, f (x + period) = f x)
    (hstrict : StrictMono f) : False := by
  have harg : (0 : ℝ) < 0 + period := by
    linarith
  have hvalue := hstrict harg
  rw [hperiodic 0] at hvalue
  exact (lt_irrefl (f 0)) hvalue

end HsHVerification.MeridianTemporalPhaseGate


/--
The coordinate product with four factors splits into three factors and one
factor. When the factor is the circle, this is the coordinate-level identity
T⁴ ≃ T³ × S¹. It does not identify an embedded T³ in ℝ⁴ with a flat T⁴,
and it does not supply a physical time map or a worldtube embedding.
-/
def splitFourCoordinates (A : Type*) :
    (Fin 4 → A) ≃ (Fin 3 → A) × A where
  toFun f := (fun i => f i.succ, f 0)
  invFun p := Fin.cases p.2 p.1
  left_inv f := by
    funext i
    refine Fin.cases ?_ (fun i => ?_) i <;> rfl
  right_inv p := by
    rcases p with ⟨g, a⟩
    apply Prod.ext
    · funext i
      rfl
    · rfl
