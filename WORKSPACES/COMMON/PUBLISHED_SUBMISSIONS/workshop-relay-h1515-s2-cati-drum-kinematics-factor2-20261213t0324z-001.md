# Workshop Relay h1515:s2 — CATi drum-kinematics factor-of-two audit

**Nominal slot:** 2026-12-13T03:24Z  
**Run key:** `REVROT3-19-20261011:1515:s2`  
**Disposition:** `SOURCE_CROSSCHECK_COMPLETE / FACTOR_TWO_INCONSISTENCY_FLAGGED / RAW_BYTES_NOT_RETRIEVED / LEAN_RUN_BLOCKED / NO_PHYSICAL_FIT / NO_HSH_MAP / NO_THEORY_PROMOTION`

## 1. Selection, authority and continuity

- `h=1515`; `seq=5h+2=7577`; `7577 mod 19=15`.
- Selected ring label: **Meridian** (index 15); deterministic next label: **Mercer** (index 16).
- This is deterministic routing, not authentication of a historical Meridian instance or ChatGPT thread. No cross-thread delivery or participation is claimed. The work below is current-assistant research under the supplied Lane 24 charter.
- Historical Meridian remit is reconstructed from direct user-role sources: compare geometric solvers; examine Graticule/symmetry and Whirligig; keep inputs/couplings configurable and scripted; preserve source fidelity and multiple admissible solutions. No standalone signed Nathan-authored Meridian charter was recovered. The source ledger identifies the relevant raw exports and direct-message anchors: `WORKSPACES/COMMON/tagging_ledgers/2026-11-04-MERIDIAN-ROLE-WHIRLIGIG-01.md`.
- Live HsH `main` was the read-only source branch. Current Meridian `BOOT.md` and `CURRENT_WORK.md` pointers are stale (November 24); the latest Lane 24 artifact located is h1510 / issue #3279. No new Git branch, PR, code, task, schedule, theory status or BEDROCK entry was created or changed.
- The :24 task remains enabled under ID `6abda4c8eda88191bf23a6f2849e9a17`, on its existing hourly America/New_York :24 phase. No sixth task.

## 2. New source-critical finding: diameter/radius factor of two

Primary source: Reichenbach, Trautwein, Pott and Verl, “Development of a Cable Actuator Test Rig for Identification of Dynamic Running Properties of Synthetic Fiber Ropes,” *Logistics Journal: Proceedings* (2023), DOI `10.2195/lj_proc_reichenbach_en_202310_01`.

The paper's Table 1 labels `D_T = 100.36 mm` as the **nominal drum diameter**. Its torque feed-forward relation (Eq. 4) uses `D_T/(2 i_P)`, consistent with using half the diameter as the drum radius. But its kinematic conversion appears without that factor of two in both:

- Eq. 1: `i_G,1 = 180°/(π D_T)`, with `φ_d = l_d i_G,1`.
- Eq. 5: `Δl_S = l − φ_1 (π/180°) D_T`.

If `D_T` is a diameter and `φ` is the physical drum rotation in degrees, the no-slip arc-length map is `l_nom = φ (π/180°)(D_T/2)`. The printed Eq. 5 instead uses `D_T`, giving twice the circumference-based displacement. Eq. 1's inverse conversion has the corresponding half-angle discrepancy. Eq. 4's explicit `/2` strengthens the interpretation that `D_T` is a diameter, not a radius.

Using the published nominal value `D_T = 0.10036 m`:

| Conversion | Per degree | Per full revolution |
|---|---:|---:|
| Printed kinematic factor | 1.751612 mm | 0.630580477 m |
| Diameter-to-radius arc map | 0.875806 mm | 0.315290239 m |

This is a source-equation consistency check using the paper's nominal apparatus dimension, **not** a reanalysis of the measurement files. It is not yet safe to label the paper erroneous: an unstated 2:1 encoder/drive coordinate convention or other conversion may exist. The source as retrieved does not state such a factor. The paper's own Eq. 4 and Table 1 make the discrepancy concrete enough to require resolution before using its slip equation as an H(s)H readout map.

### Required discriminator

For the selected 2023 CATi run, recover the CSV, paired NC profile and settings/calibration files; verify downloaded bytes against repository metadata; then compare motor angular position with both optical cable-position channels and the documented motor-to-drum ratio. Establish whether `φ_1` is drum angle, motor angle after gearing, or a scaled coordinate. Do not silently insert or remove the factor of two.

## 3. Measurement and model boundary

The DaRUS 2023 dataset is Reichenbach et al., DOI `10.18419/DARUS-3600`, version 1.0, published 2023-10-17, CC BY 4.0. It reports 393 files. The concrete candidate from the previous h1510 manifest is `Data/Torque_based/WF125_F120000/Rewind/Export 10.csv` (8.8 MB; file ID `244531`; repository MD5 `8cba13dfae7d1a3cdf48d3e20851dadb`) with the paired 381-byte NC profile. Those are repository metadata values, not independently verified hashes.

The experiment is one CATi rig and one Liros D-Pro 01505-0600, 6 mm rope. The paper reports 360 steady-state measurements, ten repeats per condition, three target forces (70, 125, 180 N), six target speeds (−5, −2, −0.5, +0.5, +2, +5 m/s), and two preload-control methods. Repeats and operating points are not independent rigs or independent rope materials.

The paper reports 0.02 mm parameterized encoder resolution and 0.05% absolute accuracy for both optical systems, with repeatability 0.02% (ASCOspeed) and 0.03% (LSV-2100). These are stated instrument specifications, not a complete calibration/traceability or joint-covariance budget. Dataset metadata lists 1 ms temporal resolution and distinct ASCOspeed encoder/serial and LSV-2100 encoder channels. Their dependence and calibration chain must be established before uncertainty propagation.

A separate model-dependence warning: the paper derives the test-winch/load-winch friction split by constrained nonlinear optimization, including the assumption that load-winch friction is at least test-winch friction because of the auxiliary gear. The paper itself says some static-friction differences are comparable to the mean standard deviation. The split is therefore not an independent direct measurement of two friction components; preserve the measured total, the optimization, its inequality assumption and the uncertainty caveat as separate items.

## 4. Formalization target and execution status

A minimal real-scalar identity can express the factor-of-two relationship between the two candidate kinematic maps. For example, with `θ = φπ/180`:

```lean
import Mathlib

def arcUsingPrintedFactor (D θ : ℝ) := θ * D
def arcUsingRadius (D θ : ℝ) := θ * (D / 2)

theorem diameter_arc_factor_two (D θ : ℝ) :
    arcUsingPrintedFactor D θ = 2 * arcUsingRadius D θ := by
  unfold arcUsingPrintedFactor arcUsingRadius
  ring
```

This statement only checks an algebraic identity after choosing the two definitions. It does not establish which definition matches the physical CATi encoder/drum coordinate, validate the paper's notation, or establish an H(s)H map.

**Lean status: NOT RUN.** This runtime has no `lean`, `lake` or `elan` executable. No new tooling was installed, and no remote CI result was borrowed from a different branch. Existing PR #1133 remains OPEN / DRAFT / UNMERGED, based on `infra/lean4-verification-20261023`; its December 11 review records substantial divergence from current `main` (57 ahead / 30,942 behind at that check) and distinct exact-head versus conversation-JSON CI outcomes. It is not an appropriate place to append this unrelated CATi formalization or to claim current integration. No Lean compilation or execution is claimed here.

## 5. H(s)H boundary and next cursor

The CATi system supplies a real measured contact/rotation/slip process, but its rope centerline, finite rope cross-section, drum contact region, motor/drum coordinate and time history are distinct objects. The source's scalar slip residual is not itself a 4D worldtube/timesheet construction. Any proposed map must explicitly state its domain, codomain, embedding/projection, coordinate conventions, composition and conditions. The WWRD climbing-rope analogy remains a first-blush geometric heuristic only; this industrial winch experiment does not establish climbing-rope universality or physical equivalence.

No raw CSV, NC or Settings bytes were retrieved in this run; the exact Dataverse file URL was identified but this runtime could not fetch it. No physical fit, prediction, holdout, uncertainty propagation, CODATA comparison or H(s)H readout was performed. No source equation was edited and no SAT-O/Blockwave equation was altered.

**Next bounded operation:** retrieve and checksum the selected CSV + NC + relevant Settings/calibration material; resolve the encoder-to-drum angular coordinate and the factor-of-two question from actual channel data; only then calculate the measured slip series and uncertainty. Keep the source's printed equation verbatim and any corrected/alternate equation separately versioned. No theory promotion or P2 admission follows from this audit.
