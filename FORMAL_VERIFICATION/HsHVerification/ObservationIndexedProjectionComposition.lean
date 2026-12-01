import Mathlib
import HsHVerification.ObservationIndexedGeometryPredictionBridge

namespace HsHVerification.ObservationIndexedProjectionComposition

open HsHVerification.ObservationIndexedGeometryPredictionBridge

/-- Compose two projections while retaining the same observation coordinate at both stages. -/
def composeAtObservation
    {X Y Z D : Type*}
    (pXY : X → D → Y)
    (pYZ : Y → D → Z) :
    X → D → Z :=
  fun x d => pYZ (pXY x d) d

/-- Rebracketing a three-level observation-indexed projection chain does not change its map. -/
theorem composeAtObservation_assoc
    {X Y Z W D : Type*}
    (pXY : X → D → Y)
    (pYZ : Y → D → Z)
    (pZW : Z → D → W) :
    composeAtObservation (composeAtObservation pXY pYZ) pZW =
      composeAtObservation pXY (composeAtObservation pYZ pZW) := by
  funext x d
  rfl

/--
A two-stage readout factorization composes only when the intermediate
geometry and readout are identified and upper-stage admissibility is
preserved by the first projection.

`upper` maps Geometry2 to Geometry1; `lower` maps Geometry1 to Geometry0.
The same observation coordinate `d` is used at both stages.
-/
theorem two_stage_readout_factorization
    {Theta0 Theta1 Theta2 Geometry0 Geometry1 Geometry2 Domain Observation : Type*}
    (lower :
      ObservationIndexedGeometryReadoutBridge
        Theta0 Theta1 Geometry0 Geometry1 Domain Observation)
    (upper :
      ObservationIndexedGeometryReadoutBridge
        Theta1 Theta2 Geometry1 Geometry2 Domain Observation)
    (middleGeometry :
      ∀ theta d,
        upper.baselineGeometry theta d = lower.extendedGeometry theta d)
    (middleReadout :
      upper.baselineReadout = lower.extendedReadout)
    (intermediateAdmissible :
      ∀ g d,
        (g, d) ∈ upper.admissibleExtendedGeometry →
        (upper.projectExtendedGeometry g d, d) ∈
          lower.admissibleExtendedGeometry)
    (g : Geometry2) (d : Domain)
    (hg : (g, d) ∈ upper.admissibleExtendedGeometry) :
    upper.extendedReadout g d =
      lower.baselineReadout
        (composeAtObservation
          upper.projectExtendedGeometry
          lower.projectExtendedGeometry g d) d := by
  calc
    upper.extendedReadout g d =
        upper.baselineReadout (upper.projectExtendedGeometry g d) d :=
      upper.readout_factors_through_projection g d hg
    _ = lower.extendedReadout (upper.projectExtendedGeometry g d) d :=
      congrArg
        (fun readout : Geometry1 → Domain → Observation =>
          readout (upper.projectExtendedGeometry g d) d)
        middleReadout
    _ = lower.baselineReadout
          (lower.projectExtendedGeometry
            (upper.projectExtendedGeometry g d) d) d :=
      lower.readout_factors_through_projection
        (upper.projectExtendedGeometry g d) d
        (intermediateAdmissible g d hg)

/--
Two neutral parameter extensions compose: under the same middle-geometry,
middle-readout, and admissibility-transfer conditions, the upper model
recovers the lower baseline prediction.
-/
theorem two_stage_neutral_parameter_extension_preserves_prediction
    {Theta0 Theta1 Theta2 Geometry0 Geometry1 Geometry2 Domain Observation : Type*}
    (lower :
      ObservationIndexedGeometryReadoutBridge
        Theta0 Theta1 Geometry0 Geometry1 Domain Observation)
    (upper :
      ObservationIndexedGeometryReadoutBridge
        Theta1 Theta2 Geometry1 Geometry2 Domain Observation)
    (middleGeometry :
      ∀ theta d,
        upper.baselineGeometry theta d = lower.extendedGeometry theta d)
    (middleReadout :
      upper.baselineReadout = lower.extendedReadout)
    (intermediateAdmissible :
      ∀ g d,
        (g, d) ∈ upper.admissibleExtendedGeometry →
        (upper.projectExtendedGeometry g d, d) ∈
          lower.admissibleExtendedGeometry)
    (theta : Theta0) :
    upper.extendedPrediction
        (upper.extendParameter (lower.extendParameter theta)) =
      lower.baselinePrediction theta := by
  funext d
  have hTopAdmissible :
      (upper.extendedGeometry
        (upper.extendParameter (lower.extendParameter theta)) d, d) ∈
        upper.admissibleExtendedGeometry :=
    upper.extendedGeometry_admissible
      (lower.extendParameter theta) d
  have hInner :
      upper.projectExtendedGeometry
          (upper.extendedGeometry
            (upper.extendParameter (lower.extendParameter theta)) d) d =
        lower.extendedGeometry (lower.extendParameter theta) d := by
    calc
      upper.projectExtendedGeometry
          (upper.extendedGeometry
            (upper.extendParameter (lower.extendParameter theta)) d) d =
        upper.baselineGeometry (lower.extendParameter theta) d :=
          upper.geometry_projection_commutes
            (lower.extendParameter theta) d
      _ = lower.extendedGeometry (lower.extendParameter theta) d :=
        middleGeometry (lower.extendParameter theta) d
  have hGeometry :
      lower.projectExtendedGeometry
          (upper.projectExtendedGeometry
            (upper.extendedGeometry
              (upper.extendParameter (lower.extendParameter theta)) d) d) d =
        lower.baselineGeometry theta d := by
    calc
      lower.projectExtendedGeometry
          (upper.projectExtendedGeometry
            (upper.extendedGeometry
              (upper.extendParameter (lower.extendParameter theta)) d) d) d =
        lower.projectExtendedGeometry
          (lower.extendedGeometry (lower.extendParameter theta) d) d :=
        congrArg (fun g => lower.projectExtendedGeometry g d) hInner
      _ = lower.baselineGeometry theta d :=
        lower.geometry_projection_commutes theta d
  calc
    upper.extendedReadout
        (upper.extendedGeometry
          (upper.extendParameter (lower.extendParameter theta)) d) d =
      lower.baselineReadout
        (composeAtObservation
          upper.projectExtendedGeometry
          lower.projectExtendedGeometry
          (upper.extendedGeometry
            (upper.extendParameter (lower.extendParameter theta)) d) d) d :=
      two_stage_readout_factorization
        lower upper middleGeometry middleReadout intermediateAdmissible
        (upper.extendedGeometry
          (upper.extendParameter (lower.extendParameter theta)) d)
        d hTopAdmissible
    _ = lower.baselineReadout (lower.baselineGeometry theta d) d :=
      congrArg (fun g => lower.baselineReadout g d) hGeometry

/-- The two-stage neutral extension includes the baseline prediction family in the upper model family. -/
theorem two_stage_baseline_prediction_family_included
    {Theta0 Theta1 Theta2 Geometry0 Geometry1 Geometry2 Domain Observation : Type*}
    (lower :
      ObservationIndexedGeometryReadoutBridge
        Theta0 Theta1 Geometry0 Geometry1 Domain Observation)
    (upper :
      ObservationIndexedGeometryReadoutBridge
        Theta1 Theta2 Geometry1 Geometry2 Domain Observation)
    (middleGeometry :
      ∀ theta d,
        upper.baselineGeometry theta d = lower.extendedGeometry theta d)
    (middleReadout :
      upper.baselineReadout = lower.extendedReadout)
    (intermediateAdmissible :
      ∀ g d,
        (g, d) ∈ upper.admissibleExtendedGeometry →
        (upper.projectExtendedGeometry g d, d) ∈
          lower.admissibleExtendedGeometry) :
    Set.range lower.baselinePrediction ⊆ Set.range upper.extendedPrediction := by
  intro prediction hprediction
  rcases hprediction with ⟨theta, rfl⟩
  exact ⟨upper.extendParameter (lower.extendParameter theta),
    two_stage_neutral_parameter_extension_preserves_prediction
      lower upper middleGeometry middleReadout intermediateAdmissible theta⟩

#print axioms composeAtObservation_assoc
#print axioms two_stage_readout_factorization
#print axioms two_stage_neutral_parameter_extension_preserves_prediction
#print axioms two_stage_baseline_prediction_family_included

end HsHVerification.ObservationIndexedProjectionComposition
