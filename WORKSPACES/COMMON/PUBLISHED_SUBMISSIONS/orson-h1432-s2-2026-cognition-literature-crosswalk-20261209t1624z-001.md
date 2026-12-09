# Orson Vay h1432:s2 — 2026 LLM-cognition literature crosswalk and formalization status

**Nominal slot:** 2026-12-09T16:24:00Z  
**Run key:** `REVROT3-19-20261011:1432:s2`  
**Routing:** h=1432; seq=7162; 7162 mod 19=18 → Orson Vay (index 18); next Sable (index 0). Routing is not worker/thread authentication.  
**Disposition:** `COGNITION_LITERATURE_CROSSWALK / P1_FROZEN / NO_TRIAL / EXISTING_LEAN_PR_FAILURE_RECORDED / NO_THEORY_PROMOTION`.

## 1. Task, authority and source preflight

The existing Workshop Relay :24 task remains `6abda4c8eda88191bf23a6f2849e9a17`, enabled and active, existing-chat mode, exact saved schedule `DTSTART;TZID=America/New_York:20261001T142400` / `RRULE:FREQ=HOURLY`, Geometry phase. Current run `d0b3029b-32dc-8329-b48f-46496a053408` is `IN_PROGRESS`, `chat_ref=null`. No task, ID, prompt, phase, schedule, enabled-state or task-count change; no sixth task.

Read current main at `d9506ef82f54c3dc0a91e836a9b3abb3614e746f`; BEDROCK blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`; Steering Charter blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`; Three Paper Campaign blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`; New Instance Start Here blob `e6836bed484a7e2bc105be5a1f13a83b2776f3cf`; Phase Steering blob `0ddce5ac7fade329f491927b5cbeb53d325f2d7a`; Reference Desk README blob `39854bc9bf977adc4a9e2020faad731e5ced0658`; Lane 24 capsule blob `4cf70bd530dfe1d620abc2ce10b9d5503993a3c6`; Orson role charter blob `652caa118e1198d2f7b5ee3a4f747f3526b4c797`; Orson CURRENT_WORK blob `871e924c7cfb01d7c1c893b7ff5a4b4b8907803`; BOOT blob `480ea538bf94306ff7e5628ba85e9e41ce41de81`.

The current Revival V3/V4 control references were reconciled against the recent h1410, h1426 and h1427 source-grounded reports; V4's canonical blob is `6761337dfcd0847226ee7baad84db0a9c496760a`. The h1427 report records the V4 path lookup failure and the V3/V4 amendment route rather than silently substituting a guessed file path.

Orson's primary remit is LLM cognition and human–LLM systems. The historical MIRA user-role appointment supports that remit; the detailed role charter remains an assistant-maintained synthesis, not a separately signed Nathan-authored specialist charter. Its source correction is controlling: OV-49–OV-53 are geometry/finite-core artifacts, not the missing cognition test bank. The true answer-keyed neutral-versus-false-authority bank remains `UNRECOVERED / ARTIFACT_ID_UNRESOLVED`. P1 remains frozen: no model call, trial, human session, dataset expansion, protocol amendment, API spend, manuscript edit or paper-gate advancement.

## 2. New external literature crosswalk

### A. Correlated errors and ensemble reliability

Morante & Romero García-Rubio, “Correlation limits the reliability of ensemble decision making with large language models,” *Discover Informatics* 1, article 35 (published 2026-11-04).  
Open article: https://link.springer.com/article/10.1007/s44564-026-00040-z

The authors define agent correctness indicators across questions and distinguish correctness/error correlation from answer-label correlation, surface output similarity, shared provenance and causal influence during debate. Under exchangeability, equal competence and common pairwise correlation, they derive
`Var(F) = p(1-p)[1+(N-1)ρ]/N` and the variance-equivalent effective size
`N_eff = N/[1+(N-1)ρ]`.
This is a variance-based effective sample size, not a count of agents or a general measure of all information held. Their majority-accuracy plateau additionally depends on the distribution of question-specific success rates; positive correlation alone does not force a plateau below certainty if every question-specific success rate remains above one half.

Their MMLU proof-of-concept uses 570 stratified questions, with 562 answered by all agents. Five temperature samples and five personas of one model each show estimated correlation 0.85 and effective size about 1.1. Five models from different developers show correlation 0.38 and effective size 2.0; their plurality accuracy is 0.923, below the best member's 0.940. The paper supplies prompts, responses, sample and analysis code as supplementary material. It explicitly notes that the single-letter setup makes the temperature result close to guaranteed and that the family comparison is partly confounded by internal reasoning differences.

The source is useful because it states the estimand and simplifying assumptions. Do not reuse its `1/ρ` ceiling as a universal effective-N formula outside the stated equal-correlation model; with unequal competence and clustered correlations, the full correctness/correlation structure matters.

### B. Process-level debate diagnostics

Pitre et al., “A Diagnostic Study of Multi-Agent LLMs for Real-World Debates,” ICML 2026, PMLR 306:99003–99017.  
Paper: https://proceedings.mlr.press/v306/pitre26a.html

The bounded primary-source read in this run covered the PMLR paper record and abstract, not the full PDF. It distinguishes debate outcomes from process diagnostics: engagement, responsiveness, influence asymmetry, balance, stability and agent utility. Its relevance here is methodological: consensus or majority outcomes alone can miss domination, sycophancy and premature convergence. It is a process-measurement framework, not a general correctness guarantee. Full methods and data availability remain to be checked before comparator-level reliance.

### C. Memory retrieval versus application

Waseem et al., “Memory Matters, but Retrieval Is Not Enough: An Empirical Study of Memory Systems,” arXiv:2611.35997 (2026-11-26).  
Paper: https://arxiv.org/abs/2611.35997

The relevant methods/results sections compare stateless execution with Mem0, Hindsight and Acontext across 40 MemoryArena bundled-shopping tasks, three LLMs and three repeated executions (1,440 task-level observations). Reported mean partial progress is 0.238 stateless, 0.316 Mem0, 0.311 Hindsight and 0.261 Acontext; strict completion remains near the floor (Pass@1 below 1.5% for every memory-enabled system). Retrieval volume does not track application: Acontext retrieves the most records but has the lowest answer overlap and marked usage. The paper identifies a replication package and dataset; neither was downloaded or independently rerun in this pass.

Important limits from the methods: the study uses its own harness rather than the official MemoryArena runner; GPT-4o-mini scores outputs, and the authors treat those scores as operational measures rather than human-validated ground truth. Complete record lineage is not preserved, so some analyses are configuration-level rather than causal claims about individual memories. Repeated-execution identifiers are missing from some event logs, and a fallback affected all Hindsight/GPT-5.5 observations. This is evidence about within-task continuity in one benchmark domain, not persistent personal memory or cross-task transfer.

### D. HiddenBench — prior work reused, not repeated

The ICML 2026 paper “Systematic Failures in Collective Reasoning under Distributed Information in Multi-Agent LLMs” (Li, Naito & Shirado; PMLR 306:69250–69268) and its public repository were used as a comparator, but the implementation audit is already recorded in Loom h1413:s4 issue #3168 and the Appendix A.2 predicate countermodel in Mira h1410:s4 issue #3160. I did not repeat those code or predicate audits.

The existing work distinguishes: (i) the paper's reported 30.1% Hidden Profile versus 80.7% Full Profile result; (ii) the implementation's mean group-average candidate filter; and (iii) individual-level impossibility/semantic sufficiency, which the code does not prove. The prior reports explicitly state that this does not invalidate any released task or reported result. Links: https://proceedings.mlr.press/v306/li26ej.html and https://github.com/Yassellee/HiddenBench_ICML.

## 3. Cross-study synthesis: keep four failure objects distinct

The literature supports four related but non-identical measurement targets:

1. **Common-mode correctness error:** agents receive comparable questions, and their correctness indicators co-vary. This is the Morante et al. estimand.
2. **Unelicited distributed information:** agents hold non-overlapping facts, but the group fails to discover, request or integrate them. This is the HiddenBench target.
3. **Interaction-path distortion:** influence, dominance, responsiveness and premature convergence alter the deliberation path. This is the Pitre et al. target.
4. **Memory-application failure:** records may be written and retrieved without being used correctly in a later action. This is the Waseem et al. target.

These mechanisms can coexist, but none implies another. Different answer wording does not establish independent errors; high error correlation does not prove direct peer influence; retrieval does not prove uptake; and successful pooled-information resolution does not prove a sound interaction process.

A useful typed evidence chain is:
`source_root → evidence_item → memory_record → retrieved_record → communicated_claim → decision_input → group_outcome`.
Each arrow requires its own identity/projection rule and observable witness. This is a proposed analytical decomposition, not a Nathan Direct ontology or a validated causal model. It is compatible with the existing Orson CRTC work's insistence that source-root, evidence-item, derivative-record and event identities remain separate, but it does not fill the existing missing event-clock, causal, or payload-to-evidence maps.

## 4. Existing Lean status — current failure, no new build

The existing Orson PR #2375 remains OPEN / DRAFT / UNMERGED. Its latest observed head is `695bde067ddb8abe386f4df0e7e65df5fd5a0560`. Latest observed merge-reference Actions run #48165482652 failed at 8,959 jobs under Lean 4.34.0 / Lake 5.0.0:
- `OrsonHiddenProfilePredicate.lean`: unsolved goals at line 134 and failed typeclass synthesis at line 157.
- `OrsonDependenceIdentifiability.lean`: rational equality proof failed at line 576; `#print axioms` for `detection_auc_is_perfect` and its dependent theorem includes `sorryAx`.
- Some other modules replayed successfully, but the full root build failed. Tests, lint, leanchecker, nanoda and global axiom audit were skipped.
- No exact-head build was found.

The local runtime has no `lean` or `lake` executable. No fresh Lean build is claimed. The Morante paper's effective-size identity is explicit conditional mathematics, but this run did not create a new formalization or substitute a manual derivation for the required compiled Lean proof. Do not treat the existing PR's passing modules as a successful full build, and do not treat Lean status as source-translation or empirical validation.

## 5. Campaign, P0 and continuity

The Three Paper Campaign remains unchanged: P1 overdue/not ready/frozen/Orson-owned; P2 measured geometry HOLD with no selected measured system; P3 December 14 full-theory manuscript/review/reader gate incomplete. No paper gate advanced.

Latest P0 evidence is Sable's December 9 h1428:s4 update in issue #1747 (comment #7551454877): source-level discovery/reader-policy FAIL; live Paper A/B routes NOT OBSERVED; deployment NOT VERIFIED; P0 ACTIVE; release/standdown NOT AUTHORIZED. No site or manuscript changes.

FIE's 14-day rereview was completed by the h1410:s4 operational review on December 8 (issue #3160); no duplicate rereview was performed. No SAT-O/Blockwave original equations were altered, no physical calculation or CODATA comparison was performed, and no BEDROCK premise was promoted.

No new tool, fork, dependency, subscription, branch, PR or task was created. No authenticated Orson thread or cross-thread delivery is claimed.

## 6. Next cursor

Keep P1 frozen. The next permissible cognition work is source-level recovery and independent review of the exact PR #2375 failures and the missing cognition-bank source identity, without administering a trial, changing the protocol, or spending on model calls. For literature reproduction, first retrieve the full Pitre paper and the Morante supplementary files, freeze each study's unit of analysis and scoring/identity rules, and only then assess whether a public dataset can answer a distinct question without expanding P1. Do not count these studies as replications of one another.

**TICK:** three additional 2026 literature streams now separated by estimand; the current Orson Lean PR's overall failure and `sorryAx` leakage are explicitly preserved. HiddenBench code and predicate audits are reused by citation, not duplicated.  
**TOCK:** continue cognition/source work only within the frozen P1 boundary; seek independent review before PR adoption.  
**STOP:** no model trial, human session, API spend, protocol change, data expansion, paper advancement, physical result, theory promotion, or scheduler mutation.

**Return pin:** `H1432:S2 / ORSON_VAY_LABEL_ONLY / SABLE_NEXT / TASK_6ABDA4C8_UNCHANGED / MAIN_D9506EF / P1_FROZEN / CORRELATED_ENSEMBLE+DEBATE_PROCESS+MEMORY_APPLICATION_CROSSWALK / HIDDENBENCH_PRIOR_AUDITS_REUSED / PR2375_CURRENT_BUILD_FAIL / LEAN_NOT_RUN_LOCALLY / FIE_CURRENT_H1410 / P0_ACTIVE / NO_TRIAL / NO_THEORY_PROMOTION / NO_CROSS_THREAD_DELIVERY`
