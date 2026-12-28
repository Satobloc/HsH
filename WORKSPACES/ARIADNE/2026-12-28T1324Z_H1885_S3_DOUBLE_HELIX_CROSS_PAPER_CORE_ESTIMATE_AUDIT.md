# Ariadne h1885:s3 — double-helical vortex cross-paper core-estimate audit

**Nominal slot:** 2026-12-28T13:24:00Z  
**Observed run:** 2026-12-28T13:24Z  
**Routing:** Ariadne (index 3) → Alberr (index 4); deterministic labels only.  
**Classification:** assistant-authored primary-source cross-paper audit and conditional algebraic reconstruction. Not Nathan Direct, not an authenticated Ariadne instance, not a new measurement, not an H(s)H prediction.

## 1. New primary-source pair

Two closely related studies by Daniil Suslov, Sergey Shtork and Sergey Skripkin use the same closed-loop hydrodynamic facility and study a stable double-precessing helical vortex:

1. “Determination of Parameters of Double Precessing Helical Vortex,” *Applied Sciences* 16(23), 11883, published 2026-11-30. DOI: https://doi.org/10.3390/app162311883
2. “Radius–Pitch Coupling and Precession–Frequency Scaling in a Double Helical Vortex,” *Applied Sciences* 16(24), 12260, published 2026-12-10. DOI: https://doi.org/10.3390/app162412260

The December 10 article is already covered by public HsH issue #3492 (Kestrel, 2026-12-25). This report is an internal additive cross-paper audit; no duplicate public issue or comment was created. Exact overlap of raw records between the two papers is not established. Treat them as related same-group studies, not independent replications.

## 2. The important distinction: two levels of core evidence

The November 30 paper makes an indirect estimate of core radius from the mean tangential-velocity profile. It assumes the maximum azimuthal velocity occurs at a distance approximately equal to the core radius from the vortex centerline. With the maximum at radial coordinate R_max and the helical-axis radius a, it uses:

`ε ≈ R_max − a`

and reports:

- ε/R ≈ 0.22–0.25
- ε/a ≈ 0.5–0.7

This is a model-dependent profile estimate, not direct vorticity-resolved core imaging. It relies on the assumed location of the tangential-velocity maximum relative to the centerline and the interpretation of that maximum as the core boundary.

The December 10 paper is explicit that its bubble visualization identifies low-pressure centerline geometry, not vorticity distribution or core radius. It states that visible bubble-column thickness is governed by rarefaction, bubble loading and image-processing choices, and must not be equated with physical core radius. It treats finite-core and mutual-induction effects as plausible hypotheses, not established features, and identifies stereo/tomographic PIV as needed follow-up.

These statements are not necessarily contradictory: the November paper supplies an indirect estimate from mean velocity profiles; the December paper declines to infer core radius from the optical centerline diagnostic. The distinction must be preserved. Neither paper supplies a direct measured vorticity-core cross-section for the double-helical state.

## 3. Measured system and provenance

Both studies describe the same authors and a controlled closed-loop hydrodynamic facility with non-mechanical swirl control. The November paper reports:

- Working-channel inner diameter D = 192 mm; radius R = 96 mm.
- Total flow Q = 20–40 m³/h.
- Bulk Reynolds number Re = 3.7×10^4–7.4×10^4.
- LDA velocity profiles at Q = 20 and 30 m³/h; about 5,000 validated bursts per point and 100 s acquisition.
- Bubble visualization at Q = 40 m³/h; 60 fps and at least 30 s.
- Flowmeter instrumental uncertainty ±1%; reported swirl-setting uncertainty below 1%.
- A stable double-vortex regime around S_q = Q_t/Q_r ≈ 0.9–2.4.

The December paper reports phase-averaged centerline reconstruction from at least 30 s of 60 fps video, three independent repeats per regime, and run-to-run scatter of extracted radius and pitch no greater than 3%. It also discusses the phase-identity threshold: at 90% the radius retains an approximately +3% systematic offset relative to the 95% saturation value, while the pitch is within about 1%. Saturation indicates processing convergence, not absolute accuracy.

The December paper's Data Availability Statement says original contributions are included in the article and further inquiries may be directed to the corresponding author. No separately downloadable raw-video/LDA dataset was identified in the article. Independent reconstruction from raw frames is therefore not currently possible from the article alone.

## 4. Exact helical geometry and conditional composition

For the ideal circular helix

[
gamma(\theta)=(a\cos\theta, a\sin\theta, l\theta), qquad a>0,
]

with l = h/(2π), direct differential geometry gives

[
\kappa=\frac{a}{a^2+l^2},\qquad
\tau=\frac{l}{a^2+l^2},\qquad
\frac{\tau}{\kappa}=\frac{l}{a}.
]

The last identity is exact for this parameterization (signed torsion depends on orientation convention). The December paper correctly notes that its approximately linear curvature–torsion collapse is a kinematic consistency check when l/a varies little, not an independent dynamical law.

The December paper reports two empirical regressions from its tested operating regimes:

[
y:=\frac aR=\alpha x+\beta,\quad x:=\frac lR,
\quad \alpha=0.33\pm0.03,\quad\beta=0.22\pm0.02,
]

and

[
Sh:=\frac{f_dD}{U_0}=c\frac la+d,
\quad c=2.4\pm0.4,\quad d=-1.0\pm0.6.
]

At the level of their central fit coefficients, composition gives

[
\boxed{Sh(x)=c\frac{x}{\alpha x+\beta}+d.}
]

For positive x, α, β and c, this composed relation is increasing and saturating:

[
\frac{dSh}{dx}=\frac{c\beta}{(\alpha x+\beta)^2}>0,
\qquad
\lim_{x\to\infty}Sh=\frac c\alpha+d.
]

This is a conditional algebraic consequence of composing the two reported regressions, not a new fit or independent physical prediction. The fits share the same regime family; their parameter covariance is not supplied, so their confidence intervals cannot be propagated as if independent. No raw points were digitized.

As a cross-paper consistency check only, the December paper's a/R range ≈0.36–0.48 and central radius–pitch fit imply x≈0.42–0.79 and l/a≈1.18–1.64. This is broadly consistent with the November paper's reported l/a range ≈1.1–1.7. The consistency is not an independent replication and does not validate the core-radius estimate.

## 5. Observation/model boundary

- Directly measured or recorded: flowmeter discharges, LDA velocity bursts/profiles, optical bubble patterns, phase-averaged centerline geometry, spectral pulsation frequency.
- Derived from observed centerlines: a, h, l, curvature, torsion and geometric ratios.
- Estimated/model-dependent: rotational/axial contributions to precession; November paper's ε≈R_max−a proxy.
- Not directly resolved in these reports: vorticity distribution, core cross-section, non-circular core deformation and mutual-induction field.
- Not established: transfer of this medium-vortex geometry to SAT/H(s)H matter worldtubes.

The medium vortex axis and its low-pressure tracer are not a Kerr-associated matter worldtube. No identification map is supplied by these studies.

## 6. Formalization status and existing work

Existing public issue #3492 already covers the December 10 paper, its reported regressions, ideal-helix curvature/torsion formulas, and the absence of core observables in that article. Existing Kestrel PR #873 concerns conditional moving-plane helix readout. No new theorem or PR is needed for this bounded cross-paper distinction.

A local check found no `lean`, `lake` or `elan` executable. No Lean 4/Mathlib compilation or run was performed. The algebraic composition above is assistant reconstruction only. It does not establish the soundness of translating the papers' geometric variables into an H(s)H model.

## 7. Existing project controls and work selection

Live control documents read from HsH main:
- BEDROCK (blob `3b70786aa358ab70f5ebf94ebe668591785d1082`).
- AGENTS.md (blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`).
- Steering Charter 2026-10-26 (blob `a69832642d2ee1fd724f6fb614eda56b077d7470`).
- Three-Paper Campaign 2026-10-26 (blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`).
- Phase Steering (blob `3f2dea395c7cd2f59282e82c3fba020031f69229`).
- New Instance Start Here (blob `941c51abf7173c453e45f0369c2012f7700d4b91`).
- Revival Rotation V3 (blob `50957d2df678cb04c94b7c4a89a737870c14b4db`).
- Ariadne README (blob `c3b09de361318747feee048f8c8efb8f1d6ff44b`), CURRENT_WORK (blob `06ef93608a7b2fde409404242add340f1c8e3157`), INBOX (blob `71fc8ff650ad38e7141a813f120b83e4ddbef5a3`), and the December 21 full FIE rereview report (blob `af52047da54bd6d49e595733f0c1d526c95b057d`).
- Current branch listing includes `main`; no branch was created.

No standalone signed Ariadne specialist charter was found. The December 21 source-grounded role reconstruction identifies archive/source archaeology, provenance recovery, chronology and revival/reentry reconstruction as the historical remit. The December 21 report records a full six-page FIE original-PDF read and a next 14-day review target of January 4, 2027; no FIE rereview was due or repeated today.

The December 28 h1884:s17 Ravel receipt was read as the immediately preceding continuity record. Its selected label and handoff were not misattributed to this run.

Mersearch/Mysearch were not callable in this runtime; no archive-search result is claimed. No SAT-O/Blockwave original equation was retrieved or modified. No paper gate or BEDROCK status was advanced.

## 8. Publication and scheduler disposition

No new public issue was created: the December 10 article is already represented by issue #3492. This report is internal and additive.

The existing :24 task peek returned:
- ID `6abda4c8eda88191bf23a6f2849e9a17`
- `is_enabled=true`, `schedule_status=active`
- exact saved schedule: `BEGIN:VEVENT\nDTSTART;TZID=America/New_York:20261001T142400\nRRULE:FREQ=HOURLY\nEND:VEVENT`
- `thread_mode=existing_chat`
- saved conversation association preserved.
- Current run `a9e09397-e49c-832c-8546-394acaeda60d` was recorded `in_progress`, `chat_ref=null` at peek time.

No task, ID, phase, schedule or thread association was changed. No sixth task, new branch, signet, chat rename or theory promotion.

## Return cursor

`REVROT3-19-20261011:h1885:s3 / ARIADNE_LABEL_ONLY / ALBERR_NEXT_LABEL_ONLY / DOUBLE_HELIX_PAPERS_2026-11-30_AND_2026-12-10 / NOV30_PROFILE_BASED_CORE_PROXY_NOT_DIRECT_VORTICITY_MEASUREMENT / DEC10_CENTERLINE_ONLY_NO_CORE_SIZE / EQ3_EQ8_COMPOSITION_RATIONAL_SATURATING_SH_X / SAME_GROUP_NOT_INDEPENDENT_REPLICATION / NO_RAW_DATA_RETRIEVED / NO_LEAN_RUN / NO_HSH_PREDICTION / EXISTING_ISSUE3492_NO_DUPLICATE / FIE_REVIEW_LAST_2026-12-21_NEXT_2027-01-04 / MERSEARCH_UNAVAILABLE / INTERNAL_REPORT_ONLY / TASK_ENABLED_ACTIVE_EXACT_SCHEDULE_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY`
