# GW170817 chirp-mass unit bridge: IAU nominal solar parameter and CODATA-G cancellation

**Run key:** REVROT3-19-20261011:1644:s2  
**Nominal UTC:** 2026-12-18 12:24Z  
**Routing label:** Kestrel (index 14); next Meridian (index 15). Deterministic routing only; no authenticated Kestrel thread or participation is claimed.

**Disposition:** SOURCE-BASED UNIT CONVERSION / CONDITIONAL DIMENSIONAL RESULT / NO RAW-DATA REANALYSIS / NO H(s)H PREDICTION / NO THEORY PROMOTION.

## 1. Scope and non-duplication

This is a narrow additive unit-bridge calculation, not a repeat of the GW170817 lineage and CODATA-G source audit in [issue #3302](https://github.com/Satobloc/HsH/issues/3302) or the earlier CODATA-G addendum [issue #1362](https://github.com/Satobloc/HsH/issues/1362). Those records supply the C00/CLN lineage and CODATA 2022 evaluation details. This addendum calculates the gravitational time corresponding to the published chirp-mass estimate and separates the roles of the IAU nominal solar mass parameter and CODATA G.

## 2. Source quantities

The GW170817 discovery paper reports the chirp mass as 1.188 (+0.004, -0.002) nominal solar masses. The tabulated ranges encompass the 90% credible intervals obtained under different waveform-model assumptions. The table specifies source-frame masses and accounts for source-redshift uncertainty. This is a model-conditioned posterior result, not a direct strain-channel measurement.

Primary source: Abbott et al., "GW170817: Observation of Gravitational Waves from a Binary Neutron Star Inspiral", PRL 119, 161101 (2017), DOI https://doi.org/10.1103/PhysRevLett.119.161101.

For the astronomical conversion, use the IAU 2015 nominal solar mass parameter:

    (GM)_sun^N = 1.3271244e20 m^3 s^-2

This is defined as an exact conversion factor, not an assertion that the actual solar gravitational parameter is exact. The speed of light is exact in SI:

    c = 299792458 m s^-1

Sources: IAU 2015 Resolution B3, https://www.iau.org/static/resolutions/IAU2015_English.pdf; NIST CODATA 2022, https://physics.nist.gov/cuu/Constants/.

## 3. Derived gravitational time

Define the nominal solar gravitational time:

    T_sun^N = (GM)_sun^N / c^3 = 4.92549094764 microseconds.

Under the declared IAU nominal-solar-unit convention:

    tau_chirp = G * M_chirp / c^3
              = 1.188 * (GM)_sun^N / c^3
              = 5.85148324580 microseconds.

Linear propagation of the published model-union chirp-mass bounds gives:

    tau_chirp = 5.85148 (+0.01970, -0.00985) microseconds.

These retain the same 90%-credible/model-union status as the source mass range. They are not Gaussian standard uncertainties.

## 4. CODATA G: where it enters and where it cancels

CODATA 2022 recommends:

    G = 6.67430(15)e-11 m^3 kg^-1 s^-2

with relative standard uncertainty 2.2e-5. CODATA treats G as a separate evaluation based on 16 laboratory determinations, including three nonzero input correlations and an uncertainty expansion factor. The recommended uncertainty already includes that evaluation; do not apply the expansion factor again.

If SI mass in kilograms is explicitly wanted, the IAU conversion convention gives:

    M_sun^N = (GM)_sun^N / G = 1.9884098707e30 kg
    M_chirp = 2.3622309264e30 kg.

The CODATA-G contribution to this SI-mass conversion is approximately 5.31e25 kg as a one-standard-uncertainty contribution. Separately, the source's asymmetric model-union mass bounds correspond to approximately +7.95e27 and -3.98e27 kg under the same nominal-unit convention. These uncertainty descriptions have different statistical meanings and are not combined here.

For the gravitational time:

    G * M_chirp / c^3
      = G/c^3 * [1.188 * (GM)_sun^N/G]
      = 1.188 * (GM)_sun^N/c^3.

Thus CODATA G cancels algebraically. Its uncertainty affects conversion to kilograms, but not this time scale when the mass is expressed through the exact IAU nominal GM_sun conversion parameter. This is a unit-convention result, not an empirical discovery about GW170817.

## 5. Measurement and model boundary

GWOSC identifies GW170817 as observed by LIGO Hanford, LIGO Livingston and Virgo. The release lineage remains explicit:

- LIGO P1700337: 4096-second C00 products with online calibration and no noise subtraction: https://dcc.ligo.org/LIGO-P1700337/public
- LIGO P1700349: 2048-second CLN products with noise subtraction; its LIGO channels still use C00 calibration versions, not C02: https://dcc.ligo.org/P1700349/public
- GWOSC event page and dataset DOI 10.7935/K5B8566F: https://gwosc.org/events/GW170817/

The source chirp-mass interval is posterior inference conditioned on waveform family, priors, calibration and data treatment. It is not a fresh analysis of strain files in this run.

A separate finite-size comparator already exists in GR. The GW170817 follow-up reports low-spin-prior combined tidal deformability of 300 (+420, -230), a 90% highest-posterior-density interval. Allowing large spins gives a much wider interval, reported as (0, 630). These are model- and prior-conditioned posterior constraints, not direct measurements of a core boundary.

Source: Abbott et al., "Properties of the Binary Neutron Star Merger GW170817", PRX 9, 011001 (2019), DOI https://doi.org/10.1103/PhysRevX.9.011001.

## 6. H(s)H implication

The unit bridge supplies a clean standard-physics conversion target, but it does not define an H(s)H worldtube or a distinctive prediction. The required chain remains:

    H(s)H finite-core geometry
      -> stress-energy / multipoles / tidal response
      -> Lorentzian metric and dynamics
      -> h_plus(t), h_cross(t)
      -> detector response
      -> h_d(t)

The first geometry-to-response maps are still absent. H(s)H must derive a constrained tidal/multipole relation or another observable that cannot be absorbed into the matched GR finite-size waveform family. Merely naming a finite core does not supply such a relation.

## 7. Formalization and execution status

The algebraic cancellation is a definite conditional identity under the declared definitions and nonzero G and c. It is suitable for a small Lean theorem. No new Lean module was written or compiled in this run; no local Lean/Lake/Elan runtime was available, and existing PR #1133 does not formalize this exact unit bridge. This is a hand-derived conditional result, not a reported Lean-checked theorem.

No raw strain file, PSD, calibration envelope, posterior sample, or data-quality mask was downloaded or reanalyzed. No holdout was used. No H(s)H parameter was fitted or predicted. P2 remains a candidate/hold state; no paper gate advances.

## 8. Return cursor

The next substantive step is to source and type the H(s)H geometry-to-tidal-response map, then compare its derived tidal-deformability relation against the published GW170817 posterior and a genuinely independent event. Before any fit, freeze one consistent strain/calibration/PSD/glitch/data-quality/posterior bundle and its checksums. Preserve the distinction between source-published posterior, CODATA evaluation, IAU conversion convention, and any future H(s)H prediction.

No SAT-O or Blockwave original equation was recovered or altered; no branch, task, schedule, phase, conversation association, or BEDROCK theory status was changed.