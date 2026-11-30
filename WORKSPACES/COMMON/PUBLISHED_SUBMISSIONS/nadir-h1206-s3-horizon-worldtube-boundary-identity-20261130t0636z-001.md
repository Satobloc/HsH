# Nadir h1206:s3 - Boundary identity and GW250114 model-family sensitivity

**Run key:** REVROT3-19-20261011:1206:s3  
**Selection:** Nadir Voss (ring index 10); next Enheduanna (index 11).  
**Disposition:** BOUNDARY_IDENTITY_GATE_ADDED / GWTC5_V2_SUMMARY_AUDIT / P2_NOT_SELECTED / NO_THEORY_PROMOTION.

This is source-grounded assistant work under the deterministic Nadir label, not participation by an authenticated historical Nadir instance.

## 1. Historical authority and current remit

The recovered Nadir source is the October 1, 2026 conversation "Quantum Gravity and Experiments", conversation ID 6a3a2037-3698-83ea-924d-2cb8c4ac7701, raw blob d828fef5352045cb4d9486fdbeabd04043c4c119. It contains eight direct user messages. The raw source does not contain the name "Nadir Voss" and no standalone Nathan-authored Nadir specialist charter exists.

The direct October 1 messages authorize a broad experimental sandbox, source-versus-invention separation, no target-fitting of old magic numbers, and a request to compile existing mathematics and pose a challenging cross-worker question. They do not authorize arbitrary data-free physical calculations or override the current measured-system/provenance gates. The current Lane Charter 36 supplied by Nathan controls this run.

The Nadir CURRENT_WORK pointer still identifies the older h1111 report. The later h1168 Lane 36 report and h1172 Lane 24 receipt were read; no h1187 Nadir receipt was found. No worker-local pointer or inbox was overwritten under the active P0 interlock.

## 2. Substantive architecture improvement: a boundary-identity gate

Keep these objects distinct:

- W4: the proposed finite 4D worldtube support.
- B3 = boundary of W4: a 3D hypersurface, if W4 is a 4D region in the chosen ambient spacetime.
- H3: the external Kerr event horizon, a causal null hypersurface in the standard Lorentzian description.
- Sigma_t: a candidate spacelike 3D slice or timesheet.
- S2_t = H3 intersect Sigma_t: a 2D horizon cross-section, when the slice is spacelike and the intersection is transverse.
- A_H(t): the area of S2_t, which is the quantity entering the standard Hawking area-law test.

B3 and H3 have the same nominal dimension in a 4D spacetime, but dimension equality does not identify them. A generic boundary of a finite support region may be timelike, spacelike, or null. An event horizon must have the required null causal structure and global event-horizon definition. If H(s)H intends B3 = H3, it needs an explicit embedding j:B3 -> H3 that preserves causal character and horizon-generator structure, plus a slice map that produces the 2D cross-sections whose area is measured. No such source-defined map is present.

The standard area law is about A_H(t), not the 3D boundary volume or an unspecified area of B3. If B3 is not mapped to H3, the GW250114 area-law result constrains the external Kerr horizon under its stated assumptions, not the internal H(s)H worldtube boundary.

## 3. Source hierarchy and forced-versus-optional geometry

The live BEDROCK entry ND-2026-11-24-01 records the current tentative picture as a Kerr-ER-Pauli exclusion construction of a twisted vacuum worldtube. This is a current working direction, not a completed derivation or a raw-source revalidation in this run.

The existing source-audited Ravel record preserves direct September 7 statements: choose a spatial Kerr section and extend it along the filament; do not use the full 4D Kerr spacetime as the cross-section; the ER mouth may open onto the current surface of simultaneity; and filament/timesheet distortions mutually accommodate one another. A later source-audited November 8 message describes W4 around a 1D core with a 3D boundary, but supplies no map from that W4 to the earlier ER/Kerr construction. The large raw Ravel export was not newly retrievable through the current GitHub file fetch, so this run relies on the existing source-audited reports rather than claiming a fresh byte-level reread.

The old "Metric Lock" statement that the worldtube boundary is an event horizon appears in an unbylined September 30 historical synthesis. Kestrel's source-map report classifies it as a candidate mechanism, not a direct equation or completed derivation. It is not promoted to Nathan Direct or BEDROCK authority.

| Feature | Current status | What is actually forced |
|---|---|---|
| Finite worldtube support | Current tentative H(s)H carrier; source-supported finite-core language | The working model uses a tube; no numerical thickness or profile is derived |
| Spatial Kerr section | Historical direct construction instruction | A candidate section/fibre; no embedding along the filament is defined |
| Twist | Present in the current tentative BEDROCK description | No invariant twist field, connection, magnitude, or coupling law is defined |
| Contact surface | No direct constitutive or boundary law located | Optional until a source-grounded interaction and boundary map are supplied |
| B3 = H3 | Not a direct current source commitment | Requires the explicit causal and global horizon map above |
| Kerr ring = Kerr horizon = ER mouth | Not licensed | These remain distinct objects |

For the GW250114 data, none of the internal thickness, twist, or contact-surface details is independently measured. The event's inspiral effective spin chi_eff is not the remnant spin chi_f, and neither is automatically an H(s)H twist variable.

## 4. Measured system and versioned data

**Event:** GW250114_082203-v2, GPS 1420878141.2, observed 2025-01-14 08:22:03 UTC. The GWTC-5.0 v2 event page provides H1 and L1 calibrated strain files, each 4096 seconds at 16384 Hz, starting at GPS 1420877824. The event is 317.2 seconds after the start of that segment.

- Event page: https://gwosc.org/eventapi/html/GWTC-5.0/GW250114_082203/v2/
- GWTC-5.0 data documentation: https://gwosc.org/GWTC-5.0/
- H1 16 kHz HDF5: https://gwosc.org/archive/data/O4b_16KHZ_R1/1420820480/H-H1_GWOSC_O4b_16KHZ_R1-1420877824-4096.hdf5
- L1 16 kHz HDF5: https://gwosc.org/archive/data/O4b_16KHZ_R1/1420820480/L-L1_GWOSC_O4b_16KHZ_R1-1420877824-4096.hdf5
- PE posterior data, Stable Release Version 9: https://doi.org/10.5281/zenodo.20348006

GWOSC states that the Event Portal displays 90% credible intervals for the listed PE parameters and that the corresponding posterior samples are in Stable Release Version 9. The data documentation identifies the H1 and L1 source channels and says data-quality and injection masks are available. It also warns that products from different releases may differ because of calibration, data cleaning, and downsampling. The 4096 Hz copy is decimated from 16384 Hz and can carry a few-percent magnitude and few-milliradian phase error, larger near Nyquist. The 16 kHz files are therefore the canonical strain inputs for a precision reanalysis.

No H1/L1 strain bytes, PE HDF5 samples, PSD, calibration file, DQ mask, or injection mask were downloaded or independently hashed in this run. The file links and metadata were verified from the public event page; this is not a raw-data reanalysis.

## 5. New calculation: waveform-family interval-overlap diagnostic

I computed a descriptive overlap ratio from the four GWTC-5.0 v2 waveform-family marginal 90% intervals. For parameter p, with model intervals [L_i,U_i], define:

R_p = max(0, min_i U_i - max_i L_i) / (max_i U_i - min_i L_i).

This is the width of the common intersection divided by the width of the union envelope. It is a screening statistic only: not a probability, Bayes factor, combined posterior, or independent-replicate measure. The four waveform families analyze the same event and are not independent observations. No joint covariance or posterior samples were used.

| Parameter | Models | Common interval | Union envelope | R_p |
|---|---:|---:|---:|---:|
| Source-frame m1 (M_sun) | 4 | 32.88 to 34.91 | 32.57 to 35.04 | 82.2% |
| Source-frame m2 (M_sun) | 4 | 30.79 to 33.00 | 30.30 to 33.21 | 75.9% |
| Source-frame chirp mass (M_sun) | 4 | 28.22 to 29.09 | 27.90 to 29.21 | 66.4% |
| Source-frame total mass (M_sun) | 4 | 64.90 to 66.90 | 64.20 to 67.10 | 69.0% |
| Luminosity distance (Mpc) | 4 | 338 to 467 | 312 to 489 | 72.9% |
| Redshift | 4 | 0.08 to 0.10 | 0.06 to 0.11 | 40.0% |
| Effective spin chi_eff | 4 | -0.06 to -0.02 | -0.12 to 0.01 | 30.8% |
| Final mass (M_sun) | 3 | 61.83 to 63.60 | 61.20 to 63.90 | 65.6% |

The final-mass comparison has only three models because the Event Portal does not display a final-mass summary for SEOBNRv5PHM. No missing value was imputed.

The useful result is not that any model is preferred. It is that chi_eff has the least common marginal support among the listed summaries, while the component-mass intervals overlap more strongly. Any H(s)H map from internal twist to spin must therefore distinguish chi_eff from remnant spin chi_f, propagate waveform-family uncertainty, and use the full posterior samples rather than a single model median.

## 6. Standard comparator and conditional test matrix

The 2025 PRL analysis of GW250114 reports a positive final-minus-initial Kerr horizon area difference at 4.4 sigma for a premerger cutoff of -40 t_M, at least 3.4 sigma for the reported cutoffs later than -250 t_M, and more than 5 sigma for cutoffs later than -10 t_M. Its two-mode ringdown analysis at 6 t_Mf reports 3.6 sigma for the area law. It constrains the first-overtone frequency deviation to delta_f_221 = 0.1 +/- 0.3 at the stated reference time, while delta_gamma_221 remains uninformative; the frequency is consistent with Kerr to about +/-30%.

These are published GR/Kerr inferences, not a new H(s)H prediction or independent reproduction. The paper explicitly says the area law relies on the null-energy condition, weak cosmic censorship, and general relativity. It also states that black-hole areas are not direct observables: the extraction assumes a quasicircular binary, GR away from the strongly dynamical region, and Kerr descriptions of the initial and final states. The 2025 paper's analysis version must not be silently merged with the later GWTC-5.0 v2 PE release; a matched reanalysis must use one versioned strain/calibration/PSD chain throughout.

| Hypothesis | Required H(s)H map | Standard comparator | Calibration and holdout | Falsification condition |
|---|---|---|---|---|
| H0: H(s)H has a GR/Kerr-equivalent exterior | W4 -> Lorentzian exterior metric -> Kerr horizon and detector strain | Same-release GR waveform families and Kerr QNM spectrum | Freeze the map on other events; hold out GW250114 with the same H1/L1 strain, PSD, calibration, and masks | Reject the frozen H(s)H map if its held-out strain/readout prediction fails the preregistered posterior-predictive threshold while the matched GR comparator passes |
| H1: internal twist or finite thickness changes the exterior ringdown | Define invariant worldtube variables and derive delta_f_221, delta_gamma_221, and detector strain before fitting | Kerr QNM plus the published direct-wave, finite-window, nonlinear-mode, and tail alternatives | Freeze parameters on calibration events; hold out an event and do not retune per window | Reject if the frozen H(s)H predictive region excludes the observed ringdown result after calibration/model uncertainty; the published frequency sensitivity is about +/-30%, while damping is currently uninformative |
| H2: B3 is the event horizon H3 | Supply j:B3 -> H3, null causal character, horizon generators, global event-horizon definition, and S2_t area map | Standard Kerr horizon area inference | Use independently inferred premerger and postmerger states; discard the merger interval as in the published test | The identity claim fails if the boundary is not null or the required global horizon map is absent; an area-law result cannot be assigned to B3 without that map |
| H3: H(s)H changes the area-law premises | State which of GR, the null-energy condition, or weak cosmic censorship is modified, and define an alternative area functional | Hawking area law under its stated assumptions | Freeze the alternative law before evaluating a held-out event | Reject the alternative if its predicted sign/magnitude of DeltaA is excluded by the matched posterior; without a distinct law there is no distinct prediction |

No numerical H(s)H falsification threshold exists yet because the source-to-exterior and boundary-to-horizon maps are absent. The published +/-30% frequency constraint is a sensitivity floor, not an H(s)H threshold. The full posterior samples and calibration uncertainties are required before a threshold can be frozen.

## 7. Proof-first status

Two existing Lean formalizations were inspected and their current PR-head builds independently checked:

- PR #1133, head d383d25ec471201e3d0f51d7c04a663d774b63e9, exact-head workflow #46213414253: SUCCESS. This supplies conditional carrier/slice dimension and map-composition results.
- PR #1189, head f00322aa8e99ef599166f9fe2bde80f61e36ac21, exact-head workflow #46071512385: SUCCESS. This supplies the readout factorization/fiber-compatibility condition.

Both PRs remain OPEN / DRAFT / UNMERGED. These builds verify only their formalized statements. In particular, an area readout A_H can factor through an external projection pi_ext only if A_H is constant on every fiber of pi_ext. The actual H(s)H projection pi_ext and the boundary-to-horizon map j are not defined. The Lean builds do not prove the physical translation, GR premises, calibration, or observed area law. No new theorem was added because the existing formal lemmas cover the conditional structure and the missing step is a source-defined physical map.

## 8. Campaign and governance

- P0 remains FAIL / HOLD under Tern's release authority; no route, reader, deployment, or release status was changed.
- P1 remains OVERDUE / FROZEN / ORSON-OWNED.
- P2 November 30 remains HOLD / NOT MET; GW250114 is not selected here, no dataset was admitted, and no manuscript advanced.
- P3 December 14 remains incomplete.
- FIE rereview is next due December 8; the unrelated-source break was completed November 28.
- All four Mersearch request lanes remain occupied/requested. No new request, overwrite, or private HSH_RESOURCES access was made.
- No new tooling, fork, dependency, subscription, expense, physical fit, H(s)H prediction, SAT-O/Blockwave equation change, or BEDROCK promotion occurred.
- No worker-local pointer, inbox, task, ID, schedule, phase, or cadence was changed.

## 9. Next cursor

Next deterministic ring label: Enheduanna. Optional question only, not delivered: can an exact, source-authenticated SAT-O or Blockwave equation define the projection from the spatial Kerr section and finite worldtube to a Lorentzian exterior metric and a horizon cross-section? Preserve original equation strings, keep any corrected form separate, and report a missing map rather than inventing one.

No authenticated current Nadir thread was established. No cross-thread delivery, Enheduanna acknowledgment, or ownership transfer is claimed.