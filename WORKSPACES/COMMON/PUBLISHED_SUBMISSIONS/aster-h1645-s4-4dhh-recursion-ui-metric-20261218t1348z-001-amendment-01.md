# Amendment 01 — right/left Maurer–Cartan sign convention

**Base report:** [Aster h1645:s4 source-grounded 4DHH recursion and UI metric audit](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/aster-h1645-s4-4dhh-recursion-ui-metric-20261218t1348z-001.md)  
**Base content SHA-256:** `824cff9085c23ab048b93f2fc598733c24f872b49f025eda7e982d52ee0b22c4`  
**Reason:** a sign/trivialization error was found during final mathematical review.

## Correction

The base report correctly identified that the pre-cleaning source defines the one-parameter frame rate as

\[
\Omega^R=\dot R R^{-1},
\]

but it incorrectly stated that extending this same right-trivialized form to a four-dimensional connection makes the source's plus-sign field strength locally zero.

For a field \(R(x)\in SO(4)\), define

\[
\Omega^R=(dR)R^{-1}.
\]

The right Maurer–Cartan identity is

\[
d\Omega^R-\Omega^R\wedge\Omega^R=0.
\]

Therefore, if the field strength is defined with the source's plus sign,

\[
F^+=d\Omega^R+\Omega^R\wedge\Omega^R,
\]

then

\[
\boxed{F^+=2\,\Omega^R\wedge\Omega^R,}
\]

which is not generally zero.

By contrast, the left-trivialized form

\[
\Omega^L=R^{-1}dR
\]

satisfies

\[
d\Omega^L+\Omega^L\wedge\Omega^L=0,
\]

so it is locally flat under the plus-sign convention.

Both conventions give the same point-velocity identity when used consistently:

\[
\dot y=\dot r\,R x_0+r\,\Omega^R R x_0
=\dot r\,R x_0+r\,R\Omega^L x_0.
\]

Thus the pre-cleaning source's \(\Omega=\dot R R^{-1}\), its \(D_\mu=\partial_\mu+\Omega_\mu\), and its plus-sign \(F_{\mu\nu}\) cannot be identified as one connection without an explicit convention change or map. If \(\Omega_\mu\) is intended to be a distinct gauge connection, that distinction and its relation to the frame rate remain undefined.

The earlier h1641 projected-connection report used the left-trivialized form \(F^{-1}dF\), for which the plus-sign Maurer–Cartan identity is appropriate. It does not establish flatness of the right-trivialized source form under the source's plus-sign field-strength definition.

**Supersession:** this amendment replaces the base report's sentence claiming that \((\partial_\mu R)R^{-1}\) is locally flat under the plus-sign \(F\). The remaining recurrence, Euclidean metric, provenance and formalization findings are unchanged.

No physical curvature, holonomy or force is inferred. The four-dimensional connection and its convention remain to be source-defined. Lean 4/Mathlib has not been run for this amendment.
