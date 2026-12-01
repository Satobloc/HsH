import Mathlib

/-!
# Geometry-to-prediction bridge

This is a source-instantiable *conditional interface*, not an H(s)H physical
map. It separates three claims that must not be inferred from one another:

1. an explicit parameter extension from a baseline model to an extended model;
2. an explicit projection from extended geometry to baseline geometry; and
3. a readout that factors through that projection on a declared admissible
   domain.

When the geometry diagram commutes and the extended readout factors through
the projection, the extended model exactly recovers every baseline prediction
on the specified parameter extension. Therefore the baseline prediction
family is included in the extended prediction family.

The projection need not be injective. If it is non-injective on the admissible
domain, a readout that factors through it is also non-injective there: that
readout cannot identify every admissible extended geometry.

No physical projection, worldtube thickness, twist, contact surface, metric,
instrument, or measured system is supplied here. The theorem does not show
that any H(s)H feature is optional or necessary. It only states the exact
conditions under which a proposed extension is observationally nested for
the declared readout. Absence of a demonstrated neutral map is not proof that
a feature is physically forced.
-/

namespace HsHVerification.GeometryPredictionBridge

/--
A typed bridge from a baseline geometric model to an extended geometric model.

* `baselineGeometry` and `extendedGeometry` map parameters and observation
  locations to their respective geometric states.
* `extendParameter` embeds a baseline parameter into the extended parameter
  space; injectivity is deliberately not assumed.
* `projectExtendedGeometry` maps extended geometry back to baseline geometry.
* `admissibleExtendedGeometry` is the declared domain on which the readout
  factorization is asserted.
* `geometry_projection_commutes` gives the explicit projection/composition
  condition.
* `readout_factors_through_projection` states that the extended readout on
  the admissible domain depends only on the projected geometry.
-/
structure GeometryReadoutBridge
    (Theta0 Theta1 Geometry0 Geometry1 Domain Observation : Type*) where
  baselineGeometry : Theta0 → Domain → Geometry0
  extendedGeometry : Theta1 → Domain → Geometry1
  extendParameter : Theta0 → Theta1
  projectExtendedGeometry : Geometry1 → Geometry0
  admissibleExtendedGeometry : Set Geometry1
  baselineReadout : Geometry0 → Domain → Observation
  extendedReadout : Geometry1 → Domain → Observation
  extendedGeometry_admissible :
    ∀ theta d,
      extendedGeometry (extendParameter theta) d ∈
        admissibleExtendedGeometry
  geometry_projection_commutes :
    ∀ theta d,
      projectExtendedGeometry
        (extendedGeometry (extendParameter theta) d) =
          baselineGeometry theta d
  readout_factors_through_projection :
    ∀ g, g ∈ admissibleExtendedGeometry → ∀ d,
      extendedReadout g d =
        baselineReadout (projectExtendedGeometry g) d

namespace GeometryReadoutBridge

variable {Theta0 Theta1 Geometry0 Geometry1 Domain Observation : Type*}
variable (B :
  GeometryReadoutBridge Theta0 Theta1 Geometry0 Geometry1 Domain Observation)

/-- Baseline predictions, as functions over the declared observation domain. -/
def baselinePrediction (theta : Theta0) : Domain → Observation :=
  fun d => B.baselineReadout (B.baselineGeometry theta d) d

/-- Extended-model predictions, as functions over the same observation domain. -/
def extendedPrediction (theta : Theta1) : Domain → Observation :=
  fun d => B.extendedReadout (B.extendedGeometry theta d) d

/--
A commuting geometry projection plus readout factorization makes the
parameter extension prediction-preserving.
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
            (B.extendedGeometry (B.extendParameter theta) d)) d :=
          B.readout_factors_through_projection _
            (B.extendedGeometry_admissible theta d) d
    _ = B.baselineReadout (B.baselineGeometry theta d) d :=
          congrArg (fun g => B.baselineReadout g d)
            (B.geometry_projection_commutes theta d)

/--
Every baseline prediction is therefore represented by the extended model.
This is the model-family nesting consequence consumed by a nested-model fit
comparison; it is not evidence that the added geometry is physically required.
-/
theorem baseline_prediction_family_included :
    Set.range B.baselinePrediction ⊆ Set.range B.extendedPrediction := by
  intro prediction hprediction
  rcases hprediction with ⟨theta, rfl⟩
  exact ⟨B.extendParameter theta,
    (B.neutral_parameter_extension_preserves_prediction theta).symm⟩

/--
Within the admissible domain, two extended geometries with the same
projection necessarily have the same complete readout function.
-/
theorem readout_constant_on_projection_fibers
    {g₁ g₂ : Geometry1}
    (hg₁ : g₁ ∈ B.admissibleExtendedGeometry)
    (hg₂ : g₂ ∈ B.admissibleExtendedGeometry)
    (hprojection :
      B.projectExtendedGeometry g₁ = B.projectExtendedGeometry g₂) :
    B.extendedReadout g₁ = B.extendedReadout g₂ := by
  funext d
  calc
    B.extendedReadout g₁ d =
        B.baselineReadout (B.projectExtendedGeometry g₁) d :=
      B.readout_factors_through_projection g₁ hg₁ d
    _ = B.baselineReadout (B.projectExtendedGeometry g₂) d :=
      congrArg (fun g => B.baselineReadout g d) hprojection
    _ = B.extendedReadout g₂ d :=
      (B.readout_factors_through_projection g₂ hg₂ d).symm

/--
If the readout identifies every admissible extended geometry, the projection
must also identify every admissible extended geometry. A many-to-one
projection cannot be repaired by a readout that factors only through it.
-/
theorem injective_readout_requires_injective_projection
    (hreadout :
      Set.InjOn B.extendedReadout B.admissibleExtendedGeometry) :
    Set.InjOn B.projectExtendedGeometry B.admissibleExtendedGeometry := by
  intro g₁ hg₁ g₂ hg₂ hprojection
  exact hreadout hg₁ hg₂
    (B.readout_constant_on_projection_fibers hg₁ hg₂ hprojection)

/-- Contrapositive form: a non-injective projection forces a non-injective
readout on the same admissible domain, under the factorization condition. -/
theorem noninjective_projection_implies_noninjective_readout
    (hprojection :
      ¬ Set.InjOn B.projectExtendedGeometry B.admissibleExtendedGeometry) :
    ¬ Set.InjOn B.extendedReadout B.admissibleExtendedGeometry := by
  intro hreadout
  exact hprojection
    (B.injective_readout_requires_injective_projection hreadout)

end GeometryReadoutBridge

#print axioms GeometryReadoutBridge.neutral_parameter_extension_preserves_prediction
#print axioms GeometryReadoutBridge.baseline_prediction_family_included
#print axioms GeometryReadoutBridge.readout_constant_on_projection_fibers
#print axioms GeometryReadoutBridge.injective_readout_requires_injective_projection
#print axioms GeometryReadoutBridge.noninjective_projection_implies_noninjective_readout

end HsHVerification.GeometryPredictionBridge
