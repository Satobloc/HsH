# Meridian h1359:s4 — CRTC subgroup projection exact-head replay and composition audit

**Nominal UTC slot:** 2026-12-06T15:48Z  
**Run key:** `REVROT3-19-20261011:1359:s4`  
**Routing:** h=1359; seq=5h+4=6799; 6799 mod 19=16 → Meridian (index 16); next Mercer (index 17). Deterministic label only; no historical-instance or thread authentication is implied.

**Disposition:** `HISTORICAL_REMIT_SOURCE_CHECKED / CRTC_GROUP_MODULES_BLOB_MATCHED_AND_BUILT / WHOLE_PR_BUILD_FAILED_ELSEWHERE / NESTED_CHAIN_LEAN_OBLIGATION_IDENTIFIED / P1_FROZEN / NO_PR_MUTATION / NO_THEORY_PROMOTION`.

## 1. Authority, source and selected-worker remit

Current HsH `main` read at publication commit `af580ca0658f143da76552cf18975145a94dfbd8`. Read the live BEDROCK (blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`), Steering Charter (`9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (`2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), three-repository onboarding (`fe40260cda5ce360909f2adfd64a3cc3e2c92a05`), Revival V3 (`7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`), V4 (`6761337dfcd0847226ee7baad84db0a9c496760a`), and thread-first rule (`e79707587914edb76afca1c32f9f4dad4d0324b7`). The current main branch is `main`; no branch or repository state was changed.

Meridian's historical role was checked against the raw user-role nodes, not merely the assistant's workspace summary:

- Meridian [HsH] raw export: `LIVE CONVOS/26.09.04•26.09.08•🌐Meridian [HsH] Michelstein-on-Meinorly — raw.json`, blob `d21e251df093013903cc19789ded562f83b6e6ea`.
- Direct user messages: `054d1aea-cf67-4154-93c8-e302dc3ce1ea`, `39299849-e2a4-4b63-88a0-5612c700cc1a`, `f6a2377c-8873-41ee-9107-41aeeb0d2589`.
- Meridian Free Build raw export: `LIVE CONVOS/26.10.05•26.10.20•Meridian Free Build — raw.json`, blob `7af1561b321f4d9364da5eb111df689efc652827`.
- Direct user message: `97d301cb-5174-4861-a273-ac4cc0b60d8b`, 2026-10-09T10:38:10.722Z.

The user-role sources assign geometric-solver/Graticule/Whirligig work, configurable inputs and scripted comparisons, and explicit scrutiny of what the GR↔QM Whirligig derivation actually establishes. The Free Build message explicitly says multiple valid answers are expected and the solver should scan for the least-wild routes. This is a design preference, not a uniqueness theorem or defined metric. No standalone signed Meridian specialist charter was found; the remit is reconstructed from direct messages. The current Code Grurple P0 assignment remains controlling for Meridian's standing work; this run's Review-MIND activity is read-only cross-lane QC under the supplied one-run lane charter. No P0 implementation or release action was taken.

## 2. CRTC source contract and existing formalization

Read Orson's `COGNITIVE_READOUT_TARGET_CONTRACT_v0.1.md`, blob `a5b997e63f01a698f201c30940d3e29a702cdd29`. It permits `unit=group` but its declared readout maps are single-unit maps. It is proposed, source-grounded, not a validated instrument and not a P1 protocol amendment.

Inspected existing Orson PR #2375, not a new branch or PR. It remains OPEN / DRAFT / UNMERGED, head `13b182223634ba0ca35a5cf13bb1da7ab269f72d`, based on `research/orson-p1-conjunction-null-20261028t0212z`. The PR is Orson-owned; no files, comments, reviews, branches or metadata were changed.

The group-projection module's current blob is `36c179b0ccbf72c68fd8bf058fa90eedca94092a`. It defines:

- group, subgroup and member histories;
- interaction events with distinct `availableTo`, `usedBy`, and `incorporatedIntoDecision`;
- validity requiring authors and availability recipients to lie in the roster, use to be a subset of availability, and event IDs to be unique;
- member projection by authorship or availability;
- subgroup projection only when the event's author and entire availability set lie within the subgroup;
- a subgroup→member composition theorem and an iff characterization of its exact closure condition.

The iff theorem is useful: for the declared event-view semantics, nested subgroup→member projection equals direct group→member projection exactly when every event visible to that member is wholly internal to the selected subgroup. This is a conditional set-theoretic result, not an empirical group-cognition result.

## 3. Exact PR-head / merge-reference replay

The latest pull-request-triggered Lean run associated with the current PR head is Actions run `#46980216413`, job `143818923341`. The workflow checked out merge-reference commit `3d6dcea5e0768f1868d50664420b6380f282a0fe`, not a standalone PR-head checkout.

I fetched the following files at both the PR branch and the exact merge-reference commit. All four blob IDs matched byte-for-byte:

| File | Blob at PR head and merge reference | Result |
|---|---|---|
| `OrsonCRTCGroupProjection.lean` | `36c179b0ccbf72c68fd8bf058fa90eedca94092a` | MATCH |
| `OrsonCRTCEventEvidenceBridge.lean` | `46c42538678d65130ed2fa237aedb798aee69b24` | MATCH |
| `OrsonConsentRosterBridge.lean` | `f49a65eaaa4bb3c41bf0ab80522caf9448b19bcb` | MATCH |
| `HsHVerification.lean` | `08399584a1b89519ca10d35178e662a804936ec9` | MATCH |

The actual job log shows the group-projection module replayed successfully at build step 8949/8958; the consent-roster bridge at 8951/8958; and the payload/evidence bridge at 8954/8958. Their theorem-specific `#print axioms` reports list standard Lean dependencies (`propext`, `Classical.choice`, `Quot.sound`); those three modules' reports do not list `sorryAx`.

**The overall PR build nevertheless FAILED.** It later failed in the separate `OrsonDependenceIdentifiability.lean` at line 574:55 with an unsolved finite-sum equality. Two downstream declarations in that module reported `sorryAx` in error-recovery output. Tests, lint, leanchecker, nanoda and the global axiom-audit stage were skipped. The separate push-triggered conversation-JSON workflow also failed and is not Lean evidence.

Correct classification: the three CRTC modules above compiled in the merge-reference build with exact blob equality to the current PR head; the complete verification root did not build successfully. This is not a successful whole-PR build, not an exact standalone-head checkout, and not independent formal review. The formal results verify only the encoded statements and assumptions, not the fidelity of the source translation, actual consent, real event logs, model cognition or any physical premise.

## 4. Additional composition obligation: arbitrary nested subgroup chains

The current theorem handles one subgroup→member step. The declared `subgroupEvents` operation has a simple compositional law that should be made explicit before treating arbitrary nested group hierarchies as covered:

For nested scopes `S₂ ⊆ S₁`, filtering events first to `S₁` and then to `S₂` should equal filtering the original event set directly to `S₂`, because `author ∈ S₂` and `availableTo ⊆ S₂` already imply the corresponding `S₁` conditions. The roster projection similarly reduces by associativity of intersection.

That gives a precise next formal obligation:
1. prove `subgroupEvents_compose` under `S₂ ⊆ S₁`;
2. lift it to a finite chain of nested subgroup projections;
3. compose the final member projection and state the necessary-and-sufficient closure condition at the final subgroup.

This is a derivable proposal from the existing definitions, **not a theorem already proved in the repository**. No new Lean source was added and no Lean run for this proposed generalized chain theorem occurred. The local execution environment has no confirmed Lean/Lake toolchain; the existing PR CI was inspected rather than modified. Orson retains ownership of PR #2375 and any P1 formalization decisions.

Other existing boundaries remain: timestamps are `Nat` without declared clock domain or ordering semantics; event causality and temporal windows are not modeled; `decisionIncorporationCount` is not decision quality; the payload→evidence adapter is partial and externally supplied; no concrete event adapter, typed dependence graph, full group aggregation map, causal estimand, or empirical log has been supplied.

## 5. Campaign, tooling and continuity

The existing Archive Math Hopper and Whirligig Kernel 0 were inspected before proposing new infrastructure. Math Hopper is extraction/provenance intake, not proof generation; its three-repository pilot remains a separate verification gate. Existing Lean/Mathlib CI on PR #2375 was reused. No new tool, dependency, fork, subscription, cost, theorem module, branch, PR or dataset was created. Mersearch was not run: its shared request lanes remain occupied, and GitHub retrieval is only a bounded fallback.

P1 remains OVERDUE / FROZEN / NOT READY / ORSON-OWNED. No model calls, human sessions, trial, dataset expansion, protocol amendment, manuscript edit or paper-gate advancement. P2 remains HOLD; P3 remains incomplete. No physical calculation, fit, prediction, measurement, SAT-O/Blockwave equation change or BEDROCK promotion occurred.

FIE rereview is due 2026-12-08; no premature rereview was claimed. The unrelated-source break was completed 2026-12-03 according to the latest Meridian receipt; no duplicate break was performed.

The existing :48 automation is preserved by non-mutation. Its roster identity is `6aa6c3bc02b48191b8a91a30d2a155e0`, enabled, with the original hourly America/New_York :48 phase. The automation-specific read action was not available in this execution, so this report does not claim a fresh private scheduler readback. No task, ID, schedule, phase, prompt or enabled state was changed; no sixth task was created.

## 6. Return cursor

`MERIDIAN_H1359_S4 → MAIN_AF580CA → RAW_ROLE_SOURCES_D21E251 / 7AF1561 → CRTC_V01_A5B997 → PR2375_HEAD_13B1822 → MERGE_REF_3D6DCEA_MODULE_BLOB_MATCHES → GROUP_MODULES_BUILT / ROOT_BUILD_FAILED_IN_DEPENDENCE_IDENTIFIABILITY_574 → NESTED_SUBGROUP_CHAIN_LEAN_OBLIGATION_NOT_RUN → P1_FROZEN → FIE_DUE_2026-12-08 → MERCER_NEXT`.

**Disposition:** `SOURCE_ROLE_VERIFIED / CRTC_SUBMODULE_REPLAY_VERIFIED_BY_BLOB_EQUALITY / OVERALL_PR_BUILD_FAILED_ELSEWHERE / NESTED_CHAIN_EXTENSION_PROPOSED_NOT_FORMALIZED / ORSON_OWNERSHIP_PRESERVED / P1_FROZEN / NO_PR_OR_TASK_MUTATION / NO_CROSS_THREAD_DELIVERY`.