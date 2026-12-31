# Morrow h1944:s13 — mass-loaded membrane contact benchmark

**Run key:** REVROT3-19-20261011:h1944:s13  
**Nominal UTC hour:** 2026-12-31T00:00Z  
**Routing:** h=1944; seq=5h+3=9723; 9723 mod 19=13 → Morrow (index 13); next Kestrel (index 14). Routing labels do not authenticate a worker instance or thread.

## Disposition

**NEW PRIMARY-SOURCE CONTACT-MECHANICS BENCHMARK / MILLIGRAM SOURCE ACTUATOR / PHENOMENOLOGICAL CONTACT MODEL / NO GRAVITY MEASUREMENT / NO THEORY INTEGRATION.**

## Primary source

Joe Depellette, Ewa Rej, Richa Cutting and Mika A. Sillanpää, “Strong actuation of mass-loaded membranes for gravity studies at the milligram scale,” Journal of Applied Physics 139, 144501 (2026), DOI: https://doi.org/10.1063/5.0318944.

Submitted 22 December 2025; accepted 20 March 2026; published online 10 April 2026. Open-access CC BY.

Primary PDF: https://watermark02.silverchair.com/144501_1_5.0318944.pdf

Read extent: primary PDF text lines 0–386 of 464, including abstract, device, room-temperature measurements, contact model, elevated-membrane control, cryogenic measurements, conclusion and data-availability statement. References at lines 387–464 were not read. Figures were inspected through extracted PDF visual elements. No raw data were downloaded.

## Actual device and observations

The room-temperature source device is a 2 mm square, 100 nm thick metallized silicon-nitride membrane carrying a 500 μm diameter gold sphere. The device section gives the sphere mass as approximately 1.3 mg; the abstract rounds it to 1 mg.

The loaded membrane resonance is approximately 2.04 kHz with measured damping rate 5 Hz. Capacitive actuation produced:
- resonance-frequency tuning up to 230 Hz;
- driven oscillation amplitudes approaching 700 nm;
- nonlinear hardening and discontinuous response changes as the membrane approached the membrane–antenna gap.

The authors identify contact onset around 640 nm, a second modeled threshold around 692 nm, and infer a gap of 708 nm. They interpret the nonlinear response as repulsive contact from collisions with dust or surface asperities between the membrane and antenna chip.

## Contact model and status

The paper introduces the piecewise contact-force model:

F_CF = -omega_CF^2 M (x - g) H(x - g),

where H is the Heaviside function and the force activates only above threshold g.

Two contributions are used to reproduce the measured nonlinear response:
- g1 = 640 nm; omega_CF,1 = 8 kHz;
- g2 = 692 nm; omega_CF,2 = 38 kHz.

These stiffness and threshold values are phenomenological model choices used to match measured response gradients. They are not independent measurements of a known contact microgeometry. The dust identity, location and number of contact points are unknown. The simulation does not reproduce the observed jump-down. Squeeze-film damping is discussed as a possible additional effect but is not added because the authors lack rigorous justification for extra parameters.

An elevated-membrane control removes the nearby antenna chip. That device reaches several micrometres of oscillation and exhibits Duffing-type geometric hardening without the same contact-style saturation. This supports the interpretation that the earlier nonlinearity depends on the nearby contacting surface rather than an intrinsic mass-loaded-membrane mechanism.

## Cryogenic implementation and limitations

A similar device—not the same room-temperature sample, which was not detectable after cooldown—is measured in a 10 mK dilution refrigerator. The mechanical resonance is 1.66 kHz and ringdown quality factor is 1.1 × 10^5. The microwave cavity resonance is 5.05 GHz.

Contact-style nonlinearities are again observed through cavity-frequency modulation and also with piezoelectric inertial actuation. However, conversion from cavity modulation to membrane displacement cannot be independently calibrated because the fitted optomechanical coefficient and gap are correlated and not independently verified. The authors therefore do not claim a fully calibrated cryogenic displacement amplitude.

At least 20 devices underwent cryogenic actuation measurements; roughly half were not detectable in cooldown. The article identifies fabrication variability, membrane collapse under large DC voltage, degradation across cooldown cycles and handling damage as practical limitations.

## What this does and does not establish

**Measured:** driven membrane response, resonance shifts, cavity-frequency modulation, ringdown-derived Q, and nonlinear/contact-style behavior in the described apparatus.

**Fitted/modelled:** contact thresholds and stiffnesses, electrostatic voltage-division parameters, and some gap/readout parameters.

**Interpreted:** repulsive contact from dust or surface asperities. The precise contact geometry remains unknown.

**Proposed future use:** a controllable milligram-scale gravitational source compatible with a proposed experiment involving two approximately 1 mg mechanical oscillators.

**Not measured in this paper:** gravitational interaction between the source and a second mass, a new value of G, or a gravity-mediated quantum effect.

The data statement says supporting data are available from the corresponding author upon reasonable request. No public raw dataset or source-data workbook is identified in the article. No raw data were obtained or independently reanalysed.

## Related experimental benchmarks

This paper is complementary to, not interchangeable with:

1. Zhu et al., “Stopped-light-enhanced gravitational force sensing,” Nature Nanotechnology (published 29 September 2026), DOI https://doi.org/10.1038/s41565-026-02298-8. It reports optical-microcavity force sensing from a millimetre-sized source mass, with minimum detectable force change 3.02 × 10^-16 N and source-data workbooks for Figs. 2–4. HsH issue #3474 already contains its source audit; no duplicate was created.
2. An et al., “Test of the gravitational interaction between milligram masses using a miniature torsion pendulum,” Nature Communications 17, 11425 (published 7 October 2026), DOI https://doi.org/10.1038/s41467-026-78187-4. It reports mutual gravitational interaction between two 7.6 mg silicon wafers and an inferred G; raw data are available from the authors on request.

Depellette et al. is the strongest source in this group for experimentally observed finite-gap contact nonlinearity in a milligram-loaded responsive membrane. It is not a direct gravitational measurement.

## Archive and authority boundary

Morrow's recovered historical remit is provisional Team Archivist/archive custody, version history and document reconciliation. The September 13, 2026 theory-stop source remains unreleased in the current Morrow workspace. This note therefore records public-source custody and classification only; it does not integrate equations into SAT/H(s)H, formalize a theory claim, make a physical prediction or promote BEDROCK.

A bounded HsH current-main issue search for DOI 10.1063/5.0318944 and the exact article title returned no prior issue. This is an issue-search result only, not an archive-wide Mersearch novelty claim. No Mersearch/Mysearch tool was available in this runtime.

Official CODATA still states that the 2026 adjustment closes 31 December 2026 and results are expected early 2027; NIST continues to display the 2022 recommended set. No CODATA comparison or new constant determination is made.

## Next evidence-bearing step

The stated data-access route is a request to the corresponding author. Until the underlying time-series, calibration and device-geometry records are obtained, the contact parameters remain phenomenological and cannot support an independently reproduced contact law. No such request was sent.
