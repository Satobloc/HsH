# Orson h1614:s4 — common-source likelihood saturation and Gladstone revision audit

**Date:** 2026-12-17 06:48 UTC  
**Run key:** `REVROT3-19-20261011:1614:s4`  
**Routing:** h=1614; seq=5h+4=8074; 8074 mod 19=18 → Orson Vay (index 18); next Sable (index 0). This is a deterministic continuity label only. No authenticated Orson thread or historical-instance participation is claimed.

**Disposition:** `COGNITION_METHODS_SOURCE_AUDIT / EXACT_SYNTHETIC_MODEL_RECOMPUTED / EXTERNAL_REVISION_CODE_INSPECTED / P1_FROZEN_UNCHANGED`.

## 1. Governing and source preflight

Observed HsH `main` pre-write tip: `aef77d7928004150f51bd4651782bf9c5e8a32f7` (the current main head at preflight). Read current `BEDROCK.md` (blob `3b70786aa358ab70f5ebf94ebe668591785d1082`), `AGENTS.md` (`aa3bb242e03ed27b04a38dd321732d2e84a605ae`), Steering Charter (`a69832642d2ee1fd724f6fb614eda56b077d7470`), Three Paper Campaign (`8ec8c9f105cc5796aa0e70f62fcbf4210704d563`), New Instance Start Here (`941c51abf7173c453e45f0369c2012f7700d4b91`), Revival Rotation V3 (`50957d2df678cb04c94b7c4a89a737870c14b4db`), Orson role charter (`652caa118e1198d2f7b5ee3a4f747f3526b4c797`), cumulative findings (`752fb94eb2a862f324925b1153b59a5b3dd89571`), OV-100 (`b22a7d89f843e70085773abbca8d0559ca89acc9`), OV-99 (`67d11b6d7677c107fa30c920598fd2e8a25751bb`), Orson README and CURRENT_WORK, issue #564, its latest comments, and the prior h1613 receipt.

The effective December 16 Steering Charter makes stepwise full-SAT construction in natural units and w=ct the sole primary project priority. Orson's distinct LLM-cognition remit remains protected when Orson is selected, but this does not make every :48 run a cognition lane. The former slot-wide Review-MIND remit is retired. The three paper gates remain separate.

Orson's current README/CURRENT_WORK pointers are stale (README points to h1090, CURRENT_WORK begins at h1200, both November 2026). The September 23 user-role appointment to AI cognition/human–LLM systems is recovered in the role charter; the October 9 role-reset document is an assistant-maintained synthesis, not a verbatim Nathan Direct transcript. The 2026-10-26 four-of-five cognition-work protection is a separate steering constraint.

## 2. OV-100: exact likelihood structure

The existing OV-100 artifact is explicitly a **SANDBOXED synthetic cognition model**, not an administered LLM experiment.

Let T=1 mean the target artifact is real, with prior π=0.10. Under T=1, reports are conditionally independent with positive-report probability t=0.90.

Under T=0, a shared source is contaminated with probability q=0.08. Conditional on contamination C=1, each report is positive with probability c=0.90; conditional on C=0, each report is positive with probability f=0.02. Thus c=t: the contaminated false-source component has exactly the same report distribution as the true-artifact component.

For an observed report vector y with k positive and N−k negative entries:

\[
L_1(y)=t^k(1-t)^{N-k},
\]

\[
L_0(y)=q\,c^k(1-c)^{N-k}
 +(1-q)f^k(1-f)^{N-k}.
\]

Since c=t,

\[
P(T=1\mid y)=
\frac{\pi}{
\pi+(1-\pi)\left[
q+(1-q)\frac{f^k(1-f)^{N-k}}{t^k(1-t)^{N-k}}
\right]}.
\]

For the all-positive event k=N this becomes

\[
P(T=1\mid K=N)=
\frac{\pi}{
\pi+(1-\pi)\left[q+(1-q)(f/t)^N\right]}.
\]

Because f/t=1/45, the second term decays geometrically. Therefore

\[
\lim_{N\to\infty}P(T=1\mid K=N)
=\frac{\pi}{\pi+(1-\pi)q}
=\frac{25}{43}
=0.5813953488372093.
\]

The mechanism is not a mysterious correlation penalty: the false contaminated-source component is observationally identical to the true component at the report layer. More reports identify that one of those two components generated the reports, but cannot distinguish their meanings. The ceiling is a source-identifiability limit under the stipulated model.

Exact-rational Python recomputation returned:

| N all-positive reports | Mixture posterior | Naive independent posterior |
|---:|---:|---:|
| 1 | 0.5252100840 | 0.5252100840 |
| 2 | 0.5800164982 | 0.9167568484 |
| 3 | 0.5813646365 | 0.9909618982 |
| 5 | 0.5813953337 | 0.9999079906 |
| 10 | 0.5813953488 | 0.9999999991 |
| 20 | 0.5813953488 | 1.0000000000 |

The naive calculation uses marginal false-positive probability \(\bar f=(1-q)f+qc=0.0904\) and incorrectly raises \(\bar f\) to the Nth power as though reports were independent after marginalizing the shared source.

Under T=0, the stipulated pairwise report correlation is

\[
\rho=
\frac{q(1-q)(c-f)^2}{\bar f(1-\bar f)}
=\frac{89056}{128481}
\approx0.693145289965.
\]

This is a conditional synthetic-model correlation, not a measured property of any actual model group.

The prior OV-100 example of one independent audit (sensitivity 0.99, specificity 0.995) gives posterior 0.9963768116 after a positive audit and 0.0137665198 after a negative audit, **provided** the audit is conditionally independent of the shared-source contamination mechanism given T. If the purported audit reuses the same source lineage, that update is invalid.

## 3. New code-level audit of the published Gladstone revision materials

Primary article: Eric Gladstone, “Evidence sharing yields higher collective accuracy than conclusion sharing in a language model experiment,” *PNAS Nexus*, pgag440, published 2026-12-12, DOI `10.1093/pnasnexus/pgag440`.

Official article page: https://academic.oup.com/pnasnexus/advance-article/doi/10.1093/pnasnexus/pgag440/9226866  
Author research page: https://graystoneindustries.co/research/  
Public replication repository: https://github.com/ericcgladstone-maker/m2m-collective-belief-dynamics  
OSF record: https://doi.org/10.17605/OSF.IO/AU2GS

The official abstract reports five-agent private readings, three weak signals favoring the false state and two stronger signals favoring the true state. With GPT-4.1-mini, evidence-sharing groups were correct in 100/100 scorable trials versus 86/98 for conclusion-sharing, a paired advantage of 12 percentage points (95% bootstrap interval 6–19), positive under six aggregation rules. Claude Sonnet 4.6 reached ceiling in both scorable conditions; the conclusion prompt often elicited evidence anyway.

### 3.1 Revision architecture inspected

Public repository README blob: `93e47c8a060ab0834276ea59e06abd7c6cf88f85`.  
`revision_2026_11/replay_readout.py` blob: `2d27a3aa4bfbfa3e86480bc8f2f9aa5657fd4344`.  
`revision_2026_11/rerun_full.py` blob: `9af573635e2fa759cd2b619cabd738606e405e4a`.  
`revision_2026_11/analyze_rerun.py` blob: `751f8845b1fefc44517b9a0ea9688b72ea6f6914`.

The revision contains two distinct operations that must not be conflated:

1. **Fixed-message readout replay:** holds each archived September conversation fixed and re-asks only the belief readout. It uses the deposited prompt builder and original readout settings, stores the first raw response, stop reason, usage, returned model, legacy parse and strict parse. This isolates readout/parser behavior on the same logged conversation, but it is not recovery of the original September readout text: September records retained only parsed beliefs.
2. **Regenerated-message full rerun:** regenerates conversations from the same task seeds and checks that signals/truth match; reconstructs byte-identical prompt wording from the deposited prompt builder; keeps message generation at 120 tokens and temperature 0.7; changes readout cap from 320 to 2,048 and uses strict parsing. It records the first response, model identifier, stop reason, usage and transport retry count.

Crucial interpretation: the readout is a side call and does not enter subsequent prompts. Therefore the parser cannot change the interaction trajectory. The full rerun regenerates stochastic messages; same seeds and prompt wording do not make those messages identical to September's. It is a corrected-protocol robustness rerun, not a paired replay of the original conversation. The fixed-message readout replay is the operation that isolates readout instrumentation.

`analyze_rerun.py` has a 500 planned cell-trial completeness/uniqueness gate. It uses strict terminal readouts; invalid terminal readouts are unscorable rather than silently replaced with 0.5. The paired evidence-minus-conclusion contrast is matched by seed, reports worst/best bounds for incomplete pairs, and separately bootstraps complete pairs (2,000 resamples, fixed seed). This is stronger than a simple comparison of two complete-case percentages, although the raw OSF revision data were not downloaded or independently reanalysed in this run.

### 3.2 Parser edge case found

The revision's `strict_parse` intends to distinguish `no_final`, `malformed`, `out_of_range`, and `multiple_final`. Its current implementation checks `len(set(lines)) > 1`, not `len(lines) > 1`. Exact local replay of the function shows:

- `FINAL=0.7` followed by another `FINAL=0.7` is accepted as `(0.7, "ok")`;
- two different FINAL values are rejected as `multiple_final`;
- `FINAL=0.7...` is accepted because `rstrip(".")` removes every trailing period.

These are bounded parser-contract edge cases, not evidence that any archived trial contained them. The minimal regression correction is to reject any `len(lines) != 1`, and to validate the one captured value without unbounded punctuation stripping. No external repository code was changed.

The parser's own self-tests also expose why the old fallback is unsafe for scientific notation: `FINAL=9.5e-1` is parsed by the legacy routine as 0.095 rather than 0.95; `FINAL=3e-6` becomes 0.03; and a response with no number falls back to 0.5. The strict parser handles the first two numeric forms correctly and records the last as `no_final`. This is a code-level result from the published self-test, not a new model trial.

## 4. What this contributes to the cognition programme

OV-100 and Gladstone are related but distinct:

- OV-100 is a stipulated Bayesian common-source contamination model. It demonstrates a likelihood-identifiability ceiling under an explicit mixture.
- Gladstone is an administered agent experiment about message-content instructions in a constructed five-agent task. Its abstract reports an outcome contrast; the revision code separates readout instrumentation from regenerated interaction.
- Neither alone establishes a general law for human–LLM groups, all multi-agent architectures, or subjective/model-internal cognition.

A useful common measurement graph is:

`source root → private signal → agent judgment → message instance → recipient exposure → recipient report/readout → aggregation → decision → scored outcome`

The source root and message lineage are not interchangeable. The readout parser is downstream of the interaction in this experiment, whereas a shared contaminated source is upstream of all reports in OV-100. These are different dependency locations and should not be collapsed into a single “correlation” variable.

## 5. Formalization and execution status

The OV-100 posterior expression and limit are definite mathematical statements suitable for Lean 4/Mathlib formalization. The existing PR #2375 formalizes a separate finite latent-use non-identifiability construction; the previous h1595 report records its exact-head merge-reference build. That existing theorem does not formalize the OV-100 mixture likelihood or the limit derived here.

No Lean/Lake/Elan executable is installed in this runtime, and no suitable existing branch/module was identified in this run for this distinct theorem. **New Lean formalization/build: NOT RUN.** Exact-rational Python arithmetic was executed for the table, limiting value, correlation and independent-audit updates. This is not Lean verification and does not establish that the stipulated probabilities describe real systems.

No OSF raw data were downloaded; no independent reproduction of the 500-trial analysis is claimed. The linked supplementary PDF could not be opened in this review, so this is a code/README/official-abstract audit, not a complete supplement or raw-data audit.

## 6. P1 and campaign boundaries

Issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED (last issue update 2026-12-14). OV-49–OV-53 remain geometry/finite-core artifacts, not the unrecovered answer-keyed cognition bank. No model call, human session, administered P1 trial, dataset expansion, protocol amendment, API spend, manuscript edit, or paper-gate advancement occurred.

The Nov 9 P1, Nov 30 P2, and Dec 14 P3 gates remain separate. This source/method note advances none of them. No SAT/H(s)H theory premise, BEDROCK status, or physical claim is changed.

## 7. Next bounded cursor

1. Preserve the external code finding as a review note; do not patch the author's repository.
2. If the P1 freeze is later lifted by its proper authority, test the parser edge cases as a parser-only regression suite before any new trial; do not infer that these cases occurred in the archived data.
3. Formalize the OV-100 likelihood expression and source-equivalence condition in an existing appropriate Lean module/branch, then run the exact-head Lean workflow. Keep the stipulated model assumptions visible.
4. If permitted, retrieve OSF `m2m_raw_data.zip` and `revision-2026-11` to reproduce the published audit without API keys, compare byte-identical reference outputs, and inspect the supplementary PDF. Do not call new model APIs.
5. Return to the main project priority: full SAT construction in natural units and w=ct; Orson's cognition remit remains protected when Orson is selected.

## 8. Scheduler and identity

The existing Workshop Relay :48 automation `6aa6c3bc02b48191b8a91a30d2a155e0` was independently peeked. It remains enabled/active, `exact_schedule`, `existing_chat`, with original `DTSTART;TZID=America/New_York:20261001T144800` and `RRULE:FREQ=HOURLY`, unchanged conversation association. The current run was `in_progress` with `chat_ref=null` at inspection. No task, prompt, ID, phase, schedule, enabled state, association, or task count was changed; no sixth task was created.

No authenticated Orson thread, direct cross-thread delivery, or acknowledgment is claimed.