import Mathlib

/-!
# Clocked slice hierarchy

This module formalizes a scalar time-label compatibility condition for a map
between two representation levels. It proves slice-image inclusion, the
additional coverage condition needed for equality, order preservation under
a strictly increasing time reparameterization, and closure under composition.

The type parameters are intentionally generic: an application must separately
declare its clock units, calibration, uncertainty, metric, and physical maps.
No laboratory clock, H(s)H time function, worldtube, timesheet, or instrument
readout is instantiated here.
-/

namespace HsHVerification.TernClockedSliceHierarchy

/-- A map between representation levels is clock-compatible when the
    destination time label is a declared reparameterization of the source
    time label. -/
def ClockCompatible {X Y T U : Type*}
    (tX : X → T) (tY : Y → U)
    (φ : X → Y) (f : T → U) : Prop :=
  ∀ x, tY (φ x) = f (tX x)

/-- Clock compatibility maps each source time slice into the corresponding
    destination time sheet. This is inclusion, not surjectivity. -/
theorem clockCompatible_slice_image_subset
    {X Y T U : Type*}
    (tX : X → T) (tY : Y → U)
    (φ : X → Y) (f : T → U)
    (hcompat : ClockCompatible tX tY φ f)
    (t0 : T) :
    φ '' {x | tX x = t0} ⊆ {y | tY y = f t0} := by
  rintro y ⟨x, hx, rfl⟩
  change tY (φ x) = f t0
  rw [hcompat x, hx]

/-- Equality of the slice image and destination sheet additionally requires
    explicit coverage of every destination point on that sheet. -/
theorem clockCompatible_slice_image_eq
    {X Y T U : Type*}
    (tX : X → T) (tY : Y → U)
    (φ : X → Y) (f : T → U)
    (hcompat : ClockCompatible tX tY φ f)
    (t0 : T)
    (hcover : ∀ y, tY y = f t0 → ∃ x, tX x = t0 ∧ φ x = y) :
    φ '' {x | tX x = t0} = {y | tY y = f t0} := by
  ext y
  constructor
  · intro hy
    exact clockCompatible_slice_image_subset tX tY φ f hcompat t0 hy
  · intro hy
    rcases hcover y hy with ⟨x, hx, hxy⟩
    exact ⟨x, hx, hxy⟩

/-- A strictly increasing time reparameterization preserves the order of
    source time labels after a clock-compatible map. -/
theorem clockCompatible_preserves_order
    {X Y T U : Type*} [Preorder T] [Preorder U]
    (tX : X → T) (tY : Y → U)
    (φ : X → Y) (f : T → U)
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
    {T U : Type*} [LinearOrder T] [PartialOrder U]
    (f : T → U) (hf : StrictMono f)
    {a b : T} (hab : a ≠ b) :
    f a ≠ f b := by
  intro hEq
  exact hab (hf.injective hEq)

/-- Clock compatibility composes across two successive representation maps.
    The composite time reparameterization is the corresponding function
    composition. -/
theorem clockCompatible_comp
    {X Y Z T U V : Type*}
    (tX : X → T) (tY : Y → U) (tZ : Z → V)
    (φ : X → Y) (ψ : Y → Z)
    (f : T → U) (g : U → V)
    (hφ : ClockCompatible tX tY φ f)
    (hψ : ClockCompatible tY tZ ψ g) :
    ClockCompatible tX tZ (ψ ∘ φ) (g ∘ f) := by
  intro x
  change tZ (ψ (φ x)) = g (f (tX x))
  rw [hψ (φ x), hφ x]

/-- Strict order preservation is closed under composition. -/
theorem strictMono_comp
    {T U V : Type*} [Preorder T] [Preorder U] [Preorder V]
    (f : T → U) (g : U → V)
    (hf : StrictMono f) (hg : StrictMono g) :
    StrictMono (g ∘ f) := by
  intro a b hab
  exact hg (hf hab)

/-! A counterexample showing why weak monotonicity alone is insufficient
    when distinct time labels are required to remain distinct. -/

def collapsedClock : ℕ → ℕ := fun _ => 0

theorem collapsedClock_monotone : Monotone collapsedClock := by
  intro a b hab
  simp [collapsedClock]

theorem collapsedClock_not_injective :
    ¬ Function.Injective collapsedClock := by
  intro hinj
  have h01 : (0 : ℕ) = 1 := hinj (by simp [collapsedClock])
  omega

#eval collapsedClock 0
#eval collapsedClock 1

#print axioms clockCompatible_slice_image_subset
#print axioms clockCompatible_slice_image_eq
#print axioms clockCompatible_preserves_order
#print axioms strictMono_separates_time_labels
#print axioms clockCompatible_comp
#print axioms strictMono_comp
#print axioms collapsedClock_not_injective

end HsHVerification.TernClockedSliceHierarchy
