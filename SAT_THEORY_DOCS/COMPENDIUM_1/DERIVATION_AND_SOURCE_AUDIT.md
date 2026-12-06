# Source audit: two distinct SAT sphere-geodesic equations

## A. July 2025 SAT compilation
`_AUTO_EXTRACTED_TEXT/25 SAT VERSIONS.txt`, page 31, blob `f32305875aa22144468f2926bd347438277f72aa`:

\[
X''+\frac{\lVert X'\rVert^2}{R^2}X=0.
\]

For a radius-R curve in Euclidean ambient space, differentiating `X·X=R²` gives `X·X'=0`; differentiating again gives `X·X''=-|X'|²`. The normal component of acceleration is therefore `-(|X'|²/R²)X`. The displayed source-A equation is consistent with a geodesic precisely when its tangential acceleration also vanishes.

## B. Later plus-sign formula
Nadir Voss packet `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/nadir-voss-20261023-0624-s3-geodesic-spectrum-001.md`, blob `9dc93b11c36b22356fb109f0af89562d8468f824`, recovers from `THE_WHIRLIGIG.txt` (SAT blob `e244a2187ab3fbf0d55ddeffa71aa3e4cbc97057`) the different expression

\[
X''+\frac{(X''\cdot X)}{R^2}X=0
\]

for arclength parameterization and `|X|=R`. Differentiating the constraint gives `X''·X=-1`; substitution into the printed formula yields `X''-X/R²=0`, inconsistent with a nonconstant great circle. The correct tangential-acceleration projection is

\[
X''-\frac{(X''\cdot X)}{R^2}X=0.
\]

Nadir's packet records the same before/after correction and a numerical residual check. This is not a correction to source A: it is a different historical equation in a different construction.

## C. Exact great-circle substitution
For `X(s)=R(cos(s/R), sin(s/R),0,0)`,

- `|X'|²=1`,
- `X''=-X/R²`,
- source A residual `X''+(|X'|²/R²)X = 0`,
- later erroneous plus-sign expression residual `X''+(X''·X)X/R² = -2X/R²`,
- corrected projection residual `X''-(X''·X)X/R² = 0`.

SymPy executed these expressions exactly. Thus source A is retained under its own assumptions, later plus-sign equation is corrected, and the two are not conflated.
