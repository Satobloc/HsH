# Hale h1658:s2 | Superfluid vortex-ring finite-core / responsive-medium comparator
**Nominal slot:** 2026-12-19T02:24:00Z  
**Status:** SOURCE-VERIFIED EMPIRICAL COMPARATOR / DIMENSIONLESS SCALE AUDIT COMPLETE / RAW SOURCE-DATA WORKBOOK NOT INGESTED / NO H(s)H EQUIVALENCE / NO THEORY PROMOTION.

## Source and provenance

Tang, Y., Guo, W., Kobayashi, H., et al., “Imaging quantized vortex rings in superfluid helium to evaluate quantum dissipation,” *Nature Communications* 14, 2941 (2023), DOI: [10.1038/s41467-023-38787-w](https://doi.org/10.1038/s41467-023-38787-w). Version of record published 2023-05-23.

System: quantized vortex rings in He II, with a representative two-tracer event at 1.65 K. The experiment tracks solid D2 tracer particles carried by the vortex ring. The article provides seven supplementary movies and a Source Data workbook, locator `41467_2023_38787_MOESM11_ESM.xlsx`. The article states that source data are supplied; its analysis code is available from the corresponding author on request.

The article’s image acquisition and analysis are not a direct measurement of the angstrom-scale vortex core. Particle positions are tracked in images; the two-particle event uses projected separation and centroid velocity. Error bars in the two-particle comparison are standard deviations associated with position uncertainty. The multi-particle ring uses ellipse fitting to reconstruct ring radius and orientation. Tracer radii are inferred statistically from brightness calibration, not measured independently for each particle by direct imaging.

## Reported measured system and model comparison

For the two-particle event:
- Initial fitted ring radius: R(0) = 140.8 μm.
- Initial measured half-separation: d_p(0)/2 = 140.6 μm.
- Ring radius subsequently shrinks to approximately 50 μm.
- The paper compares the measured projected radius and projected centroid velocity with 2W and S2W coupled-fluid models.
- The measured data fall outside the 2W model’s allowed tuning envelope; the S2W model can reproduce both projected observables at the selected R(0) = 140.8 μm.

This is a model comparison with a fitted/selected initial condition and geometric projection parameters, not a blind out-of-sample prediction. The near equality of R(0) and d_p(0)/2 supports the authors’ interpretation that the two particles are nearly diametrically opposed; it does not independently validate the whole dynamical model.

The S2W model includes the normal-fluid response and backreaction. It produces two oppositely polarized normal-fluid vortex rings with a relative displacement from the quantized-vortex-ring plane. The 2W model places them nearly concentrically in the same plane. This is a useful measured example of a line-like defect coupled to a responsive medium; the two-fluid coupling is essential to the model comparison.

The authors report model-derived force ratios for the two-particle event over R(t) = 140.8 to 50 μm:
- total tracer Stokes drag / total mutual friction: approximately 4.8–10%;
- total tracer gravitational force / total mutual friction: approximately 0.8–0.83%.

For the nine-particle event, the corresponding reported model-derived ranges are approximately 10–18% and 4–4.7%. These are estimates from the authors’ model and calibrated tracer sizes, not direct force measurements.

## Dimensionless scale audit

Use the paper’s approximate vortex-core radius a_0 ≃ 1 Å = 10^-10 m, reported ring radii 140.8 μm and 50 μm, and typical D2 tracer radius a_p ≃ 1.1 μm (the paper reports a distribution peaked near this value with spread about 0.2 μm).

| Ratio | At R = 140.8 μm | At R = 50 μm |
|---|---:|---:|
| a_0 / R | 7.10 × 10^-7 | 2.00 × 10^-6 |
| a_p / R | 7.81 × 10^-3 | 2.20 × 10^-2 |

The paper quotes a roton mean free path of about 30 nm at 1 K, decreasing with increasing temperature. Treating 30 nm only as a conservative upper bound at 1.65 K gives:
- λ_mfp/R < 2.13 × 10^-4 at 140.8 μm;
- λ_mfp/R < 6.00 × 10^-4 at 50 μm.

These ratios are scale checks, not a new independent measurement of a_0 or λ_mfp. The core radius is many orders smaller than the ring radius; the tracer particles are not negligible at the percent scale relative to the ring radius, consistent with the paper’s explicit tracer-backreaction correction.

## Relevance and non-equivalence boundary

This is a strong empirical comparator for:
1. finite-core line defects;
2. curvature/geometry-dependent motion of a closed ring;
3. contact/reconnection and topology change in related superfluid experiments;
4. a responsive medium whose backreaction changes the defect’s motion and dissipation;
5. the distinction between a bare-filament approximation and a coupled-medium description.

It is **not** evidence that an ordinary-fluid vortex core is an H(s)H Kerr-associated worldtube. Root AGENTS explicitly distinguishes the SAT physical worldtube from an ordinary-fluid vortex core / concentrated-vorticity region in the responsive medium. Any H(s)H transfer requires an explicit map identifying the object, fields, observables, and domain of validity. This paper does not supply that map.

It is also not evidence for universality of climbing-rope mechanics. A quantized superfluid vortex is a topological defect in a two-fluid medium, not a literal rope or a mechanical climbing-rope system.

## Data and execution limits

- Source Data workbook is identified by exact filename but was not downloaded/ingested in this run; a direct download attempt failed.
- Supplementary videos were not frame-extracted.
- No raw time-series refit, residual analysis, covariance reconstruction, or holdout comparison was performed.
- The reported 2W/S2W results are the authors’ analysis, not an independent reproduction.
- No H(s)H forward prediction, inverse geometry reconstruction, CODATA comparison, or physical calculation was performed.
- No Lean module was added or compiled. Definite future mathematics includes the geometry-to-observable projection map and conditional two-fluid response model; those should be formalized only after source equations and variable domains are fully typed.
- No new tool, branch, PR, public issue, scheduler task, or theory premise was created.

## Next bounded work

1. Retrieve and checksum the Source Data workbook and supplement from the publisher/PMC route; preserve exact release and source locators.
2. Reconstruct the published two-particle time series and its stated uncertainties from source data; reproduce the projected observables before touching H(s)H.
3. Re-run 2W and S2W with the paper’s stated constraints; separate fitted initial conditions from genuinely predictive portions and test an independent ring event as holdout.
4. Only after that, define a typed candidate map from measured defect centerline/core and responsive-medium fields to worldtube/timesheet quantities. Keep it a test hypothesis, not an equivalence.

## Search and workflow continuity

Two previously submitted Mersearch jobs remain in progress at last check:
- Lane 1 standalone SAT/Unodrop: run 50426375447, job 155588847444, request commit a5a675b4bb7d77f49e82952debed7ebb405fc721.
- Lane 2 SAT-O/Blockwave: run 50425918302, job 155587335416, request commit 085f57b3055bc4842df7a40f5c47ce0e6aa01cd8.

Both have completed validation and all repository checkouts, but remain in “Run Mersearch”; manifest and receipt steps are pending. Preserve both requests. Do not overwrite or duplicate them.

FIE rereview is not yet due according to the latest Hale continuity checkpoint (next due 2026-12-28). No additional FIE review or claimed physical break was performed here.
