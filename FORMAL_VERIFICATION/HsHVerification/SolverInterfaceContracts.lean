import Mathlib

/-!
# Typed interface contracts for the geometric solver family

This module formalizes a narrow, source-backed integration control from
RUN 097-099:

* the Three-Spheres carrier channel consumes centers and a common radius;
* the Hagalaz comparison channel consumes separately supplied SO(4) frames;
* changing a frame while holding centers/radii fixed leaves the carrier input
  unchanged, while the relative-frame channel responds;
* exact endpoint-frame comparisons telescope around a closed three-state loop.

Sources:
* Nathan McKnight and collaborators, `HSH_RESOURCES/REDISCOVERED/rotoexpando_geometry_definition.tex`,
  2026-09-11, blob `5c21c6152482249e4432ded423b0040e70fc8b4f`: source-defined
  framed sphere and Hagalaz map, with Qᵢⱼ = Fⱼ Fᵢ⁻¹.
* `WORKSPACES/COMMON/MERIDIAN_HANDOFFS/RUN_097_THREE_SPHERES_COMMON_INTERFACE_INCORPORATION.md`
  blob `43c69c39274489fd7a4c446c8d6da2b07a834396`
* `RUN_098_SHARED_4D_PRIMITIVE_FIXTURE.md`
  blob `aca721aab0a15d25b235577a21fe5ae34871bcca`
* `COMPTROLLER_RUN_099_FRAME_ROTATION_INTERFACE_INVARIANCE.md`
  blob `a6fe17ce06733441027d2aa9e9929a10209737ca`

The canonical finite Hagalaz frame map Qᵢⱼ = Fⱼ Fᵢ⁻¹ is kept distinct from
the RUN 098/099 static endpoint comparison Fᵢᵀ Fⱼ. Neither is the
RUN 092 local generator/integration law. These results formalize only
static interface/control and finite similarity-map algebra. They do not
establish a physical H(s)H equivalence, a connection, path-dependent
holonomy, a moving-frame dynamics, or a nested-helix-to-framed-sphere map.
The closed endpoint-comparison product below is not a substitute for
path-ordered transport. Missing `rho`, connection, and holonomy values
remain explicit options rather than being synthesized from unrelated outputs.
-/

namespace HsHVerification.SolverInterfaceContracts

abbrev Vec4 := Fin 4 → ℝ
abbrev Mat4 := Matrix (Fin 4) (Fin 4) ℝ

/-- A determinant-one orthogonal frame in the declared Euclidean R⁴ basis. -/
def IsSO4 (F : Mat4) : Prop :=
  F.transpose * F = 1 ∧ F * F.transpose = 1 ∧ F.det = 1

/-- Relative endpoint-frame comparison, with the convention used in RUN 098-099. -/
def endpointFrameComparison (F G : Mat4) : Mat4 :=
  F.transpose * G

/-- Source-defined Hagalaz relative frame map: Qᵢⱼ = Fⱼ Fᵢ⁻¹.
For SO(4) frames, Fᵢ⁻¹ = Fᵢᵀ. This is deliberately distinct from
the static endpoint comparison Fᵢᵀ Fⱼ used in RUN 098/099. -/
def hagalazFrameMap (Fᵢ Fⱼ : Mat4) : Mat4 :=
  Fⱼ * Fᵢ.transpose

/-- Source-defined Hagalaz frame maps compose in the order
Qⱼₖ Qᵢⱼ = Qᵢₖ. -/
theorem hagalazFrameMap_compose
    (Fᵢ Fⱼ Fₖ : Mat4) (hⱼ : IsSO4 Fⱼ) :
    hagalazFrameMap Fⱼ Fₖ * hagalazFrameMap Fᵢ Fⱼ =
      hagalazFrameMap Fᵢ Fₖ := by
  rcases hⱼ with ⟨hⱼL, hⱼR, hⱼdet⟩
  unfold hagalazFrameMap
  calc
    (Fₖ * Fⱼ.transpose) * (Fⱼ * Fᵢ.transpose)
        = Fₖ * (Fⱼ.transpose * Fⱼ) * Fᵢ.transpose := by
            simp only [Matrix.mul_assoc]
    _ = Fₖ * 1 * Fᵢ.transpose := by rw [hⱼL]
    _ = Fₖ * Fᵢ.transpose := by simp

/-- The ordered relative-frame loop for three supplied SO(4) endpoint frames
is the identity. This is exact endpoint comparison/telescoping only. -/
theorem endpointFrameComparison_three_cycle (F₁ F₂ F₃ : Mat4)
    (h₁ : IsSO4 F₁) (h₂ : IsSO4 F₂) (h₃ : IsSO4 F₃) :
    endpointFrameComparison F₁ F₂ * endpointFrameComparison F₂ F₃ *
      endpointFrameComparison F₃ F₁ = 1 := by
  rcases h₁ with ⟨h₁L, h₁R, h₁det⟩
  rcases h₂ with ⟨h₂L, h₂R, h₂det⟩
  rcases h₃ with ⟨h₃L, h₃R, h₃det⟩
  unfold endpointFrameComparison
  calc
    (F₁.transpose * F₂) * (F₂.transpose * F₃) *
        (F₃.transpose * F₁)
      = F₁.transpose * (F₂ * F₂.transpose) *
          (F₃ * F₃.transpose) * F₁ := by
            simp only [Matrix.mul_assoc]
    _ = F₁.transpose * 1 * 1 * F₁ := by rw [h₂R, h₃R]
    _ = 1 := by simp [h₁L]

/-- If only the second supplied frame is right-composed with U, the
first relative-frame edge changes on its right by U. -/
theorem endpointFrameComparison_first_edge_after_middle_rotation
    (F₁ F₂ U : Mat4) :
    endpointFrameComparison F₁ (F₂ * U) =
      endpointFrameComparison F₁ F₂ * U := by
  simp [endpointFrameComparison, Matrix.mul_assoc]

/-- The next edge changes on its left by Uᵀ under the same middle-frame
right-composition. -/
theorem endpointFrameComparison_second_edge_after_middle_rotation
    (F₂ F₃ U : Mat4) :
    endpointFrameComparison (F₂ * U) F₃ =
      U.transpose * endpointFrameComparison F₂ F₃ := by
  simp [endpointFrameComparison, Matrix.transpose_mul, Matrix.mul_assoc]

/-- Solver-side geometry and frame-side data are intentionally distinct. -/
structure CarrierInput where
  centers : Fin 3 → Vec4
  commonRadius : ℝ

/-- Shared primitive data for the static RUN 098/099 control. Each state
keeps its own center, radius, and supplied SO(4) frame. -/
structure SharedPrimitive4 where
  centers : Fin 3 → Vec4
  radii : Fin 3 → ℝ
  positiveRadii : ∀ i, 0 < radii i
  frames : Fin 3 → Mat4
  framesSO4 : ∀ i, IsSO4 (frames i)

/-- The Three-Spheres input projection discards frames by contract. It is
available as an equal-radius carrier input only when equality is supplied. -/
def threeSpheresInput (p : SharedPrimitive4)
    (_hEqual : ∀ i, p.radii i = p.radii 0) : CarrierInput :=
  ⟨p.centers, p.radii 0⟩

/-- Replace supplied frames without changing the primitive center/radius
geometry. This represents a frame-only interface perturbation. -/
def reframe (p : SharedPrimitive4) (newFrames : Fin 3 → Mat4)
    (hNew : ∀ i, IsSO4 (newFrames i)) : SharedPrimitive4 :=
  ⟨p.centers, p.radii, p.positiveRadii, newFrames, hNew⟩

/-- Frame-only changes cannot alter the Three-Spheres input object because
that adapter consumes centers and the common radius only. This is an
interface-contract theorem, not a claim about uninspected runtime code. -/
theorem threeSpheresInput_frame_independent
    (p : SharedPrimitive4) (hEqual : ∀ i, p.radii i = p.radii 0)
    (newFrames : Fin 3 → Mat4) (hNew : ∀ i, IsSO4 (newFrames i)) :
    threeSpheresInput (reframe p newFrames hNew) hEqual =
      threeSpheresInput p hEqual := by
  rfl

/-- A typed Hagalaz relative edge keeps translation, scale, and the
source-defined frame map in separate fields; no one channel is inferred from another. -/
structure HagalazRelativeEdge where
  centerDelta : Vec4
  scaleRatio : ℝ
  frameMap : Mat4

/-- Derive a source-defined Hagalaz relative edge from the shared primitive. -/
noncomputable def hagalazRelativeEdge (p : SharedPrimitive4) (i j : Fin 3) :
    HagalazRelativeEdge :=
  ⟨fun k => p.centers j k - p.centers i k,
   p.radii j / p.radii i,
   hagalazFrameMap (p.frames i) (p.frames j)⟩

/-- Geometric/numerical statuses are separate channels. -/
inductive CarrierGeometryStatus
  | present
  | collapse
  | noRealCarrier
  | boundaryUnresolved
  | unresolved
  deriving DecidableEq, Repr

inductive CarrierNumericsStatus
  | certified
  | degraded
  | singular
  | failed
  deriving DecidableEq, Repr

/-- Solver-specific output. The circumradius r_c and residual carrier
radius rho are different quantities. Option fields preserve values that
the current implementation does not emit. -/
structure ThreeSpheresChannel where
  geometry : CarrierGeometryStatus
  numerics : CarrierNumericsStatus
  discriminantG : Option ℝ
  centerCircumradiusRC : Option ℝ
  residualCarrierRadiusRho : Option ℝ
  conditionNumberK : Option ℝ
  sigmaMinK : Option ℝ
  relativeResidual : Option ℝ

/-- A path-dependent connection and its ordered holonomy are optional,
independent data. Endpoint-frame telescoping does not fill either field. -/
structure TransportChannel where
  connection : Option (ℝ → Mat4)
  pathOrderedHolonomy : Option Mat4

/-- Minimal typed common envelope for a shared primitive and distinct
solver outputs. No projection, equivalence, or physical ontology is implied. -/
structure CommonRecord where
  primitive : SharedPrimitive4
  threeSpheres : ThreeSpheresChannel
  transport : TransportChannel

#print axioms hagalazFrameMap_compose
#print axioms endpointFrameComparison_three_cycle
#print axioms endpointFrameComparison_first_edge_after_middle_rotation
#print axioms endpointFrameComparison_second_edge_after_middle_rotation
#print axioms threeSpheresInput_frame_independent

end HsHVerification.SolverInterfaceContracts
