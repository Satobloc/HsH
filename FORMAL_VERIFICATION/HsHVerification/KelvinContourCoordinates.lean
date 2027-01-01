import Mathlib

/-!
# Kelvin-vortex contour coordinates

Source context: Barckicke, Falcon & Gissinger, "Kelvin wave propagation
along vortex cores", Nature Physics 22 (2026), DOI
10.1038/s41567-026-03175-w; data DOI 10.6084/m9.figshare.30903347.

The experimental paper defines eta = (rPlus - rMinus)/2 and
a = (rPlus + rMinus)/2 from two measured contour branches. This module
formalizes only the reversible linear coordinate map and the induced
2x2 covariance algebra. It does not read the raw dataset, reconstruct
the camera projection, or identify the experiment with an H(s)H worldtube.
-/

namespace HsHVerification.KelvinContourCoordinates

/-- Two measured contour radii (rPlus, rMinus) mapped to
axis displacement eta and mean core radius a. -/
noncomputable def contourBranchesToModes (r : ℝ × ℝ) : ℝ × ℝ :=
  ((r.1 - r.2) / 2, (r.1 + r.2) / 2)

/-- Inverse map: recover the two contour radii from (eta, a). -/
def modesToContourBranches (m : ℝ × ℝ) : ℝ × ℝ :=
  (m.2 + m.1, m.2 - m.1)

theorem modesToContourBranches_left_inverse (r : ℝ × ℝ) :
    modesToContourBranches (contourBranchesToModes r) = r := by
  rcases r with ⟨rPlus, rMinus⟩
  apply Prod.ext <;>
    simp [contourBranchesToModes, modesToContourBranches]

theorem contourBranchesToModes_right_inverse (m : ℝ × ℝ) :
    contourBranchesToModes (modesToContourBranches m) = m := by
  rcases m with ⟨eta, a⟩
  apply Prod.ext <;>
    simp [contourBranchesToModes, modesToContourBranches] <;>
    ring

/-- Covariance tuple (Var rPlus, Var rMinus, Cov(rPlus,rMinus))
mapped to (Var eta, Var a, Cov(eta,a)). The input covariance is
symmetric, so the same cross-covariance occurs in both off-diagonal
positions of the raw 2x2 covariance matrix. -/
noncomputable def contourCovarianceToModes (vPlus vMinus cov : ℝ) : ℝ × (ℝ × ℝ) :=
  ((vPlus + vMinus - 2 * cov) / 4,
   ((vPlus + vMinus + 2 * cov) / 4, (vPlus - vMinus) / 4))

/-- Equal-variance, uncorrelated raw contour errors remain uncorrelated
in (eta,a), with each output variance halved. This is covariance algebra,
not a claim of statistical independence. -/
theorem equal_variance_uncorrelated_covariance (v : ℝ) :
    contourCovarianceToModes v v 0 = (v / 2, (v / 2, 0)) := by
  simp [contourCovarianceToModes] <;> ring

#print axioms modesToContourBranches_left_inverse
#print axioms contourBranchesToModes_right_inverse
#print axioms equal_variance_uncorrelated_covariance

end HsHVerification.KelvinContourCoordinates
