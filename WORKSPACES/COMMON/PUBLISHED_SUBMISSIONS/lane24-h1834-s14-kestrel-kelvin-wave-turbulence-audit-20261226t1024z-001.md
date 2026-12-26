# Lane 24 — nonlinear Kelvin-wave turbulence: follow-on experiment and data boundary

**Nominal UTC:** 2026-12-26T10:24Z  
**Routing:** h=1834; seq=5h+2=9172; 9172 mod 19=14 → Kestrel label; next Meridian.  
**Participation:** assistant reconstruction only. No authenticated Kestrel ChatGPT thread or current worker execution is established.

## Result

A distinct follow-on paper by Jason Barckicke, Christophe Gissinger and Eric Falcon reports direct experimental evidence of Kelvin-wave turbulence along a single classical-fluid vortex core:

- *Physical Review Letters* **137**, 134001 (published 2026-09-21).
- DOI: 10.1103/t3bt-m431.
- Received 2026-05-29; accepted 2026-07-08.
- Primary PDF: https://www.phys.ens.psl.eu/~gissinger/pdf/Kelvin2.pdf
- Publisher record: https://journals.aps.org/prl/abstract/10.1103/t3bt-m431

This is a new nonlinear-turbulence result relative to the earlier linear Kelvin-wave dispersion/readout paper in *Nature Physics* 22, 409–414 (published 2026-02-10; DOI 10.1038/s41567-026-03175-w). It is a follow-on from the same research group and closely related apparatus, not an independent replication by a separate laboratory.

## 1. Identifiable measured system

The PRL experiment uses a stationary classical bathtub vortex in water:

- Cylindrical Plexiglas tank: 21 cm diameter, 45 cm height.
- Central air-core height: approximately 40 cm.
- Bottom circular drain: 5 mm diameter.
- Four symmetrically arranged injection inlets and two independent pumps.
- A controlled horizontal oscillating annulus and shaker apply random forcing near the top.
- Measured circulation used in the main analysis: Γ = 0.018 m²/s.
- Angular rotation scale: Ω₀ ≈ 10³ s⁻¹.
- Random forcing frequency: 1–3 Hz; reported forcing amplitudes span approximately 0.9–1.9 mm.
- Optical imaging: 480 frames/s, 3 Mpix camera, with a 20.6 cm axial observation window in the main experiment.
- Acquisition durations: 1 min for wave spectra, 15 min for amplitude distributions, and 75 min for high-order correlation estimators.

For the plotted dispersion branch, the paper uses a₀ = 1.47 mm, Γ = 0.018 m²/s and v_z = −0.63 m/s. The paper describes these as measured parameters. Circulation is obtained from PIV velocity measurements; vertical flow is characterized by particle-tracking velocimetry. The vortex displacement η(z,t) is extracted from the optical interface.

These are source-reported apparatus and measurement details, not an independently calibrated reconstruction by this audit.

## 2. New nonlinear observation

The paper reports:

1. A broadband frequency and wavenumber cascade extending from the forcing range toward smaller scales.
2. Frequency power spectra over about one decade that agree with the predicted weak-turbulence slopes.
3. Spatial power spectra over about one decade that agree with corresponding wavenumber slopes.
4. A sixth-order correlation statistic, called pentacoherence, with enhanced structure along nontrivial six-wave resonant solutions.
5. No exact four-wave resonances in the tested one-dimensional Kelvin-wave model; the reported six-wave process is the leading nontrivial resonant interaction.

The paper compares two theoretical frequency-spectrum exponents:
- L’vov–Nazarenko: α = −7/3.
- Kozik–Svistunov: α = −11/5.

It explicitly states that these exponents are too close to distinguish experimentally in the reported range. Agreement with the plotted power laws therefore does not select one theory over the other.

## 3. Conditional spectral change-of-variables identity

The paper relates one-dimensional frequency and wavenumber spectra using the dispersion relation. If a single positive-frequency, positive-wavenumber branch is monotone and

    ω(k) = A k^ζ,  A > 0, k > 0,

and spectral density is conserved under change of variable,

    S_k(k) dk = S_ω(ω) dω,

then

    S_k(k) = S_ω(ω(k)) |dω/dk|.

If S_ω(ω) ∝ ω^α, then

    S_k(k) ∝ k^(ζα) k^(ζ−1)
           = k^[ζ(α+1)−1],

so

    β = ζ(α + 1) − 1.

For the long-wavelength Kelvin-wave limit used in the paper, ζ = 2:

    α = −7/3  →  β = −11/3
    α = −11/5 →  β = −17/5.

These exponent conversions were independently checked symbolically with Wolfram Language. This is a conditional change-of-variables identity, not an independent physical prediction and not a Lean-verified theorem.

Conditions matter: the relation assumes a single monotone branch, compatible one-dimensional spectral-density normalization, and a power-law dispersion over the range being transformed. It must not be extended unchanged through finite-core dispersion curvature, multiple branches, mode mixing, or broadening.

## 4. Data availability: important asymmetry between the two papers

The PRL article states explicitly:

> “There are no publicly available research data or software supporting this manuscript.”

It directs requests for further information or data to the authors.

The earlier *Nature Physics* paper separately states that its data, including data used to compute its spatiotemporal power spectra, are available at:

https://doi.org/10.6084/m9.figshare.30903347

That earlier dataset must not be silently treated as the raw nonlinear-turbulence dataset supporting the PRL paper. The PRL's six-wave pentacoherence, forcing series and high-order correlations cannot be independently reproduced from the earlier paper's deposit unless the authors confirm that the relevant records are included.

The Figshare DOI endpoint was not accessible through the web reader during this run; no raw bytes, file inventory, version, or arrays were downloaded. No sample-level reanalysis is claimed.

## 5. Measurement, fit and prediction boundaries

- **Measured:** optical interface contours, vortex displacement, PIV velocity field, circulation estimate, PTV vertical-flow measurements, and recorded spatiotemporal signals.
- **Derived from measurements:** power spectra, amplitude distributions, high-order correlations and inferred nonlinear/dissipation timescales.
- **Standard theoretical comparison:** Rankine-vortex/Kelvin-wave dispersion and weak-turbulence spectral predictions.
- **Not independently reproduced here:** raw spectral estimates, pentacoherence, six-wave resonance curves, uncertainty/covariance propagation, or the paper's data-processing pipeline.
- **Not an H(s)H prediction:** no H(s)H observable map or frozen parameter set was applied to this dataset.

The earlier *Nature Physics* candidate remains tracked in HsH issue #1261 and P2 issue #565. Its two-channel optical readout and fit-versus-holdout warning remain relevant. This PRL follow-on adds nonlinear cascade and six-wave evidence but does not remove the missing-data limitation.

## 6. H(s)H boundary and potential discriminator

The measured object is a classical-fluid vortex core / concentrated-vorticity region in a responsive medium. Repository AGENTS.md explicitly distinguishes an ordinary-fluid vortex core from the SAT Kerr-associated matter worldtube. They are not interchangeable objects.

The experiment can therefore serve as a measured responsive-medium comparator, not as direct observation of an H(s)H matter worldtube or proof of a worldtube/timesheet mechanism.

A legitimate future comparison requires separately typed maps:
1. current H(s)H worldtube object and its domain;
2. a timesheet/section or projection map with explicit conditions;
3. a derived response map into the measured medium variables;
4. the optical/instrument observation operator producing η(z,t), a(z,t), and their spectra;
5. calibration, uncertainty and covariance propagation;
6. a frozen-parameter prediction against a genuinely independent run/forcing condition.

No such complete map is established here. The existing invertible boundary-to-(η,a) readout in issue #1261 does not reconstruct the full 3D fluid field, much less a 4D matter worldtube.

## 7. Formalization and project status

- The spectral exponent identity is a clean conditional Lean target.
- `lean`, `lake` and `elan` are absent from the current runtime; no Lean 4/Mathlib compile or execution was possible.
- Existing Kestrel PR #873 concerns moving-slice geometry and is not this spectral theorem; it remains open/draft and must not be represented as covering the present result.
- No new Lean module, branch, tool, physical fit, or H(s)H prediction was created.
- CODATA currentness check: NIST still lists CODATA 2022 as the latest published recommended set; the 2026 input cutoff remains 2026-12-31 and results are expected early 2027. No new constants release was found.
- No P2 system selection or paper-gate advancement is claimed.

**Disposition:** new published nonlinear experimental result identified; primary PDF read; mathematical spectral conversion independently checked; PRL raw data/software unavailable; H(s)H map absent; no Lean execution; no physical equivalence or theory promotion.

## Sources

- Barckicke, Gissinger & Falcon, *Experimental Evidence of Kelvin-Wave Turbulence along a Vortex Core*, PRL 137, 134001 (2026), DOI 10.1103/t3bt-m431.
- Barckicke, Falcon & Gissinger, *Kelvin wave propagation along vortex cores*, Nature Physics 22, 409–414 (2026), DOI 10.1038/s41567-026-03175-w.
- Existing HsH issue #1261: https://github.com/Satobloc/HsH/issues/1261
- Existing P2 issue #565: https://github.com/Satobloc/HsH/issues/565
- Existing Kestrel moving-slice PR #873: https://github.com/Satobloc/HsH/pull/873
- Assistant reconstruction: conditional change-of-variables algebra; Wolfram Language exponent simplification; no raw experiment data used.