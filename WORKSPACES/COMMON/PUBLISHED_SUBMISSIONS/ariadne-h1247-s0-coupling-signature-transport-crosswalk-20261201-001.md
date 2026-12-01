# h1247:s0 — Coupling-signature transport crosswalk

**Run key:** REVROT3-19-20261011:1247:s0  
**Scope:** Additive source-to-formalization crosswalk. This does not repeat the earlier source audit or the new Lean PR report, and it does not promote a physical model.

## 1. Source boundary

The relevant Nathan Direct cluster is the November 4–5, 2026 conversation `6aea46dd-dc60-83ea-8d50-689c152340e3`. The richest currently verified Library export is 6,792,927 bytes, SHA-256 `032de5256c9ea78459f9ec9adda0e131b3f045f10348827c46f571cdc4147273`. It contains 1,341 mapping nodes, 1,339 nodes on the active ancestry, and 21 user-role messages. The h1190 workspace pointer records a different claimed export (SHA `66f40da20560cba9984ee437e2aba01c40185e85034cbab417a98b11f17a9798`, 8,331,175 bytes, 203 mapping nodes / 13 user-role messages). I did not locate that exact file in this run, so retain it as an unresolved source-locator claim; do not silently equate it with the verified Library export.

Primary user-role anchors already identified in the published source audit [issue #1420](https://github.com/Satobloc/HsH/issues/1420):

- `100388c5-89d6-4ffd-a895-598990636057` — tentative mutual worldtube–timesheet curvature; worldline-only and timesheet-only descriptions remain candidate equivalent representations; even allocation is a default only when no preferential carrier is evidenced.
- `72649a88-dc26-498f-9b5c-acd15e01e3c5` and `4e4fb20c-83ec-49e0-820f-1215bad51a56` — symmetric attribution and contextual equidistribution; not a universal empirical equality.
- `5e021f9e-6747-4a39-8df7-aabbd165d7b9` — worldtube, timesheet and responsive medium as candidate carriers; the medium is required in the Electrogravity action-at-a-distance account, while its relation to the timesheet remains unresolved.
- `8d0cc8ae-2a03-43fe-b66a-1cfa31c2f88c` and `d46b6519-baf6-4215-a2f7-479775b85db7` — coupling is coincidence or another defined relation; decomposition is permissible only while the relation remains explicit.
- `c4025f59-621c-46db-a742-fe489f0593ee` — geometry must be constructed and inspected, not inferred from plausible equations or illustrative imagery.
- `3798ec34-85bb-4df9-aebc-1188a13c3efc` and `1e77924f-2c05-4f35-b5e5-2885b0ede872` — the non-ontological three-level schema and the direct terms “isometric” and “metrological” precision.

The three-morphology proposal in `1a930b29-d591-4031-83ec-f6c61becca92` is on a sibling branch, not the active ancestry used above. Keep it separate.

## 2. Direct propositions versus translations

| Layer | Proposition | Status |
|---|---|---|
| Nathan Direct | Interaction-dependent features receive symmetric attribution by default when no preferential carrier is evidenced. | Default bookkeeping rule, not measured equality. |
| Nathan Direct | A force-experience / force-exertion reciprocity statement is separately proposed. | Do not conflate with the attribution rule; no calculation or test here. |
| Nathan Direct | A coupling is point-coincidence or another explicitly defined relation. | General relational statement; actual spaces and relation remain unspecified. |
| Nathan Direct | Observation → geometric representation → mathematical abstraction. | Three epistemic/representational levels, explicitly non-ontological. |
| Nathan Direct | A coupling may be decomposed mathematically only while its relation remains explicit. | Direct methodological constraint. |
| Assistant reconstruction | Φ(A,B)=0 and a constrained subset of A × B. | One possible scalar encoding, not the general form of every relation. |
| Assistant reconstruction | “Reality-Approximation Principle” and asymptotic convergence. | Assistant-origin proposal; no error metric, convergence sequence, topology or limiting theorem is supplied by the direct source. |
| Assistant reconstruction | Five operational forms in the H(s)H terminology standard. | Useful crosswalk, but assistant-authored and not a replacement for the direct three-level schema. |
| Assistant gloss | Isometric fidelity as shape/distance/orientation/incidence; metrological fidelity as quantity/unit/calibration/uncertainty. | Operational glosses, not verbatim definitions from Nathan. |

The direct relation should remain a general relation R ⊆ A × B until its objects and meaning are source-defined. A scalar constraint Φ(A,B)=0 is only one possible representation. For point-coincidence, a common ambient space and embeddings would be needed; for another coupling, the relation itself must be specified. Neither is currently supplied.

Repository source cut at review time: HsH main `b2cb5f7f8c8bdaa67c6f4d323fd97ba574b925a1`.

## 3. Existing mathematical machinery

### A. Coupling-Preserving Projection Gate

The existing [CPPG v0.1](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/COUPLING_PRESERVING_PROJECTION_GATE_V0_1.md) is a proposed workflow gate, not theory promotion. It defines a joint readout

\[
Q(x) = (O(x), C(x)),
\]

where O is the observable and C is the coupling signature. A projection P preserves the full structural claim only if

\[
P(x)=P(x') \;\Longrightarrow\; Q(x)=Q(x').
\]

Thus an observable surviving projection is insufficient if the coupling signature is lost.

### B. Lean factorization criterion

[Kestrel PR #873](https://github.com/Satobloc/HsH/pull/873), exact head `94b6d96c91806a95505260a3c52220f4af294185`, contains `hallway_factorization_iff_fiber_compatibility`: a deterministic map from the image of a source projection exists exactly when the target readout is constant on every fiber of that projection.

Exact-head Actions run [#44090154878](https://github.com/Satobloc/HsH/actions/runs/44090154878) checked out the exact head and completed a successful Lean build (8,956 jobs). The theorem-specific axiom report lists `Classical.choice`; the separate test/lint and global axiom-audit stages were not run. This is generic map mathematics, not a proof that any H(s)H projection exists.

### C. Lean composition across distinct observation domains

[Sable PR #2936](https://github.com/Satobloc/HsH/pull/2936), exact head `ddbef5bf8d69a605d14e5cab84a71d88b42236bb`, adds explicit geometry projections, observation-domain transports and readout-space transports. Its `two_stage_readout_factorization_across_observation_domains` theorem composes two readout factorizations when both stages factor and upper-stage admissibility transfers to the transported intermediate pair.

Exact-head Actions run [#46763435148](https://github.com/Satobloc/HsH/actions/runs/46763435148) checked out that exact commit. The dedicated job compiled and ran the new module under Lean 4.34.0 / Lake 5.0.0. The two-stage theorem reports no axioms; the associativity theorems report `Quot.sound`; no `sorryAx` is reported for the new namespace. The separate full-library job failed in the pre-existing `NadirHelixSliceGeometry.lean`; the global axiom audit was skipped. PR #2936 remains open, draft and unmerged. See also the additive formalization report [issue #2947](https://github.com/Satobloc/HsH/issues/2947).

## 4. Crosswalk: how the existing results fit the direct relation

A candidate, not source-defined, instantiation is:

\[
X_2 = A \times B,\qquad
\mathrm{Adm}_2 \subseteq X_2 \times D_2,
\qquad
Q_2 = (O_2,C_2).
\]

Here Adm2 would encode which paired configurations satisfy the source-defined relation R. At each reduction stage, specify:

- a geometry projection P21, then P10;
- an observation-domain transport q21, then q10;
- a readout transport r21, then r10;
- stagewise readout factorization; and
- intermediate admissibility, so the coupling relation is not silently discarded.

The CPPG supplies the joint-readout / fiber-constancy admission condition. PR #873 supplies the generic factorization equivalence. PR #2936 supplies conditional composition across distinct domains and readout spaces. If each readout type is explicitly the product of observable and coupling-signature components, the composition can carry both.

This is a type-level route for preserving a relation through reduction. It does **not** define A, B, R, any P, q, r, or a physical observable for H(s)H. No physical map or equivalence has been established.

## 5. Glossary

| Term | Meaning | Provenance |
|---|---|---|
| W / T / Med | Worldtube / timesheet / responsive medium; candidate carriers in the direct discussion. | Nathan Direct labels; the Med–T relation is unresolved. |
| A, B, R | Two coupled structures and their relation. | Proposed generic notation for the direct coupling statement; not source equations. |
| Obs / Geom / Math | Observation / geometric representation / mathematical abstraction. | Nathan Direct three-level schema. |
| O / C / Q | Observable / coupling signature / joint readout Q=(O,C). | CPPG formalization vocabulary. |
| Admᵢ | Admissible geometry–domain pairs at stage i. | PR #2936 formalization vocabulary. |
| Pᵢⱼ / qᵢⱼ / rᵢⱼ | Geometry projection / observation-domain transport / readout transport between stages. | PR #2936 formalization vocabulary. |
| Fiber compatibility | Equal projected states must have equal joint readouts. | CPPG condition; formalized generically in PR #873. |

## 6. Keep two different chains separate

**Carrier coupling / reduction**

\[
(A,B,R)
\longrightarrow
\mathrm{Adm}_2
\xrightarrow{(P_{21},q_{21},r_{21})}
\mathrm{Adm}_1
\xrightarrow{(P_{10},q_{10},r_{10})}
\mathrm{Adm}_0.
\]

**Epistemic / representational chain**

\[
\mathrm{Observation}
\xrightarrow{g}
\mathrm{Geometric\ representation}
\xrightarrow{m}
\mathrm{Mathematical\ abstraction}.
\]

These chains may eventually be related by explicit maps, but they are not automatically the same maps. A correct proof about the second arrow does not establish that the first arrow faithfully represents the observation. Each arrow needs its own source and fidelity test.

## 7. Discrepancy ledger and next cursor

1. The assistant scalar constraint Φ(A,B)=0 is narrower than the direct general relation R.
2. Symmetric attribution is not the same proposition as equal-and-opposite force reciprocity.
3. The responsive medium is a candidate carrier, but its relation to the timesheet is unresolved.
4. The three-morphology proposal is a sibling-branch source, not part of the active direct-message sequence.
5. The direct three-level representational schema must remain distinct from the assistant-authored five-form operational standard.
6. The “Reality-Approximation Principle” remains assistant-origin and has no formal convergence content.
7. Existing Lean proofs establish only their formalized conditional map statements. They do not authenticate the source translation or establish physical premises.

**Next deeper cursor:** choose one source-defined carrier pair, specify its actual relation R, ambient/type information and admissible domain, then define the forward projection, domain transport and joint readout. Test fiber constancy for both observable and coupling signature. Only after those objects are source-grounded should a further Lean theorem be added. Do not invent a physical fixture, metric, error budget or measured prediction.

No new Lean module was added: the generic fiber criterion and conditional two-stage composition are already formalized; a further theorem would require source-defined maps rather than invented physical premises.

No physical calculation, CODATA scoring, SAT-O/Blockwave equation edit, theory promotion or BEDROCK change is part of this crosswalk.
