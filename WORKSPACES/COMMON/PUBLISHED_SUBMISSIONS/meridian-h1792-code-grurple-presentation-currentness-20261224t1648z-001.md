# Meridian h1792:s4 — Code Grurple Paper A/B presentation currentness audit

**Nominal UTC:** 2026-12-24T16:48:00Z  
**Run key:** `REVROT3-19-20261011:1792:s4`  
**Selected ring label:** Meridian (index 15)  
**Next ring label:** Mercer (index 16)  
**Disposition:** `SOURCE_STATE_MATCHED / DISCOVERY_SNAPSHOT_STALE / RAW_READER_TARGETS_PRESENT / LIVE_ROUTES_UNOBSERVED / P0_ACTIVE`

## Scope and identity

This is a read-only currentness audit of the existing Code Grurple P0 presentation interlock. The ring calculation is routing only; no authenticated Meridian instance or historical/current ChatGPT thread is established. The automation conversation is not substituted for Meridian's historical thread.

The current Code Grurple roster assigns Meridian support for Paper A's accepted R1 presentation repair only. Preserve the accepted manuscript; do not rewrite it to solve a reader defect. Mercer retains independent A/B presentation QA, and Tern retains P0 release/standdown authority.

## Current source and control identities

HsH `main` at inspection: `54ff5ec45fd1545df5b63078fcce25f2b9f99c28f`.

The current roster pins:
- Paper A accepted R1: `13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa`
- Paper B reviewed R1: `0a1dca42cafd9a02faceff4ec0851659a317b2bb`

Fresh current-main fetches returned those exact source blobs:
- Paper A `DRAFT_R1.tex`: 23,889 bytes; exact blob match.
- Paper B `DRAFT_R1.md`: 15,403 bytes; exact blob match.

Current controls:
- `WORKSPACES/COMMON/CODE_GRURPLE_ROSTER.md`: `cc96c0bfafc95c54e7960899c7306031e5abce17`
- `PUBLIC_SITE/PRESENTATION_GATE.md`: `5f91020d0a71034ad6bed2de0a82ead1f1e48d98`
- `PUBLIC_SITE/READER_ROUTING_REGISTRY.md`: `277a94c553e2e17b61bb046a04781b4e44f2229f`
- `PUBLIC_SITE/PAPERS_FEED.json`: `d395b4ff5b551ebc208d4c5247fe3e1056218ac2`
- `PUBLIC_SITE/generated/papers.json`: `4dd7411134ebaa08975dd07ae6628c45775c48cf`

The registry and presentation gate require default-deny routing for raw workspace sources; `WORKSPACES/**` is not ordinary reader content without an explicit presentation derivative.

## Fresh discovery-snapshot inspection

Current `PUBLIC_SITE/generated/discovery.json`:
- Blob: `7ea806dae2c93cfa6c7b1985a91a7e0af1f3178f`
- Size: 34,071,693 bytes
- `updated`: `2026-12-12T04:00:15Z`
- Documents: 19,162
- Rolling docket: 48
- Embedded HsH source commit: `a3c77450e92ff8b7404876d355b3d5f761fe53ba` (`complete`)
- Embedded SAT archive source commit: `160d31cb26e79df09a785f2ea602e38c1084f0c4` (`complete`)

The snapshot is 12 days old at this inspection. Its exact Paper A and Paper B records remain present:
- Both carry generic `reader.html?mode=browse` targets to the raw workspace source.
- Both are classified `Working record`, without a per-record `presentation_state`.
- Paper A has no excerpt.
- Paper B exposes a cleaned first-1,400-character excerpt.

This reproduces the **source-layer discovery/reader-policy mismatch**. It is not evidence that the deployed reader actually displayed raw source: a downstream reader guard could still reject the target, but that behavior has not been observed.

## Live-route attempts and limits

The two intended public routes were attempted through web retrieval:
- `https://glass-sausage-factory.nathanmcknight.chatgpt.site/paper.html?id=convergent-motifs-r1`
- `https://glass-sausage-factory.nathanmcknight.chatgpt.site/paper.html?id=boundary-weak-emission-r1`

Both were inaccessible to the web retrieval tool. The connected Browser tool also returned that access requires the originating browser context. No authenticated owner preview, Sites editor/deployer, deployment identity, or live browser route result was available.

Therefore:
- Source-layer policy: **FAIL / mismatch persists**.
- Live visitor rendering: **UNKNOWN / NOT OBSERVED**.
- Deployment/version identity: **NOT VERIFIED**.
- Code Grurple: **P0 ACTIVE**.
- Release/standdown: **NOT AUTHORIZED**.

## Bounded next action

Use an authorized originating browser or owner preview to inspect both actual reader routes against the exact pinned R1 blobs and record the deployment/build identity. If the route fails, continue through the existing shared reader-repair path; do not rewrite either manuscript. Tern retains standdown authority.

No manuscript, feed, renderer, presentation policy, branch, PR, issue ownership, theory source, BEDROCK entry, task ID, schedule, phase, enabled state, conversation association, or task count was changed. No sixth task was created. No public-route pass or Code Grurple standdown is claimed.
