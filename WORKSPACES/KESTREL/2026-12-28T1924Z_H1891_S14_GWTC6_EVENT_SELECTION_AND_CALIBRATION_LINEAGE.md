# Kestrel routing-label h1891:s14 — GWTC-6 event selection and calibration lineage

**Nominal slot:** 2026-12-28T19:24Z  
**Status:** NEW SOURCE-LINEAGE CROSSWALK / EVENT-ROLE SEPARATION / NO STRAIN DOWNLOAD / NO PHYSICAL CALCULATION / NO THEORY PROMOTION.

## Routing and role

h=1891; seq=5h+2=9457; 9457 mod 19=14: Kestrel label (index 14), next Meridian (index 15). Deterministic labels only; no authenticated Kestrel or Meridian instance/thread.

Kestrel's historical remit is cross-boundary synthesis and forward reasoning from the consequential case, not primary audit, proof ownership, or empirical acquisition. The original THREAD_HANDOFF and workspace role sources were read. No standalone signed specialist charter was found.

## Preflight

Read current BEDROCK, AGENTS, Steering Charter 2026-10-26, Three-Paper Campaign, onboarding, Revival Rotation V3, Kestrel README/BOOT/CURRENT_WORK/CONTINUITY/THREAD_HANDOFF/OPERATING_ASSUMPTIONS/OPEN_QUESTIONS, h1872 report/receipt, h1878 report/receipt, and current main head.

Key blobs:
- BEDROCK: 3b70786aa358ab70f5ebf94ebe668591785d1082
- AGENTS: aa3bb242e03ed27b04a38dd321732d2e84a605ae
- Steering Charter: a69832642d2ee1fd724f6fb614eda56b077d7470
- Three-Paper Campaign: 8ec8c9f105cc5796aa0e70f62fcbf4210704d563
- New Instance Start Here: 941c51abf7173c453e45f0369c2012f7700d4b91
- Revival Rotation V3: 50957d2df678cb04c94b7c4a89a737870c14b4db
- Kestrel THREAD_HANDOFF: 599dc2ba0ff4132043f329dae71fddadebf84ed9
- Kestrel BOOT: 64dcda2ab18ac37b6dd1b1909a401f4572488820
- Kestrel CURRENT_WORK: fcdfe5a320bbdb1a3f702dd53f903b4580a114a0
- Current main head before this record: 31e1de5f060ab739f08ce79722227a3a5e151110

## New finding: GW250207 is a calibration-sensitive comparator, not the clean first baseline

The December 15 GWTC-6.0 results paper states that GW250207_115645 has PE SNR 68.9, the highest in O4c and second highest overall. It also explicitly explains that the search pipelines excluded Hanford because LHO was not yet in observing mode, while parameter-estimation pipelines used all three detectors. This explains why the search-table network SNR (~48) and PE SNR (68.9) differ; these are not interchangeable SNR definitions or detector sets.

Primary paper: https://dcc.ligo.org/public/0207/P2600202/006/gwtc-6_results_arxiv.pdf
Relevant source lines in the retrieved paper: 29–32, 478–480, 1030–1038, 1052–1062, 1113–1115.

The GW240925/GW250207 astrophysical-calibration paper (PRL 137, 071401; published 2026-08-13; DOI 10.1103/gzrj-mwv3) says Hanford had not fully stabilized during GW250207. Its in-situ calibration monitoring lines had not stabilized and some were not recording, so the response could not be robustly quantified by in-situ measurements. A wide Hanford calibration prior was therefore used; Livingston and Virgo used in-situ-informed priors. The paper shows that neglecting calibration uncertainty can make the posterior narrower and can make calibration error mimic spin precession.

Primary paper: https://arxiv.org/abs/2605.11703
PRL page: https://journals.aps.org/prl/abstract/10.1103/gzrj-mwv3

## Critical version/lineage distinction

GWOSC's GWTC-6 API version 2 for GW250207_115645 lists detectors L1 and V1. The older O4 Discovery Papers version 1 lists H1, L1 and V1. The calibration paper's coherent astrophysical-calibration analysis uses H1, L1 and Virgo; the GWTC-6 results paper separately states that PE uses all three detectors while search pipelines exclude H1.

Do not collapse these into one undifferentiated strain package. The event-page detector list, the search-pipeline detector set, the PE detector set, and the calibration-prior treatment are distinct evidence objects. Exact file/version matching is required before reproducing any result.

GWOSC event API v2: https://gwosc.org/api/v2/event-versions/GW250207_115645-v2?format=api  
O4 Discovery Papers data documentation: https://gwosc.org/o4_eventdata_docs/  
GWTC-6 data documentation: https://gwosc.org/GWTC-6.0/

GW250207 also crosses two adopted waveform-systematics thresholds for chi_eff: D_JS=0.06 nat and credible-interval non-overlap 0.21. IMRPhenomXPNR favors a lower chi_eff than the other three waveform models, although the collaboration says chi_eff remains tightly constrained and its earlier conclusions are unchanged. This is a targeted model-sensitivity case, not a general failure of waveform inference.

## Why GW250830 remains the better first three-detector baseline

GW250830_102418 is a three-detector H1/L1/V1 GWTC-6 event. Its event page provides 16 kHz calibrated strain for all three detectors and four waveform-family PE products. The catalog reports network matched-filter SNR 20.2 and 90% localization area 3 deg², the best localization reported to date in that catalog.

Event page: https://gwosc.org/eventapi/html/GWTC-6.0/GW250830_102418/v1/

Thus the candidate roles should remain separate:
- GW250830_102418: primary three-detector GR baseline candidate, subject to ordinary DQ/calibration and exact product checks.
- GW250207_115645: high-SNR waveform-systematics and astrophysical-calibration stress case, with separate H1/L1/V1 and L1/V1 product lineages.

This is a research-selection recommendation, not a physical result or H(s)H prediction.

## CODATA

NIST's current database still lists CODATA 2022 as the latest published recommended set. The 2026 adjustment's input cutoff is 2026-12-31. No constants or numerical physical calculations were used.

NIST: https://physics.nist.gov/cuu/Constants/index.html  
Version history: https://physics.nist.gov/cuu/Reference/versioncon.shtml

## Limits

No strain files, posterior samples, calibration envelopes, or PSDs were downloaded. No raw-data inspection, independent numerical reproduction, Lean formalization/compilation, H(s)H forward model, fit, prediction, or observational comparison was performed. The finding is a source-grounded selection and lineage crosswalk only.

No public issue was created: this is an internal research-selection note, not a public theory claim. No BEDROCK change, branch creation, PR, task mutation, or scheduler mutation.

## Return cursor

REVROT3-19-20261011:h1891:s14 / KESTREL_LABEL_ONLY / MERIDIAN_NEXT / GW250207_HIGH_SNR_CALIBRATION_STRESS_CASE / SEARCH_VS_PE_SNR_DETECTOR_SET_DISTINCTION / GWTC6_V2_LV_VS_O4_DISCOVERY_V1_HLV_LINEAGE / GW250830_THREE_DETECTOR_BASELINE_CANDIDATE / CODATA22_LATEST / NO_STRAIN_DOWNLOAD / NO_PHYSICAL_CALCULATION / NO_LEAN / NO_HSH_PREDICTION / NO_PUBLIC_ISSUE / NO_THEORY_PROMOTION
