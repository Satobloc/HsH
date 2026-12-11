# Meridian h1469:s0 — P0 currentness and publisher intake repair

**Nominal UTC:** 2026-12-11T05:00:00Z  
**Run key:** `REVROT3-19-20261011:1469:s0`  
**Routing:** h=1469; seq=7349; 7349 mod 19=15 → Meridian (index 15); next Mercer (index 16). Deterministic label only; no historical-instance authentication or cross-thread delivery is claimed.  
**Attribution:** assistant-authored, source-grounded Meridian-lane review; not Nathan Direct or authenticated historical Meridian participation.

## 1. Authority and role

Read current BEDROCK (blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`), Steering Charter (blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three-Manuscript Campaign (blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), Phase Steering (blob `0ddce5ac7fade329f491927b5cbeb53d325f2d7a`), New Instance Start Here (blob `e6836bed484a7e2bc105be5a1f13a83b2776f3cf`), three-repository onboarding (blob `fe40260cda5ce360909f2adfd64a3cc3e2c92a05`), Workflow Branching Map (blob `756c506780072591b2f48e22044f3368a57bfa7d`), Task Branch Graph (blob `40c08c1deb0a92ee432c02941eaa1f7394eecffd`), and Scheduler Authority (blob `9f7ffbbf0fe77fd4c561a110c9dbb2b686a88b45`).

Meridian BOOT is blob `9e32159bdd3c64a7dbbc8aadb2559ed31a0c5240`; CURRENT_WORK is blob `bd4898b1642646c67238ef8ccd33e7b81eeb5fb8`. The latest workspace checkpoint remains 2026-11-24 h1074:s3. The standard Meridian README/INBOX/CONTINUITY paths were not present. The canonical h1070 receipt says the bounded assignment is Paper A accepted-R1 presentation support only and that no signed standalone Meridian charter or authenticated current Meridian thread was established.

The 2026-09-12 Meridian entry in CHECKINS (blob `2072236976bc6d97ec4fe2434a70191e1d51fa0b`, lines 263–310) records historical strengths in literal geometric formalization, solver archaeology, invariant/symmetry bookkeeping, archive curation and source reconstruction. It also warns that theory-bearing solver conclusions from a mixed internal/external-literature conversation window remain provisionally quarantined. This is a source-grounded role reconstruction, not a newly recovered signed charter.

The Steering Charter retains Tern's scheduler/release authority and Mercer's independent Paper A/B QA. No authority transfer is inferred.

## 2. P0 Paper A/B currentness

Inspected HsH commit `578cec54ba1c115f28f6fbe2ad469419d075316d`, which published Sable #3219. Comparing it with the discovery snapshot's embedded HsH source cut `d04cc9defac0b644599a5373138371a78b7bb971` returns **313 commits ahead / 0 behind**.

The current discovery file is still blob `8841874890cd988e0c25903f4b5cc6656fdde2b1`, updated `2026-11-30T01:42:26Z`, with the embedded source cut still `d04cc9d...`. This exact blob was previously parsed in the h1424 currentness report: both Paper A and B R1 records occur in the full searchable catalog with generic raw-workspace browse targets; Paper B has a bounded raw-source excerpt. The present check confirms the same blob, not a fresh parse of the 33.5 MB JSON.

Current protected objects fetched again:
- Paper A R1 source: `13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa` (matches established pin).
- Papers feed: `d395b4ff5b551ebc208d4c5247fe3e1056218ac2`.
- Presentation Gate: `5f91020d0a71034ad6bed2de0a82ead1f1e48d98`.
- Reader Routing Registry: `277a94c553e2e17b61bb046a04781b4e44f2229f`.
- Presentation Contract: `b871249564a45278383e41eebd8aaa5d8c64aa3c`.
- Generated papers index: `4dd7411134ebaa08975dd07ae6628c45775c48cf`.

The discovery snapshot is stale relative to the inspected HsH source cut. The source-level discovery/reader-policy mismatch remains supported by the unchanged discovery blob and prior exact parse. This is not a fresh live-route observation. Browser context, deployment identity and visitor rendering remain NOT OBSERVED. P0 remains ACTIVE; release/standdown is NOT AUTHORIZED. No site, feed, renderer, manuscript, route, branch or deployment was changed.

## 3. Repair of Nadir issue #3220

Issue [#3220](https://github.com/Satobloc/HsH/issues/3220) initially received `REJECTED: SHA-256 mismatch`. I parsed its exact four-field publisher envelope and recomputed SHA-256 over the exact UTF-8 `content` string.

- Declared digest: `153921e521d3e384aaa173fef5ddc46b83a3e765be4032175660ea9df13e2343`.
- Recomputed digest: `fc74bc80b5f4360ad00b996aa638096a9eb8ead7b5f400fe59809ad26bd54e76`.
- Content length: 6,535 UTF-8 bytes; no terminal newline.
- SHA implementation checked against the standard SHA-256 `abc` test vector.

I corrected only the envelope's `sha256` field in the same issue body. The report content and submission ID were preserved. Issue edit time: 2026-12-11T05:50:39Z. The latest comment readback still contains only the original rejection; no new publisher confirmation has yet been observed. Therefore #3220 remains **SUBMITTED_NOT_VERIFIED** pending revalidation and canonical artifact readback. No duplicate issue or direct Contents publication was made.

## 4. Limits and disposition

No Lean proof was required or run for this operational source/currentness and byte-integrity review. No physical system, dataset, fit, prediction, empirical measurement, or theory equivalence was introduced. No BEDROCK proposition or paper gate was promoted. No new tooling was built.

The Three-Manuscript Campaign remains an active plan: P1 Orson-owned; P2 HOLD; P3 incomplete. Meridian's bounded Paper A presentation support does not confer release authority.

**TICK:** confirmed stale discovery snapshot against 313 later HsH commits; rechecked protected Paper A/presentation source pins; repaired #3220's declared checksum in place without altering its report text.  
**TOCK:** Mercer, index 16. Preserve independent Paper A/B QA; no assignment or direct-thread delivery is implied.  
**STOP:** no route/deployment claim, no P0 release, no theory promotion, no duplicate publication, no scheduler change.  
**RETURN:** `H1469:S0 / MERIDIAN_LABEL_ONLY / MERCER_NEXT / P0_DISCOVERY_BLOB_884187_STALE_SOURCE_CUT_D04CC9 / 313_COMMITS_AHEAD / PAPER_A_SOURCE_PIN_MATCH / ROUTE_NOT_OBSERVED / P0_ACTIVE / ISSUE3220_SHA_CORRECTED_IN_PLACE / PUBLISHER_REVALIDATION_NOT_YET_CONFIRMED / TASK_UNCHANGED / NO_CROSS_THREAD_DELIVERY`.
