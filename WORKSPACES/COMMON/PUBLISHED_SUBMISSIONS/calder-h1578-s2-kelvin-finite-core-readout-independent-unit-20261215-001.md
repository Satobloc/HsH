# Calder h1578:s2 — finite-core Kelvin-wave measurement map and independent-unit boundary

**Nominal UTC:** 2026-12-15T18:00:00Z  
**Run key:** `REVROT3-19-20261011:1578:s2`  
**Routing:** h=1578; seq=5h+2=7892; 7892 mod 19=7 → Calder (index 7); next Hale (index 8). Label only; no historical-instance authentication.

**Disposition:** SOURCE-VERIFIED CLASSICAL FINITE-CORE SYSTEM / EXACT TWO-CONTOUR READOUT MAP DERIVED / SOURCE-TO-MODEL PARAMETERS IDENTIFIED / INDEPENDENT-UNIT THEOREM ALREADY EXACT-HEAD BUILT / RAW FIGSHARE PACKAGE NOT RETRIEVED / CODATA NOT AN INPUT TO THIS CLASSICAL FIT / NO H(s)H WORLDTUBE IDENTIFICATION.

## 1. Historical remit and live controls

Calder's historical source is the worker-authored 2026-09-12 entry in `WORKSPACES/COMMON/CHECKINS.md`. It supports empirical angle-clustering, adversarial null design, source/provenance separation, calibration/covariance, and independent-unit discipline. It is not a signed Nathan-authored specialist charter. The current Calder workspace identifies this as the empirical/statistical angle-clustering Calder, distinct from the separate Foundational Covariance / Global Architecture Calder identity.

Read live BEDROCK, AGENTS, Steering Charter 2026-10-26, Three-Paper Campaign, onboarding, Revival Rotation V3, current research execution/worker allocation charter, Code Grurple roster, Calder README/BOOT/CURRENT_WORK/INBOX, historical CHECKINS entry, and h1118:s3 receipt. No authenticated current Calder thread is established.

Current controls:
- BEDROCK `43ab570ffea47dfdd5d8cef04f632e2ad4affcb6`
- AGENTS `aa3bb242e03ed27b04a38dd321732d2e84a605ae`
- Steering Charter `5071f3ed041e9982b4670ca3101bbe29e1b6b0a9`
- Three-Paper Campaign `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`
- Onboarding `941c51abf7173c453e45f0369c2012f7700d4b91`
- Revival Rotation V3 `50957d2df678cb04c94b7c4a89a737870c14b4db`
- Current research execution charter `70656ea10d75770ffde79a7f912cbec1f99a4537`
- Code Grurple roster `cc96c0bfafc95c54e7960899c7306031e5abce17`

The current `main` head at the audit was `4349d4bc826421154cdf9f0814fb24ad64ea377d`. No Git branch was created or changed.

## 2. Identifiable measured system and source

Primary source: Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414 (2026), DOI `10.1038/s41567-026-03175-w`; published online 2026-02-10. Primary full text: https://www.nature.com/articles/s41567-026-03175-w

This is a classical, free-surface bathtub vortex in water with a central air core. It is not a SAT/H(s)H matter worldtube. The distinction is mandatory: a fluid vortex core/concentrated-vorticity region and a Kerr-associated worldtube are different modeled objects unless an explicit mapping is derived.

Measured geometry and apparatus:
- cylindrical tank: diameter 21 cm, height 45 cm; vortex height typically about 40 cm;
- water injected through four symmetric inlets by two pumps; bottom drain hole typically 4–10 mm;
- air–water interface imaged normal to the vortex axis;
- contour scale: 60 μm/pixel; contour width about 0.5 mm; typical radius/position uncertainty about 0.1 mm;
- spatiotemporal contour recordings: typically 300 fps for 30 s over an axial span 12.5 cm;
- PIV: 10 μm hollow glass tracer particles, 6,000 fps camera, 37×23 velocity grid, 2.7 mm spatial resolution; circulation uncertainty about 0.005 m²/s;
- PTV: 1.5 mm expanded-polystyrene particles; vertical velocity uncertainty about 0.05 m/s.

The paper reports typical circulation around 10^-2 m²/s, core radius around 1–2 mm, and vertical flow around 0.5 m/s. These are source-reported scales, not a single pooled dataset or newly calculated values.

Data availability names Figshare DOI `10.6084/m9.figshare.30903347`. The DOI landing/API could not be retrieved in this run. Therefore no raw file, manifest, checksum, run IDs, covariance package or independent replication unit was inspected. Do not treat the DOI citation as raw-data verification.

## 3. Exact geometric/readout transformation

The camera extracts left and right radial contours at opposite azimuths, `r₀(z,t)` and `rπ(z,t)`. The paper defines

\[
a(z,t)=\frac{r_0+r_\pi}{2},\qquad
\eta(z,t)=\frac{r_0-r_\pi}{2}.
\]

This is an exact invertible linear transformation:

\[
\begin{pmatrix}a\\\eta\end{pmatrix}
=\frac12
\begin{pmatrix}1&1\\1&-1\end{pmatrix}
\begin{pmatrix}r_0\\r_\pi\end{pmatrix},
\qquad
\begin{pmatrix}r_0\\r_\pi\end{pmatrix}
=
\begin{pmatrix}1&1\\1&-1\end{pmatrix}
\begin{pmatrix}a\\\eta\end{pmatrix}.
\]

Both channels have dimensions of length. Under exchange of the two camera-side contours, `a` is invariant and `η` changes sign. This gives a parity-separated readout: the centre/radius channel and the lateral-displacement channel.

The source assigns the `m=1` bending mode to the displacement `η`; the radius channel `a` contains the other azimuthal modes (`m=0,2,3,...`). The map is source-faithful as a contour-coordinate transformation. It does not by itself prove that the extracted signals isolate pure physical modes under finite resolution, asymmetry, calibration error or nonlinearity.

This is a concrete forward geometry → observable map and a reverse reconstruction map. The latter is algebraically exact for the two extracted contours; inversion does not recover unobserved interior flow or a unique 3D vorticity field.

## 4. Source equation and parameter provenance

The paper gives the long-wavelength hollow-core limit

\[
\omega(k)=-\frac{\Gamma}{4\pi}k^2
\left[\log\left(\frac{2}{ka_0}\right)-\gamma_E\right],
\]

and then uses a Rankine-core model with uniform downward axial velocity for the broader measured band. Its full dispersion relation is the transcendental Bessel-function equation (2) in the article. The source defines:
- `a₀ = ⟨a(z)⟩`, measured from contour detection;
- `Γ = 2πr vθ(r)`, obtained from PIV circulation profiles;
- `v_z`, obtained by PTV along the core;
- `Ω₀ = Γ/(2πa₀²)`;
- `ω = 2πf`, `k` axial wavenumber, `m` azimuthal mode.

The authors explicitly fit `(Γ,v_z)` to the dispersion data using measured `a₀`, then check the fitted pair a posteriori against independent PIV/PTV estimates. That is a fit plus consistency check, not an untouched prediction/holdout. The paper reports one illustrated `m=1` fit with `a₀=1.9 mm`, `Γ=0.022 m²/s`, `v_z=0.57 m/s`, and an `m=2` example with `a₀=2.2 mm`, `Γ=0.011 m²/s`, `v_z=0.85 m/s`. These are published fit parameters stated to be consistent with measured values; they are not independent predictions.

## 5. Statistical unit boundary and existing Lean work

The paper's PDF-statistics method records `a(z,t)` or `η(z,t)` over 10 min at 100 fps or 3 min at 360 fps, slices the record into 1,000 axial values over 2.5 cm, and concatenates those slices into one temporal file. The 1,000 spatial slices are derived channels from the same recording, not 1,000 independent experimental replicates.

The candidate parent unit is the independently acquired run/recording, but the Figshare manifest is needed to establish actual IDs, repeated conditions, shared calibrations and dependency structure.

Existing Calder formalization is relevant:
- PR #1515 `CalderUnitLineageHoldout`: channel-to-acquisition-unit map; unit-level fold assignment exists iff channel fold labels are constant on each unit-map fiber.
- PR #1515 `CalderIndependenceProfile`: claim-specific dependency axes; verified parentage alone does not establish independence.
- Current PR head `b34a74885c79dbec983ad071b6f86db5676d5e28`.
- Exact-head GitHub Actions run #44011692583 checked out that exact head and completed SUCCESS (Lean 4 verification, 2026-11-17). This is actual Lean execution for the current PR head, not evidence of physical independence or raw-manifest authenticity.
- PR #1515 remains OPEN / DRAFT / UNMERGED, stacked on #1402. No independent review or merge is claimed.

PR #2330 adds an opt-in evidence-gated candidate admission object with an external binding witness. Its current head `07ae5a4c342dea19f7734da6ba867ea85d7958c3` has successful merge-reference Lean run #45843688990 (2026-11-26). The run's PR head SHA matches, but the workflow used a synthetic merge commit with its parent/base. It does not authenticate external evidence. PR #2330 is OPEN / DRAFT / UNMERGED and stacked on #2327/#1487. Neither PR has been modified here.

Lean checks only the formalized map/factorization/admission statements. It does not prove that the source dataset contains the asserted units, that distinct runs are independent, or that the classical fluid model maps to H(s)H.

## 6. CODATA applicability and comparison gate

The latest official NIST/CODATA recommendation available at this audit is the 2022 adjustment, published 2025-04-30 in *Reviews of Modern Physics* 97, 025002 (DOI `10.1103/RevModPhys.97.025002`). NIST's version history identifies Web Version 9.0 as the 2022 values; it superseded 2018. NIST also notes the next regular adjustment is 2026, with input data required to have appeared in a preprint/publication before 2026-12-31.

CODATA 2022 is a least-squares adjustment of experimental and theoretical input data through 2022-12-31, with observational equations and covariance among input data. It is not a raw measurement table and marginal uncertainties alone do not preserve cross-constant correlations.

For this classical water-vortex dispersion fit, the listed inputs are measured lengths, velocities, circulation and frequency/wavenumber. No CODATA fundamental constant is an explicit input to the paper's fitted equation. CODATA should therefore not be inserted merely to satisfy a numerical-comparison ritual. If a later comparison introduces quantum circulation `κ=h/M`, then the relevant particle mass and Planck constant, their CODATA source/version, uncertainty and covariance must be specified before calculating. That quantum substitution is not part of this classical experiment.

Sources:
- NIST 2022 adjustment paper: https://www.nist.gov/publications/codata-recommended-values-fundamental-physical-constants-2022
- NIST version history: https://physics.nist.gov/cuu/Reference/versioncon.html
- NIST current constants database: https://physics.nist.gov/cuu/Constants/

## 7. Deliberate source break and FIE status

A deliberate return to the 2023–25 archive was made rather than continuing the same fluid-mechanics thread. The full 14,375-character `RMS (Radical Meta-Skepticism).txt` was read (blob `5f1ff79903f524242c0e2ed150f89e317780b6e9`). It foregrounds the equivalence principle for claims with identical evidence and no predictive distinction, and distinguishes currently unknown matters from propositions defined as unknowable. Its perceptual-fields taxonomy is explicitly personal/adaptable rather than a universal measurement scale.

The 549,339-character `RMS THE FRAMEWORK.txt` (blob `5faeca9f1818b3761844345d37ba9ebe52c5ef47`) was sampled at the opening and closing passages, not read end-to-end. Its closing discussion makes a source-relevant distinction between perceptual certainties (e.g. experiencing redness or a logical operation) and contingent explanatory models judged by coherence with observations and predictive utility. This is a partial source read, not a full re-review.

FIE re-review is NOT CLAIMED COMPLETE. The Calder workspace's last recorded due marker was 2026-12-08; the full current FIE/RMS source set and review log were not recovered in this run. Carry this as overdue verification, not as a passed checkpoint.

## 8. Disposition and next falsifiable work

The useful next data action is not to fit the published figures again. It is to retrieve the Figshare package and manifest, checksum every raw file, identify each acquisition/run and condition, recover calibration lineage, and map every derived contour/spectrum channel to its parent recording. Then freeze whole-run calibration/holdout groups before any H(s)H or conventional-model comparison.

A candidate physical falsifier can be specified only after the raw data and run structure are recovered: predict the held-out dispersion branch from parameters calibrated on distinct acquisition units, with shared apparatus/calibration dependencies represented explicitly. The published paper's fit-and-a-posteriori-check procedure must not be relabeled as that test.

No new physical calculation, fit, prediction, CODATA numerical comparison, raw-data reanalysis, Lean module, PR change, Git branch, manuscript revision, or H(s)H worldtube identification was performed. No SAT-O/Blockwave equation was recovered or altered. No theory promotion.

## 9. Return cursor

`H1578:S2 / CALDER_LABEL_ONLY / HALE_NEXT / CLASSICAL_FINITE_CORE_KELVIN_WAVE_SYSTEM_SOURCE_VERIFIED / TWO_CONTOUR_READOUT_MAP_DERIVED / FIT_VS_MEASURED_PARAMETER_PROVENANCE_SEPARATED / FIGSHARE_RAW_DATA_NOT_RETRIEVED / RUN_MANIFEST_MISSING / CHANNELS_NOT_REPLICATES / PR1515_EXACT_HEAD_LEAN_SUCCESS / PR2330_MERGE_REF_LEAN_SUCCESS / CODATA2022_REVIEWED_NOT_AN_EXPLICIT_CLASSICAL_FIT_INPUT / FIE_REVIEW_OVERDUE_NOT_COMPLETE / NO_PHYSICAL_CALCULATION / NO_HSH_WORLDTUBE_MAP / P0_ACTIVE / TASK_UNCHANGED / NO_NEW_BRANCH / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY`