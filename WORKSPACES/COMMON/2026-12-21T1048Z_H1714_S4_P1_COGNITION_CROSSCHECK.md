# h1714:s4 P1 cognition cross-check | 2026-12-21

**Classification:** assistant-level independent QC of public project artifacts and a public primary-source comparator. Orson retains P1 ownership. No worker identity, authorship, assignment, experiment, protocol amendment, or paper-gate advancement is claimed.

## Live P1 state

- P1 issue #564 remains OPEN; its last update is 2026-12-14. Its own body identifies the work as source/experiment readiness, not an approved completed manuscript, and keeps the Nov 9 gate NOT READY.
- The issue's candidate question is whether apparent consensus among LLM workers overstates independent scientific evidence.
- The issue's next cursor is recovery of original OV study sources plus a controlled experimental-feasibility check.
- No actual model trial, human session, dataset expansion, API spend, protocol amendment, or manuscript edit was performed here.

## PR #2916 — source/formalization boundary

PR #2916 remains OPEN / DRAFT / UNMERGED, based on the open Lean infrastructure PR #262. It formalizes methodological statements motivated by Li et al., *Improving Group Deliberation through AI-Guided Self-Reflection*, arXiv:2610.37862v1.

The primary paper is a randomized human-participant study (N=1,173 across 391 small-group deliberations). The AI interaction is a pre-deliberation reflection intervention; the subsequent three-person discussion is human-only and groups are formed from the same experimental condition. It is therefore a human–AI-assisted human deliberation comparator, **not** an LLM-to-LLM group cognition trial.

The PR formalizes:
1. A three-member message-weighted versus equal-member mean identity.
2. A finite-support counterexample: homogeneous-arm observations do not identify a mixed-composition potential outcome.
3. A finite-team centered count/score aggregation identity.

The finite-team theorem assumes a defined score for every included member and a nonzero total message count. It is an algebraic identity, not a causal or empirical result. The homogeneous-support counterexample does not invalidate the study's observed homogeneous-arm treatment contrasts and does not establish bias in the paper.

## Exact-head Lean readback

- PR head: `4864232a0b48129ce129dfaa3cc17b78dc7f7014`.
- Exact-head Actions run: [#46672171990](https://github.com/Satobloc/HsH/actions/runs/46672171990).
- Job: `142730065838`; overall job conclusion: **FAILURE** because the full-library build failed in the separate `NadirHelixSliceGeometry` module.
- Exact PR-head checkout assertion: PASS.
- `HsHVerification.HumanGroupDeliberationSupport`: built successfully at 8935/8948.
- `#eval` output: `(0, 1)`.
- The three theorem-specific axiom reports list standard `propext`, `Classical.choice`, and/or `Quot.sound`; no `sorryAx` appears in those three theorem reports.
- The separate `NadirHelixSliceGeometry` failure reports unsolved/rewrite/no-goals errors and `sorryAx` dependencies for several existing declarations.
- Tests, lint, leanchecker, nanoda and the global axiom audit were skipped after the library build failure.
- No independent formal review was found in the fetched PR metadata.

The module's local compile is real evidence for the encoded conditional mathematics. The failed full build is also real and must not be hidden. Neither result establishes source-to-model translation, causal assumptions, an actual cognitive mechanism, or empirical validity.

## Methodological comparison and disconfirmation design

The public primary source reports that both the AI reflector and the LLM-as-judge use `gemma-4-31b-it`; the paper also reports three seeded judge runs, benchmarking against `gemini-3.1-pro-preview`, and manual human-validation checks on 108 messages. Shared model-family use is a possible measurement-dependence consideration, not evidence that the results are biased; the reported human and cross-model checks are relevant counterweights.

For P1's distinct LLM-worker question, a future Orson-owned disconfirmation design could randomize two factors while holding exact model version, prompt, task family and evaluation protocol fixed within blocks:
- **Source ancestry:** deliberately shared versus independently sourced evidence, recorded in a provenance DAG from source documents through excerpts, prompts, intermediate summaries and final claims.
- **Communication topology:** isolated outputs versus peer-visible review/aggregation.

Pre-register claim-level correctness, citation validity, pairwise error overlap and correction uptake; cluster uncertainty by task and model family. Preserve multiple independent runs and exact provider/version/prompt/tool-access records. A result in which error dependence disappears after conditioning on common source ancestry, model family and task difficulty—or in which independent source assignment fails to reduce shared-error persistence—would count against a simple shared-source explanation. Common training data, shared system prompts, retrieval overlap, evaluator dependence and task difficulty remain alternative explanations. Any human validation requires consent and privacy controls.

This is a proposed methodological discriminator only. No trial or subject result is invented, and no P1 protocol change is made.

## Disposition

**P1 remains OVERDUE / NOT READY / FROZEN / ORSON-OWNED.** PR #2916 is a useful conditional design-support formalization and human–AI comparator, not evidence of LLM-to-LLM cognition. Preserve Orson's primary research and paper ownership.
