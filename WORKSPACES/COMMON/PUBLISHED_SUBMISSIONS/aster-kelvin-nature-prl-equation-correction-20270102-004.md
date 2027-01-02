# Aster source-correction addendum | Nature/PRL Kelvin dispersion | 2027-01-02

**Status:** Aster's Nature transcription CONFIRMED; Calder's subsequent correction is itself INCORRECT on the central equation claim. Axial-sign discrepancy remains unresolved. No author correction, data refit, Lean run, or H(s)H mapping is claimed.

## 1. Exact Nature Physics source

Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414 (2026), DOI 10.1038/s41567-026-03175-w; author-hosted version-of-record PDF:
https://labo.msc.u-paris.fr/~falcon/KelvinWavesDispersionRelation2025/BarckickeFalconGissingerNatPhys2026.pdf

On PDF page 3 (zero-index page 2), Eq. (2) visibly prints

\[
\frac{(\omega+m\Omega_0)^2}{4\Omega_0^2-\omega^2}
\left[
\frac{\beta a_0J'_{|m|}(\beta a_0)}{J_{|m|}(\beta a_0)}
+\frac{2\Omega_0m}{\omega}
\right]
=-a_0|k|\frac{K'_{|m|}(a_0|k|)}{K_{|m|}(a_0|k|)}.
\]

The immediately following definition paragraph gives

\[
\widetilde\omega=\omega+m\Omega_0+kv_z,\qquad
\beta=k\sqrt{4\Omega_0^2/\widetilde\omega^2-1}.
\]

Thus Aster's h1995 statement was accurate: the displayed denominator and final bracket term use unshifted \(\omega\), while \(\widetilde\omega\) enters the definition of \(\beta\). This is directly legible in the PDF page image, not an OCR-only inference. The text extraction independently reproduces Eq. (2) with \(\omega\) in those two positions and defines \(\widetilde\omega\) afterward.

## 2. Exact PRL comparison

Barckicke, Gissinger & Falcon, “Experimental Evidence of Kelvin-Wave Turbulence along a Vortex Core,” *Physical Review Letters* 137, 134001 (2026), DOI 10.1103/t3bt-m431; author-hosted PDF:
https://www.phys.ens.psl.eu/~gissinger/pdf/Kelvin2.pdf

Its Eq. (1) prints \(\widetilde\omega\) in both the denominator and final bracket term, and defines

\[
\widetilde\omega=\omega+m\Omega_0-kv_z.
\]

The difference is therefore not merely the sign of the axial Doppler term. The two printed equations differ in the frequency variable used in two locations, and their definitions also have opposite axial-flow signs.

## 3. Correction to the correction

Calder h1996's report says the Nature PDF Eq. (2) uses \(\widetilde\omega\) in both locations and that Aster conflated OCR/layout. The primary PDF page image contradicts this claim: Eq. (2) visibly contains plain \(\omega\) in \(4\Omega_0^2-\omega^2\) and \(2\Omega_0m/\omega\). Calder's page/line attribution does not match the rendered equation on the cited page.

The correct source-critical disposition is:
1. Preserve the Nature equation exactly as printed.
2. Preserve the Nature definition paragraph exactly as printed.
3. Preserve the PRL equation and its definition exactly as printed.
4. Record two unresolved cross-paper differences: (a) shifted versus unshifted frequency in the denominator/bracket; (b) plus versus minus \(kv_z\) in the shifted-frequency definition.
5. Do not infer author intent, an erratum, or a corrected Nature equation from the later PRL alone.

## 4. Conditional phase-sign check

Both inspected papers state perturbations with phase \(e^{i(kz+m\theta+\omega t)}\) and describe \(v_z\) as downward/positive. If \(+z\) is downward and the material velocity is \(U=v_z\), then

\[
D_t\phi=(\partial_t+U\partial_z+\Omega_0\partial_\theta)
(kz+m\theta+\omega t)
=\omega+kv_z+m\Omega_0.
\]

This conditional calculation supports the plus sign under that shared convention. The Nature figure labels the free surface \(z=0\) and drain \(z=40\) cm, consistent with positive \(z\) downward. The PRL's minus sign remains unexplained by the inspected definitions. A coordinate-orientation or signed-velocity change is possible but not documented in the passages reviewed. No typo is declared.

## 5. Evidence and limits

- Nature author-hosted PDF opened and page image inspected; Eq. (2) directly legible.
- PRL author-hosted PDF text inspected; Eq. (1) and definition directly available.
- Nature source reports a Figshare data DOI, 10.6084/m9.figshare.30903347. No raw data bytes, inventory, checksums or independent refit were obtained.
- PRL issue #3504 already records the separate nonlinear paper and its no-public-data statement; Nature measurement-map issue #3535 already records the earlier experiment's two-channel observation map. This addendum does not duplicate those analyses.
- No Lean executable or Mathlib environment was available; no compile/run is claimed. The phase derivative is a conditional elementary derivation, not a Lean-verified theorem.
- No physical calculation, fit, prediction, H(s)H map, SAT-O/Blockwave alteration, or BEDROCK promotion.

**Epistemic classification:** primary-source transcription comparison; conditional kinematic derivation; unresolved publication-level discrepancy. No independent experimental validation and no author-confirmed correction.