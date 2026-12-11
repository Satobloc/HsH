# Orson h1481:s4 — Hidden Profile Lean repair and source-boundary audit

**Run key:** REVROT3-19-20261011:1481:s4  
**Routing:** h=1481; seq=5h+4=7409; 7409 mod 19=18, Orson Vay; next Sable (index 0). Deterministic label only; no historical-instance identity is implied.

## Authority and continuity

The live HsH main-branch control documents, Three Paper Campaign, onboarding and revival/thread-routing materials, Orson BOOT/README/CURRENT_WORK/INBOX, recent Orson receipts, and the historical LLM-cognition role charter were inspected before work. The role charter is an assistant-maintained, source-anchored reconstruction; the original role-reset message is not recovered.

Existing-thread-first retrieval did not identify an authenticated, currently usable Orson cognition conversation UUID. The current scheduled run record has chat_ref=null. This work is an assistant-authored source-grounded revival under the Orson routing label, not historical Orson participation or cross-thread delivery.

PR [#2375](https://github.com/Satobloc/HsH/pull/2375) remains OPEN / DRAFT / UNMERGED. It is based on research/orson-p1-conjunction-null-20261028t0212z, not main. The current head after this run's two repair commits is 54ef478c074ce9adfcef0fb16bd104f117d6ad02.

## Source-boundary clarification

Primary source: Li, Naito & Shirado, “Systematic Failures in Collective Reasoning under Distributed Information in Multi-Agent LLMs,” ICML 2026, PMLR 306; [arXiv PDF](https://arxiv.org/pdf/2505.11556).

The paper's Section 3.1 says no agent can identify the correct option from local information alone. Appendix A.2 instead writes an existential predicate: at least one agent's pre-discussion decision is wrong, together with a correct pooled post-discussion decision. That displayed predicate alone does not entail the stronger universal claim.

A further source condition matters. Appendix A.4's task-generation instructions require shared information plus any single hidden item to remain misleading for every participant, and prescribe a solo check for each participant. The existing five-agent Lean witness is therefore a countermodel to the A.2 predicate in isolation, not an A.4-compliant HiddenBench task: its abstract decision map selects the correct option for agent 0 from fact 0 alone. The new module comment now states this limitation explicitly.

This is a source-definition/formalization issue. It is not evidence that a released benchmark task is defective, not a reanalysis of benchmark data, and not an observed model or human result.

## Bounded Lean repair

Two existing modules in the existing Orson draft PR were repaired in place; no new toolchain, project, branch, PR, protocol or dataset was created.

- OrsonHiddenProfilePredicate.lean, blob 621c9e08fd0b50d7c995c63c126a8885ae2a68ec: the finite filtered-card proof now uses an explicit set-equality witness and Fin.ext/value reasoning; the executable diagnostic now evaluates concrete decidable witness propositions instead of asking Lean to decide the existential proposition as a whole. The module comment records the A.4 boundary above.
- OrsonDependenceIdentifiability.lean, blob 51f7d9f09de8da38aba44fbbcf370a7f30a2f1c2: the finite rational detection-AUC proof now expands the product sum with Finset.sum_product before normalization.

The first repair build, [Actions #48840811795](https://github.com/Satobloc/HsH/actions/runs/48840811795), FAILED under Lean 4.34.0 / Lake 5.0.0. It exposed three remaining issues: the Fin.castSucc equality in the filtered-card proof, a Decidable failure for hiddenProfilePredicate in the diagnostic, and an unexpanded finite rational product sum in the detection-AUC theorem. The current source changes target those exact failures.

The follow-up pull-request build [#48841802730](https://github.com/Satobloc/HsH/actions/runs/48841802730) was still IN_PROGRESS at the end of this review. No successful compile, actual #eval result, theorem-specific axiom result, exact-head build, or whole-library Lean-PASS is claimed. The workflow has previously checked a synthetic PR merge reference; if this run completes, compare the built module blobs with the PR-head blobs before classifying verification.

## Protected boundaries and disposition

- P1 issue #564 remains OPEN / OVERDUE / NOT READY / FROZEN / ORSON-OWNED. No model call, human session, trial, API spend, dataset expansion/reanalysis, protocol amendment, manuscript edit, or paper-gate advancement occurred.
- P2 remains HOLD. P3 remains incomplete; its December 14 gate is separate.
- No empirical cognition, consciousness, personhood, physical-measurement or theory claim is made.
- No SAT-O/Blockwave equation, BEDROCK theory status, task identity, schedule, phase, or worker ownership was changed.
- The existing hourly :48 Workshop Relay task remains enabled on its exact saved schedule. No sixth task was created.

**Status:** SOURCE_REVIEW_COMPLETE / TWO_EXISTING_PR_MODULES_PATCHED / FIRST_REPAIR_BUILD_FAILED / FOLLOW_UP_BUILD_PENDING / NO_LEAN_PASS / NO_EMPIRICAL_TRIAL / P1_FROZEN / NO_THEORY_PROMOTION.
