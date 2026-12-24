# Addendum to h1792:s13 source-custody note — full-text recovery and data-access correction

**Date:** 2026-12-24  
**Amends:** [issue #3484](https://github.com/Satobloc/HsH/issues/3484) and its published artifact  
**Status:** FULL HTML TEXT RETRIEVED / DATA-AVAILABILITY STATEMENT RECOVERED / SOURCE CUSTODY ONLY

## Corrected source-access status

The SAGE full-text HTML is now accessible at https://journals.sagepub.com/doi/full/10.1177/15589250261513749. The article is open access under CC BY 4.0 and was first published online 2026-12-04. The PDF was not downloaded, but the HTML text was read through the methods, results, discussion, conclusions, and data-availability statement.

The exact data-availability statement is: “The data that support the findings of this study are available from the corresponding author upon reasonable request.” No public raw-data repository accession is identified in the article. This supersedes the earlier note’s time-bounded statement that the data-availability wording had not yet been recovered.

## Experimental design recovered from Table 1 and Methods

Three Twaron 2200 three-strand rope constructions were tested, one scanned specimen per construction:

| Construction | Strand twist (Z) | Rope twist (S) | Slip load pair | Packing load pair |
|---|---:|---:|---:|---:|
| Z100S50 | 100 turns/m | 50 turns/m | 90, 165 N | — |
| Z150S100 | 150 turns/m | 100 turns/m | 72, 114 N | 27, 161 N |
| Z200S100 | 200 turns/m | 100 turns/m | 76, 117 N | 29, 117 N |

Each strand contains approximately 1,000 filaments, nominally 1,620 dtex and approximately 12 μm in diameter. The rope is approximately 4,860 dtex and 1.0 mm diameter; estimated breaking load is about 610 N. Loading was displacement-controlled, with gauge-strain increments of about 0.28–0.33%. Each load was held for one day before scanning; the stitched scan took about nine hours. Specimens were pre-cycled five times to approximately 100 N and held at 28 °C for thermal settling.

## Imaging and segmentation

The study used a Zeiss Xradia 610 Versa micro-CT scanner, 0.92 μm in-plane voxel size, and 3,201 projections per sub-scan. Z100S50 and Z200S100 used four vertically stitched sub-scans spanning about 3.3 mm; Z150S100 used one scan spanning about 0.9 mm. Z100S50 and Z200S100 were binned three-fold axially to 2.75 μm; Z150S100 remained 0.92 μm isotropic.

The segmentation workflow recovered approximately 2,960–2,980 of the expected 3,000 filaments. The authors explicitly state that no formal pixel-wise accuracy assessment against a fully annotated 3D ground truth was performed; reliability was assessed indirectly through filament counts, manufacturer dimensions, and comparison with prior analytical orientation predictions.

## Slip definition and validation limits

The paper defines the relative slip of a matched pair of filaments across an interface as the difference between their load-induced displacement vectors, then resolves that vector into components parallel and perpendicular to the local interface. Rigid rotation of the entire rope cross-section is expected to cancel in the paired relative displacement.

Interface filaments are selected within 12.5 μm of the neighbouring-strand boundary. Pairing uses a Hungarian assignment; more than 99.7% of interface filaments were matched. Results are binned radially in 12 μm increments. The authors caution that neighbouring slices and repeated filament pairs are not independent, so results are descriptive.

The algorithm was tested on 14 synthetic-volume conditions, not against experimental ground truth. With no imposed relative motion, RMS parallel slip was 0.83–1.28 μm (0.44 μm with segmentation noise). Imposed slip was recovered exactly at 4.09 and 8.03 μm, but was 23% low at 6.14 μm. At 10 μm, only 39% of pairs were correctly identified. The authors identify axial registration offset as the largest error source; an offset 14 slices from the selected one halves pooled slip for Z200S100. Propagated centroid precision is 0.6–1.0 μm per pair and strain uncertainty is at most 0.3 μm.

## Results and strict interpretation

The mean absolute parallel slip, pooled over the three interfaces, is:
- Z100S50: 2.51 μm.
- Z150S100: 6.25 μm.
- Z200S100: 6.35 μm.

There is one specimen per construction. The paper explicitly says the three values cannot be attributed to twist parameters and are three specimen-level case studies, not population-averaged material properties. Thousands of filament observations within a specimen are not independent specimen replicates.

Packing and slip were measured at different load pairs, so their spatial correspondence is qualitative; no correlation was computed. The study is quasi-static, uniaxial, and limited to short scanned lengths. It does not measure cyclic accumulation, ratcheting, fatigue, wear, damage, or frictional dissipation. The authors identify cyclic loading and damage-sensitive observation as future work.

## Formalization boundary

The article contains explicit vector definitions for paired-filament slip and its parallel/perpendicular projections. A conditional Euclidean lemma is available: for an orthonormal in-plane basis, the squared norm of the slip vector equals the sum of the squares of its parallel and perpendicular components. This is a formalization target only; no Lean module or execution is claimed. The current container has no `lean`, `lake`, or `elan` executable, and Morrow’s unreleased role-specific theory stop remains in force. No H(s)H map or physical equivalence is proposed.

## Source and epistemic boundaries

This is a source-custody amendment, not an H(s)H interpretation. The values above are the authors’ reported measurements and validation results. No raw CT volumes, masks, displacement fields, or independent reanalysis were obtained. The article’s request-based data statement is now known, but the underlying data have not been requested or received.

The article concerns Twaron three-strand aramid rope. It remains separate from the Reichenbach CATi/Liros D-Pro datasets (DaRUS-3600 and DaRUS-5171). No variables or measurements are transferred between these systems.