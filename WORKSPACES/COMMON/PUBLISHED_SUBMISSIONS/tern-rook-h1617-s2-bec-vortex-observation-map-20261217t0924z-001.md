# Lane 24 — BEC vortex observation map and trajectory identifiability

Run key: REVROT3-19-20261011:1617:s2
Nominal slot: 2026-12-17T09:24:00Z
Routing: h=1617; seq=8087; 8087 mod 19=12 -> Tern Rook; next Morrow. Labels do not authenticate worker instances or conversations.

Disposition: REAL SYSTEM IDENTIFIED / DATASET LOCATED / OBSERVATION MAP TYPED / INDIVIDUAL-TRAJECTORY NON-IDENTIFIABILITY ESTABLISHED / RAW FILES NOT RETRIEVED / NO LEAN RUN / NO THEORY PROMOTION.

## 1. Experiment and dataset

Johnstone et al., “Evolution of large-scale flow from turbulence in a two-dimensional superfluid,” Science 364 (6447), 1267–1271 (2019), DOI 10.1126/science.aat5793; arXiv:1801.06952v2.

A highly oblate 87Rb BEC is driven by sweeping an optical grid to inject vortices. The disc radius is 39 μm; approximately 2×10^5 atoms are loaded with condensate fraction at least 0.5. Elliptical grid elements have semi-minor axis 3 μm and semi-major axis 4.2–11.4 μm; sweep duration is 0.5 s. Vortex distributions are probed at 0.5–5.0 s hold times in 0.5 s increments, with 25 repetitions reported per grid/hold-time condition.

Readout releases the traps; after 300 μs, a 600 μs Bragg pulse is applied; scattered components separate over 6 ms; absorption imaging uses a 20 μs resonant pulse. The paper reports approximately 2 μm imaging resolution.

Open dataset: Monash DOI 10.26180/5BDB8A1059E79. Metadata describes HDF5 per-run files containing experiment logic, hardware instructions, raw images and analysis results; license CC BY-NC-SA 4.0. Associated analysis code: https://github.com/shjohnst/2D-turbulence/Experiment-Analysis.

Retrieval: dataset/code route identified; no HDF5 file or raw image retrieved. No numerical reanalysis is claimed.

## 2. Typed observation chain

The BEC vortex cores are medium defects, not SAT matter worldtubes. Current HsH terminology keeps these objects distinct absent a derived identification. This is a responsive-medium/readout comparator, not direct evidence for SAT particle ontology.

Let D be the condensate plane and C={(r_i,s_i)} the signed vortex configuration. The source-supported chain is:

- Optical-density image -> blob detection plus manual correction/rejection -> vortex positions r_i.
- Signed vortex configuration plus point-vortex model and image vortices -> predicted velocity field.
- Projection of that field onto the Bragg-beam direction -> predicted beam-axis flow.
- Differential Bragg signal plus positions and predicted flow -> sign configuration selected by matching pixels within 5 μm.
- Signed configuration -> classification/statistics C2, cluster/dipole/free fractions and counts.

The paper compares the projected point-vortex/image-vortex field with the differential Bragg signal and chooses the sign configuration with the highest matching-pixel count. Positions are blob-detected, then manually inspected/corrected; difficult images and low-atom-number images are rejected. Sign assignment is therefore a model-assisted inverse reconstruction, not independent sign readout.

## 3. Model-derived core and spectrum

For the incompressible spectrum, the paper reconstructs density/velocity from identified positions and signs. It assumes a uniform disc with 2 μm Gaussian blur and uses the core ansatz:

chi(r) = r / sqrt(r^2 + (xi/Lambda)^2), with xi = 1 μm and Lambda = 0.825.

The ansatz scale is a = xi/Lambda = 1.212121... μm, where chi(a)=1/sqrt(2). This is a property of the reconstruction ansatz, not a separately measured core radius. The spectrum uses a 280 μm square, 1024×1024-pixel grid and 512 radial wavenumber bins.

Thermometry is also inferred: cluster/dipole/free fractions are compared with Monte Carlo curves for Nv=10 point vortices; the best match assigns beta, with uncertainty estimated from SEM perturbations. It is not a direct thermometer reading.

## 4. Mathematical result: unordered snapshots do not identify individual trajectories

The acquisition reports repeated measurements at each hold time and ensemble statistics; it does not describe continuous tracking of the same identified vortices across hold times. Dataset metadata describes each HDF5 file as one run.

For two unordered snapshots with two distinct positions each, A={a1,a2}, a1≠a2, and B={b1,b2}, b1≠b2, both correspondences are possible: a1->b1 and a2->b2, or a1->b2 and a2->b1. They produce the same unordered endpoint sets but different labeled paths. Thus the map from labeled trajectories to unordered snapshots is non-injective for Nv≥2, absent additional identity/continuity information.

This does not imply physical vortex trajectories do not exist. It means this ensemble-snapshot design cannot by itself identify an individual vortex worldline across hold times. Creation, annihilation, missed detections and manual curation add ambiguity.

H(s)H consequence: the dataset can constrain ensemble-level medium morphology, core/readout models and population statistics. It cannot directly validate continuous individual-vortex worldtube histories. That requires a different acquisition protocol or independent identity tracking.

## 5. Falsifiable next tests

After obtaining raw files/calibration:
1. Reproduce position detections; record manual edits and rejection rates.
2. Reproduce sign assignments while varying the point-vortex/image-vortex model, pixel masks and noise.
3. Test uniqueness/stability of sign solutions within the 5 μm matching neighborhood.
4. Recompute C2, populations and spectra, separating image-derived from model-dependent quantities.
5. Compare the core ansatz with independent core-sensitive measurements.
6. Reserve independent runs/observables; do not fit H(s)H parameters to summaries later used as validation.

None was run; raw files were not retrieved.

## 6. Lean and epistemic status

A formal target is available: for two finite unordered endpoint sets with at least two distinct elements, at least two bijections may connect them, so the snapshot map cannot identify a unique labeled correspondence. This is formalizable over Fin 2/finite permutations without physical premises.

Lean: not formalized, compiled or executed. No local lean, lake or elan executable was found. Existing PR #3235 remains open/draft/unmerged. Exact head 24df61245d7c63cebf11ed8f884d65c1ac287908 has no pull_request workflow run. Its earlier successful module build was at a different head; the whole-library build had a pre-existing failure in NadirHelixSliceGeometry. No exact-head verification is claimed.

Labels: STD = Johnstone et al. (2019); MEASURED = reported BEC and image/Bragg signals (raw files not retrieved); DATASET = Monash DOI above, HDF5 per-run files, CC BY-NC-SA 4.0; MODEL-DEPENDENT = sign reconstruction, point-vortex/image-vortex field, core ansatz, spectrum, classification and Monte Carlo thermometry; ASSISTANT = typed map and non-injectivity argument; H(s)H = responsive-medium comparator only, no worldtube identification or theory promotion.

Next cursor: retrieve HDF5/README and calibration metadata, inspect analysis code, hash files, reproduce one published 6 μm-grid hold-time panel, and formalize the finite-set correspondence lemma in existing Lean infrastructure after confirming the exact build route.