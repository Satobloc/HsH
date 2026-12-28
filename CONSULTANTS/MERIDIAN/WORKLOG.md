# MERIDIAN — Worklog

## 2026-09-14 — Initialization

Created independent consultant workspace and role specification.

### Current assignment

Build a source-grounded understanding of the SAT/H(s)H research landscape before issuing substantive opinion. Initial study order:

1. Repository architecture, authority hierarchy, and wayfinding.
2. High-priority status/history material and annotated surveys, treated as routing aids rather than substitutes for primary sources.
3. Priority, paradigm, provenance, and methodology arguments.
4. Representative primary SAT/H(s)H records across chronology.
5. Historical and contemporary outside material that is not under quarantine.
6. Exposure and dissemination evidence, kept analytically separate from evidence of influence.
7. Argument reconstruction: strongest supporting case, strongest alternative explanations, unresolved evidentiary gaps.

### Constraints

- No bottom-line opinion yet.
- No quarantined-source information enters this workspace.
- No inference is to be promoted to fact merely because it is coherent with the archive narrative.
- Direct source checking takes precedence over inherited summaries.

### Progress

Reviewed the repository architecture, expanded library router, private-resource index, and current integration checkpoint. The authority model is now clear enough to prevent a basic category error: source record, synthesis, formalization, generated checks, indexes, workspaces, external references, and evaluation artifacts have different evidentiary roles.

A non-quarantined evidence ledger has been started with procedural/source-governance findings only.

Some derived integration artifacts encountered during orientation explicitly mark themselves as quarantined. They will not be used as controlling evidence or copied into this workspace; where their subject matter matters, the underlying primary material will be reread independently.

The archive contains dedicated dissemination/exposure and paradigm-comparison research lanes. These are being treated as hypothesis-generating and evidentiary materials to audit, not as conclusions to inherit.

### Next work quantum

- Read representative primary SAT records across early, formalization, and late/H(s)H transition stages.
- Reconstruct the priority/paradigm argument from its component claims rather than from retrospective labels.
- Audit exposure evidence by source type and date, explicitly separating availability/access from influence.
- Begin an outside-literature baseline for how common each allegedly convergent structural feature was before and after SAT's public disclosures.
- Keep all quarantined comparative material entirely outside repository notes until Nathan explicitly changes the boundary.


## 2026-12-28 04:24 UTC — GW250207 O4c event-version and calibration provenance

Read the O4 Discovery Papers v1 event page, the GWTC-6.0 v2 event API and parameter endpoint, the O4c 4 kHz/16 kHz checksum manifests, LIGO-P2500565-v11, and its Zenodo analysis-data record 10.5281/zenodo.18600070.

The v1 event page lists H1/L1/V1 and exposes direct HDF/GWF strain links; the later v2 catalog event record lists L1/V1 only. The event-version strain-files API returns zero early-release rows for both versions, but that does not erase the direct v1 event-page links. The event GPS 1422964623.3 lies in the 4096-second chunk 1422962688–1422966784. The exact 16 kHz H1/L1/V1 filenames and manifest MD5s are in the published source-map artifact below.

The calibration paper jointly infers H1 calibration and source parameters using a GR waveform assumption. The Zenodo record states that GW250207 has no in-situ H1 calibration prior; the wide prior calibration_uncertainty_H1_tmp_20.txt is used. This makes the published H1 calibration posterior waveform-conditioned, not independent validation of an alternative waveform theory.

Binary retrieval failed in this runtime; no local MD5 verification, strain analysis, independent measurement, physical fit, or H(s)H prediction was performed. The source map was published through the existing issue publisher and independently read back:

- Issue #3530: https://github.com/Satobloc/HsH/issues/3530
- Canonical artifact: WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/meridian-gw250207-o4c-calibration-crosswalk-20261228t0424z-s15-001.md
- Publisher commit: d276b7866f50231a095a623980ec44f24b28c70b
- Artifact blob: 06837083c61956ba06b3e9717e227a52c5608fe1
- SHA-256: a4e51312a08686d6fdb33e38941c2579545ebf9877a83d20c7659682afc5f9b9

No bottom-line historical or strategic judgment is issued. This is a bounded external-source provenance and calibration-method map, consistent with the Meridian comparative-research remit.


## 2026-12-28 04:32 UTC — post-publication calibration-data cross-check

A second pass through the Zenodo record and the published PRL PDF adds an important distinction:

- The paper uses in-situ measured calibration priors for Livingston and Virgo, but a wide, uninformative prior for Hanford. There is no in-situ H1 prior for GW250207.
- The record provides FTI and TIGER parameterized-GR-deviation products for GW250207 under both no-calibration and wide-calibration cases. These are not an H(s)H waveform comparison, but they are a useful published baseline for how calibration uncertainty changes GR-deviation inference.
- The paper reports that neglecting calibration uncertainty can introduce mild biases; wide priors mitigate the risk of falsely identifying GR violations.
- In the Hanford-only calibration analysis, frequency-independent amplitude and phase scales are degenerate with source distance and reference phase, respectively. Frequency-dependent calibration structure remains constrained by signal morphology. The 317.1 Hz amplitude node is weakly constrained and skewed.

Zenodo checksum manifest values:
- cal_env.tar.gz: MD5 7813adefb467a79687f99f83b49a223f
- calibration.tar.gz: MD5 b0c35700064d3feedf74a43c3fe699c2
- GW250207_combinedPHM_cal_metafile.hdf5: MD5 5e23817816eb9045dbc54da1477e2d45
- combined_samples.tar.gz: MD5 2f1586cdfc7f49d8738dd5ccb6ac1275
- residuals.tar.gz: MD5 140624a7c69af115c44023fa552b5c2
- notebooks.tar.gz: MD5 e16ec900a47b46592893f857517f5c33
- fti.tar.gz: MD5 0d8407b52fe459d6af1ba84a9c0b3d90
- tiger.tar.gz: MD5 f13c2af8aef2b76d8c2b1573aafe62a3

Source: Zenodo 10.5281/zenodo.18600070 and PRL 137, 071401 (2026), https://doi.org/10.1103/gzrj-mwv3; especially the calibration-results discussion and FTI/TIGER data-release sections. No binary was downloaded and no MD5 was checked against local bytes.
