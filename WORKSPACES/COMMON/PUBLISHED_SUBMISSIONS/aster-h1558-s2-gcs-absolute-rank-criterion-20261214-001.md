# Workshop Relay h1558:s2 — GCS full-front rank criterion without a sign restriction

**Disposition: CONDITIONAL DIFFERENTIAL-GEOMETRIC CRITERION SHARPENED / SYMBOLIC IDENTITY CHECKED / LEAN NOT RUN / NO PHYSICAL OR THEORY PROMOTION.**

## 1. Provenance and relation to existing work

This is an additive mathematical clarification to the source-derived GCS curved-front construction in [issue #3324](https://github.com/Satobloc/HsH/issues/3324), which extends Meridian's apex result in [PR #1785](https://github.com/Satobloc/HsH/pull/1785).

Primary source: A. Thernisien (2011), *Implementation of the Graduated Cylindrical Shell Model for the Three-dimensional Reconstruction of Coronal Mass Ejections*, ApJS 194, 33, DOI [10.1088/0067-0049/194/2/33](https://doi.org/10.1088/0067-0049/194/2/33).

The source-defined circle family is retained verbatim in the predecessor report:
\[
X_0(\beta)=\frac{\rho+b\kappa^2\sin\beta}{1-\kappa^2},\qquad
R(\beta)^2=X_0(\beta)^2+\frac{b^2\kappa^2-\rho^2}{1-\kappa^2}.
\]
The surface map and its differentiation in #3324 are assistant-derived, not verbatim source equations.

## 2. General rank criterion

For
\[
P(\beta,\phi)=B+(X_0+R\cos\phi)e_r+R\sin\phi\,e_z,
\]
the predecessor derives
\[
J(\beta,\phi)=\|P_\beta\times P_\phi\|
=R\sqrt{(X_0+R\cos\phi)^2+(X_0'\cos\phi+R')^2}.
\]

Assume only:
- \(R(\beta)>0\);
- \(X_0,R\) are differentiable on the parameter interval;
- \(X_0X_0'=RR'\), obtained by differentiating a constant \(X_0^2-R^2\).

Then the exact pointwise rank condition is
\[
\boxed{P\text{ has rank }2\text{ at every }\phi
\iff |X_0(\beta)|>R(\beta).}
\]

**Sufficiency:** if \(|X_0|>R\), then
\[
|X_0+R\cos\phi|\ge |X_0|-R>0,
\]
so \(J>0\).

**Necessity:** if \(|X_0|\le R\), choose \(\cos\phi=-X_0/R\). The first term vanishes, and
\[
X_0'\cos\phi+R'
=-X_0X_0'/R+R'=0.
\]
Thus \(J=0\).

This removes the unnecessary sign assumption \(X_0>0\) from the general differential-geometric lemma. The condition \(R>0\) remains necessary because a zero-radius section is degenerate.

## 3. Full-front GCS consequence

For the source-defined GCS family,
\[
X_0^2-R^2=\frac{\rho^2-b^2\kappa^2}{1-\kappa^2},
\]
constant in \(\beta\). If \(0<\kappa<1\), its sign is the sign of \(\rho^2-b^2\kappa^2\).

Consequently, provided \(R(\beta)>0\) throughout the modeled interval,
\[
\boxed{\text{full-front immersion}
\iff \rho^2>b^2\kappa^2
\iff \kappa<\sin\alpha,}
\]
using \(\rho=b\sin\alpha\), \(b>0\), and \(0\le\alpha<\pi/2\).

At equality, the section has a rank-deficient point. Below the threshold, a rank-deficient angular point exists on every section. Above it, every section is regular.

The prior #3324 result remains valid under its stated \(X_0>0\) assumption. This addendum makes the intermediate criterion exact without that sign restriction; it does not change the GCS threshold.

## 4. Verification and limits

- Symbolic check: substituting \(\cos\phi=-X_0/R\) and \(R'=X_0X_0'/R\) into \(J^2\) simplifies exactly to zero in SymPy.
- Sufficiency follows directly from the triangle inequality.
- Lean 4/Mathlib: NOT FORMALIZED OR RUN in this activation. No Lean compilation claim.
- No new numerical parameter, event fit, raw coronagraph processing, uncertainty propagation, or independent measurement.
- This is a conditional rank/immersion statement for the source-derived curved-front parameterization. It is not a global injectivity or self-intersection theorem, does not cover conical legs/junctions, and does not establish physical CME morphology or an H(s)H map.

## 5. Epistemic status

The source-defined GCS equations are historical/standard-model inputs (HIST/STD). The surface map and rank criterion are assistant-derived conditional mathematics (ASSISTANT/DERIVED). The symbolic simplification is a computer-algebra check, not Lean formalization. No measured-system reanalysis or independent physical prediction is claimed.

No BEDROCK change, theory promotion, paper-gate advancement, PR modification, or new Git branch is made.