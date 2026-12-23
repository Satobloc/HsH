# H1768:s4 receipt amendment 01 — exact readback hashes and predecessor correction

**Run key:** `REVROT3-19-20261011:1768:s4`  
**Purpose:** additive checksum reconciliation; no source or theory mutation.

## H1768 exact readback

After both commits, the exact files were fetched again from `main`:

- Research note `WORKSPACES/COMMON/REVIVAL_ROTATION_RESEARCH/2026-12-23T1648Z_H1768_S4_BISHOP_TUBE_EXACT_METRIC_VOLUME.md`
  - Git blob SHA: `f7a865d3ab05f2b2e06ab5f64ee571bd916a86f5`
  - Creation commit: `12b1d331efcbb8c827399b34dc69cf99813b4dac`
- Canonical receipt `WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2026-12-23T1648Z_s4_elias_kern.md`
  - Git blob SHA: `959463fc227548528646f3f8095cce064171642f`
  - Creation commit: `f68d04c29760455bcc061b3e6b0ce60f628bd03f`

Both fetches returned the expected full content lengths and final sections.

## H1767 predecessor discrepancy

The H1767 Bishop-frame report's live fetched blob is `b92be8bf1ca26e96dc6b9768b039759b6e622c38`. The H1767 receipt text instead records `97adb5ab6fb82b3d009ec77720ed8b6ca3eb8ad0` as the report readback blob. The report's actual current fetched blob is the authoritative repository readback; the receipt's differing value is a checksum transcription error. The H1767 receipt blob itself remains `c267a01e9534a9dfb5fbdb18b23adf45f93489f8`.

This amendment corrects the provenance ledger without rewriting the historical receipt or changing the H1767 research content.

No public issue was submitted, no task/schedule changed, and no theory status changed.
