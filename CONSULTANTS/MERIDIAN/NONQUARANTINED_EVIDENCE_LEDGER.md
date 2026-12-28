# MERIDIAN — Non-Quarantined Evidence Ledger

This ledger contains only material safe to retain in the repository. It deliberately excludes quarantined-source names, contents, metadata, paraphrases, and derived conclusions.

## E-001 — Repository authority hierarchy

**Proposition:** Developmental conversation/source records are primary historical evidence but are not automatically current theory; synthesis, ledgers, audits, formalization, generated outputs, indexes, and workspaces each have distinct authority roles.

**Source:** `ARCHITECTURE.md`.

**Evidence type:** Direct repository governance document.

**Implication for this review:** Claims must be checked against the appropriate source layer. Generated indexes and formalization artifacts cannot substitute for primary-source provenance or physical validation.

**Confidence:** High for repository procedure; not a theory claim.

## E-002 — Public/private evidence boundary

**Proposition:** The public HsH repository and historical SAT archive may cross-link directly; the private resource warehouse is a reference source whose externally usable results should be carried forward as original-source citations, attributed extracts, or sourced summaries rather than private-path dependencies.

**Source:** `ARCHITECTURE.md`; `HSH_RESOURCES/!_HSH_RESOURCES_INDEX.md`.

**Evidence type:** Direct repository governance and source-index documents.

**Implication for this review:** Any eventual consultant memo intended for public use should cite the underlying external literature rather than relying on private repository paths.

**Confidence:** High for repository procedure.

## E-003 — Expanded library status

**Proposition:** Inclusion in the expanded SAT/H(s)H library means selected for discovery and future audit, not endorsed or mathematically validated.

**Source:** `LIBRARY.md`.

**Evidence type:** Direct library-routing document.

**Implication for this review:** Library prominence is not evidence of claim maturity. Individual sources still require direct reading and provenance checking.

**Confidence:** High for repository procedure.

## E-004 — External-source catalog status

**Proposition:** The private resource index distinguishes reviewed, provisional machine-indexed, and excluded records; subject tags are navigation aids rather than theory claims, and raw sources remain canonical over derived tools/indexes.

**Source:** `HSH_RESOURCES/!_HSH_RESOURCES_INDEX.md`.

**Evidence type:** Direct source-index documentation.

**Implication for this review:** Bibliographic identity and topical tagging must not be confused with substantive verification of a paper's relevance or correctness.

**Confidence:** High for repository procedure.

## E-005 — Current integration halt

**Proposition:** The repository's current integration checkpoint records an explicit halt of the prior integration lane and removes its generated theory/comparison/prediction/paper artifacts from controlling authority.

**Source:** `checkpoints/CURRENT.md`.

**Evidence type:** Direct current-control document.

**Implication for this review:** MERIDIAN will not inherit conclusions from that halted lane. Relevant questions must be reconstructed from primary material and independently checked sources.

**Confidence:** High for current repository control state.


## E-006 — GW250207 event-version detector and strain-source distinction

**Proposition:** The same named event is represented by distinct GWOSC event versions. The O4_Discovery_Papers v1 record lists H1/L1/V1 and exposes direct event-page HDF/GWF strain links; the GWTC-6.0 v2 event record lists L1/V1. The v1 and v2 detector lists and PE/SNR products must not be silently combined.

**Sources:** GWOSC v1 event page (2025-02-07 event; event GPS 1422964623.3): https://gwosc.org/eventapi/html/O4_Discovery_Papers/GW250207_115645/v1/ ; GWTC-6.0 v2 event API: https://gwosc.org/api/v2/event-versions/GW250207_115645-v2?format=api ; O4c 16 kHz and 4 kHz checksum manifests.

**Evidence type:** Direct event-version pages and checksum manifests. File locators and MD5 values are source-listed; no local binary was retrieved or checksum-verified.

**Implication:** Use the v1 H1/L1/V1 event release for the three-detector calibration-paper data lineage; preserve the v2 catalog detector set separately. A zero-row early-release API response does not negate the v1 page's direct file links.

**Confidence:** High for source/version identity and listed locators; binary integrity and waveform reanalysis remain unverified.

## E-007 — GW250207 astrophysical calibration is GR-waveform-conditioned

**Proposition:** The published GW250207 H1 calibration inference is jointly estimated with source parameters under an assumed GR waveform. The companion data release explicitly states that there is no in-situ H1 calibration prior for GW250207; a wide, uninformative prior is used.

**Sources:** LIGO-P2500565-v11, “GW240925 and GW250207: Astrophysical Calibration of Gravitational-wave Detectors,” PRL 137, 071401 (published 2026-08-13), DOI https://doi.org/10.1103/gzrj-mwv3 ; Zenodo record 10.5281/zenodo.18600070, including cal_env.tar.gz.

**Evidence type:** Published collaboration analysis and its companion data-release metadata.

**Implication:** The inferred H1 calibration posterior is not independent calibration evidence for an alternative waveform theory. Any H(s)H comparison must jointly specify source-waveform and calibration-nuisance treatment, and distinguish calibration assumptions from independent detector measurements.

**Confidence:** High for the published analysis assumptions and stated absence of an in-situ GW250207 H1 prior; no independent numerical reproduction performed.


## E-008 — GW250207 calibration-uncertainty treatment in published deviation analyses

**Proposition:** The GW250207 astrophysical-calibration paper uses in-situ calibration priors for L1/V1 and a wide, uninformative H1 prior. Its companion release includes FTI and TIGER parameterized-deviation analyses for GW250207 under both no-calibration and wide-calibration cases. The paper reports mild biases when calibration uncertainty is neglected and states that wide priors mitigate the risk of falsely identifying GR violations.

**Sources:** PRL 137, 071401 (2026), DOI https://doi.org/10.1103/gzrj-mwv3; Zenodo record 10.5281/zenodo.18600070; especially the calibration discussion and FTI/TIGER release descriptions.

**Evidence type:** Published collaboration analysis and its versioned companion data release.

**Implication:** The paper provides a useful calibration-aware parameterized-GR-deviation baseline, but not an H(s)H waveform test. The H1 calibration posterior remains conditional on the assumed GR signal model. Any H(s)H comparison must specify its own source-waveform/calibration joint inference and distinguish the published FTI/TIGER baselines from an independent prediction.

**Confidence:** High for the stated priors and released analysis variants; no independent numerical reproduction or binary inspection performed.
