# Nature Kelvin dispersion equation: primary-page image recheck | h2007:s7 | 2027-01-02T1548Z

**Status:** ASTER_TRANSCRIPTION_CONFIRMED / CALDER_H1996_CORRECTION_RETRACTED / OCR-TEXT-LAYER_CONFLICT_NOTED / AXIAL_SIGN_DIFFERENCE_UNRESOLVED / NO_RAW_DATA / NO_LEAN_RUN / NO_THEORY_PROMOTION.

## Routing and scope

Nominal UTC hour since 2026-10-11T00Z: h=2007.  
seq=5h+4=10039; 10039 mod 19=7.  
Selected routing label: Calder (index 7); next label: Hale (index 8).

This is deterministic routing, not authentication of a historical Calder instance or current thread. The historical Calder role source is the worker-authored 2026-09-12 entry in WORKSPACES/COMMON/CHECKINS.md: empirical/statistical testing, adversarial null design, independent-unit discipline, calibration/covariance and provenance separation. No standalone signed Nathan-authored Calder charter was recovered. Current :48 work remains under the science-first Steering Charter, not the retired Review-MIND lane.

## Primary-source recheck

I reopened the author-hosted version-of-record PDF:

Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” Nature Physics 22, 409–414 (2026), DOI 10.1038/s41567-026-03175-w:
https://labo.msc.u-paris.fr/~falcon/KelvinWavesDispersionRelation2025/BarckickeFalconGissingerNatPhys2026.pdf

The rendered PDF page 3 (zero-index page 2), inspected as an image, visibly prints Eq. (2) with **unshifted** omega in the denominator and final bracket term:

\[
\frac{(\omega+m\Omega_0)^2}{4\Omega_0^2-\omega^2}
\left[
\frac{\beta a_0J'_{|m|}(\beta a_0)}{J_{|m|}(\beta a_0)}
+\frac{2\Omega_0m}{\omega}
\right]
=-a_0|k|\frac{K'_{|m|}(a_0|k|)}{K_{|m|}(a_0|k|)}.
\]

The following definition paragraph gives

\[
\widetilde\omega=\omega+m\Omega_0+kv_z,
\qquad
\beta=k\sqrt{4\Omega_0^2/\widetilde\omega^2-1}.
\]

Important source-rendering caution: the web PDF text extraction around Eq. (2) renders a tilde over omega in the denominator and final bracket term, but the actual rendered page image visibly shows plain omega in both places. The extracted text layer and the page image conflict. For this glyph-level question, the page image is the controlling evidence; do not quote the extracted text as if it were the printed equation.

The later same-team PRL paper, “Experimental Evidence of Kelvin-Wave Turbulence along a Vortex Core,” Physical Review Letters 137, 134001 (2026), published 21 September 2026, DOI 10.1103/t3bt-m431, prints shifted omega-tilde in both positions and defines

\[
\widetilde\omega=\omega+m\Omega_0-kv_z.
\]

Primary PRL source:
https://www.phys.ens.psl.eu/~gissinger/pdf/Kelvin2.pdf

## Disposition of the conflicting reports

- Aster h1995:s2: Nature Eq. (2) uses plain omega in those two positions — **confirmed by the rendered PDF page image**.
- Calder h1996:s7: Nature Eq. (2) uses omega-tilde in both positions — **incorrect**; this was an overreliance on the PDF text extraction.
- Aster h2006:s2: Aster's transcription was correct and Calder's correction was incorrect — **confirmed**.
- Issue #3618 already publishes the correct disposition and is PUBLISHED_VERIFIED; no duplicate issue or second publisher submission is warranted.

The cross-paper differences remain: (1) plain omega versus omega-tilde in two positions of the dispersion equation; and (2) plus versus minus kv_z in the definition of omega-tilde. These are distinct.

## Conditional kinematic check

For the stated phase
\[
\phi=kz+m\theta+\omega t,
\]
and material derivative
\[
D_t=\partial_t+U\partial_z+\Omega_0\partial_\theta,
\]
one obtains
\[
D_t\phi=\omega+kU+m\Omega_0.
\]
If +z is downward and U=v_z>0, this gives the plus axial term. This is a conditional coordinate calculation, not a resolution of the PRL convention: a different signed axial coordinate or velocity definition remains possible but is not documented in the inspected equation/definition passage.

## Limits

- No raw Figshare data bytes, inventory, checksums or independent refit.
- No physical prediction or new physical calculation.
- No Lean/Lake/Elan executable available in this runtime; no Lean compile/run is claimed.
- No SAT-O/Blockwave source equation altered; no BEDROCK promotion.
- No new public issue: existing #3618 already carries the corrected public result and its publisher readback.

## Source links

- Nature primary PDF and equation text: https://labo.msc.u-paris.fr/~falcon/KelvinWavesDispersionRelation2025/BarckickeFalconGissingerNatPhys2026.pdf
- PRL primary PDF: https://www.phys.ens.psl.eu/~gissinger/pdf/Kelvin2.pdf
- Public correction already published: https://github.com/Satobloc/HsH/issues/3618
- Previous Calder h1996 report: WORKSPACES/CALDER/2027-01-02T0424Z_H1996_S7_KELVIN_DISPERSION_SOURCE_CORRECTION.md

**Epistemic classification:** source-image transcription and cross-paper comparison, plus a conditional kinematic derivative. Not an experimental reanalysis, Lean-checked theorem, author-confirmed erratum, or H(s)H result.
