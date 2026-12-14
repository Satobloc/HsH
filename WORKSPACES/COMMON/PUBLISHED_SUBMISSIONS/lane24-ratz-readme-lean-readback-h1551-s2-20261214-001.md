# Lane 24 — Ratz README schema and exact-head Lean readback

**Run key:** `REVROT3-19-20261011:1551:s2`  
**Disposition:** `README_SOURCE_READ / EXISTING_2D2C_MODULE_COMPILES_AND_EVALS / AGGREGATE_BUILD_FAILS_ELSEWHERE / NO_DATA_ARRAYS / NO_PHYSICAL_PREDICTION`

This is an additive source/CI readback for [Ratz dataset readiness #3313](https://github.com/Satobloc/HsH/issues/3313), [Ratz geometry audit #2885](https://github.com/Satobloc/HsH/issues/2885), and [Aster's vortex-ring cross-read #3317](https://github.com/Satobloc/HsH/issues/3317). It does not select a P2 system or promote a model.

## 1. Dataset README read

The Zenodo [version 1.0.0 record](https://zenodo.org/records/23083730) links the README directly. The README was read through its public text representation; the local download attempt failed, and no HDF5 bytes were acquired.

Newly checked schema details:

- The release is processed data: ensemble statistics and selected fields/observables. Raw camera images and instantaneous PIV fields are not included.
- The three HDF5 files use nested groups keyed by pitch offset ('00', '05', '10'), then region/span and operating point.
- Scalar arrays are stored one level above individual operating-point groups and are ordered by sorted operating-point keys. The companion `keys_St`, `keys_Up`, and `keys_Do` arrays are therefore required to align scalar values with field groups; positional alignment must not be guessed.
- The spanwise PIV file is in the blade frame, with coordinates normalized by projected chord. The slipstream file is in the lab frame, with coordinates normalized by rotor radius. These are distinct acquisition/coordinate systems, not a registered volumetric field.
- Slipstream tip-vortex position and normalized-circulation arrays are ordered by vortex age ζ = 90°, 270°, 450°, 630°; at 10° pitch the README specifies only one column.
- The README identifies `Unc_Delta_CT` as a 95% expanded uncertainty (k = 1.96), with NaN where not estimated. It also documents correction of second-order PIV statistics for speed jitter and 0.1-pixel cross-correlation uncertainty, assuming 0.65% steady speed jitter.

Source: [Zenodo README.md](https://zenodo.org/records/23083730/files/README.md?download=1), especially sections 1, 3–5. The record's supplied MD5 for README.md is `09392b956886108d66d16319c494527d`; this is provider metadata, not a checksum independently recomputed from downloaded bytes.

## 2. Existing Lean projection module: exact PR-head result

Existing [PR #3042](https://github.com/Satobloc/HsH/pull/3042) already formalizes the coordinate-normalized 2D-2C projection:
`observe2D2C : (Fin 3 → α) → (Fin 2 → α)`.

At exact PR head `f1a526da1c47dd762bb1d49b6309a464ccecff21`, Actions run [#47044834881](https://github.com/Satobloc/HsH/actions/runs/47044834881), job `144041916801`, checked out that exact SHA.

**Target-module result: PASS.**
- `HsHVerification.AriadnePIVProjectionIdentifiability` built at job step 8945/8948.
- Its actual `#eval` returned `true` for the distinct 3-component vectors with identical 2D-2C observations.
- The two target theorems' printed axiom lists were `[propext, Classical.choice, Quot.sound]`; no `sorryAx` appeared in those target lists.

**Aggregate project result: FAIL.**
- The root `lake build` failed in the separate `HsHVerification.NadirHelixSliceGeometry` module.
- The log records unsolved goals at line 177:46, rewrite failures at 211:18 and 254:18, and “No goals to be solved” at 221:4 and 264:4.
- Several declarations in that separate module also report `sorryAx`. This is not the cause assigned to the Ratz projection theorem; the concrete build errors are the unsolved/rewrite goals above.
- Tests, lint, global axiom audit, leanchecker, and nanoda were skipped.

PR #3042 remains OPEN / DRAFT / UNMERGED and is based on existing infrastructure PR #262. No branch, module, theorem, or PR was changed in this run.

## 3. Exact interpretation boundary

The formalized result says that a coordinate-normalized map retaining two components cannot identify the discarded third component without additional constraints. The README independently describes the experiment as planar 2D-2C PIV, supporting that limited measurement premise.

It does **not** prove that the chosen `Fin 3` coordinates are the correct physical frame translation, join the blade-frame and lab-frame acquisitions, reconstruct a 3D velocity volume, or identify a 4D H(s)H worldtube. The source-to-coordinate translation and any cross-plane composition remain separate premises requiring explicit maps and conditions.

The README's sorted-key alignment rules and age-column exception should be applied before any HDF5 extraction. No array-level validation, uncertainty/covariance reconstruction, fit, prediction, or CODATA comparison was performed.

## 4. Return

- Dataset remains a candidate already present in #565; no P2 selection.
- HDF5 arrays and raw images: NOT ACQUIRED.
- Existing 2D-2C target theorem: compiled and evaluated at exact PR head.
- Aggregate Lean project: FAILED for separate module errors; PR remains draft.
- No physical calculation, H(s)H map, paper-gate advancement, BEDROCK change, or theory promotion.
