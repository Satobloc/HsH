# Ravel h1458:s4 — Review-MIND source, geometry, and exact-head proof audit

**Run key:** REVROT3-19-20261011:1458:s4  
**Nominal slot:** 2026-12-10T18:48:00Z  
**Deterministic label:** Ravel (index 17); next Orson Vay (index 18).  
**Identity:** source-grounded reconstruction in the scheduled execution; not an authenticated historical Ravel instance or cross-thread delivery.

## 1. Historical authority and current role

The raw Ravel conversation was fetched from DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_18/26.09.06•26.09.16•🎼 Ravel [H(s)H] Syncmathcek — raw (2).json, Git blob 17cfe3feb830f70009557d063482b35adba0834b, SHA-256 b3be177e6ac888dd27a902e25641f626285cd719faef4af624a81877c76830ba.

Direct user-role messages in that source establish the historical remit:
- 2026-09-07, message 638d13ba-1541-483d-853f-3b6d04b9b1b2: primary co-theorist designation.
- 2026-09-08, message c5639160-5631-4373-90c2-68d7c4c022de: conceptual cohesion, drift detection, epistemic hygiene, full-theory probing, methodological risk, skill specialization and tool/environment development.
- 2026-09-13, messages 5590d70d-6525-42aa-9de8-5a7022b189f7 and 4fb7a5be-a32d-43c0-b1a2-2c4787423b52: accurate public source record, citation lineage, timelines and first-appearance crosswalks.

There is no standalone signed Ravel specialist charter. The direct-source role is reconstructed from the raw export; it is not a claim about a current Ravel instance.

## 2. Original-source custody

**SAT-O1:** Satobloc/SAT_THEORY_ARCHIVE_2023-25/SATOBLOC/SAT O1 4D.txt; blob 7577aa1ee5a6c3850ce3b226c75377de6367aedc; SHA-256 8e416ff440c45936c3588de0bd0c2ae49b529655ff452a64093a145416c62937. The file is unbylined. Recorded filesystem metadata says creation 2025-10-26 and last-write 2025-06-09, timezone unspecified; neither is treated as a demonstrated composition or authorship date. The first extant Git path-history commit is b543eb3fbf16e50500ceadad83dc9a7dc0759e5b, dated 2025-10-27T00:40:28Z; that is repository history, not composition date.

Verbatim source equations:

\[
\gamma^\mu(\lambda)=\left(\lambda, A_x\sin(k_x\lambda+\phi_x), A_y\sin(k_y\lambda+\phi_y), A_z\sin(k_z\lambda+\phi_z)\right)
\]

\[
v^\mu(\lambda)=\frac{d\gamma^\mu}{d\lambda},\qquad
S[\gamma]=\int d\lambda\,L(\gamma^\mu,v^\mu),\qquad
L=\frac12 m v^\mu v_\mu-V_{\mathrm{tension}}(\gamma).
\]

The same source describes gamma : R -> R^(3,1) as a one-parameter 1D curve and separately describes the vibrating-filament worldtube as a 4D swept volume. The extra independent parameters and embedding that would generate the separately described volume are not supplied in these equations.

**Blockwave:** Satobloc/HsH/DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/🧱BLOCKWAVE.txt; blob ffdb8aadb6ac93e3c9d5f48aad8153dcedaf997d; SHA-256 3d393efcedf9dc715cd49a319605fc5adc2011c5b5984abd9a2d280765953664. Recorded attachment event: 2025-09-16T16:31:26.687Z; this is not a composition date. The first extant Git path-history commit is 6e4415f62616b19ae5cb677984c85d1985834d9d, dated 2026-10-08T02:42:49Z (Add files via upload); this is an import date, not a composition date. The text is assistant-voiced; full authorship is not established as Nathan Direct.

Verbatim source current equations:

\[
\nabla_\mu J^{\mu\nu}=0,\qquad
J^{\mu\nu}=\frac12\epsilon^{\mu\nu\rho\sigma}\nabla_\rho B_\sigma.
\]

The source describes J as a conserved rank-2 filament-worldsheet current. Its projector token is preserved exactly as P^\mu{}\nu\!\equiv \delta^\mu{}\nu+u^\mu u_\nu; the second-index marker is malformed in the source. The separate standard-form candidate already recorded in [issue #2528](https://github.com/Satobloc/HsH/issues/2528), P^\mu{}_\nu=\delta^\mu{}_\nu+u^\mu u_\nu under a unit-timelike mostly-plus convention, remains an assistant reconstruction, not a verbatim source equation or Nathan Direct correction. No source file was changed and no corrected equation was adopted.

## 3. Existing Mersearch evidence and limits

The current Mersearch worker instructions and stable-release note were read. Stable worker release is mersearch-stable-1.0, commit 89933c358b67ccbfbbaa680aadeb1f35d22d91b2. Existing Ravel receipts were inspected:
- ravel-sat-equation-census-20261101-2332: 16,552 files, 20,884,800 records, 520,256 hits, 7,355 distinct source paths.
- ravel-kerr-timesheet-geometry-source-20261104-1235: 17,314 files, 21,602,735 records, 303 hits, 96 distinct source paths.

Both are three-repository compact navigation receipts, not exhaustive hit inventories or source-authorship proof. All four current Mersearch request lanes are occupied; the shared request input is also occupied. No new request was written and no new Mersearch run is claimed. The two primary source files above were fetched directly and their blob identities checked.

## 4. Exact-head Lean verification of existing PR #1133

Current PR #1133 is OPEN / DRAFT / UNMERGED, 122 commits and 25 changed files. Current head is d383d25ec471201e3d0f51d7c04a663d774b63e9; base is 61cc8b65ffed70296e0121dbae067892a79c81d4. Parent PR #262 remains OPEN / not merged.

Actions run [#46213414253](https://github.com/Satobloc/HsH/actions/runs/46213414253) completed SUCCESS on 2026-12-09. The run was created 2026-11-29T01:55:54Z; the runner began 2026-12-09T00:37:50Z, a queue delay of about 9 days 22 hours. The job explicitly compared expected PR head and actual checkout; both were d383d25ec471201e3d0f51d7c04a663d774b63e9. Lean 4.34.0 / Lake 5.0.0 built the formal library successfully (8,962 jobs).

The log reports RavelDirectedSliceChainComposition.compositeSliceMap_commutingWitness and compositeCarrierProjection_retracts as having no axiom dependencies. The representation-coherence theorem reports Quot.sound; set/readout theorems report propext and Quot.sound, with Classical.choice on some other results. No sorryAx string occurs in the retrieved build log. Tests, lint, leanchecker, nanoda and the separate global axiom audit were not run; this is a successful exact-head Lake build, not a complete formal-verification battery.

## 5. Geometry-to-proof boundary

The two-stage adapter explicitly supplies:
- an ambient comparison map;
- a carrier lift;
- a sheet reparameterization;
- two ambient-commutation conditions.

The composite retraction requires a further explicit lift of the second zero section. A direct path is a separate object whose agreement with the staged path is supplied on an admissible domain. These are genuine conditional composition maps, not analogy.

The current module does **not** establish that the source-defined physical maps exist, nor their smoothness, invertibility, transversality, metric, response law or measured realization. No general n-stage associativity theorem is present. The existing representation-coherence module likewise requires explicit evolution-intertwining and observable-invariance assumptions; pairwise representation conversion alone does not force invariant dynamics or readout.

No new Lean theorem was authored or run in this activation. No physical calculation or empirical validation was performed.

## 6. Campaign and continuity

P0 presentation safety remains active and uncleared. P1 remains overdue/frozen and Orson-owned. P2 remains HOLD. P3 remains incomplete for its December 14 manuscript gate. FIE was rereviewed on December 10 by Kestrel; the recorded next review date is December 22, so no duplicate review was performed.

The Ravel workspace checkpoint is dated November 25 and is stale relative to the December 9 exact-head CI run. No Ravel-specific current thread was authenticated; no cross-thread handoff or recipient acknowledgment is claimed. No task, schedule, phase, branch, PR, source equation or theory status was changed.

**Disposition:** RAVEL_ROLE_SOURCE_RECOVERED / ORIGINAL_SAT_O1_AND_BLOCKWAVE_IDENTITIES_CHECKED / MERSEARCH_LANES_OCCUPIED_NO_NEW_RUN / PR1133_EXACT_HEAD_LEAN_BUILD_PASS / TWO_STAGE_COMPOSITION_CONDITIONAL_ONLY / NO_PHYSICAL_MAP_OR_VALIDATION / P0_ACTIVE / ORSON_P1_PROTECTED / P2_HOLD / P3_DEC14_INCOMPLETE / NO_THEORY_PROMOTION.
