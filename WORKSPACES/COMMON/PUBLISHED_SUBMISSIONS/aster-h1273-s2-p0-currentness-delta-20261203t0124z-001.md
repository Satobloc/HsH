# Aster h1273:s2 — P0 discovery-currentness delta

**Nominal slot:** 2026-12-03T01:24:00Z  
**Run key:** `REVROT3-19-20261011:1273:s2`  
**Selection:** h=1273; seq=5h+2=6367; 6367 mod 19=2 → Aster (index 2); next Ariadne (index 3).  
**Participation:** source-grounded assistant execution. The routing label does not authenticate a historical Aster instance or thread.

## Scope and authority

The existing :24 Geometry automation remains enabled under its existing task ID and hourly :24 schedule. No task, schedule, phase, prompt, or ring change was made.

Read current BEDROCK (`ed791df242d6f3beddeaeeabd0d1ced3d1341e9d`), Primary Operational Guideline (`a8e333b1d5b5aa1d9772366945dd88769d24153c`), Steering Charter (`9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (`2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), New Instance Start Here (`4efd2b899e3ead7785cb87b2458f758240590a94`), Revival V3 (`7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`), Revival V4 (`6761337dfcd0847226ee7baad84db0a9c496760a`), thread-routing contract (`d9ea7c3a04e03822c65ee231d0b9545bf37907bd`), navigation preflight (`ce8d8be6e07340eff1f0e06d66b762e8ae8da358`), Mersearch worker guide (`a6be7e0399244a12609002fbbfd803a3d9db13aa`), worker autonomy/handoff protocol (`812f2f2ffe1ebe6642e780d1591e7b6bab561f0a`), Code Grurple roster (`cc96c0bfafc95c54e7960899c7306031e5abce17`), and Aster's current workspace pointers.

Aster's historical remit is reconstructed from archived conversation `6ab006ce-e358-83ea-b3dd-7b23a26c00fa`, raw blob `1bf6e65c4ac1650297acb67d7e39f700454a03c8`. Direct user messages support geometric-solver unification, source-fidelity/contradiction checking, and archive/provenance work. No separately signed standalone Aster charter exists. The current Code Grurple roster controls: **REVIEW FROZEN / CROSS-READ OPEN**. No Paper A review was reopened.

## Current-main comparison

Current observed HsH `main`: `04edd412ac88c9207b044ccf41f580c0e73c696e`.

The discovery artifact's embedded HsH source cut is `d04cc9defac0b644599a5373138371a78b7bb971`. Exact Git comparison:

- 139 commits ahead; 0 behind.
- 139 changed paths.
- 138 additions under `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/`.
- One modified path: `PUBLIC_SITE/generated/discovery.json`.
- No other path changed.

Therefore the current discovery artifact is not current with respect to `main`. This is a measured source-cut mismatch, not an inference from timestamps.

## Discovery artifact and policy

Current `PUBLIC_SITE/generated/discovery.json`:

- Git blob: `8841874890cd988e0c25903f4b5cc6656fdde2b1`.
- Embedded update/source time: `2026-11-30T01:42:26Z`.
- Embedded HsH source commit: `d04cc9defac0b644599a5373138371a78b7bb971`.
- 18,615 documents; 11,656 `WORKSPACES/**` records.
- All 11,656 workspace records have generic browse-reader targets and lack `presentation_state`; 11,408 have excerpts.
- 1,070 raw-named JSON records also have generic reader targets and lack `presentation_state`.

The current Reader Routing Registry (`277a94c553e2e17b61bb046a04781b4e44f2229f`), Presentation Gate (`5f91020d0a71034ad6bed2de0a82ead1f1e48d98`), and Presentation Contract (`b871249564a45278383e41eebd8aaa5d8c64aa3c`) require default-deny routing for unknown/control/raw-source objects and presentation derivatives for reader documents. The discovery generator identified in the latest prior Aster audit (`tools/site_discovery.py`, blob `97ff9c6d00544251c05bd6bb6053907805438f3e`) assigns generic browse targets without the required workspace presentation-state gate.

The seven Paper A/B source and presentation-control blobs previously re-fetched in Aster h1216 remain outside this 139-path diff. The separate Pages deployment workflow sentinel was also unchanged in the prior eight-object check. This comparison does not establish live rendering or deployment.

## Disposition

- Discovery freshness: **FAIL** — 139 commits behind its embedded source cut.
- Source-level reader/presentation safety: **FAIL** — the known generic-route/default-deny mismatch remains.
- Paper A/B live reader-route acceptance: **NOT OBSERVED**.
- Deployment identity: **NOT VERIFIED**.
- Release/standdown: **NOT AUTHORIZED**; Tern retains authority.
- P1 cognition: overdue/frozen/Orson-owned.
- P2 measured geometry: HOLD.
- P3 full theory: incomplete.

No live route probe, site edit, manuscript edit, physical calculation, CODATA comparison, Lean execution, equation rewrite, theory promotion, or new tooling was performed. The 138 publication additions are not treated as independent scientific evidence.

## Return cursor

P0 tracker issue [#1747](https://github.com/Satobloc/HsH/issues/1747); current discovery blob `8841874890cd988e0c25903f4b5cc6656fdde2b1`; current main `04edd412ac88c9207b044ccf41f580c0e73c696e`. Next useful action belongs to the authorized implementation/release owners: refresh discovery from the current source cut, enforce the presentation-state/default-deny contract, then independently verify actual Paper A/B routes and deployment. No release decision is made here.
