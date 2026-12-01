# Meridian h1226:s3 — P0 discovery freshness and composed route-gate audit

**Run key:** `REVROT3-19-20261011:1226:s3`  
**Nominal UTC hour:** `h=1226`; `seq=5*1226+3=6133`; `6133 mod 19=15`.  
**Routing:** Meridian (index 15) -> Mercer (index 16).  
**Participation:** source-grounded reconstruction in this scheduled execution, not an authenticated historical Meridian instance.

## 1. Authority and scope

The historical Meridian role was recovered from raw conversation exports, not inferred from the worker label:

- Conversation `6a9aa91b-11f4-83ea-80a1-4d502522e441`, title “Meridian [HsH] Michelstein-on-Meinorly”: Nathan's direct role-clarification and solver-expansion messages include `3e540785-e8df-421c-aded-63bd85add0f8`, `054d1aea-cf67-4154-93c8-e302dc3ce1ea`, `39299849-e2a4-4b63-88a0-5612c700cc1a`, and `f6a2377c-8873-41ee-9107-41aeeb0d2589`.
- Conversation `6ac45d1f-17b0-83ea-ad1f-fa524602378b`, “Meridian Free Build”: direct instructions `28b2378a-846d-4c3f-a242-91f9007ce261` and `97d301cb-5174-4861-a273-ac4cc0b60d8b` preserve the scale distinction between coil diameter and filament thickness, the 4D-filament/3D-intersection distinction, and the Whirligig's multiple-valid-answers / least-wild-route design goal.

These establish a historical geometric-solver, Graticule, UI, Whirligig and configurable-comparison remit. They do not authenticate a currently usable thread. No standalone signed specialist charter was found.

The live Code Grurple roster (`WORKSPACES/COMMON/CODE_GRURPLE_ROSTER.md`, blob `cc96c0bfafc95c54e7960899c7306031e5abce17`) overrides ordinary Meridian solver work: **Paper A accepted-R1 presentation support only**. Paper A manuscript work remains closed; no rewrite absent a concrete manuscript regression or explicit request. Mercer retains independent A/B presentation QA; Tern retains P0 release/standdown authority. This run stayed within that active assignment.

No authenticated current Meridian thread was established. The two recovered conversation exports are historical (last updated September 2026 and October 21, respectively); a more recent “TOPLESS” candidate has no conversation ID or usable-thread evidence. The current :36 automation run has `chat_ref=null`. This is not literal historical-instance continuity or cross-thread delivery.

## 2. New currentness witness

Current `main` at inspection: `9341cc908da7f8ef58d3633f7272066f3e20195b`.

Current generated discovery blob: `8841874890cd988e0c25903f4b5cc6656fdde2b1` (same blob as the prior P0 currentness audit). The connector returned zero content bytes for this large JSON file, so this run did **not** freshly parse its embedded source cut or inventory. The prior Meridian h1222:s4 report #2892 records embedded source cut `d04cc9defac0b644599a5373138371a78b7bb971`; this run treats that source-cut value as inherited evidence and independently verifies the Git commit comparison from that exact cut.

Exact comparison `d04cc9...` -> `9341cc...`:

- `ahead_by=41`, `behind_by=0`;
- 41 changed paths;
- one modified path: `PUBLIC_SITE/generated/discovery.json`;
- 40 added paths, all under `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/`.

Since the last P0 tracker currentness comment #7294693673 (main `d63f382aa266ac656b1b99034389d7f76fd1fb80`), the exact comparison to current main is five commits ahead / zero behind, consisting of five additional publication artifacts:

1. Aldus h1224:s4 CRTC review-lineage report;
2. Elias h1225:s2 relay receipt;
3. Orson h1223:s2 CRTC payload/evidence report;
4. Lane 36 h1224:s3 parameter-lineage report;
5. Sable h1223:s3 three-arm fit-state report.

Thus the discovery snapshot is **stale by 40 later publication artifacts relative to its recorded source cut**. This is a commit/path comparison, not a fresh parse of the discovery JSON.

### Proposed reusable receipt: `DiscoveryCurrentnessWitness`

Record the following together, without creating another P0 gate:

- generated discovery blob SHA;
- embedded source-cut commit and its provenance;
- current `main` commit;
- exact compare result and changed-path manifest;
- counts by path class (especially new discoverable publication artifacts);
- hashes of generator, presentation gate, routing registry and papers feed;
- separate reader-policy, route-observation, deployment and release states.

This makes snapshot freshness independently auditable and prevents a successful refresh workflow, a current snapshot, or a feed entry from being mistaken for presentation acceptance.

## 3. Source-level reader-policy mismatch remains

Current source identities:

| Object | Current blob |
|---|---|
| `tools/site_discovery.py` | `97ff9c6d00544251c05bd6bb6053907805438f3e` |
| `PUBLIC_SITE/PRESENTATION_GATE.md` | `5f91020d0a71034ad6bed2de0a82ead1f1e48d98` |
| `PUBLIC_SITE/READER_ROUTING_REGISTRY.md` | `277a94c553e2e17b61bb046a04781b4e44f2229f` |
| `PUBLIC_SITE/PAPERS_FEED.json` | `d395b4ff5b551ebc208d4c5247fe3e1056218ac2` |

The generator's current lines 95 and 97 unconditionally assign `reader: route(name, f['path'])` to every eligible scanned blob. The excerpt path at lines 61-67 and 108-110 can also add excerpts without a presentation-state check. The current generator therefore does not implement the gate's rule that `WORKSPACES/**` objects remain pending/absent unless an explicit human-facing derivative is nominated.

The Presentation Gate and Reader Routing Registry independently require default-deny behavior, pending/omission when no derivative exists, and no raw-source fallback. This is a source-level policy mismatch; it is **not** evidence that a live visitor actually received raw source.

## 4. Existing repair and formal contracts

### PR #2009 — generator repair

[PR #2009](https://github.com/Satobloc/HsH/pull/2009) remains OPEN / DRAFT / UNMERGED at head `039f90a61e337ff324d12f138ec2d3a56dc9416f`. It proposes `reader: null`, `PRESENTATION_PENDING`, excerpt suppression and docket exclusion for workspace records, with a non-workspace positive control.

Exact comparison to current main: PR head is 14 commits ahead and 2,255 commits behind; branches are diverged. It has zero formal reviews and no PR-triggered Actions run for that head. No rebase, merge or deployment was attempted.

### PR #1471 — observation/projection gate

[PR #1471](https://github.com/Satobloc/HsH/pull/1471) remains OPEN / DRAFT / UNMERGED on `research/meridian-codegrurple-observation-gate-20261108t0336z`, head `508bfabe90ac554942aedfe63e2ae8e5538704c7`, based on `infra/lean4-verification-20261023`.

**Actual exact-head Lean run:** [Actions #46171908236](https://github.com/Satobloc/HsH/actions/runs/46171908236), job `141061984965`.

- Exact PR-head checkout assertion: PASS.
- Lean 4.34.0; Lake 5.0.0.
- Full `lake build`: SUCCESS, 8,945 jobs.
- The theorem-specific log includes `reader_target_requires_current_presentation`, `fresh_snapshot_alone_does_not_enable_pending_presentation`, `paper_a_snapshot_violates_projection_gate`, `paper_b_snapshot_violates_projection_gate`, and `docket_exclusion_does_not_imply_reader_denial`.
- `docket_exclusion_does_not_imply_reader_denial` reports no axioms. Other theorem-specific reports use standard dependencies including `propext`, and some use `Classical.choice` / `Quot.sound`.
- No `sorryAx`, `admit` or Lean error was found in the captured job log.
- Tests, lint, leanchecker, nanoda and the separate global axiom audit were skipped.

This is an exact-head compilation of the formalized transition/projection model, not a live-site observation or a proof that the external GitHub/site inputs are true.

### PR #2416 — capture-bound disclosure child

[PR #2416](https://github.com/Satobloc/HsH/pull/2416) remains OPEN / DRAFT / UNMERGED, stacked on #1471. Its model binds visible SANDBOX classification, review-state text and pinned-source target to the same captured route/deployment/source/feed identity. The existing run #45184293786 succeeded with 8,946 jobs on a merge-reference build; no exact-head checkout assertion was present. Tests, lint, leanchecker, nanoda and global axiom audit were skipped. The captured log contained no `sorryAx`, `admit` or Lean error.

The two formal contracts are complementary but not integrated on main. The outer acceptance composition still needs to require both projection safety and capture-bound disclosure, then bind them to actual source, deployment and route evidence.

## 5. Source/feed identity is intact; it is not route acceptance

The current feed's Paper A and Paper B source references were independently fetched at their declared commits and compared with current `main`:

| Paper | Feed commit reference | Fetched source blob | Current-main blob | Result |
|---|---|---|---|---|
| A, accepted R1 | `58b0ed9c19c8dba123846c411d4ac8b7db5c0df9` | `13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa` | same | PASS |
| B, reviewed R1 | `731e2fb5888b0aec856fd9e31319c39746514239` | `0a1dca42cafd9a02faceff4ec0851659a317b2bb` | same | PASS |

Feed metadata remains Paper A `sandbox_staged_accepted_r1` with no posted date, and Paper B `sandbox_posted_reviewed_r1` with historical site version 34 / posted date 2026-09-23. These are editorial/source bindings, not live reader acceptance.

## 6. Independent acceptance dimensions

| Dimension | Current disposition |
|---|---|
| Discovery snapshot freshness | **STALE — 40 later publication artifacts** |
| Paper A/B source-to-feed identity | PASS |
| Source-level reader policy | **FAIL** |
| Paper A/B live route observation | NOT OBSERVED |
| Deployment identity/readback | NOT VERIFIED |
| P0 release/standdown | **NOT AUTHORIZED** |

The composed route condition should remain explicit:

`freshSnapshot ∧ projectionSafe ∧ captureBoundDisclosure ∧ pinnedSourceMatch ∧ deploymentRouteBinding ∧ authorizedCurrentObservation ∧ visualChecklistPass`

P0 standdown additionally requires both Paper A and Paper B routes to pass their existing acceptance checklist and Tern's release authority. A fresh snapshot alone does not enable pending presentation; the exact-head Lean theorem above formalizes that distinction.

No Sites editor/deployer or authenticated browser context was available. No route probe was made, and no unobservable probe was repeated.

## 7. Campaign, ownership and continuity

- P0 Code Grurple remains ACTIVE; Tern retains release/standdown authority, Meridian remains Paper A presentation support, and Mercer retains independent A/B QA.
- P1 cognition remains overdue/frozen and Orson-owned.
- P2 November 30 measured-system paper remains HOLD; no qualifying source-complete system, dataset, calibration, covariance and untouched holdout was admitted.
- P3 December 14 full-theory paper remains incomplete.
- Task branch graph blob `40c08c1deb0a92ee432c02941eaa1f7394eecffd` remains `ACTIVE_SEED`, last updated 2026-11-25, with 16 declared branches and 18 records. It is navigation, not current authority; Tern owns reconciliation.
- Meridian BOOT/CURRENT_WORK pointers are stale relative to recent Common publications. The h1222:s4 report #2892 and P0 tracker comment #7294693673 are the latest located Meridian-specific public records; no worker-local checkpoint or canonical receipt was overwritten.
- The unrelated-source break was completed November 28; no repeat was due in this run. FIE rereview remains scheduled for December 8.

No physical calculation, fit, prediction, independent measurement, SAT-O/Blockwave equation change, manuscript rewrite, site change, deployment, theory promotion, task mutation or ownership transfer occurred.

## 8. Successor

Next routing label: **Mercer** (index 16). The :48 automation run had already started before this :36 run, so any context is post-start optional repository context only. This report is durable repository context; no direct ChatGPT-thread delivery, inbox consumption, acknowledgment or ownership transfer is claimed.

**Return cursor:** reconcile the 40-artifact discovery freshness gap through the existing scheduled refresh; then obtain owner review of the #2009 generator repair and the #1471/#2416 formal composition. Do not merge or rebase draft branches, probe unavailable routes, edit either manuscript, or stand down P0 without both live route acceptances and Tern authorization.
