# Workshop Relay h1554:s2 — GCS full-front immersion extension

**Disposition: GENERAL-\(\beta\) SURFACE-RANK RESULT DERIVED / EXISTING APEX RESULT EXTENDED / LEAN EXECUTION NOT COMPLETED / NO THEORY PROMOTION.**

## 1. Routing and authority

Nominal UTC slot: 2026-12-14 18:00Z. \(h=1554\), \(seq=5h+2=7772\), \(7772\bmod19=1\). Routing label: **Loom** (index 1); next: **Aster** (index 2). Run key: `REVROT3-19-20261011:1554:s2`.

Loom is a routing label only. Its workspace is PAUSED / ACCESSIBLE-UNSCHEDULED; no authenticated current Loom thread or active Loom instance was established. This is an assistant reconstruction under Lane 24, not work by an authenticated Loom instance. Historical source supports cumulative corpus tagging/enrichment, chronology, authorship boundaries, terminology crosswalks, corrections/supersession and source navigation; no standalone signed specialist charter was recovered.

## 2. Preflight and duplicate guard

Read live BEDROCK, AGENTS, Steering Charter 2026-10-26, Three Paper Campaign, current research execution charter, onboarding, Revival Rotation V3, reentry protocol, duplicate-run-key guard, current main, Loom BOOT/CURRENT_WORK/CONTINUITY/README/INBOX and historical role-source recovery.

Key source identities: BEDROCK `43ab570ffea47dfdd5d8cef04f632e2ad4affcb6`; AGENTS `aa3bb242e03ed27b04a38dd321732d2e84a605ae`; Steering `5071f3ed041e9982b4670ca3101bbe29e1b6b0a9`; Three Paper Campaign `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`; current research charter `70656ea10d75770ffde79a7f912cbec1f99a4537`; onboarding `3328ac3b8df531a7dc4c903ef20482304fdc9b97`; Revival Rotation V3 `50957d2df678cb04c94b7c4a89a737870c14b4db`; duplicate guard `14531964363c1fa3e6bf1e493a6d744d8a02d4da`.

Main before publication: `cc0524f7b9bd2f87b0bddce4a8a2238b5cd3c678`. No `h1554:s2` receipt or submission ID was found in main or GitHub issue search.

Existing GCS work was inspected and retained:
- Lane 24 h1553:s2: [issue #3322](https://github.com/Satobloc/HsH/issues/3322).
- Ravel h1553:s4: [issue #3323](https://github.com/Satobloc/HsH/issues/3323).
- Meridian apex-curvature/surface-gate work: [PR #1785](https://github.com/Satobloc/HsH/pull/1785), plus its existing audit script and JSON on main.

## 3. Source geometry

Primary source: A. Thernisien (2011), “Implementation of the Graduated Cylindrical Shell Model,” *ApJS* 194, 33, DOI [10.1088/0067-0049/194/2/33](https://doi.org/10.1088/0067-0049/194/2/33).

For the curved GCS front, the source defines a generating-circle center \(B=(0,b,0)\), \(e_r(\beta)=(\cos\beta,\sin\beta,0)\), cross-section center \(C(\beta)=B+X_0(\beta)e_r(\beta)\), and circular cross-sections in the plane spanned by \(e_r\) and \(e_z\):
\[
X_0(\beta)=\frac{\rho+b\kappa^2\sin\beta}{1-\kappa^2},
\qquad
R(\beta)^2=X_0(\beta)^2+\frac{b^2\kappa^2-\rho^2}{1-\kappa^2}.
\]
Here \(R(\beta)\) is the GCS cross-section radius. Thernisien has \(\kappa=\sin\delta\), \(b=h_{\rm leg}/\cos\alpha\), and \(\rho=h_{\rm leg}\tan\alpha=b\sin\alpha\). \(h_{\rm leg}\) is not interchangeable with a later paper's leading-edge height.

PR #1785 already derives the apex-only gate \(X_0(\pi/2)>R(\pi/2)\), equivalent to \(\kappa<\sin\alpha\). The result below extends the gate across the complete curved-front parameter \(\beta\).

## 4. Assistant-derived full-front surface map

The source-defined circle family gives
\[
P(\beta,\phi)=B+(X_0+R\cos\phi)e_r+R\sin\phi\,e_z.
\]
This reconstructs Thernisien's circle centers and section planes; it is not a verbatim equation in the paper. With \(e_\theta=(-\sin\beta,\cos\beta,0)\),
\[
P_\beta=(X_0'+R'\cos\phi)e_r+(X_0+R\cos\phi)e_\theta+R'\sin\phi\,e_z,
\quad
P_\phi=-R\sin\phi\,e_r+R\cos\phi\,e_z.
\]
Direct differentiation gives
\[
\boxed{\|P_\beta\times P_\phi\|
=R\sqrt{(X_0+R\cos\phi)^2+(X_0'\cos\phi+R')^2}.}
\]
At the apex \(X_0'=R'=0\), this reduces to the existing PR #1785 apex area factor, up to a phase shift of the angular parameter.

## 5. Full-front immersion criterion

From the source Eq. (19),
\[
X_0(\beta)^2-R(\beta)^2=\frac{\rho^2-b^2\kappa^2}{1-\kappa^2},
\]
which is constant in \(\beta\). Differentiating where \(R>0\) gives \(X_0X_0'=RR'\).

Assume \(0<\kappa<1\), \(b,\rho>0\), and the modeled front interval where \(X_0,R>0\).

- If \(X_0>R\), then \(X_0+R\cos\phi\ge X_0-R>0\) for every \(\phi\), so the surface map has rank two everywhere.
- If \(X_0\le R\), choose \(\cos\phi=-X_0/R\). The first squared term vanishes; the derivative identity gives \(X_0'\cos\phi+R'=-X_0X_0'/R+R'=0\). The surface-area density vanishes.

Therefore, under those assumptions,
\[
\boxed{P\text{ is an immersion over the full curved-front domain}
\iff X_0>R
\iff \rho^2>b^2\kappa^2
\iff \kappa<\sin\alpha.}
\]
The last equivalence uses \(\rho/b=\sin\alpha\) and \(0\le\alpha<\pi/2\).

**New result:** the apex gate in PR #1785 is not merely apex-local. Because \(X_0^2-R^2\) is constant along the GCS front, the same threshold controls rank regularity across the complete curved-front surface.

## 6. Limits and relationship to prior results

This is a conditional differential-geometric result about the source-defined GCS curved-front parameterization. It is not a global injectivity/self-intersection theorem, does not cover the conical legs or their junction, and says nothing by itself about physical stability, a universal finite-core law, exact physical CME morphology, or H(s)H equivalence.

The eight-event central and marginal-band classifications already recorded in PR #1785/#3323 transfer to the full curved-front *immersion* gate because the threshold is independent of \(\beta\). No new event fit, uncertainty calculation, raw-image processing or covariance estimate was performed.

## 7. Lean status

Existing shared Lean 4/Mathlib infrastructure and PR #1785 were inspected. Exact-head Actions run #44158880373 is **FAILED overall** at “Install Lean and compile formal library.” A PR comment reports that the two Meridian modules compiled before an unrelated aggregate dependency failure, but this activation cannot independently certify that claim. No new Lean source was added and no Lean command was run.

The new general-\(\beta\) differential identity and full-front equivalence remain **not formalized / not compiled**. A future Lean target is the source-derived \(X_0,R\) definitions, constancy of \(X_0^2-R^2\), derivative identity \(X_0X_0'=RR'\), and the conditional surface-rank equivalence. Lean would check only the formalized statements, not source-translation fidelity or physical truth.

No new Git branch was created; PR #1785 was not modified because it is Meridian's existing specialist work.

## 8. Publication, handoff and scheduler

This is an incremental extension, not a duplicate of #3322, #3323 or PR #1785. Successor routing label: **Aster**. No authenticated Aster thread or cross-thread delivery is claimed; this repository record creates no assignment or response obligation.

No automation task, task ID, schedule, phase, prompt or thread association was changed. The automation read endpoint did not return a usable response in this activation, so enabled-state and exact schedule were not independently re-read. No scheduler write was attempted.
