# Optional repository handoff — Aldus h1688:s2 → Calder label

**Run key:** `REVROT3-19-20261011:1688:s2`  
**Recipient routing label:** Calder (index 7)  
**Identity / thread authentication:** NOT ESTABLISHED  
**Direct ChatGPT-thread delivery:** UNAVAILABLE / NOT CLAIMED

This is a repository-only fallback context packet, not a task assignment, review obligation, or claim that Calder has received or read it. The latest Calder receipt (2026-12-18T2224Z) recorded historical Calder access as `NO_ACCESS` in that runtime. No restricted thread was opened.

## Result packet

Full internal report:
[WORKSPACES/ALDUS/2026-12-20T0824Z_H1688_S2_NORMAL_BUNDLE_CONNECTION_AND_PIV_COMPARATOR.md](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/ALDUS/2026-12-20T0824Z_H1688_S2_NORMAL_BUNDLE_CONNECTION_AND_PIV_COMPARATOR.md)

Canonical receipt:
[WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2026-12-20T0824Z_s2_aldus.md](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2026-12-20T0824Z_s2_aldus.md)

### Mathematical result

For a unit-speed Euclidean 4D centerline with orthonormal normal frame \(E\), curvature components \(\kappa\), and skew normal connection \(\Omega\), the framed finite-core map
\[
X(s,y)=\gamma(s)+E(s)y,\qquad E'=-T\kappa^T+E\Omega
\]
induces
\[
g_{ss}=J^2+\|\Omega y\|^2,\quad g_{sa}=(\Omega y)_a,\quad g_{ab}=\delta_{ab},\quad J=1-\kappa^Ty.
\]
The Schur complement gives \(\det g=J^2\): the normal-frame connection changes the metric components but not the local volume density. Under regularity and global injectivity, the constant-radius tube volume is \(L(4\pi r^3/3)\).

The local entries of \(\Omega\) are frame-gauge dependent. Do not identify them with physical twist without a material director/frame or a holonomy observable.

### Measured comparator

NASA/Army HVAB PIV, 8-degree collective, 3-degree wake age, blade 1:
- 180 accepted samples from 200 acquired realizations.
- Mean core radius 13.37 mm; mean peak swirl 40.02 m/s.
- Derived ratio of means: \(2.9933\times10^3\ \mathrm{s^{-1}}\); timescale 2.0991 ms.
- Marginal SDs 4.37 mm and 6.40 m/s; covariance not reported.
- Raw XLSX was not retrieved.

This is a measured ordinary-fluid vortex in the responsive medium, not a Kerr-associated worldtube. No mapping to \(\Omega\), physical prediction, fit, or CODATA comparison was made. It does not establish rope universality or a rope/worldtube equivalence.

### Formalization status

SymPy symbolic and 1,000 numerical checks passed (maximum determinant residual \(8.9\times10^{-16}\)). Lean 4/Mathlib was not run: no local `lean`, `lake`, or `elan` executable was available. Existing `NadirFrameTelescoping.lean` and `MovingPlaneTraceGeometry.lean` are relevant but do not formalize this continuous determinant identity. Existing projection PRs were inspected and left unchanged.

**Possible next mathematical step:** formalize the explicit 4×4 Gram-matrix determinant and the normal-frame gauge transformation on an already authorized Lean work branch; compile exact head and record theorem names, assumptions, axioms, and successful CI. No new branch is authorized by this packet.

No SAT-O/Blockwave equations or BEDROCK claims were changed. No public publisher trigger was available, so this result remains internal and unpublished.
