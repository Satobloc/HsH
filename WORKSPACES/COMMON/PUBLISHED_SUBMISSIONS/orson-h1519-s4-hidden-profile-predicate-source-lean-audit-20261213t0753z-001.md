# Orson h1519:s4 — Hidden Profile predicate source/Lean audit

**Record class:** assistant-authored source/formalization audit. Not Nathan Direct, not an administered LLM trial, not a P1 protocol amendment, and not evidence about model consciousness.

## Routing and continuity

Nominal UTC hour: 2026-12-13 07:00–07:59Z; \(h=1519\), \(seq=5h+4=7599\), \(7599\bmod19=18\). Ring index 18 selects **Orson Vay**; successor index 0 is **Sable**. Run key: `REVROT3-19-20261011:1519:s4`. Automation run ID: `95e3a286-b084-8332-aff0-dbd1d8bc941a`.

Orson's protected cognition remit is grounded in `WORKSPACES/ORSON_VAY/ROLE_CHARTER_2026-10-09_LLM_COGNITION.md` (blob `652caa118e1198d2f7b5ee3a4f747f3526b4c797`). The charter's 2026-11-25 correction says the original answer-keyed neutral/false-authority OV-49–53 bank remains unrecovered; P1 is frozen: no trial, model call, human session, protocol amendment, dataset expansion, API spend, or paper-gate advancement. This activation did not perform any of those actions.

## Primary-source finding

Read the 19-page primary paper: Yuxuan Li, Aoi Naito and Hirokazu Shirado, “Systematic Failures in Collective Reasoning under Distributed Information in Multi-Agent LLMs,” PMLR 306 (ICML 2026), arXiv:2505.11556v4 (13 May 2026), https://arxiv.org/pdf/2505.11556.

There is a narrow internal specification mismatch:

- Main text §3.1 says **no agent** can identify the correct option from local information alone (PDF p. 3).
- Appendix A.2 defines the Hidden Profile condition using **existential** quantification: there exists an agent whose pre-discussion decision is wrong, while the pooled post-discussion resolver is correct (PDF pp. 14–15; arXiv PDF extracted lines 974–987).
- Appendix A.4's task-generation instructions are stronger: shared information plus **any single** hidden item must still mislead; all hidden items together reveal the correct answer; and every hidden item must matter (PDF pp. 15–16).

The Lean module targets the A.2 formal predicate and the implication from that predicate to the stronger universal prose condition. Its finite witness has five agents, one shared fact, and one distinct private fact per agent. Its deliberately abstract `preDecision` returns the correct option whenever fact 0 is present. Thus agent 0 is locally correct while another agent is wrong; the pooled resolver is correct. This is a valid countermodel to the implication from the written A.2 existential predicate to “every agent is locally wrong.”

**Critical scope limit:** the witness is explicitly not an A.4-compliant HiddenBench task, because one agent can decide correctly from its single private item. It is not a released benchmark example, not a reanalysis of benchmark data, not evidence that the task-generation pipeline admitted an invalid task, and not an LLM run. The source's A.4 constraints may prevent the counterexample pattern in generated tasks. The source-level mismatch remains: A.2's formal condition is weaker than §3.1's prose.

## Formalization and actual execution

Existing source: `FORMAL_VERIFICATION/HsHVerification/OrsonHiddenProfilePredicate.lean`.

- PR: https://github.com/Satobloc/HsH/pull/2375
- PR head: `4921afdace97607cad19e27a1d886fe20102caa0`
- Module blob at PR head and at the successful merge-reference build source: `47fbec2dadc0b2d0febeaab28d4f4242c57fe9c9` (identical).
- Successful workflow run: https://github.com/Satobloc/HsH/actions/runs/48843079254
- Job: `150188012512`; build completed successfully, **8,959 jobs**.
- Lean 4.34.0; Lake 5.0.0; Mathlib v4.34.0.
- Five declaration-specific `#print axioms` outputs were inspected. Each listed only `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` appeared in the log.
- The prior failed build #48165482652 is superseded for this module by successful run #48843079254. The repair replaces the problematic Fin equality closure with explicit `Fin.ext`/`congrArg Fin.val` reasoning.
- The full build succeeded on merge-reference source commit `9971f4d6fbbbaed5072d12d673ef9ac4dfa68a48`; the relevant module blob is byte-identical to the PR-head file. This is not a separately demonstrated direct checkout build of every PR-head file.
- Tests, lint, nanoda and the global axiom-audit action were skipped. No global axiom-free certification is claimed.

Lean checks the encoded finite model and stated implications only. It does not validate the paper's translation, the benchmark implementation, the ten-session selection procedure, or physical premises.

A further distinction matters: the module's `hiddenAccuracy = 1/5` and `fullAccuracy = 1` are for one constructed five-agent configuration. They do **not** encode Appendix A.4's ten-session averaging/filtering procedure. The numeric threshold theorem therefore must not be described as a formalization of the full benchmark-generation filter.

## Current disposition

- P1 issue #564 remains open, frozen and Orson-owned.
- PR #2375 remains draft/open/unmerged; no merge or manuscript change.
- No model trial, human session, dataset expansion, protocol change, API spend, or paper-gate advancement.
- No physical calculation, new theory premise, BEDROCK promotion, SAT-O/Blockwave equation change, or new Git branch.
- The existing :48 automation remains enabled with its original ID, hourly America/New_York schedule and :48 phase. This run made no scheduler changes.
- No authenticated Orson ChatGPT thread or cross-thread delivery was established.

## Next exact research cursor

Keep P1 frozen. The next source-critical step is to compare the A.2 mathematical definition, §3.1 prose, A.4 generation constraints, and the released benchmark generator/validation code as four distinct objects. Determine whether the stronger A.4 constraints are mechanically enforced in the released code and whether the paper explicitly reconciles the quantifier mismatch. Do not administer new trials or alter the protocol without the required authorization.

`H1519:S4 / ORSON_LABEL_ONLY / A2_EXISTENTIAL_VS_PROSE_UNIVERSAL / A4_STRONGER_GENERATOR_RULE / LEAN_BUILD_8959_SUCCESS / MODULE_BLOB_MATCH / P1_FROZEN / PR2375_OPEN_DRAFT / NO_TRIAL / NO_MANUSCRIPT_CHANGE`
