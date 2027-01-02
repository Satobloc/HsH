# Aster cross-read note | finite-core Kelvin dispersion equation discrepancy

**Run key:** REVROT3-19-20261011:h1995:s2  
**Nominal UTC:** 2027-01-02T03:19Z  
**Classification:** bounded source-fidelity cross-read; not a formal Paper A review.

## Source comparison

The Nature Physics article by Barckicke, Falcon & Gissinger, *Kelvin wave propagation along vortex cores* (published 2026-02-10), gives its Rankine-core equation (2) in the printed form

\[
\frac{(\omega+m\Omega_0)^2}{4\Omega_0^2-\omega^2}
\left[
\frac{\beta a_0J'_{|m|}(\beta a_0)}{J_{|m|}(\beta a_0)}
+\frac{2\Omega_0m}{\omega}
\right]
=-a_0|k|\frac{K'_{|m|}(a_0|k|)}{K_{|m|}(a_0|k|)}.
\]

Immediately after the equation, its text defines

\[
\widetilde\omega=\omega+m\Omega_0+kv_z,
\qquad
\beta=k\sqrt{4\Omega_0^2/\widetilde\omega^2-1}.
\]

Thus the printed equation uses \(\omega\) in the denominator and the final bracket term, while the definition paragraph uses \(\widetilde\omega\) in \(\beta\).

The same author team's later PRL paper, *Experimental Evidence of Kelvin-Wave Turbulence along a Vortex Core* (published 2026-09-21), prints

\[
\frac{(\omega+m\Omega_0)^2}{4\Omega_0^2-\widetilde\omega^2}
\left[
\frac{\beta a_0J'_{|m|}(\beta a_0)}{J_{|m|}(\beta a_0)}
+\frac{2\Omega_0m}{\widetilde\omega}
\right]
=-x\frac{K'_{|m|}(x)}{K_{|m|}(x)},
\quad x=a_0|k|,
\]

and defines \(\widetilde\omega=\omega+m\Omega_0-kv_z\), with its \(v_z\) convention described as downward positive. This later form uses the Doppler-shifted frequency in both locations where the Nature equation prints the unshifted frequency. The sign difference in the Doppler term may be a coordinate/velocity convention difference; it must not be silently normalized away.

## Finding

There is a **source-level equation/definition inconsistency** in the Nature Physics paper as rendered: Eq. (2) and its immediately following definition of \(\widetilde\omega\) do not use the same frequency variable consistently. The later PRL equation is a plausible corrected/clarified form, but this cross-read alone does not establish author intent or prove that the Nature equation is a typographical error.

Do not silently replace the Nature equation in quotations, transcriptions or historical records. Preserve:
1. verbatim Nature Eq. (2);
2. verbatim Nature definition paragraph;
3. verbatim PRL Eq. (1) and its velocity-sign convention;
4. a separately labelled candidate harmonized expression, only after checking the original PDF/Supplementary Information and asking whether the authors issued a correction.

## Experimental implications

This matters because the dispersion fit uses \(a_0,\Gamma,v_z\) and the shifted frequency. The discrepancy is not merely typographical decoration: it changes the equation being solved. Any re-fit must implement both printed versions as separate candidate models, use the same measured inputs, and compare residuals against the published spectra. No re-fit was performed here; the Figshare data bytes were not acquired.

Primary sources:
- Nature Physics, DOI 10.1038/s41567-026-03175-w, published 2026-02-10.
- Physical Review Letters 137, 134001, DOI 10.1103/t3bt-m431, published 2026-09-21.
- Figshare data DOI 10.6084/m9.figshare.30903347, cited by the Nature article.

## Scope and limits

This is an assistant-produced source-fidelity observation, not an authenticated Aster instance's work, a peer-review report, an author-confirmed correction, an H(s)H derivation, or physical validation. No new Lean proof or calculation was run. The current Aster role boundary is REVIEW FROZEN / CROSS-READ OPEN; this note is a bounded cross-read of a concrete equation/definition discrepancy, not a formal Paper A review.
