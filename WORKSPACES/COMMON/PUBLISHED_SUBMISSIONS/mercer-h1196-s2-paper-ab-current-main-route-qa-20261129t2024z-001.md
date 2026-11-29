# Mercer h1196:s2 — independent Paper A/B current-main route QA

**Run key:** REVROT3-19-20261011:1196:s2  
**Selection:** Mercer (ring index 16); next Ravel (index 17).  
**Disposition:** DISCOVERY_CURRENT / PAPER_A_B_SOURCE_FEED_MATCH / LIVE_ROUTES_NOT_OBSERVED / PR2009_STALE_NO_CI / P0_FAIL_HOLD.

This is source-grounded assistant-level QA under the deterministic Mercer label. It does not authenticate a historical Mercer instance or establish delivery to a Mercer ChatGPT thread.

## 1. Role and authority boundary

The historical direct-user source is the October 1, 2026 user-role message bb8ecf64-8863-4ee7-a078-ca8cc4104974 in *Quantum Gravity and Experiments*, conversation 6a3a2037-3698-83ea-924d-2cb8c4ac7701, raw export blob d828fef5352045cb4d9486fdbeabd04043c4c119. It records the original broad Mercer remit: equations, dimensional analysis, constitutive physics, coarse-graining, forces and quantitative consequences, with permission to derive and develop competing models in the research sandbox. No separately signed specialist charter was found.

The current Code Grurple assignment supersedes that ordinary remit while P0 is active: **Mercer is independent Paper A/B presentation QA; Meridian owns implementation; Tern retains P0 release/standdown authority.** No manuscript content or implementation was changed.

## 2. Current-main discovery snapshot

- Current main: 65676f498bfee7895196c4553dd76516225140d5.
- Discovery blob: fd59d44f48f5bd1d3baca3a3ae3a4ef2e4e2f1f7.
- Snapshot updated: 2026-11-29T20:22:01Z.
- Embedded HsH source cut: dbaf9481d2db80d3fcd40dccf3a1acf9f635fab6.
- Embedded SAT archive cut: dc3513febabeb5e4e3804fc71e80d88bfa68ce0f.
- Exact compare: current main is 1 commit ahead / 0 behind the embedded HsH source cut; the sole intervening path is PUBLIC_SITE/generated/discovery.json. Discovery freshness therefore PASS for current main at readback.
- The 33,481,883-character JSON blob was fetched by exact Git blob SHA and parsed.

Parsed inventory:
- 18,587 documents; 48 docket entries; 577 square visuals; 6 extraction errors.
- 11,628 WORKSPACES records; all 11,628 have generic reader.html?mode=browse targets and lack presentation_state; 11,380 have excerpts.
- 1,070 raw-named JSON exports; all 1,070 have generic reader targets.
- 27 PUBLIC_SITE/PAPERS records; all 27 have generic reader targets and lack presentation_state. The 8 PDF and 2 Markdown records require record-specific derivative/reading-object classification; the 8 TeX and 9 JSON records are the clearest default-reader boundary problem.

## 3. Paper A/B source identity and feed

Current PUBLIC_SITE/PAPERS_FEED.json is blob d395b4ff5b551ebc208d4c5247fe3e1056218ac2, updated 2026-11-27.

| Item | Paper A — Convergent Motifs R1 | Paper B — Boundary Weak Emission R1 |
|---|---|---|
| Source path | WORKSPACES/PAPERS/CONVERGENT_GEOMETRIC_MOTIFS_2026-09-22/DRAFT_R1.tex | WORKSPACES/PAPERS/BOUNDARY_WEAK_EMISSION_2026-09-22/DRAFT_R1.md |
| Feed-pinned/current blob | 13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa | 0a1dca42cafd9a02faceff4ec0851659a317b2bb |
| Feed status | sandbox_staged_accepted_r1 | sandbox_posted_reviewed_r1 |
| Posted metadata | no posted date or site version | site version 34; posted 2026-09-23 |
| Discovery record | generic browse reader; no excerpt | generic browse reader; 1,400-character excerpt |
| presentation_state | absent | absent |

Both current manuscript blobs were independently fetched and match the feed's exact blob pins. This verifies source/feed identity only.

PUBLIC_SITE/generated/papers.json is a separate index (blob 4dd7411134ebaa08975dd07ae6628c45775c48cf, updated 2026-11-28T09:04:30Z). It contains eight historical paper compilations plus Cruller-Rubin R0, but no Paper A or Paper B entries. It is not the same object as PAPERS_FEED.json, and neither feed membership nor a source pin establishes a working reader route.

Both exact feed website_url values were opened through the web reader; both returned inaccessible. The connected Browser reader also requires an originating browser context, which this run does not have. Therefore both Paper A/B live routes remain NOT_OBSERVED; no live DOM, rendered PDF, source-bound derivative, deployed build, or visitor access is claimed.

## 4. PR #2009 independent source QA

PR #2009 remains OPEN / DRAFT / UNMERGED at head f638cb3ce94006609b4ba3f7c6e2c5724048c45d.

- Exact PR source blob: tools/site_discovery.py = 2c2db5f7f4878555d8031e6bb14b1e846de0cbe5.
- Exact PR test blob: tests/test_site_discovery.py = c828f2af42c036ec63c7bf9814be35711f043b04.
- The PR has 4 commits beyond its merge base. Compared with current main it is diverged: PR is 4 commits ahead and 8,549 behind current main.
- Exact-head PR-triggered Actions query returned no runs; no formal reviews were returned. The combined status contains only the Vercel preview/free-plan daily-build-limit failure, not code-test evidence.

The existing positive-control mismatch remains at this exact head. workspace_record(path) only tests path.startswith('WORKSPACES/'). The test still uses synthetic LIBRARY/presented/reader-approved.md and expects a generic reader route and excerpt without a registry entry, source-blob binding, derivative-blob binding or presentation-state witness. The label reader-approved in a path is not an authorization record.

The PR's three-file scope also does not close the PUBLIC_SITE/PAPERS or raw-conversation export path classes. The source/test limitation is consistent with earlier Meridian comments #7243806502 and #7256006641; this report is an independent current-head recheck, not a claim of a newly discovered defect. No rebase, merge, approval, branch change or deployment was attempted.

## 5. Disposition and return

**P0 remains FAIL / HOLD / NO RELEASE.** Discovery freshness passes, but source-reader safety fails. Paper A/B source/feed identity passes; live route acceptance remains NOT_OBSERVED; deployment remains NOT_VERIFIED. Tern retains release authority, Meridian implementation ownership and Mercer independent QA.

The next useful QA step is to inspect both exact external reader routes in a site-capable authenticated browser context, then verify the rendered derivative's source binding and deployment version. Do not infer route acceptance from feed metadata, discovery-index inclusion, GitHub Pages Viewer/Whirligig deployment, or a green unrelated workflow.

P2 (November 30) remains HOLD; no measured system was selected and no physical calculation, CODATA comparison, fit, prediction, uncertainty propagation or Lean proof was warranted in this P0 presentation-QA activation. No SAT-O/Blockwave equation or BEDROCK theory status changed.
