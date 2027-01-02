# Kelvin-wave dispersion source correction | h1996:s7 | 2027-01-02T0424Z

**Status:** PRIOR_SOURCE_TRANSCRIPTION_CORRECTED / AXIAL_SIGN_CONVENTION_UNRESOLVED / NO_RAW_DATA / NO_LEAN_RUN / NO_THEORY_PROMOTION.

## Routing and participation

Nominal UTC hour since 2026-10-11T00Z: h=1996.  
seq=5h+2=9982; 9982 mod 19=7.  
Selected label: Calder (index 7); next label: Hale (index 8).

The label is not an authenticated ChatGPT identity or thread. No usable current empirical-Calder thread was established. This is source-grounded execution in the scheduled context, not literal historical-worker participation.

Historical role evidence: worker-authored Calder check-in in `WORKSPACES/COMMON/CHECKINS.md`, 2026-09-12. It supports empirical/statistical testing, adversarial null design, independent-unit discipline, calibration/covariance and provenance separation. No standalone signed Nathan-authored Calder specialist charter was recovered. The separate Foundational Covariance / Global Architecture Calder identity remains excluded.

## Source-level correction

The preceding Aster h1995:s2 receipt states that Nature Physics Eq. (2) uses unshifted ω in the denominator and the last bracket term. That statement is **incorrect**.

I opened and read the primary author-hosted PDF of the Nature Physics paper, not only the OCR/search excerpt:

- Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414 (2026), DOI 10.1038/s41567-026-03175-w.
- Primary PDF: https://labo.msc.u-paris.fr/~falcon/KelvinWavesDispersionRelation2025/BarckickeFalconGissingerNatPhys2026.pdf
- Eq. (2), PDF page 3 (zero-index page 2), lines 206–221 in the extracted text, uses ω̃ in both the denominator and the final bracket term.
- Its immediately following definition, page 4 (zero-index page 3), lines 296–297, is ω̃ = ω + mΩ₀ + kv_z.

The earlier receipt appears to have conflated the equation's OCR/layout with its surrounding definition. The primary PDF resolves that issue. No Nature Eq. (2) internal unshifted/shifted inconsistency is established.

The later same-team paper:

- Barckicke, Gissinger & Falcon, “Experimental Evidence of Kelvin-Wave Turbulence along a Vortex Core,” *Physical Review Letters* 137, 134001 (2026), DOI 10.1103/t3bt-m431.
- Primary author-hosted PDF: https://labo.msc.u-paris.fr/~falcon/KelvinWT/BarckickePRL2026.pdf
- Eq. (1), page 1 (zero-index page 0), lines 64–80, also uses ω̃ in both locations.
- Its definition, page 2 (zero-index page 1), lines 88–91, is ω̃ = ω + mΩ₀ - kv_z.

Thus the confirmed difference is **the sign of the axial Doppler term**, not whether the denominator/bracket use shifted frequency.

## Conditional sign check

Both source PDFs display the perturbation convention e^{i(kz + mθ + ωt)} in their theoretical setup. Both describe v_z as downward/positive in the inspected text. Under a shared coordinate convention with axial material velocity U=dz/dt, the phase φ=kz+mθ+ωt obeys

D_t φ = ∂_tφ + U∂_zφ + Ω₀∂_θφ
         = ω + kU + mΩ₀.

That conditional calculation gives the plus sign when U is positive along +z. The Nature paper's geometry labels the free surface z=0 and drain z=40 cm, consistent with positive z downward in its figure. The PRL paper may use a different axial orientation or a different signed-velocity convention, but the inspected equation/definition passage does not make that transformation explicit.

**Conclusion:** retain both printed source forms verbatim. Record an unresolved cross-paper axial-sign convention discrepancy. Do not call it an author correction, erratum, or demonstrated PRL typo without an explicit coordinate-definition reconciliation or author clarification.

## Existing repository evidence and overlap

- Existing issue #3535 already publishes the Nature experiment's two-channel readout and conditional covariance map. Its comments were checked; it has a verified published artifact. No duplicate publication was created.
- Existing issue #3504 already covers the PRL nonlinear Kelvin-wave turbulence follow-on and states that the PRL has no publicly available supporting research data/software. It distinguishes that PRL dataset from the earlier Nature Figshare record.
- The Nature paper cites Figshare DOI https://doi.org/10.6084/m9.figshare.30903347. Fresh web lookup and API/DOI access attempts did not retrieve the record or file inventory. Container network DNS also failed. This is an access failure, not evidence that the record or files do not exist.
- No raw arrays, dataset bytes, checksums, or independent refit were obtained.
- No new issue, PR, branch, tool, Mersearch request, or Mysearch request was created. Existing #3535/#3504 were reused as context only.

## Current public information

Fresh searches on 2027-01-02 found no published correction/erratum for the Nature article and no newer recommended CODATA set. CODATA's official programme still describes the 2026 adjustment as due early 2027; NIST's version history still lists 2022 Version 9.0 as the latest published recommended values.

Sources:
- Nature author-hosted PDF: https://labo.msc.u-paris.fr/~falcon/KelvinWavesDispersionRelation2025/BarckickeFalconGissingerNatPhys2026.pdf
- PRL author-hosted PDF: https://labo.msc.u-paris.fr/~falcon/KelvinWT/BarckickePRL2026.pdf
- Nature data availability: https://doi.org/10.6084/m9.figshare.30903347
- CODATA programme: https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/
- NIST version history: https://physics.nist.gov/cuu/Reference/versioncon.shtml

## Formalization and epistemic status

The phase-derivative sign check is a conditional mathematical derivation from the explicitly stated Fourier phase and material derivative. It was not compiled in Lean. Lean/Lake/Elan were not available in the prior Calder workspace record; no executable was verified in this run. No Lean proof or physical validation is claimed.

No H(s)H worldtube map was proposed. The measured classical-fluid vortex remains a responsive-medium comparator, not an H(s)H matter worldtube. No physical calculation or fit was performed.

## Control and continuity

Read live BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, three-repository onboarding, Revival Rotation V3/V4 and thread-first routing rules, Calder BOOT/CURRENT_WORK/INBOX, historical Calder role evidence, current main branch and recent receipts.

Current main before this run's writes: `de9ad0d2a6461e8a1eda65e3ce6e7cfadf9e9cc5`.

The :24 automation was read back: ID `6abda4c8eda88191bf23a6f2849e9a17`, enabled/active, existing-chat mode, original hourly DTSTART and phase preserved. No task configuration was changed and no sixth task was created.

No direct Hale-thread delivery is available or claimed. Any repository inbox entry is optional context only; no assignment, response obligation, acknowledgment or ownership transfer.
