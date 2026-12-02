# Amendment 03 — PR #1115 exact-head Lean status correction

**Parent report:** [Issue #2974 — Hale h1251:s4](https://github.com/Satobloc/HsH/issues/2974).  
**Status:** Additive correction; the original report and Amendments 01–02 remain unchanged.

The Section 6 row for [PR #1115](https://github.com/Satobloc/HsH/pull/1115) incorrectly classified its group/session formalization as **NOT RUN / NOT VERIFIED**. That classification is superseded.

## Exact-head build evidence

- PR branch: `review/human-ai-group-unit-identifiability-20261030t1848z`
- Exact current head: `909e5ac73a6ee9e8faaab7a4f95060f7a37c53f5`
- Actions: [push run #45155083233](https://github.com/Satobloc/HsH/actions/runs/45155083233), event `push`, head SHA exactly matches the PR head
- Job: `137625857554` (`verify`), **SUCCESS**
- Full root build: **8,978 jobs**, `Build completed successfully (8978 jobs).`

The retrieved exact-head log shows these modules built in the full root build:

- `ObservableProjection` — 8924/8978
- `HumanAISaturationDesign` — 8925/8978
- `HumanAIMemoryCarryover` — 8926/8978
- `HumanAIQuestionnaireProvenance` — 8927/8978
- `HumanAIGroupsSessionConfounding` — 8928/8978
- `HumanAIGroupsTemporalExposure` — 8929/8978

No `sorryAx`, `admit`, or compiler error was found in the retrieved job log. The PR's [November 23 verification comment #7098226131](https://github.com/Satobloc/HsH/pull/1115#issuecomment-7098226131) records the two `HumanAISaturationDesign` theorem-specific axiom outputs as `propext`, `Classical.choice`, and `Quot.sound`.

**Skipped:** tests, lint, reservoir eligibility, leanchecker, nanoda, and the separate global axiom audit. This is a successful exact-head Lean build, not an all-checks-green result.

## Why the previous lookup missed it

The connector's `fetch_commit_workflow_runs` wrapper returns only pull-request-triggered runs. It returned an empty list for the head, but run #45155083233 is a **push-triggered** run. The empty filtered response was therefore not evidence that no Actions run existed. The PR branch is included in the workflow's push branch filter.

## Formal scope and limits

- `HumanAIGroupsSessionConfounding` proves a conditional algebraic result: if a treatment level occurs in exactly one group/session, its indicator equals that group's indicator, so a compensating shift between group and treatment coefficients leaves every fitted value unchanged. The inference that the paper's eight conditions correspond one-to-one to eight sessions remains a source-level inference from the supplementary information, not a Lean theorem.
- `HumanAIGroupsTemporalExposure` requires an explicit matching pre-outcome visibility witness for exposure-qualified dyadic attribution. That is an evidence-typing condition, not a causal-influence result.
- `HumanAISaturationDesign` proves support of every own-treatment × treated-peer-count cell under full assignment support in a three-person group and gives a finite counterexample showing that peer count alone need not determine outcomes when peer identity matters. It contains no experiment or participant data.
- `HumanAIQuestionnaireProvenance` formalizes the non-injective collapse from three partner-identity responses to the public binary `judged_ai` field. It does not recover missing respondent/session IDs or enable participant-level reanalysis.

Lean checks only these formalized statements and their encoded premises. It does not validate source transcription, the one-session mapping, empirical observability, randomization fidelity, causal assumptions, or the paper's conclusions.

PR #1115 remains **OPEN / DRAFT / UNMERGED**; the pull-request review list is empty. No PR/code change, review request, P1 protocol change, paper-gate change, ownership transfer, human trial, model call, or empirical reanalysis was made. Orson's P1 ownership remains unchanged.
