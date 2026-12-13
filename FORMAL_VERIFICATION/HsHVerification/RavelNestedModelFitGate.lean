import Mathlib

namespace HsHVerification

/-- A nested extension preserves every baseline prediction on the same
observation domain. The embedding must include all fitted nuisance and
calibration parameters; this is not merely a parameter-count statement. -/
def PredictionPreservingEmbedding {Theta0 Theta1 D Y : Type*}
    (predict0 : Theta0 → D → Y)
    (predict1 : Theta1 → D → Y)
    (embed : Theta0 → Theta1) : Prop :=
  ∀ theta d, predict1 (embed theta) d = predict0 theta d

/-- A prediction-preserving parameter embedding makes the baseline prediction
family a subset of the extended prediction family. -/
theorem nested_prediction_family_subset
    {Theta0 Theta1 D Y : Type*}
    (predict0 : Theta0 → D → Y)
    (predict1 : Theta1 → D → Y)
    (embed : Theta0 → Theta1)
    (hEmbed : PredictionPreservingEmbedding predict0 predict1 embed) :
    Set.range predict0 ⊆ Set.range predict1 := by
  intro p hp
  rcases hp with ⟨theta, rfl⟩
  refine ⟨embed theta, ?_⟩
  exact funext (hEmbed theta)

/-- If the extended model exactly contains the baseline predictions and both
attained minima use the same score functional on the same observation domain,
the extended model's minimum in-sample loss cannot be higher.

This is a conditional model-class result. It explains why a better training fit
alone cannot establish that an added geometric feature is necessary. It says
nothing about holdout performance, physical validity, or whether a proposed
worldtube feature has a source-defined neutral limit. -/
theorem nested_model_fit_not_worse
    {Theta0 Theta1 D Y : Type*}
    (predict0 : Theta0 → D → Y)
    (predict1 : Theta1 → D → Y)
    (embed : Theta0 → Theta1)
    (score : (D → Y) → ℝ)
    (hEmbed : PredictionPreservingEmbedding predict0 predict1 embed)
    {minimum0 minimum1 : ℝ}
    (hMinimum0 :
      IsLeast (Set.range (fun theta => score (predict0 theta))) minimum0)
    (hMinimum1 :
      IsLeast (Set.range (fun theta => score (predict1 theta))) minimum1) :
    minimum1 ≤ minimum0 := by
  apply hMinimum1.2
  rcases hMinimum0.1 with ⟨theta, hTheta⟩
  refine ⟨embed theta, ?_⟩
  have hPrediction : predict1 (embed theta) = predict0 theta :=
    funext (hEmbed theta)
  change score (predict1 (embed theta)) = minimum0
  rw [hPrediction]
  exact hTheta

/-- The infimum version removes the attainment assumption. If the extended
prediction family contains the baseline family and both score sets have
greatest lower bounds, the extended model's best possible in-sample score
cannot be worse, even when neither model attains its infimum.

IsGLB carries the existence/ordering facts for each infimum; this theorem
does not assert that those bounds exist for an arbitrary score family. -/
theorem nested_model_infimum_not_worse
    {Theta0 Theta1 D Y : Type*}
    (predict0 : Theta0 → D → Y)
    (predict1 : Theta1 → D → Y)
    (embed : Theta0 → Theta1)
    (score : (D → Y) → ℝ)
    (hEmbed : PredictionPreservingEmbedding predict0 predict1 embed)
    {infimum0 infimum1 : ℝ}
    (hInfimum0 :
      IsGLB (Set.range (fun theta => score (predict0 theta))) infimum0)
    (hInfimum1 :
      IsGLB (Set.range (fun theta => score (predict1 theta))) infimum1) :
    infimum1 ≤ infimum0 := by
  apply hInfimum0.2
  intro value hValue
  apply hInfimum1.1
  rcases hValue with ⟨theta, rfl⟩
  refine ⟨embed theta, ?_⟩
  have hPrediction : predict1 (embed theta) = predict0 theta :=
    funext (hEmbed theta)
  change score (predict1 (embed theta)) = score (predict0 theta)
  rw [hPrediction]

end HsHVerification

#print axioms HsHVerification.nested_prediction_family_subset
#print axioms HsHVerification.nested_model_fit_not_worse
#print axioms HsHVerification.nested_model_infimum_not_worse
