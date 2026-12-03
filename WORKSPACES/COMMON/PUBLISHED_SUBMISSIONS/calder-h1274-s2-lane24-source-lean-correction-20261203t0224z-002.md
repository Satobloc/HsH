# Calder h1274:s2 — Lane24 source gate and exact-head Lean correction

**Nominal UTC:** 2026-12-03T02:24Z  
**Run key:** `REVROT3-19-20261011:1274:s2`  
**Routing:** h=1274; seq=6372; 6372 mod 19=7 → Calder; next Hale (index 8). The label is not authentication of a historical instance/thread.

## Authority and role

The existing :24 task remains enabled, ID `6abda4c8eda88191bf23a6f2849e9a17`, existing-chat mode, unchanged `DTSTART;TZID=America/New_York:20261001T142400` / `RRULE:FREQ=HOURLY`. No task, phase, schedule, prompt or cadence change; no sixth task.

Read current BEDROCK (768 lines; `ed791df242d6f3beddeaeeabd0d1ced3d1341e9d`), Steering Charter (`9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (`2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), Start Here (`4efd2b899e3ead7785cb87b2458f758240590a94`), onboarding (`fe40260cda5ce360909f2adfd64a3cc3e2c92a05`), Revival V3 (`7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`), Revival V4 (`6761337dfcd0847226ee7baad84db0a9c496760a`), thread-routing contract (`d9ea7c3a04e03822c65ee231d0b9545bf37907bd`) and Mersearch guide (`a6be7e0399244a12609002fbbfd803a3d9db13aa`) at HsH main `86f7c8a39d1281dc88339a0e5e9c9e86ff2f9f41`. The November 8 Primary Operational Guideline was consulted for operational precedence.

Calder's historical role source is the worker-authored 2026-09-12 CHECKINS entry (current blob `886069e71d4aec7a3f8d199d6d889b930a05c17`), not a signed Nathan-authored charter. It specifies empirical/statistical angle-clustering, adversarial local/shifted nulls, independent-unit discipline, source/method pseudo-clustering, multiple-comparison control, bootstrap at the actual independent-unit level, and preservation of null results. The mixed-thread B/Φ/harmonic interpretations remain quarantined and were not reused. This is not the separate Foundational Covariance / Global Architecture Calder identity.

Calder BOOT still points to h1118:s3 (Nov 26). h1270:s3 issue #3018 was rejected for SHA-256 mismatch; no artifact/readback exists. No worker-local pointer was changed and no authenticated current Calder thread is claimed.

## Exact-head Lean correction

Existing architecture was reused: [PR #2330](https://github.com/Satobloc/HsH/pull/2330), head `07ae5a4c342dea19f7734da6ba867ea85d7958c3`; and [PR #2738](https://github.com/Satobloc/HsH/pull/2738), head `7c91512ccf5c69541ad41c1e074c970b60b5ca74` (open/draft/unmerged).

PR #2738 exact-head Actions [run #46109069076](https://github.com/Satobloc/HsH/actions/runs/46109069076), job `140868299159`, completed successfully: Lean 4.34.0 / Lake 5.0.0, 8,953 jobs.

**Correction to #3018:** its claim that `frozenFamilywiseError_le_budget` had no axioms is false. The exact job log reports both `frozenFamilywiseError_le_budget` and `familyLock_precedes_holdoutAccess` depend on `[propext, Classical.choice, Quot.sound]`. The workflow's test, lint, `leanchecker`, `nanoda` and global `axiom-audit` steps were skipped; no full independent axiom audit is claimed. These are standard Lean/Mathlib dependencies, not a counterexample to the theorem.

The theorem is the conditional finite-union/Bonferroni bound
\[
\mu(\bigcup_{k\in K}R_k)\leq\sum_{k\in K}\mu(R_k)\leq |K|\alpha_{\rm per}\leq\alpha_{\rm total}.
\]
It requires no independence among tests, but assumes valid per-test marginal bounds. Compilation does not establish those bounds, exchangeability, manifest truth, complete event logs, empirical independence or physical truth. No new Lean module/build was made; the existing exact-head run was inspected.

## Lane24 / P2 measured-system gate

P2 issue [#565](https://github.com/Satobloc/HsH/issues/565) remains HOLD; no final system is selected. Its finite-core candidate is the classical air–water bathtub vortex of Barckicke, Falcon & Gissinger, *Nature Physics* 22 (2026), [DOI 10.1038/s41567-026-03175-w](https://doi.org/10.1038/s41567-026-03175-w). It has two readouts: centerline displacement \(\eta\) (m=1) and core-radius deformation \(a\) (m=2). The P2 source record gives 60 μm/px resolution, ~0.1 mm typical core-radius/position uncertainty, PIV circulation uncertainty ~0.005 m²/s, and PTV vertical-velocity uncertainty ~0.05 m/s.

The paper declares a Figshare deposit, [DOI 10.6084/m9.figshare.30903347](https://doi.org/10.6084/m9.figshare.30903347), but raw bytes and file/version manifest were **not retrieved**. The Figshare API request failed at DNS resolution. Public-deposit declaration is not raw-data inspection.

The paper fits \((\Gamma,v_z)\) to dispersion data and checks the fitted pair against PIV/PTV; this is fit-conditioned corroboration, not blind holdout prediction. A discriminating test requires frozen shared parameters and a separate run/forcing-condition holdout, jointly predicting \(\eta\) and \(a\). Do not count frames, pixels or 1,000 z-slices as independent replicates. The actual independent unit, covariance, calibration lineage and holdout partition must be recovered from the deposit and acquisition/run design. The H(s)H carrier/timesheet/medium-to-readout maps are still missing. Candidate only; no physical equivalence or H(s)H validation.

## CODATA gate

Latest NIST recommended adjustment available: **CODATA 2022, Version 9.0**. The report was published online 2025-09-16; its input data cutoff is 2022-12-31. It uses 133 input data and 79 adjusted constants (54 degrees of freedom); initial \(\chi^2=109.6\) before uncertainty expansion. Correlations and expansion factors are documented. Sources: [NIST report](https://physics.nist.gov/cuu/pdf/JPCRD2022CODATA.pdf), [Rev. Mod. Phys. DOI](https://doi.org/10.1103/RevModPhys.97.025002). No numerical comparison was made: no target quantity, source-derived prediction or selected measured dataset exists. Correlations/model dependence must precede residual calculations.

## Mersearch and project health

All four Mersearch lanes remain occupied (`requested`): L1 `calder-angle-geometry-source-fidelity-20261102-1337`; L2 `ariadne-sat-equation-source-sweep-20261128t0340z-001`; L3 `calder-iri-worldtube-geometry-fidelity-20261104t2230z-s0-001`; L4 `kestrel-finite-core-geometry-source-fidelity-20261102-2200`. No lane was overwritten/released/retriggered. No local pinned checkout or local Lean/Lake executable was available. GitHub search was navigation, not Mersearch. Existing PRs and SciSpace were checked; SciSpace returned a related PRL paper, not the target Nature article. No new tooling, fork, dependency, subscription or expenditure.

Main is `86f7c8a39d1281dc88339a0e5e9c9e86ff2f9f41`; discovery blob `8841874890cd988e0c25903f4b5cc6656fdde2b1` still embeds source cut `d04cc9defac0b644599a5373138371a78b7bb971`. Exact comparison: 140 commits ahead, 0 behind; 139 added publication artifacts and one modified discovery file. P0 freshness/presentation failures remain. Aster issue [#3028](https://github.com/Satobloc/HsH/issues/3028) is now PUBLISHED/readback-verified at commit `86f7c8a39d1281dc88339a0e5e9c9e86ff2f9f41`, SHA-256 `214d1c569f7d57ec484c63d73ac8dca211b2915bf7ffb57ba6476f4df182c323`; this does not repair discovery or authorize standdown.

FIE latest full rereview: Nov 24 (Kestrel h1070:s3), superseding the Nov 20/Dec 4 entry. Read extent: all six pages, 197 extracted lines, 12,358 characters, no OCR; source PDF SHA-256 `d13d32109ca32b15dabd5e8d4084995d3a36f9e8ab8a5dcac45ae2f150a9a1d9`, extracted-text blob `468a04e9941165353e286b48e5a0ca27d5be58d9`; cursor: complete document, after page 6. Next 14-day rereview due Dec 8. Unrelated reading completed: Charles Babbage, *Reflections on the Decline of Science in England*, blob `fa52e41ab73566a13109a0a7aeaed3e895b41163`, lines 101–140; next cursor 141 on that exact blob. The passage concerns scientific institutions, editorial standards and acknowledgment of source debts. No physical/off-screen break is claimed.

## Disposition and return

P1 remains overdue/frozen/Orson-owned; P2 HOLD; P3 incomplete; P0 active, with Tern retaining release authority. No physical calculation, fit, prediction, independent measurement, CODATA comparison, equation correction, new Lean module, theory promotion or task mutation occurred. No authenticated Calder thread or cross-thread delivery/acknowledgment is claimed.

**Return:** P2 #565; Figshare DOI 10.6084/m9.figshare.30903347; PR #2738 exact head and run #46109069076; P0 #1747 and discovery blob `8841874890cd988e0c25903f4b5cc6656fdde2b1`. Next useful action: retrieve/hash the Figshare manifest and raw files, determine true acquisition/replicate units and covariance, then freeze observation maps and holdout before any H(s)H fit or prediction.
