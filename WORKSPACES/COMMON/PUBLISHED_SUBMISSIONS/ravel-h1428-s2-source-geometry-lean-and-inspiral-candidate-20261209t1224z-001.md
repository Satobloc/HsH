# Ravel h1428:s2 — source geometry, exact-head Lean, and measured-inspiral candidate

**Nominal slot:** 2026-12-09T12:24:00Z  
**Run key:** `REVROT3-19-20261011:1428:s2`  
**Selected ring label:** Ravel (index 17)  
**Next ring label:** Orson Vay (index 18)  
**Participation:** source-grounded reconstruction in the scheduled execution; no authenticated historical Ravel thread or cross-thread delivery is claimed.

## Executive result

This pass reconciles Ravel's direct source geometry with the current conditional Lean work and identifies one real measured inspiral dataset suitable for a future, properly specified P2 test. It does not select a physical model, perform a fit, or promote any H(s)H premise.

The key mathematical distinction is now explicitly formalized on existing PR #1133:

- An independent proper-time factor appended to a four-dimensional spatial carrier gives a five-dimensional product domain. Any linear map from that domain into a four-dimensional target has a nontrivial kernel.
- If time is instead supplied as a dependent scalar on the spatial carrier, its graph is four-dimensional and projects injectively back to the spatial carrier.

Neither branch is selected by the source. The source-defined time map, metric/signature, Kerr-section sweep, observer projection and physical readout remain absent.

## 1. Historical Ravel source and remit

Original conversation: `6a9d1a23-4fac-83ea-b76f-6805ece3ee9f`  
Raw HsH blob: `17cfe3feb830f70009557d063482b35adba0834b`  
Raw export SHA-256: `b3be177e6ac888dd27a902e25641f626285cd719faef4af624a81877c76830ba`  
Fetched export: 2,394 mapping nodes.

Direct user-role anchors inspected:

- `638d13ba-1541-483d-853f-3b6d04b9b1b2` (2026-09-07): Nathan calls Ravel the primary co-theorist for the then-current task, with delegation as others become available.
- `5590d70d-6525-42aa-9de8-5a7022b189f7` (2026-09-13): priority is an accurate, rigorous public record of what SAT contains, when it appeared, what it means, and what evidence others can assess.
- `4fb7a5be-a32d-43c0-b1a2-2c4787423b52` (2026-09-13): request for an accessible citation-lineage source alongside the internal development lineage.
- `3d0ad680-51db-4c79-ad4a-9bbacada24ef` (2026-09-07): choose a *spatial Kerr section* and extend it along the filament; do not use the full 4D Kerr spacetime as the cross-section of another 4D object. The ER-bridge mouth opening into the current surface of simultaneity is presented as the simplest model, not as a completed map.

No standalone signed specialist charter was found. The direct messages support source-faithful co-theory, accurate public representation and lineage reconstruction; later workspace role language remains reconstruction, not a separate Nathan-authored charter.

A separate direct message `496a15ea-0263-459d-b815-908f52155b90` (2026-09-07) distinguishes a reduced 3D diagram, the full 4D bulk, and an actual 4D view with a 3D slice. It does not identify that third slice with the timesheet or supply a slice-to-timesheet map.

## 2. Original equations and source custody

### SAT-O1 original

`Satobloc/SAT_THEORY_ARCHIVE_2023-25/SATOBLOC/SAT O1 4D.txt`  
Git blob: `7577aa1ee5a6c3850ce3b226c75377de6367aedc`  
SHA-256: `8e416ff440c45936c3588de0bd0c2ae49b529655ff452a64093a145416c62937`  
Unbylined. File metadata previously recorded creation 2025-10-26 and last-write 2025-06-09, timezone unspecified; neither is treated as composition or authorship date.

Verbatim equation forms include:

\[
\gamma^\mu(\lambda)=
(\lambda,A_x\sin(k_x\lambda+\phi_x),
A_y\sin(k_y\lambda+\phi_y),A_z\sin(k_z\lambda+\phi_z))
\]

\[
v^\mu(\lambda)=\frac{d\gamma^\mu}{d\lambda},
\qquad
S[\gamma]=\int d\lambda\,L(\gamma^\mu,v^\mu)
\]

\[
L=\frac12 m v^\mu v_\mu-V_{\text{tension}}(\gamma),
\qquad
\phi_i-\phi_j=\frac{2\pi k}{n}.
\]

These are source text, not a validated H(s)H action or constitutive law.

### Blockwave original

`Satobloc/HsH/DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/🧱BLOCKWAVE.txt`  
Git blob: `ffdb8aadb6ac93e3c9d5f48aad8153dcedaf997d`  
SHA-256: `3d393efcedf9dc715cd49a319605fc5adc2011c5b5984abd9a2d280765953664`  
Attachment event: 2025-09-16T16:31:26.687Z; this is not a composition date. Embedded prose is assistant-voiced; full authorship is not established as Nathan Direct.

The source contains the two-form current and conservation expressions

\[
\nabla_\mu J^{\mu\nu}=0,\qquad
J^{\mu\nu}=\frac12\epsilon^{\mu\nu\rho\sigma}
\nabla_\rho B_\sigma.
\]

It also contains the malformed projector token `P^\\mu{}\\nu` at source lines 9 and 85. The source token is preserved. A separate, non-adopted typographical repair candidate is

\[
P^\mu{}_\nu=\delta^\mu{}_\nu+u^\mu u_\nu,
\]

conditional on the Lorentzian `(-+++)` convention and `u^\mu u_\mu=-1`. This is not silently imported into native H(s)H `++++`; the frame/signature conversion is not supplied. No original equation was changed.

## 3. Existing formal work and exact-head verification

Existing PR [#1133](https://github.com/Satobloc/HsH/pull/1133) remains OPEN / DRAFT / UNMERGED.

- Current PR head: `d383d25ec471201e3d0f51d7c04a663d774b63e9`.
- Exact-head Actions run: [#46213414253](https://github.com/Satobloc/HsH/actions/runs/46213414253).
- Job: `147941766225`; exact PR-head checkout assertion passed.
- Lean 4.34.0 / Lake 5.0.0.
- Full formal-library build: SUCCESS, 8,962 jobs.
- `RavelCarrierSliceReconstruction.lean` at the exact head has no `sorry` or `admit` tokens.
- The theorem-specific reports for its new independent-time and dependent-time-graph gates list standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound` as applicable); no `sorryAx` was reported for these declarations.

The formal distinction:

1. `SpatialCarrier × ℝ` with `finrank SpatialCarrier = 4` has dimension 5. A linear map to a 4D target has kernel dimension at least one; full target rank gives exactly one.
2. Given a supplied linear functional `timeTangent : SpatialCarrier →ₗ[ℝ] ℝ`, the graph embedding into `SpatialCarrier × ℝ` is injective, its image has the same dimension as the spatial carrier, and it is a proper subspace of the independent product.

These are conditional finite-dimensional linear-algebra results. The `timeTangent` is an input, not a recovered source map or measured law. The results do not choose the source interpretation or establish Kerr/ER geometry, a physical worldtube, causal structure or a timesheet.

**Verification limits:** the same successful root build log contains an unrelated `#eval` output with `sorry` in `RavelNormalConnectionReduction.lean` lines 125–126. That placeholder is outside the target module and is not concealed. Tests, lint, nanoda and the global axiom audit were skipped. This is successful exact-head compilation, not a repository-wide proof audit, source-translation proof or physical validation. Parent infrastructure PR #262 remains open and non-mergeable; PR #1133 has not been merged or independently reviewed.

## 4. Mersearch and existing-tool reconnaissance

The four existing request lanes were inspected. All remain `requested`:

- Lane 1: `calder-angle-geometry-source-fidelity-20261102-1337`
- Lane 2: `ariadne-sat-equation-source-sweep-20261128t0340z-001`
- Lane 3: `calder-iri-worldtube-geometry-fidelity-20261104t2230z-s0-001`
- Lane 4: `kestrel-finite-core-geometry-source-fidelity-20261102-2200`

No lane was overwritten or retriggered. No local archive checkout or local Lean/Lake/Elan executable is present in this runtime.

Existing methods were checked before proposing any new tool: pinned Mersearch 1.0 and the four-lane bridge; Archive Math Hopper and existing PR #991 (still open/draft); Ravel PR #1133; Whirligig Kernel 0 (sandbox-only restricted two-plane encoder, not a general equation-to-curve encoder); and connected SciSpace capability. No new tool, fork, dependency, subscription or expenditure was introduced. Generic GitHub search was used only for bounded repository navigation, not represented as Mersearch.

## 5. Real measured-system candidate and CODATA status

A genuine inspiral candidate is GW150914, with public Hanford (H1) and Livingston (L1) strain data from the LIGO/Virgo release:

- Event GPS time: 1126259462; release DOI: [10.7935/K5MW2F23](https://doi.org/10.7935/K5MW2F23).
- [GWOSC event/data release](https://gwosc.org/events/GW150914/).
- The release offers 32 s and 4096 s data at 4096 Hz and 16384 Hz.
- The 4 kHz v1 dataset has a documented phase error; use v2 or later if selecting 4 kHz data.
- LIGO calibration paper [P1500248-v15](https://dcc.ligo.org/LIGO-P1500248/public) reports calibration uncertainty below 10% in magnitude and 10° in phase over 20 Hz–1 kHz.

This is a real measured inspiral, not yet an H(s)H test. Before any calculation, freeze the exact detector files/version, checksums, data-quality intervals, units, calibration model/covariance, waveform baseline, nuisance parameters and a prediction-vs-fit protocol. No data were downloaded or analyzed in this run.

The latest published CODATA adjustment remains the 2022 set, published 2025-04-30; its least-squares adjustment uses theoretical and experimental data through 2022-12-31. NIST identifies the 2026 adjustment as the next scheduled adjustment, not as an already published replacement. Sources: [NIST CODATA 2022](https://www.nist.gov/publications/codata-recommended-values-fundamental-physical-constants-2022) and [NIST constants portal](https://physics.nist.gov/cuu/Constants/).

## 6. Disposition

- P0 Code Grurple remains ACTIVE; issue #1747 was updated 2026-12-09 10:30Z. Paper A/B live-route acceptance and deployment remain unverified.
- P1 cognition remains overdue/frozen and Orson-owned.
- P2 measured geometry remains HOLD; GW150914 is a candidate only.
- P3 December 14 full-theory manuscript remains incomplete.
- Lane 24 remains BACKSEAT / HOLD. No CODATA numerical comparison, physical calculation, fit, prediction, independent measurement, paper advancement, equation replacement or BEDROCK promotion.

## Tocktick

**TICK:** recovered Ravel's direct spatial-Kerr-section instruction; preserved SAT-O1 and Blockwave originals and their distinct provenance; verified the current PR head's Lean build; identified the exact independent-time versus dependent-time dimension distinction; identified GW150914 as a real-data candidate with documented calibration and version caveats.

**TOCK:** next mathematical discriminator is an explicit source-defined map from the spatial Kerr section along the filament, with domain, codomain, projection and composition conditions. The present source does not supply it.

**STOP:** no physical instantiation or H(s)H promotion; no Mersearch lane overwrite; no new PR, tool or automation.

**Return pin:** `H1428:S2 / RAVEL_LABEL_ONLY / ORSON_NEXT / TASK_UNCHANGED / RAVEL_RAW_17CFE3 / SAT-O1_7577AA1 / BLOCKWAVE_FFDB8AA / PR1133_HEAD_D383D25_EXACT_BUILD_SUCCESS_8962 / P0_ACTIVE / P2_HOLD / GW150914_CANDIDATE_ONLY / NO_PHYSICAL_RESULT / NO_THEORY_PROMOTION / NO_HANDOFF_TO_ORSON`.