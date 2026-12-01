import Mathlib

/-!
# Prediction agreement is not geometric projection

This module supplies a typed interface for a restricted geometric projection
and proves that geometric commutation plus readout factorization is sufficient
for prediction agreement.

It also gives a finite, purely logical counterexample to the converse:
two models can have identical readouts while no projection makes their
geometric parameterizations commute. The finite types below are a minimal
counterexample to an implication; they are not a physical fixture, measured
system, synthetic dataset, or H(s)H model.

The module is assistant-reconstructed architecture mathematics, motivated by
the distinction recorded in HsH issue #2919 between prediction-family
inclusion and geometric nesting. It supplies no physical map or premise.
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
the geometric diagram commutes, and the readout factors through that
projection, then the baseline and extended predictions agree.

This is a sufficiency theorem. It does not assert that any such projection,
domain, parameter map, or readout factorization exists for H(s)H. -/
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

/-! ## Counterexample to the converse

The baseline geometry distinguishes two parameters. The extended geometry
collapses them to one point, while both readouts erase that distinction.
Predictions therefore agree, but no map from the extended geometry can
recover the baseline geometry on both parameters.
-/

def toyParameterMap : Bool → Bool := fun theta => theta
def toyGeometry0 : Bool → Bool := fun theta => theta
def toyGeometry1 : Bool → Unit := fun _ => ()
def toyReadout0 : Bool → Unit := fun _ => ()
def toyReadout1 : Unit → Unit := fun _ => ()

/-- The two toy readouts agree for every parameter. -/
theorem toy_prediction_agreement :
    ∀ theta,
      toyReadout1 (toyGeometry1 (toyParameterMap theta)) =
        toyReadout0 (toyGeometry0 theta) := by
  intro theta
  rfl

/-- Despite prediction agreement, no geometric projection makes the
parameterized geometries commute. -/
theorem toy_no_commuting_geometric_projection :
    ¬ ∃ projection : Unit → Bool,
      ∀ theta,
        projection (toyGeometry1 (toyParameterMap theta)) =
          toyGeometry0 theta := by
  rintro ⟨projection, hProjection⟩
  have hFalse := hProjection false
  have hTrue := hProjection true
  change projection () = false at hFalse
  change projection () = true at hTrue
  have hContradiction : false = true := hFalse.symm.trans hTrue
  cases hContradiction

/-- Executable smoke check; the universal equality is proved separately above. -/
def toyPredictionAgreementCheck : Bool :=
  toyReadout1 (toyGeometry1 (toyParameterMap true)) =
    toyReadout0 (toyGeometry0 true)

#eval toyPredictionAgreementCheck

#print axioms restricted_projection_diagram_implies_prediction_agreement
#print axioms toy_prediction_agreement
#print axioms toy_no_commuting_geometric_projection

end HsHVerification.PredictionGeometrySeparation
