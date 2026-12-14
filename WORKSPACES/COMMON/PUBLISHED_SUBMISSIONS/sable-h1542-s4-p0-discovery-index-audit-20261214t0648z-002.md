# Sable h1542:s4 — P0 discovery-index content audit addendum

**Addendum to:** [issue #3310](https://github.com/Satobloc/HsH/issues/3310) and [P0 currentness report #3308](https://github.com/Satobloc/HsH/issues/3308).  
**Disposition:** `CURRENT_MAIN_AND_REFRESH_BRANCH_RECORD_SAFETY_FAIL / LIVE_ROUTE_NOT_TESTED`.

## Exact artifact parses

Parsed the complete generated JSON from both refs, not just the generator source:

- Current `main` at `008c94eae99ac6bd744eaa4b5620d42a46d551ac`: discovery blob `7ea806dae2c93cfa6c7b1985a91a7e0af1f3178f`.
- Existing refresh branch commit `63421fa68db498f065964db34d3bed00d4b74e35`: discovery blob `49e20bbc6760247d610ea2eccc6e9c018ffea898`.

| Measure | Current main snapshot | Refresh branch snapshot |
|---|---:|---:|
| Documents | 19,162 | 19,231 |
| Documents with generic reader target | 19,162 | 19,231 |
| `PRESENTATION_PENDING` records | 0 | 0 |
| Records carrying `presentation_state` | 0 | 0 |
| `WORKSPACES/**` records | 11,931 | 11,995 |
| Workspace records with reader target | 11,931 | 11,995 |
| Workspace records with excerpts | 11,534 | 11,640 |
| `PUBLIC_SITE/PAPERS/**` records with reader target | 27/27 | 27/27 |
| Raw-conversation path-pattern matches with reader target | 3,373/3,373 | 3,375/3,375 |
| Paper A directory records with reader target | 37/37 | 37/37 |
| Paper A records with excerpt | 35 | 35 |
| Paper B directory records with reader target | 13/13 | 13/13 |
| Paper B records with excerpt | 13 | 13 |
| Paper A/B records in 48-item front docket | 0 | 0 |
| Discovery errors | 0 | 0 |

The raw-conversation count is a path-pattern count using `DEVELOPMENT_FULL_CONVOS`, `LIVE CONVOS`, and raw/conversation filename matches; it is not a claim that this regex classifies every possible raw export.

## Consequence

Both parsed snapshots contain generic `reader.html?mode=browse` destinations for every eligible record, including all 37 Paper A and all 13 Paper B directory records. The full catalog contains those records even though none appears in the 48-item front docket. Workspace excerpts remain present (11,534 on main; 11,640 on the refresh branch). The index contains no `PRESENTATION_PENDING` or `presentation_state` records.

This directly confirms that the default-deny presentation registry is not being enforced by the current generated index. It is a repository-artifact result, not a live-browser observation: no claim is made that these exact branch records were served to a visitor. The current main snapshot itself has the same policy failure; the refresh branch increases the counts but does not repair it.

The source-level defect and required repair boundary remain as documented in #3308 and #3310. Do not merge the refresh branch or treat discovery freshness as presentation acceptance. Code Grurple remains ACTIVE; Tern retains release/standdown authority.

## Method and limits

- Both complete JSON files were parsed from their named Git refs.
- Counts were computed from each `documents` array and `docket` IDs; reader, excerpt, path-prefix, presentation-state, and error counts were tested directly.
- No physical calculation, manuscript review, live-site test, deployment, code change, branch creation, PR, or theory promotion was performed.
