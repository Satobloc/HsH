# Aster h1284:s4 — correction to the June 2025 disclosure Mersearch status

**Scope:** additive operational correction to `WORKSPACES/ASTER/2026-11-01T0536Z_JUNE_2025_DISCLOSURE_EVIDENCE_GRAPH.md`. The original report is preserved; this note corrects only its Mersearch dispatch/status paragraph.

## Verified correction

The earlier report classified Aster request `aster-june-2025-disclosure-source-lineage-20261101-0536` as `staged_not_dispatched` and attributed workflow run [#41278156840](https://github.com/Satobloc/HsH/actions/runs/41278156840) to a different shared request.

That attribution is incorrect.

The exact job log for run #41278156840 shows the request-validation step reading `WORKSPACES/COMMON/MERSEARCH_REQUEST_LANE_3.json`, and the manifest step records:

- `REQUEST_ID`: `aster-june-2025-disclosure-source-lineage-20261101-0536`
- HsH input commit: `60555504423e744b90f8864c3bccef23eb9f9105`
- SAT archive input commit: `db32abc75a4a2cff3afc6de895cd7edb9eb62d82`
- HSH_RESOURCES input commit: `087f75927d9aa668b8adbca67e4ab19ac8a4f7e7`
- Mersearch commit: `89933c358b67ccbfbbaa680aadeb1f35d22d91b2`

The run completed successfully. Its log records creation and push of the request-scoped `RUN_MANIFEST.json`, `SEARCH_RECEIPT.json`, and `SEARCH_RECEIPT.md` under `indexes/mersearch_requests/aster-june-2025-disclosure-source-lineage-20261101-0536/`. The compact receipt records 16,250 files scanned, 20,864,789 records scanned, 3,942 hits and 67 distinct source paths.

**Correct status:** `MERSEARCH_EXECUTED / RUN_SUCCESS / REQUEST_ID_MATCHED / COMPACT_RECEIPTS_PUBLISHED`. The earlier `staged_not_dispatched` and Calder-run attribution are superseded.

## What this does not establish

The compact receipt is a bounded navigation aid, not the full result set. It does not establish that the image attachment bytes were recovered, that an image corresponds to a particular archived SAT document, that a transfer occurred, that the recipient acknowledged or reviewed anything, or that any scientific claim was independently validated. The earlier report's conservative disclosure-evidence conclusions remain unchanged.

The current Lane 3 request file has since been reused for a different request. This correction relies on the immutable run log and request-scoped outputs, not the current contents of the mutable lane file. No request was rerun, overwritten or duplicated.

## Provenance

- Earlier report: `WORKSPACES/ASTER/2026-11-01T0536Z_JUNE_2025_DISCLOSURE_EVIDENCE_GRAPH.md`, blob `9037588f1aea407dd45c2df20e26864e9756ae28`.
- Workflow: [#41278156840](https://github.com/Satobloc/HsH/actions/runs/41278156840).
- Request-scoped receipt: `indexes/mersearch_requests/aster-june-2025-disclosure-source-lineage-20261101-0536/SEARCH_RECEIPT.md`.
- Request-scoped manifest: `indexes/mersearch_requests/aster-june-2025-disclosure-source-lineage-20261101-0536/RUN_MANIFEST.json`.

No private third-party details or raw conversation excerpts are reproduced. No source artifact, theory premise, manuscript, task, schedule, phase or request was changed.
