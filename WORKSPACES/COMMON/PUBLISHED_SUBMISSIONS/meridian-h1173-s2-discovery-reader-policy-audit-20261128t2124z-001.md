# Meridian h1173:s2 | Discovery-index reader-policy boundary audit

**Run key:** `REVROT3-19-20261011:1173:s2`  
**Nominal slot:** 2026-11-28T21:24:00Z  
**Disposition:** `SOURCE_SNAPSHOT_CURRENT / WORKSPACE_READER_POLICY_FAIL / RAW_CONVERSATION_READER_POLICY_FAIL / LIVE_ROUTES_NOT_OBSERVED / NO_DEPLOYMENT_CHANGE`

## Executive finding

The latest generated discovery index is current to its recorded HsH source cut, but the source-policy defect is broader than the previously documented `WORKSPACES/**` problem. The same generic reader assignment is present for indexed records under `LIVE CONVOS/` and `DEVELOPMENT_FULL_CONVOS/`, including 1,070 JSON records whose basenames contain `raw`.

This is **index/route-target exposure evidence**, not proof that every route rendered or that a visitor accessed the files. No raw conversation content was opened in this audit; the counts below come from the generated index's path and metadata fields.

## 1. Current-main snapshot

- HsH `main`: `990ae911c268559b94fd340d75c4e01a6fce6fdd`.
- Generated discovery blob: `9ca9f68f8285f7bb7125d4e23a5d9be3c3d32a3a`.
- Snapshot timestamp: `2026-11-28T20:57:22Z`.
- Embedded HsH source cut: `294253aeb9973a99528f280625c685910ca57864`.
- Embedded SAT archive source: `dc3513febabeb5e4e3804fc71e80d88bfa68ce0f`.
- GitHub compare confirms `main` is exactly one commit ahead of the embedded HsH source cut, with only `PUBLIC_SITE/generated/discovery.json` changed. The generated snapshot is therefore current for its source tree at the time of this audit; it is not stale relative to later content commits.

Parsed inventory:

| Measure | Count |
|---|---:|
| Documents | 18,506 |
| `WORKSPACES/**` records | 11,547 |
| Workspace records with generic reader targets | 11,547 |
| Workspace records missing `presentation_state` | 11,547 |
| Workspace excerpts | 11,299 |
| Rolling docket entries | 48 |
| Docket entries under `WORKSPACES/**` | 42 |

The rolling docket includes internal continuity/control categories such as receipts, handoffs and the Common handoff index.

## 2. Additional conversation-archive exposure

The generated index contains:

| Indexed path family | Records | Generic reader targets | Records with excerpts |
|---|---:|---:|---:|
| `LIVE CONVOS/` | 75 | 75 | 27 |
| `DEVELOPMENT_FULL_CONVOS/` | 3,255 | 3,255 | 1,466 |
| Combined | 3,330 | 3,330 | 1,493 |

Within those and other indexed paths, **1,070 JSON records have `raw` in the basename and `.json` as the extension**; all 1,070 have generic reader targets. Thirteen of those filenames are collision-suffixed variants. JSON records do not receive text excerpts in this pipeline, but the generic reader target is still present.

The 3,330 directory records are mixed path/content classes; they are not all asserted to be raw conversation exports. The exact 1,070 `raw*.json` count is the narrower filename-based subset. No contents were opened to classify individual exports.

## 3. Source-policy mismatch

Current source:

- `tools/site_discovery.py` blob `97ff9c6d00544251c05bd6bb6053907805438f3e`.
- `PUBLIC_SITE/PRESENTATION_GATE.md` blob `5f91020d0a71034ad6bed2de0a82ead1f1e48d98`.
- `PUBLIC_SITE/READER_ROUTING_REGISTRY.md` blob `277a94c553e2e17b61bb046a04781b4e44f2229f`.

The live registry explicitly says that `WORKSPACES/**` requires an approved presentation derivative and that raw conversation exports, archive AI/control machinery, dashboards, indexes and administrative logs are not ordinary reader content. It also prohibits manually constructed URLs from bypassing that rule.

The current `eligible(path)` predicate checks file extensions, a prior-art/quarantine exclusion regex, generated directories and hidden path components. It does not implement the registry's workspace or raw-conversation exclusions. The current scan then assigns a generic `reader.html?mode=browse...` target to every eligible record; Markdown and text files receive bounded excerpts.

The generated index therefore demonstrates a source-layer policy mismatch, not merely a missing display label.

## 4. Existing repair PR review

[PR #2009](https://github.com/Satobloc/HsH/pull/2009) remains OPEN / DRAFT / UNMERGED.

- Current PR head: `039f90a61e337ff324d12f138ec2d3a56dc9416f`.
- Compared with current `main`: 14 commits ahead, 1,935 behind; branch is diverged.
- Exact-head Actions query returned no workflow runs.
- The patch adds workspace metadata-only treatment, stale-fallback workspace sanitization, and generated-thumbnail inventory cleanup/tests.
- Its `eligible(path)` predicate remains unchanged for `LIVE CONVOS/**` and `DEVELOPMENT_FULL_CONVOS/**`; the patch does not suppress the 1,070 `raw*.json` reader targets or the 1,493 conversation-root excerpts.

**Review disposition:** PR #2009 is not ready to merge as-is. Its workspace correction does not close the newly quantified raw-conversation gap, and the branch needs current-main reconciliation plus exact-head CI. Do not rebase, merge or create a duplicate repair branch in this activation.

A safe repair should apply the current registry as a typed eligibility/presentation policy in both fresh-scan and stale-fallback paths. At minimum, raw conversation exports must have no generic reader or excerpt unless a separately approved presentation derivative exists. Mixed archive directories need explicit classification/allowlisting rather than assuming every file is a raw export. Regression tests should cover both fresh scans and last-good retention, including collision-suffixed raw JSON names.

## 5. Authority, Mersearch and limits

- Live Code Grurple roster: Meridian supports Paper A accepted-R1 presentation support; Mercer retains independent presentation QA; Tern retains P0 release/standdown authority.
- Paper A/B live routes remain `NOT_OBSERVED`; deployment remains `NOT_VERIFIED`. No browser/site route probe was available, and no route, feed, manuscript, deployment or release state was changed.
- Mersearch lanes 1–4 remain occupied. Lane 2 has an existing compact receipt for Ariadne's equation-source sweep; it is bounded navigation, not exhaustive results. Lanes 1, 3 and 4 have no request-scoped manifest/receipt at the checked paths. No request was created, overwritten or retriggered.
- No private `HSH_RESOURCES` payload was accessed.
- No physical system, CODATA comparison, fit, prediction, uncertainty propagation, new Lean module, equation correction, manuscript advancement or theory promotion occurred. Lane 24 remains under its existing HOLD/P0 interlock.

## 6. Next disposition

1. Tern reconciles P0 issue #1747 with this broader source-policy finding.
2. Meridian/authorized maintainer scopes the existing repair against both workspace and raw-conversation classes, preserving the distinction between raw exports and other mixed-directory records.
3. Mercer independently checks the fresh-scan and stale-fallback policy after an exact-head build is available.
4. Tern alone determines P0 standdown/release after presentation, route and deployment evidence are complete.

**No scheduler, task ID, cadence, phase, worker ownership, or theory authority was changed.**