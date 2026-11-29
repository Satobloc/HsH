import Mathlib

namespace HsHVerification.OrthogonalTangentSum

/-!
# Orthogonal tangent-vector sum: a conditional readout lemma

This module formalizes only the Euclidean vector consequences of the
source-described initial condition: two tangent vectors lie in orthogonal
two-planes, and their lengths are proportional to circle sizes in a 1:4
ratio.

The coordinate split below is one representative orthonormal basis for two
complementary orthogonal planes. It is not an embedding of either complete
torus-sphere system, and it does not define a transformation path, a
connection, a holonomy group, or a physical model.
-/

@[ext]
structure Vec4 where
  x : ℝ
  y : ℝ
  z : ℝ
  w : ℝ

/-- Coordinate addition in the chosen Euclidean four-space. -/
def add4 (u v : Vec4) : Vec4 :=
  ⟨u.x + v.x, u.y + v.y, u.z + v.z, u.w + v.w⟩

/-- Euclidean inner product in the chosen orthonormal coordinate basis. -/
def dot4 (u v : Vec4) : ℝ :=
  u.x * v.x + u.y * v.y + u.z * v.z + u.w * v.w

/-- Squared Euclidean length; no square-root or physical scale is assumed. -/
def normSq4 (u : Vec4) : ℝ := dot4 u u

/-- First coordinate two-plane, spanned by the x and y axes. -/
def planeA (u : Vec4) : Prop := u.z = 0 ∧ u.w = 0

/-- Second coordinate two-plane, orthogonal to planeA. -/
def planeB (v : Vec4) : Prop := v.x = 0 ∧ v.y = 0

/-- Projection onto planeA in this fixed, known coordinate splitting. -/
def projectA (v : Vec4) : Vec4 := ⟨v.x, v.y, 0, 0⟩

/-- Projection onto planeB in this fixed, known coordinate splitting. -/
def projectB (v : Vec4) : Vec4 := ⟨0, 0, v.z, v.w⟩

/-- Tangent vectors in the two orthogonal coordinate planes have zero inner product. -/
theorem dot4_eq_zero_of_orthogonal_planes
    (u v : Vec4) (hu : planeA u) (hv : planeB v) :
    dot4 u v = 0 := by
  change u.z = 0 ∧ u.w = 0 at hu
  change v.x = 0 ∧ v.y = 0 at hv
  rcases hu with ⟨huz, huw⟩
  rcases hv with ⟨hvx, hvy⟩
  simp [dot4, huz, huw, hvx, hvy]

/-- The squared-length expansion for a sum of two four-vectors. -/
theorem normSq4_add (u v : Vec4) :
    normSq4 (add4 u v) =
      normSq4 u + normSq4 v + 2 * dot4 u v := by
  cases u
  cases v
  simp [normSq4, dot4, add4]
  ring

/-- Pythagoras for the sum readout when the two vectors are orthogonal. -/
theorem normSq4_add_of_orthogonal
    (u v : Vec4) (horth : dot4 u v = 0) :
    normSq4 (add4 u v) = normSq4 u + normSq4 v := by
  rw [normSq4_add, horth]
  ring

/--
If the two vector lengths are k and 4k and their directions are orthogonal,
the squared length of their sum is 17 k². The unknown common proportionality
scale k is retained; no absolute radius is invented.
-/
theorem ratio_one_four_sum_sq
    (u v : Vec4) (k : ℝ)
    (horth : dot4 u v = 0)
    (hu : normSq4 u = k ^ 2)
    (hv : normSq4 v = (4 * k) ^ 2) :
    normSq4 (add4 u v) = 17 * k ^ 2 := by
  calc
    normSq4 (add4 u v) = normSq4 u + normSq4 v :=
      normSq4_add_of_orthogonal u v horth
    _ = k ^ 2 + (4 * k) ^ 2 := by rw [hu, hv]
    _ = 17 * k ^ 2 := by ring

/-- The source-described 1:4 result in the chosen fixed orthogonal-plane model. -/
theorem ratio_one_four_of_planes
    (u v : Vec4) (k : ℝ)
    (huPlane : planeA u) (hvPlane : planeB v)
    (huNorm : normSq4 u = k ^ 2)
    (hvNorm : normSq4 v = (4 * k) ^ 2) :
    normSq4 (add4 u v) = 17 * k ^ 2 := by
  exact ratio_one_four_sum_sq u v k
    (dot4_eq_zero_of_orthogonal_planes u v huPlane hvPlane)
    huNorm hvNorm

/-- Projection of a sum back to the first plane recovers its first component. -/
theorem projectA_add
    (u v : Vec4) (hu : planeA u) (hv : planeB v) :
    projectA (add4 u v) = u := by
  change u.z = 0 ∧ u.w = 0 at hu
  change v.x = 0 ∧ v.y = 0 at hv
  rcases hu with ⟨huz, huw⟩
  rcases hv with ⟨hvx, hvy⟩
  ext <;> simp [projectA, add4, huz, huw, hvx, hvy]

/-- Projection of a sum back to the second plane recovers its second component. -/
theorem projectB_add
    (u v : Vec4) (hu : planeA u) (hv : planeB v) :
    projectB (add4 u v) = v := by
  change u.z = 0 ∧ u.w = 0 at hu
  change v.x = 0 ∧ v.y = 0 at hv
  rcases hu with ⟨huz, huw⟩
  rcases hv with ⟨hvx, hvy⟩
  ext <;> simp [projectB, add4, huz, huw, hvx, hvy]

/--
With both orthogonal planes fixed and known, the sum has a unique decomposition:
the two coordinate projections recover the original pair.
-/
theorem sum_decomposition_unique
    (u₁ u₂ v₁ v₂ : Vec4)
    (hu₁ : planeA u₁) (hv₁ : planeB v₁)
    (hu₂ : planeA u₂) (hv₂ : planeB v₂)
    (h : add4 u₁ v₁ = add4 u₂ v₂) :
    u₁ = u₂ ∧ v₁ = v₂ := by
  constructor
  · have hA := congrArg projectA h
    rw [projectA_add u₁ v₁ hu₁ hv₁,
        projectA_add u₂ v₂ hu₂ hv₂] at hA
    exact hA
  · have hB := congrArg projectB h
    rw [projectB_add u₁ v₁ hu₁ hv₁,
        projectB_add u₂ v₂ hu₂ hv₂] at hB
    exact hB

/-- The unrestricted pair-to-sum map. -/
def sumPair (p : Vec4 × Vec4) : Vec4 := add4 p.1 p.2

/--
Without plane labels or a fixed decomposition, the unrestricted pair-to-sum
map is not injective. This does not contradict sum_decomposition_unique:
the latter supplies the missing fixed-plane constraints.
-/
theorem sumPair_not_injective : ¬ Function.Injective sumPair := by
  intro hinj
  let zero : Vec4 := ⟨0, 0, 0, 0⟩
  let e : Vec4 := ⟨1, 0, 0, 0⟩
  let negE : Vec4 := ⟨-1, 0, 0, 0⟩
  have hsum : sumPair (zero, zero) = sumPair (e, negE) := by
    ext <;> simp [sumPair, add4, zero, e, negE]
  have hne : (zero, zero) ≠ (e, negE) := by
    intro h
    have hx : (0 : ℝ) = 1 := by
      simpa [zero, e] using
        congrArg (fun p : Vec4 × Vec4 => p.1.x) h
    norm_num at hx
  exact hne (hinj hsum)

#print axioms normSq4_add
#print axioms ratio_one_four_of_planes
#print axioms projectA_add
#print axioms projectB_add
#print axioms sum_decomposition_unique
#print axioms sumPair_not_injective

end HsHVerification.OrthogonalTangentSum

/-- Executable normalized 1:4 coordinate sanity check; not physical data. -/
#eval normSq4 (add4 ⟨1, 0, 0, 0⟩ ⟨0, 0, 4, 0⟩)
