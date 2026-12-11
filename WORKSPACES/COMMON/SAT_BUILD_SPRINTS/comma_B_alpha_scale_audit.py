#!/usr/bin/env python3
"""Reproduce the exact arithmetic audit in comma_B_alpha_scale_audit.md.

No external packages, fitting, or physical data are used.
"""
from math import pi, log, log2

MU_CODATA = 1836.15267343
B0 = 3.0 / (4.0 * pi)
CP = (3.0 / 2.0) ** 12 / 2.0**7
EPSILON = log2(CP)
PHI = 2.0 * pi * EPSILON
B_MU = (3.0 / (2.0 * MU_CODATA)) ** (1.0 / 5.0)
B_STABLE_SOURCE = 0.24177
ALPHA = 1.0 / 137.035999

print(f"C_P={CP:.17g}")
print(f"epsilon_octaves={EPSILON:.17g}")
print(f"phi_rad={PHI:.17g}")
print(f"opposite_SO4_relative_phase_rad={2*PHI:.17g}")
print(f"B0={B0:.17g}")
print(f"B required by mu={B_MU:.17g}")
print(f"required fractional B shift={(B_MU/B0-1):.17g}")
print(f"mu from stated B_stable={3/(2*B_STABLE_SOURCE**5):.17g}")
print(f"required comma exponent={log(B_MU/B0)/log(CP):.17g}")
for p in (1.0, 1/5, -1/5, 1/12, 1/7):
    print(f"B0*C_P^{p:.12g}={B0*CP**p:.17g}")
print(f"required B shift / alpha={(B_MU/B0-1)/ALPHA:.17g}")
