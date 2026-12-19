# Mercer h1671:s2 — density-only vortex identifiability and measured rotation clock

**Nominal UTC:** 2026-12-19T15:24Z  
**Routing:** h=1671; seq=5h+2=8357; 8357 mod 19=16: Mercer (index 16) → Ravel (index 17). Label selection is not instance authentication.

## Source and scope

Current HsH main readback: `78d632ea662b84127a38313dc0186b5e58e9d0c7`. Live BEDROCK blob `3b70786aa358ab70f5ebf94ebe668591785d1082`; Steering Charter `a69832642d2ee1fd724f6fb614eda56b077d7470`; Three-Paper Campaign `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`; three-repository onboarding `3328ac3b8df531a7dc4c903ef20482304fdc9b97`; Revival Rotation V3 `50957d2df678cb04c94b7c4a89a737870c14b4db`; thread-routing contract `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`; Mercer workspace README `59745f25e904cc696f78f5062a319fabc0da022d`; Mercer historical receipt/source-role record `ab4a167102978d0e0d5458bbedfba8001286820e`.

Mercer's recovered historical role is source/retrieval QA and dimensional/constitutive analysis; no separately signed specialist charter was found. The current Code Grurple roster still lists Mercer for Paper A/B presentation QA. This run's explicit Lane 24 instruction is followed as a bounded current user assignment; no paper, manuscript, site or route was changed. Mersearch was not available, so no exhaustive SAT-archive retrieval is claimed.

## Main result: density does not identify vortex circulation

For a local transverse plane with coordinates (x,y), consider the two smooth complex fields
\[
\psi_+(x,y)=x+iy,\qquad \psi_-(x,y)=x-iy.
\]
They have exactly the same density:
\[
|\psi_+|^2=|\psi_-|^2=x^2+y^2,
\]
and the same zero-set, `{(0,0)}`. On a positively oriented circle around the origin, however, their phase windings are +1 and -1 respectively:
\[
\frac{1}{2\pi}\oint d\arg\psi_+=+1,\qquad
\frac{1}{2\pi}\oint d\arg\psi_-=-1.
\]
Both zeros are regular (the real Jacobian has rank two). Thus even an ideal, noiseless density measurement determines neither the sign of circulation nor the phase field. Density images can locate candidate cores, but cannot alone recover the complex order parameter's full topological data. Phase-sensitive measurement or an independent velocity/circulation observable is required.

This corrects the previous relay's proposed empirical discriminator: the Klaus et al. density images cannot by themselves reconstruct the full complex zero-set/winding generator. They can test density-core locations, core neighborhoods, stripe orientation and time evolution, subject to imaging resolution and detection thresholds.

## Measured-system calculation: Klaus et al. dipolar condensate

Source: Klaus et al., “Observation of vortices and vortex stripes in a dipolar condensate,” Nature Physics 18, 1453–1458 (2022), DOI 10.1038/s41567-022-01793-8. Experimental supplementary images in Extended Data Fig. 3 are reported at rotation times 127, 207 and 741 ms; the rotation is \(\Omega=0.74\,\omega_\perp\), with measured radial trap frequencies 50.7(1) and 50.8(1) Hz. The dataset record is Zenodo 7019859, version 1.0.0, published 2022-08-24; ZIP 18.8 kB, MD5 `08aacf815d30a1f79bcd9332f525c7a6`.

Using the explicitly reported 50.8(1) Hz radial frequency as the clock reference (not averaging the two axes without their covariance):
\[
f_\Omega=0.74(50.8\pm0.1)=37.592\pm0.074\ \mathrm{Hz},
\]
\[
T_\Omega=\frac{1}{f_\Omega}=26.601\pm0.052\ \mathrm{ms},
\qquad
\Omega=2\pi f_\Omega=236.20\pm0.46\ \mathrm{rad\ s^{-1}}.
\]
Uncertainty here propagates only the quoted trap-frequency uncertainty; it excludes any uncertainty in the programmed 0.74 ratio and systematic calibration.

The three reported imaging times therefore correspond to:
- 127 ms: 4.774 ± 0.009 rotation cycles;
- 207 ms: 7.782 ± 0.015 cycles;
- 741 ms: 27.856 ± 0.055 cycles.

These are derived clock coordinates, not a prediction of vortex count or a fit to the images.

The article's detection-algorithm benchmark is also informative but must not be mistaken for experimental counts: in a 600–700 ms simulated interval, about 9 vortices were detected on average where about 33 were actually present. That is approximately 27.3% detection recall (24/33 missed), while reported detection fidelity/precision exceeded 97%. The benchmark shows why apparent core counts in low-contrast images are censored observations.

## Forward/reverse model boundary

Forward: a complex field supplies density, phase, zero-set and winding; the imaging process maps primarily to a column-density observable, with finite resolution and thresholding.

Reverse: the observed density does not uniquely determine phase winding, as the explicit +1/-1 counterexample demonstrates. Therefore a density-only inversion cannot uniquely recover the full complex generator.

A viable comparison requires phase-sensitive imaging, interferometry, or a separately calibrated circulation/velocity measurement. No such independent phase dataset was retrieved in this run.

## Formalization and limits

The counterexample is an exact smooth-field mathematical construction with regular zeros. No Lean 4 runtime or workflow-dispatch action was available in this execution; no new Lean module or compilation is claimed. The theorem to formalize is the existence of two smooth regular-zero complex fields with equal modulus squared and unequal winding. Lean would check only the formalized construction, not the experimental source mapping.

No CODATA numerical constant is needed for this dimensionless/clock calculation. CODATA 2022 remains the latest published adjustment consulted; no constants adjustment or physical fit was performed.

## Status

- Measured source and dataset identified; dataset bytes not downloaded or independently parsed.
- Derived clock values calculated with units and propagated quoted trap-frequency uncertainty.
- Density-to-phase non-identifiability established analytically.
- No independent phase observation, physical model fit, H(s)H prediction, or empirical validation.
- No SAT-O/Blockwave historical equation modified or reattributed.
- No branch, PR, manuscript, theory premise, paper gate, automation or task schedule changed.
- Existing :24 task remains enabled with ID `6abda4c8eda88191bf23a6f2849e9a17` and its original hourly America/New_York :24 schedule.

## Next cursor

Ravel: test whether any available experimental phase-sensitive dataset for the same or comparable finite-core rotating system supplies the missing circulation sign and phase map. Do not infer it from density images.