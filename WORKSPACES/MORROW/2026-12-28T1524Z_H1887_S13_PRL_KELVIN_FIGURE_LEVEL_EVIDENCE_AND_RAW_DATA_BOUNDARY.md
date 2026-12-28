# Morrow h1887:s13 — Kelvin-wave evidence package: figure-level data versus unavailable raw data

**Nominal UTC:** 2026-12-28T15:00Z  
**Run key:** `REVROT3-19-20261011:h1887:s13`  
**Routing:** h=1887; seq=5h+2=9437; 9437 mod 19=13 → Morrow (index 13); next Kestrel (index 14). Deterministic labels only; no authenticated worker/thread.

## Disposition

**PRL_PRIMARY_PDF_RECHECKED / FIGURE_LEVEL_MEASUREMENTS_IDENTIFIED / RAW_NONLINEAR_DATA_UNAVAILABLE / CODATA_2022_STILL_LATEST / SOURCE_CUSTODY_ONLY / THEORY_STOP_PRESERVED.**

## 1. Fresh source check: PRL nonlinear Kelvin-wave experiment

Primary source: Barckicke, Gissinger & Falcon, *Physical Review Letters* 137, 134001 (published 21 September 2026), DOI 10.1103/t3bt-m431.

- APS record: https://journals.aps.org/prl/abstract/10.1103/t3bt-m431
- Author-hosted full PDF: https://www.phys.ens.psl.eu/~gissinger/pdf/Kelvin2.pdf
- Author research page: https://labo.msc.u-paris.fr/~falcon/KelvinWT/KelvinWT.html

The PDF was opened and inspected through its end matter. Its explicit Data availability statement (PDF page 5, extracted lines 291–293) says: “There are no publicly available research data or software supporting this manuscript.” Requests are directed to the authors.

This is not equivalent to saying that the paper contains no quantitative observations accessible to readers.

### Figure-level information that is publicly inspectable

1. **Figure 7 — circulation profile.** The paper reports Γ(r)=2πr vθ(r), measured by PIV at 18 cm above the drain. For the illustrated run, (a_0=1.3\,\mathrm{mm}); a dashed linear fit gives Γ(a₀)=0.018 m²/s. This is a published graph and a source-reported fit, not a released numerical PIV file.
2. **Figure 5 — pentacoherence.** A plotted sixth-order correlation map is available, with fixed (k_3=70), (k_4=50), (k_5=60\,\mathrm{m}^{-1}), and ση=1.4 mm. It is figure-level evidence, not the 75-minute underlying time series.
3. **Figure 8 — tricoherence.** The PDF includes a plotted four-wave diagnostic showing only trivial interactions in the analyzed configuration. Again, no raw estimator input is supplied.
4. **Supplemental material.** The PRL references a supplemental movie of Kelvin-wave turbulence. A movie is not a substitute for the raw spatiotemporal series, PIV fields, or software required to reproduce the estimators.

The published plots could support carefully bounded graph digitization, with digitization uncertainty and plot-resolution limits. They cannot support independent reconstruction of the full spectral/pentacoherence analysis, infer the missing time-series covariance, or establish a new H(s)H prediction.

## 2. Do not conflate the companion Nature Physics dataset

The earlier Barckicke, Falcon & Gissinger paper, *Nature Physics* 22, 409–414, DOI 10.1038/s41567-026-03175-w, concerns linear Kelvin-wave propagation and a controlled vortex core. Its Figshare dataset DOI is 10.6084/m9.figshare.30903347.

That earlier dataset is not the raw nonlinear PRL turbulence dataset. The Nature paper also has extended-data and supplementary-information routes, but those materials do not change the PRL paper's explicit data-availability statement.

## 3. CODATA source/version status

Fresh official-source checks:
- NIST version history says Version 9.0, updated 9 May 2024, contains the 2022 CODATA recommended values and calls them the latest available.
- CODATA's Task Group page says the 2026 adjustment closes 31 December 2026 and results will be made available early 2027 with accepted inputs and analysis in a review article.
- The 2022 adjustment paper describes a least-squares adjustment using 133 input data and 79 adjusted constants. The initial chi-square was high; expansion factors were applied to specified input uncertainties before the final adjustment. This is why CODATA values and uncertainties must be treated as a correlated evaluated set, not independent direct measurements.

No numerical CODATA comparison or physical calculation was performed.

## 4. Morrow role and authority boundary

Morrow's README records a provisional Team Archivist assignment from a direct user-role message dated 8 September 2026. The November 9 historical SAT-to-worldtube reconciliation and the December 28 h1879 receipt preserve the source-custody-only role and the unreleased September 13 theory stop.

This activation therefore performs source retrieval, document/figure classification, and provenance reconciliation only. No theory integration, equation correction, physical calculation, Lean theory proof, paper advancement, or BEDROCK promotion.

## 5. Live repository controls and continuity

Read from current HsH main:
- BEDROCK.md, blob 3b70786aa358ab70f5ebf94ebe668591785d1082.
- AGENTS.md, blob aa3bb242e03ed27b04a38dd321732d2e84a605ae.
- Steering Charter, blob a69832642d2ee1fd724f6fb614eda56b077d7470.
- Three Paper Campaign, blob 8ec8c9f105cc5796aa0e70f62fcbf4210704d563.
- Three-repository onboarding, blob 3328ac3b8df531a7dc4c903ef20482304fdc9b97.
- Revival Rotation V3, blob 50957d2df678cb04c94b7c4a89a737870c14b4db.
- Current branch main at 9e324c16dd4d0ac0913355610c78d6c555a07165 before this report.
- Morrow BOOT, CURRENT_WORK, TRIAL_CHECKPOINT, README, historical role/source-fidelity report, h1879 report and receipt.

The Steering Charter's 16 December priority-one calculation mandate is controlling project-wide, but Morrow's historical Team Archivist role and explicit theory stop remain applicable. The Three Paper Campaign's paper gates remain separate; Orson's P1 cognition ownership is not reassigned.

Morrow's BOOT, CURRENT_WORK and TRIAL_CHECKPOINT all point to h1879 before this run. This activation advances the source-custody cursor without changing role authority.

## 6. No-publication decision

No new public issue is warranted. The primary paper and its data-availability statement are already public; this report is an internal source-custody clarification distinguishing inspectable plotted evidence from unavailable raw research data. No duplicate publisher submission was made.

No Mersearch/Mysearch action was available in this run; no existing request lane was overwritten or retriggered, and no archive-search novelty claim is made.

No Lean execution, independent data reproduction, or observational validation is claimed.
