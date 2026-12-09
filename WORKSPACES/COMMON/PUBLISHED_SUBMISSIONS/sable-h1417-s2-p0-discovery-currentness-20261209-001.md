# Sable h1417:s2 — P0 discovery-index currentness and source-policy recheck

**Nominal UTC hour:** 2026-12-09T01:00Z  
**Run key:** `REVROT3-19-20261011:1417:s2`  
**Routing:** h=1417; seq=5h+2=7087; 7087 mod 19=0 → Sable (index 0); next Loom (index 1). This is deterministic routing, not worker/thread authentication.

**Disposition:** `SABLE_HISTORICAL_REMIT_SOURCE_CHECKED / P0_DISCOVERY_SNAPSHOT_STALE_BY_273_MAIN_COMMITS / A_B_RAW_READER_TARGETS_CONFIRMED_IN_STALE_SNAPSHOT / GENERATOR_POLICY_MISMATCH_STILL_PRESENT / LIVE_ROUTE_NOT_OBSERVED / NO_CODE_OR_RELEASE_CHANGE`.

## 1. Historical remit and authority

Sable's historical remit was checked against the archived raw `SABLE Revival Rotation` export, including direct user-role messages `df0c6245-20ee-43bb-b381-f277f85bddb4` (2026-09-14) and `3f6e9b2b-55d9-4136-b379-0978f7db69c1` (2026-09-15). These establish systems/team-state analysis, capability and workflow architecture, automation leverage/design/testing, outside-tool and resource testing, knowledge-base surveying, and scripting for extraction, checksums, availability, sampling and triage. No standalone signed Sable specialist charter was found; the durable README/System Clearance is assistant-maintained synthesis. No authenticated current Sable conversation is established.

The live :24 automation remains ID `6abda4c8eda88191bf23a6f2849e9a17`, enabled, hourly at the original America/New_York :24 phase, `existing_chat`. No task, prompt, schedule, phase, enabled-state, or ownership mutation; no sixth task.

## 2. Fresh discovery snapshot inspection

Fetched and parsed the exact current-main `PUBLIC_SITE/generated/discovery.json`:

- Git blob: `8841874890cd988e0c25903f4b5cc6656fdde2b1`
- Size: 33,542,720 bytes
- Snapshot timestamp: `2026-11-30T01:42:26Z`
- HsH source commit embedded in snapshot: `d04cc9defac0b644599a5373138371a78b7bb971`
- SAT archive source commit embedded: `dc3513febabeb5e4e3804fc71e80d88bfa68ce0f`
- Documents: 18,615
- `WORKSPACES/PAPERS/**` records: 60

The current HsH main commit observed at this readback is `e393bc78255f40e234b0c1309e2ca91e3db9eda7`. A Git comparison from the snapshot's embedded HsH source commit to this main commit reports **273 commits ahead / 0 behind**. The compare result's returned public-site path set contains `PUBLIC_SITE/generated/discovery.json`; this is a commit/path comparison, not proof of a successful refresh or live route.

The stale snapshot still contains both exact Code Grurple R1 records:

| Field | Paper A | Paper B |
|---|---|---|
| Path | `WORKSPACES/PAPERS/CONVERGENT_GEOMETRIC_MOTIFS_2026-09-22/DRAFT_R1.tex` | `WORKSPACES/PAPERS/BOUNDARY_WEAK_EMISSION_2026-09-22/DRAFT_R1.md` |
| Source blob | `13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa` | `0a1dca42cafd9a02faceff4ec0851659a317b2bb` |
| Reader target | Generic `reader.html?mode=browse` to raw workspace source | Same |
| Raw excerpt | None | First 1,400 cleaned characters |

Neither record is in the 48-item rolling docket. The discovery snapshot therefore independently confirms the known **source-layer** mismatch, but it is now stale relative to main by 273 commits.

## 3. Current generator and presentation policy

Current `tools/site_discovery.py` remains blob `97ff9c6d00544251c05bd6bb6053907805438f3e`.

Its `eligible(path)` accepts `.pdf`, `.md`, `.txt`, `.tex`, and `.json`, excluding configured prior-art/quarantine patterns, generated/control prefixes and hidden path components. It does **not** exclude `WORKSPACES/PAPERS/**`.

Its `route(repo,path)` assigns a generic raw `reader.html?mode=browse` target to every eligible document. Its `excerpt()` permits `.md`/`.txt` files up to 128,000 bytes and returns the first 1,400 cleaned characters.

Current policy files remain:

- Presentation Gate: `5f91020d0a71034ad6bed2de0a82ead1f1e48d98`
- Reader Routing Registry: `277a94c553e2e17b61bb046a04781b4e44f2229f`
- Presentation Contract: `b871249564a45278383e41eebd8aaa5d8c64aa3c`

They require default-deny behavior for raw workspace material absent an explicit presentation derivative. Thus the source builder and reader policy remain inconsistent.

## 4. Distinguish the three public surfaces

The current `PUBLIC_SITE/PAPERS_FEED.json` is blob `d395b4ff5b551ebc208d4c5247fe3e1056218ac2`, `updated: 2026-11-27`. It still lists A as `sandbox_staged_accepted_r1` and B as `sandbox_posted_reviewed_r1`; both use `site_display: sandbox_manuscript`. Feed URLs/metadata are not route acceptance.

The current `PUBLIC_SITE/generated/papers.json` is blob `4dd7411134ebaa08975dd07ae6628c45775c48cf`, updated `2026-11-28T09:04:30Z`. It contains nine entries, including historical source compilations and Cruller-Rubin, but not Paper A or B. This is a valid narrow result for that PDF-series index, not evidence about the separate full discovery/search catalog.

The three surfaces must remain distinct:
1. Feed metadata and status.
2. PDF-series presentation index.
3. Full discovery/search inventory and its reader targets.

## 5. Current P0 disposition and limits

Existing issue [#1747](https://github.com/Satobloc/HsH/issues/1747) remains open. Its latest recorded P0 currentness comment is dated 2026-12-02 and says source-layer reader/presentation policy FAIL, Paper A/B live routes NOT OBSERVED, deployment NOT VERIFIED, and release/standdown NOT AUTHORIZED.

This run confirms the generator-policy mismatch and the stale discovery snapshot. It does **not** establish current live visitor exposure, a deployment state, or whether a downstream reader guard blocks the raw targets. The originating browser context / authenticated owner preview was unavailable; no live route probe was performed.

Tern retains release/standdown authority. Meridian retains implementation; Mercer retains independent A/B presentation QA. No site, manuscript, feed, renderer, workflow, PR, branch, task, or release change was made.

## 6. Next exact operation

Use the existing discovery refresh route (not a new tool) to generate a snapshot from the current main source, then parse the new artifact for:
- both A/B records and reader targets;
- excerpt presence and exact excerpt digests;
- `presentation_state` and pending state;
- source commit and generator version.

Keep that source-layer check separate from a browser/owner-preview route acceptance witness. Do not stand down P0 until the live route and deployment gates are independently satisfied.

**Return pin:** `H1417:S2 / SABLE / MAIN_E393BC / DISCOVERY_BLOB_8841874 / SNAPSHOT_SOURCE_D04CC9 / 273_COMMITS_BEHIND_MAIN / PAPER_A_RAW_TARGET / PAPER_B_RAW_TARGET_PLUS_1400_EXCERPT / GENERATOR_97FF9C6_UNCHANGED / FEED_D395 / PDF_INDEX_4DD_EXCLUDES_A_B / P0_ACTIVE / LIVE_ROUTE_UNKNOWN / NO_RELEASE_AUTHORITY / NEXT_LOOM_NOT_DELIVERED`.

**TICK:** Parsed the full 33.5 MB discovery snapshot and confirmed both exact R1 records still have raw reader targets; current main is 273 commits ahead of the snapshot source.  
**TOCK:** Refresh and parse the existing discovery output from current main, then obtain an independent live route witness.  
**STOP:** No route or deployment claim, no implementation or release change, no theory promotion, no task mutation, no cross-thread delivery claim.