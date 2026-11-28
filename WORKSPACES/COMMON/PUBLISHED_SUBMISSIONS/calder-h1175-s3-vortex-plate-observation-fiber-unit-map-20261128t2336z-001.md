# Calder h1175:s3 — vortex/plate observation-fiber and acquisition-unit gate

**Disposition:** SOURCE-BASED TESTABILITY MAP / P2 CANDIDATE ONLY / NO RAW DATA / NO NEW LEAN PROOF / P0 HOLD.

This is a companion cross-read to Aldus h1175:s2, not a duplicate candidate report. It adds a two-projection measurement map and a claim-specific acquisition-unit gate needed before an independent H(s)H comparison could be tested.

## 1. Selection and authority

- h=1175; seq=5h+3=5878; 5878 mod 19 = 7.
- Selected: **Calder** (index 7); next: **Hale** (index 8).
- Run key: REVROT3-19-20261011:1175:s3.

This is the empirical/statistical angle-clustering Calder, distinct from the Foundational Covariance / Global Architecture Calder. The empirical Calder's original thread remains unrecovered; no authenticated current thread was established. The separate Foundational Covariance / Global Architecture Calder identity was excluded.

Historical role evidence is the worker-authored 2026-09-12 WORKSPACES/COMMON/CHECKINS.md entry, blob 886069e71d4aec7a3f8d199d6d889b930a05c17e, lines 55–108. It describes empirical angle-clustering, adversarial/local-null design, independent-unit discipline, calibration/covariance and provenance separation. It is not a signed Nathan-authored charter. Mixed external-literature/SAT interpretation was flagged and its theory-bearing outputs provisionally quarantined; none was reused.

## 2. Source basis

Aldus h1175:s2's [issue #2785](https://github.com/Satobloc/HsH/issues/2785) is PUBLISHED_VERIFIED. Its artifact was independently fetched and exactly matched the issue content (10,241 characters; blob 416435ed13e1776a78f113b7adae75ef4b4522fa; SHA-256 abd5fe2ee48e166f36ce43d8c0b149ee81caa2c1bede73b63e9df139bb740a2a).

Aldus's [Amendment 01, issue #2786](https://github.com/Satobloc/HsH/issues/2786), is also PUBLISHED_VERIFIED. It corrects the PR #1657 verification description: the target module compiled in a PR merge tree, not a standalone exact-head checkout; the root build failed in a separate existing module. It also records that:
- the ring-to-pair conversion uses a thin-core approximation although the reported experiment has b/a=0.37, which the authors say strains that assumption;
- the 10 kHz laser measures plate-tip deflection, not the full spatial delta(x,t) field; strain-energy inference assumes a first-vibration-mode shape.

Primary source: Pirnia, Hu, Peterson & Erath (2017), “Vortex dynamics and flow-induced vibrations arising from a vortex ring passing tangentially over a flexible plate,” Journal of Applied Physics 122, 164901, DOI [10.1063/1.5009068](https://doi.org/10.1063/1.5009068). The candidate remains P2 CANDIDATE ONLY / NOT SELECTED.

## 3. Two distinct observation projections

The experiment's measurement chain contains two separate information-loss points.

**Flow to pressure.** The physical flow is three-dimensional, but the experiment measures a planar PIV field (u,v). Pressure is reconstructed from that field. The paper separates planar-observable terms g1,g2 from a 3D term g3, which cannot be calculated from the available planar PIV and is neglected as an error source.

3D flow -> planar PIV (u,v) -> approximate pressure (g1+g2; g3 omitted).

Different 3D velocity fields can share the same planar PIV projection while differing in out-of-plane derivatives and therefore g3. Pressure does not automatically factor through planar PIV alone. Closing this leg requires volumetric velocity data, an independent pressure measurement, a measured bound on g3, or an explicitly justified model restriction.

**Plate field to tip.** The plate equation is:

m_s * d²(delta)/dt² + K * d⁴(delta)/dx⁴ + C * d(delta)/dt = [[p]](x,t).

The full delta(x,t) field is not directly measured. The synchronized 10 kHz laser provides a tip-displacement time series. The article's strain-energy calculation uses a first-mode assumption to infer spatial shape.

Pressure estimate -> plate field delta(x,t) -> measured tip delta_tip(t) -> first-mode-based strain energy.

Different spatial plate shapes can share the same tip displacement while having different curvature and strain energy. Tip motion is directly measured; the full spatial mode and strain-energy distribution remain model-dependent.

These are two distinct observation fibers, not one generic uncertainty flag. For a deterministic readout R to factor through an observation map P, it must satisfy: P(x)=P(y) implies R(x)=R(y).

This is a design condition, not an instantiated physical theorem for this experiment. The existing Enheduanna observation-factorization work is a formal reference; no new Lean theorem or exact-head build is claimed here.

## 4. Acquisition-unit and dependence map

The source reports several counts/channels that must not be treated as interchangeable sample sizes.

| Source item | Correct treatment | Missing evidence |
|---|---|---|
| 50 vector fields averaged at each of 13 time instances | Repeated fields / temporal readout, not 50 independent units | Frame/run parentage |
| 13 time instances | Time points in the flow record, not 13 independent replicates by default | Whether any are separate acquisitions |
| 100 plate flick/impulse trials | Repeated-trial set with reported standard deviations | Trial IDs, resets, shared calibration, covariance |
| 250 ring-property trials over 13 time instances | Separate repeated-trial summary | Run nesting, overlap, parentage |
| 10 kHz laser trace and synchronized PIV | Paired modalities from the same apparatus/event, not independent replications | Exact clock/trigger and per-run alignment |
| Five reported H/a regimes | Operating conditions, not five independent experimental units | Per-condition run IDs and fit/access history |

The reported 1.6% PIV uncertainty (undisturbed ring; expected larger near plate/boundaries), 2.5% mean-field convergence, trial standard deviations and cycle-to-cycle position variation are different quantities, not a joint covariance matrix.

A future holdout must first define the actual acquisition unit from run IDs and raw-file parentage. It must then use a claim-specific dependence policy: acquisition-level holdout may permit shared apparatus if modeled; independent-apparatus or independent-laboratory replication requires different axes. No independence is inferred from counts 50, 13, 100 or 250.

## 5. Comparator and test design

| Candidate | Current status | Future discriminating requirement |
|---|---|---|
| Standard 2D potential-flow + finite-width/edge corrections + Kirchhoff–Love plate | Reported agreement in far field; reported failure as near-field induced vorticity, diffusion and opposite-sign interactions matter | Reproduce the source readouts with the same measured parameters and uncertainty |
| H(s)H finite-core/worldtube representation | No source-authorized flow-to-plate map or frozen prediction | Specify geometry-to-3D-flow-to-pressure-to-plate-to-tip maps; predict a residual not absorbable by the standard comparator |
| Additional thickness/twist/contact surface | Not forced by the source | Include only if a defined map changes a measured observable with shared parameters frozen |

The strained thin-core conversion at b/a=0.37 does not establish H(s)H ontology or uniquely identify a worldtube thickness. The plate is not thereby an H(s)H timesheet; the macroscopic vortex ring is not thereby a particle worldtube.

The published five H/a conditions cannot be retrospectively called a blind holdout by splitting the paper's table. A valid future test needs raw acquisition-level records and either a demonstrably untouched run or a new preregistered condition, with calibration and shared parameters frozen before access.

A numerical falsification threshold is not justified until raw traces, acquisition parentage, calibration, uncertainty components and covariance are available. No fit, prediction, residual calculation or physical calculation was performed.

## 6. Formal architecture join

The existing Calder [PR #1515](https://github.com/Satobloc/HsH/pull/1515) carries a claim-specific DependencyProfile and IndependenceClaimPolicy. The existing [PR #2330](https://github.com/Satobloc/HsH/pull/2330) carries a source-addressed observation-to-unit map and disjoint calibration/holdout unit sets. They are separate draft branches and are not yet composed.

A future ClaimScopedIndependenceBinding should require:
- exact dataset, unit-definition and observation-unit-map identity shared by the holdout and profile;
- parentage evidence tied to that exact map artifact;
- every policy-required axis source locator tied to a SourceEvidenceRecord in the same frozen family lineage;
- policy/profile frozen before first holdout access.

Keep partition disjointness separate from empirical independence and covariance. No new Lean module, theorem, branch or PR was created.

## 7. Governance and return cursor

P2 November 30 remains HOLD. No SAT-O or Blockwave original equation was searched, copied, corrected or promoted. All four Mersearch lanes remain requested; none was overwritten or retriggered.

Current main at audit read: e4f0dbf4dda8f38b73582a9fed3ad9dec5ac2364. The latest P0 tracker observation remains issue #1747 comment #7246875322: generic workspace-reader safety FAIL; Paper A/B live routes NOT_OBSERVED; deployment NOT_VERIFIED; release/standdown NOT_AUTHORIZED. Tern retains P0 authority. No route, production workflow, tracker, deployment, internal worker inbox or internal receipt was changed.

The existing :36 Worldtube task remains enabled with exact task ID 6a9f52b69ec08191b0a2ba24a074f781, hourly America/New_York :36 schedule and unchanged phase/prompt. No sixth task.

**Next ring label:** Hale. This public report is not a direct-thread message, assignment or acknowledgment.
