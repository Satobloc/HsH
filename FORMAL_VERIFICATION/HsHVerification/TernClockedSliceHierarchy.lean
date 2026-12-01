import Mathlib

/-!
# Clocked slice hierarchy

This module formalizes a scalar time-label compatibility condition for a map
between two representation levels. It proves slice-image inclusion, the
additional coverage condition needed for equality, order preservation under
a strictly increasing time reparameterization, and closure under composition.

It does not instantiate a laboratory clock, an H(s)H time function, a metric,
a worldtube, a physical slice, or an instrument readout.
-/

namespace HsHVerification.TernClockedSliceHierarchy

/-- A map between representation levels is clock-compatible when the
    destination time label is a declared reparameterization of the source
    time label. -/
def ClockCompatible {X Y : Type*}
    (tX : X → ℝ) (tY : Y → ℝ)
    (φ : X → Y) (f : ℝ → ℝ) : Prop :=
  ∀ x, tY (φ x) = f (tX x)

/-- Clock compatibility maps each source time slice into the corresponding
    destination time sheet. This is inclusion, not surjectivity. -/
theorem clockCompatible_slice_image_subset
    {X Y : Type*}
    (tX : X → ℝ) (tY : Y → ℝ)
    (φ : X → Y) (f : ℝ → ℝ)
    (hcompat : ClockCompatible tX tY φ f)
    (t0 : ℝ) :
    φ '' {x | tX x = t0} ⊆ {y | tY y = f t0} := by
  rintro y ⟨x, hx, rfl⟩
  rw [hcompat x, hx]

/-- Equality of the slice image and destination sheet additionally requires
    explicit coverage of every destination point on that sheet. -/
theorem clockCompatible_slice_image_eq
    {X Y : Type*}
    (tX : X → ℝ) (tY : Y → ℝ)
    (φ : X → Y) (f : ℝ → ℝ)
    (hcompat : ClockCompatible tX tY φ f)
    (t0 : ℝ)
    (hcover : ∀ y, tY y = f t0 → ∃ x, tX x = t0 ∧ φ x = y) :
    φ '' {x | tX x = t0} = {y | tY y = f t0} := by
  ext y
  constructor
  · exact clockCompatible_slice_image_subset tX tY φ f hcompat t0
  · intro hy
    rcases hcover y hy with ⟨x, hx, hxy⟩
    exact ⟨x, hx, hxy⟩

/-- A strictly increasing time reparameterization preserves the order of
    source time labels after a clock-compatible map. -/
theorem clockCompatible_preserves_order
    {X Y : Type*}
    (tX : X → ℝ) (tY : Y → ℝ)
    (φ : X → Y) (f : ℝ → ℝ)
    (hcompat : ClockCompatible tX tY φ f)
    (hf : StrictMono f)
    {x₁ x₂ : X}
    (hxy : tX x₁ < tX x₂) :
    tY (φ x₁) < tY (φ x₂) := by
  rw [hcompat x₁, hcompat x₂]
  exact hf hxy

/-- Strictly increasing time reparameterizations give distinct labels for
    distinct source times. -/
theorem strictMono_separates_time_labels
    (f : ℝ → ℝ) (hf : StrictMono f)
    {a b : ℝ} (hab : a ≠ b) :
    f a ≠ f b := by
  intro hEq
  exact hab (hf.injective hEq)

/-- Clock compatibility composes across two successive representation maps.
    The composite time reparameterization is the corresponding function
    composition. -/
theorem clockCompatible_comp
    {X Y Z : Type*}
    (tX : X → ℝ) (tY : Y → ℝ) (tZ : Z → ℝ)
    (φ : X → Y) (ψ : Y → Z)
    (f : ℝ → ℝ) (g : ℝ → ℝ)
    (hφ : ClockCompatible tX tY φ f)
    (hψ : ClockCompatible tY tZ ψ g) :
    ClockCompatible tX tZ (ψ ∘ φ) (g ∘ f) := by
  intro x
  change tZ (ψ (φ x)) = g (f (tX x))
  rw [hψ (φ x), hφ x]

/-- Strict order preservation is closed under composition. -/
theorem strictMono_comp
    (f g : ℝ → ℝ)
    (hf : StrictMono f) (hg : StrictMono g) :
    StrictMono (g ∘ f) := by
  intro a b hab
  exact hg (hf hab)

/-! A counterexample showing why weak monotonicity alone is insufficient
    when distinct time labels are required to remain distinct. -/

def collapsedClock : ℝ → ℝ := fun _ => 0

theorem collapsedClock_monotone : Monotone collapsedClock := by
  intro a b hab
  simp [collapsedClock]

theorem collapsedClock_not_injective :
    ¬ Function.Injective collapsedClock := by
  intro hinj
  have h01 : (0 : ℝ) = 1 := hinj (by simp [collapsedClock])
  norm_num at h01

#eval collapsedClock (0 : ℝ)
#eval collapsedClock (1 : ℝ)

#print axioms clockCompatible_slice_image_subset
#print axioms clockCompatible_slice_image_eq
#print axioms clockCompatible_preserves_order
#print axioms clockCompatible_comp
#print axioms strictMono_comp
#print axioms collapsedClock_not_injective

end HsHVerification.TernClockedSliceHierarchy
