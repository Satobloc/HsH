# Workshop Relay h2000:s2 — reciprocal finite-core/worldtube–medium variation

**Nominal slot:** 2027-01-02T08:24:00Z  
**Actual invocation:** 2027-01-02T09:18:26Z (delayed start)  
**Routing:** \(h=2000\), \(seq=5h+2=10002\), \(10002\bmod19=8\): Hale (index 8) → Elias Kern (index 9). These are deterministic labels, not authenticated ChatGPT identities.  
**Participation:** assistant-level source-grounded reconstruction; no authenticated Hale thread or cross-thread delivery is claimed.

**Disposition:** RECIPROCAL SHAPE VARIATION DERIVED CONDITIONALLY / EXTENDS A07 WITHOUT REPLACING IT / STRESS IDENTITY SYMBOLICALLY CHECKED / LEAN NOT RUN / NO PHYSICAL FIT / NO THEORY PROMOTION.

## 1. Live controls and non-duplication

Live HsH `main` head observed: `a188d73ac646efc239ba3c7d1aeaba58579f9060`.

Read on live `main`:
- `BEDROCK.md`, blob `71db6ec1f917b0580072a824dd3922cc34c9dac6` (859 lines; relevant current-model, source-priority, real-data and geometry-first sections inspected).
- `AGENTS.md`, blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`.
- Steering Charter 2026-10-26, blob `a69832642d2ee1fd724f6fb614eda56b077d7470`.
- Three Paper Campaign, blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`.
- New Instance Start Here, blob `941c51abf7173c453e45f0369c2012f7700d4b91`.
- Three-repository onboarding, blob `3328ac3b8df531a7dc4c903ef20482304fdc9b97`.
- Revival Rotation V3, blob `50957d2df678cb04c94b7c4a89a737870c14b4db`; V4 not-found and thread-first routing controls were also consulted.
- Task branch graph, current main ref, open PR #3228, Hale continuity/CURRENT_WORK/INBOX/BOOT, Hale's 2026-09-12 check-in, Sable's REV-006 Hale reentry reconstruction, recent Hale and Calder receipts, and the optional Calder→Hale context packet.

Hale's 2026-09-12 check-in identifies external literature-landscape scanning, matched-period comparison, controls, scoring and statistical calibration. Sable's REV-006 is an assistant-maintained role reconstruction, not a signed Nathan-authored specialist charter. No standalone signed Hale charter or authenticated Hale thread was recovered. The current work is consistent with the historical evidence/calibration specialty, but does not claim historical-instance participation.

The live Steering Charter keeps stepwise SAT construction in natural units and \(w=ct\), followed by H(s)H conversion, as the overall priority. The Three Paper Campaign remains separate: P1 (Nov 9) overdue/frozen/Orson-owned; P2 (Nov 30) HOLD; P3 (Dec 14) incomplete. No paper gate was advanced.

The existing :24 task ID `6abda4c8eda88191bf23a6f2849e9a17` remains enabled with exact schedule `DTSTART;TZID=America/New_York:20261001T142400`, `RRULE:FREQ=HOURLY`, phase :24. No task, ID, schedule, phase or task count changed; no sixth task was created.

Existing adjacent work was read to avoid duplication:
- [#3596](https://github.com/Satobloc/HsH/issues/3596) derives the conditional A07 Euler–Lagrange equation for derivative-independent \(U\), but explicitly leaves frame/medium variation open.
- [#3358](https://github.com/Satobloc/HsH/issues/3358) derives the local Euclidean 4D tube metric and scalar Laplace–Beltrami operator.
- [#3281](https://github.com/Satobloc/HsH/issues/3281) distinguishes tube, boundary and timesheet dimensions and records the missing source-defined medium composition map.

This note adds the reciprocal shape/traction variation. It does not repeat the A07 first variation, derive A07's \(U\), or establish a physical coupling.

## 2. General embedded support and scalar-medium functional

Let \(\gamma(s)\subset\mathbb R^4\) be a regular unit-speed centerline with unit tangent \(t\) and orthonormal normal frame \(E_a(s)\), \(a=1,2,3\). Keep the transverse support \(K_s\subset N_s\gamma\) general. If its support dimension is \(q\), the associated worldtube support has dimension \(d=1+q\); \(q=3\) is a full three-dimensional normal core, while lower \(q\) describes a reduced sheet/support. No \(T^2\) cross-section is assumed.

Let \(X:U^d\to\mathbb R^4\) be a smooth embedding of the *medium support* actually coupled to the core, with induced metric
\[
g_{AB}=\partial_A X\cdot\partial_B X.
\]
The medium domain may be the core interior, its exterior, a timesheet, or another specified support. Those are different models; the choice is not supplied here. Let \(\Phi:U\to\mathbb R\) and take the generic Euclidean functional
\[
E_m[X,\Phi]=\int_U\sqrt g\,
\left[\frac a2 g^{AB}\partial_A\Phi\,\partial_B\Phi+V(\Phi)\right]d^dz,
\qquad a>0.
\]
This is a conditional test functional, not a recovered H(s)H constitutive law.

Varying \(\Phi\) gives
\[
\delta_\Phi E_m=
\int_U\sqrt g\,[-a\Delta_g\Phi+V'(\Phi)]\,\delta\Phi\,d^dz
+\int_{\partial U}a\,n^A\partial_A\Phi\,\delta\Phi\,d\Sigma.
\]
Thus the bulk equation is
\[
a\Delta_g\Phi=V'(\Phi).
\]
For \(V(\Phi)=a\Phi^2/(2\lambda^2)\), this becomes
\[
(\Delta_g-\lambda^{-2})\Phi=0.
\]
The lateral boundary condition is not fixed by this bulk equation: it is Dirichlet, natural Neumann, or a Robin/interface condition only after the boundary data and interaction functional are specified. With an interface term \(E_{\rm int}\), its variation supplies the corresponding boundary source.

## 3. Reciprocal shape derivative

Write
\[
\mathcal L=\frac a2|\nabla\Phi|_g^2+V(\Phi),\qquad
T^{AB}=\mathcal L g^{AB}-a\nabla^A\Phi\,\nabla^B\Phi.
\]
The metric variation under an embedding displacement \(Y=\delta X\) is
\[
\delta g_{AB}=\partial_A Y\cdot\partial_B X+
\partial_A X\cdot\partial_B Y.
\]
At fixed pulled-back \(\Phi\),
\[
\delta_X E_m=\frac12\int_U\sqrt g\,T^{AB}\delta g_{AB}\,d^dz
=\int_U\sqrt g\,T^{AB}\partial_A Y\cdot\partial_B X\,d^dz.
\]

The stress divergence identity is
\[
\nabla_A T^{AB}=(V'(\Phi)-a\Delta_g\Phi)\nabla^B\Phi,
\]
so it vanishes on solutions of the field equation. Integrating by parts then gives the conditional shape derivative
\[
\boxed{
\delta_X E_m=
\int_{\partial U}T^{AB}n_A\partial_BX\cdot Y\,d\Sigma
-\int_U\sqrt g\,T^{AB}\mathrm{II}_{AB}\cdot Y^\perp\,d^dz
}
\]
where \(\mathrm{II}_{AB}=(\nabla_A\partial_BX)^\perp\) is the second fundamental form. The boundary term is the Eshelby-type traction; for a two-sided interface, use the jump in traction from the two domains. Explicit interface energy and boundary-data variations must be added.

**Dimensional discriminator:** for a full-dimensional \(d=4\) medium region embedded in \(\mathbb R^4\), the normal bundle has rank zero and \(\mathrm{II}_{AB}=0\). Its reciprocal geometric force therefore enters through the moving boundary/interface traction, not a bulk curvature term. For \(d<4\), the normal second-fundamental-form term can survive. This is why a three-dimensional timesheet support and a four-dimensional tube volume cannot be silently treated as the same variational object.

If the medium occupies fixed ambient \(\mathbb R^4\) and couples to the tube only through a local \(E_{\rm int}[\gamma,E,K,\Phi]\), its bulk action has no moving-domain shape term: the reciprocal force then comes from \(\delta E_{\rm int}\). The moving-domain formula above applies only when the medium support/interface actually moves with the tube.

A local orthonormal tube chart may be written
\[
X(s,\rho)=\gamma(s)+\rho^aE_a(s),\qquad \rho\in K_s.
\]
On the lateral boundary, the induced displacement is
\[
Y_\Gamma=\delta\gamma+\rho^a\delta E_a+E_a\,\delta\rho^a.
\]
Consequently the centerline force is the \(s\)-wise integral of the interface traction over \(\partial K_s\); the frame torque is its first transverse moment; and \(\delta\rho\) supplies the cross-section shape work. A separate surface/core energy contributes its own boundary stress. None is numerically specified.

## 4. Frame gauge and the missing torque law

For a fixed centerline, a normal-frame rotation \(E\mapsto EG(s)\), \(G\in SO(3)\), changes the normal connection
\[
C=E^\top E'
\quad\longmapsto\quad
C^\star=G^\top CG+G^\top G'.
\]
For \(G=I+\eta+O(\eta^2)\), \(\eta\in\mathfrak{so}(3)\),
\[
\delta C=\eta'+[C,\eta].
\]
Thus \(C\) is a gauge connection; a bare \(\|C\|^2\) term is not invariant under arbitrary normal-frame gauge rotations. It requires a physical material marking, gauge choice, or an invariant derivative/holonomy construction.

For an isotropic \(K_s\) and isotropic scalar medium, a pure rotation of the normal labels changes no physical configuration: the frame variation is gauge and supplies no observable torque. A frame torque requires anisotropic support, material marking, an external relational direction, or a nontrivial global return/holonomy condition. The current action does not select one.

## 5. Coupled stationarity system and limits

A minimally honest coupled functional is
\[
E=E_{\rm line}[\gamma,E]+E_{\rm core}[\gamma,E,K]
+E_m[X,\Phi]+E_{\rm int}[\gamma,E,K,\Phi,\Sigma]+E_\Sigma[\Sigma].
\]
Its stationarity conditions are
\[
\frac{\delta E}{\delta\gamma}=0,\qquad
\frac{\delta E}{\delta E_a}=0,\qquad
\frac{\delta E}{\delta K}=0,\qquad
\frac{\delta E}{\delta\Phi}=0,\qquad
\frac{\delta E}{\delta\Sigma}=0.
\]
This is a dependency architecture, not a closed model: \(E_{\rm core}\), \(E_{\rm int}\), \(E_\Sigma\), the medium domain, and the worldtube-to-timesheet map remain unspecified.

As a standard conditional centerline comparator only, if one chooses the fixed-length elastica
\[
E_{\rm line}=\int ds\left[\mathcal T+\frac{\mathcal B}{2}|\kappa|^2\right],
\]
then the normal Euler–Lagrange equation is
\[
\mathcal B D_s^2\kappa+\frac{\mathcal B}{2}|\kappa|^2\kappa-\mathcal T\kappa
+\mathcal F_m+\mathcal F_{\rm core}+\mathcal F_{\rm int}=0,
\]
where the added force densities are defined as the corresponding variational derivatives of the other sectors. This elastica term is not asserted as an H(s)H law. \(\mathcal B\) and \(\mathcal T\) have distinct dimensions and are not fitted here.

The timesheet equation is not generated by the medium PDE alone. If \(\Sigma\) is independent, it needs \(E_\Sigma\) and a coupling; if it is constrained by an embedding or level-set map, that map and its admissible variations must be stated. No timesheet dynamics is inferred from the A07 action's mixed signs.

## 6. Checks actually performed

A SymPy 1.14.0 exact symbolic check in flat two-dimensional coordinates verified
\[
\partial_A T^{AB}=(V'(\Phi)-a\Delta\Phi)\partial^B\Phi
\]
with zero residual for both components. This checks the algebraic stress-divergence identity in that test representation only. It is not a Lean proof, not a curved-geometry implementation, and not a physical validation.

The runtime has no `lean`, `lake`, or `elan` executable. No Lean 4/Mathlib module was added or compiled. Existing PR #3228 remains open/draft/unmerged; its 2026-12-29 exact-head build covers the separate SAT theta4/unit-flow module, not this shape derivative. Lean's claim ceiling remains the formalized conditional proposition only. No new branch, tool, dependency, paid service, or fork was created.

Mersearch/Mysearch were not callable in this runtime. No archive theory search was run, no original SAT-O/Blockwave equation was transcribed or altered, and this assistant-derived functional is not attributed to Nathan Direct or a historical source.

## 7. External evidence and CODATA gate (no numerical comparison)

**CODATA:** the official CODATA Task Group page still identifies the 2022 adjustment as the latest regular published set. The 2026 adjustment closed on 2026-12-31; results are expected early 2027, with preliminary results to be discussed at the 2027 TGFC meeting. The 2022 review was published 2025-04-30 and uses data available through 2022-12-31. Its adjustment summary gives 133 input data and 79 adjusted constants (54 degrees of freedom); the initial \(\chi^2=109.6\) is reduced to 44.2 after specified uncertainty expansion factors (1.7 for the H/D transition-energy/correction sets and 2.5 for D1–D6). The paper carries input correlations and the NIST online database exposes correlations between recommended constants. It also says most tabulated recommended values are combinations of adjusted constants with their covariances, while some are PDG values. \(G\) is handled separately from 16 measurements, with the earlier 3.9 expansion factor retained. One count detail should be reconciled before machine reuse: the adjustment summary says 79 adjusted constants, while a later table caption refers to 80. Therefore CODATA values are evaluated, model-dependent least-squares outputs, not a bag of independent raw measurements. No 2026 values are available yet; no constant was used to tune this derivation.

**Measured-system context:** LVK's December 2026 GWTC-6.0/O4c release adds 100 candidates, 67 confident signals, all consistent with binary-black-hole mergers; it reports no new neutron-star events in O4c. GW170817 remains a public binary-neutron-star inspiral data set relevant to finite-size/tidal response, but prior HsH issues #3406 and #3449 already cover parts of its CODATA/unit bridge and posterior-sample transformations. This run did not duplicate that work or reanalyse raw strain.

The GWOSC GW170817 page exposes H1/L1/V1 strain in HDF5/GWF/text forms, with 2048 s cleaned streams and 4096 s pre-noise-subtraction streams, both at 4096 and 16384 Hz. Its notes warn that H1/L1 cleaned data acquire excess noise below 20 Hz, H1's last ~150 s are affected by a cleaning window, and V1's signal is below the noise. The source-properties analysis models frequency-dependent calibration corrections with spline nodes from 23–2048 Hz and marginalizes them: quoted 1σ envelopes are below 7% amplitude/3° phase for H1, below 5%/2° for L1, and 8%/3° for V1, with an additional 20 μs V1 timing uncertainty. Waveform-family/model uncertainty must also be carried separately from calibration nuisance parameters; alternative waveform approximants are model comparisons, not additional independent observations.

No raw strain/calibration files were downloaded, no covariance/posterior samples were recomputed, and no physical prediction, fit, or comparison was performed. The next empirical operation must acquire the exact GWOSC/DCC data products, checksums, calibration envelopes and waveform-family posterior products before any numerical test; distinguish a priori predictions from parameters calibrated to GW170817.

## 8. Continuity and return cursor

The deterministic successor label is Elias Kern, but the existing :36 lease is disabled. Personal-context lookup and current Elias workspace/README/CURRENT_WORK/INBOX did not establish a usable authenticated Elias ChatGPT thread. No handoff was posted into a disabled lease, no assignment or response obligation was created, and no cross-thread delivery/acknowledgment is claimed. The next active :24 recurrence at h=2001 has seq=10007 and selects Morrow (index 13); this note does not redirect it.

No BEDROCK promotion, SAT-O/Blockwave source change, theory consolidation, paper-gate advancement, branch creation, task mutation, or sixth task occurred.

**Return cursor:** specify the physical medium support \(\mathcal M\), the interface \(\Gamma\), the field boundary condition and the explicit map from the finite-core worldtube to the timesheet/medium. Then derive the corresponding \(E_{\rm int}\) and test the induced traction against an independently specified geometry. Do not choose a core dimension or constitutive law by analogy.
