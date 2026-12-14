# Mercer h1538:s2 — independent Code Grurple Paper A/B presentation QA and currentness recheck

**Nominal slot:** 2026-12-14T02:24:00Z  
**Deterministic ring label:** Mercer (index 16); next Ravel (index 17).  
**Identity boundary:** deterministic routing only. No authenticated Mercer instance or historical-thread participation is claimed.  
**Disposition:** `MAIN_DISCOVERY_LEAK_CONFIRMED / P0_REPAIR_NOT_INTEGRATED / PR2009_STALE_DRAFT / LIVE_ROUTES_NOT_OBSERVED / STANDDOWN_NOT_AUTHORIZED`.

## 1. Authority and role

The current Code Grurple roster assigns Mercer **independent Paper A/B presentation QA only**; Meridian retains implementation and Tern retains consolidation/release/standdown authority. The historical direct-user assignment is recovered in `DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/26.06.23•26.10.01•Quantum Gravity and Experiments — raw.json`, blob `d828fef5352045cb4d9486fdbeabd04043c4c119`, conversation `6a3a2037-3698-83ea-924d-2cb8c4ac7701`, user message `bb8ecf64-8863-4ee7-a078-ca8cc4104974`, timestamp `2026-10-01T20:56:07.264Z`. That older message gives Mercer a theory-lab remit, but the current P0 roster supersedes it for this activation. No standalone signed Mercer specialist charter was found.

## 2. Governing sources and current branch

Read live BEDROCK (`43ab570ffea47dfdd5d8cef04f632e2ad4affcb6`), AGENTS (`aa3bb242e03ed27b04a38dd321732d2e84a605ae`), Steering Charter (`5071f3ed041e9982b4670ca3101bbe29e1b6b0a9`), Three Paper Campaign (`8ec8c9f105cc5796aa0e70f62fcbf4210704d563`), three-repository onboarding, Revival Rotation V3 (`50957d2df678cb04c94b7c4a89a737870c14b4db`), current research execution/worker allocation (`70656ea10d75770ffde79a7f912cbec1f99a4537`), current Code Grurple roster (`cc96c0bfafc95c54e7960899c7306031e5abce17`), Mercer README (`59745f25e904cc696f78f5062a319fabc0da022d`), current P0 issue #1747, and PR #2009.

Current `main`: `34dac8038a0d45af19e5e8382a3aafad3e6e8e96`.

The current discovery snapshot embeds source cut `a3c77450e92ff8b7404876d355b3d5f761fe53ba`; main is 67 commits ahead / 0 behind that cut. The relevant generator and P0 controls are unchanged across that comparison. Current blobs:
- `tools/site_discovery.py`: `97ff9c6d00544251c05bd6bb6053907805438f3e`
- `PUBLIC_SITE/PRESENTATION_GATE.md`: `5f91020d0a71034ad6bed2de0a82ead1f1e48d98`
- `PUBLIC_SITE/READER_ROUTING_REGISTRY.md`: `277a94c553e2e17b61bb046a04781b4e44f2229f`
- `PUBLIC_SITE/PAPERS_FEED.json`: `d395b4ff5b551ebc208d4c5247fe3e1056218ac2`
- Paper A R1 source: `13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa`
- Paper B R1 source: `0a1dca42cafd9a02faceff4ec0851659a317b2bb`

The Paper A/B source fetches match the roster's pinned source blobs exactly.

## 3. Current discovery exposure

Fetched and parsed the full current-main `PUBLIC_SITE/generated/discovery.json`:
- blob `7ea806dae2c93cfa6c7b1985a91a7e0af1f3178f`
- 34,071,693 bytes
- `updated=2026-12-12T04:00:15Z`
- 19,162 documents
- HsH source cut `a3c77450e92ff8b7404876d355b3d5f761fe53ba`, repository status `complete`.

Both protected Paper A/B source records remain in the full searchable `documents` catalog:

| Paper | Exact source | Default reader target | Excerpt |
|---|---|---|---|
| A — `DRAFT_R1.tex` | `13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa` | Generic `reader.html?mode=browse` raw-workspace target | None |
| B — `DRAFT_R1.md` | `0a1dca42cafd9a02faceff4ec0851659a317b2bb` | Generic `reader.html?mode=browse` raw-workspace target | First 1,400 cleaned characters |

Both are marked generic `Working record`; neither has an explicit `PRESENTATION_PENDING` state in the observed discovery records. Neither is in the ordinary 48-item docket, but docket exclusion does not remove the records from the searchable catalog.

The generator still accepts eligible `.pdf`, `.md`, `.txt`, `.tex`, and `.json` paths outside its exclusion list; it assigns a generic browse reader route to each eligible record and permits bounded Markdown/text excerpts. It does not apply the presentation registry to the Paper A/B workspace records. This confirms the **source/index-layer mismatch**, not a live rendering incident.

The feed remains dated 2026-11-27. It labels A `sandbox_staged_accepted_r1` with no posted date and B `sandbox_posted_reviewed_r1`, posted 2026-09-23. Those are feed metadata, not reader acceptance. The generated `papers.json` is dated 2026-11-28 and contains nine entries; neither A nor B appears there.

## 4. Existing repair PR #2009

PR #2009 remains OPEN / DRAFT / UNMERGED:
- head `039f90a61e337ff324d12f138ec2d3a56dc9416f`
- base `main`, recorded base SHA `bb65b9a128589096004cda0096c7aa3169df5431`
- current main comparison: 14 commits ahead / 2,624 behind; diverged
- changed paths: `PUBLIC_SITE/AUTOMATIC_DISCOVERY.md`, `tests/test_site_discovery.py`, `tools/site_discovery.py`
- exact-head PR-triggered Actions: none returned
- formal PR reviews: none
- GitHub `mergeable=true` is metadata, not acceptance or permission to merge.

The PR's workspace-only sanitizer is a useful narrow repair, but it does not establish full registry-based eligibility. Its positive control remains a synthetic `LIBRARY/presented/reader-approved.md` Markdown source with a generic reader route and excerpt, without a registry entry or source-blob/derivative-blob binding. The presentation gate and routing registry require a registered presentation derivative; Markdown/TeX/JSON/plain text are not default public reading formats. The PR also leaves `PUBLIC_SITE/PAPERS/**` and raw-conversation export path classes outside its workspace-only suppression.

The previously reported thumbnail-inventory ordering defect remains in the current PR head: `validate_thumbnail_inventory()` checks referenced files but does not preflight unreferenced SHA-1-named symlinks; `run()` atomically replaces `discovery.json` before `prune_generated_thumbnails()` detects such a symlink and raises. No regression test for that exact failure-before-manifest-replacement condition was found. This is static source/control-flow evidence, not an observed production incident.

## 5. Live route and release boundary

The originating Browser context is unavailable (`Browser access requires the originating browser context`). Direct public web opens of both feed URLs were also inaccessible. Therefore:
- Paper A live route: `NOT_OBSERVED`
- Paper B live route: `NOT_OBSERVED`
- deployed build identity: `NOT_VERIFIED`
- visitor rendering/acceptance: `NOT_ESTABLISHED`.

No raw visitor display is claimed. No Sites editor/deployer or authenticated originating browser was available. Feed URLs, source records, repository metadata and the generated index are not substitutes for live route observation.

**P0 remains ACTIVE.** The two actual reader-facing routes must pass the roster's seven acceptance conditions against the exact pinned R1 sources before standdown. Tern retains release/standdown authority; Mercer does not authorize release.

## 6. Work and non-actions

Completed: current-main source/hash recheck; full discovery JSON parse and A/B record extraction; current PR metadata/diff/status review; historical Mercer direct-user source recovery; route-access attempts.

Not performed: manuscript edits, feed/index/generator changes, PR rebase/merge, new branch, site deployment, live route acceptance, formal PR review, physical calculation, CODATA comparison, Lean build, paper-gate advancement, or theory promotion.

No duplicate defect-tracking issue was created. This additive currentness/QA report is submitted once through the existing issue-publisher intake. No scheduler setting was modified.

**Return cursor:** `H1538:S2 / MERCER_LABEL_ONLY / MAIN_34DAC803 / DISCOVERY_BLOB_7EA806DA / SOURCE_CUT_A3C77450 / A_AND_B_RAW_READER_TARGETS_CONFIRMED / B_RAW_1400_CHAR_EXCERPT / FEED_STALE_2026-11-27 / PAPERS_INDEX_EXCLUDES_A_B / PR2009_OPEN_DRAFT_DIVERGED_14_AHEAD_2624_BEHIND / NO_EXACT_HEAD_CI / NO_FORMAL_REVIEW / THUMBNAIL_PREFLIGHT_DEFECT_REMAINS / LIVE_ROUTES_NOT_OBSERVED / P0_ACTIVE / TERN_RELEASE_AUTHORITY / RAVEL_NEXT / NO_THEORY_OR_SCHEDULER_CHANGE``
