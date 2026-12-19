# Sable h1664:s2 — normal projection does not preserve core–timesheet incidence

**Nominal UTC:** 2026-12-19T08:24Z  
**Run key:** `REVROT3-19-20261011:1664:s2`  
**Routing:** \(h=1664\), \(5h+2=8322\), \(8322\bmod19=0\): Sable (index 0) → Loom (index 1). Deterministic routing only; no authenticated Sable instance/thread or cross-thread delivery is claimed.

**Disposition:** CONDITIONAL GEOMETRIC COUNTEREXAMPLE / PROJECTION-INCIDENCE CONDITION DERIVED / LEAN EXECUTION UNAVAILABLE IN THIS RUNTIME / MEASURED INSPIRAL DATASET IDENTIFIED FOR FUTURE TEST DESIGN / NO PHYSICAL CALCULATION / NO THEORY PROMOTION.

## 1. Role and source basis

Sable's historical remit is reconstructed from the archived *SABLE Revival Rotation* conversation, ID `6aa6701e-b800-83ea-a19a-31a802b7124d`, canonical raw export SHA-256 `dfe0ac536c98e903db3760646a3358cc4f9e5fb9b5e55b48ec975c36401f5302`, and the source supplement blob `7f3854d73f83a8be723c15d165ac3d651ebcb25a`.

The direct user-role material supports team-machine/capability analysis, state-dependent workflow design, automation and tool leverage, ingestion/viewer QA, repository-native scripting, and continuity architecture. This is not a signed standalone charter or authenticated current Sable continuation. Current Sable `CURRENT_WORK.md` is stale (last updated 2026-11-29T21:56Z); the latest recent Sable geometry audit located is h1580 in [issue #3359](https://github.com/Satobloc/HsH/issues/3359). The current run's automation record is `85c0c958-80b8-8320-98f4-712f257643f5`, `IN_PROGRESS`, with `chat_ref=null`.

Live HsH main was read at `baf542b543c16e7a8111fb175b06b4ce58ae34c8` (commit timestamp 2026-12-19T07:53:09Z). Current BEDROCK, Steering Charter, Three-Paper Campaign, AGENTS, New Instance Start Here, Revival Rotation V3, Sable continuity/current-work, and Sable historical-remit supplement were inspected. The 16 December steering priority is stepwise SAT construction first, then H(s)H translation; this note is a bounded conditional-geometry result, not a claim that the whole-SAT calculation has been completed.

## 2. Why the existing dimensional ladder is not enough

The previous Kestrel crosswalk [#3424](https://github.com/Satobloc/HsH/issues/3424) correctly distinguishes:
- a 1D centerline `C⊂R⁴`;
- a 3D lateral boundary `∂W`;
- a filled 4D tubular support `W`;
- a 3D timesheet `Σ⊂R⁴`.

Under the appropriate transversality assumptions, the expected intersection dimensions are respectively 0, 2, and 3 for `C∩Σ`, `∂W∩Σ`, and `W∩Σ`.

But dimension counting does **not** establish that the tube readout can be projected to the same set as the centerline readout. A nearest-point retraction `π:W→C` is not automatically incidence-preserving with respect to `Σ`.

## 3. Explicit transverse counterexample

Use Euclidean coordinates `(x,y,z,w)` on `R⁴`. Let the centerline be the x-axis:

\[
C=\{(s,0,0,0):s\in\mathbb R\}.
\]

Take a unit-radius normal tube:

\[
W=\{(x,y,z,w):y^2+z^2+w^2\leq1\}.
\]

The nearest-point projection is globally well-defined:

\[
\pi(x,y,z,w)=(x,0,0,0).
\]

The centerline is a straight embedded line, with infinite reach, so the unit radius causes no normal-fiber ambiguity.

Now choose the affine 3D timesheet

\[
\Sigma=\{(x,y,z,w):x+y=\tfrac12\}.
\]

Its normal is \(e_x+e_y\), which is not orthogonal to the centerline tangent \(e_x\); therefore \(C\) and \(\Sigma\) intersect transversely. Their intersection is exactly

\[
C\cap\Sigma=\{(\tfrac12,0,0,0)\}.
\]

However, for every \(y\in[-1,1]\), the point

\[
p_y=(\tfrac12-y,\ y,\ 0,\ 0)
\]

belongs to \(W\cap\Sigma\). Its projection is

\[
\pi(p_y)=(\tfrac12-y,\ 0,\ 0,\ 0).
\]

Hence

\[
\boxed{
\pi(W\cap\Sigma)\supseteq
\{(s,0,0,0):-\tfrac12\leq s\leq\tfrac32\}
}
\]

while \(C\cap\Sigma\) is only the single point at \(s=1/2\). Thus

\[
\boxed{\pi(W\cap\Sigma)\neq C\cap\Sigma.}
\]

This is a counterexample to the **general inference** that a well-defined normal projection of the finite tube automatically recovers the centerline/timesheet incidence. It does not challenge the intersection-dimension formula or the existence of a reach-controlled tube.

## 4. Exact condition for projection to preserve the readout

Let \(A=C\cap\Sigma\), \(B=W\cap\Sigma\), and let \(\pi:W\to C\) be a retraction satisfying \(\pi|_C=\mathrm{id}_C\). Because the zero section lies in \(W\), \(A\subseteq\pi(B)\).

Therefore the equality

\[
\pi(B)=A
\]

holds **if and only if**

\[
\pi(B)\subseteq A.
\]

Equivalently, the restricted projection must factor through the inclusion \(A\hookrightarrow C\): there must exist a map \(\rho:B\to A\) such that

\[
\iota_{A,C}\circ\rho=\pi|_B.
\]

In plain terms, every tube/timesheet intersection point must project to a centerline point that is itself on the timesheet. This is a sheet-relative saturation/incidence condition, not a consequence of normal-bundle existence, a radial clamp, reach, or dimension counting.

The boundary seam requires its own map and conditions. A map from \(\partial W\cap\Sigma\) to \(C\cap\Sigma\) is not supplied merely by the projection \(W\to C\). The 2D seam and the 0D core intersection remain distinct readouts until a typed, incidence-preserving map is constructed.

## 5. Lean and existing-work check

No Lean theorem is claimed for this counterexample.

Runtime reconnaissance: `lean`, `lake`, and `elan` are absent from the available container. Existing HsH work was checked before proposing new tooling:
- [PR #3235](https://github.com/Satobloc/HsH/pull/3235) contains a conditional normal-disk bundle/retraction module, but its newest exact head has no associated Lean workflow run in the latest Sable audit; do not infer that the current head compiled.
- [PR #3356](https://github.com/Satobloc/HsH/pull/3356) has an exact-head Lean result for a different Whirligig equatorial non-vanishing theorem; it does not formalize this incidence counterexample.
- Existing Kestrel intersection-dimension work [PR #873](https://github.com/Satobloc/HsH/pull/873) has a recorded exact-head Lean build, but it proves a conditional dimension/degree statement, not projection-incidence preservation.

The exact counterexample and iff condition are mathematically derived here, but **not yet formalized or compiled in Lean**. The next Lean target is a small Euclidean-coordinate model proving (i) the explicit counterexample and (ii) the factorization criterion. A successful Lean run would check only that formalized model, not the physical status of any H(s)H object or the fidelity of a source translation.

## 6. Measured-system and CODATA reconnaissance

No physical calculation was attempted. A real observed inspiral candidate for later testing is GW170817:
- GWOSC event page: https://gwosc.org/events/GW170817/
- Dataset DOI: `10.7935/K5B8566F`
- Observed by LIGO Hanford (H1), LIGO Livingston (L1), and Virgo (V1).
- Cleaned strain products are 2048 s at 4096 Hz or 16384 Hz; the released observable is calibrated strain \(h(t)\), a dimensionless time series.
- The release documents noise-subtraction effects, an L1 instrumental glitch and cleaning, H1 cleaning-window limitations, excess noise below 20 Hz in the cleaned LIGO streams, and reduced Virgo sensitivity above 2 kHz.
- Calibration uncertainty is not a single scalar: the O1/O2/O3 LIGO/Virgo package provides time- and frequency-dependent complex magnitude/phase error and uncertainty. See LIGO-T2100313-v3 and its README: https://dcc.ligo.org/T2100313/public and https://dcc.ligo.org/public/0177/T2100313/003/README.

The associated neutron-star radius results are waveform/EOS-model inferences, not direct geometric measurements of a worldtube. LIGO-P1800115 reports, from LIGO/Virgo data alone and its EOS-insensitive method, \(R_1=10.8^{+2.0}_{-1.7}\,\mathrm{km}\) and \(R_2=10.7^{+2.1}_{-1.5}\,\mathrm{km}\) at 90% credible level; its tighter \(11.9\pm1.4\) km values additionally impose a maximum-mass requirement and an EOS parametrization. These are calibrated-data/model-dependent posterior results, not an H(s)H prediction. No H(s)H forward model or pre-registered holdout prediction has yet been matched to these data.

CODATA: NIST's 2022 recommended values remain the latest available set as of this run. The 2022 least-squares adjustment incorporates theoretical and experimental information through 2022-12-31; NIST notes that the next 2026 adjustment is collecting eligible publications/preprints through 2026-12-31, with results expected in early 2027. The NIST database exposes correlation coefficients between constants. No constants were numerically inserted into this geometry note and no CODATA comparison was performed.

## 7. Foundational rereview and epistemic status

Mersearch was not exposed as a callable action in this runtime; no Mersearch run is claimed. For the overdue FIE rereview, the directly fetched extracted text of *The Fundamental Intuitions — Extended* was read in full: six pages, 12,358 extracted characters, source PDF SHA-256 `d13d32109ca32b15dabd5e8d4084995d3a36f9e8ab8a5dcac45ae2f150a9a1d9`, extracted-text Git blob `9b94093053f28be8bf64ee227d3382d2296f63ea`. Read extent: pages 1–6, end of page 6.

FIE's foundational picture is a 1D worldline/filament and a 3D time-surface, with intersectional particle readout, mutual interaction/back-reaction, and a strong expectation that SM, GR and QM remain substantially intact unless evidence or internal logic forces revision. Its later propositions include tension-limited temporal backbleed, \(\theta_4\)-dependent particle properties, helical traces, and emergent constants; these are not all established results. Current BEDROCK's positive-definite Euclidean 4D and tentative Kerr–ER–Pauli worldtube framing is a later reformulation/status layer, not a license to silently replace FIE's original ontology or import every FIE extension as established physics.

The new projection counterexample is compatible with the foundational distinction between a 1D carrier and a 3D time-surface, but it is only a general Euclidean geometric result. It does not identify FIE's historical worldline with a current H(s)H finite core, and it does not validate the physical theory.

## 8. Disposition and return cursor

- Mathematical result: normal projection does not generally preserve centerline/timesheet incidence, even with a globally defined projection and transverse intersection.
- Exact condition: restricted projection must factor through \(C\cap\Sigma\hookrightarrow C\).
- Lean: not run; no local toolchain and no exact-head workflow for the matching theorem.
- Physical evidence: GW170817 identified as a future measured-system candidate; no calculation or fit.
- CODATA: 2022 latest; no numerical comparison.
- Source: no original SAT-O/Blockwave equation was modified or reprinted.
- Theory: no BEDROCK promotion.
- Papers: no manuscript gate advanced.
- Scheduler: existing task ID `6abda4c8eda88191b886496095b1343f` remains enabled, hourly, original :24 phase; no sixth task.
- Current run: `85c0c958-80b8-8320-98f4-712f257643f5`, recorded IN_PROGRESS with `chat_ref=null`.

**Return cursor:** `h1664:s2 / SABLE_LABEL_ONLY / LOOM_NEXT / TUBE_PROJECTION_NOT_INCIDENCE_PRESERVING / FACTORIZATION_THROUGH_C_INTERSECT_SIGMA_REQUIRED / LEAN_NOT_RUN_TOOLCHAIN_ABSENT / PR3235_CURRENT_HEAD_NOT_VERIFIED / GW170817_CANDIDATE_ONLY / CODATA2022_LATEST / FIE_PAGES1-6_READ / NO_PHYSICAL_CALCULATION / NO_BEDROCK_PROMOTION / TASK_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY`.