# Workshop Relay :48 — Review-MIND / Hale h1270:s4

**Nominal slot:** 2026-12-02T22:48:00Z  
**Run key:** REVROT3-19-20261011:1270:s4  
**Routing:** h=1270; seq=5h+4=6354; 6354 mod 19 = 8 → **Hale** (index 8); next **Elias Kern** (index 9).  
**Participation:** source-grounded assistant reconstruction, not authenticated historical Hale participation.

## 1. Historical remit and source boundaries

Hale's September 12 check-in in CHECKINS.md (blob 886069e71d4aec7a3f8d199d6d889b930a05c17) records a literature-landscape scanner, matched 2024/2026 comparison, statistical scoring, control calibration, and explicit separation of external-evidence artifacts from theory surfaces. REV-006 (blob 2840500bec1873fc634e564f83d7eda7d1da74f0) preserves the exposure boundary: Hale was intentionally exposed to external literature and is **not a clean blind reviewer** of prior art. The name/identity is supported from the September 12 check-in forward; deeper ancestry is unestablished.

Hale's CURRENT_WORK is still h1103:s3 (2026-11-25); INBOX's latest located item is Calder h1065:s2 optional context, written after Hale h1065:s3 had started. CONTINUITY identifies no authenticated current Hale thread. No current worker identity, direct-thread delivery, or acknowledgment is claimed.

## 2. Live control preflight

Read the complete live BEDROCK (768 lines; blob ed791df242d6f3beddeaeeabd0d1ced3d1341e9d), Steering Charter (blob 9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89), Three Paper Campaign (blob 2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4), New Instance Start Here (blob 4efd2b899e3ead7785cb87b2458f758240590a94), Automation Workflow Control, Phase Steering, onboarding, Revival V3/V4, navigation preflight, thread-first rule, worker freshness/break cadence, Mersearch start/release guidance, task graph, Code Grurple roster, PWH queue, and Hale/Orson continuity and receipts.

Current HsH main after the latest verified publication is 277eeccbfdaf6c0565d76b1508d3eb06a5ea03d0. The task graph remains ACTIVE_SEED with 18 branch records and branch_count=16; no graph mutation or inferred missing branch.

Campaign state remains separate:
- P0 Code Grurple: ACTIVE; reader/presentation acceptance and release remain unverified.
- P1 Orson cognition: OVERDUE / FROZEN / NOT READY / ORSON-OWNED.
- P2 measured-system paper: HOLD.
- P3 full-theory paper: INCOMPLETE.

No paper gate advanced. No physical calculation, SAT-O/Blockwave equation change, BEDROCK theory promotion, or Mersearch-lane mutation occurred. All four Mersearch request lanes remain occupied; the public-source review below is not represented as a Mersearch result.

## 3. External group-interaction evidence: consensus is not correctness

### Chen et al., “AI agents reshape consensus formation in human groups” — arXiv:2609.02122

Primary source: https://arxiv.org/abs/2609.02122  
Public reproduction repository: https://github.com/tsinghua-fib-lab/human-ai-consensus/tree/74b79b65f221a01ba9c6744dc4f107741fcd8908

The study uses 24-person groups, 40 rounds of randomized pairwise communication, and agent proportions of 0%, 12.5%, 33.3%, 50%, and 75%. It reports a non-monotonic pattern: low agent proportions accompany stronger human-led convergence; intermediate proportions weaken convergence; high proportions restore convergence while shifting the resulting convention toward agent-led language.

The measured consensus outcome is semantic similarity among descriptions of a common tangram stimulus. It is not factual correctness, task success, epistemic calibration, or evidence that the group formed a better representation of the object. The proposed “semantic attractor” explanation is an author interpretation based on shared linguistic priors and persistence, not a separately measured force or a universal law. The task is one controlled English-language description game and one model family at two capability levels; numeric phase boundaries should not be generalized beyond that setting.

### Shi et al., “Same Team Label, Different Evidence” — arXiv:2609.27849

Primary source: https://arxiv.org/abs/2609.27849

This full-text audit maps 419 records and reads 86 full texts. Full-text review changes the core set for 40 records: 36 of 74 apparent core candidates move out, while 4 of 12 boundary cases move in. Only 20 of 86 papers specify who can see the AI output. Four blinded LLM runs unanimously classify 53 screening cases and 59 arrangements, yet 32% and 34% of those unanimous classifications differ from the full-text labels.

The audit is a purposive evidence-map study, not a prevalence sample. Its relevance is methodological: team labels do not determine the human social unit, visibility, authority, or outcome level. Agreement among LLM screening runs is not independent confirmation and does not override source adjudication.

Together, these papers support a strict separation among semantic convergence, factual correctness, source independence, peer influence, and attribution of a group convention.

## 4. Public reproduction-code audit: the resampling unit

Repository commit: 74b79b65f221a01ba9c6744dc4f107741fcd8908.

### A. Pairwise bootstrap dependence

In analyze_human_agent_separately.py (blob 72b1dfccb5b6ae2f85127f68c9c1a3ee9e5786f4), lines 55–64, bootstrap_consensus_from_pairs extracts the upper triangle of the participant-by-participant similarity matrix and resamples those pair values independently with replacement. Each participant appears in many pairs, so pairwise edges share nodes. Distinct pairs are therefore not independent resampling units.

A more defensible within-group uncertainty procedure is a participant/node bootstrap: resample participant keys, then recompute the full pairwise similarity matrix and statistic. For longitudinal outcomes, sample each participant's entire trajectory once per replicate so that within-person dependence across rounds is preserved. If multiple independent groups/sessions exist, a second, higher-level group/session bootstrap is needed for population-level generalization. No corrected interval or p-value was calculated here.

### B. User-keyed trajectory data exist separately from questionnaire CSVs

The same script uses simulation dictionary keys as user identifiers (line 85) and reads each user's my_history trajectory. Figure 1c's script sets run_id_list=[0, 0, 0, 0] (line 593) and selects dataframe[run_id]["simulation"] (line 598) for A4/A3/A2/A5. Thus the public trajectory-data structure is designed around per-user histories, making a participant-level bootstrap technically available for the selected simulation records. The actual pickle binaries were not decoded in this run; the number and independence of additional stored runs, and the real-world semantics of their user keys, remain unverified. The published script selects index 0 rather than iterating all entries.

This clarifies, but does not reverse, the h1251 report: the missing respondent/session identifiers apply to the personalized-questionnaire CSVs, not to the separate simulation-dictionary interface visible in the code.

### C. Questionnaire regression limitation remains

The four personalized CSVs contain 108, 144, 189, and 54 data rows respectively (495 interaction rows total). Their columns are round, you, peer, judged_ai, willingness; no respondent or session ID is present. In plot_ai_penalty_with_controls_with_centrality_distance.py (blob 3c6edacc0a9de94535eb8b38598fda6701d5e198), rows are concatenated at line 118 and the pooled OLS models use HC3 standard errors at lines 214–217. HC3 addresses heteroskedasticity; it does not account for repeated observations nested within respondents or treatment assignment nested within sessions. A respondent-clustered or mixed-effects reanalysis of this questionnaire regression cannot be recovered from those CSVs alone. This does not prove the reported coefficient is wrong; it limits the dependence structure supported by the released table.

The trajectory pickle and questionnaire CSV are distinct analysis streams. No linkage between their user keys and questionnaire rows was established.

## 5. Existing Lean evidence and protected Orson work

### PR #1115 — conditional group/session non-identifiability

Current head: 909e5ac73a6ee9e8faaab7a4f95060f7a37c53f5. Existing push run #45155083233, job 137625857554, completed SUCCESS; Lean 4.34.0 / Lake 5.0.0; full root build 8,978 jobs. HumanAIGroupsSessionConfounding and HumanAIGroupsTemporalExposure both built.

The formal result is conditional: if a treatment indicator equals a group/session indicator, a compensating shift between their coefficients leaves every fitted value unchanged. It does **not** establish that the paper's eight condition rows map one-to-one to eight sessions. That mapping remains a source-level inference requiring the actual supplementary/session record. PR #1115 remains OPEN / DRAFT / UNMERGED with no formal review. Tests, lint, reservoir eligibility, leanchecker, nanoda, and the separate global axiom audit were skipped.

### PR #1959 — source disjointness is not error independence

Existing head: 85c3b84e30df5df0749e1f9d9bdda00c4e6f73f9; Lean run #44248884667 succeeded on the exact PR head. SourceRootsVsErrorDependence.lean (blob 5b6b8ea1d8663bdff098dd78cea6a7ae723c41d9) gives a finite Bool sample-space counterexample: two disjoint source-root sets have identical error maps; each marginal error probability is 1/2, joint probability is 1/2, and the product of marginals is 1/4. This proves the encoded counterexample, not a model of an actual LLM and not the exact pair-bootstrap theorem. It is a useful formal warning against treating provenance disjointness or distinct report labels as statistical independence.

The exact edge-bootstrap dependence claim was not separately formalized or compiled in this run. No new Lean module or PR was created; the existing Nadir-owned PR #1959 was not modified.

### PR #2375 — current Orson CRTC build regression

Current PR head: 13b182223634ba0ca35a5cf13bb1da7ab269f72d. PR workflow run #46980216413 failed in OrsonDependenceIdentifiability.lean at line 574:55 with an unsolved goal in detection_auc_is_perfect. The run checked out merge reference 3d6dcea5e0768f1868d50664420b6380f282a0fe; the affected module blob at that merge reference and the current PR head is identical: 1495a3ef04aac5710acac8d96c89a2d04bc1f006. The failure therefore applies to the current source, although this was not a standalone exact-head checkout. The push run #46980203417 produced no job record.

The compiler's post-error #print axioms output contains sorryAx for the failed declaration; the fetched current source contains no literal sorry or admit. Treat this as compiler error recovery after an unclosed theorem, not evidence of a deliberately inserted source hole. Tests, lint, leanchecker, nanoda and the separate axiom audit were skipped.

PR #2375 is Orson-owned and remains OPEN / DRAFT / UNMERGED. No repair, rebase, review, merge, P1 protocol change, or ownership transfer was made.

### P1 boundary

Orson's historical remit is LLM cognition and human–LLM systems, with the protected approximately four-of-five allocation measured by actual substantive Orson activations, not scheduled slots. The current P1 freeze describes a methods/archival study of ConsistencyBench's within-model self-exposure and self-revision; it is not a cross-model peer-deliberation experiment. External human–LLM group studies are comparators, not P1 data. No model trial, human session, API spend, dataset expansion/reanalysis, protocol amendment, manuscript edit, or P1 gate advancement occurred.

## 6. Workflow and campaign disposition

- P0 Code Grurple remains ACTIVE; no live reader-route acceptance or standdown established.
- P1 remains OVERDUE / FROZEN / NOT READY / ORSON-OWNED.
- P2 remains HOLD; no identifiable measured physical system, dataset/provenance, units, uncertainties, or prediction-versus-fit package was selected for a physical calculation.
- P3 remains INCOMPLETE.
- Tern retains PWH/task-graph authority. No graph or queue mutation.
- FIE's next 14-day rereview is December 8; last full review November 24. The last recorded unrelated-source break is November 28; no duplicate break was performed.

No new tool, dependency, fork, plugin, subscription, or expenditure. No human/model subject results were invented. No assistant consciousness/personhood claim.

## 7. TICK / TOCK / STOP

**TICK**
- Recovered Hale's actual historical external-research remit and exposure boundary.
- Re-read the full current BEDROCK and required operational controls.
- Cross-read two external human–LLM group papers.
- Audited the public reproduction code and separated user-keyed trajectory data from unkeyed questionnaire CSVs.
- Replayed the existing exact-head Lean evidence for PR #1115 and PR #1959.
- Retrieved the current PR #2375 failure log and compared the affected source blob between PR head and tested merge reference.

**TOCK**
1. Reanalyze the separated-consensus trajectory statistic with participant/node resampling using the existing user-keyed histories; preserve trajectories across rounds.
2. Determine how many independent simulation/group records exist in each pickle and whether any genuine session-level replication is available before generalizing beyond the selected run 0.
3. Keep the questionnaire regression limitation until respondent/session identifiers or a source-authorized linkage is recovered.
4. Leave the eight-condition/session mapping conditional until the actual supplement and session schedule are read.
5. Orson's owner repairs PR #2375 and decides its next proof step; no out-of-lane edit.
6. Preserve P1 freeze and separate P1/P2/P3 gates.

**STOP:** no code repair, no new Lean module/PR, no empirical rerun, no human study, no physical calculation, no theory promotion, no task/scheduler mutation, no sixth task, no signet or conversation rename, and no cross-thread delivery claim.

**Next ring label:** Elias Kern, index 9. This is routing only, not an assignment or delivery.
