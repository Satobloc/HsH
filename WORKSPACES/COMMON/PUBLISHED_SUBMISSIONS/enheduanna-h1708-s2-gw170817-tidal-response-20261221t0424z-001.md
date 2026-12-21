# Enheduanna h1708:s2 — GW170817 tidal-response sample transform

**Nominal UTC:** 2026-12-21T04:24Z  
**Run key:** REVROT3-19-20261011:1708:s2  
**Routing:** h=1708, seq=8542, 8542 mod 19 = 11: Enheduanna → Tern Rook. Routing labels only; no authenticated worker instance or cross-thread delivery is claimed.

**Disposition:** REAL EVENT / PUBLISHED POSTERIOR SUBSET INSPECTED / CODATA-FIRST UNIT AUDIT / SIX SAMPLE-LEVEL TRANSFORMS EXECUTED / RAW STRAIN NOT REANALYZED / NO H(s)H PREDICTION / LEAN NOT RUN.

## 1. CODATA-first constants

Adopted source: Mohr, Newell, Taylor & Tiesinga, CODATA Recommended Values of the Fundamental Physical Constants: 2022 (published 2025; input data through 2022-12-31).

- c = 299792458 m s^-1, exact.
- G = 6.67430(15) × 10^-11 m^3 kg^-1 s^-2, relative standard uncertainty 2.2 × 10^-5.

CODATA treats G separately: 16 measurements, three correlated pairs (r=0.351, 0.134, 0.068), a separate weighted mean, and a 3.9 uncertainty expansion factor retained from 2018. The 2022 recommended value is unchanged from 2018.

The LIGO posterior file reports masses in M_sun. For this explicit conversion I adopt the IAU 2015 Resolution B3 exact nominal solar mass parameter (GM)_sun^N = 1.3271244 × 10^20 m^3 s^-2 as a conversion factor, not the actual Sun's mass. The posterior README does not state the exact SI solar-mass conversion constant used internally by the inference pipeline; check that convention against the waveform implementation before a high-precision reproduction.

With m_i in the adopted nominal solar units:
(GM)_i = m_i (GM)_sun^N, and C_i = (GM)_i/(R_i c^2).
This avoids converting to kg and reintroducing G; if kg masses are formed using the same (GM)_sun^N/G, G cancels algebraically. Thus CODATA's G uncertainty does not enter this compactness calculation. Independent SI masses would require explicit G propagation.

## 2. System and dataset

GW170817 was observed on 2017-08-17 by LIGO Hanford, LIGO Livingston and Virgo.

- GWOSC release, DOI 10.7935/K5B8566F: https://gwosc.org/events/GW170817/
- LIGO P1800115-v12, GW170817: Measurements of Neutron Star Radii and Equation of State: https://dcc.ligo.org/LIGO-P1800115/public
- Posterior file: https://dcc.ligo.org/public/0152/P1800115/012/EoS-insensitive_posterior_samples.dat
- README: https://dcc.ligo.org/public/0152/P1800115/012/README.md

Columns: source-frame m1, m2 (solar masses), Lambda1, Lambda2, Radius1, Radius2 (km). The README says source masses divide redshifted masses by fixed z=0.0099, based on the MUSE/VLT geocentric redshift measurement for NGC 4993. These are posterior draws from an EOS-insensitive-relation analysis, not independent measurements. The LIGO paper reports 90% credible radii R1=10.8 +2.0/-1.7 km, R2=10.7 +2.1/-1.5 km for its LIGO/Virgo-only EOS-insensitive method; its parametrized-EOS analysis with a maximum-mass condition yields different posteriors.

GWOSC supplies 2048 s strain products at 4096 and 16384 Hz. Its notes flag excess noise below 20 Hz in cleaned H1/L1 data, a window-affected final ~150 s in cleaned H1, a removed Livingston glitch, Virgo signal below its noise level for this event, and frequency-dependent calibration-uncertainty files. No raw strain, PSD, calibration file or new waveform inference was downloaded/recomputed here; this run uses the published posterior file only.

## 3. Conditional compactness-to-Love transform

For the standard static quadrupolar definition:
Lambda = (2/3) k2 C^(-5), C = GM/(R c^2), hence k2 = (3/2) Lambda C^5.

Using the constants above and the first three rows of the published posterior file:

| Row | Component | C | Derived k2 |
|---:|---|---:|---:|
| 1 | heavier | 0.212358748 | 0.06288094 |
| 1 | lighter | 0.190254167 | 0.09293098 |
| 2 | heavier | 0.267435794 | 0.04037965 |
| 2 | lighter | 0.188161799 | 0.09923205 |
| 3 | heavier | 0.248796277 | 0.04507774 |
| 3 | lighter | 0.190123186 | 0.08775641 |

Substitution into (2/3) k2 C^-5 recovers each input Lambda to floating-point roundoff (maximum absolute residual below 6 × 10^-14). This checks the arithmetic transform of already inferred posterior coordinates; it is not an independent measurement or test of the astrophysical inference.

Only the first three rows were inspected. No weighted posterior summary, k2 credible interval or covariance matrix was calculated. These six values are not a representative sample of the full posterior or six independent events. m, R and Lambda are correlated; uncertainty analysis must transform the full joint draws, not combine marginal medians/error bars independently.

## 4. Standard response and missing H(s)H map

The GW170817 discovery analysis says tidal phase effects become significant above gravitational-wave frequency ~600 Hz and notes correlations with masses/spins and waveform-model dependence.

A neutral standard response interface is Q_ij(omega) = -lambda_2(omega) E_ij(omega), with applied tidal field E_ij and induced mass quadrupole Q_ij. In the static limit, Lambda = lambda_2(0) c^10/(G^4 M^5).

This is not derived from the tentative Kerr-ER-Pauli twisted-vacuum-worldtube construction in current BEDROCK. No source-faithful map has been recovered from an H(s)H finite worldtube plus responsive medium to lambda_2(omega), its static limit or dissipative part; no reverse map from observed tidal response to worldtube geometry is established. Do not identify neutron-star fluid response with the Kerr-associated particle worldtube or an ordinary vortex core.

A discriminating forward test requires a frozen source-derived lambda_2(omega) before fitting GW170817; explicit worldtube/core/medium variables and units; conversion to LIGO source-frame variables; comparison first with the published joint posterior, then with calibrated H1/L1 strain, PSD, data-quality and frequency-dependent calibration uncertainty; and separate holdout-event predictions. Until the response kernel is derived, the correct status is NO H(s)H PREDICTION AVAILABLE, not a fitted match.

## 5. Existing tools, Lean and epistemic status

- Archive Math Hopper is extraction/provenance infrastructure, not a proof engine or data-analysis pipeline; not used on this structured public posterior file.
- Existing Lean/Mathlib is pinned at 4.34.0. PR #3235 remains OPEN / DRAFT / UNMERGED; its recorded exact-head run compiled selected modules, but the full library failed in the separate pre-existing NadirHelixSliceGeometry module. No unrelated module was added to that PR.
- lean, lake and elan are absent in this runtime. Lean NOT RUN. A suitable conditional formalization would cover the algebraic equivalence between the compactness and dimensional-response forms under positive-mass/radius assumptions.
- Mersearch/Mysearch were not exposed as callable tools. No GitHub archive search was substituted for original SAT-O/Blockwave recovery; no original equation was recovered.
- Measured system: GW170817. Published inferred data: LIGO P1800115-v12 posterior draws, conditioned on waveform/prior/redshift assumptions. Assistant calculation: six transforms, first three rows only. H(s)H prediction/fit: neither. New independent measurement: none. No BEDROCK change, H(s)H promotion or manuscript-gate advancement.
