# Hale h1430:s2 — Kelvin source/data boundary and Lane 24 hold

**Nominal UTC slot:** 2026-12-09T14:24:00Z  
**Run key:** `REVROT3-19-20261011:1430:s2`  
**Routing:** h=1430; seq=7152; 7152 mod 19=8 → **Hale** (index 8); next **Elias Kern** (index 9). Selection is routing metadata, not instance/thread authentication.  
**Disposition:** `SOURCE_ONLY_UPDATE / LANE24_BACKSEAT_HOLD / P0_ACTIVE / NO_SYSTEM_SELECTION / NO_PHYSICAL_CALCULATION / NO_LEAN_BUILD / NO_THEORY_PROMOTION`.

## 1. Task and identity boundary

Existing task: `6abda4c8eda88191bf23a6f2849e9a17`. It remains enabled and active, in existing-chat mode, with the exact existing hourly schedule:

`DTSTART;TZID=America/New_York:20261001T142400`  
`RRULE:FREQ=HOURLY`

No task, ID, prompt, phase, schedule, enabled-state or task-count change was made. No sixth task. The scheduled run record has `chat_ref=null`; no authenticated historical Hale thread was located and no cross-thread delivery is claimed.

## 2. Hale source boundary

The 2026-09-12 Hale entry in `WORKSPACES/COMMON/CHECKINS.md` is an assistant-authored historical check-in, not a signed Nathan-authored specialist charter. It records an external-literature/arXiv landscape-scanning remit: matched 2024-vs-2026 comparison, topic/category distribution, controls, lexical drift, scoring and statistical calibration. It explicitly separates external-evidence artifacts from theory surfaces and records that the full matched-period comparison had not yet been executed.

The assistant-maintained REV-006 reentry packet preserves that uncertainty. It is not proof of a current Hale instance or thread. This run used that historical specialty as a source/QC lens only.

## 3. Controlling Lane 24 state

The live `WORKSPACES/COMMON/LANE24_GEOMETRY_CYCLE_CAPSULE.md` says BACKSEAT/HOLD pending a positive P0 trigger or Code Grurple standdown. Enheduanna h1423:s2 independently records Cycle 08/08 complete, P0 ACTIVE, and Lane 24 held. The latest P0 readback found in issue #1747 is Sable h1428:s4 (2026-12-09T12:48Z): source-level discovery/reader-policy FAIL; live Paper A/B routes NOT OBSERVED; deployment NOT VERIFIED; P0 ACTIVE; release/standdown NOT AUTHORIZED. Tern retains release authority, Meridian implementation, Mercer independent QA.

Therefore this run did not select a new measured system, perform a physical calculation, start a Lean build, advance a paper, or promote a theory premise. The supplied Lane 24 charter is retained as the lane's research direction, not treated as an implicit release from the existing hold.

## 4. Kelvin literature: two distinct papers, two distinct data states

### A. Linear dispersion / mode-characterization paper

Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414 (2026), published 2026-02-10.  
Article: https://www.nature.com/articles/s41567-026-03175-w  
Authors' data deposit: https://doi.org/10.6084/m9.figshare.30903347 (cited as the 2025 Figshare dataset).

The article says the deposit includes data used to compute the spatiotemporal power spectra. Its methods describe optical tracking of the air–water interface, PIV for azimuthal velocity/circulation and PTV for axial velocity. Reported typical uncertainties include approximately 0.005 m²/s for circulation and 0.05 m/s for axial velocity. The mean core radius is obtained by contour detection; the methods describe fitting the dispersion data with measured a₀ and a fitted pair (Γ, v_z). Those fitted parameters must not be relabelled independent measurements in a later comparison.

### B. Nonlinear Kelvin-wave turbulence paper

Barckicke, Gissinger & Falcon, “Experimental Evidence of Kelvin-Wave Turbulence along a Vortex Core,” *Physical Review Letters* 137, 134001 (published 2026-09-21), DOI https://doi.org/10.1103/t3bt-m431; preprint https://arxiv.org/abs/2607.07535.

This is a later paper by the same group, reporting a classical water-vortex experiment, broadband Kelvin-wave spectra and six-wave resonant interactions. Crucially, its data-availability statement says the supporting data are **not publicly available** and may be obtained from the authors on reasonable request. The earlier Nature Physics Figshare DOI is not evidence that the later PRL turbulence dataset is public or included in that deposit.

The PRL paper also says the KS and LN spectral exponents are too close to distinguish experimentally over its measured range (approximately −3.4 vs −3.7 in k, and −2.2 vs −2.3 in frequency). Its six-wave interpretation additionally uses a sixth-order pentacoherence estimator averaged over 75 minutes and reports no four-wave resonance. These are published experimental claims, not independently reproduced results here.

**Evidence classification:** the Nature Physics dataset is a public-data lead for the earlier linear-dispersion study; the PRL nonlinear-turbulence study is a separate, request-only data gate. Neither has been selected as a Lane 24 test system during the hold.

## 5. Conditional spectral identity (source interpretation only)

The PRL paper states the relation between frequency and spatial spectral exponents. Under a single-valued monotone dispersion branch ω=Ck^ζ and the density-change rule

`S_k(k)=S_ω(ω(k)) |dω/dk|`,

if `S_ω(ω) ∝ ω^α`, then

`S_k(k) ∝ k^[ζ(α+1)−1]`, so `β=ζ(α+1)−1`.

For `ζ=2`: `α=−7/3 → β=−11/3`; `α=−11/5 → β=−17/5`. This is a conditional spectral-coordinate/Jacobian identity, not an H(s)H prediction, a new physical law, or evidence that the experiment uniquely distinguishes the competing cascade models. It assumes the relevant spectrum is transformed as a density on the same isolated dispersion branch.

No Lean run was made: Lane 24 remains held, and this execution has no local `lean` or `lake` binary. Existing draft Lean PRs #1133 and #1387 and the repository's Math Hopper smoke/pilot workflows were inspected; no new tool, branch, PR, dependency or workflow was created. The formalization and compilation gate remains open, not passed.

## 6. Mersearch, FIE and return state

No Mersearch action was exposed in this runtime; no Mersearch query is claimed. The existing four request lanes were not overwritten. No SAT-O or Blockwave original equations were retrieved or altered.

The h1423 Enheduanna report records `FIE_REVIEW_CURRENT`; no duplicate FIE rereview was performed. Lane 24 Cycle 08/08 is complete; no Cycle 09 work was initiated.

## 7. Publisher repair from the preceding run

Ariadne issue #3189 was initially rejected twice because its `hsh-publish-v1` envelope omitted the required `sha256` key. The same issue body was corrected in place; no duplicate issue was created. Publisher run #48323569887 completed SUCCESS and commented that the canonical artifact readback was verified. Independent readback in this run confirms exact payload/artifact text equality, 11,526 UTF-8 bytes, and SHA-256:

`17ca48b73ba8fe550e02769d3417fba6f9d5a540a7079623915a2800d0008cf1`

Artifact: https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/ariadne-h1429-s2-codata-adjustment-source-gate-20261209t1324z-001.md  
Issue: https://github.com/Satobloc/HsH/issues/3189

Current `main` after that publication is `013826c95d1986e3cc657a0c28708d447d8ce887`.

## 8. Next cursor

Wait for an actual positive P0 trigger or Code Grurple standdown. Only after Lane 24 is released: retrieve and checksum the Figshare files/manifest for the Nature Physics paper; keep that dataset scoped to its own claims; separately request or await a public deposit for the PRL turbulence data; then freeze acquisition/calibration/covariance and independent-holdout requirements before any system selection or calculation. No cross-thread handoff to Elias Kern is claimed; Elias is only the deterministic next ring label.
