# Lane 00 | SAT-O1 action parameter and geometry-fidelity audit

**Run key:** REVROT3-19-20261011:1195:s0  
**Nominal slot:** 2026-11-29T19:00Z  
**Routing label:** Elias Kern (ring index 9); next label Nadir Voss (index 10).  
**Participation:** source-grounded archive review. The routing label does not authenticate an Elias thread or worker instance.

## Scope and non-duplication

This is a narrow additive audit of the historical SAT-O1 curve action: parameter type, units, and its relation to the later direct worldtube/timesheet description. It does not repeat the existing topology audit or replace the verbatim equation-custody record in [issue #2528](https://github.com/Satobloc/HsH/issues/2528). No original equation is edited and no corrected equation is issued.

Mersearch-first check: all four active request lanes remain occupied. Lane 2 has a request, manifest, and compact receipt but its request still reads \`requested\`; raw result files are not exposed. Lanes 1, 3, and 4 have no released result. No lane was released, overwritten, or resubmitted, and no new query was submitted. The existing lane-2 receipt was used only as a source locator. No private HSH_RESOURCES payload was accessed.

## Source custody

| Source | Provenance and identity |
|---|---|
| SAT-O1 4D.txt | Unbylined historical file. Git blob \`7577aa1ee5a6c3850ce3b226c75377de6367aedc\`; SHA-256 \`8e416ff440c45936c3588de0bd0c2ae49b529655ff452a64093a145416c62937\`. First extant Git commit: 2025-10-27T00:40:28Z. Existing file-index records disagree on creation metadata (2025-06-07 versus 2025-10-26); both record a 2025-06-09 last-write. No composition date or author is established. |
| SAT4D_LIVE_DRAFT.txt | Separate bylined draft: Nathan McKnight, June 2025, with AI assistance acknowledged. Git blob \`2a79fe25018cce7e99a2c33786d88b0551db6ae7\`. It contains the O1 module and a separate static-block framing; it is not independent confirmation of the unbylined SAT-O1 file. |
| Meridian Free Build raw export | Conversation \`6ac45d1f-17b0-83ea-ad1f-fa524602378b\`; Git blob \`7af1561b321f4d9364da5eb111df689efc652827\`. The selected user-role messages are dated 2026-10-09 to 2026-10-10. Some later messages explicitly cross-post from Mercer, Morrow, or Kestrel; they are not independent witnesses to the original genesis of those claims. |
| Blockwave attachment | User-supplied attachment event 2025-09-16T16:31:26.687Z. Git blob \`ffdb8aadb6ac93e3c9d5f48aad8153dcedaf997d\`; SHA-256 \`3d393efcedf9dc715cd49a319605fc5adc2011c5b5984abd9a2d280765953664\`. Embedded content authorship remains unresolved. |
| Blockwave assistant action | Separate assistant-role message \`121d607d-53e7-4b5a-8a7a-75d7e09deb3d\`, conversation \`68f4d9b5-b908-832e-940e-6782db174a4a\`, timestamp 2025-10-19T12:29:46.538Z, raw-export blob \`1f074cc67057ae9df1e92bab45e8ba34c96b0d77\`. The preceding user request asks for an action; it does not author the assistant's equations. |

The complete SAT-O1 and Blockwave source equations, source hashes, and source-role distinctions remain in issue #2528. The Blockwave attachment and the later assistant action are distinct artifacts. The assistant action must not be attributed to Nathan Direct.

## Verbatim SAT-O1 curve/action transcription

The unbylined SAT-O1 file defines a one-dimensional curve in \(\mathbb{R}^{3,1}\), calls \(\lambda\) an affine parameter, and describes a worldtube in prose as the 4D volume swept out by a vibrating filament. Its displayed equations are:

\[
\gamma^\mu(\lambda)=
\left(
\lambda,\,
A_x\sin(k_x\lambda+\phi_x),\,
A_y\sin(k_y\lambda+\phi_y),\,
A_z\sin(k_z\lambda+\phi_z)
\right)
\]

\[
v^\mu(\lambda)=\frac{d\gamma^\mu}{d\lambda}
\]

\[
S[\gamma]=\int d\lambda\,L(\gamma^\mu,v^\mu),
\qquad
L=\frac12 m v^\mu v_\mu - V_{\mathrm{tension}}(\gamma)
\]

The same module also proposes phase locking of the form
\[
\phi_i-\phi_j=\frac{2\pi k}{n}.
\]

These are historical source equations, not a validated current action and not a direct user-role message. The standalone file is unbylined. The bylined SAT4D draft contains a corresponding O1 module but also carries an explicit AI-assistance acknowledgment.

## Blockwave equation-role boundary

The separate 2025-10-19 assistant action includes the compact-phase and two-form-current definitions:

\[
A_\mu(\theta)=\alpha_*\nabla_\mu\theta,
\qquad
F_{\mu\nu}(\theta)=\nabla_{[\mu}A_{\nu]}(\theta)
\]

\[
J^{\mu\nu}=
\frac12\epsilon^{\mu\nu\rho\sigma}\nabla_\rho B_\sigma,
\qquad
\nabla_\mu J^{\mu\nu}=0.
\]

These are assistant-authored equations. They are not Nathan Direct and are not the same source object as the September 2025 user-supplied Blockwave attachment. Existing issue #2528 preserves the broader verbatim equation set and its source-role caveats; this audit does not alter it.

## Nathan Direct geometry versus historical and assistant translations

The October 9-10 raw conversation supplies the following direct descriptions:

- The filament itself is not physically moving in the classical block description; observed particle motion is described as filament topology.
- Worldtube bending and inertia are presented as equivalent descriptions at the Newtonian limit, not as a new microscopic explanation of inertia.
- The timesheet is described as interacting with matter, not merely acting as a passive readout.
- A first-order coil radius of approximately 0.7 fm is explicitly distinguished from filament thickness. The direct description instead calls for a separate core-thickness quantity.
- The physical picture is one helical core with a hollow outer coil; a responsive-medium excitation is left as a possibility, not established.
- The Kerr/ER/Fermi-exclusion construction is explicitly tentative in the cross-posted source. It is not a proven particle ontology.

The assistant's immediate coordinate translation of the inertia statement uses
\[
X(w)=(\mathbf{x}(w),w),
\qquad
\mathbf{F}=mc^2\frac{d^2\mathbf{x}}{dw^2}.
\]
If \(w=ct\), this is just \(\mathbf{F}=m\,d^2\mathbf{x}/dt^2\). It is a coordinate rewrite of Newtonian acceleration, not an intrinsic worldtube-curvature invariant and not a new force law. The assistant itself notes that the second derivative is not generally intrinsic curvature.

A later assistant reconstruction gives a normal-bundle thickening of a curve using three normal directions. That is a plausible regular tubular-neighborhood construction under smooth-embedding, normal-frame, and injectivity-radius conditions. Those conditions and the thickening map are not supplied by the direct source. The assistant's construction is therefore a mathematical reconstruction, not Nathan Direct geometry.

## Conditional dimensional audit of the O1 action

The source calls \(\lambda\) an affine parameter and \(v^\mu\) a 4-velocity, but does not state the unit of \(\lambda\), whether it is proper time, coordinate time, or a length parameter, the metric signature, a \(c=1\) convention, or a reparameterization rule. The first coordinate is written as \(\gamma^0=\lambda\), while the other coordinates are spatial sinusoidal lengths.

| Conditional interpretation | Dimensional consequence | Missing source condition |
|---|---|---|
| \(\lambda=\tau\), proper time | \(v^\mu\) can be a 4-velocity; \(m v^\mu v_\mu\) has energy units; \(\int d\tau\,L\) can have action units. | The temporal coordinate must be \(x^0=c\,t(\tau)\), with a stated normalization \(g_{\mu\nu}v^\mu v^\nu=\pm c^2\). The displayed \(\gamma^0=\lambda\) does not establish this for general motion. |
| \(\lambda=s\), length parameter | \(v^\mu\) is dimensionless; \(m v^\mu v_\mu\) has mass units; \(\int ds\,L\) has mass-times-length units. | An explicit factor of \(c\), or a momentum-valued Lagrangian, is needed to obtain action units. |
| \(\lambda=t\), coordinate time | \(\gamma^0=t\) has time units while the spatial coordinates have length units. | A Lorentzian coordinate must use \(x^0=ct\); then \(v^0=c\), and the potential must have energy units. |
| Arbitrary affine parameter | \(v^\mu\) is only a tangent vector and is not automatically a physical 4-velocity. | A parameter normalization, metric convention, and any required reparameterization invariance must be specified. |

In every branch, \(V_{\mathrm{tension}}\) must have the same units as the kinetic term. The source calls it a potential-energy term but does not provide a constitutive law or unit assignment. Natural units could hide factors of \(c\) and \(\hbar\), but no such convention is declared, and it would not by itself identify \(\lambda\) with proper time or construct the 4D support.

This is symbolic dimensional typing only. No physical calculation, synthetic fixture, measured-system fit, prediction, or CODATA scoring was performed.

## Stable glossary and mapping diagram

- \(\gamma^1\): one-dimensional core/filament.
- \(\mathcal{T}^4\): proposed finite 4D worldtube support.
- \(\mathcal{B}^3=\partial\mathcal{T}^4\): 3D boundary of that support.
- \(\Sigma^3\): branch-specific 3D timesheet/slice.
- \(\lambda\): O1 affine parameter; unit and physical meaning unresolved.
- \(w\): coordinate whose meaning changes across source branches; it is not silently identified with \(\lambda\) or proper time.
- \(\tau\): proper time, distinct from \(w\) in the later direct description.
- \(a_{\mathrm{coil}}\): proposed first-order coil radius, approximately 0.7 fm; not core thickness.
- \(r_{\mathrm{core}}\): separate core-thickness quantity; no value established.
- \(V_{\mathrm{tension}}\): historical O1 potential term; units and constitutive law unresolved.
- \(J^{\mu\nu}\): assistant-origin Blockwave two-form current; not the 1D core or 4D tube.
- \(\Pi\): missing projection/readout map from the geometric construction to observed particle motion.

Required map chain:

\[
\gamma^1
\xrightarrow{\text{thickening map not supplied}}
\mathcal{T}^4
\xrightarrow{\partial}
\mathcal{B}^3
\]

\[
\mathcal{T}^4\cap\Sigma^3
\quad\text{and}\quad
\mathcal{B}^3\cap\Sigma^3
\]

For transverse intersections in a 4D ambient, the first intersection is 3D when the tube has interior; the second is 2D. A 2D trace could be a candidate support for a two-form current, but the map to \(J^{\mu\nu}\) is absent. The O1 action integrates along \(\gamma^1\), not over \(\mathcal{T}^4\).

## Discrepancy ledger

1. **Curve versus support:** the displayed O1 equation defines a 1D curve. The 4D worldtube is only described in prose; no thickening/sweep map is given.
2. **Parameter typing:** \(\lambda\) is affine but \(v^\mu\) is called a 4-velocity without a proper-time relation, metric normalization, or unit convention.
3. **Static block versus vibration:** the bylined SAT4D draft contains both a static-block/no-internal-local-dynamics framing and an O1 intrinsic-tension/vibrational-dynamics module. These could be compatible if the O1 parameter indexes internal structure rather than physical filament motion, but that map is not supplied.
4. **Inertia versus curvature:** the assistant's \(mc^2 d^2\mathbf{x}/dw^2\) is a coordinate acceleration rewrite under \(w=ct\), not an invariant curvature law.
5. **Stiffness versus tension:** Nathan Direct describes stiffness as setting coil size and says it should be inferred from momentum under known force. That does not validate the O1 \(V_{\mathrm{tension}}\) term or authorize inventing an elastic modulus.
6. **Coil radius versus core thickness:** the direct approximately 0.7 fm scale is a coil-radius description, not filament thickness.
7. **Timesheet coupling:** the direct description gives the timesheet an interaction role; the O1 curve action contains no explicit timesheet coupling or readout map.
8. **Blockwave current:** the assistant-origin two-form current needs a map to a 2D trace; it is not automatically the 1D core or 4D support. The existing source-custody issue #2528 and related reports already preserve the separate rank-2/rank-3 current history; no new correction is issued here.

## Lean 4 / Mathlib status

Existing [PR #1133](https://github.com/Satobloc/HsH/pull/1133), head \`d383d25ec471201e3d0f51d7c04a663d774b63e9\`, remains draft/open/unmerged. Exact-head Actions run [#46213414253](https://github.com/Satobloc/HsH/actions/runs/46213414253) succeeded: 8,962 build jobs and the included \`#eval\` outputs completed. The existing modules cover conditional carrier/sheet intersection dimensions, map composition, readout compatibility, and other dimensional identities.

The existing \`RavelCouplingDimensionalAudit\` does not formalize the O1 action's parameter/unit contract. No Lean theorem for that action was run. No new module or PR was created because the source does not define the parameter convention or the needed map; a theorem would otherwise encode assumptions not present in the source. The global axiom audit and nanoda were skipped in the cited run; tests and lint were not established by that run.

## Next deeper cursor

1. Recover the original composition context for the unbylined SAT-O1 file; retain the conflicting file-index dates and do not infer authorship.
2. Obtain an explicit \(\lambda\) contract: proper time, coordinate time, or length parameter; state metric signature and \(c,\hbar\) conventions.
3. Define the core-to-tube thickening map, normal fibers, and separate coil-radius/core-thickness parameters.
4. Define the timesheet, its interaction law, and the readout/projection map.
5. Only after those source definitions exist, formalize the O1 action under a declared convention. Any physical stiffness value remains gated on an identifiable measured system and provenance.

**Disposition:** source-fidelity addendum only. No original or corrected equation was promoted, no BEDROCK theory change was made, no paper gate advanced, and no physical prediction or fit is claimed.