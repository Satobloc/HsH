import Mathlib

/-!
# Fiberwise radial retractions of nested disk bundles

This module formalizes the algebraic radial clamp on a family of normed real
vector-space fibers. The dependent sum retains the base point and its own
fiber; no global normal-frame trivialization is chosen.

The results are conditional on positive radii and the declared normed-fiber
structure. They do not establish that a physical 4DHH carrier has this normal
bundle, that an exponential map is embedded, or that the physical readout
preserves these maps. Continuity, Lipschitz bounds, smoothness at the clamp
radius, and the source-to-geometry identification are not formalized here.
-/

namespace HsHVerification.NormalDiskBundleRetraction

variable {B : Type*} (F : B → Type*)
variable [∀ b, NormedAddCommGroup (F b)]
variable [∀ b, NormedSpace ℝ (F b)]

/-- Radially clamp a vector to the closed ball of radius R. -/
noncomputable def radialClamp {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (R : ℝ) (v : E) : E :=
  if ‖v‖ ≤ R then v else (R / ‖v‖) • v

lemma radialClamp_eq_self_of_norm_le {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (R : ℝ) (v : E) (h : ‖v‖ ≤ R) :
    radialClamp R v = v := by
  simp [radialClamp, h]

lemma radialClamp_eq_scaled_of_not_norm_le {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (R : ℝ) (v : E) (h : ¬ ‖v‖ ≤ R) :
    radialClamp R v = (R / ‖v‖) • v := by
  simp [radialClamp, h]

/-- The clamped vector has norm min ‖v‖ R, for nonnegative R. -/
lemma radialClamp_norm {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (R : ℝ) (v : E) (hR : 0 ≤ R) :
    ‖radialClamp R v‖ = min ‖v‖ R := by
  by_cases h : ‖v‖ ≤ R
  · simp [radialClamp, h]
  · have hlt : R < ‖v‖ := lt_of_not_ge h
    have hv : 0 < ‖v‖ := lt_of_le_of_lt hR hlt
    have hc : 0 ≤ R / ‖v‖ := div_nonneg hR (le_of_lt hv)
    calc
      ‖radialClamp R v‖ = ‖(R / ‖v‖) • v‖ := by
        simp [radialClamp, h]
      _ = |R / ‖v‖| * ‖v‖ := by
        rw [norm_smul, Real.norm_eq_abs]
      _ = R := by
        rw [abs_of_nonneg hc]
        field_simp [ne_of_gt hv]
      _ = min ‖v‖ R := by
        rw [min_eq_right (le_of_lt hlt)]

/-- Nested radial clamps compose: clamping first to b, then to a≤b,
is the same as clamping directly to a. -/
lemma radialClamp_comp {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (a b : ℝ) (v : E) (ha : 0 < a) (hb : 0 < b) (hab : a ≤ b) :
    radialClamp a (radialClamp b v) = radialClamp a v := by
  rcases eq_or_lt_of_le hab with hEq | hltAB
  · subst a
    have hnorm : ‖radialClamp b v‖ ≤ b := by
      rw [radialClamp_norm b v (le_of_lt hb)]
      exact min_le_right _ _
    exact radialClamp_eq_self_of_norm_le b (radialClamp b v) hnorm
  · by_cases h : ‖v‖ ≤ b
    · rw [radialClamp_eq_self_of_norm_le b v h]
    · have hlt : b < ‖v‖ := lt_of_not_ge h
      have hnorm : ‖radialClamp b v‖ = b := by
        rw [radialClamp_norm b v (le_of_lt hb)]
        exact min_eq_right (le_of_lt hlt)
      have houter : ¬ ‖radialClamp b v‖ ≤ a := by
        rw [hnorm]
        exact not_le_of_gt hltAB
      have hinner : ¬ ‖v‖ ≤ a :=
        not_le_of_gt (lt_trans hltAB hlt)
      calc
        radialClamp a (radialClamp b v)
            = (a / ‖radialClamp b v‖) • radialClamp b v :=
              radialClamp_eq_scaled_of_not_norm_le a _ houter
        _ = (a / b) • ((b / ‖v‖) • v) := by
              rw [hnorm, radialClamp_eq_scaled_of_not_norm_le b v h]
        _ = (a / ‖v‖) • v := by
              rw [smul_smul]
              congr 1
              field_simp [ne_of_gt hb, ne_of_gt (lt_trans hb hlt)]
        _ = radialClamp a v := by
              symm
              exact radialClamp_eq_scaled_of_not_norm_le a v hinner

/-- The closed disk bundle of a family of normed fibers and a radius function. -/
abbrev DiskBundle (r : B → ℝ) :=
  {p : Σ b : B, F b // ‖p.2‖ ≤ r p.1}

/-- Inclusion of nested disk bundles. -/
def diskBundleInclusion {r s : B → ℝ}
    (hrs : ∀ b, r b ≤ s b) (x : DiskBundle F r) :
    DiskBundle F s :=
  ⟨x.1, le_trans x.2 (hrs x.1.1)⟩

/-- Fiberwise radial retraction from the larger disk bundle to the smaller
one. The nesting hypothesis is part of the map's interface. -/
noncomputable def radialRetraction {r s : B → ℝ}
    (hr : ∀ b, 0 ≤ r b) (_hrs : ∀ b, r b ≤ s b)
    (x : DiskBundle F s) : DiskBundle F r :=
  ⟨⟨x.1.1, radialClamp (r x.1.1) x.1.2⟩, by
    rw [radialClamp_norm (r x.1.1) x.1.2 (hr x.1.1)]
    exact min_le_right _ _
  ⟩

/-- Retraction identity: P from the larger disk to the smaller disk,
composed with inclusion of the smaller disk, is the identity there. -/
theorem radialRetraction_restrict_id {r s : B → ℝ}
    (hr : ∀ b, 0 ≤ r b) (hrs : ∀ b, r b ≤ s b)
    (x : DiskBundle F r) :
    radialRetraction (F := F) hr hrs
      (diskBundleInclusion (F := F) hrs x) = x := by
  apply Subtype.ext
  rcases x with ⟨⟨b, v⟩, hv⟩
  change (⟨b, radialClamp (r b) v⟩ : Σ b : B, F b) = ⟨b, v⟩
  exact congrArg (fun w : F b => (⟨b, w⟩ : Σ b : B, F b))
    (radialClamp_eq_self_of_norm_le (r b) v hv)

/-- Composition law for three nested positive-radius disk bundles:
P from rj to ri composed with P from rk to rj equals P from rk to ri. -/
theorem radialRetraction_comp {ri rj rk : B → ℝ}
    (hri : ∀ b, 0 < ri b) (hrj : ∀ b, 0 < rj b)
    (hirj : ∀ b, ri b ≤ rj b) (hrjk : ∀ b, rj b ≤ rk b)
    (x : DiskBundle F rk) :
    radialRetraction (F := F) (fun b => le_of_lt (hri b)) hirj
      (radialRetraction (F := F) (fun b => le_of_lt (hrj b)) hrjk x)
      =
    radialRetraction (F := F) (fun b => le_of_lt (hri b))
      (fun b => le_trans (hirj b) (hrjk b)) x := by
  apply Subtype.ext
  rcases x with ⟨⟨b, v⟩, hv⟩
  change (⟨b, radialClamp (ri b) (radialClamp (rj b) v)⟩ :
      Σ b : B, F b) = ⟨b, radialClamp (ri b) v⟩
  exact congrArg (fun w : F b => (⟨b, w⟩ : Σ b : B, F b))
    (radialClamp_comp (ri b) (rj b) v (hri b) (hrj b) (hirj b))

/-- View the retraction as an endomap of the larger disk bundle by following
it with the inclusion. This is the correctly typed idempotent projection. -/
noncomputable def radialProjectionEndomap {r s : B → ℝ}
    (hr : ∀ b, 0 ≤ r b) (hrs : ∀ b, r b ≤ s b)
    (x : DiskBundle F s) : DiskBundle F s :=
  diskBundleInclusion (F := F) hrs (radialRetraction (F := F) hr hrs x)

/-- The induced endomap inclusion ∘ retraction on the larger disk bundle
is idempotent. -/
theorem radialProjectionEndomap_idempotent {r s : B → ℝ}
    (hr : ∀ b, 0 ≤ r b) (hrs : ∀ b, r b ≤ s b)
    (x : DiskBundle F s) :
    radialProjectionEndomap (F := F) hr hrs
      (radialProjectionEndomap (F := F) hr hrs x)
      =
    radialProjectionEndomap (F := F) hr hrs x := by
  unfold radialProjectionEndomap
  rw [radialRetraction_restrict_id (F := F) hr hrs
    (radialRetraction (F := F) hr hrs x)]

/-- A concrete obstruction to treating a radial retraction as an
equivalence: distinct points in the larger one-dimensional disk can
collapse to the same point in the smaller disk. This is a map-theoretic
counterexample in a normed fiber, not an identification of a physical H(s)H
carrier or evidence that a physical worldtube admits this disk-bundle model. -/
theorem radialProjection_not_injective_example :
    ∃ x y :
      DiskBundle (F := fun _ : Unit => ℝ) (fun _ => (3 : ℝ)),
      x ≠ y ∧
      radialProjectionEndomap (F := fun _ : Unit => ℝ)
        (fun _ : Unit => (by norm_num : (0 : ℝ) ≤ 1))
        (fun _ : Unit => (by norm_num : (1 : ℝ) ≤ 3)) x
      =
      radialProjectionEndomap (F := fun _ : Unit => ℝ)
        (fun _ : Unit => (by norm_num : (0 : ℝ) ≤ 1))
        (fun _ : Unit => (by norm_num : (1 : ℝ) ≤ 3)) y := by
  let x : DiskBundle (F := fun _ : Unit => ℝ) (fun _ => (3 : ℝ)) :=
    ⟨⟨(), 2⟩, by norm_num⟩
  let y : DiskBundle (F := fun _ : Unit => ℝ) (fun _ => (3 : ℝ)) :=
    ⟨⟨(), 3⟩, by norm_num⟩
  refine ⟨x, y, ?_, ?_⟩
  · intro h
    have hv := congrArg (fun z : DiskBundle
      (F := fun _ : Unit => ℝ) (fun _ => (3 : ℝ)) => z.1.2) h
    norm_num [x, y] at hv
  · unfold radialProjectionEndomap diskBundleInclusion radialRetraction
    apply Subtype.ext
    change (⟨(), radialClamp 1 2⟩ : Σ _ : Unit, ℝ)
      = ⟨(), radialClamp 1 3⟩
    norm_num [radialClamp]

#print axioms radialClamp_norm
#print axioms radialClamp_comp
#print axioms radialRetraction_restrict_id
#print axioms radialRetraction_comp
#print axioms radialProjectionEndomap_idempotent

/-- If a map on the larger disk bundle is injective, its restriction along
the inclusion of a smaller nested disk bundle is injective. This is the
map-theoretic direction needed to transfer an embedding to a smaller radius;
it assumes injectivity of the larger map and does not establish the geometric
tube-injectivity bound that might supply that premise. -/
theorem diskBundleInclusion_restricts_injective {r s : B → ℝ}
    (hrs : ∀ b, r b ≤ s b) {X : Type*}
    (Φ : DiskBundle F s → X) (hΦ : Function.Injective Φ) :
    Function.Injective (fun x : DiskBundle F r =>
      Φ (diskBundleInclusion (F := F) hrs x)) := by
  intro x y hxy
  apply Subtype.ext
  simpa [diskBundleInclusion] using
    congrArg (fun z : DiskBundle F s => z.1) (hΦ hxy)

/-- A noninjective map remains noninjective after postcomposition: its
identified pair cannot be separated by a later readout. -/
theorem not_injective_comp_of_not_injective {α β γ : Type*}
    (p : α → β) (Φ : β → γ)
    (hp : ¬ Function.Injective p) :
    ¬ Function.Injective (fun x => Φ (p x)) := by
  intro h
  apply hp
  intro x y hxy
  exact h (congrArg Φ hxy)

/-- The concrete one-dimensional radial projection already exhibited above
is noninjective as an endomap of the larger disk bundle. -/
theorem radialProjectionEndomap_not_injective :
    ¬ Function.Injective
      (radialProjectionEndomap (F := fun _ : Unit => ℝ)
        (fun _ : Unit => (by norm_num : (0 : ℝ) ≤ 1))
        (fun _ : Unit => (by norm_num : (1 : ℝ) ≤ 3))) := by
  intro h
  rcases radialProjection_not_injective_example with ⟨x, y, hxy, hP⟩
  exact hxy (h hP)

/-- No later map/readout can turn this particular many-to-one radial
projection into an injective map. This is an algebraic statement about the
declared projection, not a physical readout theorem. -/
theorem radialProjection_comp_not_injective {X : Type*}
    (Φ : DiskBundle (F := fun _ : Unit => ℝ) (fun _ => (3 : ℝ)) → X) :
    ¬ Function.Injective (fun x =>
      Φ (radialProjectionEndomap (F := fun _ : Unit => ℝ)
        (fun _ : Unit => (by norm_num : (0 : ℝ) ≤ 1))
        (fun _ : Unit => (by norm_num : (1 : ℝ) ≤ 3)) x)) := by
  exact not_injective_comp_of_not_injective
    (radialProjectionEndomap (F := fun _ : Unit => ℝ)
      (fun _ : Unit => (by norm_num : (0 : ℝ) ≤ 1))
      (fun _ : Unit => (by norm_num : (1 : ℝ) ≤ 3)))
    Φ radialProjectionEndomap_not_injective

#print axioms diskBundleInclusion_restricts_injective
#print axioms not_injective_comp_of_not_injective
#print axioms radialProjectionEndomap_not_injective
#print axioms radialProjection_comp_not_injective

#print axioms radialProjection_not_injective_example

end HsHVerification.NormalDiskBundleRetraction
