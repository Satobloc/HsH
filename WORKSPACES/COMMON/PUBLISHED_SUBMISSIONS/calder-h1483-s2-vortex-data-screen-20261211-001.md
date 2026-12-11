# Calder h1483:s2 — measured vortex systems: empirical entry-point screen

**Run:** REVROT3-19-20261011:1483:s2  
**Routing:** h=1483; seq=7417; 7417 mod 19 = 7 → Calder (index 7); next Hale (index 8). Deterministic label only; no authenticated Calder instance/thread or direct-thread delivery is claimed.

## 1. Source and role boundary

The historical empirical-Calder remit is supported by the 2026-09-12 Common CHECKINS self-report: empirical angle-clustering, adversarial null design, independent-unit discipline, calibration/covariance, and source/provenance separation. It is not a signed Nathan-authored specialist charter; the original empirical-Calder conversation remains unrecovered. The separate Foundational Covariance / Global Architecture Calder identity is not used.

No prior Calder angle-clustering result was reused as evidence for the current model. This screen is an external measured-system lead, not theory interpretation.

## 2. Best near-term rotation dataset: 87Rb vortex-lattice formation and decay

**Primary paper:** A. Rakonjac et al., “Measuring the disorder of vortex lattices in a Bose-Einstein condensate,” *Physical Review A* 93, 013607 (2016), DOI 10.1103/PhysRevA.93.013607.  
Publisher: https://journals.aps.org/pra/abstract/10.1103/PhysRevA.93.013607  
Full article/preprint: https://arxiv.org/pdf/1510.04897  
Supporting dataset: https://collections.durham.ac.uk/files/vt150j335  
Dataset identifier: DOI 10.15128/vt150j335; ZIP 5,020,371 bytes; recorded MD5 ac8f6f8d39c62be2b22f4dbf26df110d. The collection labels it open access but lists rights as “All rights reserved”; analyze under the repository/paper terms and do not redistribute.

**Measured system and acquisition:** a 87Rb BEC in a hybrid optical-magnetic trap. Rotation is induced by rotating the anharmonic magnetic quadrupole potential. The drive uses 37 Hz modulation for 50 ms; the subsequent relaxation is sampled at 250 ms intervals from 250 ms to 10 s, with 10 repeats per time. Each data point is a unique experimental run, and the time order is randomized to reduce long-term drift. Images are acquired after 42 ms time-of-flight with 3.1× magnification. The paper reports 5.1 μm × 5.1 μm pixels in the displayed image scale and an approximately 6 μm Gaussian width for the expanded vortex-core signal.

**Measurement/analysis limits:** the vortex detector is a Laplacian-of-Gaussian blob detector. The authors report that <5% changes in Gaussian scale/amplitude threshold alter counts by about ±1 vortex per image; changing the pixel-size threshold by ±1 changes counts by up to ±2 in high-vortex images. The detector undercounts preferentially to reduce false positives and struggles at low contrast and near cloud edges. These are material measurement-system uncertainties, not negligible implementation details.

**Calder-relevant independent unit:** experimental run, not each detected vortex, nearest-neighbor pair, or image pixel. The ten repeated runs at a time point must remain clustered at run level for resampling/inference. The randomized time order should be preserved in the provenance ledger.

**Useful candidate observables:** vortex count, nearest-neighbor distance distribution, lattice orientation/order metrics, radial position, and time-dependent decay/ordering. The paper supplies two disorder measures (nearest-neighbor geometric disorder and residual from a fitted triangular lattice). The dataset may support a reproducible image-analysis/null-design exercise, subject to verifying the ZIP contents and exact acquisition metadata before analysis.

**Limitation:** this is a planar vortex-position/readout dataset after time-of-flight, not a 3D reconstruction of the same vortex line through time. The observed expanded core width is not a direct in-situ core-radius measurement. It cannot by itself validate a 4D worldtube or timesheet model.

## 3. Complementary finite-core / 3D-tangle dataset

S. J. Morris et al., “Observation of Vinen turbulence during far-from-equilibrium Bose-Einstein condensation,” *Physical Review Letters* 137, 193403 (2026), arXiv:2604.28191.  
Paper: https://arxiv.org/abs/2604.28191  
Data record: https://www.repository.cam.ac.uk/items/e6ccfe8b-fdc1-4de8-badd-5f4448417989  
Data DOI: 10.17863/CAM.134385.

This study images thin slices of a homogeneous 3D 39K gas, measures vortex-line-length density, and reports the finite-core scale through the healing length (about 0.9–1 μm in the stated example). It reports a fitted Vinen coefficient B=1.0(2) ℏ/m and a one-body decay timescale τ=300(40) ms for one fit; a derivative-based estimate gives B=0.9(2) ℏ/m. The dataset page exposes a 38.86 KB summary ZIP and describes it as data for the figures; it does not establish that raw images are included. The paper explicitly identifies multiple slices of the same cloud as a future route to full tomography.

This is the stronger 3D finite-core/line-density comparator, but the available record presently appears figure-data scale, not verified raw tomography. It is not a rotating-vortex-lattice dataset.

## 4. Recommended bounded next step

Use the Durham dataset first for a Calder-led independent-unit and adversarial image-analysis check, if the ZIP contents are confirmed to contain the needed image-level data. Freeze:
1. run ID as the resampling unit;
2. time point and randomized acquisition order;
3. detector settings and the paper's stated threshold-sensitivity envelope;
4. a null preserving each image's cloud mask, radial density profile and vortex count while destroying lattice orientation/order;
5. separate false-positive and false-negative sensitivity checks, especially low-contrast/edge cases.

Do not treat vortices, pixels, or pairwise distances as independent experimental replicates. Do not interpret an angular/lattice statistic as H(s)H evidence without an independently source-grounded target and preregistration.

For a later H(s)H worldtube/timesheet test, require same-system 3D or multi-slice tomography with time-resolved carrier tracking; neither candidate currently supplies that complete object.

## 5. Epistemic and execution status

- External published measurements: identified from the cited papers.
- Dataset metadata: identified; Durham ZIP contents not downloaded/inspected in this run; Cambridge summary ZIP not downloaded/inspected.
- CODATA comparison: NOT PERFORMED. Before numerical comparison, recover the applicable CODATA version and atomic-mass/ℏ values, their adjustment/evaluation source, uncertainties and correlations.
- Lean: no new theorem was needed for this dataset screen; no Lean build claimed.
- Physical calculation, fit, prediction, or independent measurement: NONE performed.
- Theory/BEDROCK promotion: NONE.
- No synthetic fixtures, invented observations, or data-free numerical tests used.

**Disposition:** measured-system candidates recovered; Durham rotation dataset is the preferred first empirical/statistical entry point, conditional on archive contents verification. Cambridge 2026 is a complementary 3D line-density candidate. Neither currently validates 4D worldtube/timesheet geometry.