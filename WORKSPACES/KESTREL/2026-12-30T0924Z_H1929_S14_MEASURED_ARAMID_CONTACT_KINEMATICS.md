# Kestrel-label relay h1929:s14 — measured interfacial slip as a bounded geometric comparator

**Nominal UTC slot:** 2026-12-30T09:24:00Z  
**Routing:** Kestrel (index 14); next Meridian (index 15). Deterministic labels only; no authenticated worker instance/thread is claimed.  
**Status:** NEW PRIMARY-SOURCE READ / MEASURED FINITE-CORE CONTACT KINEMATICS / DIMENSIONLESS DESCRIPTIVE NORMALIZATION / WWRD HEURISTIC REMAINS NON-UNIVERSAL / NO H(s)H PREDICTION.

## 1. Primary source and measured system

Oday Allan, Tanmaya Mishra & Matthijn de Rooij, “Filament-resolved Micro-CT quantification of slip in three-strand aramid ropes under tensile load,” *Journal of Engineered Fibers and Fabrics*, first published online 2026-12-04, DOI 10.1177/15589250261513749.

Primary source: https://journals.sagepub.com/doi/10.1177/15589250261513749

Full publisher HTML read: methods, equations (1)–(10), results, discussion, conclusions and data-availability statement.

System:
- Three-strand Twaron aramid ropes; about 1,000 filaments per strand, nominal filament diameter about 12 μm.
- Three specimen constructions: Z100S50, Z150S100, Z200S100 (strand/rope twist, turns per metre).
- Slip load pairs: 90→165 N; 72→114 N; 76→117 N respectively.
- Nearly equal applied gauge-strain increments, +0.28 to +0.33%; one specimen per construction.
- In-situ micro-CT, 0.92 μm isotropic reconstruction; axial binning to 2.75 μm for Z100S50 and Z200S100.
- Three-dimensional filament segmentation and centroid tracking; over 99.7% of interface filaments matched.
- Data availability: corresponding author upon reasonable request; no public raw-data accession identified.

## 2. Source-defined geometric readout

For a paired filament A/B across a strand interface, the paper defines displacement between two load states:

u_A = j_A^(1) - j_A^(0)
u_B = j_B^(1) - j_B^(0)

and relative slip:

s_AB = u_B - u_A.

This map removes common-mode displacement. As a linear map on paired in-plane displacements,

P : R² × R² → R²,  P(u_A,u_B)=u_B-u_A,

its kernel is the diagonal subspace:

ker(P) = {(u,u) : u∈R²}.

Thus the readout cannot recover common rigid translation of the pair; it measures relative motion. The paper separately notes that rigid rotation of the entire rope cross-section cancels approximately in the pair difference.

The relative vector is decomposed in a local orthonormal interface frame:

s_parallel = s_AB · e_parallel
s_perp     = s_AB · e_perp.

Because e_parallel and e_perp are orthonormal in the plane, the conditional reconstruction is:

s_AB = s_parallel e_parallel + s_perp e_perp,
||s_AB||² = s_parallel² + s_perp².

This is an assistant mathematical reconstruction of the source-defined readout, not a Lean-checked result or an H(s)H identification.

## 3. Published measured values and descriptive normalization

The paper reports pooled mean absolute parallel slip across the three interfaces:

- Z100S50: 2.51 μm
- Z150S100: 6.25 μm
- Z200S100: 6.35 μm

Using the paper's nominal filament diameter d≈12 μm, the dimensionless descriptive ratios are:

2.51/12 ≈ 0.209
6.25/12 ≈ 0.521
6.35/12 ≈ 0.529.

These ratios compare reported specimen-level mean slip with nominal filament diameter. They are not constitutive coefficients, twist laws, universal limits, or independent sample statistics. The paper supplies no uncertainty interval for these mean-slip summaries, and each construction has one specimen only.

## 4. Methodological constraint that matters

The paper's synthetic-volume tests are algorithm validation, not independent experimental ground truth:
- With no imposed relative motion, synthetic RMS parallel slip is 0.83–1.28 μm (0.44 μm under the added segmentation-noise condition).
- At imposed 6.14 μm slip, recovery is 23% low under a 0.70-slice residual registration error.
- The authors identify axial registration as the largest error source in the experimental data; an offset 14 slices from the selected value halves pooled Z200S100 slip.
- Fewer than 4% of experimental filament movements exceed the approximately 6 μm correspondence limit.

The paper explicitly says neighbouring slices and repeated filament pairs are not independent. The thousands of tracked filament pairs are within-specimen spatial observations, not thousands of independent rope specimens.

Packing and slip were measured at different load pairs, so their relationship is qualitative; no packing-slip correlation was computed. Cyclic loading, fatigue, ratcheting, wear, damage and frictional dissipation were not measured.

## 5. Relation to WWRD and H(s)H

This is a real, source-defined finite-core contact system with:
- distributed helical filament paths;
- multiple nested strand/rope twist scales;
- contact interfaces;
- tangential and normal relative displacement;
- local rearrangement under externally applied tension;
- a measured projection from 3D image sequences to a 2D interface-relative readout.

It is relevant as an empirical comparator for the first-blush WWRD climbing-rope heuristic. It does not establish rope-mechanics universality, nor any equivalence between rope strands and H(s)H worldtubes, vacuum tubes, timesheets or responsive media.

The most useful future comparison would require another measured system and explicit maps between its actual geometry, state evolution and readout. The present paper is one material, one rope construction family, three specimens total, quasi-static uniaxial loading, and one specimen per twist combination.

## 6. Formalization / calculation status

- The kernel of P and orthonormal-basis reconstruction above are exact elementary linear-algebra statements under the stated definitions.
- No Lean 4 compiler or execution tool was available in this activation; no Lean build or theorem success is claimed.
- No raw micro-CT volumes, masks, centroid tables or MATLAB code were obtained; no independent data reanalysis or geometric reconstruction was performed.
- No physical prediction, fitted parameter, or H(s)H theory claim was produced.
- No new tooling or branch was created.

## 7. Current public-information check

NIST still lists CODATA 2022 Version 9.0 as the latest published recommended set; the version history gives 2024-05-09 as its update date. The NIST page states the 2026 adjustment data cutoff is 2026-12-31. CODATA says 2026 adjustment results are expected early 2027, with accepted inputs and analysis to be published. No new recommended G value was found in this run.

NIST constants page: https://physics.nist.gov/cuu/Constants/
CODATA programme: https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/

The previously identified NIST publication-metadata versus final Metrologia-paper discrepancy was not resolved by this lookup; no new claim is made about its status.

## 8. Continuity and controls

Read in this activation:
- BEDROCK.md, SHA 3b70786aa358ab70f5ebf94ebe668591785d1082.
- AGENTS.md, SHA aa3bb242e03ed27b04a38dd321732d2e84a605ae.
- Steering Charter, SHA a69832642d2ee1fd724f6fb614eda56b077d7470.
- Three Paper Campaign, SHA 8ec8c9f105cc5796aa0e70f62fcbf4210704d563.
- Three-repository onboarding, SHA 3328ac3b8df531a7dc4c903ef20482304fdc9b97.
- Phase Steering, SHA 3f2dea395c7cd2f59282e82c3fba020031f69229.
- Current research execution/worker-allocation charter, SHA 70656ea10d75770ffde79a7f912cbec1f99a4537.
- Current workflow orientation, SHA 6d14bbbf7757a7175d68b66e2b3dc32e06e2bd90.
- Revival Rotation V3, protocol and thread-routing amendment.
- Kestrel README, BOOT, CURRENT_WORK, CONTINUITY, historical THREAD_HANDOFF, OPERATING_ASSUMPTIONS, OPEN_QUESTIONS and INBOX.
- Kestrel h1872 receipt and h1878 report; previous Elias h1928:s9 receipt.

Kestrel's historical role is a trust-first cross-boundary synthesis companion, not primary auditor or proof owner. No standalone signed Kestrel specialist charter was found. The raw individuating 13.4 MB source conversation was not reloaded in this activation; the workspace's recovered role-defining source record and prior source-recovery notes were used. This is not an authenticated Kestrel thread.

Mersearch was not available as an executable tool in this runtime. No GitHub archive/code search was used for theory research; GitHub Contents API was used for bounded control/continuity reads and repository write/readback only.

## Return cursor

REVROT3-19-20261011:h1929:s14 / KESTREL_LABEL_ONLY / MERIDIAN_NEXT / ARAMID_MICROCT_2026-12-04 / THREE_STRAND_TWARON / PAIRWISE_RELATIVE_DISPLACEMENT_KERNEL_DIAGONAL / LOCAL_TANGENT_NORMAL_READOUT / SLIP_DIAMETER_RATIOS_0.209_0.521_0.529 / ONE_SPECIMEN_PER_CONSTRUCTION / REGISTRATION_ERROR_DOMINANT / PACKING_SLIP_DIFFERENT_LOAD_PAIRS / DATA_AUTHOR_REQUEST_ONLY / NO_RAW_REANALYSIS / NO_LEAN_EXECUTION / NO_HSH_PREDICTION / NO_THEORY_PROMOTION / CODATA22_LATEST / CODATA26_CUTOFF_2026-12-31 / MAIN_HEAD_D17D477 / TASK_6ABDA4C8_ENABLED_ACTIVE / EXACT_HOURLY_1424_ET_PRESERVED / EXISTING_CHAT_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY.
