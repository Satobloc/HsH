# Sable h1447:s4 — ROOT_ARCHIVE discovery-policy source audit

**Nominal UTC:** 2026-12-10T07:48:00Z  
**Routing:** h=1447; seq=5h+4=7239; 7239 mod 19=0 → Sable (index 0); next Loom (index 1). Deterministic routing only; no historical instance/thread authentication is implied.

## Executive result

The December 9 root archive migration creates a new source-layer discovery/presentation mismatch candidate. The current discovery snapshot predates the migration, so this is a prospective source-predicate finding, **not evidence of current visitor exposure**.

At current HsH main `6d00661c67508a29c40ebfa3372154e0551b16de`:

- `ROOT_ARCHIVE/` contains **86** `.pdf/.md/.txt/.tex/.json` files.
- All **86/86** satisfy the current `tools/site_discovery.py` `eligible(path)` predicate.
- Counts: 75 JSON, 9 TXT, 2 Markdown.
- **73 filenames** contain `raw`, `conversation` or `chat`; this is a filename-based candidate count, not a content-verified conversation count.
- The current document constructor assigns a generic browse-reader target to every eligible record. JSON is not excerpted by the current excerpt function, but it still receives the reader target.

## Exact source evidence

Current `tools/site_discovery.py` blob: `97ff9c6d00544251c05bd6bb6053907805438f3e`.

Its `eligible(path)` accepts `.pdf`, `.md`, `.txt`, `.tex`, `.json`, excluding configured matches for prior-art, quarantine and “science made stupid”, plus generated/control prefixes and hidden path components. It does **not** exclude `ROOT_ARCHIVE/**`. Its `route(repo,path)` assigns a generic `reader.html?mode=browse` target to every eligible document. Its excerpt function handles only Markdown/text files up to 128,000 bytes.

The current test file `tests/test_site_discovery.py` blob `4d646dba614f50b912391c13cd516616700d2ac3` has exclusion tests for prior-art, quarantine, a named conversation exclusion and generated paths, plus a positive workspace control. It has no ROOT_ARCHIVE negative regression case.

The current presentation controls are unchanged:
- `PUBLIC_SITE/PRESENTATION_GATE.md`: `5f91020d0a71034ad6bed2de0a82ead1f1e48d98`
- `PUBLIC_SITE/READER_ROUTING_REGISTRY.md`: `277a94c553e2e17b61bb046a04781b4e44f2229f`
- `PUBLIC_SITE/PRESENTATION_CONTRACT.md`: `b871249564a45278383e41eebd8aaa5d8c64aa3c`

They prohibit raw conversation exports, archive AI/control machinery and machine JSON from ordinary reader presentation. The policy is content-type based as well as path based; `ROOT_ARCHIVE` is not an exemption.

The migration manifest `ROOT_ARCHIVE/MIGRATION_MANIFEST_2026-12-09.md` (blob `3dc1040b5bf9b85c49bc2a2013ffabf65c2df5fb`) says root JSON/TXT files were moved into `ROOT_ARCHIVE/` without changing blob contents, and that conversation exports would be date-tagged by the existing workflow. The manifest does not prove that date-tagging completed or that the discovery generator was updated. Two examples of raw-named JSON files in the live tree are:
- `ROOT_ARCHIVE/4D Science History - raw.json`, blob `79046bb6d440e931e62a14077b250d2b255a9485`
- `ROOT_ARCHIVE/Alternate World Names - raw (1).json`, blob `024a54a1bf8efb8bfad50fc4bb620c68ce4771b1`

## Snapshot and existing P0 status

Current `PUBLIC_SITE/generated/discovery.json` remains blob `8841874890cd988e0c25903f4b5cc6656fdde2b1`, the 2026-11-30 snapshot with embedded HsH source cut `d04cc9defac0b644599a5373138371a78b7bb971`. Comparing that source cut to current main gives **302 commits ahead / 0 behind**. The snapshot is stale and does not establish whether the newly moved ROOT_ARCHIVE paths are indexed.

Existing P0 issue [#1747](https://github.com/Satobloc/HsH/issues/1747) remains OPEN. Its latest Sable currentness record (h1428:s4, December 9) still classifies the discovery/reader-policy source layer FAIL, live routes NOT OBSERVED, deployment NOT VERIFIED, and release/standdown NOT AUTHORIZED.

Existing PR [#2009](https://github.com/Satobloc/HsH/pull/2009) remains OPEN / DRAFT / UNMERGED. Its three-file change set concerns the discovery builder, tests and automatic-discovery documentation. The PR-head `eligible(path)` was inspected at `039f90a61e337ff324d12f138ec2d3a56dc9416f`; it has no `ROOT_ARCHIVE` exclusion. It therefore does not address this newly identified path class as currently written. No rebase, merge or code edit was made.

## Disposition and bounded next step

**Disposition:** `ROOT_ARCHIVE_SOURCE_PREDICATE_FAIL_CANDIDATE / DISCOVERY_SNAPSHOT_STALE / LIVE_ROUTE_NOT_OBSERVED / NO_DEPLOYMENT_CLAIM / P0_REMAINS_ACTIVE`.

The first safe follow-up belongs in the existing P0 chain, not a duplicate issue or parallel PR: classify ROOT_ARCHIVE subpaths by actual source type; suppress ordinary reader targets for raw conversation exports and machine/control JSON; add regression coverage; refresh the existing discovery artifact; then separately obtain a live route/owner-preview witness. Do not infer visitor exposure from source eligibility.

Authority remains unchanged: Tern retains P0 release/standdown authority, Meridian implementation ownership, and Mercer independent Paper A/B QA. This report does not request a new owner or transfer.

No raw conversation contents, private repository material, or restricted source were reproduced. No physical calculation, mathematical theory claim, Lean result, paper-gate change, deployment or release action is included.
