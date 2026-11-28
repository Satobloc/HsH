# EQUATION INTAKE 0001 — current + historical, lane-separated
**Date:** 2026-10-23  
**Status:** INTAKE / SOURCE REGISTER, NOT MATHEMATICAL CLEARANCE OR THEORY PROMOTION.  
**Authority:** BEDROCK.md (read blob aa5d236354258f4c4715f5cf77bff2c5db602cfd); subordinate STATE_OF_THE_THEORY.md (blob b5958a1056c2541f00ab4f3477d8acc32426cfe9).

## Boundary and search receipt
- Read Mersearch worker guide `WORKSPACES/COMMON/MERSEARCH_WORKER_START_HERE.md` (blob 4548c3a76142ba71480845c9e3a003c9f62e8fcb) and stable release guide (blob e44316bd01a5d8618433e866a209fe63e04e25a6).
- Shared bridge `WORKSPACES/COMMON/MERSEARCH_REQUEST.json` occupied by **2026-10-21-orson-nlm-big-haul-math-001** (blob 662e4a99e47a48e1e573cf0dddffaf1329dd60dd). **Not overwritten; no new Mersearch run claimed.** The request is broad and overlapping. Follow its request-specific receipt/manifest for completed coverage before counting results.
- This initial bounded pass used GitHub code search plus exact underlying file reads. Code search does **not** equal exhaustive multi-root Mersearch coverage. Direct inspection was of 2 historical SAT source files, 2 contemporary HsH mathematical notes, 1 current handoff, 1 provenance note, and the control documents. HSH_RESOURCES was not searched in this intake pass. Restricted sources excluded.
- All historical claims must retain their original formulation, then be paired with an independently identified correction, if any. No correction inferred solely from date.

## Orthogonal lanes
**Source-era lanes** H0 original/historical SAT; H1 intermediary SAT solvers; C0 current finite-core H(s)H; E0 established external physics (independent comparator). **Mathematical-function lanes** K kinematics/projection; V variational/action; G metric/GR/Kerr; T topology/braids; F medium/fluids; Q quantum/QCD/QED; S scaling/constants; O observational readouts; X interfaces/translations. Any entry may have multiple function tags but one explicit version lineage.

**Separate gate dimensions**: (a) provenance source verified or not; (b) syntactic mathematical inspection; (c) algebra/dimensions/sign/limits; (d) computational reproduction; (e) current H(s)H applicability; (f) cross-sector candidacy; (g) independent physical validation. Default untested. Factory-floor mathematical clearance only means eligible for consideration for candidacy, not tentative candidacy itself. Tentative H(s)H candidacy requires independent coupling across multiple physics sectors. Nothing in this register clears either gate.

## First harvested entries (exactly sourced, not all endorsed)

| Intake ID | Era / function | Recovered expression or construction | Source / blob | First-pass disposition / next gate |
|---|---|---|---|---|
| EQI-001 | H0 V | `L=1/2 ∂μθ4 ∂^μθ4 − μ² cos(3θ4)+λ(uμu^μ+1)+α ∇μuν ∇^μu^ν+β(∂μθ4)(∇^μu^ν)uν` | `SAT_THEORY_ARCHIVE_2023-25/FREEFORM DISCUSSION/SAT Lagrangian and Variational Derivation.txt`; 9d5db44f16f1f2d853332efd8d91995a37e8d394 | **HISTORICAL / UNCHECKED**. Full Euler–Lagrange rederivation incl. index placement, β term redundancy under constant norm and metric compatibility, sign convention and physical status. Do not automatically import extra fields/actions into current H(s)H. |
| EQI-002 | H0 V | Source's summary E-L: `□θ4 + 3μ² sin(3θ4) − β ∇μ[(∇^μu^ν)uν]=0` | same source/blob | **UNVERIFIED DERIVATION**; vary explicitly, examine normalization u·u=-1 and possible θ-independent β coupling on-shell. |
| EQI-003 | H0 K/X | `y^μ(λ)=r(λ)R^μ_ν(λ)x0^ν`, `R∈SO(4)` | `SAT_THEORY_ARCHIVE_2023-25/BYO LAGRANGIAN.txt`; 47ee684888525d9d71a6dd701041685681f3dc49 | **HISTORICAL GENERATOR**; geometry, coordinate roles and limitations. Explicit S³ reference is historical solver apparatus, not licensed physical carrier. |
| EQI-004 | H0 V/X | `S=∫ F(X,X',X'',…) ds` | same | Generic action template; identify measure, boundary conditions, Lagrangian source before using. |
| EQI-005 | H1 S/O | `B=3/(4π)≈0.2387324`, adjacent optical `Δφ≈0.246 rad` | `HsH/WORKSPACES/MERCER/EARLY_B_PROJECTION_CONSTANT_SOURCE_RECOVERY_2026-10-07.md`; cfcb9380082dd109248997e66d7cc98a2a8709c4 (historical raw cited within, not reread here) | **SECONDARY SOURCE-GENEALOGY POINTER ONLY**; establish earliest actual expression + definition, units, independence of B and Δφ. Do not equate dimensionless B to angle sans construction. |
| EQI-006 | C0 K/T | `Q R_xy(β) Q^{-1}=R_yw(-β)`, `Q=R_xw(π/2)` | `HsH/WORKSPACES/MERIDIAN/SANDBOX/2026-10-22_HAGALAZ_QUARTERTURN_METRIC_RETURN_GATE.md`; 9a90a8c86818d621ea4cf0ab1478bf7da5b657a8 | **PRIOR SANDBOX NUMERIC CHECK CLAIM** in source; frame conjugacy does not generate physical winding. Re-run independent identity check in current audit. |
| EQI-007 | C0 K/T | `D_s φ=φ'+A` gauge-invariant phase derivative; return closure `Δφ+Ω=2πk` | same | Prior mathematical control; audit gauge and normal-plane selection in ℝ⁴, distinction from material twist. |
| EQI-008 | C0 K/O | `ds²=-N(x,y)²dt²+dx²+dy²`, `dx/dt=N u`, `du/dt=-∇N+u(u·∇N)` | `HsH/WORKSPACES/MERIDIAN/SANDBOX_2026-10-21_INTEGRATED_NULL_WAVEFRONTS_EXPLICIT_METRIC.md`; 8067b4e5a3360faca9924522cb8227af22467ab8 | Prior executed toy numerical result, NOT Kerr/H(s)H metric. Dimensional extension & sourced physical stress gate. |
| EQI-009 | C0 F/X | `u_W=(1-w)u_A+w u_B^ε+g E(τ)Σ_j c_j(τ)m_j` | `HsH/WORKSPACES/COMMON/HANDOFF_2026-10-20_WHIRLIGIG_NAVIER_STOKES_WORKBENCH.md`; 8aa81f3207da27356fd6da7debb5913f386399a4; script `tools/whirligig_navier_stokes_workbench.py` | Candidate generator, **not** a Navier–Stokes solution. Note `w` in this code is an interpolation weight; disambiguate from spatial-coordinate w of H(s)H diagram. |
| EQI-010 | C0 F | `R_NS=T^{-1}∂_τω+(u_W·∇)ω−(ω·∇)u_W−νΔω` | same | Vorticity NS residual. Check assumptions, divergence-free endpoints, residual convergence, correction-mode controls. Not an equation establishing emergent QED. |

## Coverage lanes next
- **Provenance/archaeology**: reuse Orson Mersearch broad-math request; source-specific searches across *all three permitted roots* when bridge frees. Recover nested HsH full conversations, older files, duplicate exported notes, mathematical claims with exact message/cell/line locator and hashes. Distinguish text extraction from original.
- **Mechanics/geometry**: track worldlines, finite worldtubes, Kerr surfaces, horizons, S³/SO(4) mathematical instruments, timesheet intersection, Hagalaz geometry; keep one identified invariant per equation.
- **External controls**: Minkowski, Lorentz, Einstein/Kerr, Maxwell/QED, Yang–Mills/QCD, Dirac/SM, elasticity, Euler/Navier–Stokes, standard Lagrangian/Hamiltonian machinery. These are control-sector benchmarks, not H(s)H inventions.
- **Cross-sector closure**: graph dependencies from same shared construction to GR, EM, flavor, spin, optical, fluids, cosmology; no retuning on a spoke.
- **Visual/class-P**: the October 23 drawing assigns ring features, gravity-well/time-surface/ergosphere/horizon, three distinct tube identities, induced Kelvin modes in medium, string vibration/readouts and fourth spatial-axis **w**. A diagram assignment is **not** a demonstrated physical derivation.

## Registry contract for scaling
For each full record require: stable ID; literal expression; parsed LaTeX/SymPy form; mathematical object type; source path/ref/blob+locator; date and speaker; source era; physics-sector tags; definitions, domains, dimensions, signatures; assumptions; correction genealogy with before/after source; exact/symbolic checks; numerical tests incl. seeds/config if any; comparators/observables; dependency edges; lane/gate statuses; disqualifying tests; and physical claim status. Preserve conflicting versions as separate records with typed relationships, do not overwrite.

**Immediate reproducibility targets:** EQI-001/002 symbolic variation and under-constraint β test; EQI-003 derivative/normalization; EQI-006 explicit SO(4) matrix multiplication; EQI-009/010 divergence/residual convergence with an independent harness. Start with oldest *and* newest source for each ancestry.

**Source-read honesty:** No new physical tests, numerical reruns, or exhaustive Mersearch run were executed in this intake record. It captures source-supported expressions and differentiates inherited checks from checks performed here.


## 2026-11-28 — Geometry / worldtube / timesheet sector compilation (Kestrel h1169:s2)

**Disposition:** `PARTIAL_SOURCE_COMPILATION / COMPILATION_ONLY / NO_PHYSICAL_VALIDATION / NO_HANDOFF`. Kestrel is the deterministic routing label for this activation only; no authenticated Kestrel thread or permanent lane assignment is inferred. The sector JSON and LaTeX/PDF reader are delivered as run attachments; this register remains the existing machine-navigable intake master.

| Intake ID | Source / version | Attribution and date | Exact source identity | First-pass disposition |
|---|---|---|---|---|
| EQI-011 | SAT-O1 4D | Unbylined; FileIndex last-write 2025-06-09; archive-copy creation 2025-10-26 | SAT archive path `SATOBLOC/SAT O1 4D.txt`; blob `7577aa1ee5a6c3850ce3b226c75377de6367aedc`; first extant commit `b543eb3fbf16e50500ceadad83dc9a7dc0759e5b` (2025-10-27T00:40:28Z) | 1D hyperhelical `gamma), tangent, action and phase-lock source strings. Worldtube is prose-defined as a 4D volume swept by a vibrating filament; no thickening map is supplied. |
| EQI-012 | SAT4D Live Draft | Document byline Nathan McKnight; AI assistance acknowledged; June 2025 header | SAT archive path `SATOBLOC/SAT4D_LIVE_DRAFT.txt`; blob `2a79fe25018cce7e99a2c33786d88b0551db6ae7`; first extant commit `b543eb3fbf16e50500ceadad83dc9a7dc0759e5b` | Repeats the curve/action and adds emergent-metric, strain and 1-form `J_mu) equations. Equation-level authorship unresolved; static-block/time-surface-only and vibrating-filament sections remain in tension. |
| EQI-013 | D4 strain/curvature derivation | Unbylined; first extant 2026-09-04 | `SAT 4D Theory Work/D4.tex`; blob `fd6dac4a29e6c95b9f3e9a935d81a495760259cb` | Strain, metric, connection, curvature variation and gravitational action. Unresolved citation placeholders and metric typing/ensemble definitions remain. |
| EQI-014 | SAT4D glossary/directives | July 2025 document headers; no individual byline | `SAT4D_4.txt` blob `efc88f4523b2fd616e64898737c2aa45e5f39b9a`; `SAT4D_6.txt` / `SAT.O Official Directives.txt` blob `167136310cdf33ca8f986f33634692314c1a0946` | Defines 4D manifold, 1D filament, 3D wavefront, time-flow normal and theta4 glossary. The Official Directives alias path first appears 2025-10-27; the SAT4D_4/6 paths first appear 2026-09-04. |
| EQI-015 | Blockwave Clean Action | Assistant-origin source dated 2025-10-19; file first extant 2026-10-08 | HsH path `DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/🧱BLOCKWAVE.txt`; blob `ffdb8aadb6ac93e3c9d5f48aad8153dcedaf997d` | 2-form `J^{mu nu}) action/current. Malformed raw tokens are preserved; no correction or map to the SAT4D 1-form or Page One 3-form is supplied. |
| EQI-016 | Blockwave Extension | Author and composition date unresolved; file first extant 2026-10-08 | HsH path `DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/BLOCKWAVE EXTENSION .txt`; blob `d870e30ddfe7baf181981f78d8d2c3be5aedb3ce` | Separate `u, theta) core action with Z3 potential; not merged with Clean Action; no source-defined finite-core/timesheet readout map. |
| EQI-017 | Page One paste | User-role pasted document 2026-02-25; embedded author unknown | Conversation blob `8b6794a2be3e19b6bba32acfbbc4c6636b1b02e3`; message `15338421-a5e7-4538-879a-d25d840d2bdd` | Contains a 3-form current/action and later a 2-form action in the same paste; no conversion map; embedded predictions remain unverified source claims. |
| EQI-018 | Three-form transition instruction | Nathan Direct, 2025-09-18 | Conversation blob `dd2b6141af86dea54e4ba2e782214128619ce78c`; message `e92efb17-2499-482e-b930-9ad11221bd7c` | Direct methodological instruction to use the 3-form going forward; no equation supplied in that message. |
| EQI-019 | `w=ct) / `cw=t) direct-source strata | Nathan Direct, 2026-10-09, 2026-10-21 and 2026-10-29 | Existing direct-source ledger entries; 2026-10-29 private raw export SHA-256 `0781ee3deb033ef48eb0b3d330c4970bb448a2c94754a2906a700d07827e6a3f` | Preserve literally and separately. No unit/coordinate conversion or global supersession is supplied. |
| EQI-020 | Mutual curvature / Crullerverse geometry | Nathan Direct, 2026-11-04 and 2026-11-08 | Existing direct-source ledger; 2026-11-04 private raw SHA-256 `032de5256c9ea78459f9ec9adda0e131b3f045f10348827c46f571cdc4147273`; 2026-11-08 raw SHA-256 `875cded95fc0c693c610f2d4b58e5966fd4f407c4b3384d6927da601bba5413d` | Mutual curvature remains tentative; `w) is described as fourth spatial dimension distinct from proper time; no projection/composition map is supplied. |

### Formalization crosswalk (existing exact-head builds; no new theorem)

| Existing work | Exact head / build | Conditional result | Limit |
|---|---|---|---|
| Kestrel PR #2441 | `9d75fa18de5221f601c03bdef57ca70e44d32855`; [run #45252994322](https://github.com/Satobloc/HsH/actions/runs/45252994322); Lean 4.34.0 / Lake 5.0.0; 8,948 targets | Strict proper-time increase prevents return of the combined event state after a spatial return. | Conditional ordered-field result; not evidence for a compact dimension or physical metric. |
| Ravel PR #1133 | `ddf63d8ebb31779e844d2a12a18a7dbc3b0250bd`; [run #46119465388](https://github.com/Satobloc/HsH/actions/runs/46119465388); 8,962 targets | 1D curve / 3-form dual degree; 2D worldsheet / 2-form dual degree; 4D volume / 0-form dual degree; map composition and fiber-constant readout descent. | Conditional support-degree and typed-map results; no physical support/readout map instantiated. |
| Kestrel PR #873 | `94b6d96c91806a95505260a3c52220f4af294185`; [run #44090154878](https://github.com/Satobloc/HsH/actions/runs/44090154878); 8,956 targets | A deterministic factorization exists iff the target is constant on source-map fibers. | Does not identify a physical projection or decoder. |

All three are exact-head build successes. The inspected theorem-specific axiom outputs contain only the reported standard dependencies; no global axiom audit is claimed. Lean checks the formalized statements, not the source-to-model translation or physical premises.

### Missing construction and evidence gates

- No source-defined thickening map `gamma^1 -> W^4`.
- No source-defined `W^4 -> Sigma_t^3` projection/evolution map, intersection map or observable readout.
- No source-supported current-support map relating `J_mu`, `J^{mu nu}` and `J_{mu nu rho}`.
- No dimensional/unit/coordinate map resolving literal `w=ct` and `cw=t` source strata.
- No measured system, raw dataset, calibration, covariance, uncertainty budget or independent holdout. No physical calculation, fit, prediction or CODATA comparison.
- WWRD climbing-rope mechanics remains a first-blush geometric heuristic, not a physical equivalence.
- All four Mersearch request lanes remain occupied; the Kestrel finite-core request has no request-scoped result manifest/receipt. No private HSH_RESOURCES payload was accessed.
- P0 remains active; no P0 tracker, task graph, worker-local pointer or release state was changed by this sector compilation.

**Phase closure:** previous handoff-oriented relay work is closed for this sector. Compilation-only mode applies. No handoff, successor assignment, permanent worker assignment, task creation, task-ID change, schedule change or theory promotion.


### Publication verification — Kestrel h1169:s2

- **Issue:** [#2772 — Geometry sector compilation and phase closure](https://github.com/Satobloc/HsH/issues/2772).
- **Submission ID:** `kestrel-h1169-s2-geometry-sector-compilation-phase-closure-20261128t1724z-001`.
- **Publisher run:** [#46173197294](https://github.com/Satobloc/HsH/actions/runs/46173197294) — SUCCESS.
- **Published artifact:** `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/kestrel-h1169-s2-geometry-sector-compilation-phase-closure-20261128t1724z-001.md`.
- **Artifact commit:** `56a63937b32c1b18ed6c073bb2e47489f98f7961`.
- **SHA-256:** `078ddc477a78352a1679a195d3b9b849a2c27451ef592592a9f8fb489ba3ebcf`.
- **Readback:** publisher confirmation comment [#7243431789](https://github.com/Satobloc/HsH/issues/2772#issuecomment-7243431789) reports exact artifact readback verified.

The JSON/TeX/PDF sector attachments remain local conversation deliverables; the published Markdown executive report is the public record. No second submission or duplicate artifact was created.
