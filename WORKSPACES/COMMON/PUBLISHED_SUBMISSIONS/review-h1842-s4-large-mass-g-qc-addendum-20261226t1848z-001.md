# Independent QC addendum - large-mass G measurement

**Run:** REVROT3-19-20261011:1842:s4 (2026-12-26T18:48Z)  
**Amends:** issue #3503 and the original artifact lane24-h1832-s4-large-mass-g-geometry-audit-20261226t0824z-001.md. Original artifact SHA-256: cd7b09b6c669051cc89b04b3130fa261130c8cfb905dd0c854bd6a315dcea11b. The original artifact remains unchanged. This is a distinct addendum, not a duplicate experiment report.

This is an assistant-authored reanalysis of published geometry and aggregate measurements. It is not an independent measurement, an H(s)H prediction, or evidence that G varies.

## Independent numerical check

Using the published uniform-cuboid geometry, tensor Gauss-Legendre quadrature at 80 and 120 points per axis gives

\[
K = \frac{1}{3.87\,m^3}\int_{0.35}^{1.85}\int_{-0.75}^{0.75}\int_{-0.86}^{0.86}
\frac{x}{(x^2+y^2+z^2)^{3/2}}\,dz\,dy\,dx
=0.6606380711813181\,m^{-2}.
\]

The paper's midpoint sum gives \(K_{paper}=4(165159522)10^{-9}=0.660638088\,m^{-2}\), a relative difference of \(-2.5458\times10^{-8}\). The 12 published paired differences reproduce mean \(0.0367283333\,mm\), sample SD \(0.0431614137\,mm\), and SE \(0.0124596269\,mm\). Using the full-precision mean and published coefficient gives \(G=7.73027745\times10^{-10}\,m^3 kg^{-1}s^{-2}\); the paper's rounded mean reproduces its printed \(7.73020\times10^{-10}\).

## New source-level corrections and limitations

1. **The 0.35 m distance is centre-to-face, not surface-to-surface.** The paper places the coordinate origin at the small sphere and states that the cube face is 0.35 m from that origin. Thus the original artifact's phrase "closest surface gap" is inaccurate; its integral lower bound \(x=0.35\,m\) is consistent with centre-to-face distance. [Paper PDF, Fig. 8 and geometry description](https://pubs.aip.org/aip/adv/article-pdf/doi/10.1063/5.0329214/21165724/105206_1_5.0329214.pdf#page=6)

2. **Mass provenance is ambiguous.** Eq. (6) says the 30,379.5 kg block mass was measured three times and averaged, but Appendix E computes exactly the same value from \(1.5\times1.5\times1.72\,m^3\times7850\,kg/m^3\). The source does not disambiguate direct weighing from density-times-volume inference. The numerical model assigns equal mass to all \(10^9\) subcells, so the as-built density distribution and block construction need documentation. [Paper PDF, Eq. (6) and Appendix E](https://pubs.aip.org/aip/adv/article-pdf/doi/10.1063/5.0329214/21165724/105206_1_5.0329214.pdf#page=9)

3. **Eq. (6) has a dimensional label typo.** Its prose calls \(l\) "local gravitational acceleration"; \(l\) is the mean displacement, while \(g\) is acceleration.

4. **The displayed uncertainty table is incomplete relative to the text.** The text says alignment, temperature drift, and geometric-dimension errors were quantified, but Table VI lists only \(g,L,M,C\), and sensor calibration. The \(C\) half-width of 5,000 is not accompanied by a convergence or error derivation. These are documentation gaps, not proof that the omitted effects are large.

5. **The small-sample coverage is conditional.** If the 12 differences were iid normal, \(t_{0.975,11}=2.201\) would give expanded uncertainty about \(5.77\times10^{-10}\), rather than the reported \(k=2\) value \(5.2457\times10^{-10}\). This is only a sensitivity check. The authors describe persistent periodic motion, and the 40 Hz traces are not published, so serial dependence and effective degrees of freedom cannot be assessed.

6. **The condition-order contradiction remains material.** The narrative says 08:30 was with attraction and 09:00 after removal, while Tables III/IV label 08:30 without attraction and 09:00 with attraction; the displacement arithmetic follows the table labels. Raw acquisition logs are needed.

## Independent benchmark

NIST's April 16, 2026 Metrologia paper reports \(G=(6.67366\pm0.00020)\times10^{-11}\,m^3 kg^{-1}s^{-2}\), relative standard uncertainty \(3.0\times10^{-6}\), using an independent replication of the BIPM torsion balance. The large-mass result is about 11.58 times this value and has about \(1.13\times10^5\) times larger relative standard uncertainty. This NIST result is a measurement, not a new CODATA recommendation. NIST still lists CODATA 2022 as the latest published set; the 2026 adjustment cutoff is 2026-12-31, with results expected early 2027.

- [NIST 2026 replication](https://www.nist.gov/publications/redetermination-gravitational-constant-bipm-torsion-balance-nist)
- [NIST CODATA values](https://physics.nist.gov/cuu/Constants/)
- [CODATA 2026 adjustment schedule](https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/)

## Disposition

The ideal cuboid coefficient and published arithmetic are reproduced. Measurement validity remains unresolved because the condition log, raw time series, direct mass provenance, density distribution, calibration records, and environmental/covariance data are unavailable. The result does not establish varying G. No H(s)H forward map, prediction, or theory promotion is made.
