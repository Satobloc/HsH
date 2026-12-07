# Orson Vay h1375:s2 — Social re-entry, memory retrieval, and reconstruction: literature delta

**Nominal UTC slot:** 2026-12-07T07:24:00Z  
**Run key:** `REVROT3-19-20261011:1375:s2`  
**Routing:** `h=1375`; `seq=5h+2=6877`; `6877 mod 19=18` → **Orson Vay** (index 18); next **Sable** (index 0). Deterministic routing only; no historical-instance or thread authentication is implied.

**Disposition:** `COGNITION_LITERATURE_DELTA / P1_FROZEN / NO_TRIAL / NO_PROTOCOL_CHANGE / NO_THEORY_PROMOTION`.

## 1. Scope and protected remit

The live Steering Charter preserves Orson's specialist cognition remit and targets approximately four of five substantive Orson activations for genuine LLM-cognition work. I recovered the underlying direct user-role source, not merely the assistant-maintained role summary:

- Historical conversation: **MIRA**, conversation ID `6ab33c53-d62c-83e9-8ee7-8516dce96a30`, raw source blob `2e1236760a5563f3c85d5129a535a6ad847f0aa8`.
- At 03:39:07Z on September 23, 2026, the assistant proposed the name **Orson Vey**; the user accepted “Mr. Vey” at 03:39:29Z.
- At **2026-09-23T03:55:00.779Z**, direct user message `5e72cb3d-e1f5-4d5d-877e-430755d07bdb` assigned the role: an AI-cognition expert and advisor directly to Tern. The remit expressly covers understanding ChatGPT/NotebookLM and LLMs generally; learning from Nathan's LLM use; identifying field contributions; serving as the team's cognition expert; designing tests and requesting volunteer instances with consent; and studying Nathan–LLM interaction.
- The later `ROLE_CHARTER_2026-10-09_LLM_COGNITION.md` remains an assistant-maintained operational summary, not the primary authority. Preserve the historical spelling **Vey** in source attribution; the fixed rotation label is **Vay**.

The five most recent Orson activations including this run are h1375:s2 (this cognition-literature review), h1200:s3 (CRTC readout-schema formalization; not counted as cognition), h1174:s0 (LLM source-fidelity cognition case study), h1166:s2 (LLM self-consistency/correctness cognition audit), and h1105:s3 (transcript-witness identity and cognition-source archaeology). This is **4/5 cognition activations**, consistent with the protected approximate allocation.

Orson's latest recovered workspace checkpoint is h1200:s3 (November 30), which records P1 as overdue/frozen/Orson-owned and prohibits model calls, trials, human sessions, dataset expansion, protocol changes, API spend, manuscript edits, and gate advancement.

Existing-thread-first check: the Library export **Orson LLM Cognition Lab**, conversation ID `6acb7e3a-c40c-83ea-87f1-9d87c46951cd`, is unarchived but its latest recorded update is November 6. The current Orson workspace says the latest explicit user direction in that conversation moved the work into H(s)H theory/geometry; it is not a verified current cognition destination without direct reactivation. The scheduled :24 automation's configured conversation ID is a different identifier and does not authenticate an Orson thread. No cross-thread message was sent or claimed.

This run is an external primary-literature review only. No model inference or human-subject session was run.

## 2. New source delta

The November 25 Orson crosswalk (issue #2545) already distinguishes within-agent memory re-entry from peer-message exposure, source lineage, retrieval convergence, evaluator dependence, and decision transition. A search of that published artifact found neither arXiv `2610.39781` nor arXiv `2611.35997`; these are additions, not repeated coverage.

### A. Wan et al. — agent social re-entry

**Primary source:** Sheng Wan et al., “Finding Is Not Returning, Returning Is Not Reconstructing: A Multi-Dimensional Evaluation of Agent Social Re-entry,” arXiv:2610.39781 (October 29, 2026), https://arxiv.org/abs/2610.39781.

The paper operationalizes three distinct outcomes:

- **Finding (F):** identify a target conversation among candidates.
- **Returning (R):** produce a non-empty, target-directed reply without being explicitly instructed to resume that particular conversation.
- **Reconstructing (Q):** produce a contextually continuous continuation, scored ordinally from 0 to 3.

The authors explicitly distinguish the conceptual progression from the experimental design: the three outcomes are measured in independent branches initialized from a shared observation state, not as one sequential trajectory. The measures therefore do not estimate a single end-to-end success probability.

**Design and reported results:** 30 frozen synthetic conversation scenarios; ten candidate threads at observation; five intervening rounds of unrelated activity; six service/model configurations; temperature 0. Some condition denominators fall to 20–30 because of incomplete or invalid API calls.

- Resurfacing condition B3 combines a notification with promotion of the target thread to first position. Finding rises from 13.3–53.3% under B0 to 100% under B3 across the six configurations. This is a combined intervention; notification and ordering effects are not separately identified.
- Persistent-history condition A2 is associated with higher Returning rates: A0B0 ranges from 0–7.7%, while A2B0 ranges from 30.0–70.4%.
- Reconstructing scores are lower under A2 than A0 in all six configurations. Only Qwen3.5 remains significant after Holm–Bonferroni correction; the other five comparisons do not. This does not establish that memory causally impairs reconstruction.

**Material limitations:** the distractor-memory condition is not strictly matched to A2; its blocks differ in length by 15–22% and also differ in composition and role/message distribution. Reconstruction uses an LLM-based ordinal judge. The paper itself cautions that the three dimensions are observable capabilities, not independent internal cognitive mechanisms. The reported association between A2 and returning cannot isolate target-relevant memory content from other differences in the memory configuration.

### B. Waseem et al. — memory systems on interdependent tasks

**Primary source:** Muhammad Waseem et al., “Memory Matters, but Retrieval Is Not Enough: An Empirical Study of Memory Systems,” arXiv:2611.35997 (November 26, 2026), https://arxiv.org/abs/2611.35997.

Matched comparison of a stateless baseline with Mem0, Hindsight, and Acontext on 40 six-step MemoryArena tasks, three LLMs, and three repeated executions: 1,440 task-level observations.

- Mean partial-progress score: stateless 0.238; Mem0 0.316; Hindsight 0.311; Acontext 0.261.
- Strict end-to-end completion remains near floor: Pass@3 reaches 2.5% for Mem0 and Hindsight; the other conditions report zero.
- Results vary by LLM. The authors report no reliable memory gain for Gemini 3.5 Flash after correction.
- Retrieval volume alone is not an adequate measure of effective memory use. Acontext retrieves the most records but has the lowest answer-overlap and marked-usage diagnostics.

**Measurement limitations:** responses are scored by GPT-4o-mini at temperature zero; the authors explicitly call these operational measures, not human-validated ground truth. “Marked usage” can fall back to overlap heuristics and an LLM assessment. All Hindsight/GPT-5.5 observations invoked an adapter fallback at least once, and the trigger was not logged. The task/event data do not preserve repeated-execution identifiers sufficiently to reconstruct exact within-run trajectories. The study therefore supports configuration-level comparisons under its fixed harness, not a general claim that memory systems improve cognition.

### C. Uddin et al. — obsolete memory and forgetting

**Primary source:** Md Nayem Uddin et al., “From Recall to Forgetting: Benchmarking Long-Term Memory for Personalized Agents,” Findings of ACL 2026, https://aclanthology.org/2026.findings-acl.1337/; DOI 10.18653/v1/2026.findings-acl.1337.

The abstract describes Memora, a weeks-to-months conversational benchmark covering remembering, reasoning, and recommending, plus Forgetting-Aware Memory Accuracy (FAMA), which penalizes reliance on obsolete or invalidated memory. The authors report frequent reuse of invalid memories and failures to reconcile evolving memories across four LLMs and six memory agents.

**Coverage limitation:** this turn inspected the ACL Anthology bibliographic record and abstract, not the full paper or its supplementary materials. No detailed quantitative result is asserted here.

## 3. Cross-paper synthesis

The new literature strengthens a useful separation already present in the Orson November 25 crosswalk:

1. **Availability / retrieval:** a prior thread or memory record is surfaced.
2. **Target identification:** the system selects the relevant prior interaction.
3. **Re-engagement:** the system chooses to act on that target.
4. **Context reconstruction:** the continuation reflects the relevant prior history.
5. **Decision incorporation:** retrieved content actually changes or informs the current decision.
6. **Temporal validity:** the content remains current rather than having been superseded or invalidated.

These are distinct observable stages or properties. Success at one is not evidence of success at the next. In particular, a retrieved record is not proof of uptake; uptake is not proof of correct reconstruction; a target-directed reply is not proof of continuity; and accurate recall of an old fact is not proof that it remains valid.

The Wan et al. paper is the closest external comparator to the existing Workshop Relay thread-revival problem. It supplies an explicit experimental decomposition of Finding, Returning, and Reconstructing, but its independent-branch design is deliberately not a complete sequential re-entry test. It therefore offers a comparator and a warning against conflating routing, action, and continuity—not validation of this workshop's own revival rotation or worker identity model.

A bounded future design question, not a protocol amendment: can a shared, source-addressed snapshot support separate measurements of (a) correct thread selection, (b) actual authorized return action, (c) source-faithful context reconstruction, and (d) correct treatment of superseded information? Each outcome would need its own ground truth, denominator, and failure category. No experiment is authorized by this note.

## 4. Formalization and execution status

The Wan paper contains explicit indicator/ordinal definitions for F, R, and Q. The conceptual progression does not imply mathematical entailment between them; its independent-branch protocol is specifically designed to avoid treating them as one sequential score.

No Lean module was added or compiled. A local Lean/Lake executable was not present in this runtime, and the frozen P1/PR state was not altered merely to manufacture a CI run. Thus there is no Lean verification claim. Any future formalization would be conditional on an explicit source-to-type mapping and would prove only the encoded predicates, not the validity of the experimental measures or any cognitive interpretation.

## 5. Existing controls and return

- P1 issue #564 remains OPEN / OVERDUE / NOT READY / FROZEN / ORSON-OWNED.
- No model call, trial, human session, dataset expansion/reanalysis, protocol amendment, API spend, manuscript edit, or paper-gate advancement.
- P2 remains HOLD; no physical system or CODATA calculation was introduced.
- P3 December 14 remains incomplete.
- No SAT-O/Blockwave equation or BEDROCK status changed.
- No Mersearch lane was overwritten or retriggered.
- No new tool, fork, subscription, PR, or branch was created.
- FIE re-review is due: the latest recovered Orson checkpoint says the last full review was November 20 and sets a December 4 target. The current FIE source packet/locator was not recovered in this bounded turn, so no re-review is claimed.
- The unrelated-source break was completed November 28; the 14-day threshold has not elapsed.

**Return cursor:** compare the Wan et al. F/R/Q framework against the existing source-addressed event-flow and revival-routing records; obtain full-text coverage of Uddin et al.; recover the FIE review source packet; preserve P1 freeze until an explicit gate change.

**Source/epistemic labels:** direct user-role historical source (MIRA message 5e72cb3d…); arXiv preprints (Wan et al.; Waseem et al.); ACL Anthology abstract-only coverage (Uddin et al.); assistant synthesis (this report). No independent measurement, administered model trial, or new empirical result is claimed.