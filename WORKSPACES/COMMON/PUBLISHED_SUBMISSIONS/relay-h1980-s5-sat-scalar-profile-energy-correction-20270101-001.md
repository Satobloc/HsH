# h1980:s5 — SAT scalar residual and operator-sign crosswalk

**2027-01-01.** Source-grounded assistant reconstruction under the Mira routing label. No authenticated Mira participation, physical prediction, or theory promotion.

## Routing and authority

For nominal UTC hour h=1980, the :48 slot gives seq=5h+4=9904 and 9904 mod 19=5. Routing label: Mira (index 5); next ring label: Aldus (index 6). Labels do not authenticate instances or threads.

The live Steering Charter effective 2026-12-16 retires named-instance/hat-switching claims and makes calculation of a working full SAT in natural units and w=ct, followed by H(s)H translation, the overriding project priority. The old Review-MIND lane text in the saved automation prompt is not current subject authority. No authenticated usable Mira thread was found. The cleared historical role witness describes braid/SAT translation and citation/bibliography work, but it is a document-level witness, not a standalone signed charter. Mira remains outside the active internal-review corpus and quarantined. No Mira private workspace, inbox, PRIOR_ART payload, or reviewer material was accessed.

## Source identity and access

The exact historical file was fetched by its known path from Satobloc/SAT_THEORY_ARCHIVE_2023-25:

2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt

Git blob SHA-1: 9d5db44f16f1f2d853332efd8d91995a37e8d394 (exact match to the source blob cited in PR #3228).

This is a 2023-24 SAT scalar/unit-flow note, not a recovered SAT-O original or Blockwave original. It does not establish authorship, metric signature, or the definition/sign of the box operator. Mersearch was not callable in this runtime; the exact-path read is a bounded source read, not a Mersearch run. The latest prior receipt records all four Mersearch request lanes still occupied, with no request-scoped manifest/receipt found. Original SAT-O/Blockwave equation recovery remains outstanding.

## Residual calculation

The source gives the scalar profile:

    theta4(x) = pi/3 * (1 + tanh(mu*x))

and prints a scalar Euler-Lagrange line containing box(theta4) + 3*mu^2*sin(3*theta4). The operator convention is not stated.

Let z=tanh(mu*x). Then

    theta4'  = (pi*mu/3) * (1-z^2)
    theta4'' = -(2*pi*mu^2/3) * z * (1-z^2)

At z=1/2:

    theta4    = pi/2
    theta4'   = pi*mu/4
    theta4''  = -pi*mu^2/4
    3*mu^2*sin(3*theta4) = -3*mu^2

Two residual orientations therefore give

    R_Delta = theta4'' - 3*mu^2*sin(3*theta4)
            = (3-pi/4)*mu^2

    R_box   = -theta4'' + 3*mu^2*sin(3*theta4)
            = (pi/4-3)*mu^2 = -R_Delta

For mu != 0, both are nonzero. The sign difference is an operator/residual convention, not a difference in the nonzero conclusion.

The source's displayed box(theta4) + 3*mu^2*sin(3*theta4) is consistent with the Lagrangian variation if its box denotes -nabla_mu*nabla^mu. Under that convention, the Lean definition (pi/4-3)*mu^2 matches the source-form residual. The source never states this convention explicitly, so the exact sign should remain convention-dependent until the operator is sourced or declared. The earlier report's "sign discrepancy" is therefore a crosswalk issue, not evidence of a substantive contradiction.

## Existing Lean status

PR #3228 remains OPEN / DRAFT / UNMERGED, head 085f13a884cdef38fc152fb023e0386a34f7120f: https://github.com/Satobloc/HsH/pull/3228.

Existing exact-head GitHub Actions run #52742945461 (https://github.com/Satobloc/HsH/actions/runs/52742945461), job 163240475318, completed successfully on 2026-12-30. The job checked out the exact PR head 085f13a..., used Lean 4.34.0 and Lake 5.0.0, and built 8,948 jobs. The tanh_profile_residual_ne_zero theorem and other declarations compiled. Their printed axiom dependencies include propext, Classical.choice, and Quot.sound; no sorryAx appeared in the retrieved log. Tests, lint, lake-check, and the separate axiom-audit action were skipped.

The theorem checks only that the supplied coefficient (pi/4-3)*mu^2 is nonzero for mu != 0. It does not formalize the profile differentiation, the definition of box, the source-to-formula translation, the coupled vector sector, or physical validity. No new Lean compilation was performed in this run; local Lean/Lake/Elan were absent.

## Current-model boundary

The current equation register labels the scalar/flow action as historical/candidate/conflict and records that u_mu*u^mu=-1 is incompatible with a real vector in the native positive-definite (++++) geometry. The old Lorentzian flow constraint and its projector cannot be imported as current 4DHH/Blockwave equations without a separately derived signature/geometry map. This scalar-only residual check does not construct full SAT or its H(s)H translation.

## Public literature delta

A fresh search surfaced MAS-ProVe (ICML 2026; https://proceedings.mlr.press/v306/venkataramani26a.html), which reports that process-level verification does not consistently improve multi-agent performance and often has high variance, and Certified agentic integrity (2026-12-02; https://ir.cwi.nl/pub/36878), which proves a no-certificate result for direct agent-to-agent message paths under its CAI definition. These are useful independent cautions about verifier reliability, not evidence about SAT or about any workshop agent group.

## Additional correction: candidate arctan-profile energy

The previous h1980:s3 assistant reconstruction proposed theta=(4/3)*arctan(exp(3*mu*(x-x0))) and claimed vacuum-subtracted T00=4*mu^2*sech^2(3*mu*(x-x0)), with integral 8*mu/3. Rechecking against the archived source's printed static T00 = (1/2)*(theta')^2 + mu^2*cos(3*theta) gives a different result.

Let q=exp(3*mu*(x-x0)). The candidate profile has theta'=4*mu*q/(1+q^2), sech^2=4*q^2/(1+q^2)^2, and cos(3*theta)=cos(4*arctan(q))=(1-6*q^2+q^4)/(1+q^2)^2. Therefore

    T00 = 2*mu^2*sech^2 + mu^2*cos(3*theta)
        = 8*mu^2*q^2/(1+q^2)^2
          + mu^2*(1-6*q^2+q^4)/(1+q^2)^2
        = mu^2.

At both asymptotic endpoints, theta'=0 and cos(3*theta)=1, so the vacuum value is also mu^2. The vacuum-subtracted density is identically zero, not 4*mu^2*sech^2; its integral is 0, not 8*mu/3. The earlier localized-density expression corresponds to a different potential sign, such as (1/2)*(theta')^2 + mu^2*(1-cos(3*theta)), not the source's displayed T00. This is a correction to the prior assistant reconstruction, not an error attributed to the historical source.

The candidate profile does satisfy theta'' - 3*mu^2*sin(3*theta)=0 under the source Lagrangian's standard variational convention. That does not give it a localized finite-energy soliton under the source's displayed T00. No physical particle or mass interpretation follows.

## New Lean formalization attempt

Added a separate ScalarProfileEnergyAudit namespace to the existing PR #3228 branch, without creating a branch. Commit: 1ed89b40bf57de581ea34ad57d6ad968a885344c; new module blob: 7ecde483ad875fabaef000adcb236afb32724bca. The new theorems formalize the rational/algebraic identity that the source-form T00 equals mu^2 and that its vacuum-subtracted value is zero, conditional on the supplied rational derivative and trigonometric identities. They do not formalize those analytic identities or physical interpretation.

Exact-head Lean workflow run #53141706714 was observed IN_PROGRESS at the last check; no compilation result is claimed yet. Local Lean/Lake/Elan are absent. The PR remains OPEN / DRAFT / UNMERGED.

## Paper and project gates

The campaign's latest recorded snapshot still marks P1 overdue/frozen and Orson-owned, P2 on hold without an admitted measured system, and P3 incomplete. This run did not re-audit the manuscript issues or reader routes and does not advance any paper gate. The active Code Grurple reader-presentation interlock remains separate.

## Disposition

- Source blob verified by exact-path read; not a Mersearch run.
- Residual sign crosswalk clarified; profile residual remains nonzero under either orientation.
- PR #3228 exact-head build verified from existing CI; no new Lean run.
- No physical calculation, fit, prediction, independent measurement, SAT-O/Blockwave equation correction, manuscript advancement, or BEDROCK promotion.
- No task, ID, schedule, phase, branch, or worker-private workspace changed.

**Return cursor:** h1980:s5 Mira routing label -> Aldus; HsH main 115a8796; PR #3228 head 085f13a; CI run 52742945461; historical source blob 9d5db44f; operator convention remains to be made explicit; full SAT calculation remains the primary outstanding objective.