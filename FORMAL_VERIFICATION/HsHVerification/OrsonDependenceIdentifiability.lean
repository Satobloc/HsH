import Mathlib

/-!
# Dependence identifiability beyond source provenance

Assistant reconstruction, 2026-11-25.

Motivation:
* Gao et al., "Copies or Sources?" (arXiv:2610.06192), distinguish
  restated copies from distinct readings and explicitly identify sources with
  shared failure modes as requiring a dependence-aware oracle.
* Wan et al., "Right Answers, Wrong States" (arXiv:2610.01244), identify
  settings in which source-level identifiability may be absent.
* Gong et al. (arXiv:2609.36855) manipulate peer-message exposure while holding
  receiver evidence fixed, separating message influence from evidence origin.
* Li et al. (arXiv:2609.35279v2) record correction and collapse as distinct
  signed transitions rather than relying on final accuracy alone.

This module formalizes one narrow identifiability boundary: a projection that
retains only source-root provenance cannot, in general, recover a separate
dependence relation when two admissible worlds have the same source projection
but different dependence relations.

The relation called `dependence` is abstract. This theorem does not define
probabilistic independence, estimate covariance, identify a real common cause,
or establish that any particular pair of LLM outputs is dependent. Those
claims require separately evidenced statistical or causal models.

No P1 trial, dataset expansion, protocol amendment, or manuscript edit is
performed by this formalization.
-/

namespace HsHVerification.OrsonDependenceIdentifiability

/-- Source-root membership retained by the provenance projection. -/
abbrev SourceProjection (Item Root : Type*) := Item → Root → Prop

/-- A separately specified pairwise dependence relation. -/
abbrev DependenceRelation (Item : Type*) := Item → Item → Prop

/-- A candidate evidence world contains provenance and dependence separately. -/
structure EvidenceWorld (Item Root : Type*) where
  sourceRoots : SourceProjection Item Root
  dependence : DependenceRelation Item

/--
Any resolver that is correct for every evidence world and receives only the
source-root projection must assign the same dependence relation to worlds
whose source projections are equal.
-/
theorem source_only_resolver_forces_same_dependence
    {Item Root : Type*}
    (resolve : SourceProjection Item Root → DependenceRelation Item)
    (hresolve : ∀ world : EvidenceWorld Item Root,
      resolve world.sourceRoots = world.dependence)
    (left right : EvidenceWorld Item Root)
    (sameSourceProjection : left.sourceRoots = right.sourceRoots) :
    left.dependence = right.dependence := by
  calc
    left.dependence = resolve left.sourceRoots := (hresolve left).symm
    _ = resolve right.sourceRoots := by rw [sameSourceProjection]
    _ = right.dependence := hresolve right

/--
If two candidate worlds preserve exactly the same source provenance but differ
in dependence, no resolver using source provenance alone can be correct for
both. The missing dependence information must be supplied or measured
separately; it cannot be reconstructed from this projection.
-/
theorem no_source_only_resolver_of_dependence_ambiguity
    {Item Root : Type*}
    (left right : EvidenceWorld Item Root)
    (sameSourceProjection : left.sourceRoots = right.sourceRoots)
    (differentDependence : left.dependence ≠ right.dependence) :
    ¬ ∃ resolve : SourceProjection Item Root → DependenceRelation Item,
      ∀ world : EvidenceWorld Item Root,
        resolve world.sourceRoots = world.dependence := by
  rintro ⟨resolve, hresolve⟩
  exact differentDependence
    (source_only_resolver_forces_same_dependence
      resolve hresolve left right sameSourceProjection)

#print axioms source_only_resolver_forces_same_dependence
#print axioms no_source_only_resolver_of_dependence_ambiguity

end HsHVerification.OrsonDependenceIdentifiability


/-!
# Self-report construct separation (assistant reconstruction)

External primary comparators:
* Singh, Linzen & Ravfogel, "Can LLMs Introspect? A Reality Check"
  (arXiv:2605.26242, COLM 2026): privileged access and second-order
  computation are separate requirements; behavior alone is insufficient.
* Atkinson, Plunkett & Bau, "Identifying Introspection From the Inside"
  (arXiv:2610.07186, COLM 2026): separates behavioral faithfulness from
  causal grounding and supplies a mechanistic test in a controlled setting.

The finite readout model below has one observed state (false). A behavior
function and a report function can agree on that observed support while
disagreeing under the intervention/state change to true. This is a logical
counterexample to inferring counterfactual alignment from observed agreement.

This formal counterexample does not establish that any actual LLM is
ungrounded, that a particular report is confabulated, or that a model has or
lacks consciousness. It does not prove second-order representation. It does
not modify the frozen P1 protocol, issue #564, PR #850, any dataset, trial,
manuscript, or paper gate.
-/

namespace HsHVerification.OrsonSelfReportEvidence

/-- First-order task behavior and verbal self-report as functions of a state. -/
structure ReadoutFunctions where
  behavior : Bool → Bool
  report : Bool → Bool

/-- Only the false state is represented in the observed sample. -/
def observedSupport (state : Bool) : Prop := state = false

/-- Report and behavior agree on every state in the observed support. -/
def observedAgreement (m : ReadoutFunctions) : Prop :=
  ∀ state, observedSupport state → m.behavior state = m.report state

/-- A deliberately weak counterfactual-alignment condition. It is not a
    definition of mechanistic grounding or second-order representation. -/
def counterfactualAgreement (m : ReadoutFunctions) : Prop :=
  ∀ state, m.behavior state = m.report state

/-- Two readout systems are observationally equivalent on the declared support. -/
def sameObservedOutputs (left right : ReadoutFunctions) : Prop :=
  ∀ state, observedSupport state →
    left.behavior state = right.behavior state ∧
    left.report state = right.report state

/-- Both channels follow the state in every condition. -/
def alignedReadout : ReadoutFunctions :=
  ⟨id, id⟩

/-- Behavior follows the state, but the report is a constant that happens
    to agree on the only observed state. This is an input-driven bypass witness. -/
def bypassReadout : ReadoutFunctions :=
  ⟨id, fun _ => false⟩

theorem aligned_readout_observed_agreement :
    observedAgreement alignedReadout := by
  intro state hObserved
  rfl

theorem bypass_readout_observed_agreement :
    observedAgreement bypassReadout := by
  intro state hObserved
  have hFalse : state = false := by
    simpa [observedSupport] using hObserved
  subst state
  rfl

theorem readouts_same_on_observed_support :
    sameObservedOutputs alignedReadout bypassReadout := by
  intro state hObserved
  have hFalse : state = false := by
    simpa [observedSupport] using hObserved
  subst state
  exact ⟨rfl, rfl⟩

theorem aligned_readout_counterfactually_agrees :
    counterfactualAgreement alignedReadout := by
  intro state
  rfl

theorem bypass_readout_not_counterfactually_aligned :
    ¬ counterfactualAgreement bypassReadout := by
  intro hAligned
  have hAtTrue := hAligned true
  change true = false at hAtTrue
  cases hAtTrue

/-- Observational equivalence and perfect in-sample fidelity do not identify
    counterfactual alignment outside the observed support. -/
theorem observed_fidelity_does_not_identify_counterfactual_alignment :
    sameObservedOutputs alignedReadout bypassReadout ∧
    observedAgreement alignedReadout ∧
    observedAgreement bypassReadout ∧
    counterfactualAgreement alignedReadout ∧
    ¬ counterfactualAgreement bypassReadout := by
  exact ⟨
    readouts_same_on_observed_support,
    aligned_readout_observed_agreement,
    bypass_readout_observed_agreement,
    aligned_readout_counterfactually_agrees,
    bypass_readout_not_counterfactually_aligned
  ⟩

#eval (alignedReadout.behavior true, alignedReadout.report true,
  bypassReadout.behavior true, bypassReadout.report true)

#print axioms aligned_readout_observed_agreement
#print axioms bypass_readout_observed_agreement
#print axioms readouts_same_on_observed_support
#print axioms aligned_readout_counterfactually_agrees
#print axioms bypass_readout_not_counterfactually_aligned
#print axioms observed_fidelity_does_not_identify_counterfactual_alignment

end HsHVerification.OrsonSelfReportEvidence


/-!
# Monitoring-control causal identifiability (assistant reconstruction, 2026-11-26)

Primary research motivating this distinction:
* Kumaran et al., "Causal Evidence that Language Models use Confidence to Drive
  Behavior" (Nature Machine Intelligence, 2026; arXiv:2603.22161): activation
  steering changes abstention, a reactive answer/abstain control result.
* Kumaran et al., "How LLMs Detect and Correct Their Own Errors" (arXiv:2604.22271):
  post-answer PANL activations predict verification and correction, with
  activation patching/ablation.
* Cacioli, "The Metacognitive Monitoring Battery" (arXiv:2604.15702):
  retrospective KEEP/WITHDRAW monitoring and prospective ANSWER/HINT/DECLINE
  regulation are measured separately; the reported cross-model association is
  weak and imprecise (r = .17, n = 20).
* Al Nazi and Roy Dipta, "TRIAGE" (arXiv:2605.13414): prospective portfolio
  selection, ordering, and token allocation under a shared budget.
* Cao et al., "LLMs Know When They Know, but Do Not Act on It"
  (arXiv:2605.14186): model-originated FOK/JOL signals are consumed by an
  external per-model SVM harness that selects retry/stop actions.

The finite witness below separates a model-originated monitoring signal from
an external task-state cue. In the observed regime the two cues are perfectly
correlated, so a monitor-driven controller and a task-cue-driven controller
produce exactly the same actions for every observed state. Under an
intervention that changes only the monitor signal while holding the task cue
fixed, their actions diverge.

This is a logical identifiability witness, not an LLM measurement, a physical
calculation, or evidence about any particular model. The theorem shows why
observational monitor/action association is insufficient to identify which
input causally drives control; it does not establish that a real system has
either architecture.
-/

namespace HsHVerification.OrsonMonitoringControlIdentifiability

/-- A controller receives a model-originated monitor signal and an external
    task-state cue, then chooses a binary action (e.g. retry versus stop). -/
structure ControlArchitecture where
  monitor : Bool → Bool
  taskStateCue : Bool → Bool
  choose : Bool → Bool → Bool

/-- The action actually observed when both naturally correlated cues are present. -/
def observedAction (w : ControlArchitecture) (state : Bool) : Bool :=
  w.choose (w.monitor state) (w.taskStateCue state)

/-- The action under an intervention on the monitor signal, holding the
    external task-state cue at its naturally observed value. -/
def actionUnderMonitorIntervention
    (w : ControlArchitecture) (state forcedMonitor : Bool) : Bool :=
  w.choose forcedMonitor (w.taskStateCue state)

/-- The controller causally reads the monitor signal. -/
def monitorDriven : ControlArchitecture :=
  ⟨id, id, fun monitor _ => monitor⟩

/-- The controller ignores the monitor and instead reads the perfectly
    correlated external task-state cue. -/
def taskCueDriven : ControlArchitecture :=
  ⟨id, id, fun _ cue => cue⟩

/-- Two architectures agree on every naturally observed state. -/
def sameObservedActions (left right : ControlArchitecture) : Prop :=
  ∀ state, observedAction left state = observedAction right state

theorem monitor_and_task_cue_architectures_are_observationally_equal :
    sameObservedActions monitorDriven taskCueDriven := by
  intro state
  rfl

/-- Identical observed actions do not identify whether the model-originated
    monitor signal causally drives the controller. Intervening on that signal
    while holding the external cue fixed separates the two architectures. -/
theorem observed_agreement_does_not_identify_monitor_causation :
    sameObservedActions monitorDriven taskCueDriven ∧
    actionUnderMonitorIntervention monitorDriven false true ≠
      actionUnderMonitorIntervention taskCueDriven false true := by
  constructor
  · exact monitor_and_task_cue_architectures_are_observationally_equal
  · decide

#eval (
  observedAction monitorDriven false,
  observedAction taskCueDriven false,
  actionUnderMonitorIntervention monitorDriven false true,
  actionUnderMonitorIntervention taskCueDriven false true
)

#print axioms monitor_and_task_cue_architectures_are_observationally_equal
#print axioms observed_agreement_does_not_identify_monitor_causation

end HsHVerification.OrsonMonitoringControlIdentifiability


/-!
# Review-feature monoculture and error identifiability (assistant reconstruction, 2026-11-27)

External source:
* Hou, Zhang, Stacy, Black & Chandrasekaran, "Do AI Reviewers Converge?
  Diversity Collapse in Model-Generated Peer Review", Findings of EMNLP 2026,
  DOI: 10.18653/2026.findings-emnlp.1035.
* Public implementation: jackshengxinz/Review_Monoculture,
  ICLR_600/inter-review_similarity_eval/run_experiment1_random_pairwise.py,
  Git blob 7b59ab12b695979eb0aeb28032c463348fac547a.

The study measures review-text features and cross-paper embedding similarity.
Its own limitations state that these automated metrics do not fully measure
review correctness or quality, and that textual-output analysis is not the
full peer-review process. The public code additionally samples paper pairs
with replacement across pair draws and applies independent-sample tests
(ttest_ind, mannwhitneyu) to LLM and human scores generated from the same
pair set. The data files/results are not present in the inspected public
repository, so no reanalysis or corrected p-value is claimed.

The finite witnesses below establish two logical boundaries:
1. Maximal cross-paper feature similarity does not identify within-paper
   reviewer error agreement.
2. Marginal score multisets do not identify paired differences when the
   pairing map is discarded.

These are conditional mathematical counterexamples, not claims about the
actual ICLR-REVIEWS records, any model's correctness, or the empirical size
of the reported effects. They do not amend the frozen P1 protocol or paper.
-/

namespace HsHVerification.OrsonReviewFeatureErrorIdentifiability

abbrev Reviewer := Fin 2
abbrev Submission := Fin 2

def reviewerZero : Reviewer := ⟨0, by decide⟩
def reviewerOne : Reviewer := ⟨1, by decide⟩

/-- A deliberately constant measured feature projection for review text. -/
def constantReviewFeature (_reviewer : Reviewer) (_submission : Submission) : Nat := 0

/-- Number of ordered, distinct-paper pairs with matching projected features. -/
def crossPaperFeatureMatchCount
    (feature : Reviewer → Submission → Nat) : Nat :=
  (Finset.univ.filter (fun pair : Submission × Submission =>
    pair.1 ≠ pair.2 ∧
    feature reviewerZero pair.1 = feature reviewerZero pair.2)).card

/-- Number of submissions on which two reviewers have the same error status. -/
def errorAgreementCount
    (errors : Reviewer → Submission → Bool) : Nat :=
  (Finset.univ.filter (fun submission =>
    errors reviewerZero submission = errors reviewerOne submission)).card

/-- A world in which both reviewers share the same error status per submission. -/
def alignedErrors (_reviewer : Reviewer) (submission : Submission) : Bool :=
  decide (submission.val = 1)

/-- A world in which the two reviewers have opposite error status per submission. -/
def opposedErrors (reviewer : Reviewer) (submission : Submission) : Bool :=
  decide (reviewer.val = submission.val)

theorem constant_feature_is_maximally_cross_paper_matching :
    crossPaperFeatureMatchCount constantReviewFeature = 2 := by
  decide

theorem aligned_error_world_has_full_agreement :
    errorAgreementCount alignedErrors = 2 := by
  decide

theorem opposed_error_world_has_no_agreement :
    errorAgreementCount opposedErrors = 0 := by
  decide

/-- The same maximal cross-paper feature statistic is compatible with
    different within-paper error-agreement structures. -/
theorem maximal_feature_similarity_does_not_identify_error_agreement :
    crossPaperFeatureMatchCount constantReviewFeature = 2 ∧
    errorAgreementCount alignedErrors = 2 ∧
    errorAgreementCount opposedErrors = 0 := by
  exact ⟨
    constant_feature_is_maximally_cross_paper_matching,
    aligned_error_world_has_full_agreement,
    opposed_error_world_has_no_agreement
  ⟩

/-- A paired difference sequence retains the pairing of two score lists. -/
def pairedDifferences (left right : List Int) : List Int :=
  List.zipWith (fun x y => x - y) left right

def baselineScores : List Int := [0, 1]
def alignedComparisonScores : List Int := [0, 1]
def crossedComparisonScores : List Int := [1, 0]

theorem comparison_marginals_are_the_same :
    alignedComparisonScores.Perm crossedComparisonScores := by
  decide

theorem same_marginals_can_have_different_paired_differences :
    pairedDifferences baselineScores alignedComparisonScores ≠
      pairedDifferences baselineScores crossedComparisonScores := by
  decide

/-- Discarding pair identity loses information needed to reconstruct
    paired differences, even when the two comparison samples have identical
    marginal multisets. -/
theorem marginal_samples_do_not_identify_pairwise_differences :
    alignedComparisonScores.Perm crossedComparisonScores ∧
    pairedDifferences baselineScores alignedComparisonScores ≠
      pairedDifferences baselineScores crossedComparisonScores := by
  exact ⟨comparison_marginals_are_the_same,
    same_marginals_can_have_different_paired_differences⟩

#eval (
  crossPaperFeatureMatchCount constantReviewFeature,
  errorAgreementCount alignedErrors,
  errorAgreementCount opposedErrors,
  pairedDifferences baselineScores alignedComparisonScores,
  pairedDifferences baselineScores crossedComparisonScores
)

#print axioms maximal_feature_similarity_does_not_identify_error_agreement
#print axioms marginal_samples_do_not_identify_pairwise_differences

end HsHVerification.OrsonReviewFeatureErrorIdentifiability


/-!
# Semantic memory derivation: relation-deletion identifiability
Assistant reconstruction, 2026-11-27.

Primary source: Liu and Zhao, "Memory Is a Derivation: The Distributed-Evidence
Paradox in Long-Term Agents", arXiv:2609.36130, Appendix A, Lemma 1.

The source's representation-deletion boundary says that if two candidate
memories differ in a truth-conditional relation but the verifier receives
the same mention-only representation and evidence, a verifier factoring
only through that representation cannot distinguish the candidates.

The finite schema below keeps an abstract relation-licensing bit separate
from the view delivered to a verifier. It is a logical witness only:
not a model output, measured cognition, human annotation, empirical
verification result, or reproduction of DerivAudit.
-/

namespace HsHVerification.OrsonMemoryDerivation

/-- A candidate memory has mentioned entities, an evidence view, and a
    separate truth-conditional relation-licensing status. -/
structure MemoryCandidate where
  mentions : Finset Nat
  evidence : Finset Nat
  relationLicensed : Bool
  deriving DecidableEq

/-- The verifier's input projection omits the relation-licensing status. -/
def mentionEvidenceView (m : MemoryCandidate) : Finset Nat × Finset Nat :=
  (m.mentions, m.evidence)

/-- A verifier is correct on every candidate only if its output equals the
    candidate's relation-licensing status for the supplied view. -/
def relationVerifierCorrect
    (verify : (Finset Nat × Finset Nat) → Bool) : Prop :=
  ∀ m : MemoryCandidate, verify (mentionEvidenceView m) = m.relationLicensed

/-- If two candidates have the same verifier-visible projection but different
    relation-licensing statuses, no verifier using only that projection can
    classify both correctly. This is a generic fiber-identifiability result
    for the declared projection, not an empirical claim about any model. -/
theorem no_view_only_verifier_of_relation_ambiguity
    (left right : MemoryCandidate)
    (sameView : mentionEvidenceView left = mentionEvidenceView right)
    (differentLicense : left.relationLicensed ≠ right.relationLicensed) :
    ¬ ∃ verify : (Finset Nat × Finset Nat) → Bool,
        relationVerifierCorrect verify := by
  rintro ⟨verify, hcorrect⟩
  apply differentLicense
  calc
    left.relationLicensed = verify (mentionEvidenceView left) :=
      (hcorrect left).symm
    _ = verify (mentionEvidenceView right) := by rw [sameView]
    _ = right.relationLicensed := hcorrect right

/-- Two candidates retain the same mentions and evidence but differ in
    whether the relation between those mentions is licensed. -/
def licensedRelationCandidate : MemoryCandidate :=
  ⟨{1, 2}, {10, 20}, true⟩

def unlicensedRelationCandidate : MemoryCandidate :=
  ⟨{1, 2}, {10, 20}, false⟩

theorem relation_deletion_witness :
    mentionEvidenceView licensedRelationCandidate =
      mentionEvidenceView unlicensedRelationCandidate ∧
    licensedRelationCandidate.relationLicensed ≠
      unlicensedRelationCandidate.relationLicensed := by
  constructor <;> decide

theorem no_relation_blind_verifier :
    ¬ ∃ verify : (Finset Nat × Finset Nat) → Bool,
        relationVerifierCorrect verify := by
  exact no_view_only_verifier_of_relation_ambiguity
    licensedRelationCandidate unlicensedRelationCandidate
    relation_deletion_witness.1 relation_deletion_witness.2

#eval (
  decide (mentionEvidenceView licensedRelationCandidate =
    mentionEvidenceView unlicensedRelationCandidate),
  licensedRelationCandidate.relationLicensed,
  unlicensedRelationCandidate.relationLicensed
)

#print axioms no_view_only_verifier_of_relation_ambiguity
#print axioms relation_deletion_witness
#print axioms no_relation_blind_verifier

end HsHVerification.OrsonMemoryDerivation


/-!
# Detection versus failure prediction (assistant reconstruction)

This finite witness separates the two AUROC targets defined by Goel,
Bandyopadhyay, and Shenk (2026), arXiv:2608.07528:
(1) detecting an injected corruption against a clean trace, and
(2) predicting failure versus recovery within corrupted traces.

The four-point sample is a logical counterexample only. It is not the
paper's dataset, an LLM output, a measured cognition result, or a physical
fixture. It demonstrates that perfect corruption detection does not
logically entail failure prediction above chance.
-/
namespace HsHVerification.OrsonDetectionFailureAUC

/-- Two corrupted traces, one failed and one recovered. -/
def corrupted : Finset (Fin 4) := {0, 1}

/-- Two matched clean traces. -/
def clean : Finset (Fin 4) := {2, 3}

/-- The corrupted trace at index 0 fails. -/
def failed : Finset (Fin 4) := {0}

/-- The corrupted trace at index 1 recovers. -/
def recovered : Finset (Fin 4) := {1}

/-- The probe detects corruption, but is constant across corrupted traces. -/
def probeScore (i : Fin 4) : Nat :=
  if i.val < 2 then 1 else 0

/-- Standard empirical AUC pair credit: win = 1, tie = 1/2, loss = 0. -/
def pairCredit (positiveScore negativeScore : Nat) : ℚ :=
  if positiveScore > negativeScore then 1
  else if positiveScore = negativeScore then (1 / 2 : ℚ)
  else 0

/-- Pairwise empirical AUC over finite positive and negative subsets. -/
def auc (pos neg : Finset (Fin 4)) : ℚ :=
  (pos.product neg).sum (fun pair =>
    pairCredit (probeScore pair.1) (probeScore pair.2)) /
    ((pos.card * neg.card : ℕ) : ℚ)

/-- Target 1: distinguish injected-corruption traces from clean traces. -/
def detectionAuc : ℚ :=
  auc corrupted clean

/-- Target 2: distinguish failed from recovered traces within the corrupted subset. -/
def failureAuc : ℚ :=
  auc failed recovered

theorem detection_auc_is_perfect : detectionAuc = 1 := by
  norm_num [detectionAuc, auc, corrupted, clean, pairCredit, probeScore,
    Finset.sum_product]

theorem failure_auc_is_chance : failureAuc = (1 / 2 : ℚ) := by
  norm_num [failureAuc, auc, failed, recovered, pairCredit, probeScore]

/-- A finite witness refuting the implication from perfect detection to
    above-chance prediction of downstream failure. -/
theorem perfect_detection_does_not_imply_failure_prediction :
    detectionAuc = 1 ∧ failureAuc = (1 / 2 : ℚ) := by
  exact ⟨detection_auc_is_perfect, failure_auc_is_chance⟩

#eval (detectionAuc, failureAuc)

#print axioms detection_auc_is_perfect
#print axioms failure_auc_is_chance
#print axioms perfect_detection_does_not_imply_failure_prediction

end HsHVerification.OrsonDetectionFailureAUC


/-!
# Latent semantic-use identifiability (assistant reconstruction, 2026-12-16)

Motivation: the retrieval-admissibility audit distinguishes record exposure,
observable disclosure, latent semantic use, decision incorporation, and
correctness. An exposure intervention can identify a change in disclosure
under its assumptions without identifying whether the exposed record was
internally used: an answer may also be available from parametric knowledge or
another source, and an internal use may not be verbalized.

This finite model supplies both positive-disclosure and silent-use witnesses.
It is deliberately permissive, not an empirical causal model. The theorems
show non-identifiability from the declared two-field readout (exposure,
disclosure); they do not establish that any actual model uses or ignores a
record. They do not modify P1 issue #564, its frozen protocol, dataset, trial,
manuscript, or paper gate.
-/

namespace HsHVerification.OrsonLatentUseIdentifiability

/-- A candidate world separates observed exposure, latent semantic use,
    an alternative answer source, and whether the result is reported. -/
structure LatentUseWorld where
  exposed : Bool
  semanticUse : Bool
  alternativeSource : Bool
  reportingChannel : Bool
  deriving DecidableEq

/-- Minimal disclosure rule: the record is exposed, some source supplies the
    target content, and the reporting channel expresses it. -/
def targetDisclosure (w : LatentUseWorld) : Bool :=
  w.exposed && (w.semanticUse || w.alternativeSource) && w.reportingChannel

/-- The observer sees exposure and target disclosure, but not latent use. -/
abbrev ObservableReadout := Bool × Bool

def observable (w : LatentUseWorld) : ObservableReadout :=
  (w.exposed, targetDisclosure w)

/-- Positive disclosure generated through semantic use. -/
def usePositive : LatentUseWorld := ⟨true, true, false, true⟩

/-- The same positive disclosure generated through an alternative source. -/
def noUsePositive : LatentUseWorld := ⟨true, false, true, true⟩

/-- Semantic use occurs but the reporting channel is silent. -/
def useSilent : LatentUseWorld := ⟨true, true, false, false⟩

/-- No semantic use and a silent reporting channel. -/
def noUseSilent : LatentUseWorld := ⟨true, false, false, false⟩

/-- Positive disclosure does not identify whether semantic use occurred. -/
theorem positive_disclosure_does_not_identify_semantic_use :
    observable usePositive = observable noUsePositive ∧
    usePositive.semanticUse ≠ noUsePositive.semanticUse := by
  decide

/-- Absence of disclosure does not identify absence of semantic use. -/
theorem silence_does_not_identify_absence_of_semantic_use :
    observable useSilent = observable noUseSilent ∧
    useSilent.semanticUse ≠ noUseSilent.semanticUse := by
  decide

/-- No total resolver from exposure/disclosure alone can recover semantic
    use correctly in every world admitted by this model. -/
theorem no_observation_only_semantic_use_resolver :
    ¬ ∃ resolve : ObservableReadout → Bool,
      ∀ world : LatentUseWorld,
        resolve (observable world) = world.semanticUse := by
  rintro ⟨resolve, hresolve⟩
  have hleft := hresolve usePositive
  have hright := hresolve noUsePositive
  have hobs : observable usePositive = observable noUsePositive := by decide
  rw [hobs] at hleft
  have hneq : usePositive.semanticUse ≠ noUsePositive.semanticUse := by decide
  exact hneq (hleft.symm.trans hright)

#eval (observable usePositive, observable noUsePositive,
  observable useSilent, observable noUseSilent)

#print axioms positive_disclosure_does_not_identify_semantic_use
#print axioms silence_does_not_identify_absence_of_semantic_use
#print axioms no_observation_only_semantic_use_resolver

end HsHVerification.OrsonLatentUseIdentifiability


/-!
# Binary versus three-way intervention-design identifiability
(assistant reconstruction, 2026-12-19)

Motivation: Singh, Linzen & Ravfogel, "Can LLMs Introspect? A Reality Check"
(COLM 2026), distinguish an activation intervention from a matched
input-level intervention ("gaslight"). In a binary control/activation
design, an introspection-specific detector and a generic anomaly detector
can agree on every observed condition. Adding the input-level condition
makes their predictions diverge.

The response functions below are idealized competing hypotheses, not
measured model outputs. This finite witness formalizes a design property:
the binary condition set does not identify which hypothesis generated the
responses, while the three-way condition set separates these two specified
hypotheses. It does not establish that any real model implements either
mechanism, nor that the introspection-specific hypothesis constitutes a
second-order meta-representation.

Comparator: Macar et al., "Mechanisms of Introspective Awareness,"
ICML 2026, PMLR 306, pp. 85403–85429. Their distributed MLP gate/evidence-
carrier findings provide mechanistic evidence for activation-perturbation
detection; they do not by themselves settle the stronger second-order
construct criterion.
-/

namespace HsHVerification.OrsonInterventionDesignIdentifiability

inductive InterventionCondition where
  | control
  | activation
  | input
  deriving DecidableEq, Repr

/-- Idealized detector that responds specifically to activation intervention. -/
def introspectionSpecificResponse : InterventionCondition → Bool
  | .control => false
  | .activation => true
  | .input => false

/-- Idealized detector that flags either activation- or input-level anomaly. -/
def genericAnomalyResponse : InterventionCondition → Bool
  | .control => false
  | .activation => true
  | .input => true

/-- The original two-way protocol observes only control and activation trials. -/
def binaryReadout (f : InterventionCondition → Bool) : Bool × Bool :=
  (f .control, f .activation)

/-- The three-way protocol adds an input-only intervention condition. -/
def threeWayReadout (f : InterventionCondition → Bool) : Bool × Bool × Bool :=
  (f .control, f .activation, f .input)

/-- Binary agreement cannot identify which of these two mechanisms is present. -/
theorem binary_design_does_not_identify_mechanism :
    binaryReadout introspectionSpecificResponse =
      binaryReadout genericAnomalyResponse := by
  rfl

/-- The matched input-level condition separates the two specified mechanisms. -/
theorem three_way_design_separates_mechanism :
    threeWayReadout introspectionSpecificResponse ≠
      threeWayReadout genericAnomalyResponse := by
  decide

#eval (
  binaryReadout introspectionSpecificResponse,
  binaryReadout genericAnomalyResponse,
  threeWayReadout introspectionSpecificResponse,
  threeWayReadout genericAnomalyResponse
)

#print axioms binary_design_does_not_identify_mechanism
#print axioms three_way_design_separates_mechanism

end HsHVerification.OrsonInterventionDesignIdentifiability


/-!
# OV-100 common-source posterior ceiling (assistant reconstruction, 2026-12-19)

This is a formalization of the explicitly stipulated synthetic likelihood
model in the Orson h1614:s4 audit. It is not a model of measured LLM behavior.

Parameters:
* prior target probability pi = 1/10;
* common-source contamination probability q = 2/25;
* true and contaminated-source positive-report rate c = t = 9/10;
* clean-source false-positive rate f = 1/50.

For N all-positive reports, the likelihood ratio of the clean false-source
component to the true component is (f/t)^N = (1/45)^N. The theorem below
establishes that every finite-N posterior is strictly below the common-source
ceiling. The exact boundary expression is 25/43.

The convergence of (1/45)^N to zero is not formalized here. No LLM trial,
empirical probability estimate, or P1 protocol change is represented.
-/

namespace HsHVerification.OrsonOV100Likelihood

def prior : ℚ := 1 / 10
def contamination : ℚ := 2 / 25
def likelihoodRatio (n : ℕ) : ℚ := (1 / 45) ^ n

def denominator (n : ℕ) : ℚ :=
  prior + (1 - prior) *
    (contamination + (1 - contamination) * likelihoodRatio n)

def posterior (n : ℕ) : ℚ := prior / denominator n

def ceiling : ℚ := 25 / 43

theorem denominator_positive (n : ℕ) : 0 < denominator n := by
  unfold denominator prior contamination likelihoodRatio
  positivity

theorem common_source_ceiling_identity :
    prior / (prior + (1 - prior) * contamination) = ceiling := by
  norm_num [prior, contamination, ceiling]

/-- For every finite number of all-positive reports, the posterior remains
    strictly below the irreducible common-source ceiling. -/
theorem finite_posterior_strictly_below_ceiling (n : ℕ) :
    posterior n < ceiling := by
  have hden : 0 < denominator n := denominator_positive n
  rw [posterior, div_lt_iff₀ hden]
  norm_num [ceiling, denominator, prior, contamination, likelihoodRatio]
  have hpow : 0 < (1 / 45 : ℚ) ^ n :=
    pow_pos (by norm_num) n
  nlinarith [hpow]

theorem one_report_exact :
    posterior 1 = 125 / 238 := by
  norm_num [posterior, denominator, prior, contamination,
    likelihoodRatio]

#eval (posterior 1, ceiling)

#print axioms denominator_positive
#print axioms common_source_ceiling_identity
#print axioms finite_posterior_strictly_below_ceiling
#print axioms one_report_exact

end HsHVerification.OrsonOV100Likelihood


/-!
# Behavioral equivalence does not identify second-order mechanism
Assistant reconstruction, 2026-12-20.

This finite witness encodes the distinction made explicitly by Singh,
Linzen & Ravfogel (COLM 2026, section 4.3 and footnote 4): source-specific
reports can arise through first-order signature detection, and source
discrimination is not definitionally equivalent to second-order
meta-representation.

The two mechanism classes below are intentionally distinct but are assigned
the same observable report function. This is a logical counterexample to
behavior-only mechanism identification, not a claim that either mechanism
exists in a real model and not an empirical result.
-/

namespace HsHVerification.OrsonSecondOrderMechanismIdentifiability

inductive InterventionSource where
  | control
  | activation
  | input
  deriving DecidableEq, Repr

inductive ReportLabel where
  | noIntervention
  | activationIntervention
  | inputIntervention
  deriving DecidableEq, Repr

inductive MechanismClass where
  | firstOrderSignatureDetector
  | secondOrderMetaRepresentation
  deriving DecidableEq, Repr

/-- A first-order signature detector can learn a distinct cue for each source. -/
def firstOrderSignatureReport : InterventionSource → ReportLabel
  | .control => .noIntervention
  | .activation => .activationIntervention
  | .input => .inputIntervention

/-- A second-order monitor may produce the same reports on the tested design. -/
def secondOrderMonitorReport : InterventionSource → ReportLabel :=
  firstOrderSignatureReport

theorem report_functions_are_observationally_equal :
    firstOrderSignatureReport = secondOrderMonitorReport := by
  rfl

theorem mechanism_classes_are_distinct :
    MechanismClass.firstOrderSignatureDetector ≠
      MechanismClass.secondOrderMetaRepresentation := by
  decide

/-- No resolver using only this report function can identify both distinct
    mechanism classes when their observable functions are identical. -/
theorem behavior_only_cannot_identify_mechanism :
    ¬ ∃ resolver : (InterventionSource → ReportLabel) → MechanismClass,
      resolver firstOrderSignatureReport =
        MechanismClass.firstOrderSignatureDetector ∧
      resolver secondOrderMonitorReport =
        MechanismClass.secondOrderMetaRepresentation := by
  intro h
  rcases h with ⟨resolver, hFirst, hSecond⟩
  rw [← report_functions_are_observationally_equal] at hSecond
  have hEq :
      MechanismClass.firstOrderSignatureDetector =
        MechanismClass.secondOrderMetaRepresentation :=
    hFirst.symm.trans hSecond
  exact MechanismClass.noConfusion hEq

#eval (
  firstOrderSignatureReport .control,
  firstOrderSignatureReport .activation,
  firstOrderSignatureReport .input
)

#print axioms report_functions_are_observationally_equal
#print axioms mechanism_classes_are_distinct
#print axioms behavior_only_cannot_identify_mechanism

end HsHVerification.OrsonSecondOrderMechanismIdentifiability
