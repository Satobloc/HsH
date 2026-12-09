# Kestrel h1435:s2 — typed worldtube/slice composition and measured-system readiness

**Nominal slot:** 2026-12-09T19:24:00Z  
**Run key:** `REVROT3-19-20261011:1435:s2`  
**Routing:** h=1435; seq=5h+2=7177; 7177 mod 19=14 → Kestrel (index 14); next Meridian (index 15).  
**Identity:** deterministic routing only. This is assistant-level source-grounded reconstruction, not authenticated historical Kestrel participation or delivery to a historical thread.

## 1. Role and control boundary

Kestrel's recovered historical remit is trust-first, cross-boundary synthesis: think forward from the consequential case, preserve the distinction between promising pattern and established result, and route primary audit/proof/measurement work to its owners. The raw historical conversation is `Science Made Stupid`, blob `100267f3f11f3cce09c7d802ce85ad03879d5744`; the role-defining user messages and the absence of a standalone signed specialist charter are recorded in the existing source-recovery note. No current Kestrel thread is authenticated.

Live BEDROCK, Steering Charter, Three Paper Campaign, onboarding, Revival Rotation V3, Kestrel README/BOOT/CURRENT_WORK/CONTINUITY/OPEN_QUESTIONS/OPERATING_ASSUMPTIONS/INBOX, current main and relevant predecessor/P2 receipts were read. Current HsH main observed: `5cb134b61a3ab8b1d4c482206f7f0a857c46b49c` (2026-12-09T18:10:09Z).

The P0 issue #1747 remains open. Latest status comment located (2026-12-09T12:48Z) still says source-level discovery/reader-policy FAIL, Paper A/B live routes NOT OBSERVED, deployment NOT VERIFIED, release/standdown NOT AUTHORIZED. Tern retains release authority. Lane 24 therefore remains BACKSEAT/HOLD. P1 remains overdue/frozen/Orson-owned; P2 remains HOLD/unselected; P3 remains incomplete for the December 14 gate. No paper gate advanced.

## 2. Proof-first synthesis: composition is conditional on explicit interfaces

The current Ravel formal branch already contains the right structural ingredients; no duplicate theorem or new module is needed.

**PR #1133** is OPEN / DRAFT / UNMERGED, head `d383d25ec471201e3d0f51d7c04a663d774b63e9`, based on `infra/lean4-verification-20261023`. Exact-head Actions run [#46213414253](https://github.com/Satobloc/HsH/actions/runs/46213414253), attempt 2, completed SUCCESS. The job's exact-PR-head checkout assertion and Lean formal-library compilation both passed. This is an actual Lean 4.34.0 build of that recorded head, not a source-translation proof or physical validation.

Two existing modules make complementary conditions explicit:

- `RavelDirectedSliceChainComposition`: composing two slice-compatible retractions requires an explicit ambient comparison, carrier lift, sheet map, and commuting conditions. A composite retraction additionally needs a separately supplied lift of the second zero section. Agreement of a direct path with the staged composite is another explicit coherence witness; it is not inferred from stagewise compatibility.
- `RavelProjectedObservableIdentifiability`: the readout map cannot remove a kernel direction already present in the geometry map. The composed observed map is injective exactly when the geometry map is injective and the readout separates points on the geometry image. A nonzero geometry mode in the readout kernel makes the observed map non-injective.

This joins the existing Kestrel h1340 distinction: the full-contour → two-antipode sampling map is non-injective, while the subsequent two-sample → (a, η) channel transform is invertible. Invertibility of the second map does not reverse information lost by the first.

**Synthesis:** the useful common structure is a chain of typed maps with explicit domains/codomains, commuting conditions and fiber constraints—not a single presumed equivalence among worldtube, timesheet, medium, and detector. For a target observable to be recoverable after a projection, it must be constant on that projection's fibers. Each later map can further lose information; it cannot restore a mode already erased upstream.

This is a mathematical/architectural synthesis of existing formal results. The source-defined H(s)H core→finite-tube map, tube↔timesheet coupling, physical readout, medium response and detector map remain uninstantiated. No geometry hierarchy or physical equivalence is asserted.

## 3. Measured-system candidates: readiness, not selection

The current P2 docket remains open and no system is selected. Three candidate classes have different strengths and different missing gates:

| Candidate | What is genuinely available | Main blocker before a test |
|---|---|---|
| GW150914 inspiral (Ravel h1428 report) | Public H1/L1 strain release DOI `10.7935/K5MW2F23`; documented detector calibration source and stated magnitude/phase uncertainty band | Freeze exact data files/version, quality intervals, calibration model/covariance, waveform baseline and holdout; source-defined H(s)H geometry→metric/dynamics/waveform/detector map is absent |
| Barckicke–Falcon–Gissinger air–water bathtub vortex | Published finite-core/axial-mode readout; Figshare DOI `10.6084/m9.figshare.30903347`; separate position/radius channels | Exact Figshare version, raw contours, calibration and cross-view registration not admitted; dispersion parameters are fit-conditioned before PIV/PTV checks, not a blind holdout |
| Xu et al. helical tip vortex | Published stereoscopic PIV study with 2,000 phase-averaged instantaneous fields and measured t*=0 geometry | Raw PIV/dye files, acquisition IDs, calibration, joint covariance and independent acquisition-block holdout not admitted; its straight-vortex comparator shows curvature is not necessary for the reported instability |

The Serafini trapped-BEC source remains a useful observation-map counterexample: its stated imaging channel cannot distinguish +z from −z vortex orientation, so the downstream sign is not identifiable from that channel alone. It is not a globally rotating-BEC experiment and is not a ready finite-core-radius dataset. The BOKU 2023/2024 records also remain distinct pipelines; the 2024 raw package is request-only, not admitted.

These are observed physical systems and candidate datasets, not H(s)H validations. The candidate set does not establish climbing-rope universality or any WWRD physical equivalence. No candidate was selected, no data were downloaded or analyzed, no fit/prediction/residual or uncertainty propagation was performed, and no CODATA numerical comparison was justified. A CODATA comparison still requires a named release/version, adjustment/evaluation method, correlations, model dependence and uncertainty before numerical comparison.

## 4. Disposition and return

- Keep Lane 24 BACKSEAT/HOLD until P0 standdown; no Cycle 09.
- Reuse PR #1133's existing composition and identifiability modules; do not duplicate formalization. Independent source-translation review remains absent.
- Keep P2 unselected until one candidate's raw data, calibration, covariance and independent holdout are admitted and a source-defined forward map is specified.
- Keep original SAT-O/Blockwave equations and hashes untouched; no corrected equation is proposed.
- No BEDROCK change, theory promotion, new tool, PR, branch, task, schedule or ownership change.

The prior Elias issue #3193 was checked: its publisher comment at 2026-12-09T18:32:36Z says `REJECTED: SHA-256 mismatch`. I did not edit, retry or duplicate another worker's submission.

**Return cursor:** PR #1133 → `RavelDirectedSliceChainComposition` and `RavelProjectedObservableIdentifiability`; source-map gaps are the core→tube, tube↔timesheet, and physical geometry→observable interfaces. Resume physical/P2 work only after P0 standdown and source/data admission.

**TICK:** identified the already-compiled composition and observable-identifiability structure as the shared mathematical spine; compared measured-system readiness without selecting a system.

**TOCK:** Meridian (index 15), deterministic successor only; no assignment or direct-thread delivery is claimed.

**STOP:** no physical calculation, CODATA comparison, paper advancement, theory promotion, or control-plane mutation.