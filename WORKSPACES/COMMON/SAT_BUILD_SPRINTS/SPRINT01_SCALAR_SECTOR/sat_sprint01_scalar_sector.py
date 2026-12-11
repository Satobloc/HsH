#!/usr/bin/env python3
"""SAT sprint 01: symbolic audit of the May 2025 SAT Mark V scalar/vector action.

Source: SAT_THEORY_ARCHIVE_2023-25/SAT Mark V/REPORT1.txt
Blob: d6974a2d8b89f282e795a06ba533d6d86580a8b7
This is a source-grounded mathematical check, not physical validation.
"""
import sympy as sp

x, mu = sp.symbols("x mu", positive=True, real=True)
theta = sp.Rational(4, 3) * sp.atan(sp.exp(3 * mu * x))
sech = lambda z: 1 / sp.cosh(z)

# Intended Z3 sine-Gordon sector:
# L_theta = 1/2 (d theta)^2 - mu^2 [1-cos(3 theta)].
dtheta = sp.simplify(sp.diff(theta, x))
d2theta = sp.simplify(sp.diff(theta, x, 2))
eom_residual = sp.simplify(d2theta - 3 * mu**2 * sp.sin(3 * theta))

# cos(4 atan(y)) = (1 - 6 y^2 + y^4)/(1+y^2)^2, y=exp(3 mu x).
y = sp.exp(3 * mu * x)
kinetic_density = 8 * mu**2 * y**2 / (1 + y**2)**2
potential_density = 8 * mu**2 * y**2 / (1 + y**2)**2
energy_density = sp.simplify(kinetic_density + potential_density)
wall_tension = sp.simplify(
    sp.integrate(4 * mu**2 / sp.cosh(3 * mu * x)**2, (x, -sp.oo, sp.oo))
)

assert sp.simplify(dtheta - 2 * mu * sech(3 * mu * x)) == 0
assert eom_residual == 0
assert sp.simplify(wall_tension - sp.Rational(8, 3) * mu) == 0

print("SAT SPRINT 01 — SCALAR SECTOR SYMBOLIC AUDIT")
print("Source: SAT Mark V/REPORT1.txt, 2025-05-10, blob d6974a2d8b89f282e795a06ba533d6d86580a8b7")
print("Candidate source action: L = 1/2 (d theta)^2 - mu^2 cos(3 theta) + lambda(u^2+1) + alpha (nabla u)^2 + beta (d theta)(nabla u)u")
print()
print("INTENDED-POTENTIAL REPAIR")
print("L_theta = 1/2 (d theta)^2 - mu^2[1-cos(3 theta)]")
print("EOM (signature +---): Box(theta) + 3 mu^2 sin(3 theta) = 0")
print("Static kink: theta(x) = (4/3) atan(exp(3 mu x))")
print("d theta/dx =", dtheta)
print("EOM residual for kink =", eom_residual)
print("Kinetic density =", kinetic_density)
print("Potential density =", potential_density)
print("Total energy density = 4 mu^2 sech(3 mu x)^2")
print("Integrated wall tension (1+1D canonical normalization) =", wall_tension)
print("Characteristic inverse width / small-fluctuation mass = 3 mu")
print()
print("SOURCE DISCREPANCIES")
print("1. Eq. (1) potential sign gives V=+mu^2 cos(3 theta), minima at cos(3 theta)=-1.")
print("2. The accompanying prose and Eq. (2) instead correspond to V=mu^2[1-cos(3 theta)], minima at cos(3 theta)=+1.")
print("3. beta coupling = (beta/2) d_mu(theta) nabla^mu(u^2); it vanishes on u^2=-1.")
print("4. Therefore beta cannot provide an operative theta-u coupling on the constrained field space.")
print("5. A 3+1D action needs an explicit field normalization scale for dimensionless angular theta; the 1+1D normalization does not transfer unchanged.")
print()
print("STATUS: symbolic kink and tension checked; full vector-sector stability, constraint algebra, geometric embedding, 4DHH translation, and CODATA/empirical comparison remain open.")
