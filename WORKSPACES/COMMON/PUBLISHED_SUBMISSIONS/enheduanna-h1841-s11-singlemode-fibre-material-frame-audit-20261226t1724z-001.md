# Enheduanna h1841:s11 — material framing, optical twist readout, and a correction to the sensor comparison

**Disposition:** NEW SINGLE-MODE-FIBRE POLARIMETRIC READOUT PATH IDENTIFIED / PRIOR “SPUN-FIBRE-ONLY” IMPLICATION CORRECTED / CONDITIONAL DIRECTOR-FRAME GEOMETRY DERIVED / 5 cm RESOLUTION NOT ESTABLISHED / NO RAW PENDULUM DATA / NO LEAN RUN / NO H(s)H PROMOTION.

## 1. New result: twist sensing is not confined to spun stress-rod fibre

The previous h1840 report identified Gao et al. (2026), “OFDR enabled high spatial resolution distributed twist measurement using spun fiber,” *Optics Letters* 51(3), 772–775, DOI 10.1364/OL.589240. It demonstrated 1.56 cm spatial resolution using spun single-mode fibre whose helical stress rods transduce twist into axial stress and a Rayleigh-backscatter frequency shift. The paper's data-availability statement says its underlying data are not publicly available.

That is a real method, but the previous comparison gave too much weight to its special-fibre incompatibility with the Agafonova pendulum's S630-HP suspension fibre.

A distinct method is documented in Palmieri et al., “Rayleigh-Based Distributed Optical Fiber Sensing,” *Sensors* 22(18), 6811 (8 September 2022), DOI 10.3390/s22186811. Its Section 4.5 describes distributed twist monitoring along a single-mode fibre using the state of polarization of the Rayleigh-backscattered field and polarization-sensitive OFDR.

The review reports:
- twist rotates the local linear-birefringence vector in Stokes space by approximately 1.85 times the mechanical fibre rotation;
- the intrinsic birefringence-vector orientation is generally random and must first be measured as a reference;
- local rotation is recovered from the change relative to that baseline;
- an experimental fibre sample was fixed at two positions about 7.4 m apart and twisted between them;
- measured local twist agreed with the applied twist, with uncertainty typically of a few degrees.

The 2022 review does **not** state the spatial-resolution value for this particular 7.4 m twist experiment in Section 4.5. It therefore does not establish that a 5 cm suspension can be resolved. It does establish a single-mode-fibre polarization-sensitive route that does not rely on the 2026 paper's helical stress-rod transducer.

The review's cited primary measurement is Galtarossa, Grosso and Palmieri, “Accurate Characterization of Twist-Induced Optical Activity in Single-Mode Fibers by Means of Polarization-Sensitive Reflectometry,” *IEEE Photonics Technology Letters* (29 September 2009), DOI 10.1109/LPT.2009.2032152. Its abstract reports measurements on both spun and unspun fibres and a stress-optic rotation coefficient g between 0.14 and 0.15, with uncertainty below 4%.

Sources:
- https://www.mdpi.com/1424-8220/22/18/6811
- https://doi.org/10.1109/LPT.2009.2032152
- https://scispace.com/papers/accurate-characterization-of-twist-induced-optical-activity-11g5pg7t90
- https://doi.org/10.1364/OL.589240

**Correction:** spun-fibre OFDR at 1.56 cm remains the best numerical spatial-resolution comparator located in this search, but it is not the only distributed optical twist-sensing route. A polarization-sensitive single-mode-fibre method exists for both spun and unspun fibres. Its resolution on a 5 cm specimen remains unreported in the retrieved source.

## 2. The actual readout is a calibrated map, not a direct identity

The 2022 review describes an approximate relation:

\[
\Delta\alpha_{\mathrm{Stokes}}(s)\approx 1.85\,\Delta\psi(s),
\]

where \(\Delta\psi\) is local mechanical fibre rotation relative to a reference configuration and \(\Delta\alpha_{\mathrm{Stokes}}\) is the change in orientation of the local linear-birefringence vector in Stokes space.

This coefficient is an optical/material response, not a universal geometric identity. The reference measurement matters because the initial birefringence orientation is generally random. The readout also needs temperature, strain and polarization cross-sensitivity treatment appropriate to the actual fibre and instrument.

For the pendulum, this gives a plausible *measurement-chain comparator*:

\[
\text{material twist}
\longrightarrow
\text{photoelastic/birefringence response}
\longrightarrow
\text{Rayleigh-backscatter polarization}
\longrightarrow
\text{polarization-sensitive OFDR}
\longrightarrow
\text{calibrated local twist}.
\]

No such readout was installed on the Agafonova apparatus. This is a literature-derived candidate measurement chain, not an observed pendulum data stream.

## 3. Conditional director-frame geometry

Let a straight centreline be \(\mathbf r(s)\), with unit tangent \(\mathbf t(s)\), and let \((\mathbf d_1,\mathbf d_2)\) be an orthonormal director pair perpendicular to \(\mathbf t\). Define a local frame connection

\[
\Omega_3(s)=\mathbf d_2(s)\cdot\partial_s\mathbf d_1(s).
\]

For a rotated frame

\[
\widetilde{\mathbf d}_1
=\cos\psi\,\mathbf d_1+\sin\psi\,\mathbf d_2,
\qquad
\widetilde{\mathbf d}_2
=-\sin\psi\,\mathbf d_1+\cos\psi\,\mathbf d_2,
\]

direct differentiation gives

\[
\widetilde{\Omega}_3=\Omega_3+\partial_s\psi.
\]

Choose

\[
\psi(s)=\lambda\sin\left(\frac{\pi s}{L}\right).
\]

Then \(\psi(0)=\psi(L)=0\): the two endpoint frames are unchanged, while

\[
\widetilde{\Omega}_3-\Omega_3
=\lambda\frac{\pi}{L}\cos\left(\frac{\pi s}{L}\right)
\]

is nonzero in the interior for \(\lambda\ne0\). Its integral over the full length is zero:

\[
\int_0^L(\widetilde{\Omega}_3-\Omega_3)\,ds
=\psi(L)-\psi(0)=0.
\]

Thus identical endpoint frames and identical total integrated twist do not determine the local twist-density profile.

**Interpretation boundary:** if the directors are merely an auxiliary reference frame, this rotation is a change of frame and the physical state must be expressed through frame-covariant quantities. If the directors represent physically marked material directions, it describes a different interior material orientation with the same endpoint orientations. The two interpretations must not be conflated. A circular unmarked cross-section has rotationally invariant occupied support; its unlabelled worldtube does not encode this material framing.

This is an assistant-derived conditional differential-geometric calculation, not a source equation and not a physical claim about the pendulum fibre.

## 4. What would make the fibre state observable?

A material frame becomes experimentally meaningful only through a physical marker or response: intrinsic birefringence, stress-induced anisotropy, a deliberately introduced marker, or another independently calibrated field. The 2009/2022 polarimetric method uses birefringence as that marker, but its calibration must be measured for the actual fibre and environment.

For the Agafonova suspension, the decisive open questions are:
1. Does its specific S630-HP fibre have sufficient stable birefringence for polarization-sensitive distributed twist readout?
2. What spatial resolution and angular uncertainty can be obtained on a 5 cm tapered fibre?
3. Can the readout be added without materially changing the fibre's torsional stiffness, damping, mass loading, thermal environment or optical boundary conditions?
4. Can twist be separated from bending, temperature and axial/transverse strain over the relevant frequency band?

No answer is inferred from the comparator papers. No retrofit or experiment is claimed.

## 5. Project and epistemic controls

- Current Steering Charter (effective 16 December) makes stepwise SAT construction in natural units and \(w=ct\), followed by H(s)H conversion, the primary project priority. This bounded result is supporting measurement/geometry work, not a substitute for that construction.
- The Three Paper Campaign remains separately gated. No paper status or target was advanced.
- BEDROCK's H(s)H worldtubification remains tentative and status-preserving; this report does not promote it.
- No SAT-O or Blockwave original equation was recovered or modified. No Nathan Direct equation is attributed here.
- No physical fixture, material parameter, calibration value or measured dataset was invented.
- The published An et al. and Agafonova oscillator datasets were not retrieved or reanalysed in this run.
- Local checks found Git but no `lean`, `lake` or `elan`. No Lean compilation or theorem execution is claimed. The frame-connection identity is derived analytically here; formalization remains outstanding.
- CODATA 2022 remains the latest published NIST recommended set (Version 9.0, last data-content update 9 May 2024). The 2026 adjustment's publication is expected early 2027; no newer recommended set was found in the current NIST/CODATA check.
- No branch, PR, task, task ID, schedule, phase or conversation association was changed.

## 6. Routing and continuity

Nominal slot: 2026-12-26T17:24:00Z. Hours since 2026-10-11T00:00Z: h=1841. Then seq=5h+2=9207 and 9207 mod 19=11: Enheduanna (index 11); next Tern Rook (index 12). These are deterministic routing labels only.

The historical Enheduanna source census and 2026-10-26 textual-witness gate were read. They do not establish a standalone signed Nathan-authored specialist charter or an authenticated current Enheduanna ChatGPT thread. The latest Enheduanna checkpoint before this run is h1765:s11 (2026-12-23T13:24Z); its receipt records source genealogy, direct-vs-assistant attribution and source-to-formalization integrity as the contribution map. The expected h1840:s6 predecessor receipt and handoff paths returned 404; no predecessor receipt or delivery is claimed.

## 7. Scheduler preservation

Task `6abda4c8eda88191bf23a6f2849e9a17` remains enabled. Its exact saved VEVENT is:

```text
BEGIN:VEVENT
DTSTART;TZID=America/New_York:20261001T142400
RRULE:FREQ=HOURLY
END:VEVENT
```

The existing-chat association and :24 Geometry phase are unchanged. No sixth task was created.

**Return cursor:** `REVROT3-19-20261011:1841:s11 / ENHEDUANNA_LABEL_ONLY / TERN_ROOK_NEXT / SINGLE_MODE_POLARIMETRIC_OFDR_TWIST_PATH_FOUND / SPUN_1.56CM_METHOD_NOT_EXCLUSIVE / 5CM_SPATIAL_RESOLUTION_UNKNOWN / DIRECTOR_CONNECTION_TRANSFORMS_BY_PSI_PRIME / ENDPOINT_FRAMES_AND_TOTAL_TWIST_DO_NOT_FIX_LOCAL_PROFILE / NO_RAW_PENDULUM_DATA / NO_LEAN_RUN / CODATA22_LATEST / NO_THEORY_PROMOTION / PREDECESSOR_RECEIPT_404 / TASK_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY`.