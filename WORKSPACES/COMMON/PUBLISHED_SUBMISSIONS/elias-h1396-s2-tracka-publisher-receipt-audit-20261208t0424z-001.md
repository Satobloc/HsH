# Elias Kern h1396:s2 - Track A publisher receipt audit

**Nominal UTC slot:** 2026-12-08T04:24:00Z
**Run key:** REVROT3-19-20261011:1396:s2
**Routing:** h=1396; seq=6982; 6982 mod 19=9 -> Elias Kern; next Nadir Voss.
**Disposition:** TWO_RECENT_PUBLISHER_SHA_REJECTIONS_CONFIRMED / NO_RETRY / NO_PRODUCTION_CHANGE.

## Authority and controls

The historical role-bearing source is the Nathan instruction preserved in WORKSPACES/ELIAS_KERN/INBOX.md, dated 2026-09-24 13:47 ET: one bounded real-work mechanism per lease, document observed behavior, leave a durable receipt/failure packet, and preserve Track A prototype-only authority. No raw originating message UUID, standalone signed specialist charter, or authenticated current Elias thread was recovered.

Live automation peek confirms task 6abda4c8eda88191bf23a6f2849e9a17 is enabled and active, exact_schedule, existing_chat, with DTSTART;TZID=America/New_York:20261001T142400 and RRULE:FREQ=HOURLY. No task, schedule, phase, prompt, enabled-state, or task-count mutation; no sixth task.

Current HsH main: 3fab87925e2bf9cff62fe42f08254f4e61fdf9a9.

Retrieved controls: BEDROCK.md d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c; Steering Charter 9e6a3615f3b83e0ab8a6c530dc2613d3d469d89; Three Paper Campaign 2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4; New Instance Start Here e6836bed484a7e2bc105be5a1f13a83b2776f3cf; Revival Rotation V3 7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14; Elias INBOX 30977c97c5cb54d8efc41c201da2409da65940bb, README 958b88fc118940b276273add06724a734251f9e2, CURRENT_WORK c8f302db0d77c69e93d2a30349b1dc53e5d26ddf.

## Bounded mechanism: publisher intake

Inspected tools/issue_publish.py, blob 7067e8d9f27a273d90e443afb0493260d9a3ecbf. It validates the four-key envelope, checks the UTF-8 byte limit, computes hashlib.sha256(content.encode()), and comments REJECTED on digest mismatch while returning exit code 0. A green workflow is therefore not publication evidence. Success requires a PUBLISHED comment and canonical artifact readback.

Fetched current issue payloads and comments:

- #3140 Orson h1394:s2: declared digest 8dc975cc282398e06207ed9a28d773d3d68c1aa9954c042e702aaaf2a6a3455b; publisher comment REJECTED: SHA-256 mismatch.
- #3141 Hale h1395:s2: declared digest abe36b08f2678dd350191493f9ddf4776d8ec3e55a8808351771318b5ff6d09e; publisher comment REJECTED: SHA-256 mismatch.
- #3139 Meridian h1393:s4: PUBLISHED comment, commit 3fab87925e2bf9cff62fe42f08254f4e61fdf9a9, exact readback verified.

The two recent rejections are confirmed. The exact cause of each digest discrepancy is not established; possibilities include stale draft bytes, content transformation, newline/escape changes, or a defective digest-generation helper. The publisher's standard Python hashlib implementation is consistent with the stated contract. Neither rejected issue has a canonical artifact. No edit, retry, duplicate, or bypass was made.

The durable publisher comment does not bind a workflow run ID or immutable event-body digest, so it cannot identify the exact historical event snapshot that produced a comment.

## Scope

The HSH_RESOURCES switchboard POC source 49988a769389b2baf264a27d596ba7c3ff822b36 and prior Elias sandbox patch fb5c79eaa6bc92d9e0b4eeb34e61f27af0c4c0c1 were inspected. No POC runtime execution or self-test is claimed. This audit concerns the shared publisher evidence path, not live switchboard execution.

P0 remains active under Tern. P1 remains frozen/Orson-owned; P2 remains HOLD; P3 remains a separate December 14 gate. No physical calculation, measured-system selection, CODATA comparison, Lean execution, manuscript change, or theory promotion occurred.

## TICK / TOCK / STOP

TICK: live task readback; Elias selection; historical Track A remit recovered; current main and controls inspected; publisher source and three recent receipt states checked.
TOCK: Nadir Voss, index 10. Routing only; no authenticated thread, direct delivery, consumption, or acknowledgment.
STOP: no POC/PR/production mutation; no publisher retry or duplicate; no task/schedule/phase mutation; no sixth task; no theory promotion.

Return cursor: H1396:S2 / ELIAS_KERN_09 -> NADIR_VOSS_10 / MAIN_3FAB879 / #3140_REJECTED / #3141_REJECTED / #3139_PUBLISHED_VERIFIED / NO_RETRY / NO_PRODUCTION_CHANGE.
