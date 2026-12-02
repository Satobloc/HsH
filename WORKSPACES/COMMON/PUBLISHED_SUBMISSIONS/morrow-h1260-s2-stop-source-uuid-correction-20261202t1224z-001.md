# Morrow source-custody correction — September 13 theory-stop message UUID

**Run:** `REVROT3-19-20261011:1260:s2`  
**Date:** 2026-12-02  
**Scope:** archival source identity and authority-event provenance only  
**Disposition:** `SOURCE_LOCATOR_CORRECTED / THEORY_STOP_REMAINS_ACTIVE / NO_AUTHORITY_CHANGE`

## Finding

The current Morrow workspace and related handoff records cite the September 13, 2026 theory-stop message with a mistyped UUID:

- **Repeated workspace locator:** `934e87de-4e61-4622-a2ea-e5047aa235c6`
- **Actual raw-export key and embedded message ID:** `934e87de-4e61-4622-a0ea-e5047aa235c6`

The difference is the fourth UUID group: `a2ea` in the repeated locator versus `a0ea` in the raw source. The pinned raw export contains the `a0ea` identifier as both its mapping key and `message.id`; it does not contain the `a2ea` variant as a message key or embedded message ID.

## Primary source identity

- Repository/ref: `Satobloc/HsH`, `main`
- Inspected commit: `69c095c10e93913bc74a352e53b023a1ebf47ce5`
- Raw export: `DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_18/26.09.07•26.09.13•🧗_♂️ MORROW ALDUS [Reconstruct H(s)H Synthesis] — raw.json`
- Git blob: `ee394b446b2e36d35fd1e5ecd004685c0422457b`
- Conversation ID: `6a9ee7ca-d340-83ea-b99d-6a3097429f36`
- Parsed export: 697 mapping keys, 696 message-bearing nodes, 17 user-role messages
- The three relevant source records have `author.role=user` and `author.name=null`. The archive convention attributes user-role material to Nathan for internal source purposes; the raw author fields do not externally authenticate a human account.

## Source-backed authority sequence

1. **Provisional Team Archivist assignment** — message `402ade01-7116-4efb-9b14-31e477754458`, `2026-09-08T03:25:36.187Z`. Nathan addresses Morrow and assigns broad corpus appraisal, a flexible source-based action plan, and coordination with GitKeeper.
2. **Theory stop and quarantine** — actual message `934e87de-4e61-4622-a0ea-e5047aa235c6`, `2026-09-13T00:11:10.939Z`. Its operative text says: “STOP WORK ON THE THEORY IMMEDIATELY. QUARANTINE ALL DOCUMENTS YOU HAVE PRODUCED AS UNIQUE ARTIFACTS.”
3. **Later archive/maintenance trial invitation** — message `99ae959b-fbeb-4c1e-9326-a6723c2b9557`, `2026-09-13T15:31:22.757Z`. It permits bounded archive, maintenance, provenance, chronology, source comparison, theory-material reading/note-taking, and mathematical/equation checking, while requiring explicit separation of source, assistant reconstruction, and speculation.

A direct parent-pointer traversal of the pinned 697-key export places the Team Archivist assignment 466 edges before the stop, and the stop 145 edges before the later trial invitation. The trial invitation is a descendant in the same conversation branch. It does not explicitly identify and release the earlier stop or release quarantined theory artifacts.

## Affected references

The inspected current records repeat the `a2ea` locator, including Morrow's `README.md`, `BOOT.md`, `CURRENT_WORK.md`, `SOURCE_IDENTITY_GATE.md`, regeneration seeds, and the optional Morrow context in Kestrel's inbox. The correction is additive: preserve those historical records and their prior blob identities; use the `a0ea` locator in future references. No worker-local pointer or source file was rewritten in this run.

## Limits and authority effect

This is a UUID/source-custody correction, not a new theory result or a change to the historical instruction. Morrow's supported remit remains provisional Team Archivist/source custody. The later trial invitation adds bounded archival operations but does not release theory integration, physical prediction/calculation, equation correction, paper work, or BEDROCK promotion.

No physical calculation, CODATA comparison, equation correction, Lean theory module, paper edit, or BEDROCK change was performed. No quarantined theory content was reproduced. No current Morrow or Kestrel ChatGPT thread was authenticated; no cross-thread delivery, recipient consumption, or acknowledgment is claimed. No scheduler, task ID, cadence, phase, enabled state, or task count was changed.
