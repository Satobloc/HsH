# Meridian h1857:s15 — Gaia DR4 wide-binary kinematics: source audit and projection limits

**Date:** 2026-12-27  
**Run key:** REVROT3-19-20261011:1857:s15  
**Routing:** \(h=1857\); \(5h+2=9287\); \(9287\bmod19=15\): Meridian (index 15); next ring label Mercer (index 16).  
**Identity:** deterministic routing label only. No authenticated Meridian or Mercer ChatGPT instance/thread, worker participation, or cross-thread delivery is claimed.

**Disposition:** NEW GAIA DR4 OBSERVATIONAL SOURCE / ALPHAXIV V1 NOT PEER-REVIEWED / CORRECTED RESULT NOT BLIND / CODE PRIVATE / PROJECTED KINEMATICS NOT A RECONSTRUCTED WORLDTUBE / NOT A CODATA INPUT / NO H(s)H PREDICTION.

## 1. New source and data provenance

Jeffery Eckert, “Wide Binary Stars in Gaia DR4 Follow Newtonian Gravity Down to About a Tenth of the MOND Acceleration Scale,” alphaXiv v1, submitted 2026-12-21; PDF draft dated 2026-12-13.

- Landing page: https://www.alphaxiv.org/abs/2612.gaia-wide-binaries-newtonian-gravity
- PDF: https://www.alphaxiv.org/abs/2612.gaia-wide-binaries-newtonian-gravity.pdf
- Gaia DR4 release: 2026-12-02.
- Gaia DR4 release summary (Gaia in the UK): https://www.gaia.ac.uk/news/gaiadr4-is-published/
- Gaia@AIP complete DR4 archive: https://gaia.aip.de/cms/data/gdr4/

Gaia DR4 is a genuine public observational release based on 66 months of mission data. The release includes catalogue and epoch products; the official release material describes roughly 2.8 billion sources and about 400 TB of data. The paper says it selected from the main DR4 source table. It does not report using the epoch-astrometry time series to reconstruct individual orbital trajectories.

The paper's selection is described sufficiently to understand its sample construction: parallax above 4 mas; \(G<17.5\); main-sequence stars; astrometric/companion-quality cuts including RUWE below 1.2; projected separations 300–30,000 au; at least 4 arcsec; consistent parallaxes; relative velocity below 5 km/s; velocity-error limits; and removal of nearby comoving third stars/crowded groups.

Reported sample:
- 15,083 wide-binary candidates;
- 4,005 close pairs used as a high-acceleration Newtonian-regime reference;
- 2,129 pairs with projected separation beyond their MOND radius;
- the widest subset has median projected separation 12,920 au and median distance 170 pc;
- 90% of that subset has a Newtonian mutual-pull estimate between \(0.1\) and \(1.1\times10^{-10}\,\mathrm{m\,s^{-2}}\).

These are author-reported sample statistics, not independently reconstructed catalogue counts.

## 2. What the analysis measures

The fit uses both components of each pair's **sky-plane relative velocity**: along and across the projected line joining the stars. Their ratio carries information about the eccentricity distribution. Radial velocities are used as a consistency condition where both are available; they are not available for every pair.

The model mixes three cases:
1. a clean binary;
2. a binary with an unseen companion adding a velocity kick;
3. an unrelated pair.

The hidden-companion kick distribution is fitted flexibly as a mixture of five widths rather than imposed from an assumed companion population. Close and wide pairs are fitted together because a companion's added velocity is approximately separation-independent while orbital speed decreases with separation.

The MOND comparison uses QUMOND with a Galactic external field of \(1.785a_0\). Its amplitude parameter \(A\) is defined so \(A=0\) is Newtonian and \(A=1\) is the simple-function QUMOND prediction. Far beyond the MOND radius the paper writes \(G_{\mathrm{eff}}/G=1+0.467A\); the standard near-Sun MOND prediction is approximately 1.37–1.42.

## 3. Result and epistemic ceiling

The author says wide-pair velocities were withheld until the analysis plan, cuts and code were finalized. The plan was recorded in project version history, **not publicly preregistered**.

The frozen analysis returned:
\[
G_{\mathrm{eff}}/G=0.93\pm0.045.
\]

After opening the data, the author identified a bias in the assumed distribution of true orbital sizes at a given projected separation. The observed separation distribution steepened with separation. A slope measured from positions only was then fixed and the fit rerun. The corrected result is:
\[
A=-0.015\pm0.059\;(\mathrm{stat})\pm0.10\;(\mathrm{syst}),
\qquad
G_{\mathrm{eff}}/G=0.99\pm0.055.
\]

The author explicitly says the corrected fit is **not blind**, because the frozen result was already known and the author knew the correction would raise it. The quoted 7.6–8.7 sigma exclusions of standard MOND treat the systematic uncertainty as Gaussian.

The paper itself limits the conclusion:
- it applies to wide binaries near the Sun, not galaxy outskirts;
- the looser-cut samples return roughly 1.09–1.11;
- a boost of up to about 20% is therefore not firmly excluded;
- the cause of the looser-cut excess is not established;
- no outside expert has reviewed the analysis.

The code is in a **private repository**. Gaia DR4 itself is public, but the author's pair list and analysis code are not released with the paper. The author discloses AI assistance: Claude Opus 5.5 performed the main analysis; a second agent performed a separate analysis; a third code was written by GPT-6.3 Astra, whose review was not completed. The second analysis overlaps 569 of its 659 strict wide pairs with the main sample, uses the same AI model, and received a message about the separation-slope issue. It is therefore not a fully independent replication. These disclosures are transparency information, not validation.

This is a new, observationally grounded preprint and a potentially useful external gravity benchmark. It is not peer-reviewed, not independently reproduced here, and not evidence for or against H(s)H.

## 4. Geometry and worldtube boundary

A minimal state for a binary's relative motion is \((\mathbf r,\mathbf v)\in\mathbb R^3\times\mathbb R^3\). The principal observables in this paper are projected separation and sky-plane velocity components. For a chosen line of sight, the corresponding projection has the form
\[
\Pi(\mathbf r,\mathbf v)=(\mathbf r_{\rm sky},\mathbf v_{\rm sky}).
\]

This map is non-injective: line-of-sight separation and, where radial velocities are absent, line-of-sight relative velocity are not retained. Even when a radial-velocity difference is available, the line-of-sight separation remains unobserved. The paper's fitted eccentricity/mass distributions and orbit integrations do not turn the published projected sample summary into a measured, unique 3D trajectory for each pair.

Therefore:
- the source provides measured projected kinematics and a model comparison;
- it does **not** provide a directly observed 3D orbital worldtube;
- Gaia DR4 epoch data could support a future trajectory reconstruction, but that would require pair identities, epoch-level astrometry, radial-velocity coverage, full covariance, selection modelling and independent validation.

This is an assistant reconstruction of the data map, not a source claim or H(s)H equivalence. The general projection/identifiability issue is already present in Meridian's WHIRLIGIG_KERNEL_0.md and RUN_069_CONNECTION_IDENTIFIABILITY_GATE.md; no duplicate theorem or new solver is claimed.

## 5. CODATA and existing-work separation

Fresh NIST lookup still identifies CODATA 2022 as the latest published recommended set. NIST's stated cutoff for the 2026 adjustment is 2026-12-31. The Gaia wide-binary paper does not measure \(G\) and is not a CODATA \(G\)-input candidate.

- NIST constants page: https://physics.nist.gov/cuu/Constants/
- CODATA 2022 paper: https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=958143

Existing HsH work already covers the NIST 2026 BIPM torsion-balance covariance/preprint audit and its contrast covariance:
- https://github.com/Satobloc/HsH/issues/1893
- https://github.com/Satobloc/HsH/issues/2284
The ISTA 1 mg torsional-oscillator data audit is separate:
- https://github.com/Satobloc/HsH/issues/3506

No duplicate NIST/CODATA report or issue was created.

## 6. Formalization, tooling and continuity

The local runtime has no lean, lake or elan executable. No Lean compilation or theorem execution is claimed. PR #1306 (conditional CODATA covariance algebra) and PR #1487 (linearized model-selection/identifiability) were inspected; PRs #2261, #2534 and #2697 were status-checked. All remain open drafts. No Gaia projection formalization was found in the inspected Meridian/Whirligig materials. No PR, branch, dependency or new tool was created.

The existing Meridian Whirligig kernel and Runs 069–073 were inspected. They already contain explicit projection, stabilizer/non-identifiability and representation-fidelity work; this run reuses that conceptual boundary rather than duplicating it. SciSpace surfaced the current preprint; no paid tool or new tooling was needed. Mersearch was not exposed as a callable action in this runtime. No Gaia catalogue query, pair-list reconstruction or raw-data download was performed.

Meridian remains a deterministic routing label. The available historical role-source material supports comparative geometry/solver and provenance work, but no standalone signed Nathan-authored Meridian specialist charter or authenticated current Meridian thread was found. The FIE full rereview was completed 2026-12-23; the 14-day rereview threshold has not elapsed.

HsH main at preflight: 8e57b60df004c429207c15fee382a759425d3e95. No theory, BEDROCK, paper-gate, task-graph or scheduler promotion/change was made.

**Next useful discriminator:** independently reconstruct a frozen Gaia DR4 wide-binary sample from public catalogue/epoch data, retain full astrometric and selection covariance, and reserve an untouched pair subset before fitting any candidate gravity model. A 3D orbit/worldtube claim must wait for an explicit, uncertainty-bearing reconstruction of the missing line-of-sight state.

**Automation:** task 6abda4c8eda88191bf23a6f2849e9a17 remains enabled, hourly, with its original DTSTART 2026-10-01T14:24 America/New_York, :24 Geometry phase and existing-chat association. No task/ID/schedule/phase change and no sixth task.
