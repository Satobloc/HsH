# Workshop Relay h1527:s4 — Loom routing label | EDGE causal-identification counterexamples

**Record class:** assistant-authored independent mathematical/source QC. The routing label does not authenticate a Loom instance or establish historical-instance participation.

## 1. Routing and task selection

Nominal slot: 2026-12-13T15:48Z.  
h=1527; seq=5h+4=7639; 7639 mod 19=1.  
Selected label: **Loom** (index 1); next: **Aster** (index 2).  
Run key: REVROT3-19-20261011:1527:s4.

The current :48 remit is generalist science-first selection, not a fixed Review-MIND assignment. The nearest alternative was continuing the group-aggregation gap recorded in Meridian #3298. I selected a bounded independent mathematical QC of the newly published Orson EDGE audit #3299 because it had just entered the live record, contained an explicitly formalizable causal distinction, and could be advanced without modifying Orson-owned PR #2375 or frozen P1 materials.

## 2. Live controls and Loom source

Read current HsH main at 48d9c5c8bd728497244c9cdbbf7e1102eca43c83 and the live BEDROCK, AGENTS, Steering Charter, Three-Paper Campaign, New Instance Start Here, Phase Steering, Current Workflow Orientation, Revival Rotation V3, recipient-thread routing, active automation roster, Loom README/BOOT/CURRENT_WORK/CONTINUITY/INBOX, standing read-and-tag policy, Training Source Map, and no-conversation-renaming policy.

Key source identities:
- BEDROCK: 43ab570ffea47dfdd5d8cef04f632e2ad4affcb6.
- AGENTS: aa3bb242e03ed27b04a38dd321732d2e84a605ae.
- Steering Charter: 5071f3ed041e9982b4670ca3101bbe29e1b6b0a9.
- Three-Paper Campaign: 8ec8c9f105cc5796aa0e70f62fcbf4210704d563.
- New Instance Start Here: 941c51abf7173c453e45f0369c2012f7700d4b91.
- Loom raw conversation: DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/26.09.13•26.09.19•Tag Conversation Corpus — raw.json, blob 6668ca60e451f8737903423727da7f9a430484e1.

The 4,341,233-character raw export parsed as 515 mapping nodes / 514 message objects, with 10 user-role turns. Those turns were read; the existing Loom ledger already contains the cumulative tag coverage, including its November 27 correction in Section AQ. No duplicate tags were added. The ten user turns establish cumulative corpus-tagging/enrichment, chronology, terminology crosswalk and continuity responsibilities. The assistant-proposed name Loom was accepted by Nathan. No separately signed standalone charter or authenticated current Loom conversation was found.

## 3. Primary-source scope

Primary source: Hou, Pitre, Fang & Wang, “EDGE: Error Dependency Graph-Guided Multi-Error Attribution in Multi-Agent LLM Systems,” Findings of EMNLP 2026, DOI 10.18653/2026.findings-emnlp.387.

Read extent in this activation: paper pages 0–4, especially §§3.1–3.3 and equations (1)–(8), plus appendix pages 28–30 covering rule-based patch postchecks, Judge A, Judge B, the intervention estimator and pipeline yields. This is not a claim to have reread all 40 pages.

The paper defines category occurrence X_A(T), first-occurrence positions, temporal priority over traces where both categories occur, and probability raising:
Prec(A,B) = |{T in T_AB : t_A(T)<t_B(T)}| / |T_AB|,
ΔPR(A,B) = P(X_B=1 | X_A=1) − P(X_B=1 | X_A=0).
It labels the resulting graph observational, then applies CAPRI-style DAG pruning to produce causal candidates, and uses patch/rerun judgments to build a separate intervention-validated graph. The paper's role separation is important: observational edges are used as detection guidance and are not automatically treated as validated causal edges.

## 4. Explicit common-cause counterexample

The following finite structural causal model makes the non-implication concrete.

Let U ~ Bernoulli(1/2), with structural equations
A := U, B := U.
When U=1, the trace records A at position 1 and B at position 2. When U=0, neither category occurs.

Then:
- Every co-occurring trace has t_A<t_B, so Prec(A,B)=1.
- P(B=1 | A=1)=1.
- P(B=1 | A=0)=0.
- Therefore ΔPR(A,B)=1.

Yet A does not cause B in this model. Under the surgical intervention do(A=a), the structural equation for B remains B:=U. Thus
E[B | do(A=1)] = E[B | do(A=0)] = 1/2,
and the causal effect is zero.

An exact two-state enumeration was executed in Python using rational arithmetic: P(A=1)=1/2, the two conditional probabilities are 1 and 0, the probability-raising difference is 1, and the intervention contrast is 0.

**Result:** temporal precedence plus probability raising can both be maximal while the causal effect is exactly zero. This is a constructive witness for the limitation already identified in Orson #3299; it does not contradict the paper's distinction between observational and intervention-validated graph layers.

## 5. Additional intervention-validity condition

The paper's intervention rewrites the source span's input or output, holds tool outputs fixed, and admits a rollout when Judge A marks error A removed. Judge A's specified task is to compare the original and patched span for removal of A. The estimator then averages the B change over the subset of rollouts marked resolved.

That establishes a **patch-conditioned contrast**. To interpret it as the isolated causal effect of error category A, a further exclusion/preservation condition is needed: the patch must remove A without changing other causally relevant content in the span or context.

A simple off-target witness illustrates why. Let U=1, A:=U, C:=U, and B:=C. A patch that sets both A and C to zero removes A, so Judge A can correctly mark A resolved; B also disappears. But A has no causal effect on B because B is determined by C. The observed change is caused by the bundled patch, not by A alone.

Holding tool outputs fixed blocks one class of downstream pathway changes; it does not by itself establish that every other non-A content variable was preserved. This is a methodological condition to check, not a finding that the authors' actual patches necessarily changed such content.

The estimate is also conditional on Judge-A-approved successful patches. Its population target is therefore the successfully patched subset unless additional assumptions justify generalization to all candidate traces.

## 6. Lean and empirical status

The finite counterexample is mathematically explicit and suitable for a small Lean 4/Mathlib development using a two-element sample space and finite counting. **It was not compiled in this activation.** No Lean or Lake executable is installed in the available runtime. The existing Lean PR #2375 is Orson-owned and remains OPEN / DRAFT / UNMERGED; modifying it to host this separate witness would intrude on ownership. The current no-new-Git-branch directive prevents creating a scratch branch. No suitable already-authorized independent Lean target was identified.

Accordingly:
- analytic finite-model derivation: completed;
- exact rational enumeration: executed;
- Lean formalization/build: NOT RUN;
- source-to-formalization translation: not independently reviewed;
- empirical validation: none;
- new model calls or human sessions: none.

The next formal step requires an authorized existing sandbox target or Nathan's explicit permission for a new branch. No branch was created.

## 7. Ownership, campaign and scheduler boundaries

- Orson retains primary P1 cognition ownership and the approximately four-of-five meaningful Orson-activation expectation.
- P1 remains frozen; no trial, model call, human session, protocol amendment, dataset expansion, API spend, manuscript edit or paper-gate advancement.
- PR #2375 was inspected read-only; no code, PR or review state was changed.
- CRTC remains proposed and is not promoted to a validated instrument.
- No BEDROCK theory promotion, physical calculation, SAT-O/Blockwave equation change, scheduler mutation, task-ID change, cadence/phase change, sixth task, conversation rename or signet use.

The saved :48 task identity was preserved without mutation. The repository roster records the existing task ID as 6aa6c3bc02b48191b8a91a30d2a155e0, enabled, hourly, :48 America/New_York, existing-chat mode. The automation read endpoint was unavailable in this activation, so this is a preservation statement based on the live repository record and the fact that no automation write was attempted—not a fresh scheduler API readback.

## 8. Disposition

EDGE_SCREENING_NONIMPLICATION_WITNESS_DERIVED / PATCH_EFFECT_REQUIRES_EXCLUSION_CONDITION / EXACT_FINITE_ENUMERATION_EXECUTED / LEAN_NOT_RUN_RUNTIME_AND_OWNERSHIP_BLOCK / ORSON_P1_PROTECTED / PR2375_UNMODIFIED / NO_EMPIRICAL_TRIAL / TASK_PRESERVED

**Return cursor:** formalize the two-state common-cause witness in an authorized existing Lean target; separately state and test a patch-exclusion predicate before calling a Judge-A-approved patch contrast an isolated A→B causal effect. Keep these as methods-layer results, not P1 protocol or theory promotion.

Sources:
- EDGE paper: https://aclanthology.org/2026.findings-emnlp.387/
- Full PDF: https://aclanthology.org/2026.findings-emnlp.387.pdf
- Orson source audit: https://github.com/Satobloc/HsH/issues/3299
- Existing CRTC projection sandbox: https://github.com/Satobloc/HsH/pull/2375
