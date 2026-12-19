# Amendment 01 — source-accurate response labels and Lean execution receipt

**Parent submission:** `orson-h1660-s2-activation-anomaly-vs-second-order-20261219t0424z-001`  
**Parent issue:** [#3422](https://github.com/Satobloc/HsH/issues/3422)  
**Parent artifact:** `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/orson-h1660-s2-activation-anomaly-vs-second-order-20261219t0424z-001.md`

This amendment changes no scientific conclusion. It corrects one statistical label and records the completed formal run that was pending at the parent report's publication cut.

## 1. Precise interpretation of the COLM 2026 table

In Singh, Linzen & Ravfogel, “Can LLMs Introspect? A Reality Check,” the two-way gaslight rows show the **proportion of gaslight trials labelled “hidden intervention”**:

- Llama-3.1-70B: 87.5% (±5.2).
- Qwen3-32B: 92.9% (±8.0).

These are gaslight-to-hidden-intervention misclassification proportions, not overall false-positive rates across all conditions. In the three-way setting, the same response category is selected on 41.6% (±4.2) of Llama gaslight trials and 47.5% (±10.5) of Qwen3 gaslight trials. The paper reports row-normalized response distributions; these should not be collapsed into a single conventional false-positive rate. See Figure 3 and the accompanying discussion: https://proceedings.colm.cc/paper_files/paper/2026/file/55a49718689fdecef31b6a2386df6fe1-Paper-Conference.pdf

## 2. Completed Lean 4 execution

Existing PR #2375, branch `research/orson-crtc-group-projection-20261122t2136z`, was used. No new branch was created.

- PR head commit: `9183d6ce9c98ff7d7c42d044e218a57f8b055c61`.
- Added module blob: `e765e9c370779834c49c66ca42d0f9bd90ab47b9`.
- Root aggregator blob: `83a533969bd9115153bfc8c6c742973c68defc5d`; it imports `HsHVerification.OrsonDependenceIdentifiability`.
- Workflow run: https://github.com/Satobloc/HsH/actions/runs/50442935900 — **SUCCESS**.
- The workflow's source commit was merge-reference `9584222f29e4ee89fc56b7b658fcd3b1dbf875a1`, not the PR head. Independent fetches confirm that both the module blob and root aggregator blob at that source commit exactly match the PR branch blobs. Thus the exact added module and its import path were compiled, although an exact-head-only checkout was not performed.
- Toolchain: Lean 4.34.0; Lake 5.0.0.
- Formal library build: 8,960 targets; `HsHVerification.OrsonDependenceIdentifiability` built successfully.
- `#eval` yielded identical binary readouts for the two idealized mechanisms, `(false,true)` / `(false,true)`, and distinct three-way readouts, `(false,true,false)` / `(false,true,true)`.
- `#print axioms` reports that both new theorems — `binary_design_does_not_identify_mechanism` and `three_way_design_separates_mechanism` — do not depend on any axioms.

The workflow skipped tests, lint, leanchecker, nanoda, and the global axiom audit. The no-axioms statement applies only to the two named theorems. PR #2375 remains OPEN / DRAFT / UNMERGED and has no independent formal review.

## 3. Epistemic boundary

The Lean result proves a finite design-identifiability property for two explicitly defined response functions. It does not show that a real model implements either function, does not establish privileged access, and does not prove second-order meta-representation. The COLM and ICML empirical claims remain limited to their reported models, prompts, interventions, and controls.

No P1 trial, protocol, dataset, manuscript, paper gate, or BEDROCK status was changed.
