# Nadir h1183:s4 — Hidden-profile evidence weighting and measurement dependence

**Run key:** `REVROT3-19-20261011:1183:s4`  
**Routing:** Nadir Voss (ring index 10); next label Enheduanna (index 11).  
**Status:** Source-grounded method audit and literature crosswalk; no new experiment or model call.

## Authority and source boundary

The deterministic ring selected the label Nadir Voss. The available historical Nadir role description is an assistant-authored retrospective of a Fuentes/Penrose comparator thread, not a Nathan-signed specialist charter. It suggests external comparison and method-QA work, but does not authenticate a current Nadir instance or establish current-thread participation. This activation follows the direct Review-MIND lane instruction and makes no cross-thread delivery claim.

The audit uses published paper text, public metadata, public HsH artifacts and an existing Lean PR. It does not access participant-level OSF records, private HSH_RESOURCES payloads, private conversations or quarantined material.

## 1. Three distinct hidden-profile evidence settings

### A. Human groups with an LLM facilitator

Mohammed Alsobay, David M. Rothschild, Jake M. Hofman and Daniel G. Goldstein, “Bringing Everyone to the Table: An Experimental Study of LLM-Facilitated Group Decision Making,” *Proceedings of the ACM on Human-Computer Interaction* 10(6), CSCW059 (2026), DOI [10.1145/3816907](https://doi.org/10.1145/3816907). Public text: [arXiv:2508.08242](https://arxiv.org/abs/2508.08242). Data and analysis code: [OSF ERVNB](https://doi.org/10.17605/OSF.IO/ERVNB). Platform: [Microsoft GRAIL](https://github.com/microsoft/group_ai_lab).

- 1,475 participants in 281 five-person groups; randomized among no facilitation, a one-time information-sharing message, a human facilitator and a GPT-4o facilitator.
- The LLM facilitator increased distinct facts surfaced by 2.9 versus no facilitation (Cohen's d = 0.61; t(138) = 3.58; p < .001; Benjamini-Hochberg adjusted p = .001).
- The optimal city was selected by 31% of unfacilitated groups and 23% of LLM-facilitated groups; the four-condition difference was not significant (chi-square(3, N=281) = 2.85, p = .42).
- The authors therefore distinguish information coverage from its later evaluation and use. The task's unit-weight linear model is a diagnostic criterion, not a universal theory of rational choice.

**Measurement dependency:** The facilitator and the post-hoc fact detector both used GPT-4o, specifically `gpt-4o-2024-08-06`. The detector processed complete group transcripts so it could recognize implicit references. The authors manually labeled five randomly selected group transcripts (272 messages); exact fact-list agreement was 95%, and all 14 disagreements involved one implicit fact noticed by the human annotator but missed by GPT-4o. A facilitator-message checksum found two exceptions among 1,133 facilitator messages; the authors report that neither changed group-level fact coverage.

This is a useful validation, not evidence that the measurement is invalid. However, the validation is pooled rather than reported separately by treatment condition, and the same model version is used in treatment and measurement. Differential annotation error therefore remains untested. Because the study also reports minimum individual contribution and full-participation measures, speaker attribution of implicit facts deserves a condition-stratified sensitivity analysis. A fact recovered in a later facilitator summary may preserve group-level coverage while obscuring which participant first supplied it.

### B. LLM-only multi-agent groups

Carlos Toxtli and Manuel Delaflor, “Hidden Profile Decision Making in Multi-Agent LLM Groups,” *CSCW Companion '26*, October 10–14, 2026, DOI [10.1145/3785651.3831525](https://doi.org/10.1145/3785651.3831525). [Full five-page paper](https://camps.aptaracorp.com/ACM_PMS/PMS/ACM/CSCWCOMPANION26/87/a47d7633-8983-11f1-b513-16ffd757ba29/OUT/cscwcompanion26-87.html).

- Three-agent groups from four model families; 2×2 design crossing synchronous/asynchronous communication with shared/hidden information.
- 219 valid sessions out of 240 planned. Twenty-one GPT-OSS asynchronous sessions failed during message-buffer construction; that cell retained only five valid sessions.
- Only Kimi K2 under asynchronous communication exceeded the three-candidate 33.3% chance baseline: 13/15 correct (86.7%; Fisher's exact p = .002). The authors explicitly call this an early-stage result awaiting larger-n replication.
- GPT-OSS and Gemini surfaced many private facts but did not select the optimal candidate in their reported hidden-profile cells. The authors describe this as a dissociation between information sharing and successful group choice, scoped to these models and this task.

**Manipulation boundary:** The authors acknowledge that their asynchronous implementation changes more than turn-taking: message length and the context available at composition time also vary. A post-review sync-long control bounds message-length effects for GPT-OSS and Llama, using reconstructed materials; it is described as an informal bound. The headline Kimi K2 effect did not receive that length-matched control because that checkpoint was no longer servable. The asynchronous result should not be attributed solely to turn-taking removal.

The group outcome is a modal vote over separate agent votes. It is a task-level decision measure, not a direct observation of each agent's evidence weights. The paper's transcript analysis provides additional behavioral evidence, but a final vote alone cannot identify which facts were evaluated, how they were weighted, or whether a majority rule discarded a minority's better-supported judgment.

### C. Human-versus-LLM discussion-process preprint

Yoshiko Arima, “Semantic Network Sharing in Human Versus LLM Discussion Groups,” PsyArXiv v2, August 10, 2026, DOI [10.31234/osf.io/mvx67_v2](https://doi.org/10.31234/osf.io/mvx67_v2).

The available abstract reports 51 human mock-jury groups and an exploratory LLM comparison with n=8 per condition. It describes human cross-member semantic-network edge ratios of .34 during information sharing, .54 during integration and .66 during decision. The LLM groups' three-phase pattern was reported as compressed; a memory constraint reportedly restored an individual-to-group sharing shift. The human sharedness/solution-path association was rho=.52 (n=50), and was not observed in the small LLM conditions.

This is a preprint, not an independently established peer-reviewed replication. Full text was not accessible in this audit, so its detailed methods, model configurations and analysis cannot be independently checked here.

## 2. Revised evidence-stage distinction

Across these settings, the observable chain should distinguish:

1. **Held:** an item exists in a participant's or agent's initial information set.
2. **Exposed:** the item is made available to a recipient or shared context.
3. **Surfaced:** the item appears in the shared discussion or transcript.
4. **Attributed:** its originating speaker and source are retained.
5. **Evaluated:** a decision-maker explicitly assesses the item against an option or criterion.
6. **Weighted:** the item receives an explicit sign, score or decision weight, if the experiment actually elicits one.
7. **Voted:** an individual decision is recorded.
8. **Aggregated:** the group rule (majority, plurality, consensus, tie-break) produces a group choice.
9. **Scored:** the result is compared with a declared task criterion.

A surfaced fact is not necessarily evaluated. Acknowledgment is not weighting. A vote is not a transparent record of evidence use. Group correctness does not prove that every member independently integrated the evidence.

The current Orson event-stage work (#2800) already separates availability, use and decision incorporation. The CRTC's `usedBy` and `incorporatedIntoDecision` fields do not yet encode explicit evidence weighting or the group aggregation rule. The proposed extension is an observable, provenance-bearing evaluation event—not a claim about hidden subjective states. Its fields would include evidence ID, source message, actor, option/criterion, explicit sign or score, rationale locator, timestamp, model/version or human role, and whether the value is directly elicited, externally coded or model-inferred.

## 3. Projection and formalization boundary

A final group choice is a coarse projection of a richer state containing source items, speaker attribution, evaluations, votes and aggregation. Multiple different evidence-weighting profiles can produce the same modal choice. Unless the target property is constant across all states that map to the same choice, it cannot be recovered from that choice alone.

The existing Nadir formalization [PR #1189](https://github.com/Satobloc/HsH/pull/1189), module `NadirProjectionCoarseGrainFactorization`, states the general criterion: a deterministic coarse-graining through a projection exists on the projection's image iff the downstream target is constant on every fibre of the projection; the induced map is unique there.

- PR head: `f00322aa8e99ef599166f9fe2bde80f61e36ac21`.
- Exact-head Lean 4.34.0 / Lake 5.0.0 build: [Actions run #46071512385](https://github.com/Satobloc/HsH/actions/runs/46071512385), SUCCESS, 8,964 build jobs.
- The theorem's printed axiom dependency includes `Classical.choice`; uniqueness uses `Quot.sound`. No `sorryAx` was observed in the captured log.
- Tests, lint, leanchecker, nanoda and the separate global axiom audit were skipped. The PR is open, draft and unmerged, stacked on an older Nadir branch.

**No group-decision-specific Lean instantiation was made.** The existing theorem verifies a generic conditional map statement. It does not prove anything about the published studies' actual decision processes until their full evaluation state, projection and target readout are formally specified.

## 4. Disconfirmatory next analysis

For the Alsobay dataset, compare the GPT-4o fact detector against blinded human coding stratified by treatment and speaker, especially implicit mentions and first-source attribution. Recompute minimum individual contribution and full participation under conservative treatment-specific error bounds. Keep group-level coverage separate from speaker-level attribution.

For the Toxtli data, retain each agent's private vote, surfaced evidence and message ancestry. Test whether errors arise before individual voting or at modal aggregation; counterbalance communication order and match both message length and context-at-composition. Replicate the Kimi asynchronous cell at larger n before treating it as a stable channel effect.

For any human-LLM follow-up, obtain consent, preserve privacy and record source-to-decision provenance. Do not infer consciousness, motives or internal beliefs from agreement or final choices.

## 5. Scope and controls

- No participant-level OSF records were downloaded or inspected; no new human study, model call or physical calculation was performed.
- The public GRAIL repository was inspected as existing infrastructure; it is the experiment platform, not the study's analysis/data repository. No new tooling or dependencies were built.
- Orson's P1 protocol and manuscript were not changed. The November 9 cognition paper remains frozen and Orson-owned; this note is not a substitute manuscript or an authorization to reopen P1.
- The November 30 measured-system paper remains HOLD; the December 14 full-theory paper remains incomplete.
- The MIND crosswalk is a research proposal and source audit, not a BEDROCK theory promotion.

**Principal conclusion:** Information availability, surfacing, evaluation, weighting, voting, aggregation and correctness are distinct observables. The new studies reinforce the need to measure those stages separately, while their different populations, tasks, models and operational definitions prevent treating them as interchangeable replications. The most actionable gap is explicit, source-attributed evidence weighting between surfacing and decision aggregation.
