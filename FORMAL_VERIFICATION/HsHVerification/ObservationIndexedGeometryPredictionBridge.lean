import Mathlib
import HsHVerification.GeometryPredictionBridge

/-!
# Observation-indexed geometry-to-prediction bridge

The existing GeometryReadoutBridge uses one observation-independent
projection and one observation-independent admissible-geometry set.

This companion interface makes the conditional alternative explicit:
a single jointly defined projection function may depend on the observation
coordinate, and admissibility may be a relation on (geometry, observation)
pairs. The same projection function is used by both the geometry commuting
condition and the readout factorization condition.

This is a representational generalization only. It does not assert that any
H(s)H projection actually depends on the observation coordinate. The static
bridge is recovered as a special case. No regularity, continuity, smoothness,
or multi-stage composition is assumed; those require source-defined maps and
separate conditions.

The abstract Bool example at the end is a logical counterexample, not a
physical fixture or empirical calculation.
-/

namespace HsHVerification.ObservationIndexedGeometryPredictionBridge

open HsHVerification.GeometryPredictionBridge

/--
A geometry/readout bridge whose projection and admissibility can depend on
the observation coordinate.

projectExtendedGeometry is one function Geometry1 → Domain → Geometry0,
not a separately tuned parameter for each observation. The relation
admissibleExtendedGeometry is the single declared subset of
Geometry1 × Domain on which readout factorization is required.
-/
structure ObservationIndexedGeometryReadoutBridge
    (Theta0 Theta1 Geometry0 Geometry1 Domain Observation : Type*) where
  baselineGeometry : Theta0 → Domain → Geometry0
  extendedGeometry : Theta1 → Domain → Geometry1
  extendParameter : Theta0 → Theta1
  projectExtendedGeometry : Geometry1 → Domain → Geometry0
  admissibleExtendedGeometry : Set (Geometry1 × Domain)
  baselineReadout : Geometry0 → Domain → Observation
  extendedReadout : Geometry1 → Domain → Observation
  extendedGeometry_admissible :
    ∀ theta d,
      (extendedGeometry (extendParameter theta) d, d) ∈
        admissibleExtendedGeometry
  geometry_projection_commutes :
    ∀ theta d,
      projectExtendedGeometry
        (extendedGeometry (extendParameter theta) d) d =
          baselineGeometry theta d
  readout_factors_through_projection :
    ∀ g d, (g, d) ∈ admissibleExtendedGeometry →
      extendedReadout g d =
        baselineReadout (projectExtendedGeometry g d) d

namespace ObservationIndexedGeometryReadoutBridge

variable {Theta0 Theta1 Geometry0 Geometry1 Domain Observation : Type*}
variable (B :
  ObservationIndexedGeometryReadoutBridge
    Theta0 Theta1 Geometry0 Geometry1 Domain Observation)

/-- Baseline predictions over the declared observation domain. -/
def baselinePrediction (theta : Theta0) : Domain → Observation :=
  fun d => B.baselineReadout (B.baselineGeometry theta d) d

/-- Extended predictions over the same observation domain. -/
def extendedPrediction (theta : Theta1) : Domain → Observation :=
  fun d => B.extendedReadout (B.extendedGeometry theta d) d

/-- Geometries admissible at one particular observation coordinate. -/
def admissibleAt (d : Domain) : Set Geometry1 :=
  {g | (g, d) ∈ B.admissibleExtendedGeometry}

/-- The projection restricted to geometries admissible at d. -/
def projectionAt (d : Domain) :
    {g : Geometry1 // g ∈ B.admissibleAt d} → Geometry0 :=
  fun g => B.projectExtendedGeometry g.1 d

/-- The readout restricted to geometries admissible at d. -/
def readoutAt (d : Domain) :
    {g : Geometry1 // g ∈ B.admissibleAt d} → Observation :=
  fun g => B.extendedReadout g.1 d

/--
The observation-indexed commuting geometry condition and readout
factorization preserve every baseline prediction under the parameter
extension, at every observation coordinate.
-/
theorem neutral_parameter_extension_preserves_prediction (theta : Theta0) :
    B.extendedPrediction (B.extendParameter theta) =
      B.baselinePrediction theta := by
  funext d
  calc
    B.extendedReadout
        (B.extendedGeometry (B.extendParameter theta) d) d
      = B.baselineReadout
          (B.projectExtendedGeometry
            (B.extendedGeometry (B.extendParameter theta) d) d) d :=
          B.readout_factors_through_projection _ _
            (B.extendedGeometry_admissible theta d)
    _ = B.baselineReadout (B.baselineGeometry theta d) d :=
          congrArg (fun g => B.baselineReadout g d)
            (B.geometry_projection_commutes theta d)

/-- The baseline prediction family is included in the extended family. -/
theorem baseline_prediction_family_included :
    Set.range B.baselinePrediction ⊆ Set.range B.extendedPrediction := by
  intro prediction hprediction
  rcases hprediction with ⟨theta, rfl⟩
  exact ⟨B.extendParameter theta,
    B.neutral_parameter_extension_preserves_prediction theta⟩

/--
At a fixed observation coordinate, the readout is constant on fibers of
the observation-indexed projection, provided both geometries are admissible
at that coordinate.
-/
theorem readout_constant_on_projection_fibers_at
    (d : Domain)
    {g₁ g₂ : Geometry1}
    (hg₁ : g₁ ∈ B.admissibleAt d)
    (hg₂ : g₂ ∈ B.admissibleAt d)
    (hprojection :
      B.projectExtendedGeometry g₁ d =
        B.projectExtendedGeometry g₂ d) :
    B.extendedReadout g₁ d = B.extendedReadout g₂ d := by
  calc
    B.extendedReadout g₁ d =
        B.baselineReadout (B.projectExtendedGeometry g₁ d) d :=
      B.readout_factors_through_projection g₁ d hg₁
    _ = B.baselineReadout (B.projectExtendedGeometry g₂ d) d :=
      congrArg (fun g => B.baselineReadout g d) hprojection
    _ = B.extendedReadout g₂ d :=
      (B.readout_factors_through_projection g₂ d hg₂).symm

/--
If the readout identifies every geometry admissible at a fixed observation,
then the projection must identify them too.
-/
theorem injective_readout_at_requires_injective_projection_at
    (d : Domain)
    (hreadout : Function.Injective (B.readoutAt d)) :
    Function.Injective (B.projectionAt d) := by
  intro g₁ g₂ hprojection
  apply hreadout
  simpa [readoutAt] using
    B.readout_constant_on_projection_fibers_at d
      g₁.property g₂.property
      (by simpa [projectionAt] using hprojection)

/-- Contrapositive: a non-injective projection at d forces a non-injective
readout at that same observation coordinate. -/
theorem noninjective_projection_at_implies_noninjective_readout_at
    (d : Domain)
    (hprojection : ¬ Function.Injective (B.projectionAt d)) :
    ¬ Function.Injective (B.readoutAt d) := by
  intro hreadout
  exact hprojection
    (B.injective_readout_at_requires_injective_projection_at d hreadout)

end ObservationIndexedGeometryReadoutBridge

/--
Lift the existing observation-independent bridge into the new interface.
This proves that the earlier static contract is a special case, rather than
a competing or superseding model.
-/
def ofStatic
    {Theta0 Theta1 Geometry0 Geometry1 Domain Observation : Type*}
    (B : GeometryReadoutBridge
      Theta0 Theta1 Geometry0 Geometry1 Domain Observation) :
    ObservationIndexedGeometryReadoutBridge
      Theta0 Theta1 Geometry0 Geometry1 Domain Observation where
  baselineGeometry := B.baselineGeometry
  extendedGeometry := B.extendedGeometry
  extendParameter := B.extendParameter
  projectExtendedGeometry := fun g _ => B.projectExtendedGeometry g
  admissibleExtendedGeometry := {p | p.1 ∈ B.admissibleExtendedGeometry}
  baselineReadout := B.baselineReadout
  extendedReadout := B.extendedReadout
  extendedGeometry_admissible := by
    intro theta d
    change B.extendedGeometry (B.extendParameter theta) d ∈
      B.admissibleExtendedGeometry
    exact B.extendedGeometry_admissible theta d
  geometry_projection_commutes := by
    intro theta d
    exact B.geometry_projection_commutes theta d
  readout_factors_through_projection := by
    intro g d hg
    change g ∈ B.admissibleExtendedGeometry at hg
    exact B.readout_factors_through_projection g hg d

/-- The static specialization recovers the original projection exactly. -/
theorem ofStatic_projection_eq
    {Theta0 Theta1 Geometry0 Geometry1 Domain Observation : Type*}
    (B : GeometryReadoutBridge
      Theta0 Theta1 Geometry0 Geometry1 Domain Observation)
    (g : Geometry1) (d : Domain) :
    (ofStatic B).projectExtendedGeometry g d =
      B.projectExtendedGeometry g := rfl

/-- The static specialization recovers the original admissible set at each
observation coordinate. -/
theorem ofStatic_admissibleAt_eq
    {Theta0 Theta1 Geometry0 Geometry1 Domain Observation : Type*}
    (B : GeometryReadoutBridge
      Theta0 Theta1 Geometry0 Geometry1 Domain Observation)
    (d : Domain) :
    (ofStatic B).admissibleAt d = B.admissibleExtendedGeometry := by
  ext g
  rfl

/-- The static specialization recovers the original extended prediction. -/
theorem ofStatic_extendedPrediction_eq
    {Theta0 Theta1 Geometry0 Geometry1 Domain Observation : Type*}
    (B : GeometryReadoutBridge
      Theta0 Theta1 Geometry0 Geometry1 Domain Observation)
    (theta : Theta1) :
    (ofStatic B).extendedPrediction theta =
      GeometryReadoutBridge.extendedPrediction B theta := rfl

/--
A single observation-indexed projection need not factor through one
observation-independent projection. This abstract witness shows why the
static projection is an additional assumption, not merely a notational
variant of the indexed type.
-/
def varyingProjection : Unit → Bool → Bool := fun _ d => d

theorem varyingProjection_not_static :
    ¬ ∃ p : Unit → Bool, ∀ u d, p u = varyingProjection u d := by
  rintro ⟨p, h⟩
  have hTrue : p () = true := by
    simpa [varyingProjection] using h () true
  have hFalse : p () = false := by
    simpa [varyingProjection] using h () false
  have impossible : true = false := by
    calc
      true = p () := hTrue.symm
      _ = false := hFalse
  cases impossible

#eval [varyingProjection () true, varyingProjection () false]

#print axioms ObservationIndexedGeometryReadoutBridge.neutral_parameter_extension_preserves_prediction
#print axioms ObservationIndexedGeometryReadoutBridge.baseline_prediction_family_included
#print axioms ObservationIndexedGeometryReadoutBridge.readout_constant_on_projection_fibers_at
#print axioms ObservationIndexedGeometryReadoutBridge.injective_readout_at_requires_injective_projection_at
#print axioms ObservationIndexedGeometryReadoutBridge.noninjective_projection_at_implies_noninjective_readout_at
#print axioms ofStatic_projection_eq
#print axioms ofStatic_admissibleAt_eq
#print axioms ofStatic_extendedPrediction_eq
#print axioms varyingProjection_not_static

end HsHVerification.ObservationIndexedGeometryPredictionBridge
