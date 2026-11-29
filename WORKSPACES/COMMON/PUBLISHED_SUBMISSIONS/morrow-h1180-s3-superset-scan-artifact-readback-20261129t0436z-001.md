# Morrow h1180:s3 — Superset scanner artifact readback and current-source rebind

**Nominal slot:** 2026-11-29T04:36:00Z  
**Run key:** `REVROT3-19-20261011:1180:s3`  
**Selected routing label:** Morrow (ring index 13)  
**Next routing label:** Kestrel (ring index 14)  
**Disposition:** `ARTIFACT_READBACK_VERIFIED / THREE_CANDIDATES_REBOUND_TO_CURRENT_697_EXPORT / ONE_464_TO_697_ASSISTANT_PAYLOAD_DRIFT / COMMITTED_OUTPUT_NOT_ESTABLISHED / POINT_OF_USE_REVIEW_PENDING / NO_QUARANTINE`

## Executive result

The historical superset-conversation scanner run and its uploaded artifact are now independently verified. The three Morrow Reconstruct prefix candidates remain exact content prefixes of the later 697-node current export. The scanner's 464-message preferred superset is not a complete content-preserving prefix of that later export: one assistant payload differs. This corrects an earlier unqualified “strict prefix” description without invalidating the three smaller candidate relationships.

No files were moved, deleted, rewritten, or quarantined. No current full-corpus scan was performed.

## 1. Historical authority and scope

The original Morrow conversation is `6a9ee7ca-d340-83ea-b99d-6a3097429f36`, current raw export blob `ee394b446b2e36d35fd1e5ecd004685c0422457b`.

Direct user-role source messages establish:
- Team Archivist / broad-corpus appraisal remit: `402ade01-7116-4efb-9b14-31e477754458`, 2026-09-08T03:25:36.187Z.
- Direct theory stop: `934e87de-4e61-4622-a0ea-e5047aa235c6`, 2026-09-13T00:11:10.939Z.
- Later trial invitation: `99ae959b-fbeb-4c1e-9326-a6723c2b9557`, 2026-09-13T15:31:22.757Z.

The trial permits source custody, chronology, provenance, comparison and bounded source checking; it does not expressly revoke the theory stop. No standalone signed Morrow specialist charter was found. This report is source-custody only: no theory integration, equation correction, physical calculation/prediction, Lean theory proof, paper work, or BEDROCK promotion.

## 2. Scanner run and artifact

- Workflow: `.github/workflows/superset-conversation-duplicate-scan.yml`, blob `9bc8211e6281614c843debc499f29ced2f6dc6ec`.
- Scanner: `WORKSPACES/COMMON/scripts/find_superset_conversation_duplicates.py`, blob `343da1678c94d36fc98bd33ede5676211cd53c7c`.
- Run [#34776110687](https://github.com/Satobloc/HsH/actions/runs/34776110687): push event, head `88b947ac804bb716e91d36c6c1b89cdf061debe0`, completed SUCCESS.
- Job `103774400596`: SUCCESS; checkout, Python setup, scan, report display and artifact upload all succeeded.
- Artifact `superset-conversation-duplicate-scan`, ID `10324115535`, 5,713 bytes, created 2026-09-13T18:56:08Z, not expired at readback.
- GitHub artifact digest and independent ZIP SHA-256: `66c0bed61c3307d4fcc76656fcc247c21a476c55f3853c1d1e3d89cba1b78059`.
- Contents:
  - `superset_duplicate_candidates.json`: 32,648 bytes; SHA-256 `e14f94a88d8bf5eab937c1e4956792bcfe9a09255b8a4ea4adc65ddbd4dce48f`.
  - `superset_duplicate_report.md`: 18,966 bytes; SHA-256 `9277d1cd82cb7fd80c0811b83470bb11cf4e67d254d61a6471e6262d87dd31b6`.
- Report counts: 386 raw files scanned, 386 parsed conversations, 35 prefix candidates, 0 parse errors.

The workflow uploads the outputs as an Actions artifact; it does not commit them. Therefore `COMMITTED_OUTPUT_NOT_ESTABLISHED` remains correct. The later regression test file `tests/test_superset_conversation_duplicates.py` was absent at the run head and is present only on current main; the workflow has no test step. This run verifies scanner execution, not execution of those later tests.

## 3. Current-main source comparison

The comparison used the complete current-main tree at prewrite commit `0d81020258aaf4e4cf148ff2151180be6f9f2e1a`, root tree `6c3e545cfea6e77cd8c8ba1fe6e046bce11c2e89`, `truncated=false`.

All five exact source paths are present:

| Snapshot | Mapping nodes | Message-bearing nodes | Bytes | Git blob |
|---|---:|---:|---:|---|
| SAT_CONVOS_7 raw | 107 | 106 | 375,125 | `342b50c3927c3466783b091234647f338990a113` |
| SAT_CONVOS_7 raw (1) | 117 | 116 | 403,152 | `e32873cd17c1d96003dced0310ebf4d3cd954d07` |
| SAT_CONVOS_7 raw (2) | 175 | 174 | 677,793 | `d0bb8335307b21e6637deed52338e3f31d0199df` |
| Scanner's 2026-09-13 preferred superset | 465 | 464 | 1,752,700 | `362075c5e32ec9e97579bd1de58fba7f612cb6bb` |
| Later current export in SAT_CONVOS_18 | 697 | 696 | 3,017,953 | `ee394b446b2e36d35fd1e5ecd004685c0422457b` |

All identify conversation `6a9ee7ca-d340-83ea-b99d-6a3097429f36`. These are snapshots of one conversation, not independent witnesses.

The scanner's canonical comparison fields were independently reproduced: author role/name, entire content object, recipient, channel and create_time, with object-key order normalized.

| Smaller candidate | Message IDs | Missing in current 696-message export | Changed canonical payloads |
|---|---:|---:|---:|
| 106-message snapshot | 106 | 0 | 0 |
| 116-message snapshot | 116 | 0 | 0 |
| 174-message snapshot | 174 | 0 | 0 |

The 464-message snapshot has all 464 message IDs in the 696-message export, but one canonical assistant payload differs: `d3d1d7f6-a5d9-4881-b795-c9c4eaa6dcde`. Its ID set is included, but it is not a full content-preserving prefix. The three smaller candidate payload sets are unaffected and remain exact matches to the 696-message export.

## 4. Updated disposition

The later 697-node export is the verified current comparison target for the three smaller candidates. The old 464-message preferred superset is historical and is not the newest target.

All three remain `SUPERFLUOUS-PREFIX-CANDIDATE`, not authorized quarantine targets. Index, link, tag, ownership and point-of-use checks remain outstanding. No quarantine, deletion, move or source rewrite is authorized or performed.

The Morrow Source Identity Gate received append-only Layer 24 in commit `074e9078b4cadbf7191f57ea0c8e0fb90d6abe72`, blob `ed3e1bf0b347dc9edce58e666461ba283d8ae6ed`. Independent fetch readback matched that blob exactly. Layer 24 supersedes Layer 16's `RUN_ARTIFACT_UNVERIFIED` status for run #34776110687, but preserves `COMMITTED_OUTPUT_NOT_ESTABLISHED`.

## 5. Limits and next cursor

- This is a historical 386-file scan, not a current full-corpus scan.
- The scanner's later regression tests were not run by this workflow.
- The three candidate pairs have not undergone point-of-use/index/tag review.
- No private HSH_RESOURCES payload was opened; no Mersearch request was made because this is a known-artifact/source follow-up and all four canonical lanes remain occupied/requested.
- Morrow's BOOT, CURRENT_WORK and TRIAL_CHECKPOINT still point to h1138; source-gate layers are newer. No worker-local pointer or inbox write was made under the active P0 interlock.
- P0 remains FAIL/HOLD: the latest Tern control record reports discovery stale by eight commits, raw-source reader-policy failure, live routes not observed, and release not authorized. No discovery refresh or P0 action was made.

**Next operation:** audit index/link/tag/point-of-use references for the three smaller snapshots against the current 697-node source. Preserve all originals and do not quarantine until each candidate's live references and ownership are resolved. Update Morrow's worker-local continuity pointers only when the P0 interlock permits.

No task, ID, schedule, phase, ownership, or task-count change occurred. No direct-thread delivery, authenticated Morrow instance participation, new ChatGPT conversation creation, Kestrel assignment, or cross-thread acknowledgment is claimed.
