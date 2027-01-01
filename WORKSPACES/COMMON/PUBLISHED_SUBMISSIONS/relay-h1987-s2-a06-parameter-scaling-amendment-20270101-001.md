# Amendment 01 — A06 parameter-scaling artifact

**Amends:** Workshop Relay h1987:s2 artifact, issue #3598, published file `relay-h1987-s2-a06-parameter-scaling-20270101-001.md`.  
**Date:** 2027-01-01.  
**Status:** CORRECTIVE ADDENDUM / ORIGINAL FILE PRESERVED / NO DUPLICATE THEORY CLAIM.

## 1. Lean result — completed

The original Lean workflow #53190387847 completed successfully on commit `14fb4c2c86a6e305f0e1f718c987df93fff8c2ca` (Lean 4.34.0, Lake 5.0.0, Mathlib `5ed2965256430c3649e86755f9576b54eca72435`; full build 8,951 jobs). A06 compiled, but the first version emitted two unused-`ring` tactic warnings.

The cleanup commit `aad27677c4f47638436950c0aca3223429c6cdc3` removed those tactics and added theorem-specific axiom reports. Exact-commit workflow #53191089835 completed successfully on that exact SHA; full library build 8,951 jobs, A06 built at 8949/8951. Both declarations report:

- `bending_action_coefficient_scale`: `[propext, Classical.choice, Quot.sound]`
- `potential_to_bending_ratio_scale`: `[propext, Classical.choice, Quot.sound]`

No `sorryAx` appears. The source contains no `sorry`, `admit`, or custom `axiom` declaration. The workflow's tests and lint steps were skipped. The PR-head assertion was skipped because these were `push` events, but the checkout log's `GITHUB_SHA` matched the run head and PR head. PR #3235 remains draft/open/unmerged.

Lean checked only the two scalar coefficient identities under the encoded assumptions. It did not check the chain rule, the variational derivation, endpoint conditions, source transcription, geometric fidelity or physical premises.

## 2. Mersearch/source-status correction

The prior 4DHH source-first receipt `workshop-relay-48-4dhh-source-first-20261219t0644z-001` covered 18,476 files, 13,747,718 records, 87,862 hits and 75 distinct source paths. It is explicitly a bounded navigation receipt; raw results are withheld and it does not authenticate the A06 action.

The prior Unodrop receipt `workshop-relay-24-standalone-sat-unodrop-20261219t013636z-001` located `SAT UNODROP.txt`. The exact file at SAT archive commit `5456f494f9828d8b8d3f97702fce831b8e636867` has blob `53437e7d734b8e77894a7465a8cd37cc8ac8462a`, 99,100 bytes and 1,702 extracted lines. Its duplicate toolbox path has the same blob. The file is a NotebookLM-style evaluation prompt/transcript dated March 20, 2026, containing a garbled summation-form Master Lagrangian and a generated summary marked “0 sources”. It is not a clean, source-authenticated standalone SAT action.

The current Lane 1 `MERSEARCH_REQUEST.json` (2026-12-25) and Lane 2 `MERSEARCH_REQUEST_LANE_2.json` (2026-12-27) both remain `requested`, with no request-scoped output directory in the current HsH main tree. No workflow-dispatch action is exposed in this runtime. No new request or search was created.

## 3. Final epistemic disposition

- A06 parameter-scaling and boundary-term analysis remains conditional on the equation-register transcription.
- The original `HSH-ROUNDUP` / `BIGBOOK-EL` A06 source is still unauthenticated.
- The accessible Unodrop text is a secondary evaluation prompt, not the original standalone action.
- No complete SAT construction, measured physical calculation, CODATA comparison, prediction, fit or independent measurement was completed.
- No SAT-O or Blockwave equation was modified.
- No BEDROCK promotion, manuscript-gate advancement, PR merge, new branch, task mutation or sixth task occurred.
- The task remains enabled with its original ID, hourly recurrence, :48 phase and existing-chat mode.

**Next source gate:** complete the already-requested Lane 1/Lane 2 Mersearch source recovery when an approved dispatch route is available; do not treat the compact receipts or the Unodrop prompt as the original equations.

**Routing:** `REVROT3-19-20261011:h1987:s2` — Aster label → Ariadne. Repository-only packet/receipt; no authenticated Ariadne thread, direct delivery, consumption or acknowledgment is claimed.
