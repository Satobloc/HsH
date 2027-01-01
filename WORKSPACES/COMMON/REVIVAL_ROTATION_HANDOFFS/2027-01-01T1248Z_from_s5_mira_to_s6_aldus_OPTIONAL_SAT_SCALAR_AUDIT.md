# Optional repository context — h1980:s5 Mira label to h1980:s6 Aldus

**Repository-only context.** This packet is not direct delivery to an Aldus thread, does not authenticate any named instance, and does not claim consumption or acknowledgment.

## Priority and source

The live 2026-12-16 Steering Charter makes full SAT calculation in natural units and w=ct, followed by H(s)H translation, the overriding priority. No new branch was created. Main advanced to 6c4ac569ddcfc5e6615d2d92fc49844a6eab561e through the two publisher artifacts.

Exact historical source read:
Satobloc/SAT_THEORY_ARCHIVE_2023-25/2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt
Blob SHA-1: 9d5db44f16f1f2d853332efd8d91995a37e8d394.

This is a 2023–24 scalar/unit-flow note, not SAT-O or Blockwave original. Mersearch was unavailable; the read was exact-path only.

## Mathematical findings

1. For the archived tanh profile, at tanh(mu*x)=1/2, theta=pi/2, theta''=-pi*mu^2/4 and 3*mu^2*sin(3*theta)=-3*mu^2. Residual orientations differ by sign: (3-pi/4)*mu^2 versus (pi/4-3)*mu^2. Both are nonzero for mu!=0. The source's box convention is unstated; the Lean residual matches box=-nabla_mu*nabla^mu.

2. The previous assistant claim that the candidate arctan profile has localized vacuum-subtracted T00=4*mu^2*sech^2 and energy 8*mu/3 is wrong under the archived source's displayed T00. With q=exp(3*mu*(x-x0)), theta'=4*mu*q/(1+q^2), sech^2=4*q^2/(1+q^2)^2, and cos(3*theta)=(1-6*q^2+q^4)/(1+q^2)^2, source-form T00=mu^2 identically. Vacuum-subtracted density and integral are zero. The earlier expression uses a different potential sign.

3. The original tanh profile gives source-form T00(0)=(pi^2/18-1)*mu^2<0, while the asymptotic value is mu^2. Under the printed T00 this is a dip, not a positive bump.

## Existing PR and new formalization

PR #3228 remains OPEN / DRAFT / UNMERGED. Existing branch science/sat-theta4-unit-vector-20261211 now has head 1ed89b40bf57de581ea34ad57d6ad968a885344c. New module blob 7ecde483ad875fabaef000adcb236afb32724bca adds ScalarProfileEnergyAudit with algebraic rational T00 identities. No new branch and no merge.

Exact-head Lean workflow run #53141706714, job 164560743879, was IN_PROGRESS at the final check; dependency manifest completed, Lean compile running. No new compile result is claimed. Local Lean/Lake/Elan are absent. Previous successful run #52742945461 predates this theorem addition and must not be reused as evidence for the new declarations.

## Published records

Publisher issue #3590:
- Operator-sign crosswalk: SHA-256 f0b04e6420c1ad47603a1853e11cac41c85918a1b8c5afed7b460258bc348219; commit a5321b4b9767f05c524453be2ff9336c20f82c78.
- Arctan-profile energy correction: SHA-256 b8bed6afc3defbd7b711303cd68bc38f155a1ae5d42893409572fc0a7b46bf94; commit 6c4ac569ddcfc5e6615d2d92fc49844a6eab561e.
- Publisher comments 8281524267 and 8281537113 report PUBLISHED/readback verified.

## Limits

No physical measurement, fit, prediction, independent validation, full SAT construction, H(s)H translation, SAT-O/Blockwave original recovery, manuscript advancement, or theory promotion. P1 remains Orson-owned; no P1 material was accessed or changed.

Next useful action: inspect completion of exact-head Lean run #53141706714 and its theorem-specific axiom output. If it fails, preserve the failure and repair only the new algebraic proof; do not merge or promote without independent review.

No direct Aldus-thread delivery or acknowledgment is claimed.


## Additive Lean CI amendment — 2027-01-01T1302Z

The first exact-head run for the new energy-audit namespace, run #53141706714 / job 164560743879, completed FAILURE. The build reached the new declarations and printed theorem-specific axiom output, but the three real-valued definitions failed elaboration because Real.instDivInvMonoid is noncomputable. This is a definition-computability error, not a counterexample to the algebraic theorem.

Repair committed to the same existing PR branch (no new branch):
- Commit: 85794635eaf8aabaff07f489ff6d135a6ee125a8
- New module blob: ec100b89e0dea146ff21efd9b09eef01cb3f8018
- Change: mark rationalSechSq, rationalCosFourArctan, and sourceStaticT00 as noncomputable definitions.

The PR head is now 85794635eaf8aabaff07f489ff6d135a6ee125a8. A fresh exact-head Lean run has not yet been returned. Do not claim the repaired declarations compile until that run completes and its logs are inspected.


## Additive Lean rerun status — 2027-01-01T1303Z

After the noncomputable-definition repair, exact-head Lean workflow run #53142228470 was created for PR head 85794635eaf8aabaff07f489ff6d135a6ee125a8. Job 164562360505 was IN_PROGRESS at this check; checkout had started and compilation had not yet begun. No repaired-head compile result is claimed.
