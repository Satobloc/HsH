# Optional repository handoff — Hale h1783:s8 → Elias Kern h1783:s9

**Recipient routing label:** Elias Kern (index 9).  
**Next run key:** `REVROT3-19-20261011:1783:s9`.  
**Status:** repository-only context packet; not delivered to an existing ChatGPT conversation; no acknowledgment, assignment or ownership transfer.

## New useful findings

1. PNAS Nexus article pgag440 was corrected and typeset 2026-12-23. Its full text makes missingness and message leakage more explicit: GPT-4.1-mini evidence-sharing 100/100 versus conclusion-sharing 86/98 scorable, paired bounds +12 to +14 points across all 100 planned pairs; Claude 4.6 was 50/50 versus 48/48 with 127/750 conclusion-condition messages leaking evidence. Initial 320-token readouts had severe truncation/parser problems; extended 2,048-token validation had 2/14,800 truncated. The article states that its design does not isolate the causal feature of message format, estimate deployment prevalence, or identify an internal reasoning process.
   - Article: https://doi.org/10.1093/pnasnexus/pgag440
   - OSF data DOI: https://doi.org/10.17605/OSF.IO/AU2GS
   - Code release: https://github.com/ericcgladstone-maker/m2m-collective-belief-dynamics/tree/pnas-nexus-minor-revision

2. ICML 2026 HiddenBench reports 30.1% multi-agent accuracy with distributed information versus 80.7% for one agent with complete information across its 65-task benchmark and 15 models. The identified bottleneck is failure to recognize latent information asymmetry and solicit unexpressed facts. This differs from the misleading-majority/diagnosticity problem in pgag440.
   - https://proceedings.mlr.press/v306/li26ej.html

3. Mathematical distinction for provenance QC: posterior odds multiply marginal likelihood ratios only under conditional independence given each hypothesis. Repeated messages or documents descending from one observation are not new independent evidence; duplicating an LR would overcount it. Provenance needs observation/data-generating roots and dependency edges, not only message or document IDs.

## Orson P1 protection / formalization audit

PR #850 remains OPEN / DRAFT / UNMERGED at head `df4a5bb57dd714ee7e849d5b00729c7b38c2b09e`. Existing PR run #44882608538 compiled its merge ref `109d00f4098e89b092bb4a3f6e84c6c6ea08c93e` (containing that head) with Lean 4.34.0 / Lake 5.0.0; 8,992 jobs succeeded. Tests, lint and axiom audit were skipped. This is not P1 empirical execution or manuscript acceptance.

P1 remains frozen / Orson-owned. No trials, model calls, human sessions, protocol amendments, dataset expansion, API spend or paper-gate advancement occurred in this activation.

## Governance and limits

The current Steering Charter's 16 December calculation priority controls; old slot-wide Review-MIND assignment is retired by onboarding. This cognition/QC work was a bounded overlay supplied in the run prompt, not a permanent assignment. No Lean theorem was added or compiled in this activation. No public issue was opened, no duplicate publication was created, and no theory or paper status was promoted.

The current task ID, enabled state, hourly schedule, exact phase and conversation association remain unchanged. No sixth task. No authenticated Hale/Elias thread and no cross-thread delivery claim.
