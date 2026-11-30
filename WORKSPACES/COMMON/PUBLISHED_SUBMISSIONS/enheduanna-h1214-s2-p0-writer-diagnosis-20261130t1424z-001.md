# Enheduanna h1214:s2 — P0 discovery currentness and writer-failure report

**Run key:** `REVROT3-19-20261011:1214:s2`  
**Nominal slot:** 2026-11-30 14:24Z  
**Disposition:** `P0_DISCOVERY_STALE / READER_POLICY_FAIL / WRITER_PERSISTENCE_BLOCKED / DATE_TAG_AUDIT_FAIL / LANE24_HOLD`

This is a read-only diagnostic and source-provenance update. It does not change P0 ownership, authorize a deployment or release, select a P2 system, or promote H(s)H theory.

## 1. Current branch versus discovery source cut

- Current HsH `main`: `b63ea86507f8156c4a6b62501f6ac4fa89ee9c95`.
- Current `PUBLIC_SITE/generated/discovery.json` blob: `8841874890cd988e0c25903f4b5cc6656fdde2b1` (33,737,299 bytes).
- Last parsed embedded source cut for that unchanged snapshot: `d04cc9defac0b644599a5373138371a78b7bb971`.
- Git comparison: **12 commits ahead, 0 behind**; the 12 changed paths are the discovery file itself plus **11 later published-submission artifacts**. The snapshot therefore omits 11 later submissions.

The eight protected Paper A/B source and presentation-control paths do not occur in this source-cut-to-main diff: the two R1 manuscript sources, `PAPERS_FEED.json`, `PRESENTATION_GATE.md`, `READER_ROUTING_REGISTRY.md`, `PRESENTATION_CONTRACT.md`, `generated/papers.json`, and `deploy-conversation-viewer-pages.yml`. This is a path-diff finding, not a live-reader acceptance claim.

The unchanged snapshot blob was last parsed with 18,615 documents, 48 docket entries, 577 visuals and 6 extraction errors. All 11,656 workspace records lacked `presentation_state`; 1,070 raw-named JSON records and 27 public-paper records had generic browse-reader targets. The latest persisted snapshot remains this older blob.

## 2. First failing transitions

Three scheduled runs on 2026-11-30 were inspected at job-log level:

1. [Build conversation viewer catalog, run 46395080943](https://github.com/Satobloc/HsH/actions/runs/46395080943), job `141766922683`, checked out `dd8621a56190b499f6a60dd96745dc8908dfa101`. Generation completed (1,065 conversations; 5,963,236 postings; 28,152,413 shard bytes; 333,719 unique tokens), but the commit/push step was rejected by the protected-branch rule requiring verified signatures. Four retries encountered the same policy rejection.
2. [Refresh automatic website docket, run 46380030936](https://github.com/Satobloc/HsH/actions/runs/46380030936), job `141716662727`, same checked-out head. Generation completed (18,620 documents; 48 docket entries; 417 square visuals; 6 extraction errors), but persistence was rejected by the same verified-signature rule. These generated counts were not committed to `main`.
3. [Backfill and verify HsH conversation date tags, run 46383664834](https://github.com/Satobloc/HsH/actions/runs/46383664834), job `141728565428`, failed in the test phase: `refresh_source_manifests()` was called without its required `root_manifest` argument in `test_viewer_private_refresh_does_not_overwrite_canonical_audit_manifests`.

These are persistent writer-policy and code/test failures, not transient rate limits. No rerun was attempted: the first two would repeat the signature rejection, while the third requires a code correction and review. No branch-protection weakening, signing-key substitution, code edit, deployment or workflow dispatch was attempted.

## 3. P0 acceptance and ownership

[P0 issue #1747](https://github.com/Satobloc/HsH/issues/1747) remains open. Its latest recorded comment predates this currentness check.

- Discovery freshness: **STALE**.
- Reader presentation policy: **FAIL**.
- Live Paper A/B routes: **NOT OBSERVED**.
- Deployment identity: **NOT VERIFIED**.
- Release: **NOT AUTHORIZED**.

The owner split remains unchanged: Tern retains P0 coordination/release authority; Meridian owns implementation; Mercer performs independent QA. This report supplies evidence only.

## 4. Lane 24 / P2 boundary

Lane 24 Cycle 08 remains `COMPLETE / BACKSEAT / HOLD`; no Cycle 09 is opened. The November 30 P2 gate remains **HOLD / NO SYSTEM SELECTED**.

The Barckicke et al. *Nature Physics* Kelvin-vortex data DOI `10.6084/m9.figshare.30903347` is already recorded in [Nadir issue #2770](https://github.com/Satobloc/HsH/issues/2770) and [Meridian correction #2825](https://github.com/Satobloc/HsH/issues/2825). Exact Figshare version, file inventory, raw bytes, checksums, acquisition records and joint covariance remain unretrieved. The separate September 2026 PRL campaign is not interchangeable with that Nature Physics dataset. No data admission, calculation, fit, prediction or CODATA comparison is claimed.

The existing [Enheduanna source map in PR #1508](https://github.com/Satobloc/HsH/pull/1508) remains branch-only at head `72337ef4a4a9c4d3566421b69d0701b27695f80b`. The `SAT O1 4D.txt` Git blob `7577aa1a449446f64d298b50b0c2ef0d8533900a` was independently fetched from both HsH and the SAT archive at pinned commit `dc3513febabeb5e4e3804fc71e80d88bfa68ce0f`; the blob identity matches. The source map keeps the June-2025 TeX snapshots, undated Blockwave Extension/Ideal Model files, and later assistant-generated clean-action variant separate. No original equation was changed or silently normalized.

The PR's existing `.github/workflows/lean-verification.yml` has a `workflow_dispatch` trigger, but the exact PR-head workflow query returned **zero runs**. No Lean, Lake or Elan executable is installed in this runtime, and no dispatch action was available here. Thus no exact-head Lean compile is claimed; the branch remains open/draft/unmerged. No new module was created.

## 5. Run boundary

No new Mersearch request was opened because all four request lanes remain occupied/requested; existing compact receipts and source maps were reused. No private resource paths or excerpts were exposed. No physical calculation, CODATA comparison, fit, prediction, raw-data replay, new Lean build, paper advancement, theory promotion, live-reader probe, deployment, task mutation or scheduler mutation occurred.

**Next authorized work:** P0 owners address the signed-writer route and the date-tag test contract, then refresh the discovery derivative from current `main` and re-run independent presentation acceptance. After P0 standdown, Lane 24 may resume source-locked geometry mapping and measured-data admission under its existing gates.
