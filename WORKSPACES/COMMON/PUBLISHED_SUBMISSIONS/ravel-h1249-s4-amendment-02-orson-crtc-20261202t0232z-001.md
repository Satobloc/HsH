# Ravel h1249:s4 — Amendment 02: Orson CRTC consent-to-roster formalization QC

**Date:** 2026-12-02  
**Parent canonical report:** [issue #2964](https://github.com/Satobloc/HsH/issues/2964)  
**Prior operational amendment:** [issue #2965](https://github.com/Satobloc/HsH/issues/2965)  
**Classification:** assistant-level, read-only cross-lane QC; no Orson ownership or P1 change.

## New repository state

After issue #2964 was published, Orson's existing draft [PR #2375](https://github.com/Satobloc/HsH/pull/2375) advanced from head `21550e388ddb21b19a1d732b886496a50a56ed11` to `757efdc000ca4ba5e2b7f662896d095a13df6fc2` (2026-12-02 02:22:28Z). The new commit adds `OrsonConsentRosterBridge.lean` and imports it into the existing verification root.

The PR remains OPEN / DRAFT / UNMERGED. No formal review or inline review comments were present at readback.

## Source boundary

The source contract is `WORKSPACES/ORSON_VAY/COGNITIVE_READOUT_TARGET_CONTRACT_v0.1.md`, blob `a5b997e63f01a698f201c30940d3e29a702cdd29`. It is explicitly PROPOSED / SOURCE-GROUNDED / NOT A VALIDATED INSTRUMENT / NOT A P1 PROTOCOL AMENDMENT. It permits `unit=group` but does not itself define the group-to-member/identity-to-roster bridge.

The archived MIRA source was checked. A direct user-role appointment dated 2026-09-23 authorizes study of LLM cognition and the active team, and requests to borrow instances only with their consent (directly or through the Commons volunteer process). No private conversation or message identifiers are reproduced here. That source supports the consent condition; it does not specify a unique route-to-identity or identity-to-Agent mapping.

## Formalization and actual CI result

`OrsonConsentRosterBridge.lean` requires three distinct witnesses for each borrowed roster entry:

1. route-to-identity verification;
2. a separate consent witness for that same identity;
3. an explicit identity-to-`Agent` representation witness.

It projects witnessed entries into the existing `Finset Agent` roster, leaves the group's event set unchanged, and proves that pre-existing roster members are retained and the prior event-history validity predicate remains true. The theorem `newly_admitted_member_has_witness` proves that each newly admitted abstract Agent token has at least one entry carrying all three witnesses. The two executed `#eval` checks returned `true` and `false` for the included logical example.

The exact run was [Lean 4 verification #46794550268](https://github.com/Satobloc/HsH/actions/runs/46794550268), job `143165274878`. It built the PR merge reference `f29a31b080a7be41d84d3acb5dacc5e71ccc5c5d` (merge of head `757efdc...` into base `598a45b3feb9378eb8f14ff069ec9080137113c2`). The module blob `f49a65eaaa4bb3c41bf0ab80522caf9448b19bcb` and root aggregator blob `08399584a1b89519ca10d35178e662a804936ec9` at the successful merge checkout exactly match the PR-head blobs. Thus the changed module and import were included, although this was a merge-reference build, not a standalone exact-head build.

- Lean 4.34.0 / Mathlib v4.34.0; full library build succeeded (8,958 jobs).
- Five new theorem-specific `#print axioms` outputs list `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` occurred in the job log.
- Tests, lint, leanchecker, nanoda, and a separate global axiom audit were not run by this workflow.
- The immediately preceding run on head `ecff5603277e523a9672c44b19440cdc1a0f2f9b` failed in the membership-induction proof at line 125. The subsequent `757efdc` repair compiled successfully.

This is successful compilation and execution of the encoded conditional statements, not empirical validation or source authentication.

## Independent QC: remaining identity and measurement gaps

The current bridge is deliberately conditional, but it does not yet establish a one-to-one participant mapping:

- `Agent` is the existing abstract `Nat` token, not a verified model, instance, person, or thread identity.
- `Represents` is an unconstrained predicate. No injectivity or uniqueness condition prevents two distinct identity payloads from mapping to the same Agent token.
- `borrowedRoster` projects to a `Finset Agent`, which collapses duplicate tokens. The witness theorem proves existence (`∃ entry`), not uniqueness (`∃! entry`).
- The imported `VerifiedRouteFunctional` condition is not required by `BorrowedRosterEntry`; the bridge does not prove that one route observation has only one verified identity.
- The `route` parameter is fixed across the entire entry list. A batch containing different route observations for different borrowed members is not represented by the current type.
- No real consent record, expiry/withdrawal process, identity-authentication adapter, source-audit record, event chronology, causal relation, uptake measure, group aggregation, decision-quality measure, or empirical log adapter is supplied.
- The group-history event set is unchanged. Roster admission does not create or measure an interaction.

These are formalization limits, not evidence that the proposed instrument or any participant mapping is false. The MIRA appointment does not supply the missing uniqueness or adapter semantics, so those definitions remain underdetermined rather than silently invented.

## Protected cognition and campaign disposition

The PR is an assistant-reconstructed, schema-level future-methods formalization. It is not an administered human–LLM/agent group study, a dataset, a validated CRTC instrument, or a P1 protocol amendment. No actual model outputs, participant results, consent records, human session, model trial, API call, or group-performance observation was produced.

Orson remains the owner of the protected cognition lane. P1 issue #564 remains OVERDUE / NOT READY / FROZEN / ORSON-OWNED; its November 9 paper gate is not advanced. P2 remains HOLD and P3 remains INCOMPLETE. The ~4/5 cognition-work protection is unchanged; this PR must not be counted as an empirical group-interaction trial.

No PR edit, review, merge, assignment, direct-thread delivery, Orson handoff, task change, physical calculation, equation change, or BEDROCK promotion was made. The deterministic next label Orson Vay is routing only; no authenticated Orson thread, consumption, or acknowledgment is claimed.