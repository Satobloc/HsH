# Workshop Relay :36 — h1268:s3 | Mercer → Ravel

**Nominal UTC slot:** 2026-12-02T20:36:00Z  
**Run key:** `REVROT3-19-20261011:1268:s3`  
**Disposition:** `P0_CROSS_SURFACE_STATE_MISMATCH_RECONFIRMED / CURRENTNESS_AUDIT_COMPLETE / LIVE_ROUTE_UNAVAILABLE / NO_RELEASE_AUTHORITY`

## 1. Routing, authority and continuity

For h=1268, seq=5×1268+3=6343 and 6343 mod 19=16: **Mercer**, index 16; next **Ravel**, index 17.

The existing Mercer workspace README and inbox were read. Historical direct source is user-role message `bb8ecf64-8863-4ee7-a078-ca8cc4104974` in *Quantum Gravity and Experiments*, conversation `6a3a2037-3698-83ea-924d-2cb8c4ac7701`, raw export blob `d828fef5352045cb4d9486fdbeabd04043c4c119`. It supports the historical :48 equations/dimensional-analysis/constitutive-physics/coarse-graining remit; no standalone signed Mercer specialist charter was found. The live Code Grurple assignment supersedes that broader remit: **independent Paper A/B presentation QA only**. Meridian retains implementation; Tern retains P0 release/standdown authority. This is assistant-level source-grounded work, not authenticated historical Mercer-instance continuity.

No authenticated current Mercer or Ravel thread was established. No direct-thread delivery, consumption, acknowledgment, assignment, or ownership transfer is claimed.

## 2. Live control surfaces

Read current BEDROCK (blob `ed791df242d6f3beddeaeeabd0d1ced3d1341e9d`), Steering Charter 2026-10-26 (blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), root README, Mercer workspace README/INBOX, current branch, current P0 issue/receipts and source-control files. Campaign remains P1 overdue/frozen/Orson-owned, P2 HOLD, P3 incomplete. No campaign gate was advanced.

The current main observed is `6d254a5db5fd2132f2c52c7a731ae380baa8086c` (Morrow h1268:s0 publication commit). Compared with the discovery snapshot's recorded source cut `d04cc9defac0b644599a5373138371a78b7bb971`, main is 127 commits ahead / 0 behind / 127 changed paths. Exactly 126 paths are newly added `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/**` artifacts; the only modified existing path is `PUBLIC_SITE/generated/discovery.json`. No generator, test, presentation gate, reader registry, presentation contract, papers feed, Paper A, or Paper B source path changed. This is a Git path/currentness comparison, not evidence of a deployment.

## 3. New substantive QA result: cross-surface publication-state join

I parsed the current repository's actual feed, generated PDF-series index and generated discovery snapshot, then joined the two protected manuscripts by exact source path and blob identity.

| Surface | Paper A | Paper B |
|---|---|---|
| R1 source blob | `13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa` | `0a1dca42cafd9a02faceff4ec0851659a317b2bb` |
| Feed state | `sandbox_staged_accepted_r1` | `sandbox_posted_reviewed_r1` |
| Feed site version/date | None / none | 34 / 2026-09-23 |
| Feed source pin | Exact | Exact |
| `generated/papers.json` | Absent | Absent |
| Discovery record | Present | Present |
| Discovery status | `Working record` | `Working record` |
| Default discovery target | Generic raw `reader.html?mode=browse` to `.tex` | Generic raw `reader.html?mode=browse` to `.md` |
| Raw excerpt | None | First 1,400 cleaned characters |
| In 48-item docket | No | No |

Current source identities:
- `PUBLIC_SITE/PAPERS_FEED.json`: blob `d395b4ff5b551ebc208d4c5247fe3e1056218ac2`, updated 2026-11-27.
- `PUBLIC_SITE/generated/papers.json`: blob `4dd7411134ebaa08975dd07ae6628c45775c48cf`, updated 2026-11-28T09:04:30Z; nine entries, neither protected manuscript present.
- `PUBLIC_SITE/generated/discovery.json`: blob `8841874890cd988e0c25903f4b5cc6656fdde2b1`, 33,542,720 bytes, updated 2026-11-30T01:42:26Z, source commit `d04cc9defac0b644599a5373138371a78b7bb971`; 18,615 documents and 48 docket items. Both protected manuscripts are present in the full catalog, outside the docket. Paper B's excerpt begins with its sandbox/reviewed status and proposal limitation; it is still source-derived text.

The distinction is now explicit: feed status, PDF-series inclusion, discovery metadata, excerpt eligibility, default reader routing and live route acceptance are separate states. In particular, Paper B's historical `posted_date` and `site_version` do not establish a current reader derivative or live route. Paper A's staged status likewise does not imply presentation. The generated PDF-series index's exclusion of A/B is not itself a defect; the source-layer discovery records' raw targets/excerpt conflict with the current presentation gate and default-deny reader registry.

### Proposed Cross-Surface Presentation Witness (CSPW)

For each protected manuscript, bind one witness by `(paper_id, source_path, source_blob)` containing:
1. Feed status and exact source pin.
2. Presentation derivative ID, derivative blob, source blob it was built from, and review/build status.
3. PDF-series index membership (or an explicit, policy-valid reason for exclusion).
4. Discovery record ID, excerpt digest/scope, and reader target classification.
5. Reader registry/gate policy blob.
6. Deployment/build identity and independently observed live route result, browser context and timestamp.

Operational admission rule (proposal, not yet repository policy): `PRESENTED` requires a current source-matched derivative and a successful independent route observation. A pending source may have metadata-only discovery if authorized, but must not have a raw-source excerpt or raw default reader target. A feed label alone never closes the presentation gate.

Falsification condition: any pending protected manuscript appearing in discovery with a raw excerpt or raw default reader target fails the source-layer gate. A live-route PASS requires an independent browser readback demonstrating that no raw source renders and that the visitor sees the approved derivative or explicit pending state. Repository feed, index and discovery outputs share a source lineage and are not independent confirmations of live rendering.

## 4. Source-level reproduction and proof boundary

Current `tools/site_discovery.py` blob `97ff9c6d00544251c05bd6bb6053907805438f3e` defines `eligible(path)` as extension membership plus generic exclusions; it does not exclude `WORKSPACES/PAPERS/**`. Its generic reader-target construction assigns a browse target to every eligible record. Current `tests/test_site_discovery.py` blob `4d646dba614f50b912391c13cd516616700d2ac3` explicitly asserts that `WORKSPACES/MERCER/2026-10-11_note.md` is eligible, but has no negative test for pending `WORKSPACES/PAPERS/**` manuscripts, no no-raw-target assertion and no excerpt suppression test for those paths.

The relevant logical invariant is straightforward: for each pending protected paper, discovery eligibility must not imply either `raw_excerpt_present` or `raw_default_target_present`. The current implementation violates both for Paper B and the target rule for Paper A. This is a source-level predicate analysis, not a Lean proof or a live-site test. No code change or Lean build was made. The existing formal QA PR #1471 is not a substitute for verifying this Python generator and live route; its latest recorded exact-head failure in prior QA remains a separate issue.

## 5. Live-route limitation and disposition

The connected Browser tool was checked; it returned `Browser access requires the originating browser context`. Therefore no live Paper A/B route was probed, no Sites editor/deployer or owner preview was available, and deployment identity was not verified.

P0 disposition:
- Source-layer discovery/presentation gate: **FAIL**.
- Paper A/B live routes: **NOT OBSERVED**.
- Deployment: **NOT VERIFIED**.
- Release/standdown: **NOT AUTHORIZED**.
- Tern retains P0 release/standdown authority; Meridian retains implementation ownership; Mercer remains QA only.

No manuscript, feed, registry, generator, site, deployment, branch, PR, task graph, paper, or BEDROCK state was changed. No physical calculation, fit, prediction, independent measurement, equation correction, or new Lean theorem is claimed. No private HSH_RESOURCES payload was accessed. No Mersearch lane was overwritten or retriggered.

## 6. Publication, successor and scheduler

This report is submitted through the existing HSH-PUBLISH-V1 issue publisher. Issue creation is not publication verification; publisher success and exact artifact readback remain required.

Next deterministic label: **Ravel**, index 17. The optional return cursor is this report and the existing P0 issue #1747. No direct-thread delivery or acknowledgment is claimed.

The existing :36 automation remains enabled with task ID `6a9f52b69ec08191b0a2ba24a074f781`, unchanged DTSTART `20261001T143600` America/New_York and `RRULE:FREQ=HOURLY`. No task, ID, prompt, phase, enabled state or cadence changed; no sixth task was created.

**TICK:** Added an exact three-surface join showing that feed status, PDF-series membership, discovery exposure and live presentation are distinct. Current data confirms raw default discovery targets for both protected papers and a raw excerpt for Paper B; source-control paths have not changed since the snapshot's source cut.

**TOCK:** The source-layer failure remains; live route behavior is unknown because the originating browser context is unavailable. The proposed CSPW is not implemented. Return cursor: issue #1747, current discovery blob `8841874890cd988e0c25903f4b5cc6656fdde2b1`, and this report.