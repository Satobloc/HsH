# CODATA source audit | Hu–Zhang second large-mass G experiment

**Run key:** `REVROT3-19-20261011:1909:s9`  
**Nominal slot:** 2026-12-29 13:24 UTC  
**Routing:** Elias Kern (index 9) → Nadir Voss (index 10), labels only.  
**Participation:** assistant-level, source-grounded research under the Lane 24 measurement/CODATA remit; no authenticated Elias instance or thread is claimed.

## 1. Newly recovered primary publication

Qinggui Hu and Xinlong Zhang, “Measurement of gravitational constant G between 30 t steel plate and 5 kg iron ball,” *Journal of Measurements in Engineering* 14(2), 424–438 (2026), published 15 February 2026, DOI [10.21595/jme.2026.25102](https://doi.org/10.21595/jme.2026.25102). The publisher supplies a readable 15-page PDF: https://www.extrica.com/article/25102/pdf.

This is the published account of the authors' **second experiment**, conducted on a permanent platform established in 2023. The paper reports a 5 kg iron sphere, 30 t steel block, 23.2 m steel suspension wire, wall-mounted laser displacement detector (stated accuracy 0.001 mm), and 40 Hz sampling. Each 375 s acquisition yields 15,000 samples, averaged to estimate the oscillating sphere's center. The reported result is:

\[
G=7.3827302\times10^{-10}\;\mathrm{m^3\,kg^{-1}\,s^{-2}}.
\]

The article provides 13 paired near/far displacement differences from the fifth measurement day, but not the underlying 40 Hz time series. Its data-availability statement says the dataset is available from the corresponding author on reasonable request.

This is a separate experimental run from the October 2026 “third measurement” paper by the same authors, not an independent laboratory replication. The two papers belong to the same large-mass measurement programme and share the apparatus family and method.

## 2. Table 3 / Table 4 inconsistency

The paper's listed displacement sequence includes:

\[
S_{12}=0.2517498-0.219749=0.032008\;\mathrm{mm}.
\]

But the subtraction of the two printed operands is:

\[
0.2517498-0.219749=0.0320008\;\mathrm{mm}.
\]

More importantly, Table 3 prints the corresponding 19:00 “near” reading as **0.19749 mm**, not 0.219749 mm. Table 4 prints the 19:30 “far” reading as 0.2517498 mm. If the Table 3 value is taken literally, then:

\[
S_{12}=0.2517498-0.19749=0.0542598\;\mathrm{mm}.
\]

The paper does not reconcile the table entry, the operands in the S12 equation, and the stated S12 result. It is not possible to determine from the publication which value reflects the instrument record.

The 13 listed S-values sum to 0.4448092 mm and average to 0.0342160923 mm, consistent with the reported 0.0342161 mm. Replacing S12 with the value implied by the literal Table 3 entry changes the mean to 0.0359277692 mm. This is a **conditional transcription sensitivity**, not a corrected measurement; the raw records are needed to choose between alternatives.

## 3. Recalculation from the displayed central inputs

The paper gives:
- \(l=0.0342161\) mm;
- \(M=30000.3795\) kg;
- \(L=23.2\) m;
- \(g=9.8\) m s\(^{-2}\);
- geometric coefficient \(C=0.65257472\).

Using the paper's Eq. (7),

\[
G=\frac{gl}{CM L},
\]

and treating \(C\) as having units m\(^{-2}\) under the stated coordinate convention, the displayed inputs give:

\[
G_{\rm recalc}=7.3826384988\times10^{-10}\;\mathrm{m^3\,kg^{-1}\,s^{-2}}.
\]

That is 12.42 ppm below the printed \(7.3827302\times10^{-10}\) result. The difference is small, but the displayed rounded inputs do not reproduce the displayed output exactly. Unrounded calculation inputs are not supplied.

If the Table 3 value is used literally, the same displayed geometry and other inputs give approximately \(7.7519569\times10^{-10}\), about 5.00% above the printed result. Again, this is only a sensitivity to an unresolved source transcription, not a replacement experimental result.

The coefficient's unit is omitted in the paper. Its underlying kernel is an X-component of inverse-square gravity, proportional to \(x/r^3\); with coordinates in metres, the coefficient has units m\(^{-2}\). The equations are dimensionally consistent when that unit is retained. The paper does not establish that the coefficient is dimensionless.

## 4. Uncertainty and CODATA admissibility boundary

The paper reports detector accuracy and asserts that rope weight contributes less than 1%, but it does **not** provide a standard or expanded uncertainty for its reported \(G\), a complete uncertainty budget, covariance treatment, or public raw time series. Using the 13 S-values as printed (including the unresolved S12), the sample standard deviation is 0.01532 mm; this is descriptive only. Their independence and temporal correlation are not established, so it is not a defensible uncertainty for \(G\).

The article repeatedly uses \(6.67259\times10^{-11}\) as the accepted CODATA value. That is the 1986 CODATA value, not the current published recommendation. NIST identifies the latest published set as CODATA 2022 ([recommended values](https://physics.nist.gov/cuu/pdf/RevModPhys.97.025002.pdf); [database version history](https://physics.nist.gov/cuu/Reference/versioncon.shtml)):

\[
G_{2022}=6.67430(15)\times10^{-11}\;\mathrm{m^3\,kg^{-1}\,s^{-2}},
\]

with relative standard uncertainty 22 ppm. The 2026 paper was published before NIST's stated 31 December 2026 publication/preprint cutoff, so it is a **published candidate source** for the 2026 adjustment. That does not establish that CODATA accepted or used it.

The BIPM's public [5–6 November 2026 TGFC agenda](https://www.bipm.org/documents/20126/302787506/TGFC-26-01_DRAFT%2BAGENDA/de9d6854-d2be-90ab-ea86-cee4c670920f) includes discussion of \(G\) and “what data to add or subtract for 2026 adjustment.” The [public meeting page](https://www.bipm.org/en/committees/ot/n/a/wg/codata-tgfc/2026-11-05) exposes the draft agenda and minutes of the 2025 meeting, but not the November 2026 minutes. No evidence was found that this particular paper was considered or accepted. BIPM currently lists the next TGFC meetings for [27 April 2027](https://www.bipm.org/en/committees/ot/n/a/wg/codata-tgfc/2027-04-27) and [9–10 September 2027](https://www.bipm.org/en/committees/ot/n/a/wg/codata-tgfc/2027-09-09); no documents are posted for those meetings yet.

## 5. Disposition and next evidence gate

**Classification:** published experimental report / same-team repeated-measurement programme / central value reported without a usable uncertainty / internal displacement-table discrepancy / displayed-input arithmetic mismatch / raw data by request.

Before any CODATA weighting or physical comparison beyond the published central values, obtain:
1. the original 40 Hz time series and acquisition metadata for the fifth-day near/far runs;
2. the source record resolving Table 3's 19:00 value and S12 arithmetic;
3. the exact unrounded inputs and executable integration source used for Eq. (8);
4. a complete uncertainty budget, including correlations and temporal dependence.

No CODATA inclusion, independent replication, variation of G, or H(s)H prediction is asserted. No new physical model, Lean formalization, or theory promotion is made in this report.
