# SAT dimensionless rebuild — first closed-loop audit
Date: 2026-12-11
Status: first pass; not a complete SAT reconstruction.

## Protocol unification
The archive's SAT UNODROP and ONE FILE SAT 2 prescribe dimensionless-first tests, dimensional anchoring, input variation, and cross-sector consequence checks. The H(s)H Primary Operational Guideline (2026-11-08), §4.1, explicitly equates the Star-Shaped Derivation Map with Loop Derivation Torquing, Back Hallways, and zero-parameter dimensionless modelling with single-constant anchoring. Operationally: one dependency graph; recalculate every dependent node; compare independent derivations; inject controlled errors; preserve unaffected invariants; repair the earliest faulty source rather than tune downstream coefficients.

## Dimensionless mass loop
Archived relation:
\[
\mu=m_p/m_e=3/(2B^5).
\]
A source summary also reports a bridge multiplier \(1+\delta\), \(\delta=8.2\times10^{-5}\). It remains an un-derived source claim, not a geometric consequence.

With \(B_g=3/(4\pi)=0.238732414637843\):
- \(\mu=1934.346649506964\), +5.3478111% vs CODATA 1836.15267343.
- With reported bridge multiplier: still about +5.356%.

With source-stated \(B_s=0.24177\):
- \(\mu=1815.846806586170\), −1.1058921%.
- With bridge multiplier: 1815.995706024310, −1.0977828%.

Holding \(\delta\) fixed and inverting CODATA gives
\[
B_{req}=\left[3(1+\delta)/(2\mu_{CODATA})\right]^{1/5}
=0.241236831746260.
\]
This is +1.0490478% from \(B_g\), and −0.000533168254 from \(B_s\). It is an inverse calibration, not a derivation. Keep \(B_g,B_s,B_{req}\) as separate provenance-bearing nodes. The historic near-match is not reproduced by direct arithmetic.

## Rydberg dimensional anchor
Use measured \(R_\infty=10,973,731.568157\ m^{-1}\), with exact SI \(c,h\):
\[
L_0=R_\infty^{-1},\quad T_0=(cR_\infty)^{-1},\quad
E_0=hcR_\infty,\quad M_0=E_0/c^2,\quad F_0=E_0/L_0.
\]
Results:
- \(L_0=9.112670505826365\times10^{-8}\ m\)
- \(T_0=3.039659692114858\times10^{-16}\ s\)
- \(E_0=2.179872361102989\times10^{-18}\ J=13.6056931229905\ eV\)
- \(M_0=2.425435104770974\times10^{-35}\ kg\)
- \(F_0=2.392133414358880\times10^{-11}\ N\)

This is dimensionalization, not a prediction of Rydberg or of the SAT filament scale. It uses one measured dimensional anchor plus exact conversion constants.

For \(R_\infty\to(1+\eta)R_\infty\):
\[
(L_0,T_0,E_0,M_0,F_0)\to
((1+\eta)^{-1}L_0,(1+\eta)^{-1}T_0,
(1+\eta)E_0,(1+\eta)M_0,(1+\eta)^2F_0).
\]
At +1%, length/time change −0.990099%, energy/mass +1%, force +2.01%. Dimensionless \(\mu\) must remain invariant.

## Fractalscope
Nolat source, pp. 2–3, defines Fractalscope as coarse-graining scale \(l_c\) dialing resolving-surface \(\Sigma_t\) resolution through the 4D block. H(s)H guideline §4.2 requires cross-scale comparisons to account for proportional spacing/size/geometry, worldtube flexibility, and scale-dependent response. Working placeholder:
\[
\mathcal C_{l_c}:\mathcal G\to\mathcal G_{l_c}.
\]
Its kernel, invariants, composition law, and relation to \(\Sigma_t\) remain to be derived. “Self-expanding fractalscope” exact phrase remains unverified; “scale and variant fractal scope” appears in a later transcript.

Nolat also imports a background lattice, Z3 fusion gate, topological mode density and unproved unification claims. None is admitted to the backbone. No lattice or Z3 gate may be used as a repair.

## Fault-injection signatures
The companion script tests +1% B corruption: since \(\mu\propto B^{-5}\), the exact output ratio is \(1/1.01^5\). It also tests +1% Rydberg-anchor corruption: dimensional scales change by the powers above, but dimensionless mass ratios do not. These are distinct fault signatures.

## Status
PASS: protocol unification; Rydberg scale exponents; direct arithmetic; analytic fault signatures.
OPEN: minimal geometric equation set; original B tangent/kissing-angle construction; Fractalscope kernel; cross-scale empirical comparison. Bridge correction remains un-derived.
Next: recover B's exact geometric construction and observable, extract minimal worldline/timesheet and SO(4) kinematics from primary sources, then define and test the coarse-graining operator on those same objects.
