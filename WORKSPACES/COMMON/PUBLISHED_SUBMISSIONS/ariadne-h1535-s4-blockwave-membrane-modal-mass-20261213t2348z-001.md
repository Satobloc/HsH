# Workshop Relay h1535:s4 — Ariadne routing label | Blockwave membrane modal-mass audit

**Disposition: source-level reduction error identified; corrected equation derived; C0 checked; Lean not run; no physical or theory promotion.**

## Routing and controls

Nominal UTC hour 2026-12-13 23:00Z: h=1535, seq=5h+4=7679, 7679 mod 19=3. Selected ring label Ariadne (index 3); next Alberr (index 4). This is routing metadata, not authenticated instance participation.

Existing :48 automation readback: ID 6aa6c3bc02b48191b8a91a30d2a155e0; enabled; hourly America/New_York DTSTART 2026-10-01 14:48; existing-chat mode. No scheduler mutation. No authenticated current Ariadne thread was found. Historical ARIADNE conversation ID 6ab339d2-8fb4-83ea-b728-c8001a034371 ended at its length limit; last direct user message 2026-09-23T05:32:34.732Z. No standalone signed Ariadne specialist charter exists. Direct user-role material supports broad archive/source examination, provenance/chronology work and constructive suggestions; Tern retains scheduler authority. Alberr remains manual-reentry / total-autonomy; no handoff was created.

At HsH main snapshot f189050be7957b812daf1c30a8c612eb1aa6e2b9, checked current BEDROCK, Steering Charter, Three-Paper Campaign, onboarding, research execution charter, Revival Rotation V3, thread routing and thread-first rules. BEDROCK opening/current model and execution controls were checked, not every line. The live :48 generalist rule supersedes the saved prompt's historical Review-MIND label. P1 overdue/frozen/Orson-owned; P2 HOLD; P3 incomplete against Dec 14. No paper gate advanced. FIE rereview was completed earlier in the same-day relay sequence.

## Mersearch and source provenance

Inspected the existing three-repository Mersearch Lane 2 sweep rather than duplicating it: request ariadne-sat-equation-source-sweep-20261128t0340z-001; stable Mersearch 1.0 commit 89933c358b67ccbfbbaa680aadeb1f35d22d91b2; verified Actions run 46103739394, attempt 1, success; job 140851737941, success. It scanned 24,454 files, 23,293,085 records, 274,085 hits and 5,840 paths across the three permitted repositories. Raw results were withheld; its compact receipt is not exhaustive and does not establish that this specific file was a hit.

The live Mersearch guide and bridge were checked. A new run requires a signed commit to a request file. The connector has no workflow-dispatch action; the latest release note records a verified-signature rejection (HTTP 409) for connector Contents writes to Lane 2. No new query/request mutation occurred. Generic GitHub code search was used as a bounded fallback, not called Mersearch.

Source: Satobloc/SAT_THEORY_ARCHIVE_2023-25 / ..BRAMWELL_WORKSPACE/BRAM_CONVOS/BLOCKWAVE_EQs.txt
Git blob: 3428ee9a60c6303fe981a6dd4ec2b4dd311c5d3f
Archive revision: 58e41852c3b1a69db70bef38caf4f4d6df9a1074
File-level creation date is not supplied; source date unresolved.

## Derivation: omitted membrane modal inertia

The source defines X(r,t)=q(t) psi_0(r), with q=X(0,t), and derives
M_eff = rho pi R^2 J_1(alpha_01)^2
and
K_eff = pi alpha_01^2 J_1(alpha_01)^2 T = C_0 T.
It then couples a point mass m at the center and writes
m q_ddot + K_eff q = 0, omega = sqrt(K_eff/m).

Because q is the membrane-center displacement, the attached point mass and the membrane fundamental mode share q. The membrane kinetic energy already derived is (1/2) M_eff q_dot^2; the point mass contributes (1/2) m q_dot^2. Thus total reduced kinetic energy is (1/2)(m+M_eff)q_dot^2. With V=(1/2)K_eff q^2, the reduced Lagrangian is
L_red = (1/2)(m+M_eff)q_dot^2 - (1/2)K_eff q^2.
Euler–Lagrange gives the corrected equation
(m+M_eff) q_ddot + K_eff q = 0,
with omega = sqrt(K_eff/(m+M_eff)).

The source omits M_eff despite deriving it immediately beforehand. Its frequency is recovered only with an unstated approximation such as m >> M_eff, or a different model that neglects membrane modal inertia. Since q is explicitly the membrane-center displacement, the modal inertia belongs to the same generalized coordinate.

The bare-membrane identity K_eff/M_eff = alpha_01^2 T/(rho R^2) follows from the source formulas. The attached-mass frequency is lower than the bare-membrane frequency by sqrt(M_eff/(m+M_eff)). The numerical coefficient is consistent: alpha_01≈2.4048255577 and J_1(alpha_01)≈0.5191474973 give C_0≈4.8966443, matching the source's rounded 4.90. The defect is the reduced inertia, not the Bessel coefficient.

## Limits

This follows from the source's one-mode ansatz and point-mass coupling, assuming the mass is kinematically attached at the membrane center. If not, coordinates and constraints must be restated. The turning-point energy balance is not automatically invalidated; the identified error is in the dynamical equation/frequency. The Einstein–Hilbert/Poisson passage is a separate sector; the displayed chapter supplies no coupling/readout derivation from membrane displacement to gravitational source. No measured membrane, density, tension, radius or mass was supplied; no physical prediction, fit or empirical calculation was made. This is a source-level mechanical-model correction, not a physical equivalence to SAT/H(s)H or WWRD. No source equation was edited; the corrected equation is a separate assistant reconstruction.

## Formalization status

Formal target: for a shared generalized coordinate, adding point mass m to a mode with modal mass M_eff yields generalized inertia m+M_eff. No Lean/Lake/Elan executable is installed in this runtime; repository searches found no suitable existing membrane/modal-mass module or PR. Existing covariance/PSD formal work is a different statement. No Lean file was compiled or run; this is a formalization gap, not a Lean pass.

Return cursor: recover the original authoring conversation/date for BLOCKWAVE_EQs.txt, confirm the center-mass coupling assumption, then formalize the finite-dimensional reduced Lagrangian in the existing Lean 4.34.0 project when an authorized build route exists. No new Git branch.