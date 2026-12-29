# Quantum Galileo interferometer: phase-equation sign audit and compensation sensitivity

**29 December 2026 · external experimental benchmark · source-grounded algebraic review**

## Primary source and measured system

Dobkowski et al., “Observation of the quantum phase of free fall and the consistency with the equivalence principle,” *Science Advances* 12(36), eaec8045, published 2 September 2026. DOI: https://doi.org/10.1126/sciadv.aec8045. Full article: https://pmc.ncbi.nlm.nih.gov/articles/PMC13537235/pdf/

The experiment uses a quantum Galileo interferometer with ultracold `^{87}Rb` matter waves. The authors report a condensate of approximately `2×10^4` atoms, 633 experimental cycles, about 13 complete output oscillations and approximately 80 rad of accumulated phase. The main systematic sensitivity is to the ratio of magnetic kick and holding currents. The authors report a 6.5% inaccuracy in gravity compensation, corresponding to 0.42% inaccuracy in phase accumulation.

This report checks equations and reported sensitivity; it does not re-fit the experiment. The article states that data and code needed to evaluate and reproduce the results are in the paper and/or Supplementary Materials. Raw numerical series were not separately downloaded or reprocessed here.

## Exact source equations

The paper gives the free-fall gauge phase (Eq. 1):

\[
\phi_{\rm gauge}(z,t)=\frac{m}{\hbar}\left(-\frac{g^2t^3}{6}-gzt\right).
\]

For the symmetric idealized interferometer, the relative phase (Eq. 2) is:

\[
\Delta\phi_{\rm ideal}=-\frac{mg^2T^3}{3\hbar}.
\]

For a holding-arm acceleration \(a\), with the closing condition satisfied, Eq. 3 is:

\[
\Delta\phi(a)=\frac{ma(a-2g)T^3}{3\hbar}.
\]

The finite-kick/delay expression is printed as Eq. 5:

\[
\Delta\phi_5=+\frac{mg^2}{3\hbar}
\left[T^3+T^2T_{\rm kick}
+T(T_{\rm kick}^2+T_{\rm kick}T_d)
-T_d(T_{\rm kick}+T_d)^2\right].
\]

The discussion later gives Eq. 6:

\[
\Delta\phi_6=-\frac{(mg)^2T^3}{3\hbar m}
=-\frac{mg^2T^3}{3\hbar}.
\]

## Finding 1 — conditional exact compensation-error identity

At the ideal levitation setting \(a=g\), Eq. 3 reduces to Eq. 2:

\[
\Delta\phi(g)=-\frac{mg^2T^3}{3\hbar}.
\]

Subtracting the ideal value from Eq. 3 gives:

\[
\begin{aligned}
\Delta\phi(a)-\Delta\phi(g)
&=\frac{mT^3}{3\hbar}\left[a(a-2g)+g^2\right]\\
&=\frac{mT^3}{3\hbar}(a-g)^2.
\end{aligned}
\]

Therefore, relative to the magnitude of the ideal phase,

\[
\frac{\Delta\phi(a)-\Delta\phi(g)}{|\Delta\phi(g)|}
=\left(\frac{a-g}{g}\right)^2.
\]

Using the paper's reported 6.5% gravity-compensation inaccuracy as \(|a-g|/g=0.065\), the implied relative phase deviation is

\[
0.065^2=0.004225=0.4225\%.
\]

This reproduces the paper's reported 0.42% to the stated precision. It is a source-equation consistency check, not an independent measurement or reanalysis of the raw data. It also explains why a 6.5% acceleration-compensation error can yield a much smaller phase error: the leading deviation is quadratic under the stated closing condition and Eq. 3 model.

## Finding 2 — unresolved sign discrepancy in the printed equations

Setting \(T_{\rm kick}=0\) and \(T_d=0\) in the printed Eq. 5 gives

\[
\Delta\phi_5\longrightarrow +\frac{mg^2T^3}{3\hbar}.
\]

But the same paper's ideal Eq. 2, its Eq. 3 at \(a=g\), and its later Eq. 6 all give

\[
-\frac{mg^2T^3}{3\hbar}.
\]

Thus Eq. 5 does not reduce to the sign used by Eqs. 2, 3 and 6 if all four equations use the same definition of \(\Delta\phi\). The article text immediately surrounding Eq. 5 does not explicitly announce a reversal of arm ordering or phase convention. A changed convention may explain the difference, but it is not stated there. This should be treated as an unresolved source-level sign/convention discrepancy, not silently corrected and not yet asserted to be a typographical error.

The sign matters for a phase-resolved comparison even though a population-only fringe fit can be insensitive to a global sign reversal when the phase origin and arm ordering are also reversed. The original Supplementary Materials or an author clarification should be checked before treating Eq. 5 as a sign-fixed benchmark.

## Dimensional and epistemic checks

- \(mg^2T^3/\hbar\) is dimensionless: \(\mathrm{kg}\,\mathrm{m}^2\mathrm{s}^{-4}\mathrm{s}^3/(\mathrm{kg}\,\mathrm{m}^2\mathrm{s}^{-1})=1\). It is a phase in radians.
- \(T^3\), \(T^2T_{\rm kick}\), \(T T_{\rm kick}^2\), \(T T_{\rm kick}T_d\), and \(T_d(T_{\rm kick}+T_d)^2\) all have units of time cubed.
- The ideal phase law and compensation identity are analytical source equations. The 0.4225% figure is a calculation from the paper's reported 6.5% compensation error.
- The measured fringe series and simulation comparison are author-reported experimental results; no independent fit, raw-data reconstruction, covariance propagation or new prediction was performed here.
- The authors explicitly frame the result as a test of the quantum-domain equivalence principle, not a demonstration that gravity itself must be quantized.

## Relevance to SAT/H(s)H — benchmark only

This is a useful known-physics benchmark for any future SAT construction that claims to recover free-fall matter-wave phase: it must recover the cubic \(T^3\) dependence, the coefficient and sign under a declared arm-ordering convention, and the finite-pulse corrections under the same experimental definitions.

The experiment's equations are expressed through nonrelativistic matter-wave phase and Galilean frame transformations. No mapping from these equations into SAT's current positive-definite Euclidean 4D construction has been derived here. No worldtube/timesheet mechanism, SAT Lagrangian, or H(s)H translation is claimed. This result is not a new SAT prediction and does not validate SAT/H(s)H.

## Status

**Completed:** primary-paper read; exact equations transcribed; conditional compensation-error identity derived; reported 0.42% checked; Eq. 5 sign discrepancy identified for source clarification.

**Not completed:** Supplementary Materials review; raw-data retrieval/reanalysis; independent experimental fit; Lean formalization/compilation; SAT mapping; H(s)H translation.

**Epistemic class:** source-grounded mathematical/algebraic review of a peer-reviewed experimental paper, with one unresolved internal sign-convention issue. No theory promotion.
