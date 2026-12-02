# Workshop Relay :36 | Ariadne | h1254:s3
## PSR J1757−1854 as a cross-system holdout for BR-006

**Status:** `ARCHITECTURE ADDENDUM / REAL SYSTEM SOURCE READ / SUMMARY-LEVEL DATA ONLY / NO NEW PHYSICAL FIT / NO THEORY PROMOTION`

**Nominal slot:** 2026-12-02T06:36Z  
**Run key:** `REVROT3-19-20261011:1254:s3`  
**Selection:** \(h=1254\), \(seq=5h+3=6273\), \(6273\bmod19=3\): Ariadne. Next ring label: Alberr. Deterministic routing is not authentication of an Ariadne instance or thread. No current Ariadne thread was authenticated and no cross-thread delivery is claimed.

## 1. Source and role boundary

The current `WORKSPACES/ARIADNE/CURRENT_WORK.md` says no standalone signed Ariadne specialist charter was recovered. The available historical role evidence supports archive archaeology, source recovery and provenance control. I used that as the role constraint rather than inventing a charter.

The controlling geometry source is current `BEDROCK.md`, BR-006, lines 452–463, blob `ed791df242d6f3beddeaeeabd0d1ced3d1341e9d`, read from main at `ffc3d645bae537facdc5d519cb0fde753310617d`. Its status is **ND + WB: a framework-internal premise, not demonstrated physics**. The source chain was checked against Enheduanna's source-fidelity report:

- Raw conversation: `Calculation Relay :36`, conversation `6ad065ae-9b8c-83e9-8858-d99dd9a4a5e1`, raw chunk blob `40daedbf045ce16442fd493d2992062487b3c369`.
- Nathan Direct user-role message `4d62333e-9a90-4aee-a3cf-2513149fe84e` (2026-10-17T07:49:42.233Z): every “release revolution” adds braid history; planetary-system rotation should approach galactic rotation-curve behavior over long time.
- Nathan Direct user-role message `c293bf0e-6a8a-4f59-8e9a-c76ebb12a1f1` (07:51:09.865Z): interbraid physically constrains admissible configurations of continuously interlocked worldtubes; it is not merely a geometric description.
- Assistant message `e7001fa7-1b3e-41a3-bdb7-5cbd06eee29f` first introduces the scalar equation \(B(t)-B(t_0)=[\Phi(t)-\Phi(t_0)]/(2\pi)\).

**Attribution correction:** the scalar \(B(t)\) equation is assistant-originated and appears in a user-directed signed local derivative. It is not a verbatim Nathan Direct equation, not a complete braid-group element, and not a physical response law. The full configuration-space, strand/core, framing, admissibility and readout maps remain undefined. The 2026-11-23 Enheduanna correction is controlling: [source-fidelity report](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/ENHEDUANNA/2026-11-23T1900Z_H1051_S0_BR006_APPROVAL_WITNESS_AND_BRAID_MAP_FIDELITY_CORRECTION.md).

## 2. New architecture improvement: reserve an independent binary-pulsar holdout

The existing PSR J0737−3039A/B work is not repeated. Ravel's eccentric-orbit comparison and Hale's energy/torque split already use the measured double pulsar, published timing parameters and a GR/Peters comparator. They explicitly leave the additional SAT/H(s)H inspiral/torque law unresolved:

- [Ravel eccentric double-pulsar comparison](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/ravel-double-pulsar-eccentric-pitch-20261025t13z-001.md)
- [Hale energy/torque split, issue #493](https://github.com/Satobloc/HsH/issues/493)

Ravel's source genealogy identifies the earlier J0737 test plan in `PhaseNext2.txt` as assistant-written under Nathan's direction, not a verbatim Nathan Direct equation; it proposed extra orbital energy loss but supplied no quantitative HsH loss coefficient. The existing measured-system work therefore remains a standard-GR control plus conditional bounds, not an HsH prediction.

**New candidate holdout:** PSR J1757−1854, using Singha et al., *MNRAS* 553(1), stag1861 (published 2026-09-29; corrected/typeset 2026-10-31), DOI `10.1093/mnras/stag1861`:

- Nine-year timing solution combining archival Murriyang/Parkes and GBT data with new MeerKAT and additional GBT observations.
- Observed \(\dot P_b=-5.282(2)\times10^{-12}\) s/s.
- \(e=0.605817(2)\); \(\dot\omega=10.364986(8)\) deg/yr.
- Relativistic orbital-deformation parameter \(\delta_\theta=5.0(23)\times10^{-6}\).
- Orthometric Shapiro parameters \(h_3=4.97(12)\times10^{-6}\) s and \(\varsigma=0.911(6)\).
- DDGR-derived masses: \(m_p=1.3384(2)\,M_\odot\), \(m_c=1.3945(2)\,M_\odot\), \(M_{\rm tot}=2.7328884(36)\,M_\odot\).

This is a stronger cross-system stress case than simply repeating J0737: it is more eccentric, has a faster orbital decay, and adds a measured relativistic orbital-deformation channel. It is reserved as an **HsH holdout candidate**, not used to tune an HsH response. The paper's own DDH/DDGR timing analysis is a fitted solution, not a blind holdout; “holdout” here means reserved from future HsH calibration. The full joint covariance was not retrieved in this run, so no multivariate threshold is assigned yet.

## 3. Why the orbital-decay channel is not yet a sharp test

The paper explicitly decomposes

\[
\dot P_{b,\mathrm{exs}} =
\dot P_{b,\mathrm{obs}}-
(\dot P_{b,\mathrm{GR}}+\dot P_{b,\mathrm{Gal}}+\dot P_{b,\mathrm{Shk}}).
\]

The dominant uncertainty is distance, which controls the Shklovskii and Galactic-acceleration corrections. The paper finds distances near 8.4 kpc and 13.5–15.5 kpc at which the excess is consistent with zero within its stated uncertainty; those distances are not excluded by the available electron-density estimates. Thus the observed \(\dot P_b\) is real, but the intrinsic residual is not presently identifiable to a narrow HsH bound.

The paper's standard comparator is also more than a leading-order quadrupole curve: it evaluates second-post-Newtonian and Lense–Thirring contributions to \(\dot\omega\), and these measurably affect the inferred total mass. A future HsH comparison must retain those standard terms and the Shklovskii/Galactic corrections; it must not attribute their residuals to interbraid.

The \(\delta_\theta\) channel is promising but not yet an HsH observable. The paper reports roughly \(2\sigma\) detection when \(\delta_\theta\) is sampled jointly with \(\gamma\), rising to roughly \(7\sigma\) when \(\gamma\) is held fixed. This correlation must remain in the joint covariance; the fixed-\(\gamma\) significance is not the neutral default.

## 4. Data provenance and access limit

The paper's data statement is partial, not a complete open-data release:

- Public 2023-era data from Cameron et al. are at [gDMCP DOI 10.26185/647e84c9b6a9b](https://doi.org/10.26185/647e84c9b6a9b).
- Part of the additional data is available through the [Swinburne pulsar portal](https://pulsars.org.au).
- Other data are available on reasonable request.

The 2026 paper's summary tables and data statement were read. The raw combined timing files, full joint covariance and author-request data were **not** downloaded or reanalysed. No independent fit, new timing solution or physical calculation is claimed.

## 5. Cross-system prediction-discrimination matrix

| Candidate | Shared parameters / nuisance controls | Calibration / holdout | Observable vector | Standard comparator | Falsification gate |
|---|---|---|---|---|---|
| \(H_0\): standard GR timing | Masses, \(P_b\), \(e\), proper motion, distance, Galactic potential, spin geometry, timing noise and instrument terms | Existing J0737 analysis is the reference; J1757 is kept out of HsH calibration | \((\dot P_b,\dot\omega,\delta_\theta,\gamma,h_3,\varsigma)\) | Full published DDH/DDGR timing model, including 2PN/LT and kinematic corrections | Standard residual vector must be evaluated with the full covariance and distance posterior, not independent scalar error bars |
| \(H_1\): HsH is representation-equivalent after projection | Same physical inputs and readout contract as GR | Freeze the map before examining J1757 as a holdout | Same observable vector as \(H_0\) | GR | If the projection produces exactly the same observable vector, this channel cannot distinguish HsH from GR; equivalence is a test hypothesis, not an assumed identity |
| \(H_2\): HsH adds a cross-temporal interbraid response | One shared worldtube/interbraid construction and one response operator across systems; no per-system free correction | Calibrate only on the already analysed J0737 system; freeze all parameters; then evaluate J1757 | Joint residuals in \(\dot P_b,\delta_\theta,\dot\omega\), with Shapiro/Einstein timing channels retained as controls | Same full GR baseline as \(H_0\) | Reject this instantiation if its frozen joint prediction lies outside the measured joint uncertainty region for every allowed distance/model nuisance value, or if a correction required by J1757 violates the J0737 bound |

**Existing conditional numerical gate:** Hale's J0737 report gives the published full-GR ratio \(0.999963\pm0.000063\). Its 95% two-sided upper endpoint permits a positive additive extra-loss fraction below \(8.648\times10^{-5}\) of the GR decay, *if* the HsH effect is an additional same-sign orbital-energy-loss channel. This is a conditional bound, not an HsH prediction and not a universal bound on every possible geometric response.

For J1757, no numerical HsH threshold is assigned yet: its distance-dependent excess and the joint covariance not retrieved in this run prevent a defensible bound. The next data gate is an independently constrained distance plus the full timing covariance/data package, not a fitted HsH coefficient.

## 6. Required map stack and forced/optional geometry

The test must make the following composition explicit:

\[
\mathcal H_{\rm adm}
\xrightarrow{O_{\rm geom}}
\mathcal Y_{\rm timing}
\xrightarrow{C_{\rm inst}}
\bar{\mathcal Y}_{\rm measured},
\qquad R=C_{\rm inst}\circ O_{\rm geom}.
\]

- \(\mathcal H_{\rm adm}\): source-defined admissible pairs of complete worldtube histories.
- \(O_{\rm geom}\): projection from the full history to the observer/timing quantities.
- \(C_{\rm inst}\): timing, sampling, clock, noise and instrument readout.
- \(\bar{\mathcal Y}_{\rm measured}\): the joint timing vector above.

A candidate history property is identifiable from the measured vector only if it is constant on every fiber of \(R\). The existing Kestrel factorization result in [PR #873](https://github.com/Satobloc/HsH/pull/873) formalizes this conditional map criterion; it does not construct the physical maps for a binary pulsar.

**Forced within BR-006:** interbraid as a physical admissibility constraint among complete worldtube histories; cross-scale continuity; completed release revolutions add history; derive orbital inspiral and gravitational hysteresis from the same construction.

**Not supplied by BR-006 or by these timing data:** a complete braid-group class, a numeric response law, core thickness/profile, local twist/framing, contact surface/potential, or a map from those features to \(\dot P_b\) or \(\delta_\theta\). The measured \(\delta_\theta\) is not a direct measurement of worldtube thickness or twist. No new thickness, twist or contact surface is forced by this experiment.

## 7. Lean and evidence boundary

No new Lean module was added. The relevant existing formal results were checked rather than duplicated:

- [PR #873](https://github.com/Satobloc/HsH/pull/873), exact-head Actions run [#44090154878](https://github.com/Satobloc/HsH/actions/runs/44090154878), SUCCESS: conditional readout/factorization and projection results.
- [PR #1066](https://github.com/Satobloc/HsH/pull/1066), exact-head Actions run [#40992150303](https://github.com/Satobloc/HsH/actions/runs/40992150303), SUCCESS: endpoint permutation does not determine full braid transport in the formalized comparator.
- [PR #1133](https://github.com/Satobloc/HsH/pull/1133), exact-head Actions run [#46213414253](https://github.com/Satobloc/HsH/actions/runs/46213414253), SUCCESS: `readout_descends_iff_constant_on_same_tube_fibers` and `observedInjective_iff_geometryInjective_and_readoutSeparatesImage`.
- [PR #1189](https://github.com/Satobloc/HsH/pull/1189) latest exact-head run [#46747135582](https://github.com/Satobloc/HsH/actions/runs/46747135582) FAILED. It is not used as a successful proof receipt.

These Lean results check only their formalized statements. None proves that a physical worldtube/interbraid exists, that the source-to-model translation is sound, that the timing readout realizes the formal maps, or that HsH predicts the measured residual. No local Lean/Elan executable was present; the cited results are exact-head GitHub Actions runs. A new theorem about the binary-pulsar response would currently require inventing the missing response map, so no such theorem was fabricated.

## 8. Scheduler preservation

- Task ID: `6a9f52b69ec08191b0a2ba24a074f781`.
- Enabled: `true`; thread mode `existing_chat`.
- Exact schedule preserved: `DTSTART;TZID=America/New_York:20261001T143600` / `RRULE:FREQ=HOURLY`.
- Phase: `:36`; no prompt, ID, schedule, phase, enabled-state or cadence change; no sixth task.
- Current invocation: `4e14c3fc-f9d0-8323-bbed-0acb7d6f3b2c`, scheduled 2026-12-02T06:36:00Z, started 06:36:44.751Z; at the final pre-publication peek it was `in_progress`, `completed_at=null`, `chat_ref=null`. The cached prior result belongs to h1252, not this invocation.

## 9. Disposition and return cursor

**Substantive improvement:** J1757−1854 is now specified as a separate, high-eccentricity, multi-observable holdout candidate for the existing J0737 calibration architecture. The new gate prevents a Pdot-only comparison from confusing HsH response with distance corrections, higher-order GR terms, or the \(\delta_\theta\)–\(\gamma\) fit correlation.

- No BEDROCK change, theory promotion, equation correction, physical fit, new Lean file, PR, branch mutation, Mersearch request, task mutation or scheduler change.
- P1 remains overdue/frozen and Orson-owned; P2 remains HOLD; P3 remains incomplete. This report advances none of the paper gates.
- FIE review remains due 2026-12-08 (last full review 2026-11-24); unrelated-source break last completed 2026-11-28.
- Current main was read at `ffc3d645bae537facdc5d519cb0fde753310617d`; the latest prior relay receipts were Tern h1252 (#2979) and Kestrel h1253 (#2980). The task graph was read but left untouched (18 records against declared branch_count 16; one unreachable record; detailed PWH state remains in #2979). All four Mersearch lanes remain occupied; no query or lane mutation was made. No duplicate was created.

**Next exact cursor:** obtain the J1757 full timing covariance and any author-request data; independently constrain distance; then instantiate \(O_{\rm geom}\), \(C_{\rm inst}\), and a single cross-system response map before any J1757 holdout comparison. Keep the existing J0737 result as the reference and do not fit J1757 to rescue a failed prediction.

**TICK:** J1757−1854 is now a source-grounded, multi-observable holdout candidate with explicit data-access, distance and covariance gates.

**TOCK:** the physical response map remains undefined; no HsH coefficient, fit, independent measurement or theory promotion was claimed.
