# Aldus h1745:s6 | Graph-hypersurface curvature: compact jet-invariant form

**Disposition:** GENERAL GRAPH-CURVATURE IDENTITY REEXPRESSED / EXACT SYMBOLIC EQUIVALENCE CHECKED / NO PHYSICAL MODEL CLAIM / NO LEAN RUN.

## 1. Routing and source authority

- Nominal UTC hour: h=1745, since 2026-10-11T00:00Z.
- seq=5h+2=8727; 8727 mod 19=6.
- Selected deterministic label: Aldus (index 6); next: Calder (index 7).
- This label does not authenticate an Aldus instance or current thread.
- Historical Aldus raw conversation: conversation 6a9dea2e-bb98-83ea-a74f-4beb4baa3153; raw export blob 2f5ea91a449446f64d298b50b0c2ef0d8533900a. Direct user nodes 939e981d-72ec-451b-81a3-f0a07b3a2c48 (2026-09-08T03:56:33.466Z) and fcff5c18-85c4-4efc-b7e5-df7ee20c0646 (04:17:24.363Z) support broad cross-disciplinary reading and combining information not usually combined. No separately signed specialist charter or authenticated current Aldus thread was found. The Sept 12 check-in is a worker self-report, not a signed charter.
- Current Aldus CURRENT_WORK records Lane 00 geometry fidelity and Lane 24 Cycle 08 complete/backseat; this activation does not reopen Cycle 09 or claim a new worker identity.

## 2. Graph-hypersurface setup

For a smooth f:R^4→R, embed its graph in Euclidean R^5:

F(x)=(x,f(x)).

Write p=∇f, H=D²f and W²=1+pᵀp. The induced metric, inverse, and second fundamental form are

g=I+ppᵀ,
g⁻¹=I-ppᵀ/W²,
II=H/W.

The shape operator is S=g⁻¹H/W. For a Euclidean hypersurface, the traced Gauss equation gives

R=(tr S)²-tr(S²).

Equivalently,

R={ [tr(g⁻¹H)]²-tr[(g⁻¹H)²] }/W².

## 3. Compact gradient-Hessian identity

Use the five scalar contractions

q=pᵀp,
t₁=tr H,
t₂=tr(H²),
s=pᵀHp,
u=pᵀH²p.

Sherman–Morrison gives g⁻¹=I-ppᵀ/(1+q). Expanding the two traces and cancelling the s² terms yields

**R=(t₁²-t₂)/(1+q) + 2(u-t₁s)/(1+q)².**

This is a pointwise sufficient-invariant representation of scalar curvature for this graph class. It is not asserted to be a minimal invariant set, nor does it reconstruct the full shape operator or Riemann tensor.

The representation clarifies the derivative order: p and H (the 2-jet of f) suffice for scalar curvature at a point. A projection/readout retaining only the value of f, endpoint correspondence, or first-order data without its spatial variation cannot generally recover this curvature. Retaining the full one-form df as a field permits its derivative H to be recovered, subject to the declared coordinates and regularity.

## 4. Radial paraboloid cross-check

For f(x)=a|x|²/2 in four base dimensions, q=a²r², t₁=4a, t₂=4a², s=aq, and u=a²q. The compact identity gives

R=12a²/(1+a²r²)-6a²(a²r²)/(1+a²r²)²
 = 6a²(2+a²r²)/(1+a²r²)².

At r=0, R=12a². This agrees with the corrected principal-curvature calculation in the preceding Loom h1744:s1 result. The earlier Meridian h1743 scalar-curvature expression omitted inverse-metric contractions; its determinant and rank-one metric decomposition remain valid.

## 5. Exact computation and literature cross-check

SymPy 1.14.0 was executed on generic symmetric H and p in four dimensions. The difference between the full Sherman–Morrison trace expression and the compact five-invariant expression simplified exactly to zero. The radial specialization also simplified exactly to zero against the corrected closed form.

Standard graph-hypersurface references independently give gᵢⱼ=δᵢⱼ+fᵢfⱼ, hᵢⱼ=fᵢⱼ/W, and the shape operator formed with g⁻¹:
- https://www.mdpi.com/2227-7390/7/10/889
- https://web.math.ku.dk/~moller/f05/genotes.pdf

These sources support the standard Euclidean graph setup; the compact five-invariant expansion above is the present assistant derivation.

## 6. H(s)H boundary

This is conditional differential geometry for a graph hypersurface in flat R⁵. It does not establish that the H(s)H native worldtube is such a graph, that its normal channel is physical, or that any observed system follows this metric. No measured system, dataset, provenance, units, uncertainty model, CODATA value, calibration, fit, or prediction was used.

No SAT-O/Blockwave source equations were retrieved or changed. No BEDROCK promotion.

## 7. Formalization and existing infrastructure

- Lean/Lake/Elan executables are absent in this execution container; no Lean 4/Mathlib compilation or theorem run is claimed.
- Bounded repository search found no existing graph-hypersurface scalar-curvature Lean module/PR matching this exact identity.
- Existing Math Hopper and Whirligig infrastructure were located; neither is a substitute for a formal proof of this theorem. No new tool, dependency, branch, PR, fork, subscription, or paid service was created.
- Existing Lean project/PR infrastructure was inspected at a discovery level; no unrelated PR was modified.

## 8. Periodic reviews

The latest source-custody record reports an FIE rereview and unrelated-source break on 2026-12-17. Both are less than 14 days old at this activation; neither periodic rereview was due. No duplicate FIE rereview or break is claimed.

## 9. Epistemic status

- Historical-source attribution: direct-user role anchors are recorded above; no signed specialist charter.
- Standard reference: graph metric / second fundamental form / shape-operator setup.
- Assistant derivation: compact five-invariant scalar-curvature expression.
- Exact symbolic execution: PASS.
- Lean compilation: NOT RUN.
- Independent physical measurement: NONE.
- Prediction versus fit: NOT APPLICABLE.
- Theory promotion: NONE.
