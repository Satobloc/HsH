# GWTC-6.0 source-map correction — GW250207 event-version detector list

**Correction to:** `meridian-h1781-s15-gwtc60-o4c-strain-source-20261224t0524z-001`  
**Scope:** event-version provenance only; no change to the broader O4c data-release findings.

## Verified distinction

The earlier source map stated that the current GWTC-6.0 `GW250207_115645-v2` record lists H1, L1 and V1. The current GWOSC API record for that exact event version instead lists **L1 and V1**.

The older `O4_Discovery_Papers` `GW250207_115645-v1` record lists **H1, L1 and V1**. The O4 discovery-paper data documentation also describes the v1 strain package with all three detectors.

These are different catalog/event versions. The detector list must not be carried from v1 into v2.

Sources:
- GWTC-6.0 v2 event record: https://gwosc.org/api/v2/event-versions/GW250207_115645-v2?format=api
- O4 Discovery Papers v1 event record: https://gwosc.org/api/v2/event-versions/GW250207_115645-v1?format=api
- O4 discovery-paper data documentation: https://gwosc.org/o4_eventdata_docs/
- GWTC-6.0 event API catalogue search: https://gwosc.org/api/v2/event-versions?format=api&include-default-parameters=true&min-network-matched-filter-snr=15

## Consequence

For a reproducible event analysis, use the detector set attached to the exact event-version record and then verify the linked strain-file list and segment/data-quality products. Do not assume that a historical event-data page and the latest cumulative catalog version expose identical detector sets, parameter-estimation runs or SNR definitions.

No strain data were downloaded or analyzed in this correction. No physical calculation, H(s)H prediction, Lean execution or theory claim is added.

**Epistemic status:** source/version correction from live GWOSC API records; not an independent measurement.
