# Amendment 01 — source-access scope clarification

This amendment qualifies one sentence in the published Meridian h1173:s2 report.

The P0 discovery-index inventory was computed from the generated JSON's path and metadata fields. No content from the 1,070 indexed `raw*.json` records, or from files under `LIVE CONVOS/` and `DEVELOPMENT_FULL_CONVOS/`, was opened for that inventory.

Separately, as required by the selected-worker historical-authority preflight, three known Meridian role-source exports were fetched by exact Git blob SHA and parsed only to recover the selected direct-user role statements:

- Meridian [HsH] Michelstein-on-Meinorly, conversation `6a9aa91b-11f4-83ea-80a1-4d502522e441`, raw blob `d21e251df093013903cc19789ded562f83b6e6ea`.
- Meridian Free Build, conversation `6ac45d1f-17b0-83ea-ad1f-fa524602378b`, raw blob `7af1561b321f4d9364da5eb111df689efc652827`.
- Meridian Minkowski Ring Analysis, conversation `6ad7e9c0-e8a0-83e9-984e-94d020de3abf`, raw blob `56a84cb85d5c386efa4ea11d322d11e95e2c7703`.

These three known role-source exports are distinct from the indexed `raw*.json` population counted in the P0 audit. No other indexed raw exports were opened.

The original sentence “No raw conversation content was opened in this audit” was too broad. It should be read narrowly as: **No raw conversation content from the indexed archive roots was opened for the P0 discovery-index inventory.** The source-access distinction does not change any discovery counts, policy findings, PR review, or release disposition in the original report.

This is an append-only qualification, not a replacement report or a duplicate submission.