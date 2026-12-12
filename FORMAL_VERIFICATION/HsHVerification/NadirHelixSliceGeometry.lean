import Mathlib

/-!
# Source-fidelity geometry: affine time-slices and helical filaments

Primary descriptive sources:
* Nathan Direct, "DIMENSIONAL GRAVITY", conversation
  252d05c0-22ed-4ea2-a474-7966ab13145a, raw export blob
  2cea1924266418e19b825b95ae51e6b7cbace7e1, 2024-03-22.
  Relevant user messages include aaa28bd9-07f7-4740-b878-b485d4db44d0,
  aaa2269b-7eab-4781-9454-647098d6747f,
  aaa2d0b1-017d-453e-b95a-b23915f87d32, and
  aaa2a1cc-e884-4f6a-800f-8afc29ab221a.
* Nathan Direct, "Switching to English", conversation
  69ab6f13-b8f8-832e-8d71-528c15e11037, raw export blob
  dfdaec331846087af7daf0008eba431520a5b9ad, message
  f236e23d-0266-4be8-94f7-ead029c534b6, 2026-03-07.

The raw messages are descriptive; they do not state the equations below.
This module therefore proves conditional mathematical reconstructions only:

* An affine line in all-plus Fin 4 coordinates meets an affine hyperplane
  at exactly one parameter when its direction is transverse.
* A standard circular helix, with pitch defined as axial rise per complete
  revolution, has constant radial separation r from its axis when sliced
  by a plane normal to that axis. The slice phase rate is 2*pi*speed/pitch.

The all-plus affine model is not a claim that the physical SAT4D metric is
Euclidean. The 2025 SAT4D draft uses R^(3,1); no Wick-rotation,
signature-change, or projection map between those models is supplied here.
The affine hyperplane is a local flat-slice model, not a proof for a curved
timesheet. The helix is a 3D cross-section model, not the full 4D worldline.
-/

namespace HsHVerification.NadirHelixSliceGeometry

noncomputable section

/-- All-plus Euclidean pairing on four coordinates. -/
def dot4 (n x : Fin 4 → ℝ) : ℝ :=
  ∑ i : Fin 4, n i * x i

/-- An affine line in four-dimensional coordinate space. -/
def linePoint (x v : Fin 4 → ℝ) (t : ℝ) : Fin 4 → ℝ :=
  fun i => x i + t * v i

/-- The affine three-dimensional slice with normal n and offset c. -/
def onTimeSlice (n : Fin 4 → ℝ) (c : ℝ) (x : Fin 4 → ℝ) : Prop :=
  dot4 n x = c

/-- The slice coordinate varies affinely along the line. -/
lemma dot4_linePoint (n x v : Fin 4 → ℝ) (t : ℝ) :
    dot4 n (linePoint x v t) = dot4 n x + t * dot4 n v := by
  unfold dot4 linePoint
  calc
    (∑ i : Fin 4, n i * (x i + t * v i))
        = ∑ i : Fin 4, (n i * x i + t * (n i * v i)) := by
            refine Finset.sum_congr rfl ?_
            intro i hi
            ring
    _ = (∑ i : Fin 4, n i * x i) + t * (∑ i : Fin 4, n i * v i) := by
            rw [Finset.sum_add_distrib, ← Finset.mul_sum]

/-- The unique candidate parameter for a transverse line/hyperplane crossing. -/
def sliceParameter (n x v : Fin 4 → ℝ) (c : ℝ) : ℝ :=
  (c - dot4 n x) / dot4 n v

/-- A transverse affine line has an intersection with the affine time-slice. -/
theorem transverse_line_intersection_exists
    (n x v : Fin 4 → ℝ) (c : ℝ)
    (htrans : dot4 n v ≠ 0) :
    onTimeSlice n c (linePoint x v (sliceParameter n x v c)) := by
  unfold onTimeSlice sliceParameter
  rw [dot4_linePoint]
  field_simp [htrans]
  ring

/-- The transverse intersection parameter is unique. -/
theorem transverse_line_intersection_unique
    (n x v : Fin 4 → ℝ) (c t : ℝ)
    (htrans : dot4 n v ≠ 0)
    (ht : onTimeSlice n c (linePoint x v t)) :
    t = sliceParameter n x v c := by
  unfold onTimeSlice at ht
  unfold sliceParameter
  rw [dot4_linePoint] at ht
  have hmul : t * dot4 n v = c - dot4 n x := by
    linarith
  field_simp [htrans]
  linarith

/-- If the line direction is tangent to the slice, its slice coordinate is constant. -/
theorem tangent_line_has_constant_slice_coordinate
    (n x v : Fin 4 → ℝ) (t : ℝ)
    (htangent : dot4 n v = 0) :
    dot4 n (linePoint x v t) = dot4 n x := by
  rw [dot4_linePoint]
  simp [htangent]

/-- Circular helix about the z-axis; pitch is rise per full 2*pi turn. -/
def circularHelix (r pitch phase : ℝ) : ℝ × ℝ × ℝ :=
  (r * Real.cos phase, r * Real.sin phase,
    pitch * phase / (2 * Real.pi))

/-- Phase at which the helix reaches the horizontal slice z = z0. -/
def helixSlicePhase (pitch z0 : ℝ) : ℝ :=
  (2 * Real.pi * z0) / pitch

/-- The selected helix point lies in the same horizontal plane as its axis point. -/
theorem circularHelix_slice_z
    (r pitch z0 : ℝ) (hpitch : pitch ≠ 0) :
    (circularHelix r pitch (helixSlicePhase pitch z0)).2.2 = z0 := by
  change pitch * ((2 * Real.pi * z0) / pitch) / (2 * Real.pi) = z0
  have htwoPi : 2 * Real.pi ≠ 0 := by positivity
  field_simp [hpitch, htwoPi]

/-- Squared radial separation is r^2, independent of pitch and slice height. -/
theorem circularHelix_slice_radius_sq
    (r pitch z0 : ℝ) (_hpitch : pitch ≠ 0) :
    (circularHelix r pitch (helixSlicePhase pitch z0)).1 ^ 2
      + (circularHelix r pitch (helixSlicePhase pitch z0)).2.1 ^ 2
      = r ^ 2 := by
  change (r * Real.cos (helixSlicePhase pitch z0)) ^ 2
      + (r * Real.sin (helixSlicePhase pitch z0)) ^ 2 = r ^ 2
  have htrig := Real.sin_sq_add_cos_sq (helixSlicePhase pitch z0)
  calc
    (r * Real.cos (helixSlicePhase pitch z0)) ^ 2
        + (r * Real.sin (helixSlicePhase pitch z0)) ^ 2
      = r ^ 2 * (Real.cos (helixSlicePhase pitch z0) ^ 2
        + Real.sin (helixSlicePhase pitch z0) ^ 2) := by ring
    _ = r ^ 2 := by nlinarith [htrig]

/-- Phase rate of a slice moving axially at constant speed. -/
def movingSlicePhase (pitch z0 speed t : ℝ) : ℝ :=
  (2 * Real.pi * (z0 + speed * t)) / pitch

/-- The helix phase rate is 2*pi*speed/pitch; the radius theorem is separate. -/
theorem movingSlice_phase_rate
    (pitch z0 speed t1 t2 : ℝ)
    (hpitch : pitch ≠ 0) (htimes : t1 ≠ t2) :
    (movingSlicePhase pitch z0 speed t2
      - movingSlicePhase pitch z0 speed t1) / (t2 - t1)
      = (2 * Real.pi * speed) / pitch := by
  unfold movingSlicePhase
  field_simp [hpitch, htimes]
  ring


/-!
## Historical Universal Indicatrix configuration (2026-06-03)

The user-supplied attachment 2026/SAT CORE — UI CONFIG.txt (SAT archive
blob 6817caf68943593f31d72d51798e0ba4589624a4) gives the reconstruction
y(λ) = r(λ) R(λ) x₀, with R(λ) in SO(4), and the sphere equation
X'' + (X'' · X) X / R² = 0.

The attachment was supplied in conversation
6a1df069-4e14-4fdf-b580-dc219a2a7c0e (user message
f24acba6-3eac-4a08-bd61-49d174e59b6f). Its embedded authorship is
unresolved: this section tests historical assistant mathematics, not a
Nathan Direct equation or a physical premise.
-/

/-- The historical UI radial/rotation map y = r Q x₀. -/
def uiRadialRotation (r : ℝ)
    (Q : EuclideanSpace ℝ (Fin 4) ≃ₗᵢ[ℝ] EuclideanSpace ℝ (Fin 4))
    (x₀ : EuclideanSpace ℝ (Fin 4)) : EuclideanSpace ℝ (Fin 4) :=
  r • Q x₀

/-- An orthogonal factor changes direction but preserves norm; only the
scale factor changes radial distance. This does not prove universality
or an equation-to-equation transform. -/
theorem uiRadialRotation_norm
    (r : ℝ)
    (Q : EuclideanSpace ℝ (Fin 4) ≃ₗᵢ[ℝ] EuclideanSpace ℝ (Fin 4))
    (x₀ : EuclideanSpace ℝ (Fin 4)) :
    ‖uiRadialRotation r Q x₀‖ = |r| * ‖x₀‖ := by
  change ‖r • Q x₀‖ = |r| * ‖x₀‖
  rw [norm_smul, Q.norm_map, Real.norm_eq_abs]

/-- Historical UI geodesic equation as written:
a + ((a · x) / R²) x = 0. -/
def historicalUIGeodesicEquation
    (x a : Fin 4 → ℝ) (R : ℝ) : Prop :=
  ∀ i : Fin 4, a i + (dot4 a x / R ^ 2) * x i = 0

/-- Correct Euclidean-sphere geodesic equation:
a + (|v|² / R²) x = 0, with v = X' and a = X''. -/
def euclideanSphereGeodesicEquation
    (x v a : Fin 4 → ℝ) (R : ℝ) : Prop :=
  ∀ i : Fin 4, a i + (dot4 v v / R ^ 2) * x i = 0

/-- Under x · x = R² and the twice-differentiated sphere constraint
x · a = -v · v, the historical UI sign forces zero speed. Thus it
cannot describe a nonzero-speed curve on a round Euclidean sphere. -/
theorem historicalUIGeodesicEquation_forces_zero_speed
    (x v a : Fin 4 → ℝ) (R : ℝ)
    (hR : R ≠ 0)
    (hSphere : dot4 x x = R ^ 2)
    (hSecond : dot4 x a = - dot4 v v)
    (hUI : historicalUIGeodesicEquation x a R) :
    dot4 v v = 0 := by
  let c : ℝ := dot4 a x / R ^ 2
  have hUI' : ∀ i : Fin 4, a i + c * x i = 0 := by
    intro i
    simpa [c] using hUI i
  have hsum : dot4 x a + c * dot4 x x = 0 := by
    unfold dot4
    calc
      (∑ i : Fin 4, x i * a i) + c * (∑ i : Fin 4, x i * x i)
          = ∑ i : Fin 4, (x i * a i + c * (x i * x i)) := by
              rw [Finset.mul_sum, ← Finset.sum_add_distrib]
      _ = ∑ i : Fin 4, x i * (a i + c * x i) := by
              apply Finset.sum_congr rfl
              intro i hi
              ring
      _ = 0 := by simp [hUI']
  have hR2 : R ^ 2 ≠ 0 := pow_ne_zero 2 hR
  have hc : c * R ^ 2 = dot4 a x := by
    dsimp [c]
    field_simp [hR2]
  have hsum2 : dot4 x a + dot4 a x = 0 := by
    calc
      dot4 x a + dot4 a x = dot4 x a + c * R ^ 2 := by rw [hc]
      _ = 0 := by simpa [hSphere] using hsum
  have hsym : dot4 x a = dot4 a x := by
    unfold dot4
    apply Finset.sum_congr rfl
    intro i hi
    ring
  have hzero : dot4 x a = 0 := by
    rw [← hsym] at hsum2
    linarith
  rw [hSecond] at hzero
  linarith

/-- The corrected Euclidean-sphere equation implies the required
second-derivative constraint. -/
theorem euclideanSphereGeodesicEquation_satisfies_sphere_constraint
    (x v a : Fin 4 → ℝ) (R : ℝ)
    (hR : R ≠ 0)
    (hSphere : dot4 x x = R ^ 2)
    (hGeo : euclideanSphereGeodesicEquation x v a R) :
    dot4 x a = - dot4 v v := by
  let c : ℝ := dot4 v v / R ^ 2
  have hGeo' : ∀ i : Fin 4, a i + c * x i = 0 := by
    intro i
    simpa [c] using hGeo i
  have hsum : dot4 x a + c * dot4 x x = 0 := by
    unfold dot4
    calc
      (∑ i : Fin 4, x i * a i) + c * (∑ i : Fin 4, x i * x i)
          = ∑ i : Fin 4, (x i * a i + c * (x i * x i)) := by
              rw [Finset.mul_sum, ← Finset.sum_add_distrib]
      _ = ∑ i : Fin 4, x i * (a i + c * x i) := by
              apply Finset.sum_congr rfl
              intro i hi
              ring
      _ = 0 := by simp [hGeo']
  have hR2 : R ^ 2 ≠ 0 := pow_ne_zero 2 hR
  have hc : c * R ^ 2 = dot4 v v := by
    dsimp [c]
    field_simp [hR2]
  rw [hSphere] at hsum
  rw [hc] at hsum
  linarith

#print axioms uiRadialRotation_norm
#print axioms historicalUIGeodesicEquation_forces_zero_speed
#print axioms euclideanSphereGeodesicEquation_satisfies_sphere_constraint


#print axioms transverse_line_intersection_exists
#print axioms transverse_line_intersection_unique
#print axioms tangent_line_has_constant_slice_coordinate
#print axioms circularHelix_slice_z
#print axioms circularHelix_slice_radius_sq
#print axioms movingSlice_phase_rate

end

end HsHVerification.NadirHelixSliceGeometry
