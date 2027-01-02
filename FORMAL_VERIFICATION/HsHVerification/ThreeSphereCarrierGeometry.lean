import Mathlib

/-!
# Three equal S³ shells in R⁴: exact common-carrier geometry

Source lineage:
* Standard control `SPHERE4QC.txt`, SAT archive main at commit
  `91ea7f75da65ae6c5e9af24c105fd7ea0065d999`, blob
  `b7f35e2e6740c75ad25e0072627451327f2d478a`.
* RUN 083 equilateral collapse control and RUN 084 arbitrary-triangle
  equal-S³ carrier-margin derivation (HsH main sources).
* RUN 085 typed geometry/numerical-status separation.

For three equal-radius shells centered at non-collinear points
`c₁,c₂,c₃ ∈ R⁴`, let `o` be their circumcenter in the affine center
triangle and `r_c = ‖o-c₁‖`. Subtracting the shell equations gives
the exact common-locus reduction:
`x=o+w`, with `w` orthogonal to both center-triangle directions and
`‖w‖² = R²-r_c²`.

In R⁴, non-collinearity makes that normal space two-dimensional, so
the nonnegative-radius level set is a circle (a point at zero radius);
negative margin means no real common carrier. This module formalizes the
algebraic locus reduction and the exact signed margin. It does not currently
formalize the dimension/rank theorem for the normal space, floating-point
Gram certification, the continuation/bracket event policy, or any physical
H(s)H identification. Numerical certification and collapse-event status
remain separate from this exact geometric statement.
-/

namespace HsHVerification.ThreeSphereCarrierGeometry

/-- Coordinate vector in the Euclidean four-space used by the Three-Spheres
standard control. -/
structure Vec4 where
  x₁ : ℝ
  x₂ : ℝ
  x₃ : ℝ
  x₄ : ℝ

def add4 (x y : Vec4) : Vec4 :=
  ⟨x.x₁ + y.x₁, x.x₂ + y.x₂, x.x₃ + y.x₃, x.x₄ + y.x₄⟩

def sub4 (x y : Vec4) : Vec4 :=
  ⟨x.x₁ - y.x₁, x.x₂ - y.x₂, x.x₃ - y.x₃, x.x₄ - y.x₄⟩

def smul4 (a : ℝ) (x : Vec4) : Vec4 :=
  ⟨a * x.x₁, a * x.x₂, a * x.x₃, a * x.x₄⟩

/-- Euclidean dot product and squared norm in R⁴. -/
def dot4 (x y : Vec4) : ℝ :=
  x.x₁ * y.x₁ + x.x₂ * y.x₂ + x.x₃ * y.x₃ + x.x₄ * y.x₄

def normSq4 (x : Vec4) : ℝ := dot4 x x

lemma dot4_comm (x y : Vec4) : dot4 x y = dot4 y x := by
  cases x
  cases y
  simp [dot4]
  ring

lemma dot4_add_left (x y z : Vec4) :
    dot4 (add4 x y) z = dot4 x z + dot4 y z := by
  cases x
  cases y
  cases z
  simp [dot4, add4]
  ring

lemma dot4_add_right (x y z : Vec4) :
    dot4 x (add4 y z) = dot4 x y + dot4 x z := by
  calc
    dot4 x (add4 y z) = dot4 (add4 y z) x := dot4_comm _ _
    _ = dot4 y x + dot4 z x := dot4_add_left _ _ _
    _ = dot4 x y + dot4 x z := by rw [dot4_comm y x, dot4_comm z x]

lemma dot4_sub_left (x y z : Vec4) :
    dot4 (sub4 x y) z = dot4 x z - dot4 y z := by
  cases x
  cases y
  cases z
  simp [dot4, sub4]
  ring

lemma dot4_sub_right (x y z : Vec4) :
    dot4 x (sub4 y z) = dot4 x y - dot4 x z := by
  calc
    dot4 x (sub4 y z) = dot4 (sub4 y z) x := dot4_comm _ _
    _ = dot4 y x - dot4 z x := dot4_sub_left _ _ _
    _ = dot4 x y - dot4 x z := by rw [dot4_comm y x, dot4_comm z x]

lemma dot4_smul_left (a : ℝ) (x y : Vec4) :
    dot4 (smul4 a x) y = a * dot4 x y := by
  cases x
  cases y
  simp [dot4, smul4]
  ring

lemma dot4_smul_right (a : ℝ) (x y : Vec4) :
    dot4 x (smul4 a y) = a * dot4 x y := by
  calc
    dot4 x (smul4 a y) = dot4 (smul4 a y) x := dot4_comm _ _
    _ = a * dot4 y x := dot4_smul_left _ _ _
    _ = a * dot4 x y := by rw [dot4_comm y x]

lemma normSq4_add (x y : Vec4) :
    normSq4 (add4 x y) =
      normSq4 x + 2 * dot4 x y + normSq4 y := by
  unfold normSq4
  calc
    dot4 (add4 x y) (add4 x y)
        = dot4 x (add4 x y) + dot4 y (add4 x y) := dot4_add_left _ _ _
    _ = dot4 x x + dot4 x y + (dot4 y x + dot4 y y) := by
          rw [dot4_add_right, dot4_add_right]
    _ = dot4 x x + 2 * dot4 x y + dot4 y y := by
          rw [dot4_comm y x]
          ring

lemma normSq4_sub (x y : Vec4) :
    normSq4 (sub4 x y) =
      normSq4 x - 2 * dot4 x y + normSq4 y := by
  cases x
  cases y
  simp [normSq4, dot4, sub4]
  ring

lemma sub4_decompose (x o c : Vec4) :
    sub4 x c = add4 (sub4 x o) (sub4 o c) := by
  cases x
  cases o
  cases c
  simp [sub4, add4] <;> ring

lemma sub4_sub4 (x y z : Vec4) :
    sub4 x z = sub4 (sub4 x y) (sub4 z y) := by
  cases x
  cases y
  cases z
  simp [sub4] <;> ring

/-- A circumcenter witness in the affine plane of the three shell centers.
The coefficients explicitly certify that the center lies in that plane. -/
structure CircumcenterWitness (c₁ c₂ c₃ : Vec4) where
  center : Vec4
  α : ℝ
  β : ℝ
  center_in_plane :
    sub4 center c₁ =
      add4 (smul4 α (sub4 c₂ c₁)) (smul4 β (sub4 c₃ c₁))
  equidistant₂ :
    normSq4 (sub4 center c₁) = normSq4 (sub4 center c₂)
  equidistant₃ :
    normSq4 (sub4 center c₁) = normSq4 (sub4 center c₃)

/-- The common locus of three equal-radius 3-spheres in R⁴. -/
def CommonSphereLocus (c₁ c₂ c₃ : Vec4) (R : ℝ) (x : Vec4) : Prop :=
  normSq4 (sub4 x c₁) = R ^ 2 ∧
  normSq4 (sub4 x c₂) = R ^ 2 ∧
  normSq4 (sub4 x c₃) = R ^ 2

/-- Exact reduction of three equal-radius shell equations to a residual
sphere in the plane orthogonal to the center triangle.

When the center differences are linearly independent, the orthogonal
complement is two-dimensional and this residual sphere is precisely the
common S¹ carrier. -/
theorem commonSphereLocus_iff_normal_offset
    (c₁ c₂ c₃ x : Vec4) (R : ℝ)
    (o : CircumcenterWitness c₁ c₂ c₃) :
    CommonSphereLocus c₁ c₂ c₃ R x ↔
      dot4 (sub4 x o.center) (sub4 c₂ c₁) = 0 ∧
      dot4 (sub4 x o.center) (sub4 c₃ c₁) = 0 ∧
      normSq4 (sub4 x o.center) =
        R ^ 2 - normSq4 (sub4 o.center c₁) := by
  let w := sub4 x o.center
  let a := sub4 o.center c₁
  let u := sub4 c₂ c₁
  let v := sub4 c₃ c₁
  have hx₁ : sub4 x c₁ = add4 w a := by
    simpa [w, a] using sub4_decompose x o.center c₁
  have hx₂ : sub4 x c₂ = sub4 (sub4 x c₁) u := by
    simpa [u] using sub4_sub4 x c₁ c₂
  have hx₃ : sub4 x c₃ = sub4 (sub4 x c₁) v := by
    simpa [v] using sub4_sub4 x c₁ c₃
  have ho₂ : sub4 o.center c₂ = sub4 a u := by
    simpa [a, u] using sub4_sub4 o.center c₁ c₂
  have ho₃ : sub4 o.center c₃ = sub4 a v := by
    simpa [a, v] using sub4_sub4 o.center c₁ c₃
  constructor
  · rintro ⟨h₁, h₂, h₃⟩
    have h₂dist :
        normSq4 (sub4 (sub4 x c₁) u) = normSq4 (sub4 x c₁) := by
      rw [← hx₂]
      exact h₂.trans h₁.symm
    have h₃dist :
        normSq4 (sub4 (sub4 x c₁) v) = normSq4 (sub4 x c₁) := by
      rw [← hx₃]
      exact h₃.trans h₁.symm
    have h₂center : normSq4 (sub4 a u) = normSq4 a := by
      rw [← ho₂]
      exact o.equidistant₂.symm
    have h₃center : normSq4 (sub4 a v) = normSq4 a := by
      rw [← ho₃]
      exact o.equidistant₃.symm
    rw [normSq4_sub] at h₂dist h₃dist h₂center h₃center
    rw [hx₁, dot4_add_left] at h₂dist h₃dist
    have hu : dot4 w u = 0 := by nlinarith [h₂dist, h₂center]
    have hv : dot4 w v = 0 := by nlinarith [h₃dist, h₃center]
    have hwa : dot4 w a = 0 := by
      change dot4 w (sub4 o.center c₁) = 0
      rw [o.center_in_plane]
      simp [dot4_add_right, dot4_smul_right, hu, hv]
    have h₁' : normSq4 (add4 w a) = R ^ 2 := by
      rw [← hx₁]
      exact h₁
    rw [normSq4_add, hwa] at h₁'
    refine ⟨hu, hv, ?_⟩
    nlinarith [h₁']
  · rintro ⟨hu, hv, hmargin⟩
    have hwa : dot4 w a = 0 := by
      rw [o.center_in_plane]
      simp [dot4_add_right, dot4_smul_right, hu, hv]
    have hwo₂ : dot4 w (sub4 o.center c₂) = 0 := by
      rw [ho₂, dot4_sub_right, hwa, hu]
      ring
    have hwo₃ : dot4 w (sub4 o.center c₃) = 0 := by
      rw [ho₃, dot4_sub_right, hwa, hv]
      ring
    have h₁ : normSq4 (sub4 x c₁) = R ^ 2 := by
      rw [hx₁, normSq4_add, hwa]
      nlinarith [hmargin]
    have hx₂' : sub4 x c₂ = add4 w (sub4 o.center c₂) := by
      simpa [w] using sub4_decompose x o.center c₂
    have hx₃' : sub4 x c₃ = add4 w (sub4 o.center c₃) := by
      simpa [w] using sub4_decompose x o.center c₃
    have h₂ : normSq4 (sub4 x c₂) = R ^ 2 := by
      rw [hx₂', normSq4_add, hwo₂, ← o.equidistant₂]
      nlinarith [hmargin]
    have h₃ : normSq4 (sub4 x c₃) = R ^ 2 := by
      rw [hx₃', normSq4_add, hwo₃, ← o.equidistant₃]
      nlinarith [hmargin]
    exact ⟨h₁, h₂, h₃⟩

/-- The exact squared carrier margin. It is not a numerical confidence or
collapse-event certificate. -/
def carrierMarginSquared (R r_c : ℝ) : ℝ := R ^ 2 - r_c ^ 2

/-- The analytic carrier radius when the exact margin is nonnegative. -/
noncomputable def carrierRadius (R r_c : ℝ) : ℝ :=
  Real.sqrt (carrierMarginSquared R r_c)

theorem carrierRadius_sq (R r_c : ℝ)
    (hmargin : 0 ≤ carrierMarginSquared R r_c) :
    carrierRadius R r_c ^ 2 = carrierMarginSquared R r_c := by
  simp [carrierRadius, Real.sq_sqrt hmargin]

/-- Exact signed-margin classification. This does not implement the
numerical certification or certified sign-changing bracket policy. -/
inductive ExactMarginClass
  | positive
  | zero
  | negative
  deriving DecidableEq, Repr

noncomputable def classifyExactMargin (m : ℝ) : ExactMarginClass :=
  if 0 < m then .positive else if m = 0 then .zero else .negative

theorem classifyExactMargin_positive (m : ℝ) (h : 0 < m) :
    classifyExactMargin m = .positive := by
  simp [classifyExactMargin, h]

theorem classifyExactMargin_zero (m : ℝ) (h : m = 0) :
    classifyExactMargin m = .zero := by
  simp [classifyExactMargin, h]

theorem classifyExactMargin_negative (m : ℝ) (h : m < 0) :
    classifyExactMargin m = .negative := by
  have hnot : ¬ 0 < m := not_lt_of_ge (le_of_lt h)
  have hne : m ≠ 0 := ne_of_lt h
  simp [classifyExactMargin, hnot, hne]

theorem carrierMargin_pos_iff (R r_c : ℝ)
    (hR : 0 < R) (hrc : 0 ≤ r_c) :
    0 < carrierMarginSquared R r_c ↔ r_c < R := by
  have hsum : 0 < R + r_c := add_pos_of_pos_of_nonneg hR hrc
  have hfactor : carrierMarginSquared R r_c = (R - r_c) * (R + r_c) := by
    unfold carrierMarginSquared
    ring
  constructor
  · intro hm
    by_contra hnot
    have hle : R ≤ r_c := le_of_not_gt hnot
    have hnonpos : (R - r_c) * (R + r_c) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hle) (le_of_lt hsum)
    rw [← hfactor] at hnonpos
    linarith
  · intro hlt
    rw [hfactor]
    exact mul_pos (sub_pos.mpr hlt) hsum

theorem carrierMargin_zero_iff (R r_c : ℝ)
    (hR : 0 < R) (hrc : 0 ≤ r_c) :
    carrierMarginSquared R r_c = 0 ↔ r_c = R := by
  have hsum : 0 < R + r_c := add_pos_of_pos_of_nonneg hR hrc
  have hfactor : carrierMarginSquared R r_c = (R - r_c) * (R + r_c) := by
    unfold carrierMarginSquared
    ring
  constructor
  · intro hm
    rw [hfactor] at hm
    rcases mul_eq_zero.mp hm with hdiff | hsumZero
    · linarith
    · exact False.elim (ne_of_gt hsum hsumZero)
  · intro h
    rw [h]
    unfold carrierMarginSquared
    ring

theorem carrierMargin_neg_iff (R r_c : ℝ)
    (hR : 0 < R) (hrc : 0 ≤ r_c) :
    carrierMarginSquared R r_c < 0 ↔ R < r_c := by
  have hsum : 0 < R + r_c := add_pos_of_pos_of_nonneg hR hrc
  have hfactor : carrierMarginSquared R r_c = (R - r_c) * (R + r_c) := by
    unfold carrierMarginSquared
    ring
  constructor
  · intro hm
    by_contra hnot
    have hle : r_c ≤ R := le_of_not_gt hnot
    have hnonneg : 0 ≤ (R - r_c) * (R + r_c) :=
      mul_nonneg (sub_nonneg.mpr hle) (le_of_lt hsum)
    rw [← hfactor] at hnonneg
    linarith
  · intro hlt
    rw [hfactor]
    exact mul_neg_of_neg_of_pos (sub_neg.mpr hlt) hsum

#print axioms commonSphereLocus_iff_normal_offset
#print axioms carrierRadius_sq
#print axioms carrierMargin_pos_iff
#print axioms carrierMargin_zero_iff
#print axioms carrierMargin_neg_iff

end HsHVerification.ThreeSphereCarrierGeometry
