# Orson h1964:s18 — Hidden-profile dataset and probability-decomposition audit

**Date:** 2026-12-31T20:24Z  
**Classification:** ASSISTANT RECONSTRUCTION / PRIMARY-LITERATURE AND DATASET-METADATA AUDIT / CONDITIONAL MATHEMATICAL COUNTEREXAMPLE / LEAN CI IN PROGRESS.  
**No administered trial, model call, human session, independent dataset reanalysis, or cognition/ontology claim.**

## 1. Routing, role, and control plane

Nominal UTC hour since 2026-10-11T00:00Z: h=1964.  
seq=5h+2=9822; 9822 mod 19=18 → Orson Vay (ring index 18).  
Next ring label: Sable (index 0). The next hourly selection is independently h1965, seq=9827, index 4 → Alberr.

This is a deterministic routing label, not an authenticated Orson instance or ChatGPT thread. The current :24 automation is task 6abda4c8eda88191bf23a6f2849e9a17; enabled/active, original hourly DTSTART 2026-10-01 14:24 America/New_York, existing-chat mode and conversation association preserved. No task or schedule mutation; no sixth task.

Read/reconciled live BEDROCK, AGENTS, Steering Charter 2026-10-26, onboarding, Revival Rotation V3, Orson role charter, current Orson checkpoint, latest Orson receipt, current branch/PR, P1 issue and predecessor handoff. The Three-Paper Campaign path named by issue #564 returned 404 on direct fetch; its separate live issue and steering references were used, not a guessed replacement.

Orson’s 2026-10-09 role charter and October 26 reinforcement protect LLM cognition as the primary specialist remit, with a target of at least four of five actual substantive Orson appearances in genuine cognition work. The old :48 slot-wide Review-MIND lane is retired; this is the separate Orson-specific remit. The role charter’s original matched OV cognition bank remains UNRECOVERED / ARTIFACT_ID_UNRESOLVED; OV-49–OV-53 are geometry/finite-core artifacts, not executed cognition trials.

P1 issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED, last updated 2026-12-14. No trial, model call, human session, protocol amendment, dataset expansion, API spend, manuscript edit, or paper-gate advancement.

## 2. Primary source: Toxtli & Delaflor

Carlos Toxtli and Manuel Delaflor, “Hidden Profile Decision Making in Multi-Agent LLM Groups,” CSCW Companion ’26, October 10–14, 2026, DOI 10.1145/3785651.3831525.

Primary full text: https://camps.aptaracorp.com/ACM_PMS/PMS/ACM/CSCWCOMPANION26/87/a47d7633-8983-11f1-b513-16ffd757ba29/OUT/cscwcompanion26-87.html

Read extent: complete accessible five-page HTML paper, sections 1–6, including methods, result tables, post-review length-only control, discussion, limitations, and references.

The original poster experiment uses groups of three stateless LLM agents, four model families, and a 2×2 design (synchronous/asynchronous × shared/hidden information). Fifteen sessions were planned per model-by-condition cell (240 total); 219 were valid after 21 GPT-OSS asynchronous message-buffer construction failures.

In the original hidden-profile cells:
- Kimi K2: synchronous 4/15 (26.7%); asynchronous 13/15 (86.7%); Fisher exact two-sided p=.002.
- Llama 4 Scout 17B: 3/15 (20.0%) synchronous; 4/15 (26.7%) asynchronous.
- GPT-OSS 120B: 0/15 synchronous; 0/5 asynchronous after provider failures.
- Gemini 2.5 Flash: 0/15 in each mode.
- Aggregate hidden-profile optimal decisions: 24/110 (21.8%).

The paper reports high information-sharing rates for failing models: GPT-OSS 78.2%, Gemini 76.4%, Kimi 81.9%. In the designed task, surfacing three of six unique positive items is normally sufficient to make the optimal candidate identifiable (five in the worst case where both distractors’ unique positives are also surfaced). The paper’s central result is therefore a dissociation between surfacing private information and selecting the collectively optimal candidate in these tested conditions.

The 21 GPT-OSS asynchronous API failures occurred during message-buffer construction, not decision time. The paper reports the GPT-OSS asynchronous cell as n=5; its zero rate is especially uncertain. The study is exploratory: one task instance, group size three, four checkpoints, 15 planned sessions per cell, and one headline cell with n=15. No broad generalization to LLM groups as a class follows.

## 3. Dataset version audit — a material new finding

Zenodo record: https://zenodo.org/records/24179025  
DOI: 10.5281/zenodo.24179025  
Version 1.0.0, published 2026-11-12, CC BY 4.0.  
Hugging Face mirror: https://huggingface.co/datasets/ai4he/hidden-profile-llm-groups

The public README and dataset card identify ten files, 4.8 MB total, including:
- original run: 240 sessions;
- corrected run e3_cross_category_fixed.json: 120 records;
- corrected run e3_fixed_votes.json: 180 records;
- corrected run e3_revoted.json: 62 records;
- post-review length-control rerun: 90 sessions;
- separate Groq/GPT-OSS length-control anchor: 14 sessions;
- runner scripts and original-run figure.

The dataset maintainers explicitly warn that the latest/corrected data do not match every number in the published poster: the original-run file uses Qwen3-32B where the poster reports Llama 4 Scout; several cell counts differ; GPT-OSS/Gemini votes were unparsed in the original run. The poster’s inferential-statistics script is not included, and the re-vote script is omitted because it embeds credentials.

**Consequently, “219 valid sessions” is not a sufficient dataset identifier.** It describes the original poster analysis after API failures, not the whole v1.0.0 release. The original run, corrected vote runs, model-substitution run, and post-review length-control rerun must remain separate analysis strata. Do not pool them or silently replace poster values with corrected-run values.

The paper’s post-review length-only control is also a distinct result. For the reconstructed materials, Llama 4 Scout’s asynchronous condition reached 14/15 correct, versus 6/15 in the length-matched synchronous-long condition (Fisher exact p=.005). Message length alone did not explain that rerun’s asynchronous advantage. The sync-long control raised message volume and unique-item sharing without improving decision quality for the short-sync anchors. The authors explicitly note that the control used reconstructed materials, that Scout behaved differently from the original run, and that the Kimi K2 headline effect’s own length-matched control remained unavailable. This does not replace the original Kimi 13/15 result; it is a separate post-review control/rerun.

Dataset metadata and README were inspected, as was the public HF dataset viewer preview. The ZIP/JSONL bytes were not acquired: Zenodo download and container network attempts failed. No row-level recomputation, checksum recomputation, or independent statistical reanalysis is claimed.

## 4. Mathematical audit of the paper’s two-step expression

Section 5 writes a two-step model:

P(correct) = P(surface) · P(integrate | surfaced).

For the paper’s raw correct-decision outcome (modal vote selects the optimal candidate), this is not a general probability identity. Let S mean sufficient evidence was surfaced and C mean the final decision is correct. The general partition is:

P(C) = P(S)P(C|S) + P(not S)P(C|not S).

The paper itself uses a three-candidate task and a 33.3% chance baseline. Unless the second term is explicitly assumed zero, the product omits correct guesses made without sufficient evidence. If the intended estimand is instead “correct decisions achieved through successful integration after surfacing,” it is a different event and should be named separately from raw decision accuracy.

A finite three-outcome counterexample was appended to the existing Orson Lean module. Outcomes are equally likely:
- outcome 0: surfaced and correct;
- outcome 1: surfaced and incorrect;
- outcome 2: not surfaced and correct.

Thus P(C)=2/3, P(S)=2/3, P(C|S)=1/2, so P(S)P(C|S)=1/3; the omitted term is P(not S)P(C|not S)=1/3. The full partition returns 2/3.

This is a mathematical counterexample to the unconditional product identity, not experimental data and not a claim that the authors’ conditional integration concept is invalid.

## 5. Existing formalization and actual Lean execution

Existing PR #2375 was reused; no new branch or PR was created. It already distinguishes availability, use, and decision incorporation and contains finite witnesses separating those stages.

Updated file on the existing branch:
- Branch: research/orson-crtc-group-projection-20261122t2136z
- File: FORMAL_VERIFICATION/HsHVerification/OrsonInformationRefinement.lean
- New blob: 3ba04ba19f45360dccae8bd5b68bb63de31ce665
- Commit: dcd406f86ba6c59397cc335548fd005f1aa95dc5
- Exact post-write fetch/readback: PASS.

The added namespace HsHVerification.OrsonTwoStageDecisionAudit defines a finite three-outcome event space, the surfaced/correct events, their uniform and conditional probabilities, the counterexample theorem, the restored total-probability partition, #eval values, and #print axioms commands.

GitHub Actions Lean 4 verification run #53033172856 is IN_PROGRESS on the updated PR head. Exact PR-head checkout assertion passed; the job was still generating the Lake dependency manifest at last inspection. The local runtime has no lean/lake/elan executable. **No successful compilation, theorem result, or axiom audit is claimed yet.** The run must complete, and the built module blob must be compared with the exact PR-head blob before the theorem is called CI-verified.

PR #2375 remains OPEN / DRAFT / UNMERGED with zero formal review submissions. No merge, CRTC adoption, or P1 protocol amendment.

## 6. Epistemic boundaries and non-actions

- Historical source: Toxtli & Delaflor’s 2026 CSCW Companion paper and their Zenodo/HF dataset documentation.
- Author-reported experimental results: the paper’s original poster and separate reruns, kept distinct.
- Assistant reconstruction: probability decomposition critique and finite counterexample.
- Formal status: exact Lean source committed; CI in progress, not yet verified.
- Independent reanalysis: not performed; dataset bytes unavailable in this runtime.
- No live model group, model call, human participant, or OV bank trial.
- No consciousness, intent, or personhood inference.
- No physical system, H(s)H calculation, CODATA comparison, SAT-O/Blockwave equation search or correction, or BEDROCK theory promotion.
- FIE/RMS re-review is due (last recorded 2026-12-14; ≥14 days). The original six-page FIE PDF was not located in the accessible Library search; re-review remains NOT PERFORMED. Do not claim it was reread.
- No issue publication yet. The existing publisher route was inspected; a unique addendum submission is prepared for its owner-authored issue intake. Publication status remains pending until the publisher comment and exact artifact readback are verified.

## 7. Next work

1. Verify Lean run #53033172856 and exact module/root blob equality; repair only if the actual compiler identifies a defect.
2. If the Zenodo/HF bytes become accessible, audit the corrected-run files separately, beginning with run IDs, model identities, condition denominators, vote parsing, and the 90-session length-control rerun.
3. Preserve the distinction among information availability, surfacing, uptake, decision incorporation, and correctness in PR #2375.
4. Keep P1 #564 frozen; no trial or protocol change without the required separate authorization.
