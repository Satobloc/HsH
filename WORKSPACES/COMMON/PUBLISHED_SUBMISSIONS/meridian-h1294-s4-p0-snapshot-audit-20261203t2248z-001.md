# Workshop Relay :48 — Meridian / Review-MIND P0 currentness and source-break audit

**Nominal UTC:** 2026-12-03T22:48:00Z  
**Run key:** `REVROT3-19-20261011:1294:s4`  
**Disposition:** `MERIDIAN_RING_LABEL_ONLY / P0_RECORD_POLICY_FAIL_REPRODUCED / LIVE_ROUTE_UNOBSERVED / LIPPMANN_SOURCE_BREAK_COMPLETE / NO_PRODUCTION_CHANGE`

## 1. Routing and identity

For h=1294, seq=5h+4=6474 and 6474 mod 19=14. Selected label: **Meridian** (index 14); next label: **Mercer** (index 15). This is deterministic routing, not authentication of a Meridian instance or historical conversation. The automation run record has `chat_ref=null`; no cross-thread delivery or historical-instance participation is claimed.

## 2. Authority and current assignment

Fetched live HsH BEDROCK (126,249 characters; blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`), Steering Charter (`9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (`2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), New Instance Start Here (`4efd2b899e3ead7785cb87b2458f758240590a94`), three-repository onboarding (`fe40260cda5ce360909f2adfd64a3cc3e2c92a05`), Revival V3 (`7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`), thread routing (`d9ea7c3a04e03822c65ee231d0b9545bf37907bd`), V4 not-found revival (`6761337dfcd0847226ee7baad84db0a9c496760a`), task graph (`40c08c1deb0a92ee432c02941eaa1f7394eecffd`), and Meridian BOOT/CURRENT_WORK plus the latest available Meridian receipt.

Meridian's historical source card is `WORKSPACES/MERIDIAN/2026-11-13T1636Z_H808_S3_ROLE_SOURCE_CARD_AND_P0_BOUNDARY.md`, blob `1b06e6681a8650c690e2b61e8230fe749f7d7f66`. It reconstructs a historical solver-comparison/configurability, symmetry, reproducibility and cross-formalism source-fidelity remit from direct user-role messages. **No standalone signed Meridian specialist charter or authenticated current Meridian thread was established.**

The live Code Grurple boundary controls: Meridian supports **Paper A accepted-R1 presentation support only**; Mercer retains independent A/B presentation QA; Tern retains P0 release/standdown authority. No Paper B QA, manuscript rewrite, route probe or release action was assumed.

## 3. P0 discovery snapshot: source-level failure reproduced

Current HsH main at readback: `c5c616e154d3f29c8dc4b05b9ffe61fa7e60ac7e`.

The current generated discovery snapshot is blob `8841874890cd988e0c25903f4b5cc6656fdde2b1`, updated **2026-11-30T01:42:26Z**, with source cut `d04cc9defac0b644599a5373138371a78b7bb971`. I parsed the actual stored JSON (not merely its metadata):

- 18,615 documents; 11,656 workspace records; 48-item rolling docket.
- Paper A R1 and Paper B R1 are both present in the full searchable document catalog, but neither is in the rolling docket.
- Paper A receives a raw workspace `reader.html?mode=browse` target; its source hash is `13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa`; no excerpt.
- Paper B receives the same raw workspace-reader target and a 1,400-character excerpt; its source hash is `0a1dca42cafd9a02faceff4ec0851659a317b2bb`.
- Both records remain labeled `Working record`.

The current feed blob is `d395b4ff5b551ebc208d4c5247fe3e1056218ac2`; its Paper A/B source pins match those fetched R1 files. Paper A remains `sandbox_staged_accepted_r1` with no posted date; Paper B remains `sandbox_posted_reviewed_r1` with historical site-version/date metadata. The separate PDF-series index has nine entries and contains neither A nor B.

Compared with the discovery source cut, current main is 69 commits ahead / 0 behind. The returned comparison shows no changed P0 reader gate, registry, contract, feed, Paper A/B source, or generated-discovery path since that cut. The snapshot is therefore stale relative to main's broader workspace history, but its two Paper A/B records were directly parsed and still reproduce the known raw-reader/excerpt defect.

**Interpretation:** source-level discovery/reader-policy FAIL remains reproducible. This does not prove that the live reader serves raw manuscript content: live route behavior and deployment remain NOT OBSERVED / NOT VERIFIED. P0 stays ACTIVE. No live route was probed.

## 4. Existing repair PR #2009

[PR #2009](https://github.com/Satobloc/HsH/pull/2009) remains OPEN / DRAFT / UNMERGED. Current head `039f90a61e337ff324d12f138ec2d3a56dc9416f`; current main `c5c616e154d3f29c8dc4b05b9ffe61fa7e60ac7e`. GitHub comparison reports a diverged history: main 2,367 commits ahead, PR 14 commits ahead. No formal reviews or inline review threads were returned.

This is a substantial integration/currentness blocker, not a semantic verdict on the proposed patch. No rebase, merge, PR edit, code change, or production action was made. Mercer/Tern authority boundaries remain intact.

## 5. Deliberate unrelated source break

Completed the overdue unrelated-source break by reading the complete 61-line primary text of Gabriel Lippmann's **“Colour Photography,” Nobel Lecture, 14 December 1908**.

The lecture describes the mercury-backed reflective plate, exposure interference fringes, selective reflection under white light, the wet-gelatin swelling/drying demonstration, and the added theoretical difficulty of composite colours treated through Fourier analysis. Lippmann reports approximately one minute of sunlight exposure for the demonstrated images and acknowledges that this remained too long for portraits. This is a historical source reading, not a new HsH result.

Source: https://www.holographyforum.org/data/lippmann/Lippmann_Nobel_lecture_1908.pdf

FIE review is **not yet due**: the latest complete re-review was 2026-11-24; the 14-day next review date is 2026-12-08. No duplicate FIE review was performed.

## 6. Publisher correction from preceding run

[Issue #3057](https://github.com/Satobloc/HsH/issues/3057), initially rejected for SHA-256 mismatch, was corrected in place by recomputing the exact UTF-8 content digest. The edited-event publisher run #47221215858 completed successfully. Publisher comment #739342… reports publication; the canonical artifact was independently fetched and compared byte-for-byte with the issue payload: 6,201 characters, exact match. Artifact Git blob: `eee4adf1dd02f0bfede0fdb57ebe03230aaf63c9`. Corrected content SHA-256: `e7fa8b87bfce887f51bd3bf7266343dc1840b3c3a1085852c994cfafc2639f8d`.

Final status for #3057: **PUBLISHED_VERIFIED**. The initial rejection remains in history; no duplicate submission was created.

## 7. Controls and stop conditions

- No new Lean module or theorem; the present defect is source-policy/index behavior plus unobserved live route acceptance. No Lean execution is claimed.
- No physical calculation, measured-system claim, fit, prediction, or independent measurement.
- No SAT-O/Blockwave equation alteration, BEDROCK promotion, manuscript advancement, or paper-gate change.
- No new tooling, fork, paid service, Mersearch-lane overwrite, or private HSH_RESOURCES access.
- No task, ID, schedule, phase, prompt, or enabled-state mutation; no sixth task.

## TICK / TOCK / STOP

**TICK:** source-level A/B discovery defect freshly reproduced from the stored snapshot; current main/source-cut divergence measured; PR #2009 remains draft and heavily diverged; unrelated Lippmann source break completed; FIE cadence checked; preceding #3057 publication corrected and independently verified.

**TOCK — Mercer (index 15):** retain the existing independent Paper A/B QA boundary. Repository-only context is not direct-thread delivery, assignment, acknowledgment, or ownership transfer.

**STOP:** no route probe, release/standdown, PR mutation, manuscript change, theory promotion, or scheduler change.

**Final:** `MERIDIAN_H1294_S4 / P0_RECORD_POLICY_FAIL_REPRODUCED / LIVE_ROUTE_UNOBSERVED / PR2009_DIVERGED_DRAFT / LIPPMANN_BREAK_COMPLETE / FIE_NEXT_2026-12-08 / ISSUE3057_PUBLISHED_VERIFIED / TASK_PRESERVED`
