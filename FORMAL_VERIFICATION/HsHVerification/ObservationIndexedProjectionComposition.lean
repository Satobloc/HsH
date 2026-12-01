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
        lower upper middleReadout intermediateAdmissible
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


namespace HsHVerification.ObservationDomainTransportComposition

/--
Compose observation-coordinate maps without identifying their domains.
The source and target domains may be different types.
-/
def composeObservationDomainMap
    {D2 D1 D0 : Type*}
    (q21 : D2 → D1)
    (q10 : D1 → D0) : D2 → D0 :=
  fun d2 => q10 (q21 d2)

/--
Compose geometry projections whose adjacent stages use different
observation domains. The coordinate transport is an explicit argument;
no equality or invertibility of the domains is assumed.
-/
def composeProjectionAcrossObservationDomains
    {X2 X1 X0 D2 D1 : Type*}
    (p21 : X2 → D2 → X1)
    (p10 : X1 → D1 → X0)
    (q21 : D2 → D1) : X2 → D2 → X0 :=
  fun x2 d2 => p10 (p21 x2 d2) (q21 d2)

/--
Compose readout-space transports. Distinct readout codomains remain
distinct until an explicit transport relates them.
-/
def composeReadoutTransport
    {O2 O1 O0 : Type*}
    (r21 : O2 → O1)
    (r10 : O1 → O0) : O2 → O0 :=
  fun o2 => r10 (r21 o2)

/-- Observation-domain transport composition is associative. -/
theorem composeObservationDomainMap_assoc
    {D3 D2 D1 D0 : Type*}
    (q32 : D3 → D2)
    (q21 : D2 → D1)
    (q10 : D1 → D0) :
    composeObservationDomainMap
        (composeObservationDomainMap q32 q21) q10 =
      composeObservationDomainMap q32
        (composeObservationDomainMap q21 q10) := by
  funext d3
  rfl

/--
Geometry-projection composition remains associative when each stage
uses its own observation domain and the coordinate transports are
composed explicitly.
-/
theorem composeProjectionAcrossObservationDomains_assoc
    {X3 X2 X1 X0 D3 D2 D1 : Type*}
    (p32 : X3 → D3 → X2)
    (p21 : X2 → D2 → X1)
    (p10 : X1 → D1 → X0)
    (q32 : D3 → D2)
    (q21 : D2 → D1) :
    composeProjectionAcrossObservationDomains
        (composeProjectionAcrossObservationDomains p32 p21 q32)
        p10
        (composeObservationDomainMap q32 q21) =
      composeProjectionAcrossObservationDomains
        p32
        (composeProjectionAcrossObservationDomains p21 p10 q21)
        q32 := by
  funext x3 d3
  rfl

/-- Readout-space transport composition is associative. -/
theorem composeReadoutTransport_assoc
    {O3 O2 O1 O0 : Type*}
    (r32 : O3 → O2)
    (r21 : O2 → O1)
    (r10 : O1 → O0) :
    composeReadoutTransport
        (composeReadoutTransport r32 r21) r10 =
      composeReadoutTransport r32
        (composeReadoutTransport r21 r10) := by
  funext o3
  rfl

/--
Two-stage readout factorization across distinct observation domains
and distinct readout spaces.

The theorem requires:
* an explicit geometry projection at each stage;
* an explicit observation-coordinate transport at each stage;
* an explicit readout-space transport at each stage;
* factorization at both stages; and
* transfer of upper-stage admissibility to the transported middle pair.

It assumes neither that the observation domains are equal nor that any
transport is invertible. It does not assert that a physical map exists.
-/
theorem two_stage_readout_factorization_across_observation_domains
    {Geometry2 Geometry1 Geometry0 Domain2 Domain1 Domain0
      Readout2 Readout1 Readout0 : Type*}
    (project21 : Geometry2 → Domain2 → Geometry1)
    (project10 : Geometry1 → Domain1 → Geometry0)
    (transport21 : Domain2 → Domain1)
    (transport10 : Domain1 → Domain0)
    (readoutTransport21 : Readout2 → Readout1)
    (readoutTransport10 : Readout1 → Readout0)
    (admissible2 : Set (Geometry2 × Domain2))
    (admissible1 : Set (Geometry1 × Domain1))
    (readout2 : Geometry2 → Domain2 → Readout2)
    (readout1 : Geometry1 → Domain1 → Readout1)
    (readout0 : Geometry0 → Domain0 → Readout0)
    (upperFactors :
      ∀ g d, (g, d) ∈ admissible2 →
        readoutTransport21 (readout2 g d) =
          readout1 (project21 g d) (transport21 d))
    (lowerFactors :
      ∀ g d, (g, d) ∈ admissible1 →
        readoutTransport10 (readout1 g d) =
          readout0 (project10 g d) (transport10 d))
    (intermediateAdmissible :
      ∀ g d, (g, d) ∈ admissible2 →
        (project21 g d, transport21 d) ∈ admissible1)
    (g : Geometry2) (d : Domain2)
    (hg : (g, d) ∈ admissible2) :
    composeReadoutTransport readoutTransport21 readoutTransport10
        (readout2 g d) =
      readout0
        (composeProjectionAcrossObservationDomains
          project21 project10 transport21 g d)
        (composeObservationDomainMap transport21 transport10 d) := by
  calc
    composeReadoutTransport readoutTransport21 readoutTransport10
        (readout2 g d) =
      readoutTransport10
        (readout1 (project21 g d) (transport21 d)) := by
          exact congrArg readoutTransport10 (upperFactors g d hg)
    _ =
      readout0
        (project10 (project21 g d) (transport21 d))
        (transport10 (transport21 d)) :=
      lowerFactors (project21 g d) (transport21 d)
        (intermediateAdmissible g d hg)

/-! The following commands report the dependencies of the actual theorems. -/
#print axioms composeObservationDomainMap_assoc
#print axioms composeProjectionAcrossObservationDomains_assoc
#print axioms composeReadoutTransport_assoc
#print axioms two_stage_readout_factorization_across_observation_domains

end HsHVerification.ObservationDomainTransportComposition
