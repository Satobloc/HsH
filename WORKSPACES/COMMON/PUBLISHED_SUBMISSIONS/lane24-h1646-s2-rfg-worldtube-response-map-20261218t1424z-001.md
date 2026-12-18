# Lane 24 | Neutron rotating-field generator: field worldtube and observation-map gate
**Run:** h1646:s2 | 2026-12-18T14:24Z  
**Status:** PUBLIC-SOURCE RECONSTRUCTION / EXISTING LEAN HEAD VERIFIED / RAW DATA NOT RETRIEVED / NO H(s)H PROMOTION

## Finding

The Danner neutron spin-rotation experiments provide a measured, finite-length, time-dependent field system with a useful distinction between three lengths: the coil mechanical extent, a Larmor-displacement calibration length, and a phase-response-equivalent interaction length. They are not interchangeable geometric boundaries.

### Source-locked apparatus facts

Danner et al. (2019), *J. Phys. Commun.* 3, 035001, DOI [10.1088/2399-6528/ab0805](https://doi.org/10.1088/2399-6528/ab0805), report:

- A rotating-field generator with two perpendicular solenoids, 24 turns in two layers each, mounted on a roughly 50 mm structure; a 40 mm dimension is shown in the mount drawing.
- A 5 mm × 8 mm neutron-beam aperture and a 1.7 Å monochromated beam in the TRIGA polarimeter experiment.
- Finite-element magnetic-field simulations, not a measured 3D field map. The simulated centre-axis transition is about 20 mm; a roughly 10.5 G central field and about 0.5 G opposing fringe field are reported.
- Off-axis simulated components: up to about 3.5 G transverse field at a lower path and about 4.5 G near a corner; the central-region z-field differs by about 10% on one off-axis path.
- Larmor-displacement estimate l_eff,meas = 40 ± 1 mm.
- Fitted relative spin-eigenstate phase slope b′ = 6.94(5) degrees/kHz; the paper gives single-eigenstate slope b = 3.47(2) degrees/kHz and phase-derived theoretical effective length 45 mm.

The paper explains that fringe field outside the coil changes the guide-field/Larmor calibration, while weak transition fields contribute little to spin-rotation coupling. Its 40 mm and 45 mm values therefore arise from different observation maps, not a directly observed sharp core edge.

### Independent interferometer readout

Danner et al. (2020), *npj Quantum Information* 6, 23, DOI [10.1038/s41534-020-0254-8](https://doi.org/10.1038/s41534-020-0254-8), measures path-relative interferometric phase rather than only polarization-vector rotation. It uses a 1.9 Å neutron beam and reports that the phase is linear in rotating-field frequency with fixed interaction time. The fitted slopes with and without the supermirror differ by about 8%; the authors attribute this to a likely guide-field adjustment change when the supermirror is removed. The paper lists data DOI [10.5291/ILL-DATA.CRG-2484](https://doi.org/10.5291/ILL-DATA.CRG-2484). The raw payload was not retrieved. ILL Data Portal documentation and data-management policy say raw, processed and metadata access depends on experiment authorization or public-release status; a DOI citation alone does not establish that the payload is openly downloadable:
- https://data.ill.eu/doc
- https://www.ill.eu/en/for-ill-users/your-experiment-from-a-to-z/data-management/

## Standard-physics forward map

The 2020 paper writes the RFG field as B_RFG(Ω,t) = B₁ cos(Ωt) e_x + (B₁ sin(Ωt) − B₀) e_z, with the guide-field offset compensated inside the rotating-field region. The coil is in interferometer path I; path II supplies the reference arm. This is a time-dependent vector field, not a scalar twist angle.

For a neutron trajectory γ(t) = (x₀, y₀ + vt, z₀) through the rotating field, the spin Hamiltonian is

H_spin(t) = − μ_n · B(γ(t), t),

and the propagator is the path-ordered evolution

U_γ = T exp[−(i/ℏ) ∫ H_spin(t) dt].

The interferometric phase is a readout of the relative path amplitude, not simply the geometric length of the coil. In the ideal cyclic case used by the papers, φ(f) = Ω t_eff / 2 = π f t_eff, so

t_eff = (1/π) dφ/df, and l_phase = v t_eff.

Using the 2019 nominal wavelength 1.7 Å, CODATA 2022 neutron mass m_n = 1.67492750056(85)×10⁻²⁷ kg, and exact SI Planck constant h = 6.62607015×10⁻³⁴ J s, the nonrelativistic speed is v = h/(m_n λ) = 2327.078827 m/s. The central slope gives t_eff ≈ 19.28 μs and l_phase ≈ 44.861 mm, consistent with the paper 45 mm phase-derived length. This is a calibration-derived effective length, not an independent direct measurement of a material boundary. The 1.7 Å value is nominal; no wavelength-distribution uncertainty was supplied in the source inspected. CODATA 2022 is the NIST 2022 least-squares adjustment (input data through 31 December 2022). Its neutron mass is not a direct measurement in this rotator experiment: the CODATA paper derives it from the neutron-capture gamma-ray wavelength measured by Bragg diffraction from the ILL silicon crystal, using an observational equation that also contains adjusted constants including the ILL lattice spacing, α, and R∞. The reported neutron-mass relative standard uncertainty is 5.1×10⁻¹⁰. The exact covariance of this adjusted mass with the other CODATA inputs was not extracted here; because this calculation uses only m_n and exact h, the dominant unquantified input is the beam wavelength distribution, not CODATA mass uncertainty. Sources:
- https://physics.nist.gov/cuu/pdf/all.pdf
- https://physics.nist.gov/cuu/pdf/RevModPhys.97.025002.pdf
- https://www.nist.gov/publications/codata-recommended-values-fundamental-physical-constants-2022

The reported 6.94(5) deg/kHz relative slope implies ±0.05 deg/kHz. Halving gives ±0.025 deg/kHz, whereas the paper prints 3.47(2) for the single-eigenstate slope. Preserve the original relative-slope uncertainty for propagation; do not silently treat the printed half-slope uncertainty as an exact independent datum.

## H(s)H worldtube candidate and limits

Use w = ct. The coil material support and the magnetic field it generates are distinct objects. A candidate source worldtube is W_C ⊂ R³ × R_w; the time-dependent field is B(x,w/c), and the neutron worldline is

γ(w) = (x₀, y₀ + (v/c)w, z₀, w).

The observable map is

(W_C, B, γ, μ_n) → U_γ → relative interferometer phase.

The field is not sharply confined to the mechanical coil: fringe fields extend beyond it, and the field direction/amplitude vary across the beam. Therefore a threshold-defined finite field core would require an explicitly declared threshold and sensitivity analysis. The experiment does not establish a universal finite-core boundary, a twisted vacuum worldtube, or an H(s)H constitutive law. It supplies a concrete standard-physics testbed for a future forward-map comparison.

## Formalization status

Existing PR [#839](https://github.com/Satobloc/HsH/pull/839) contains MiraNeutronCalibrationGate.lean and MiraNeutronObservationGate.lean. At the current PR head c269c4c71e7e3fac997d8b7d81cf2cfe71039d7c, GitHub Actions run [#40627417684](https://github.com/Satobloc/HsH/actions/runs/40627417684) completed successfully, including the Lean 4/Mathlib formal-library compile step. An earlier run on older head ff41940dc11738a0bac1c1db48b65d961aeea6f1 failed; it is not the current-head result.

The current modules formalize rational central-value arithmetic and elementary phase/inversion identities. They do not formalize the spatial field profile, quoted uncertainties/covariances, source-to-model translation, raw-data likelihood, or an H(s)H worldtube map. Successful compilation verifies only those formalized statements.

## Epistemic ledger and next discriminator

- **Measured:** polarimeter phase slope and Larmor-displacement calibration reported by Danner et al. (2019); interferometric phase shifts reported by Danner et al. (2020).
- **Simulated:** 2019 finite-element magnetic-field profiles and their off-axis variations.
- **Calibrated/inferred:** 45 mm phase-response-equivalent length from the slope.
- **Unresolved:** raw ILL dataset payload, full wavelength distribution, measured 3D field map, field-profile covariance, and the exact uncertainty propagation/covariance between the 2019 calibration and phase fit.
- **Prediction:** none from H(s)H.

The next discriminating step is to obtain the ILL dataset and instrument logs, recover the actual beam wavelength distribution and spatial field map, then compare the path-ordered standard-quantum forward model against held-out interferometric phase data. Only after that should an H(s)H worldtube-to-observable map be specified and tested.

No original SAT-O or Blockwave equation was accessed or changed. No new tool, branch, PR, or theory promotion was created.
