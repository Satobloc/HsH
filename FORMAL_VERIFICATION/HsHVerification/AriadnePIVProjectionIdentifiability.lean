import Mathlib

/-!
# Ariadne: identifiability limit of a 2D-2C planar observation

Source context: Ratz et al. (2026), arXiv:2611.07862v1 and Zenodo
10.5281/zenodo.23083730. The dataset README describes planar 2D-2C PIV:
two in-plane velocity components are retained at each sampled point.

The source-defined measurement plane is represented here in a
coordinate-normalized abstraction: a three-component vector is mapped
to its first two components. This module proves only the mathematical
information-loss property of that map. It does not reconstruct a 3D
velocity field, supply a map between the experiment's distinct PIV
coordinate frames, encode dynamics, or identify a physical worldtube.
The source-to-coordinate translation remains an explicit premise.
-/

namespace HsHVerification.AriadnePIVProjectionIdentifiability

/-- Coordinate-normalized 2D-2C observation: retain two in-plane
components of a three-component vector. -/
def observe2D2C {α : Type*} (v : Fin 3 → α) : Fin 2 → α :=
  fun i => v ⟨i.val, by omega⟩

/-- Equality of 2D-2C observations is exactly equality of the two
retained components; the third component is not constrained. -/
theorem observe2D2C_eq_iff {α : Type*} (v w : Fin 3 → α) :
    observe2D2C v = observe2D2C w ↔
      v 0 = w 0 ∧ v 1 = w 1 := by
  constructor
  · intro h
    constructor
    · have h0 := congrFun h (0 : Fin 2)
      simpa [observe2D2C] using h0
    · have h1 := congrFun h (1 : Fin 2)
      simpa [observe2D2C] using h1
  · rintro ⟨h0, h1⟩
    funext i
    fin_cases i
    · simpa [observe2D2C] using h0
    · simpa [observe2D2C] using h1

/-- Two distinct three-component rational vectors can have identical
2D-2C observations because they differ only in the unobserved component. -/
def witnessA : Fin 3 → ℚ := fun _ => 0

def witnessB : Fin 3 → ℚ := fun i => if i = 2 then 1 else 0

theorem observe2D2C_not_injective :
    ¬ Function.Injective (observe2D2C (α := ℚ)) := by
  intro hinj
  have hobs : observe2D2C witnessA = observe2D2C witnessB := by
    apply (observe2D2C_eq_iff witnessA witnessB).2
    constructor <;> simp [witnessA, witnessB]
  have hneq : witnessA ≠ witnessB := by
    intro h
    have h2 := congrFun h (2 : Fin 3)
    norm_num [witnessA, witnessB] at h2
  exact hneq (hinj hobs)

#eval decide (observe2D2C witnessA = observe2D2C witnessB)

#print axioms observe2D2C_eq_iff
#print axioms observe2D2C_not_injective

end HsHVerification.AriadnePIVProjectionIdentifiability
