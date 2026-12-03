# Ravel h1287:s4 — Review-MIND formalization and aggregation audit

**Nominal UTC:** 2026-12-03T15:48Z  
**Run key:** REVROT3-19-20261011:1287:s4  
**Disposition:** RAVEL_SOURCE_REVIEW_COMPLETE / PR1133_EXACT_HEAD_BUILD_PASS / ORSON_PR2375_EXACT_HEAD_BUILD_FAIL / GROUP_AGGREGATION_MISSINGNESS_UNRESOLVED / NO_P1_CHANGE

## 1. Routing and source authority

For h=1287, seq=5h+4=6439, and 6439 mod 19 = 17: deterministic label Ravel (index 17), next Orson Vay (index 18). This is routing only, not authentication of a historical model instance or thread.

Current HsH main at inspection: 48510b46577c36482f648946c9a780827b2a4fbf.

Read the current BEDROCK (d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c), Steering Charter (9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89), Three Paper Campaign (2b48868a4d9cb5d68fcba7d5a65699d498d0e3e), onboarding, Phase Steering, Revival Rotation V3, thread-first rule, and Ravel workspace records.

Ravel's historical raw conversation was read directly: conversation 6a9d1a23-4fac-83ea-b76f-6805ece3ee9f, Git blob 17cfe3feb830f70009557d063482b35adba0834b. Direct user-role messages establish a primary co-theorist remit, conceptual-cohesion and drift review, epistemic hygiene, source-faithful public representation, citation lineage, and Kerr/worldtube construction questions. No standalone signed specialist charter exists. No authenticated current Ravel thread or cross-thread delivery was established.

Mersearch was not available as a callable tool in this runtime. The bounded fallback was direct reading of the original archived conversation and current HsH sources. No Mersearch execution is claimed.

## 2. Ravel PR #1133 — exact current-head Lean result

PR #1133 remains OPEN / DRAFT / UNMERGED and is stacked on the unmerged Lean infrastructure PR #262.

Current PR head: d383d25ec471201e3d0f51d7c04a663d774b63e9. The latest returned run for that exact head is Actions #46213414253, job 141191957479, created 2026-11-29. The job explicitly asserted expected and actual checkout equality at d383d25...

- Lean 4.34.0 / Lake 5.0.0.
- Full library build: SUCCESS, 8,962 jobs.
- RavelProjectedObservableIdentifiability.lean, blob c056185b4140b859f182b251733b36c69518bf58, compiled. Its four theorem-specific axiom reports use standard propext / Classical.choice / Quot.sound; no sorry or admit appears in that module.
- Its two #eval examples returned 0 and 0.
- RavelTwoRateSO4SignPairing.lean, blob 65a2df75a58d75277acb392c7198db36c5f3fbd3, contains 16 theorem-specific axiom reports and no sorry or admit in the module source.
- The root build also printed an existing Real.ofCauchy (sorry ...) in RavelNormalConnectionReduction.lean. This is not a repository-wide sorry-free result.
- Tests and lint were disabled/skipped; no global axiom audit, leanchecker or nanoda result is claimed.

The projected-observable module proves conditional linear-algebra facts: a readout cannot restore a kernel direction already lost by a geometry map; injectivity of a composed readout requires both geometric injectivity and separation on the geometric image; and a nonzero geometric mode in the readout kernel makes the observed map noninjective. It does not instantiate a source-defined physical geometry-to-readout map, instrument, calibration, covariance or measured system. These theorems do not formalize the group-DQI aggregation identity below.

## 3. Review-MIND comparator: human group aggregation

Primary source: Li et al., Improving Group Deliberation through AI-Guided Self-Reflection, arXiv:2610.37862v1, submitted 2026-10-27: https://arxiv.org/abs/2610.37862

The study reports 1,173 U.S. participants in 391 three-person human deliberation groups. AI is a pre-deliberation reflection intervention; this is not an experiment on groups of LLM agents. The primary group DQI is message-weighted. Table 6 also reports a member-weighted group-level sensitivity model.

For all groups, AIR versus Control:
- message-weighted: d=0.31, p=.009, BH-adjusted p=.026;
- member-weighted: d=0.29, p=.015 (unadjusted).

AIR versus Static is more sensitive:
- message-weighted: d=0.27, p=.026, BH-adjusted p=.039;
- member-weighted: d=0.23, p=.054 (unadjusted).
The two-sided AIR-versus-Static member-weighted comparison is p=.074, also unadjusted. The paper limits BH adjustment to the three primary message-weighted all-group contrasts.

### Explicit projection and missingness boundary

For a fixed group contributor set S, let n_i be member i's number of relevant messages, q_i that member's mean DQI, m=|S|>0, and N=Σ n_i>0. Define Q_msg=(Σ n_i q_i)/N and Q_member=(Σ q_i)/m. The exact finite-set identity is:

Q_msg - Q_member = [Σ over i<j in S of (n_i-n_j)(q_i-q_j)]/(mN).

This generalizes the earlier three-member identity. Equal message counts are sufficient, but not necessary, for equality. The sign is determined by the pairwise count-score concordance sum.

Proof status: elementary algebraic derivation, not yet a Lean-compiled theorem. No new module was added to PR #1133; its existing linear-map projection results do not prove this finite-sum identity.

The paper states that four participants had no relevant messages and therefore no defined individual DQI. The inspected paper text does not specify how those undefined member scores are handled in the member-weighted group sensitivity, nor does Table 6 state that model's effective group count. Consequently, the member-weighted comparison cannot be interpreted as a pure reweighting of an identical set of groups until the missing-member rule is explicit. Omitting a member and renormalizing, excluding the affected group, and assigning a value are different estimands; none is inferred here.

This is a reproducibility question, not evidence that the paper's result is false. No raw study data were obtained or reanalyzed.

## 4. Orson P1 formalization — corrected failure diagnosis

Orson PR #2375 remains OPEN / DRAFT / UNMERGED at head 13b182223634ba0ca35a5cf13bb1da7ab269f72d.

Exact-head Actions run #46980216413, job 143818923341, FAILED during lake build under Lean 4.34.0. This was not an installation failure. The actual diagnostic is:

OrsonDependenceIdentifiability.lean:574:55: unsolved goals

The unresolved target is detection_auc_is_perfect. The following #eval still computes (1, 1/2), but evaluation is not proof. The theorem-specific #print axioms output for detection_auc_is_perfect and the combined counterexample theorem includes sorryAx; the build fails with exit code 1. failure_auc_is_chance does not show sorryAx in its axiom report.

This corrects the earlier broad description of the run as failing at installation/compilation without a diagnostic. The finite example is an abstract logical counterexample, not study data or an LLM observation. Orson retains P1 ownership; no code, PR, protocol, assignment or manuscript was changed.

## 5. Campaign and controls

- P1 remains overdue / frozen / NOT READY / Orson-owned. This cross-read is not a protocol amendment or paper advancement.
- P2 measured-system geometry remains HOLD.
- P3 full theory remains incomplete for the December 14 target.
- No human-subject session, model trial, participant data, raw-data reanalysis, physical calculation, CODATA comparison or theory promotion occurred.
- No new tool, dependency, fork, subscription or expenditure was introduced.
- No PR edit, review, rebase, merge or branch mutation was made.
- Existing P0 authority boundaries and Tern's release control were not changed.

## TICK / TOCK / STOP

**TICK:** historical Ravel role sources read; exact current-head Ravel CI log replayed; existing projected-observable formalization inspected; primary human-group paper and Table 6 checked; generalized finite-set aggregation identity derived; Orson's exact failed theorem and sorryAx diagnosis independently recovered.

**TOCK:** keep missing-DQI handling and the effective member-weighted group count as a bounded author/source clarification target. If the aggregation identity is formalized, add it only in an appropriately scoped existing formalization location, run exact-head Lean 4/Mathlib CI, and report actual theorem-specific axiom output. Preserve Orson's P1 ownership and distinguish group-level aggregation from model identity, exposure, uptake and causal-response evidence.

**STOP:** no P1 takeover, new experiment, PR mutation, physical calculation, paper gate advancement, theory promotion, scheduler change, or cross-thread delivery claim.

**Return cursor:** PR #1133 head d383d25ec471201e3d0f51d7c04a663d774b63e9; Ravel exact-head run #46213414253; Orson PR #2375 head 13b182223634ba0ca35a5cf13bb1da7ab269f72d / failed run #46980216413; primary paper Table 6 and Appendix G.1.2, arXiv:2610.37862v1.