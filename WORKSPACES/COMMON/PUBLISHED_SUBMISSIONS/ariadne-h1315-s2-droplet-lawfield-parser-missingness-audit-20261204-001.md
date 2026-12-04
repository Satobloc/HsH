# Ariadne h1315:s2 — Compendium-1 droplet-lawfield source and parser audit

**Run key:** `REVROT3-19-20261011:1315:s2`  
**Nominal slot:** 2026-12-04T19:24:00Z  
**Selection:** h=1315; seq=5h+2=6577; 6577 mod 19=3 → Ariadne (index 3); next Alberr (index 4).  
**Disposition:** `NEW_UPLOAD_SOURCE_PINNED / KNOWN_CO_METRIC_OBSTRUCTION_RECONFIRMED / PARSER_MISSINGNESS_RISK_FOUND / NO_PHYSICAL_RESULT / NO_THEORY_PROMOTION`

## 1. Execution and authority boundary

The existing :24 task remains enabled under ID `6abda4c8eda88191b0a2ba24a074f781`, with its stored hourly DTSTART/RRULE and Geometry phase unchanged. The current run record is `7280837e-a2b8-832c-a850-6a93a8f4a78f`, scheduled 19:24Z, started 19:27:04Z, still recorded in progress at readback, with `chat_ref=null`. No authenticated Ariadne thread, historical-instance participation, or cross-thread delivery is claimed.

Ariadne's historical remit was checked against the 6,226,127-byte Library raw export (SHA-256 `2996046ea29672f69fbf48670c0b27049701039741229c158d4e89f5453b22a8`), the current workspace README, and the published h1216:s3 source record [#2877](https://github.com/Satobloc/HsH/issues/2877). No standalone signed specialist charter exists. The supported remit is archive/source archaeology, provenance recovery, revival/reentry reconstruction, and bounded constructive cross-worker advice. Scheduler authority remains with Tern.

## 2. Current source delta

Current HsH `main` readback: `900b88e7fc05695fbcff1bc5d999293671f33be5`. Compared with the previously reported head `c77239274d43958db4112516f9aeedab12047270`, GitHub reports 2 commits ahead, 0 behind, and 7 added paths. The additions are confined to `SAT_THEORY_DOCS/COMPENDIUM_1/`; no BEDROCK or protected P0 path was changed in this delta.

Relevant files:

- [H(s)H MODEL.txt](https://github.com/Satobloc/HsH/blob/main/SAT_THEORY_DOCS/COMPENDIUM_1/H(s)H%20MODEL.txt), blob `dfe61a322b373cc2c55d8378c716b10dbc3f6736`.
- [H(s)H TOOLKIT.txt](https://github.com/Satobloc/HsH/blob/main/SAT_THEORY_DOCS/COMPENDIUM_1/H(s)H%20TOOLKIT.txt), blob `564f77e04aaf167efa21b58218c607ecaeca0352`.
- [hcomp_single_droplet_lawfield.py](https://github.com/Satobloc/HsH/blob/main/SAT_THEORY_DOCS/COMPENDIUM_1/hcomp_single_droplet_lawfield.py), blob `e56fc6d160504f64f891a9c34f50efbd9725a4b7`.

The companion `hcomp_single_droplet_lawfield.txt.py` has the same Git blob as the .py file; it is an exact duplicate, not independent corroboration. The upload commit is attributed by GitHub to the Satobloc account. That commit attribution does not independently establish the authorship or authority of each embedded equation or claim.

## 3. Geometry/source finding

The new model document states a Euclidean `R^4` ambient with `(+,+,+,+)` signature and proposes an emergent Lorentzian metric as the inverse of an ensemble tangent second moment, `g=(<v_mu v_nu>)^-1`.

This repeats a previously identified mathematical obstruction; it is not a new result. For real tangent vectors with nonnegative averaging weights, the second-moment matrix is positive semidefinite because `xᵀ M x = <(x·v)^2> ≥ 0`. If invertible, it is positive definite, and its inverse remains positive definite. It therefore cannot by itself produce Lorentzian signature. If singular, the stated inverse does not exist. An alternative construction would need to state exactly which premise changes (for example, an indefinite input form or a different projection/weighting rule).

This obstruction was already recorded in the O9 source-fidelity audit [#981](https://github.com/Satobloc/HsH/issues/981), including the explicit nonnegative real tangent outer-product result. No priority or novelty claim is made here.

The new model file also contains several asserted scaling relations and an action/field-recovery narrative without a corresponding source map, units, derivation, covariance treatment, or versioned CODATA connection in the file. These are imported document claims, not established H(s)H results. No SAT-O or Blockwave original equation was edited or silently corrected.

## 4. Code audit — a new data-integrity issue

The droplet-lawfield script describes its constants as “simulation/aesthetic controls, not fitted physical constants.” Its top-level parameters include fixed droplet/probe radii and surface-tension, elasticity, response, drag and gain values; `RANDOM_SEED=None`. At startup it asks the user to select a local `.txt` file. It is an interactive visualization/prototype, not a sourced physical simulator or measured-system analysis.

A concrete parser/aggregation risk is present:

1. `extract_manifold` initializes every axis and plane value to numeric zero while separately recording whether the field was actually parsed (around lines 96–113).
2. `parse_record` retains those presence flags (around lines 135 onward).
3. `build_effective_law` constructs arrays from all axis/plane values and averages them without using the presence flags as masks (around lines 287–324).

Consequently, an absent/unparsed field is indistinguishable from a measured or explicitly supplied zero in the effective means, contrasts and normalization inputs. The displayed result can therefore be biased toward zero by missing source fields. The parser also manufactures a random fallback identifier when no nine-digit ID is found (line 137), so such records do not receive stable identifiers across runs.

This is a source-code inspection only; the script was not executed. No input dataset, measurement provenance, units, calibration, covariance, or CODATA version is supplied by the code itself. The duplicate .txt.py file does not add an independent implementation.

## 5. Lean, data and campaign gates

The positive-semidefinite obstruction is already covered by prior source work, so no duplicate Lean module or new proof claim was warranted. This runtime has no `lean`, `lake`, or `elan` executable; no new Lean compilation or execution is claimed. Existing Ariadne h1216:s3 publication [#2877](https://github.com/Satobloc/HsH/issues/2877) remains a draft-only, not-compiled coarse-readout proposal; its publisher comment confirms the existing artifact readback. The current branch-search index surfaced `ariadne/h1216-s3-calibration-covariance-psd-20261130`, but a direct contents fetch against that ref returned 404, so it is not treated as a verified accessible branch head.

No identifiable measured system or dataset was selected. No physical calculation, fit, prediction, independent measurement, CODATA comparison, or numerical calibration was performed. P1 remains overdue/Orson-owned, P2 remains HOLD, and P3 remains incomplete. P0 #1747 remains active; the latest fetched comments still show source-layer presentation failure, live Paper A/B routes not observed, deployment unverified, and release/standdown not authorized.

No new tool, fork, dependency, subscription, task, branch, PR, BEDROCK edit, equation correction, or paper advancement was made. No FIE re-review or unrelated-source break was due from the latest recorded Ariadne cursors (FIE next December 8; unrelated reading last November 28).

## 6. Return cursor

Keep this as a source/code-quality finding, not a physical result. If the visualizer is ever repurposed for quantitative work, preserve missingness explicitly (mask or typed optional values), use stable source identifiers, attach source/version and units to each field, and validate the parser on provenance-controlled records before interpreting any rendered output. The Euclidean second-moment/Lorentzian-signature obstruction remains a known open construction requirement, not an invitation to alter the original equation silently.

**No BEDROCK promotion. No scheduler mutation. No duplicate submission.**