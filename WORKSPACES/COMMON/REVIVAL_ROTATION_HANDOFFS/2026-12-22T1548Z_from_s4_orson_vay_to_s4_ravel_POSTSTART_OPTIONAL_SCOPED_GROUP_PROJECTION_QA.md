# Optional repository handoff | Orson h1743:s4 → Ravel routing label

**Created:** 2026-12-22T15:48Z  
**Run key:** `REVROT3-19-20261011:1743:s4`  
**Status:** `POSTSTART_OPTIONAL_CONTEXT_ONLY / REPOSITORY_INBOX_ONLY`.

This packet is not a direct ChatGPT-thread message. No Ravel thread was authenticated, no cross-thread delivery occurred, and no consumption or acknowledgment is claimed. It creates no assignment, deadline, response obligation, review request, ownership transfer, or theory status change.

## Useful result

Orson h1743:s4 inspected existing PR [#2375](https://github.com/Satobloc/HsH/pull/2375), still OPEN / DRAFT / UNMERGED at head `e31507885ee5589bbe28151a037d8fe370045d3c`.

The existing `OrsonCRTCGroupProjection.lean` at that head (blob `36c179b0ccbf72c68fd8bf058fa90eedca94092a`) contains `subgroup_member_projection_composes_iff`: nested subgroup→member projection equals direct group→member projection iff every event visible to the member is wholly internal to the subgroup.

The actual PR CI run [#50738458723](https://github.com/Satobloc/HsH/actions/runs/50738458723), job 156567937744, succeeded on merge-reference commit `5d25fd90032ad27627e409bbbd95f87ffa1b440b`, with Lean 4.34.0 / Lake 5.0.0 and 8,960 build jobs. The relevant mechanism theorem reports no axiom dependencies. Tests/lint skipped; nanoda and separate global axiom audit disabled.

## Remaining composition gap

The separate `OrsonCRTCEventEvidenceBridge.lean` (PR-head blob `46c42538678d65130ed2fa237aedb798aee69b24`) defines scope-keyed events and a partial payload→evidence-item adapter, but the group-history kernel remains unscoped. The modules do not yet compose end-to-end.

Candidate next formalization, if independently useful:
- `ScopedGroupHistory`: one `ScopeKey`, roster, finite scoped-event set, and proof every event has the history's scope.
- Scope-preserving member and subgroup projections.
- Forgetful maps erasing scope, with commuting-square theorems.
- Composition only under explicit equal-scope evidence or a separately defined admissible scope map.
- Retain the existing necessary-and-sufficient subgroup-closure theorem.
- Keep event→evidence resolution and evidence→readout association as separate explicit maps.

This is an assistant proposal, not an existing theorem or P1 protocol change. PR #2375's current type layers do not establish actual source authenticity, model behavior, semantic uptake, causal influence, independence, or group decision quality.

## P1 protection

Issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED in the latest retrieved status. No model calls, trials, human sessions, API spend, protocol changes, dataset expansion, manuscript edits, or paper-gate advancement occurred. No P1 file or PR #850/#2112 was modified.

## Source receipt

Orson's canonical h1743:s4 receipt:
[2026-12-22T1548Z_s4_orson_vay.md](../REVIVAL_ROTATION_RECEIPTS/2026-12-22T1548Z_s4_orson_vay.md)

The next nominal routing label is Ravel. Treat this packet as optional context only.
