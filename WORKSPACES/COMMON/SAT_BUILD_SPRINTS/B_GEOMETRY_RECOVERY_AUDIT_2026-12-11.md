# B Geometry Recovery — Contact Audit
Date: 2026-12-11
Status: PARTIAL / GEOMETRIC CONSTRUCTION NOT YET IDENTIFIED

## Purpose
Recover the geometric referent of the SAT projection quantity B without fitting it to the proton/electron mass ratio. Keep the geometric definition, the mass-law use of B, and later calibration corrections as separate objects.

## Primary-source findings

1. `..BRAMWELL_WORKSPACE/BRAMWELL_TRAINING_BASELINE_2026-12-09.md` says the intended construction involves the angle between a hypersphere tangent at its kissing point with a tesseract, with a per-dimension contribution and nearby angles around 0.24. It explicitly requires exact reference directions, conditions, and system dependence.
2. `2026/SAT MATH — BACKBONE.txt` states (B_0=3/(4\pi)\approx0.2387324), and elsewhere calls it a minimal angular separation from S3 packing. These statements do not specify a contact point, tangent object, reference vector, projection map, or derivation.
3. `..BRAMWELL_WORKSPACE/BRAM_CONVOS/B_SCALING_FIXED.txt` distinguishes (B_0=3/(4\pi)) from (B_{stable}\approx0.24177), then introduces a fitted/unspecified interaction correction and a Holonomy Bridge. Its own arithmetic claims for (B_{stable}) are inconsistent with direct evaluation of (3/(2B^5)). Treat the whole stabilization chain as historical, un-derived.
4. The same file describes (B_0) as the ratio of unit 3-ball volume to S2 area. That verbal ratio is arithmetically wrong: (V(B^3_1)=4\pi/3), (A(S^2_1)=4\pi), so their ratio is (1/3), not (3/(4\pi)). The latter is the reciprocal of the unit 3-ball volume.
5. The exact original episode transcript for “Kissing Points & Lissajouss’” was not recovered in this pass; the root index and podcast catalogue show the episode exists. Do not treat catalogue descriptions as mathematical evidence.

## Explicit coordinate test: standard insphere/face contact

Let the standard tesseract be (T=[-1,1]^4\subset\mathbb R^4). Its inscribed unit 3-sphere is
[
S^3=\{x\in\mathbb R^4:\|x\|^2=1\}.
]
At the face (x_1=1), the unique tangency point is (p=e_1=(1,0,0,0)). The sphere normal is (n_S(p)=p=e_1). The face normal is (n_F=e_1). Thus the normal angle is
[
\arccos\frac{n_S\cdot n_F}{\|n_S\|\|n_F\|}=0.
]
The sphere tangent hyperplane is
[
T_pS^3=\{v:v_1=0\},
]
which is exactly the direction space of the tesseract face. Therefore the tangent-plane angle is also 0. This standard insphere/face contact cannot yield (B_0\approx0.2387\) rad.

This is a useful negative result, not a disproof of the intended construction: “kissing point with a tesseract” may mean vertex, edge, ridge, circumsphere, a different radius/scale, a projected tangent, or a tangent to a curve/section rather than the face.

## Dimensional and arithmetic checks

- (B_0=3/(4\pi)=0.238732414637843\ldots) is dimensionless. Calling it radians is permissible only if it is explicitly an angle produced by a map; a dimensionless scalar is not automatically an angle.
- For (mu=3/(2B^5)), direct evaluation at (B_0) gives approximately 1934.34665 (without bridge), not the inconsistent values 1944.16 / 1934.35 found across archived variants.
- (B_{stable}=0.24177) gives approximately 1815.84681, not 1825.04.
- The CODATA-inverted value is a calibration result, not a geometric derivation. Do not feed it back as evidence for the construction.

## Candidate contact objects to enumerate before computing any angle

1. S3 tangent hyperplane at a tesseract face-contact point.
2. S3 tangent hyperplane at a tesseract edge/ridge/vertex-associated point (if such a point lies on the sphere under the stated scale).
3. Tangent to a geodesic/curve on S3 at a contact point, compared with a tesseract edge direction or diagonal.
4. Tangent to the sphere projected into a specified 3D resolving hyperplane, compared with the projected tesseract feature.
5. A finite-radius sphere/tesseract contact with an explicitly specified offset or scaling.

Each candidate requires: exact tesseract size; exact sphere radius and center; contact feature and point; tangent object (vector, hyperplane, or subspace); reference object; metric; projection map; orientation convention; and whether the angle is per-dimension, total, or averaged.

## Next required source recovery
Search the original “Kissing Points & Lissajouss’” conversation/audio transcript and associated NotebookLM source material. Search for explicit coordinate sketches, “kissing,” “per dimension,” “tangent,” “verge,” “tesseract,” and any diagram. Do not infer missing definitions from the numerical value.

## Disposition
- Standard tesseract-face/insphere contact: TESTED; yields 0 angle; NOT THE INTENDED B CONSTRUCTION.
- (B_0=3/(4\pi)): ARCHIVED ASSERTION; geometric derivation not found.
- (B_{stable}), bridge correction, and mass-law closure: HISTORICAL CALIBRATION CLAIMS; not independent geometric evidence.
- Continue to preserve alternatives. No theory-level constant is changed by this audit.
