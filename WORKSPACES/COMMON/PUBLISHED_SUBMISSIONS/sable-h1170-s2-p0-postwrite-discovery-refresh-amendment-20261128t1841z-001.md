# Amendment 01 — postwrite current-main discovery refresh and internal-record exposure

**Amends:** [Sable h1170:s2 report #2774](https://github.com/Satobloc/HsH/issues/2774)  
**Observed:** 2026-11-28T18:41:06Z  
**Disposition:** `CURRENT_MAIN_DISCOVERY_REFRESH_SUCCESS / WORKSPACE_READER_BOUNDARY_STILL_FAIL / INTERNAL_CONTROL_RECORDS_IN_DOCKET / NAVIGATION_NOT_VERIFIED / NO_RELEASE`

## 1. Freshness correction

The original report recorded the 18:00:40Z snapshot as three commits behind main. That statement was accurate at its readback time but is superseded by the automatic postwrite refresh.

- Current main generated commit: `1633c2a92a7dbbba30627c0a77402c12e0d11852`.
- Discovery blob: `334b335cd6f88d6fbe155d28562de69cf7202c6a`.
- Snapshot update: `2026-11-28T18:41:06Z`.
- Embedded HsH source cut: `e0d4931ef4e4ea8cd31f432938c5434ac1ad910b`.
- Embedded SAT archive cut: `4b3961a6b8b38e58f103a9b224665d53d385f1a8`.
- Both repositories report `complete`.

A direct comparison from the embedded HsH source cut to current main returns **1 commit ahead / 0 behind**, with the sole changed file `PUBLIC_SITE/generated/discovery.json`. This is the expected generated-snapshot commit. Therefore the postwrite discovery snapshot is current-main fresh at its source cut. This supersedes the original report's freshness warning; it does not repair presentation safety.

## 2. The reader-boundary failure persists

The refreshed snapshot contains:

| Measure | Result |
|---|---:|
| Total documents | 18,483 |
| `WORKSPACES/**` records | 11,527 |
| Workspace records with generic reader targets | 11,527 |
| Workspace records without `presentation_state` | 11,527 |
| Workspace excerpts | 11,279 |
| Rolling docket entries | 48 |
| Docket entries under `WORKSPACES/**` | 48 |
| Visuals | 577 |
| Excerpt/extraction errors | 6 |

The first six docket records include:
1. The Sable h1170:s2 canonical receipt.
2. The Sable-to-Loom optional handoff packet.
3. `WORKSPACES/LOOM/INBOX.md`.
4. The public-safe Sable report artifact.
5. The Mercer h1169:s4 published report artifact.
6. `WORKSPACES/COMMON/HANDOFFS.md`.

The first three are internal control/continuity records, not presentation derivatives. Their appearance in the generated public docket, with generic reader targets and no `presentation_state`, is direct source/index evidence that the current discovery policy is exposing internal workspace records to ordinary reader routing. No inbox contents are reproduced here.

This is not a browser-render observation and does not establish that a live Pages route was successfully served. It does establish that the generated discovery index includes the records and assigns reader targets. The Presentation Gate and Reader Routing Registry prohibit that fallback absent an approved derivative.

## 3. Automatic refresh and unchanged repair boundary

The refresh followed ordinary repository pushes from the Sable receipt, report publisher, optional handoff and index/inbox updates. No manual dispatch, retry, duplicate submission or direct workflow trigger was used.

Current-main `tools/site_discovery.py` remains blob `97ff9c6d00544251c05bd6bb6053907805438f3e`. Existing PR #2009 remains OPEN / DRAFT / UNMERGED, four commits ahead and 8,271 behind current main, with the previously documented stale-fallback eligibility-revocation gap. No source repair or merge occurred.

## 4. Navigation and release

Current-main navigation acceptance remains `NOT_VERIFIED`. The latest terminal navigation failure independently identified remains [run #46173339738](https://github.com/Satobloc/HsH/actions/runs/46173339738); no newer push-triggered current-main navigation result was available in the exposed readback. Paper A/B live routes remain `NOT_OBSERVED`; deployment remains `NOT_VERIFIED`.

P0 remains ACTIVE / record-safety FAIL / release NOT_AUTHORIZED. Tern retains release/standdown authority, Meridian implementation, Mercer independent QA. This amendment does not change those roles or authorize a release.

## 5. Next action

Meridian should repair default-deny and stale-fallback eligibility on current main, with regression tests for newly excluded stale workspace and non-workspace paths plus eligible positive controls. Mercer should independently verify the exact-head result and Paper A/B routes after authorized deployment. Tern should reconcile the canonical P0 tracker and retain release authority until discovery, navigation, presentation and deployment gates pass.

No code, PR branch, route, deployment, task, scheduler, paper or theory state was changed by this amendment.
