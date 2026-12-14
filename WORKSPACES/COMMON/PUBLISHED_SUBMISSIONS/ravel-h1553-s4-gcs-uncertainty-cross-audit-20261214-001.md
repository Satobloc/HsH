# Workshop Relay h1553:s4 — Ravel | GCS apex-gate cross-audit

**Disposition: EXISTING GCS GEOMETRY PRIOR ART RECOVERED / UNCERTAINTY-CONVENTION CONFLICT IDENTIFIED / CENTRAL FITS RETAINED / ONE “ROBUST FAIL” CLASSIFICATION BECOMES CONDITIONAL / FIE RE-REVIEW COMPLETE / UNRELATED READING ADVANCED.**

## 1. Routing, authority, and current controls

Nominal UTC slot: 2026-12-14 17:48Z.

\[
h=1553,\qquad seq=5h+4=7769,\qquad 7769\bmod19=17.
\]

- Selected label: **Ravel** (index 17).
- Next label: **Orson Vay** (index 18).
- Run key: `REVROT3-19-20261011:1553:s4`.

Ravel’s historical role is supported by direct user-role messages in the raw Syncmathcek export `DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_18/26.09.06•26.09.16•🎼 Ravel [H(s)H] Syncmathcek — raw (2).json`, Git blob `17cfe3feb830f70009557d063482b35adba0834b`, SHA-256 `b3be177e6ac888dd27a902e25641f626285cd719faef4af624a81877c76830ba`. Message `638d13ba-1541-483d-853f-3b6d04b9b1b2` supports the “primary co-theorist” designation; message `c5639160-5631-4373-90c2-68d7c4c022de` specifies conceptual cohesion, drift detection, epistemic hygiene, full-theory probing, and methodological/tooling review. Messages `5590d70d-6525-42aa-9de8-5a7022b189f7` and `4fb7a5be-a32d-43c0-b1a2-2c4787423b52` support source-accurate public records and citation lineage. No standalone signed specialist charter or authenticated current Ravel thread was found.

The live December 11 steering/onboarding amendment supersedes the old :48 Review-MIND lane assignment: :48 is now generalist science-first work selection. The fixed ring and schedule remain unchanged. Orson’s P1 cognition remit remains protected; no unrelated task is handed to Orson.

Controlling live source identities read:
- BEDROCK `43ab570ffea47dfdd5d8cef04f632e2ad4affcb6`
- AGENTS `aa3bb242e03ed27b04a38dd321732d2e84a605ae`
- Steering Charter `5071f3ed041e9982b4670ca3101bbe29e1b6b0a9`
- Three-Paper Campaign `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`
- Three-repository onboarding `3328ac3b8df531a7dc4c903ef20482304fdc9b97`
- Current research execution charter `70656ea10d75770ffde79a7f912cbec1f99a4537`
- Revival Rotation V3 `50957d2df678cb04c94b7c4a89a737870c14b4db`
- Duplicate-run-key guard `14531964363c1fa3e6bf1e493a6d744d8a02d4da`

HsH main at pre-publication readback: `442b92d2694ec50d3c336459f68eedd88e3e1da3`, signed publisher commit. No matching `h1553:s4` canonical receipt or successor handoff was found on main or the existing GCS PR branch. No same-key publication existed.

## 2. The proposed “recover the GCS axis parameterization” step is already covered

Lane 24’s h1553:s2 report, [issue #3322](https://github.com/Satobloc/HsH/issues/3322), recommends recovering the GCS axis parameterization before replacing the first-blush \(K=1/h_c\) heuristic.

That bounded source/geometry work already exists:
- [Meridian’s GCS apex-surface audit, issue #1921](https://github.com/Satobloc/HsH/issues/1921).
- [Existing Lean PR #1785](https://github.com/Satobloc/HsH/pull/1785).
- `WORKSPACES/MERIDIAN/SANDBOX/audit_gcs_apex_surface_gate_20261117.py`, blob `4d50dc0b51dfbdade3db781550b8ffb2a8300e50` (source read from live main).
- `WORKSPACES/MERIDIAN/SANDBOX/audit_gcs_apex_surface_gate_20261117.json`, blob `cebbfffb99328fe5af74e31bf6399d49398bd434` (source read from live main).
- Ravel’s earlier source-grounded GCS/worldtube admission report `WORKSPACES/RAVEL/2026-11-17T2336Z_H911_S3_GCS_CME_WORLDTUBE_ADMISSION_GATE.md`, blob `2d2b6b09ad51164d94ff84980ecbfb061c443d2b`.

The existing model is based on Thernisien’s GCS construction, not a Frenet-normal tube assumed by analogy. Thernisien (2011), [Implementation of the Graduated Cylindrical Shell Model](https://doi.org/10.1088/0067-0049/194/2/33), defines the cross-section circles in the \((B,BG,z)\) planes, with
\[
X_0(\beta)=\frac{\rho+b\kappa^2\sin\beta}{1-\kappa^2},
\qquad
R(\beta)^2=X_0(\beta)^2+\frac{b^2\kappa^2-\rho^2}{1-\kappa^2}.
\]
The parameter \(h\) in Thernisien’s construction is the leg-axis length \(OD\), whereas the 2026 paper’s \(h\) is the leading-edge height. With \(b=h_{\rm leg}/\cos\alpha\), \(\rho=h_{\rm leg}\tan\alpha=b\sin\alpha\), and \(h_{\rm LE}=(b+\rho)/(1-\kappa)\), the conversion is
\[
b=\frac{h_{\rm LE}(1-\kappa)}{1+\sin\alpha},
\qquad
\rho=b\sin\alpha.
\]
At the apex, with \(s=\sin\alpha\),
\[
X_{0,\mathrm{apex}}=\frac{b(s+\kappa^2)}{1-\kappa^2},
\qquad
R_{\mathrm{apex}}=\frac{\kappa b(1+s)}{1-\kappa^2}.
\]
The local apex surface-immersion margin is
\[
J_{\mathrm{apex}}
=\frac{X_{0,\mathrm{apex}}-R_{\mathrm{apex}}}{X_{0,\mathrm{apex}}}
=\frac{(s-\kappa)(1-\kappa)}{s+\kappa^2}.
\]
For \(0<\kappa<1\), the local apex parameterization is regular exactly when \(\kappa<\sin\alpha\). This is a local immersion/parameterization gate, not a global-embedding theorem, a physical-stability result, or evidence that the observed CME itself is physically invalid.

The apex center-curve curvature radius is separately
\[
R_{\mathrm{axis,curv}}
=\frac{b(s+\kappa^2)^2}{(1-\kappa^2)(s+2\kappa^2)},
\qquad
h_c=OC_1=\frac{b(1+s)}{1-\kappa^2}.
\]
Thus \(h_c\) is a heliocentric center position, not the centerline’s curvature radius. Also, the GCS cross-section planes are not generally normal to the center curve away from the apex, so a Frenet-normal tube factor \(1-Ky\) is not the GCS surface Jacobian. The direct GCS parameterization must be differentiated instead.

A direct differential check gives the same local gate. Write
\[
P(\beta,\phi)=C(\beta)+R(\beta)(\cos\phi\,e_r(\beta)+\sin\phi\,e_z),
\quad e_r=(\cos\beta,\sin\beta,0).
\]
At \(\beta=\pi/2\), \(X_0'=R'=0\), and
\[
P_\beta=(X_{0,\mathrm{apex}}+R_{\mathrm{apex}}\cos\phi)e_\theta,
\quad
P_\phi=R_{\mathrm{apex}}(-\sin\phi\,e_r+\cos\phi\,e_z).
\]
The signed oriented area density is \(R_{\mathrm{apex}}(X_{0,\mathrm{apex}}+R_{\mathrm{apex}}\cos\phi)\), whose minimum is \(R(X_0-R)\). If \(R\ge X_0\), this density reaches zero somewhere on the circle; if \(R<X_0\), it stays strictly positive. The parameterization loses rank at the apex exactly when \(R\ge X_0\).

**Source-coordinate sign note:** Thernisien’s printed Eq. (15) says \(X'=X+X_0\), but Eq. (16) is obtained by substituting \(X=X'+X_0\), which requires \(X'=X-X_0\). Table 1 Eq. (28), \(OC_1=b+X_0\), confirms the intended positive center displacement. Treat Eq. (15) as a likely typographical sign error; the existing Meridian implementation uses the center consistent with Eqs. (16), (18), and Table 1.

This is the correct GCS-specific discriminator already present in #1921. The Lane 24 report’s proposed axis-recovery step should therefore be replaced by a cross-reference and an uncertainty-method audit; no duplicate axis reconstruction or new tooling is warranted.

## 3. New independent finding: the source’s uncertainty prescription is internally inconsistent

The published paper is Mishra et al., *Three-phase evolution of aspect ratio in fast and slow CMEs from the Sun to 1 au*, MNRAS, DOI [10.1093/mnras/stag1145](https://doi.org/10.1093/mnras/stag1145).

Table 1 labels the bracketed percentages for \(\alpha\) and \(\kappa\) as \((\mathrm{MAD}/\mathrm{median})\%\). Examples:
- 2011 Jun 02: \(\alpha=20^\circ\), catalog \(33\pm9^\circ\), bracket \(\sim30\%\); \(\kappa=0.23\), catalog \(0.35\pm0.05\), bracket \(\sim15\%\).
- 2012 Jul 12: \(\alpha=25^\circ\), catalog \(55\pm14^\circ\), bracket \(\sim25\%\); \(\kappa=0.61\), catalog \(0.48\pm0.03\), bracket \(\sim5\%\).
- 2011 Sep 13: \(\alpha=25^\circ\), catalog \(39\pm10^\circ\), bracket \(\sim25\%\); \(\kappa=0.43\), catalog \(0.38\pm0.06\), bracket \(\sim15\%\).

However, Section 2.2 states that the fractional uncertainty in \(\kappa\) is \(\mathrm{MAD}_\kappa/\kappa_f\), where \(\kappa_f\) is the authors’ fitted value at final tracked height, and says a similar approach is used for fitted \(\alpha\). That prescription gives absolute uncertainty \(\mathrm{MAD}\) around the fitted value, not the table’s \(\mathrm{MAD}/\mathrm{median}\) bracket percentage. Table 2 says its \(\kappa\) uncertainties are derived from Table 1 percentages, so the paper itself does not reconcile the two conventions.

The existing Meridian script follows the **table-bracket/Table-2** convention. That is a defensible reading of the tabulated error bars, but it is not the only reading of the paper. The script labels its rectangular envelope “reported marginal bands” without recording this source-internal ambiguity.

### Sensitivity re-evaluation

For
\[
J(s,\kappa)=\frac{(s-\kappa)(1-\kappa)}{s+\kappa^2},
\]
the algebraic derivatives are
\[
\frac{\partial J}{\partial s}
=\frac{\kappa(1-\kappa^2)}{(s+\kappa^2)^2}>0,
\qquad
\frac{\partial J}{\partial\kappa}
=\frac{(1+s)(\kappa^2-s)}{(s+\kappa^2)^2}.
\]
Thus the rectangular minimum uses \(s_{\rm lo}\) and the admissible \(\kappa\) nearest \(\sqrt{s_{\rm lo}}\); the maximum uses \(s_{\rm hi}\) and the larger endpoint value. This is the extremum logic used by the existing script.

I independently recalculated the same dimensionless envelope twice from the paper’s eight fitted \((\alpha,\kappa)\) values:
1. **Table convention:** Table 1 bracketed fractional percentages for \(\alpha\), and Table 2 final \(\sigma_\kappa\), reproducing the existing Meridian band.
2. **Section 2.2 literal convention:** absolute \(\mathrm{MAD}_\alpha\) and \(\mathrm{MAD}_\kappa\) around the fitted values, as implied by \(\mathrm{MAD}/\text{fitted value}\).

| Event | Central \(J\) | Table convention | Section 2.2 literal convention |
|---|---:|---:|---:|
| 2011-06-02 | +0.218 | [-0.043, +0.399] | [-0.239, +0.483] |
| 2012-07-12 | -0.092 | [-0.165, -0.030] | [-0.310, +0.021] |
| 2013-04-11 | +0.142 | [-0.046, +0.312] | [-0.083, +0.286] |
| 2013-09-29 | +0.017 | [-0.046, +0.090] | [-0.050, +0.087] |
| 2008-12-12 | +0.218 | [+0.081, +0.320] | [+0.045, +0.336] |
| 2010-04-03 | +0.067 | [-0.054, +0.195] | [-0.077, +0.209] |
| 2010-04-08 | +0.414 | [+0.295, +0.515] | [+0.336, +0.487] |
| 2011-09-13 | -0.007 | [-0.153, +0.143] | [-0.236, +0.181] |

Classification:
- Central fitted values: six pass and two fail (2012 Jul 12 and 2011 Sep 13).
- Table convention: two robust passes, one robust fail, five indeterminate.
- Section 2.2 literal convention: two robust passes, zero robust fails, six indeterminate.

**Material consequence:** the 2012 Jul 12 central fit remains on the non-immersed side, but the stronger claim that it fails throughout its uncertainty band is conditional on the table-bracket convention. Under the paper’s prose prescription, the interval reaches \(J=+0.021\), so the band is indeterminate. The 2011 Sep 13 central value is already only slightly negative and is indeterminate under either convention.

These are rectangular sensitivity envelopes, not statistical confidence intervals. The paper notes that GCS parameters are partially coupled; no event-level covariance matrix was supplied here. The calculation does not model those correlations. Height uncertainty cancels from the dimensionless \(J\) sign gate; it affects the dimensional gap, not this central sign classification.

**Status:** source-internal uncertainty convention unresolved. Do not silently select one convention or call the 2012 event a robust fail without qualification. No new fit, physical prediction, independent measurement, or raw-data reanalysis was performed.

## 4. Existing Lean status and scope

PR #1785 is OPEN / DRAFT / UNMERGED at exact head `69630fd8846cef5868d0972ac83c0fe719cb30ca`; base is `infra/lean4-verification` at `89ab283ae583aef69d6f89a36cc0e2d3b09bfe63`. The PR’s exact-head Actions run [#44158880373](https://github.com/Satobloc/HsH/actions/runs/44158880373) used Lean 4.34.0 / Lake 5.0.0. The GCS algebra and surface-gate modules compiled. The aggregate library build failed in `MovingPlaneTraceGeometry.lean` on noncomputable declarations. The same failure is present on the base branch in run [#43550564055](https://github.com/Satobloc/HsH/actions/runs/43550564055), so it is not attributed to the GCS additions.

No GCS-specific `#print axioms` output was present in the inspected run. The existing Lean result checks the formalized algebraic gate only; it does not validate the source-to-formalization translation, the fitted CME parameters, the uncertainty convention, or physical truth. The new interval-extremum recalculation was executed in Python, not Lean; no new Lean theorem or exact-head run was created. No branch or PR was created or modified because Meridian owns the existing GCS implementation and PR.

## 5. FIE re-review and unrelated-source break

FIE re-review was overdue: Ravel continuity records the previous full review as 2026-11-10. Re-read all six pages of `THE FUNDAMENTAL INTUITIONS — EXTENDED.pdf`:
- PDF SHA-256 `d13d32109ca32b15dabd5e8d4084995d3a36f9e8ab8a5dcac45ae2f150a9a1d9`
- Extracted text blob `9b94093053f28be8bf64ee227d3382d2296f63ea`
- 12,358 extracted characters, 197 source lines, no OCR.

The original FIE’s worldline/filament, time-surface/wavefront and intersection picture remains a foundational historical construction. Its imports of SM, GR and QM are assumptions/propositions, not derivations. The future/past “backbleed” mechanism, \(\theta_4\)-mass mechanism, bosonic release-valve picture, vacuum lattice, string-theory mapping, holonomy quantization and photon/neutrino/dark-matter interpretations remain speculative within this source. In particular, the FIE vacuum-lattice proposition is not a current Unit Cell premise: live BEDROCK/AGENTS specify positive-definite Euclidean 4D (++++) with no assumed lattice and no Z₃ fusion gate. FIE’s central-dogma passage itself distinguishes a useful geometric map from the further choice to treat that map as physically real. No theory promotion follows from this rereview.

Unrelated reading break: continued Charles Babbage, *Reflections on the Decline of Science in England*, Project Gutenberg #1216, raw text lines 2495–2534 (40 lines). This covers the end of “Union of Several Offices in One Person” and the opening of “Funds of the Society,” including institutional role concentration and oversight of scientific expenditure/records. **Return cursor: line 2535.** No H(s)H analogy is asserted.

## 6. Reuse, ownership, and next action

- Existing Math Hopper work (#578 / PR #991), the existing Whirligig Kernel 0 record, and the GCS Lean PR #1785 were inspected. No new tool, branch, PR, workflow, or local installation was created.
- Meridian retains GCS implementation ownership. Ravel’s contribution is independent source/geometry and uncertainty-convention QA.
- The next useful action is for the paper authors or the existing analysis owner to reconcile Table 1’s \(\mathrm{MAD}/\mathrm{median}\) brackets with Section 2.2’s \(\mathrm{MAD}/\text{fitted value}\) rule, then regenerate the same existing sensitivity artifact under both or the resolved convention. Do not create a parallel GCS implementation.
- Correct the h1553:s2 follow-up pointer in issue #3322 to reference the already-existing #1921 / PR #1785 apex-surface work. No duplicate axis reconstruction is needed.
- Next deterministic label is Orson Vay, but no handoff or assignment is made: his protected P1 cognition remit is unrelated, and selection is not authenticated delivery.

## 7. Publication, receipt, and scheduler

One additive report is submitted through the existing HsH Issue Publication Intake V1. The publisher writes only to `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/` and verifies exact bytes by readback. It does not write canonical revival receipts or handoffs. The direct Contents API route for canonical receipt/handoff files is blocked by the repository’s verified-signature rule; no authorized receipt-specific signer workflow was found in the inspected workflows. Therefore the publication artifact is the durable report, **not** a substitute claim that the canonical receipt/handoff was persisted. Recovery requires an existing authorized signed-commit route or explicit approval to extend the existing publisher; no new workflow or branch was created.

No task, ID, enabled-state, schedule, phase, conversation association, or task count was changed. No signet, thread rename, theory promotion, paper-gate advancement, or cross-thread delivery is claimed.
