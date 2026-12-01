import Mathlib

/-!
# Restricted geometric projection and readout composition

This module formalizes a sufficient condition for a geometric representation
map to preserve predictions. The projection has an explicit admissible domain;
the extended geometry must land in that domain; the geometry diagram must
commute; and the extended readout must factor through the projection.

This is assistant-reconstructed architecture mathematics motivated by the
missing-map inventory in HsH issue #2919 and the prediction-family result in
PR #2914. No H(s)H physical map, measurement, dataset, or equation is supplied
or instantiated here.
-/

namespace HsHVerification.PredictionGeometrySeparation

/-- A projection whose domain of definition is explicit. -/
structure RestrictedProjection (G1 G0 : Type*) where
  admissible : Set G1
  project : {g : G1 // g ∈ admissible} → G0

/-- The extended readout factors through the declared restricted projection. -/
def ReadoutFactorsThrough
    {G0 G1 Y : Type*}
    (projection : RestrictedProjection G1 G0)
    (readout0 : G0 → Y)
    (readout1 : G1 → Y) : Prop :=
  ∀ g (hg : g ∈ projection.admissible),
    readout1 g = readout0 (projection.project ⟨g, hg⟩)

/-- If the extended geometry lies in the projection's declared domain,
the geometry diagram commutes, and the extended readout factors through that
projection, then baseline and extended predictions agree.

This is a sufficiency theorem only. It does not assert that any such
projection, domain, parameter map, or readout factorization exists for H(s)H. -/
theorem restricted_projection_diagram_implies_prediction_agreement
    {Theta0 Theta1 G0 G1 Y : Type*}
    (parameterMap : Theta0 → Theta1)
    (geometry0 : Theta0 → G0)
    (geometry1 : Theta1 → G1)
    (projection : RestrictedProjection G1 G0)
    (readout0 : G0 → Y)
    (readout1 : G1 → Y)
    (hAdmissible : ∀ theta,
      geometry1 (parameterMap theta) ∈ projection.admissible)
    (hGeometry : ∀ theta,
      projection.project
        ⟨geometry1 (parameterMap theta), hAdmissible theta⟩ =
          geometry0 theta)
    (hReadout : ReadoutFactorsThrough projection readout0 readout1) :
    ∀ theta,
      readout1 (geometry1 (parameterMap theta)) =
        readout0 (geometry0 theta) := by
  intro theta
  calc
    readout1 (geometry1 (parameterMap theta)) =
        readout0 (projection.project
          ⟨geometry1 (parameterMap theta), hAdmissible theta⟩) :=
      hReadout _ (hAdmissible theta)
    _ = readout0 (geometry0 theta) :=
      congrArg readout0 (hGeometry theta)

#print axioms restricted_projection_diagram_implies_prediction_agreement

end HsHVerification.PredictionGeometrySeparation
