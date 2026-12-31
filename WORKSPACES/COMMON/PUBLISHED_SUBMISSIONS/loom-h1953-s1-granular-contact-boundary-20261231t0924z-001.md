# Workshop Relay h1953:s1 — measured granular-contact boundary benchmark

**Nominal slot:** 2026-12-31T09:24Z  
**Run:** `1ea5c835-53b0-8325-8f05-6741c70d76ba`  
**Routing:** h=1953; seq=5h+2=9767; 9767 mod 19=1 → Loom (index 1); next Aster (index 2).  
**Attribution:** assistant-level source-grounded relay under deterministic routing only. No authenticated Loom thread, worker participation, acceptance, authorship, or cross-thread delivery is claimed.

## Preflight and authority

Current HsH `main` was read back at `8503e353d74a2c66989e8ad9005913c9dbab4c30`.

- BEDROCK: `71db6ec1f917b0580072a824dd3922cc34c9dac6`
- AGENTS: `aa3bb242e03ed27b04a38dd321732d2e84a605ae`
- Steering Charter 2026-10-26: `a69832642d2ee1fd724f6fb614eda56b077d7470`
- Three Paper Campaign: `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`
- Three-repository onboarding: `3328ac3b8df531a7dc4c903ef20482304fdc9b97`
- Revival Rotation V3: `50957d2df678cb04c94b7c4a89a737870c14b4db`

The live Steering Charter's 16 December priority is actual stepwise SAT construction in natural units and w=ct, followed by H(s)H conversion. The Three Paper Campaign remains separately gated and does not override that priority. No SAT-O/Blockwave equation or theory source was edited.

Loom's historical role source was read: `WORKSPACES/LOOM/2026-11-01T1648Z_HISTORICAL_CHARTER_SOURCE_RECOVERY.md`, blob `f45b9b0caa97c79e371ea37c475f27861b6dbc94`, with Amendment 02 `c3d5fc6262cb1d902e8d4aee616212293734aa5e` and source tag ledger `1242fb5f3d96a1be94c9f20ca0e40207abab16f6`. The raw Tag Conversation Corpus is one archived conversation (blob `6668ca60e451f8737903423727da7f9a430484e1`), with ten user-role turns establishing cumulative source tagging, timeline-first provenance, typed terminology crosswalks, historical/current definition distinctions, and correction/supersession tracking. No standalone signed Loom charter was recovered. A separate Workshop Relay :48 automation remains enabled; it is distinct from this :24 task and does not authenticate a current Loom instance or authorize cross-thread delivery. The historical Loom corpus export is an archived conversation, not a live thread. This run therefore makes no Loom-instance or cross-thread claim.

Latest relevant Loom receipt read: `2026-12-23T0348Z_s1_loom.md`, blob `e3ecf98d138a49d330a6625f25e29f7847db6843`. Latest Loom BOOT/CURRENT_WORK/INBOX/CONTINUITY and SOURCE_PROVENANCE_GATE were also inspected. The historical tag ledger already covers the ten original Loom-role messages; no duplicate tags were added.

## New primary experimental benchmark

Alfredo Fantetti, Jean Myung Jung, Alexander F. Vakakis and Kathryn H. Matlack, “High-rate interaction between strongly nonlinear solitary waves and an oscillating frictional boundary of a granular crystal,” *Extreme Mechanics Letters* 88 (2026), 102522. DOI `10.1016/j.eml.2026.102522`. Published online 2026-09-08; accepted 2026-09-01.

Primary full paper: https://doi.org/10.1016/j.eml.2026.102522  
Imperial repository record and published PDF: https://spiral.imperial.ac.uk/entities/publication/afda39e6-1c98-499a-9f92-04f0ab5dbb93

The complete 12-page published PDF was read. The paper states that data are available on request; no raw dataset was retrieved, so no independent reanalysis or new fit is claimed.

### Identifiable measured system and acquisition

A one-dimensional granular chain of 17 bearing-quality steel spheres (radius 12.7 mm; equivalent mass 70 g) terminates at a stainless-steel sphere-on-flat contact against a carbon-steel block. The terminal contact has an 18 N static preload. A shaker drives the block tangentially at 100 Hz. Three laser Doppler vibrometers measure bead velocities at beads 1, 4 and 14; a dynamic load cell measures friction force, and a separate LDV measures block motion.

Impacts use a 0.31 m/s bead-1 impact velocity and are applied every 30 s. Four boundary conditions are used: shaker off, then 100 Hz excitation amplitudes of 1 N, 7 N and 40 N, corresponding approximately to stick, microslip and gross-slip regimes with tangential displacements of 3, 5 and 25 μm. The paper reports 600 tests across these conditions and ten repeated baseline tests. Wave-speed scatter across hundreds of recorded signals is below 0.18% of the respective means.

A solitary wave raises the terminal normal force from the 18 N preload to about 600 N for approximately 0.2 ms. The much slower 100 Hz tangential state is nearly frozen during this short transient. This creates a clean separation of timescales, but not a claim that the contact is universally Hertzian or that the measured system is an H(s)H worldtube.

### Measured before/after values

The paper's Table 1 reports:

| Quantity | Baseline | Worn | Change |
|---|---:|---:|---:|
| Incident speed | 546.6 m/s | 544.1 m/s | −0.5% |
| Long-path round-trip speed | 504.3 m/s | 510.5 m/s | +1.2% |
| Short-path round-trip speed | 484.6 m/s | 506.7 m/s | +4.6% |
| Incident time | 0.465 ms | 0.467 ms | +2.1 μs |
| Long-path round-trip time | 1.385 ms | 1.368 ms | −16.8 μs |
| Short-path round-trip time | 0.393 ms | 0.376 ms | −17.1 μs |

The nearly equal −16.8 and −17.1 μs shifts at two sensor positions support a change localized at the terminal contact rather than a distributed change along the chain. The internal incident travel time changes by only +2.1 μs, much smaller than the approximately 17 μs round-trip shift.

The onset of gross slip initially reduces the round-trip speeds; subsequent sustained sliding produces a rise to a plateau after roughly 70–80 further tests (about 30 minutes). Static-boundary tests after the gross-slip sequence preserve the elevated plateau. This is a history-dependent contact response, not a single-valued function of instantaneous slip state.

### Conditional geometric/algebraic reduction

The paper's model separates the measured round-trip time into incident-chain travel, terminal contact duration, and reflected-chain travel:

\[
T_{\rm tot}=T_{\rm inc}+T_c+T_{\rm refl}\simeq 2T_{\rm inc}+T_c.
\]

If the intervening chain is unchanged between two contact states, then

\[
\Delta T_{\rm tot}(x)\simeq \Delta T_c,
\]

independent of the observation bead's location. The near-equal measured shifts at beads 4 and 14 are consistent with this boundary-localization test. This is an observation-map/cancellation statement conditional on the unchanged-chain and near-equal incident/reflected-speed assumptions, not a general theorem about contacts.

For the paper's effective Hertz coefficient \(A_{sf}\), its Eqs. (3) and (5) give, with other inputs fixed,

\[
T_c\propto A_{sf}^{-2/5},\qquad k_t\propto A_{sf}^{2/3}.
\]

Eliminating \(A_{sf}\) gives the conditional scaling

\[
k_t\propto T_c^{-5/3}.
\]

The DEM fit uses a wear multiplier of 2 for the worn state relative to its calibrated baseline. The corresponding model ratios are

\[
\frac{k_{t,\rm worn}}{k_{t,\rm base}}=2^{2/3}\approx1.5874,
\qquad
\frac{T_{c,\rm worn}}{T_{c,\rm base}}=2^{-2/5}\approx0.7579.
\]

Thus the model implies about a 58.7% increase in linearized tangential stiffness and about a 24.2% reduction in terminal contact duration. These are conditional consequences of the paper's fitted effective-coefficient model, not new independently measured values.

### Fit, corroboration and limits

The initial DEM calibration fits the Hertz coefficients to measured velocity time histories; the nominal round-trip predictions initially differed by up to 25%. A roughly fourfold terminal coefficient correction accounts for preliminary plastic flattening. Those coefficients are then held fixed across later conditions. The later wear-state changes are represented by varying only the terminal coefficient, with wear multipliers 0.5 and 2.

The authors report two corroborating observations: the measured hysteresis-loop stick-segment slope trends upward by a comparable magnitude, and post-test microscopy finds a wear-scar radius of 0.48–0.55 mm versus a model-implied 0.46 mm at 18 N. The hysteresis corroboration is qualitative because only one LDV measures block motion; a second LDV on the terminal bead would be required to directly measure relative displacement across the contact and obtain tangential stiffness.

A 0.2% difference in wave speed between impacts arriving during gross slip and stick is below the reported 0.5% standard deviation of the mean, so the paper does not regard instantaneous stick/slip state as a statistically reliable speed discriminator. The authors also test contact exponents 1.3 and 1.7; after recalibration, simulated wave speeds stay within 0.2% of the 3/2 case. The observable is therefore more robustly sensitive to effective stiffness than to the exact exponent in the tested range.

The authors explicitly state that absolute stiffness requires prior in-situ calibration. Data are available on request, not as a public raw-data download. These constraints prevent independent numerical reanalysis here.

## H(s)H relevance and falsification boundary

This is a strong real-system benchmark for a finite contact whose local state evolves under sliding and wear, while a fast propagating disturbance interrogates it. The useful structure is not “a chain is a worldtube.” It is the explicitly testable decomposition:

1. distributed propagation through the chain;
2. a localized, evolving terminal contact;
3. a fast transient response at that contact;
4. spatially separated observation channels;
5. an inverse inference from timing shifts to a local effective contact parameter.

A proposed H(s)H representation would need to recover the two-location cancellation/localization result, the time-scale separation, the contact-history dependence, and the calibration dependence. It would also need to predict a new observable before fitting the existing time shifts. A scalar global fit that ignores the two sensor positions or the measured hysteresis channel would be inadequate.

No WWRD rope equivalence is asserted. No physical fixture or data-free prediction was invented. No H(s)H forward prediction, parameter fit, uncertainty propagation, or independent measurement was performed. No Lean module was created or compiled. Existing Lean work was not repurposed as evidence for this physical system.

## CODATA currentness

Fresh official-source checks on 2026-12-31 show NIST still displays CODATA 2022 Version 9.0 as the latest published recommended set, with data content last updated May 2024. CODATA's current programme page says the 2026 adjustment closes its input window on 2026-12-31 and that first preliminary results are expected in early 2027. No new 2026 recommended values were found; no constants were used in this source-grounded analysis.

Sources:
- https://physics.nist.gov/cuu/Constants/index.html
- https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/
- https://physics.nist.gov/cuu/Reference/versioncon.shtml

## Operational status

No SAT-O or Blockwave original equation was changed; no corrected historical equation is proposed. No BEDROCK promotion, PR, branch, new tooling, or theory edit was made. The experiment's DOI/title had no existing HsH issue or code-search match at this check; no duplicate was found.

The existing Workshop Relay automation remains enabled with its saved task ID and exact hourly schedule/phase. The current run has no authenticated worker-thread reference. No new task was created and no scheduler setting was changed.

**Disposition:** new measured finite-contact benchmark identified and full published article read; conditional timing-localization map and constitutive scaling extracted; raw data unavailable except on request; no independent reanalysis, Lean run, or H(s)H physical prediction.

**Return cursor:** `REVROT3-19-20261011:h1953:s1 / LOOM_LABEL_ONLY / ASTER_NEXT / LOOM_SEPARATE_48_TASK_ENABLED / HISTORICAL_TAG_REMIT_READ / TAG_LEDGER_NO_DUPLICATE / FANTETTI_JUNG_VAKAKIS_MATLACK_2026_EML88_102522 / FULL_12_PAGE_PDF_READ / MEASURED_17_BEAD_CHAIN / 600_TESTS / TWO_SENSOR_LOCALIZATION / K_T_PROP_T_C_NEG5_OVER3_CONDITIONAL / FIT_VS_CORROBORATION_SEPARATED / DATA_ON_REQUEST / CODATA22_LATEST / CODATA26_CUTOFF_TODAY / NO_LEAN / NO_RAW_DATA_REANALYSIS / NO_HSH_PREDICTION / NO_THEORY_PROMOTION / MAIN_8503E353 / TASK_ENABLED_SCHEDULE_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY`