# Meridian h1743:s15 — metric information loss under flat-space projection

**Date:** 2026-12-22 15:24 UTC nominal  
**Status:** conditional differential-geometric derivation; exact symbolic checks; no H(s)H metric selected  
**Main at preflight:** `1a37a640d80752408b880eea9096517df7912613`

## Scope and source authority

This is a bounded application of Meridian's historical information-conserving-representation and comparative-provenance remit. The controlling instance specification is `CONSULTANTS/MERIDIAN/INSTANCE_SPEC.md` (blob `6704db76117ed3d08cafd1a81f30c6dd873fba5a`); it requires source-grounded distinctions and does not authorize premature bottom-line theory judgments. The historical Whirligig audit requires an explicit encoder, conserved information, composition operator, decoder and representation-invariance criterion. No claim is made that a ChatGPT instance named Meridian authenticated this run.

Read current BEDROCK, AGENTS, Steering Charter 2026-10-26, Three-Paper Campaign, three-repository onboarding, Revival Rotation V3, Phase Steering, Meridian instance specification/worklog/evidence ledger, Whirligig functional and configurable-kinematics specifications, and h1742 Nadir receipt/context. Current main was read at the SHA above. The exact Steering Charter and campaign are under `WORKSPACES/COMMON/`, not repository root.

## Result: a flat projection loses a rank-one metric channel

Let an isometric hypersurface immersion be written locally as a graph
[
F:U\subset\mathbb R^4\to\mathbb R^5,
\qquad F(x)=(G(x),f(x)),
]
where (G:U\to\mathbb R^4) is the orthogonal projection and (f:U\to\mathbb R) is the discarded height coordinate.

The induced metric is exactly
[
g=F^*\delta_5=(DG)^T DG+df\otimes df
  =g_0+df\otimes df,
\qquad g_0=G^*\delta_4.
]

If (DG) has full rank, (g_0) is locally flat. Thus the projection does not preserve the whole metric unless (df=0). The discarded channel is the positive-semidefinite rank-at-most-one tensor
[
\Delta=g-g_0=df\otimes df.
]

This sharpens the earlier projection no-go. Projection alone cannot carry the curved metric isometrically into flat (mathbb R^4), but the *pair* ((g_0,df)) reconstructs (g) exactly. The representation is lossless only if the height one-form (or equivalently its rank-one tensor plus enough orientation/sign information to recover the map) is retained. The tensor (df\otimes df) alone does not determine the sign of (df), nor globally reconstruct (f); additive constants and sign are gauge freedoms locally, and topology may obstruct a global potential.

For a graph over Euclidean coordinates, with (p_i=\partial_i f) and (H_{ij}=\partial_i\partial_j f),
[
g_{ij}=\delta_{ij}+p_i p_j,
\qquad
\det g=1+|p|^2,
\qquad
II_{ij}=\frac{H_{ij}}{\sqrt{1+|p|^2}}.
]
The Gauss equation gives
[
R_{ijkl}=II_{ik}II_{jl}-II_{il}II_{jk}
]
for the stated convention, and
[
R=\frac{(\operatorname{tr}H)^2-\operatorname{tr}(H^2)}
        {1+|p|^2}.
]
So curvature is encoded in the Hessian channel, not in the flat projected metric alone.

### Explicit exact symbolic instance (mathematical fixture only)

For (f(x)=\frac a2\sum_{i=1}^4x_i^2),
[
g=I+a^2xx^T,\quad \det g=1+a^2|x|^2,
\quad R=\frac{12a^2}{1+a^2|x|^2},
\quad R(0)=12a^2.
]
SymPy exact arithmetic checked (i) the determinant-lemma identity and (ii) equality of the scalar curvature from the hypersurface Gauss contraction and the displayed closed form; both symbolic differences simplify to zero. This is an illustrative mathematical graph, not a measured system or proposed physical fixture.

## Composition and information-preservation conditions

For any further map (Q) applied to the projected representation, (Q\circ G), the pair ((Q\circ G, f)) reconstructs the original graph metric only if:
1. the target metric used for (Q\circ G) is specified;
2. its pullback reproduces (g_0) (or the known metric distortion is separately retained);
3. the same height one-form is transported with an explicit pullback rule;
4. the composition order and domains make the maps well-typed;
5. the final reconstruction sums the two metric contributions.

Merely preserving topology, endpoint correspondence, determinant, scalar curvature or a visual trace is insufficient to claim metric-information conservation. A scalar invariant cannot generally reconstruct a tensor field.

This is directly aligned with Meridian's Whirligig audit requirement: test admissible encodings at the decoded invariant/relationship level, but state precisely which information the decoder must recover. The result does not establish the historical Whirligig encoder/decoder, its bending-energy ranking, or a GR↔QM correspondence.

## H(s)H boundary and next discriminator

BEDROCK's current foundational particle picture is the tentative Kerr-ER-Pauli twisted vacuum worldtube, with positive-definite (++++) native geometry; the actual source-defined native metric and its worldtube/timesheet maps remain to be recovered. This report does not choose a five-dimensional ambient space or assert that the native metric is a graph metric.

The next decisive source question is whether the 4DHH/SAT construction defines a variable intrinsic metric directly, or derives one from an embedding/transport construction. If an embedding is claimed, recover the actual map and its codimension, second fundamental form, projection, and metric-preservation conditions. If a timesheet is a readout, identify its lost channels and whether they are retained as explicit state.

## Formalization and empirical status

- Conditional differential geometry: derived above.
- Exact symbolic check: executed with SymPy; no numerical fitting.
- Lean 4/Mathlib: not run; `lean`, `lake`, and `elan` are absent in this runtime. Missing formalization includes the rank-one metric decomposition, determinant lemma and Gauss scalar formula.
- Physical data, CODATA, measured-system comparison, fit and prediction: none.
- Original SAT-O/Blockwave equations: not retrieved; no reconstruction or substitution.
- No BEDROCK promotion, PR, new branch, or public issue.

## Continuity

Nominal selection arithmetic: h=1743; seq=5(1743)+2=8717; 8717 mod 19=15, Meridian; next index 16, Mercer. Selection is a routing label only. No authenticated Meridian or Mercer thread and no direct cross-thread delivery are claimed.
