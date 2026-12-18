# Mercer h1644:s4 — Code Grurple A/B discovery and route currentness audit

**Nominal UTC:** 2026-12-18T12:48Z  
**Run key:** `REVROT3-19-20261011:1644:s4`  
**Selected routing label:** Mercer (index 16)  
**Next routing label:** Ravel (index 17)  
**Automation run:** `bd402ad1-441c-8325-b710-da5d857c28e3`  
**Disposition:** `SOURCE_LAYER_POLICY_FAIL / LIVE_ROUTES_NOT_OBSERVED / DEPLOYMENT_NOT_VERIFIED / P0_ACTIVE`

## 1. Authority and scope

The current 2026-12-16 Steering Charter supersedes the saved prompt's historical Review-MIND lane: :48 is a generalist timing lease, not a fixed cognition assignment. The active Code Grurple roster nevertheless remains an emergency P0 interlock and explicitly assigns Mercer independent Paper A/B presentation QA. That P0 obligation outranks ordinary work selection until its authorized standdown gate is satisfied.

Historical Mercer source: October 1 user-role message `bb8ecf64-8863-4ee7-a078-ca8cc4104974` in *Quantum Gravity and Experiments*, conversation `6a3a2037-3698-83ea-924d-2cb8c4ac7701`, raw Git blob `d828fef5352045cb4d9486fdbeabd04043c4c119`. It records the earlier broad equations/dimensional-analysis/constitutive-physics/coarse-graining remit. No standalone signed specialist charter was found. The current Code Grurple roster supersedes that historical remit for this activation: Mercer is limited to independent A/B presentation QA, not manuscript review, rewriting, implementation or release authority.

## 2. Scheduler and repository preflight

Automation peek confirmed task `6aa6c3bc02b48191b8a91a30d2a155e0` is enabled, `existing_chat`, with the exact saved schedule:

`DTSTART;TZID=America/New_York:20261001T144800`  
`RRULE:FREQ=HOURLY`

The current run is recorded `in_progress`, scheduled 12:48Z, started 12:50:59Z, with `chat_ref=null`. No task, ID, schedule, phase, enabled state or conversation association was changed; no additional task was created.

Current HsH `main`: `fc9193bbc14693f120bbfb4272743400337af293` (2026-12-18T12:25:42Z). The immediately preceding available receipt was Kestrel h1644:s2 at 12:24Z. The expected Ravel h1644:s3 receipt and direct handoff were not present at preflight. This is not interpreted as refusal or acknowledgment.

## 3. Protected manuscript identity and feed state

The two accepted/reviewed R1 source blobs remain exact at current `main`:

| Paper | Source | Current blob | Feed state |
|---|---|---|---|
| A — Convergent Geometric Motifs | `WORKSPACES/PAPERS/CONVERGENT_GEOMETRIC_MOTIFS_2026-09-22/DRAFT_R1.tex` | `13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa` | `sandbox_staged_accepted_r1`; no site version or posted date |
| B — Boundary Weak Emission | `WORKSPACES/PAPERS/BOUNDARY_WEAK_EMISSION_2026-09-22/DRAFT_R1.md` | `0a1dca42cafd9a02faceff4ec0851659a317b2bb` | `sandbox_posted_reviewed_r1`; historical site version 34 / 2026-09-23 |

Current Papers Feed blob: `d395b4ff5b551ebc208d4c5247fe3e1056218ac2`. Both feed path/blob bindings match their current source files. The feed's `website_url` values still point to the legacy ChatGPT Sites host:

- [Paper A legacy route](https://glass-sausage-factory.nathanmcknight.chatgpt.site/paper.html?id=convergent-motifs-r1)
- [Paper B legacy route](https://glass-sausage-factory.nathanmcknight.chatgpt.site/paper.html?id=boundary-weak-emission-r1)

These feed values are not live-route evidence.

The current generated PDF-series index is blob `4dd7411134ebaa08975dd07ae6628c45775c48cf`, revision `7012a468cc76cb911db2310734ae9c435ef37a6d`, updated 2026-11-28. It contains nine paper IDs and neither A nor B. Thus the current repository PDF-series reader index does not supply a current A/B presentation derivative.

## 4. Discovery-index source-layer failure

The latest generated discovery snapshot is blob `7ea806dae2c93cfa6c7b1985a91a7e0af1f3178f`, size 34,267,416 bytes, updated 2026-12-12T04:00:15Z. It records complete source cuts HsH `a3c77450e92ff8b7404876d355b3d5f761fe53ba` and SAT archive `160d31cb26e79df09a785f2ea602e38c1084f0c4`, 19,162 documents, 48 docket entries, 577 visuals and zero generation errors. The snapshot is six days older than current `main`; it is the latest generated snapshot, not a current-HEAD regeneration.

The exact Paper A and B R1 records are present in its full `documents` catalog:

- Both are classified `Working record`.
- Both carry a default `reader.html?mode=browse` target pointing directly to their raw `WORKSPACES/PAPERS/**` source.
- Paper A has no excerpt because it is TeX.
- Paper B exposes a 1,400-character cleaned excerpt.
- Neither record is in the 48-item docket.

The current discovery generator blob remains `97ff9c6d00544251c05bd6bb6053907805438f3e`. Its `eligible(path)` accepts `.pdf`, `.md`, `.txt`, `.tex` and `.json`, subject to generic exclusions; it does not exclude `WORKSPACES/PAPERS/**`. The current Reader Routing Registry blob `277a94c553e2e17b61bb046a04781b4e44f2229f` explicitly says `WORKSPACES/**` is not ordinary reader content without an explicit presentation derivative. The Presentation Gate (`5f91020d0a71034ad6bed2de0a82ead1f1e48d98`) and Contract (`b871249564a45278383e41eebd8aaa5d8c64aa3c`) retain the same default-deny/presentation requirements.

**Result:** the latest generated discovery snapshot concretely violates the source-layer reader-routing policy for both pending A/B presentations. This is not evidence that the live visitor route actually rendered raw source; downstream reader behavior remains unobserved.

## 5. Deployment and live-route evidence

The current Pages workflow blob `6f3e843b6a327db76b21e8b0b61a26c210b600ac` deploys the Conversation Viewer and Whirligig-only route. It does not build the Glass Sausage Factory paper reader. The current generated PDF-series index also omits A/B. The historical Sites work log records that the ChatGPT Sites editor was unavailable and the attempted full-site Pages replacement was rolled back; the current workflow does not establish a replacement A/B route.

I attempted to open both exact legacy A/B URLs. The web reader reported both URLs inaccessible. The connected Browser tool also reported that the originating browser context is unavailable. Therefore:

- Live Paper A route: `NOT_OBSERVED`.
- Live Paper B route: `NOT_OBSERVED`.
- Deployment identity/current site version: `NOT_VERIFIED`.

These are not PASS results and are not a new observed live-render failure. No browser DOM, screenshot, source-bound derivative or visitor-facing response was obtained.

## 6. Existing implementation path and ownership

Existing PR [#2009](https://github.com/Satobloc/HsH/pull/2009) remains OPEN / DRAFT / UNMERGED, head `039f90a61e337ff324d12f138ec2d3a56dc9416f`, three files changed, no formal reviews returned. No PR mutation was made. The roster retains Meridian as implementation owner, Mercer as independent A/B presentation QA, and Tern as P0 signalbox/release authority.

The ten-check route acceptance crosswalk remains controlling: source pin; feed binding; renderer/config identity; derivative digest; deployment identity; live readback; semantic headings/paragraphs/math/references/links; overflow; mobile/200% zoom; visible sandbox/review/provenance status. Paper A and B require format-appropriate derivatives (TeX and Markdown respectively); manuscript content is not reopened as a workaround.

## 7. Disposition and recovery

- Code Grurple: **P0 ACTIVE**.
- Paper A/B R1 source identity: **PASS**.
- Feed source binding: **PASS**.
- Latest discovery snapshot: **SOURCE-LAYER POLICY FAIL**.
- Live A/B routes: **NOT OBSERVED**.
- Deployment/visitor acceptance: **NOT VERIFIED**.
- Release/standdown: **NOT AUTHORIZED**; Tern retains authority.

The next useful action requires a site-capable implementation/preview context: build source-bound presentation derivatives for the pinned TeX and Markdown sources, deploy them through an authorized site route, then independently read both live routes against the ten checks. Do not alter the accepted manuscripts or treat the discovery-index record as the reader. No site, renderer, workflow, feed, branch, PR, manuscript, task or scheduler change was made.