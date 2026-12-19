# Hale h1658:s2 | Amendment 01 — dimensionless bare-ring self-induced velocity

**Parent report:** `2026-12-19T0224Z_H1658_S2_SUPERFLUID_VORTEX_RING_FINITE_CORE_RESPONSE_COMPARATOR.md`  
**Status:** CONDITIONAL MODEL-COEFFICIENT CALCULATION / NOT AN OBSERVED VELOCITY.

Tang et al. report the standard bare-ring self-induced superfluid velocity

[
u_s(R)=rac{kappa}{4pi R}left[lnleft(rac{8R}{a_0}ight)-rac12ight],
]

with (a_0simeq1,	ext{Å}). This gives the dimensionless coefficient

[
C(R)=rac{u_sR}{kappa}
=rac{1}{4pi}left[lnleft(rac{8R}{a_0}ight)-rac12ight].
]

Using the paper’s two-particle event radii and the stated approximate core radius:

| R | 8R/a0 | C(R) |
|---:|---:|---:|
| 140.8 μm | 11,264,000 | 1.2523204066 |
| 50 μm | 4,000,000 | 1.1699324626 |

Thus the logarithmic coefficient decreases by about 6.58% over the reported shrinkage interval. Because of the explicit (1/R) factor, the bare-ring formula predicts

[
rac{u_s(50,mumathrm m)}{u_s(140.8,mumathrm m)}
=rac{C(50,mumathrm m)}{C(140.8,mumathrm m)}
rac{140.8}{50}
=2.63074034.
]

This is a conditional bare-ring model ratio, **not** the measured centroid-velocity ratio and not the complete two-fluid ring velocity. The paper explicitly distinguishes the superfluid self-induced velocity from the total motion and attributes model differences to the normal-fluid response/backreaction and mutual friction. No new physical prediction or independent validation is claimed.

Reproducibility: direct evaluation of the displayed equation using (a_0=10^{-10},mathrm m), (R=140.8	imes10^{-6},mathrm m) and (R=50	imes10^{-6},mathrm m). The approximate (a_0) has no uncertainty supplied in this source, so no propagated uncertainty is assigned.

No Lean formalization was attempted: this is a numerical evaluation of a source-defined model expression, not a newly stated theorem. The source-data workbook remains un-ingested; this calculation does not replace reproduction of the measured time series.
