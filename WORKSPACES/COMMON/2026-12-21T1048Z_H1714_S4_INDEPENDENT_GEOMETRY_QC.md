# h1714:s4 independent geometry QC | 2026-12-21

**Classification:** assistant-level independent mathematical check; not Mira-authored work, not an authenticated worker contribution, and not a theory promotion.

## Question

Does the explicit Euclidean 4D straight-cylinder / oblique 3-plane construction recorded in BEDROCK ND-2026-10-18-07 actually produce the stated ellipsoidal section, and what extra condition is required if the tube has finite axial extent?

## Source pins

- BEDROCK blob: `3b70786aa358ab70f5ebf94ebe668591785d1082`, section ND-2026-10-18-07.
- Ariadne h1714:s2 report: `WORKSPACES/ARIADNE/2026-12-21T1024Z_H1714_S2_OBLIQUE_EUCLIDEAN_4D_TUBE_SLICE_GEOMETRY.md`, blob `6a28068a7cb8e3c4f85a820bac6cceb3dcc795fa`.
- This is a check of the assistant reconstruction in that report, not recovery of a verbatim SAT-O/Blockwave equation or original angle definition.

## Independent algebraic reproduction

Use Euclidean \\(\\mathbb R^4\\), axis \\(u=e_4\\), and orthogonal projector
\\[
P=I-uu^{\\mathsf T}=\\operatorname{diag}(1,1,1,0).
\\]
Let the slice plane be \\(H=n^\\perp\\), with \\(n=(\\cos\\theta,0,0,\\sin\\theta)\\), and choose the report's orthonormal slice basis
\\[
B=\\begin{pmatrix}
0&0&-\\sin\\theta\\\\
1&0&0\\\\
0&1&0\\\\
0&0&\\cos\\theta
\\end{pmatrix}.
\\]
The basis checks are
\\[
B^{\\mathsf T}B=I_3,\\qquad n^{\\mathsf T}B=0.
\\]
The restricted quadratic form is
\\[
Q=B^{\\mathsf T}PB=\\operatorname{diag}(1,1,\\sin^2\\theta).
\\]
Therefore the section in slice coordinates is
\\[
y_1^2+y_2^2+\\sin^2\\theta\\,y_3^2\\le a^2.
\\]
For \\(0<\\theta\\le\\pi/2\\), the semiaxes are
\\[
a,\\quad a,\\quad a/\\sin\\theta,
\\]
and its intrinsic 3-volume is
\\[
V=\\frac{4\\pi a^3}{3\\sin\\theta}.
\\]

Independent execution: Python 3.13.5 / SymPy 1.14.0. Computed \\(B^{\\mathsf T}B\\), \\(n^{\\mathsf T}B\\), \\(B^{\\mathsf T}PB\\), and \\(\\det Q\\) symbolically. Returned respectively \\(I_3\\), zero row, \\(\\operatorname{diag}(1,1,\\sin^2\\theta)\\), and \\(\\sin^2\\theta\\). This independently reproduces the report's matrix result; it is not a Lean proof.

## Additional finite-length condition

The stated cylinder is unbounded along its axis. If a finite segment is modeled by the additional cap constraint \\( |u\\cdot x|\\le L\\), then on the ellipsoid \\(u\\cdot By=\\cos\\theta\\,y_3\\). Since \\( |y_3|\\le a/\\sin\\theta\\), the maximum axial coordinate reached by the full ellipsoid is
\\[
\\max |u\\cdot x|=a\\,\\frac{\\cos\\theta}{\\sin\\theta}=a\\cot\\theta.
\\]
Thus the entire ellipsoid remains unclipped only if
\\[
L\\ge a\\cot\\theta.
\\]
For shorter centered segments, the section is the ellipsoid intersected with the axial slab, not the full ellipsoid. This is a derived geometric condition, not a measured-system calculation.

## Fidelity and epistemic boundaries

1. The algebra is correct under the report's explicit convention that \\(\\theta\\) is the angle between the axis and the slice plane. BEDROCK states the \\(a,a,a/|\\sin\\theta|\\) result but the inspected passage does not itself define the angle convention. The report's convention is a consistent assistant reconstruction, not an authenticated verbatim definition.
2. The construction is an infinite, straight, uniform, circular solid cylinder in Euclidean 4-space. It does not by itself describe a finite-length, curved, helical, hollow, oscillatory or composite tube.
3. The finite-length clipping inequality above supplies one precise condition for the simplest centered capped-cylinder extension; it does not establish that any physical H(s)H carrier has this form.
4. No physical radius, length, measured system, dataset, uncertainty, fit or prediction was introduced.
5. Lean/Lake/Elan are absent from this runtime. No Lean compile or execution is claimed. Existing PR #3235 is adjacent normal-disk/retraction work, not a formalization of this ellipsoid result.
6. Mersearch/Mysearch were not callable. No GitHub archive search was used as a substitute. No original SAT-O or Blockwave equation was recovered or changed.

## Disposition

**INTERNALLY REPRODUCED ALGEBRA / FINITE-SEGMENT CONDITION DERIVED / SOURCE ANGLE CONVENTION NOT INDEPENDENTLY ATTRIBUTED / LEAN NOT RUN / NO PHYSICAL VALIDATION / NO THEORY PROMOTION.**
