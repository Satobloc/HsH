# Workshop Relay h1504:s2 — Ravel source-to-worldtube map and NASA HVAB data audit

**Disposition:** SOURCE-RECOVERED / CONDITIONAL GEOMETRY CONTRACT EXTRACTED / NEW MEASURED-SYSTEM CANDIDATE IDENTIFIED / RAW DOWNLOAD BLOCKED / NO PHYSICAL CALCULATION / NO THEORY PROMOTION

## Selection and continuity

- Nominal UTC hour: 2026-12-12T16:00Z; \(h=1504\), \(seq=5h+2=7522\), \(7522\bmod19=17\).
- Selected: **Ravel** (index 17); next: **Orson Vay** (index 18).
- Selection does not authenticate a historical worker or conversation.
- Ravel source export: conversation `6a9d1a23-4fac-83ea-b76f-6805ece3ee9f`; `DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_18/26.09.06•26.09.16•🎼 Ravel [H(s)H] Syncmathcek — raw (2).json`; Git blob `17cfe3feb830f70009557d063482b35adba0834b`; SHA-256 `b3be177e6ac888dd27a902e25641f626285cd719faef4af624a81877c76830ba`. Export ends September 16; not a live thread.
- No signed specialist charter recovered. Historical remit reconstructed from direct messages: Kerr/worldtube finite-core geometry, conceptual cohesion, source fidelity, and measurement triangulation.
- Current run has no authenticated Ravel thread or cross-thread delivery.

## Direct-source geometry

Complete raw export was parsed for user-role messages. Relevant anchors:

| Message | Direct content |
|---|---|
| `3930e917-d364-456b-8c2e-08d2a3b9c398` | “core:coil:periodicity” |
| `2a34f106-0dd0-488f-a0e6-97748320c955` | Kerr core, then probable shell/layer, then coiling |
| `b282ba5d-023f-4f4d-86c3-7ff17a6c8c58` | “coiling is periodicity” |
| `8471543a-6ed1-4743-9073-74735f019da4` | Four-dimensional extension of a worldtube with Kerr cross-section |
| `3d0ad680-51db-4c79-ad4a-9bbacada24ef` | Choose a spatial Kerr section and extend it along the filament; do not use full 4D Kerr spacetime as the cross-section of another 4D object |
| `b9805319-9d77-4b43-874a-5af50c0b6ef7` | Filament and timesheet distortions mutually accommodate; force called the true primitive |
| `c0d7fc1c-dc72-4cc7-b2a0-1e2cb686be4e` | Kerr core/Pauli, shell/approximately closed string, shell deformation/string vibration are proposals |
| `496a15ea-0263-459d-b815-908f52155b90` | Distinguishes reduced 3D worldworm, full 4D bulk, and actual 4D view with a 3D slice; does not identify that slice as the timesheet |
| `98edf70a-8424-408b-9764-559e939fa7c7` | Coil scaling to be triangulated from CODATA particle widths and periodicity |
| `62b85640-6a36-47b7-b064-94c97106f9b6` | Requests 3D construction, its 4D translation, shell deformability/permeability/stability, and measurements |

The spatial Kerr section is distinct from standard four-dimensional Kerr spacetime. The source does not specify the selected slice, its intrinsic dimension, embedding, sweep parameter or sweep map. The three representations are not interchangeable; the third representation's 3D slice is not source-identified with the timesheet.

## Conditional geometry contract and existing Lean work

A minimal source-compatible map contract is:

- \(K\): selected spatial Kerr section, dimension still unspecified.
- \(\Lambda\): one-dimensional filament/sweep parameter, not identified with proper time or modern fourth spatial coordinate.
- \(E^4\): current Euclidean positive-definite ambient space.
- \(F:K\times\Lambda\rightarrow E^4\): missing sweep map, with its actual differential \(dF\).

If \(K\) is 3D, the product domain is 4D. An injective \(dF\) has local image rank four. If the intended image rank is three, its kernel must be one-dimensional. These are alternative local branches, not a selection of source geometry. Global embedding, quotient/fiber structure, shell topology, metric, dynamics and timesheet/readout maps remain separate obligations.

Existing [PR #1133](https://github.com/Satobloc/HsH/pull/1133) contains `RavelKerrSectionSweepRankGate.lean`, `RavelJointAccommodationReadout.lean` and related carrier/sheet modules. The sweep module applies rank-nullity to a *supplied* candidate linear map; it does not establish that this map is the derivative of a source-defined sweep. The joint-readout module gives a conditional factorization criterion: a readout descends to a tube-only or sheet-only quotient exactly when it is constant on the corresponding fibers. No physical response is instantiated.

PR #1133 remains OPEN / DRAFT / UNMERGED; head `d383d25ec471201e3d0f51d7c04a663d774b63e9`, base `infra/lean4-verification-20261023`, 122 commits and 25 files. Existing exact-head Lean 4.34.0 run #46213414253 is recorded successful on that head; separate conversation-JSON CI runs failed. No new Lean run occurred here. The PR base is divergent from current main (30,971 ahead / 58 behind); do not integrate the 122-commit stack wholesale. No code or branch changed.

Current governing geometry is Euclidean positive-definite (++++) with no assumed Z₃ fusion gate or Unit Cell lattice. Historical Minkowski/SAT-O and Lorentzian Blockwave conventions are not current metric instructions.

## Verbatim historical equation custody

**SAT-O1:** `Satobloc/SAT_THEORY_ARCHIVE_2023-25/SATOBLOC/SAT O1 4D.txt`; Git blob `7577aa1ee5a6c3850ce3b226c75377de6367aedc`; recorded SHA-256 `8e416ff440c45936c3588de0bd0c2ae49b529655ff452a64093a145416c62937`. Unbylined. Filesystem metadata previously recorded creation 2025-10-26 and last-write 2025-06-09, timezone unspecified; not a demonstrated composition date. Verbatim equations include
\[
\gamma^\mu(\lambda)=(\lambda,A_x\sin(k_x\lambda+\phi_x),A_y\sin(k_y\lambda+\phi_y),A_z\sin(k_z\lambda+\phi_z)),
\quad v^\mu=\frac{d\gamma^\mu}{d\lambda},
\]
\[
S[\gamma]=\int d\lambda\,L(\gamma^\mu,v^\mu),\qquad
L=\frac12m v^\mu v_\mu-V_{\rm tension}(\gamma).
\]
The source explicitly uses \(\mathbb R^{3,1}\) and a Minkowski-normed kinetic term. Historical source only; not imported into the current (++++) model.

**Blockwave:** `DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/🧱BLOCKWAVE.txt`; Git blob `ffdb8aadb6ac93e3c9d5f48aad8153dcedaf997d`; SHA-256 `3d393efcedf9dc715cd49a319605fc5adc2011c5b5984abd9a2d280765953664`; attachment event 2025-09-16T16:31:26.687Z, not a composition date. File is assistant-voiced; full authorship is not established as Nathan Direct. Its verbatim action uses \(g_{\mu\nu}\), \(u^\mu u_\mu=-1\), compact \(\theta\), \(P^\mu{}_{\nu}=\delta^\mu{}_{\nu}+u^\mu u_\nu\), and conserved two-form current \(\nabla_\mu J^{\mu\nu}=0\), with the displayed rank-2 action and response kernel. These Lorentzian conventions are historical. No equation was corrected or changed here.

## New measured-system candidate: NASA HVAB hovering-rotor PIV

NASA's [HVAB PIV archive](https://rotorcraft.arc.nasa.gov/HVAB/pivData.html) is a new candidate distinct from DLR HART II. Primary [PIV README](https://rotorcraft.arc.nasa.gov/HVAB/HVABReleasedData_v2/PIV_Data/HVAB_PIV_ReadMe.pdf); [test overview](https://rotorcraft.arc.nasa.gov/HVAB/).

The experiment used a four-bladed, 11.08-ft-diameter model rotor in the NFAC 80-by-120-ft wind tunnel. PIV was acquired at tip Mach 0.65, collective pitch 8°, 10°, 12° and 14°, runs 92 and 95, at multiple wake ages.

The NASA README (Manikandan Ramasamy, NASA Ames / U.S. Army DEVCOM; initial release 2024-09-18) specifies:

- Phase-locked stereo 3-component PIV: two 16-MP cameras and two pulsed lasers, synchronized to rotor rotation.
- 200 realizations per test case; image pairs acquired at 1 Hz, approximately every 20 rotor revolutions.
- PIV plane at 90° azimuth; 532-nm camera notch filter.
- Self-calibration uncertainty about 0.1 pixel.
- Pulse separations about 50, 45, 40 and 35 microseconds for 8°, 10°, 12° and 14° collective settings.
- Processing from 64×64 to 32×32 pixel interrogation windows with 75% overlap; correlation peak ratio threshold 1.25; removed vectors are not interpolated.
- MOM and POP filters address missing smoke/seed voids. Effective realization counts vary after filtering.
- `VectorFielddata.zip` (733 MB) contains mean and standard-deviation vector fields, not original camera frames.
- `CoreSize_SwirlVelocity.xlsx` reports core radius, peak swirl velocity, their standard deviations and total circulation. `TipVortexTrajectory.xlsx` reports vortex location and location standard deviations.
- Circulation is provided only for blade 1. Some case/wake-age combinations are marked unreliable because of blade occlusion, indistinct vortices or blade-vortex interaction.

This is unusually useful because uncertainty-bearing derived fields and extraction metadata are public. It is not a raw-camera-image archive; 200 acquisitions are not automatically 200 independent units, and effective counts differ after filtering. Core-size/swirl outputs are extracted quantities, not direct pixel-level observables.

Exact XLSX and 733-MB ZIP URLs were identified, but download failed. No raw package checksum/inventory, independent reprocessing, physical calculation, fit, prediction or H(s)H comparison was made.

## CODATA source/version gate

The current official source is **CODATA 2022**, *J. Phys. Chem. Ref. Data* 54, 033105 (2025), DOI 10.1063/5.0279860. NIST database Web Version 9.0 was updated 2024-05-09; the adjustment includes theoretical and experimental inputs through 2022-12-31.

The recommended constants are not independent raw measurements. The adjustment uses 133 input data and 79 adjusted constants (54 degrees of freedom), observational equations, correlations and uncertainty expansion factors. Initial \(\chi^2=109.6\); the final adjustment applied factors 1.7 to specified H/D transition and muonic-radius inputs and 2.5 to selected electron-anomaly/atom-recoil inputs, yielding \(\chi^2=44.2\). The 16 \(G\) inputs retained a 3.9 expansion factor. Correlation tables are explicit. The muon \(g-2\) experimental/theoretical discrepancy was excluded from the adjustment because of long-standing disagreement and possible beyond-Standard-Model contributions. Electron-proton and electron-deuteron scattering radii were excluded after analysis-method disagreements.

Sources: [NIST publication](https://www.nist.gov/publications/codata-recommended-values-fundamental-physical-constants-2022); [official 2022 report](https://physics.nist.gov/cuu/pdf/JPCRD2022CODATA.pdf); [NIST version history](https://pml.nist.gov/cuu/Reference/versioncon.shtml).

A future H(s)H comparison must descend to original input measurements, observational equations, theory inputs, covariance/correlation structure and adjustment treatment. A CODATA recommended value is not an independent observation or holdout if the proposed model is calibrated against inputs contributing to that adjusted value. No numerical comparison was made.

## Tool/workflow reconnaissance and return cursor

Ravel's checkpoint records prior inspection of Math Hopper PR #991, Whirligig Kernel 0, SciSpace and relevant forks; no new tool or expenditure was justified. Mersearch was not callable in this runtime and all four request lanes were recorded occupied. Exact-path primary-source retrieval was used as a bounded fallback, not represented as a Mersearch search.

Next:
1. Obtain NASA HVAB XLSX/ZIP; record checksums and inventory.
2. Recover per-condition post-filter counts and calibration/uncertainty/covariance metadata.
3. Independently reproduce centre, circulation, core-radius and trajectory extraction from supplied vector fields; do not claim raw-image reprocessing.
4. Keep the 3D PIV plane and fluid vortex distinct from the H(s)H Kerr-associated worldtube; specify any proposed map before transfer.
5. Preserve the source-defined spatial Kerr section and three-representation distinctions; missing \(F:K\times\Lambda\to E^4\) and slice/timesheet/readout maps remain the geometric blockers.
6. For CODATA, work from original input rows and observational equations before model comparison.

No theory, equation, BEDROCK, paper or physical status was promoted. No scheduler/task change was made.