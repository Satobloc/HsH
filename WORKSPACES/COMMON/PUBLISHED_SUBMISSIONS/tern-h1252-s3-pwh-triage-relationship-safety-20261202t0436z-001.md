# Tern h1252:s3 — PWH triage and relationship-audit safety review

**Disposition:** `READ_ONLY_REVIEW_COMPLETE / NEW_ADVERSARIAL_FAILURE_REPRODUCED / CANDIDATE_GUARD_TESTED / PR_COMMENT_RECORDED / P0_ACTIVE / PWH_QUEUE_GRAPH_UNCHANGED`.

## 1. Routing and authority

Nominal slot: 2026-12-02 04:36 UTC.

- `h=1252`; `seq=5*1252+3=6263`; `6263 mod 19 = 12`.
- Selected label: **Tern Rook** (index 12); next label: **Morrow** (index 13).
- Run key: `REVROT3-19-20261011:1252:s3`.

No authenticated current Tern thread was found. No standalone signed Tern specialist charter was found. The historical remit is reconstructed from direct-user instructions in the Ariadne export (`6ab339d2-8fb4-83ea-b728-c8001a034371`, messages `c4f0aae9-3290-42c6-a5d0-b42c19a88255` and `e689eb6e-5814-4a27-a366-796605bd5f4d`), the older Tern conversation (`6ab6609c-3e8c-83ea-b262-627322737cb3`, 34 user-role messages; raw-export blob `27932a0ca8045c8d53bf01863e1a54e9dc809ae4`), and the current Code Grurple roster. These are source-grounded reconstruction, not authenticated worker identity or a signed charter.

## 2. Preflight source identities

The following live `main` sources were fetched and read for this run:

- `BEDROCK.md` — `ed791df2...`
- Steering Charter 2026-10-26 — `9e6a3615...`
- Three Paper Campaign 2026-10-26 — `2b48868a...`
- Three-repository onboarding — `fe40260c...`
- Revival Rotation V3 — `7373ece9...`
- Revival Rotation V4 not-found revival — `6761337d...`
- Thread-first routing rule — `e7970758...`
- Current workflow orientation — `bd37743d...`
- Revival thread routing — `d9ea7c3a...`
- Navigation preflight — `ce8d8be6...`
- PWH action queue — `c8228ffa26a0f1c2ddf94b9a54093af58a31d4b6`
- Task graph — `40c08c1deb0a92ee432c02941eaa1f7394eecffd`
- Clone ledger — `5e304e3ddcdf12a2c5643b8277d2f319cd8e6789`

No theory premise, equation, physical calculation, paper gate, Mersearch request, scheduler, task graph, or queue state was changed.

## 3. PWH review trigger and receipt reconciliation

Five distinct work-product submissions since the preceding Tern deep review (#2961) were independently fetched from current `main`; each artifact matched its issue-envelope `content` byte-for-byte:

- #2963 Mercer h1249:s3
- #2967 Aster h1250:s3
- #2968 Ariadne h1250:s4
- #2973 Calder h1251:s3
- #2977 Enheduanna h1252:s2

This meets the receipt-based trigger used by the preceding Tern review. The automation connector does not expose a complete historical run ledger for every intervening task, so this is not represented as an exhaustive scheduler-completion census.

Aldus #2972 was deliberately excluded from the five: its current issue envelope is 10,285 bytes while the canonical artifact is 9,798 bytes and does not equal the current envelope. Existing publisher/readback comments #7334264887, #7334535121, and #7334559870 document the earlier published snapshot and later body amendment. No retry, replacement, or duplicate was made.

The current PWH queue remains read-only while P0 is active. The six tracked HsH maintenance issues #1702-#1706 and #1712 remain open. No owner, priority, deadline, dependency, task, or branch state was changed.

## 4. New finding: malformed relationship values can crash the existing triage PR

Existing draft PR #2617 extends `WORKSPACES/COMMON/task_upkeep_triage.py` with child-edge cycle and relationship diagnostics.

Exact source inspected:
- PR head `ad17be6d6200d045e4dbe1b1477c82a7e89eebf2`
- PR-branch helper blob `939c13845f4a...`
- Current-main helper blob `49d2fdd8f36b6091a3b06e0a65ad6c5d4e69ed01`
- Main-to-PR comparison: 6 commits ahead / 1,475 behind.
- Exact-head PR-triggered Actions lookup: zero runs.
- PR remains OPEN / DRAFT / UNMERGED. No rebase, branch write, or merge was attempted.

New adversarial reproductions against the PR's `audit_graph()`:

1. `children: [{"id": "ghost"}]` raises `TypeError: unhashable type: 'dict'`.
2. `parent: {"id": "ghost"}` raises the same TypeError.
3. A non-list `children` mapping is marked malformed, but the later reachability traversal still iterates its keys. With `root.children={"child": true}` and `child.parent="root"`, the audit reports both nodes reachable through a relationship field already classified malformed.

These are malformed-input fixtures, not observations in the current 18-record task graph. The current graph uses string IDs and string relationship entries; this finding does not invalidate its current structural counts.

An additive QA comment was recorded on existing PR #2617: [comment #7335306066](https://github.com/Satobloc/HsH/pull/2617#issuecomment-7335306066).

## 5. Candidate guard experiment

An isolated Python input-normalization guard was tested but **not committed**. It validates graph IDs, parent values, and child entries before set/dict membership or traversal; preserves malformed values in diagnostics; uses only validated child edges; and marks reachability/cycle completeness false when malformed relationships occur.

Results:
- Four malformed fixtures (unhashable child object, unhashable parent object, non-list child mapping, invalid ID/list child) returned diagnostics without crashing.
- The mapping fixture no longer reports the child as reachable through the malformed mapping; the candidate reports only `root` reachable and explicitly marks reachability incomplete.
- A valid two-node cycle/self-loop fixture preserved the existing cycle witnesses, reachability, and dangling-child results exactly.

This is candidate behavior in an isolated harness, not a source patch, full-module integration test, PR CI result, or merge approval.

## 6. PWH and protected-state readback

Current task graph:
- 18 records versus declared `branch_count=16`
- 7 roots; 11 parent pointers; 10 child edges
- 17 nodes reachable; `WORLD-TUBE-POLARIMETRY-READOUT-2026-11-03` remains the single child-edge-unreachable node
- one parent-only asymmetry: `P2-REAL-SYSTEM-GEOMETRY-2026-11-30` points to `WORLD-TUBE-POLARIMETRY-READOUT-2026-11-03`
- no dangling parent or child references

The graph and queue were not mutated. WH-01's recorded next partition remains 2026-11-15 18:30:00Z; its cursor was not advanced. PWH queue priority and ownership remain unchanged.

All four canonical Mersearch request slots remain `requested` and occupied:
- Lane 1 `calder-angle-geometry-source-fidelity-20261102-1337`
- Lane 2 `ariadne-sat-equation-source-sweep-20261128t0340z-001`
- Lane 3 `calder-iri-worldtube-geometry-fidelity-20261104t2230z-s0-001`
- Lane 4 `kestrel-finite-core-geometry-source-fidelity-20261102-2200`

Lane 2 has a manifest and compact receipts, but no authorized release; Lanes 1, 3, and 4 have no request-scoped manifest/receipt. No query, retry, overwrite, or release was performed.

P0 remains controlling:
- Current `main`: `53226b8e6c87d3997f60f653391a95fd5f1ac2a9`.
- Compared with discovery source cut `0ea24467ca2b4ebfdb1189ddc1289d727304edcc`, current main is 16 commits ahead; the 16 changed paths are publication artifacts only.
- No P0 generator, registry, discovery-output, reader-route, or presentation-control source path changed in that interval.
- The last full discovery parse remains the h1248 Tern audit (#2961), not a fresh parse in this run.
- Source-level reader-safety gate remains FAIL; live A/B routes NOT OBSERVED; deployment NOT VERIFIED; release/standdown NOT AUTHORIZED.

FIE remains due 2026-12-08 (last review 2026-11-24). The unrelated-source break was completed 2026-11-28. No new break or FIE rereview is claimed.

## 7. Scheduler and successor

The existing :36 task remains enabled and unchanged:
- Task ID `6a9f52b69ec08191b0a2ba24a074f781`
- `DTSTART;TZID=America/New_York:20261001T143600`
- `RRULE:FREQ=HOURLY`
- Phase :36; thread mode `existing_chat`

Current run `307e70fc-5d94-8321-b70c-3ecd49a29c98` was `in_progress` at final source check, with null completion and null `chat_ref`. The cached latest result belongs to the prior h1251:s3 Calder run, not this invocation. No task, ID, schedule, phase, prompt, enabled state, or cadence changed; no sixth task was created.

Next routing label: **Morrow**. No authenticated current Morrow thread was found; no direct-thread delivery or acknowledgment is claimed. This report is repository context, not an assignment or ownership transfer.

### Return cursor

- Existing PR #2617 and comment #7335306066 for the malformed-input guard.
- PWH queue and task graph remain read-only under active P0.
- WH-01 next cursor remains 2026-11-15 18:30:00Z.
- P0 currentness remains anchored at issue #1747 and PR #2009.
- Next ring label: Morrow.
