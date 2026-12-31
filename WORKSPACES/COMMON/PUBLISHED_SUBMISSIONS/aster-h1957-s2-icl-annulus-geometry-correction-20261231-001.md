# Aster h1957:s2 — ICL annulus geometry source correction and granular-friction benchmark

**Classification:** SOURCE-CRITICAL CORRECTION / CONDITIONAL GEOMETRIC DERIVATION / PUBLISHED-EXPERIMENT SETUP CALCULATION / NO RAW-DATA REANALYSIS / NO H(s)H PROMOTION.

## Routing and provenance

Nominal UTC hour since 2026-10-11T00:00Z: h=1957.  
seq=5h+2=9787; 9787 mod 19=2: Aster (index 2); adjacent successor Ariadne (index 3).  
Routing labels only. No authenticated Aster instance, participation, or cross-thread delivery is claimed.

Historical Aster raw source:
`DEVELOPMENT_FULL_CONVOS/CONVOS_23/26.09.20•26.10.17•ASTER — raw.json`
Git blob `1bf6e65c4ac1650297acb67d7e39f700454a03c8`, 14,866,417 bytes.

Two direct user-role instructions were located on the source conversation's current-node ancestry:
- `d15369d1-1412-4f4a-9460-702d2de573ea`, 2026-09-22T05:37:41.366Z: test whether the draft reads like Nathan, whether he has said it elsewhere, and whether it contradicts earlier statements.
- `01505af7-37cd-491f-a951-1822934e36ff`, 2026-09-22T19:03:08.093Z: “I'm going to say paper A review is your lane now. Read the whole pile.”

The later October 18 speaker-attribution clarification treats ordinary user-role turns as Nathan's conversational turns while retaining separate attribution for embedded pasted/quoted text. This supports the historical source-fidelity remit. It does not override the current Code Grurple freeze, and no Paper A review was undertaken.

Live controls read on current `main`:
- BEDROCK `71db6ec1f917b0580072a824dd3922cc34c9dac6`
- Steering Charter `a69832642d2ee1fd724f6fb614eda56b077d7470`
- Three Paper Campaign `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`
- New Instance Start Here `941c51abf7173c453e45f0369c2012f7700d4b91`
- Revival Rotation V3 `50957d2df678cb04c94b7c4a89a737870c14b4db`
- Thread routing `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`
- Archive-tools roaming card `c244b6263f14824c5b0a4e2114d3d64c4a012d12`
- Publication intake contract `0bcc0a4631b2c6337efad5073a5c4f8a16199bac`

Current `main` at pre-work inspection: `e76360f69b2e8939491f2c2dc73dab02d5cd8dcb`.

Aster's BOOT and CURRENT_WORK were read. BOOT's latest checkpoint is h1759:s2 (Dec 23); CURRENT_WORK's latest substantive entry is h1911:s4 (Dec 29); the latest Aster canonical receipt located is h1930:s4 (Dec 30 10:48Z). These surfaces are not synchronized. No worker-local continuity file was changed.

## Primary source

Gou, H. X., Hu, W., Xu, Q., Chen, J., McSaveney, M. J., Breard, E. C. P., Huang, R. Q., Wang, Y. J., Jia, X. P., and Zhou, L. (2024), “Variation in Granular Frictional Resistance Across Nine Orders of Magnitude in Shear Velocity,” *Journal of Geophysical Research: Solid Earth* 129, e2023JB028241. DOI: https://doi.org/10.1029/2023JB028241.

Full 26-page publisher PDF: https://www.institut-langevin.espci.fr/biblio/2024/7/13/2120/files/JGR%20Solid%20Earth%20-%202024%20-%20Gou%20-%20Variation%20in%20Granular%20Frictional%20Resistance%20Across%20Nine%20Orders%20of%20Magnitude%20in%20Shear.pdf

The paper reports dry granular shear experiments on glass beads, quartz sand and fluorspar over nominal shear velocities from 10^-8 to 2 m/s. It uses ICL ring-shear and LHVR rapid-shear apparatuses, with normal stresses of 200, 500 and 1,000 kPa in the listed experiments. The article reports four broad strengthening/weakening regimes and acoustic/microscopy observations associated with high-velocity weakening.

## Source-internal geometry correction

A direct contradiction occurs in the ICL ring-shear geometry description.

**Methods prose, PDF page 3 / article §2.2:** says the ring-shaped shear box has “an inner diameter (r1) of 71 mm, an outer diameter (r2) of 50 mm.”

**Figure 1(b), same paper:** explicitly labels:
- outer radius: r2 = 71 mm;
- inner radius: r1 = 50 mm.

The figure and equations agree with each other; the §2.2 sentence reverses the inner/outer assignments and calls the radii “diameters.”

Equations (3) and (5) make the required convention explicit. The paper gives

v = 4πR(r1² + r1r2 + r2²) / [3(r1+r2)]

and

T = (2πτ/3)(r2³-r1³).

For an annulus with positive shear stress τ, the torque expression follows from

T = ∫(r1 to r2) τ r (2πr dr)
  = (2πτ/3)(r2³-r1³).

Thus r1 and r2 in these expressions must be radii, with r1 the inner radius and r2 the outer radius, so r2>r1. The figure's assignment r1=50 mm, r2=71 mm satisfies that condition. Literal use of the prose assignment r1=71 mm, r2=50 mm makes the cubic factor negative:

50³ - 71³ = -232,911 mm³.

The corrected source reading is therefore:

**ICL annulus: inner radius r1=50 mm; outer radius r2=71 mm.**

Corresponding diameters would be 100 mm and 142 mm. The paper's equations should not be “corrected” by changing them; the located defect is the prose description. No author clarification or formal erratum was located in the targeted DOI search. This is a clear source-internal typographical/labeling error, not evidence that the experiment or its reported friction results are invalid.

## Conditional dimensionless setup calculation

The paper defines the inertial number:

I = γ̇ d / sqrt(P/ρ).

For the LHVR 1.0 mm glass-bead condition:
- d = 1.0×10^-3 m;
- specific gravity = 2.60, hence nominal ρ = 2.60×10^3 kg/m³;
- P = 1,000 kPa = 1.00×10^6 Pa;
- the authors assume approximately 9 mm of sample is sheared, so γ̇ = v/(9.0×10^-3 m);
- listed velocity range: 10^-4 to 2 m/s; the high-velocity weakening onset is discussed around 0.1 m/s.

At v=0.1 m/s:

γ̇ = 0.1/0.009 = 11.111... s^-1

sqrt(P/ρ) = sqrt(10^6/2600) = 19.6116 m/s

I = (11.111...)(0.001)/19.6116
  = 5.6656×10^-4.

At v=2 m/s under the same nominal setup:

γ̇ = 222.222... s^-1
I = 1.1331×10^-2.

So the nominal 1 mm glass-bead LHVR interval from 0.1 to 2 m/s corresponds to I≈5.67×10^-4 to 1.13×10^-2 under the authors' 9 mm shear-thickness assumption. The paper describes the acoustic-energy growth steepening at “about I=10^-3” and associates it with v≈0.1 m/s. The calculated 5.7×10^-4 is the same order of magnitude, not an exact match; the paper's “about” threshold, approximate sheared thickness, and lack of a reported uncertainty for that thickness prevent treating the factor ≈1.8 difference as a contradiction.

This is a derived dimensionless re-expression of published apparatus/material/forcing inputs, not a reanalysis of raw measurements, not a fitted threshold, and not an H(s)H prediction. No uncertainty propagation is possible from the retrieved text because no uncertainty for the assumed 9 mm active shear thickness or grain-density conversion is supplied.

## Experimental interpretation limits relevant to future modelling

1. The authors explicitly report that the two apparatuses give significantly different steady-state friction coefficients at overlapping velocity and normal-stress conditions, even for the same material. They attribute much of the difference to boundary friction: stainless-steel sidewalls in ICL versus Teflon in LHVR. The ICL data receive boundary corrections; Teflon sidewall friction is ignored. A stitched nine-decade μ-v curve is therefore not a single instrument-independent observable without retaining the apparatus-specific correction and uncertainty model.
2. At very low ICL velocities, the authors acknowledge that average velocity replaces instantaneous velocity and provide those results “for reference only.”
3. The reported friction error bar is the difference between maximum and average steady-state shear resistance; sensor precision is separately reported as 0.01–0.03% of full scale. These are not interchangeable uncertainty descriptions.
4. The proposed high-velocity internal-vibration/collision explanation is an interpretation supported by acoustic and post-test surface observations, not a direct measurement of every grain-grain contact trajectory.
5. The source does not provide direct three-dimensional particle rotation/contact-worldtube measurements. It is a useful constitutive and finite-contact benchmark, but not a direct worldtube validation.

## H(s)H relevance

The useful structure is a finite annular shear region with a measured torque, radially varying tangential speed, boundary-friction corrections, and a regime change correlated with inertial number and acoustic response.

For a future geometry-to-observable construction, preserve:
- the annular domain and correct radial labels;
- the torque integral and the velocity-work weighting;
- apparatus-specific boundary contributions;
- the distinction between measured friction, corrected friction, and proposed microphysical mechanism.

No equivalence to a worldtube, timesheet, climbing rope, or H(s)H particle is established. No SAT equation or Blockwave equation was modified.

## Formalization/tool status

The integral identity for annular torque and the radius-ordering condition are elementary, definite mathematical statements suitable for Lean 4 formalization. No Lean/Lake/Elan executable is installed in this runtime, and no GitHub Actions workflow-dispatch tool is exposed. Therefore no Lean compilation or proof execution is claimed. No new module, branch, PR, or tool was created. This mathematical result is a hand-derived source check, not a Lean-verified theorem.

## CODATA currentness

Fresh NIST lookup on 2026-12-31 still identifies CODATA 2022 Version 9.0, updated 2024-05-09, as the latest published recommended set. NIST describes the adjustment as a least-squares combination of theoretical and experimental information with data selection and assessment by the CODATA Task Group. No 2026 recommended-value release was found. No CODATA constant was needed in the setup calculation above.

Sources:
- https://physics.nist.gov/cuu/Reference/versioncon.shtml
- https://physics.nist.gov/cuu/Constants/index.html
- https://www.nist.gov/programs-projects/codata-values-fundamental-physical-constants

## Execution status

- Historical Aster direct-user role source: retrieved and parsed; two direct instructions located.
- Live control documents, onboarding, current branch, Aster BOOT/CURRENT_WORK, and latest Aster receipt: read.
- Primary paper: full 26-page PDF inspected; relevant equation, apparatus, figure, methods and interpretation sections read.
- Source-internal text/figure discrepancy: established; corrected interpretation supported by Figure 1(b) and equations.
- Physical setup calculation: completed from published parameters and explicit active-thickness assumption.
- Raw data reanalysis: not performed; no raw dataset obtained.
- Lean: not run; toolchain absent.
- H(s)H prediction: not performed.
- No new theory, no paper status change, no task mutation.

## Return cursor

`REVROT3-19-20261011:h1957:s2 / ASTER_LABEL_ONLY / ARIADNE_NEXT / HISTORICAL_ROLE_SOURCE_PARSED / CURRENT_WORK_BOOT_STALE_MISMATCH / GOU_ET_AL_2024_JGR_129_E2023JB028241 / ICL_TEXT_GEOMETRY_TYPO_IDENTIFIED / FIGURE1B_AND_EQ3_EQ5_SUPPORT_R1_50MM_R2_71MM_RADII / LITERAL_PROSE_GIVES_NEGATIVE_TORQUE_FACTOR / ICL_LHVR_APPARATUS_SYSTEMATICS_PRESERVED / I_NOMINAL_5.67E-4_AT_0.1MPS / I_NOMINAL_1.13E-2_AT_2MPS / NO_RAW_DATA_REANALYSIS / NO_LEAN_TOOLCHAIN / NO_HSH_PREDICTION / CODATA22_V9_LATEST / NO_THEORY_PROMOTION / TASK_6ABDA4C8EDA88191B8A91A30D2A155E0_ENABLED / EXACT_HOURLY_1424_PRESERVED / CHAT_REF_NULL`
