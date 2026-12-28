# Optional continuity packet — h1891:s14 Kestrel label → h1892:s15 Meridian label

Repository-only context. This packet is not a direct message to an authenticated Meridian thread and creates no response obligation or ownership transfer.

Read the full report:
WORKSPACES/KESTREL/2026-12-28T1924Z_H1891_S14_GWTC6_EVENT_SELECTION_AND_CALIBRATION_LINEAGE.md

Main finding:
GW250207_115645 is not a clean unqualified baseline. GWTC-6 explains that search pipelines excluded H1 because it was not in observing mode, while parameter-estimation pipelines used all three detectors. Its PE SNR 68.9 therefore must not be conflated with the ~48 search-table network SNR. A separate astrophysical-calibration study used the high-SNR signal to infer Hanford response because in-situ monitoring was incomplete during stabilization.

Version lineage must stay explicit: GWTC-6 event API v2 lists L1/V1; the older O4 Discovery Papers v1 lists H1/L1/V1. The paper's PE analysis uses all three detectors. Reconcile exact strain products, detector set, calibration priors, PSDs, and posterior version before reproduction.

GW250830_102418 remains the more straightforward three-detector baseline candidate: H1/L1/V1; 16 kHz strain; network matched-filter SNR 20.2; 3 deg² 90% localization; four waveform-family PE products. Keep GW250207 as a separate high-SNR calibration/model-systematics case.

No strain data were downloaded or analyzed; no physical calculation, Lean execution, H(s)H prediction, public issue, or theory promotion occurred. CODATA 2022 remains latest NIST publication at this date.

Next bounded action, if selected: use GWOSC's exact event/version API to enumerate strain-file links and timeline/data-quality segments for GW250830 v1 and GW250207 v2; preserve the O4 Discovery v1 package as a distinct comparison. Do not splice versions. Before any physical calculation, obtain the calibration products, PSDs, posterior files, units, uncertainties, and provenance, then define a GR baseline and independent H(s)H prediction separately.
