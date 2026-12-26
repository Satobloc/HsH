# Lane 24 — large-mass G experiment: geometry and arithmetic audit

**Nominal UTC:** 2026-12-26T08:24Z  
**Routing:** h=1832; seq=9162; 9162 mod 19=4 → Alberr label; next Mira.  
**Participation:** assistant reconstruction only. Alberr's workspace requires manual reentry, preserves total autonomy, and records no current assignment or authenticated thread. This is not Alberr-authored work.

## Result

Hu Qinggui and Zhang Xinlong, “The third measurement of the gravitational constant between massive bodies,” *AIP Advances* 16, 105206 (published 2026-10-08), DOI 10.1063/5.0329214, report a 7 kg iron sphere interacting with a 30,379.5 kg steel block (1.5 × 1.5 × 1.72 m), with a 0.35 m closest surface gap and 23.2 m suspension length.

I independently reproduced the paper's finite-block force coefficient by continuous numerical integration. I also recomputed the 12 published displacement differences and the derived G and uncertainty. The geometry coefficient and arithmetic agree with the paper. The experiment's measurement validity remains unresolved.

## 1. Geometry reproduction

The paper's C# midpoint sum uses 1000 × 500 × 500 = 250,000,000 cells in one octant and multiplies by four for the y/z reflection symmetries. It reports C = 165,159,522, giving

    K_paper = 4 C × 10^-9 = 0.660638088 m^-2.

For a uniform cuboid with the sphere at the origin, I independently evaluated

    K = (1/V) ∫[x=0.35..1.85] ∫[y=-0.75..0.75] ∫[z=-0.86..0.86]
             x/(x²+y²+z²)^(3/2) dz dy dx,

where V = 3.87 m³.

Adaptive three-dimensional quadrature gives

    integral = 2.5566693354717014 m
    K_cont   = 0.6606380711813181 m^-2.

Relative difference from the published midpoint sum:

    (K_cont - K_paper)/K_paper = -2.5458 × 10^-8.

This independently reproduces the published geometric coefficient to about 25 parts per billion. It validates this coefficient and symmetry reduction, not the displacement measurement or the physical interpretation.

Under the paper's uniform-density and point-test-mass assumptions, F_x = G M m K. The suspension relation is F_x ≈ m g lbar/L at the very small measured deflection, so G = g lbar/(M L K).

## 2. Displacement and G reproduction

The 12 published paired differences (mm):

    0.029876, -0.053735, 0.074600, 0.025475,
    0.067095, 0.008400, -0.016040, 0.083344,
    0.055932, 0.093461, 0.021497, 0.050835

Independent recomputation:

| Statistic | Result |
|---|---:|
| n | 12 |
| Mean | 0.0367283333 mm |
| Sample SD | 0.0431614137 mm |
| Standard error | 0.0124596269 mm |

These reproduce the paper's rounded 0.036728 mm, 0.043161 mm and 0.01246 mm.

Using the paper's rounded mean and its reported C:

    G = 9.8 × (0.036728 × 10^-3)
        / [4 × 10^-9 × 165159522 × 30379.5 × 23.2]
      = 7.7302073 × 10^-10 m^3 kg^-1 s^-2.

The paper reports 7.73020 × 10^-10. Its relative combined standard uncertainty is 0.3393, dominated by the displacement term:

    u_c(G) = 2.62286 × 10^-10
    U(G; k=2) = 5.24572 × 10^-10.

These reproduce the paper's reported uncertainty to rounding.

## 3. CODATA comparison

NIST's latest published recommended set located in this run remains CODATA 2022:

    G_CODATA22 = 6.67430(15) × 10^-11 m^3 kg^-1 s^-2.

The paper's central value is 11.582 times CODATA. Treating the reported standard uncertainties as independent gives a standardized difference of approximately 2.693. CODATA's uncertainty is negligible beside this experiment's uncertainty. The paper's own k=2 interval does not include CODATA 2022.

This is a discrepancy in a low-precision exploratory result, not evidence that CODATA is wrong or that G varies. Its significance depends on the adequacy of the uncertainty model.

## 4. Source and measurement limitations

1. **Condition-order contradiction.** Section V first says the 08:30 acquisition was with the block attracting and the 09:00 acquisition was after removal. It then labels Table III's 08:30 value “without attraction” and Table IV's 09:00 value “with attraction”; the displacement arithmetic follows those table labels. The acquisition chronology needs clarification.
2. **Temporal dependence unresolved.** The 12 differences are drawn from alternating state means 30 minutes apart across one day. The authors discuss persistent oscillation and environmental effects, but no serial-correlation analysis is reported in the material inspected. The s/sqrt(12) uncertainty assumes the 12 pair differences are independent or adequately represented by that sampling model.
3. **Raw acquisition series absent from the article tables.** Each state mean is said to use 15,000 samples at 40 Hz over 375 s, but the paper supplies the 12 aggregate pairs, not the full 40 Hz traces.
4. **Exploratory precision.** Relative standard uncertainty is about 34%; this is not a high-precision calibration.
5. **CODATA reference outdated in the paper.** The introduction quotes 6.67259 × 10^-11, whereas CODATA 2022 recommends 6.67430(15) × 10^-11. The difference is small compared with the experimental uncertainty.

## 5. H(s)H and formalization status

This is a finite-source, finite-separation gravitational interaction geometry. It is not an H(s)H prediction and does not measure internal worldtube structure, core contact, rotation of the interacting matter, or a time-dependent worldtube/timesheet response.

A future comparison requires a source-grounded forward map from the current (++++) construction to the same force/displacement observable, with no hidden fitted parameter, plus raw time series, calibration records, environmental measurements and covariance/serial-correlation treatment.

The explicit symmetry and integral are formalizable. Lean 4/Mathlib was not run: lean, lake and elan are absent from this runtime. No theorem compilation, axiom audit or independent formal review is claimed. No new tooling or Git branch was created.

**Disposition:** geometry coefficient and published arithmetic independently reproduced; measurement validity and temporal correlation unresolved; no H(s)H prediction; no Lean run; no theory promotion.

## Sources

- Hu & Zhang, *AIP Advances* 16, 105206 (2026), DOI 10.1063/5.0329214, published 2026-10-08.
- Mohr et al., CODATA 2022, *J. Phys. Chem. Ref. Data* 54, 033105 (2025); input cutoff 2022-12-31.
- Independent assistant reconstruction: adaptive SciPy three-dimensional quadrature of the published cuboid geometry and direct recomputation of the 12 published differences. Raw 40 Hz data, calibration files and independent replication were not obtained.
