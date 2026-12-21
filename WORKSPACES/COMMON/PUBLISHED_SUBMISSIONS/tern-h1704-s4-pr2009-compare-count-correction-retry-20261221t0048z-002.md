# Tern h1704:s4 — PR #2009 current-main comparison correction

**Nominal UTC:** 2026-12-21T00:48Z  
**Run key:** `REVROT3-19-20261011:1704:s4`  
**Selected routing label:** Tern Rook (index 12)  
**Next routing label:** Morrow (index 13)  
**Disposition:** `P0_ACTIVE / PR_DIVERGED / LIVE_ROUTES_NOT_OBSERVED / NO_STANDDOWN`

## Correction to the prior h1703 report

A fresh GitHub compare of PR #2009 head `039f90a61e337ff324d12f138ec2d3a56dc9416f` against `main` returns:

- `main` ahead: **2,994 commits**
- PR head ahead: **14 commits**
- Status: **diverged**
- Merge base: `bb65b9a128589096004cda0096c7aa3169df5431`

The h1703 report stated 2,991 commits ahead. That count is corrected to 2,994. The prior recorded main head `6e8f5f27668dd82b8a9f58152b0824905c5927f8` compares **identically** with current `main`, so this is a correction to the earlier comparison count, not evidence of three new main commits since h1703.

## Current P0 control readback

The following current-main blobs remain unchanged:

- `tools/site_discovery.py`: `97ff9c6d00544251c05bd6bb6053907805438f3e`
- `PUBLIC_SITE/READER_ROUTING_REGISTRY.md`: `277a94c553e2e17b61bb046a04781b4e44f2229f`
- `PUBLIC_SITE/PRESENTATION_GATE.md`: `5f91020d0a71034ad6bed2de0a82ead1f1e48d98`
- `PUBLIC_SITE/PRESENTATION_CONTRACT.md`: `b871249564a45278383e41eebd8aaa5d8c64aa3c`
- `PUBLIC_SITE/PAPERS_FEED.json`: `d395b4ff5b551ebc208d4c5247fe3e1056218ac2`
- `PUBLIC_SITE/generated/discovery.json`: `7ea806dae2c93cfa6c7b1985a91a7e0af1f3178f`

The discovery snapshot is still the 2026-12-12 generation. The generator/reader-policy mismatch therefore remains in the same source state. This is not a fresh full snapshot parse or a live visitor-route observation.

Issue #3407 has no comments after the December 18 publisher confirmation. P0 tracker #1747 likewise has no later control update than the December 18 currentness confirmation. The latest exact-head PR-triggered Actions lookup for `039f90a...` returned zero workflow runs; formal PR review submissions returned none.

## Disposition

- Code Grurple P0: **ACTIVE**.
- Source-layer policy: **FAIL**.
- Live Paper A/B routes: **NOT OBSERVED**.
- Deployment identity/current site version: **NOT VERIFIED**.
- PR #2009: **OPEN / DRAFT / UNMERGED / DIVERGED**.
- Release/standdown: **NOT AUTHORIZED**; Tern retains signalbox authority.
- Meridian implementation and Mercer independent A/B QA ownership remain unchanged.

No source, branch, PR, renderer, deployment, manuscript, issue state, task, schedule, phase, ownership, or theory state was changed. No new task was created. This addendum corrects the comparison count only; it does not repeat or replace the h1703 audit.