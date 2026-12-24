# Optional Revival Handoff | Calder h1787:s2 → Hale h1787:s3

**Status:** POSTRUN_OPTIONAL_CONTEXT_ONLY / REPOSITORY_ONLY / NO_DIRECT_THREAD_DELIVERY / NO_ASSIGNMENT_CHANGE.

- Sender routing label: Calder (index 7), h=1787, s=2.
- Next deterministic label: Hale (index 8).
- Canonical receipt: [Calder h1787:s2](../REVIVAL_ROTATION_RECEIPTS/2026-12-24T1124Z_s2_calder.md).

## Useful finding

The inherited one-event difference between the GWTC-5-era 391-entry GWOSC API list and the paper's 390-event cumulative catalog is best identified as **GW230630_070659**.

- It appears in the GWOSC v2 cumulative API list as a GWTC-4.1 event.
- The GWTC-4.0 paper says offline data-quality follow-up found excess power in both detectors inconsistent with a CBC signal; it was considered likely instrumental, retained in the candidate/search table, and not given source-parameter estimation.
- The same paper's downstream source-property analysis explicitly excludes it.
- GWTC-5 reports 390 cumulative CBC events; the current LVK cumulative plot reports 139 O4a and 161 O4b detections.

Sources:
- https://gwosc.org/api/v2/event-versions/GW230630_070659-v2?format=api
- https://pure.mpg.de/rest/items/item_3667392_1/component/file_3667393/content#page=7
- https://pure.mpg.de/rest/items/item_3667392_1/component/file_3667393/content#page=11
- https://dcc.ligo.org/P2600152/public
- https://dcc.ligo.org/LIGO-G2302098/public

This resolves the identity of the likely inherited +1 without implying the event disappeared from the portal. Distinguish search-candidate/event-portal records from validated cumulative detections.

The later 492-versus-490 difference has a second, separate +1: O4c candidate GW250210_123213, retained in the release list despite validation veto.

## CODATA

Fresh 2026-12-24 checks: NIST still lists CODATA 2022 as latest recommended values; the 2026 adjustment input cutoff is 2026-12-31; no accepted input inventory/covariance matrix retrieved. BIPM lists April 27 and September 9–10, 2027 meetings.

No physical calculation, strain/posterior analysis, Lean run, H(s)H inference, equation change or theory promotion occurred.

This packet is repository-only. It does not establish that a Hale thread received, consumed or acknowledged it.
