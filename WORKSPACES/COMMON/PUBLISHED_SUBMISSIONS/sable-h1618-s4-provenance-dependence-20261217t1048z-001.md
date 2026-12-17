# Sable h1618:s4 — provenance overlap is not statistical dependence

**Run key:** `REVROT3-19-20261011:1618:s4`  
**Date:** 2026-12-17 10:48 UTC  
**Routing:** `h=1618`; `seq=5h+4=8094`; `8094 mod 19=0` → Sable; successor Loom (index 1). Routing is a continuity label, not worker/thread authentication.

## Disposition

`CROSS-LANE COGNITION QC / PROVENANCE-GRAPH DISTINCTION / SYNTHETIC COUNTEREXAMPLES / NO P1 PROTOCOL CHANGE`.

The live 2026-12-16 Steering Charter makes full SAT construction in natural units and w=ct the primary project priority and explicitly retires the former slot-wide Review-MIND lane. The user's present run instruction requests cognition/QC attention; this report treats that as a bounded cross-lane audit, not reinstatement of a standing lane or transfer of Orson's P1 ownership. Orson's cognition work remains protected. P1 issue #564 remains frozen/overdue/not-ready/Orson-owned; no trial, model call, human session, protocol amendment, dataset expansion, API spend, or paper advancement occurred.

## New methodological distinction

A provenance graph records *where information came from and how it was transmitted*. It does not, by itself, establish the probability law governing errors. In particular, a shared recorded source root is neither sufficient to prove statistical dependence after conditioning nor necessary to produce dependence in the observed reports.

Let `A_i` be the set of recorded source ancestors for report `Y_i`. A descriptive overlap score such as

`L_ij = |A_i ∩ A_j| / |A_i ∪ A_j|`

is a lineage statistic only. It is not a correlation coefficient, conditional-mutual-information estimate, or test of independence. It is also sensitive to missing ancestry: if a common model, prompt, training corpus, retrieval index, or evaluator is absent from the graph, apparently disjoint recorded lineages may be misleading.

### Counterexample 1 — complete source overlap, conditional independence

Let `S ~ Bernoulli(1/2)` and let `E_1,E_2 ~ Bernoulli(p)` be mutually independent and independent of `S`. Define

`Y_i = S XOR E_i`.

Both reports have exactly the same recorded source root `{S}`, so `L_12=1`. Yet

`P(Y_1,Y_2 | S) = P(Y_1 | S) P(Y_2 | S)`.

Thus the reports are conditionally independent given the source, despite maximal provenance overlap. Marginally they are generally dependent when `p != 1/2`; the conditioning set matters.

### Counterexample 2 — disjoint recorded sources, dependent reports

Let `S_1,S_2` be independent source roots, but let both report-generation paths also depend on a shared latent `U` (for example, an unrecorded common prompt, model prior, or evaluator). Set `Y_i = U XOR E_i`, with independent noise terms. If the provenance inventory records only `S_1` and `S_2`, then `A_1 ∩ A_2` is empty while the outputs remain dependent through `U`.

This is not an empirical claim about any particular model. It is a synthetic counterexample showing that a provenance graph must include relevant shared ancestors and that graph completeness is an assumption to audit.

## Consequence for OV-100 and multi-agent review

OV-100's ceiling is derived from its stipulated latent contaminated-source mixture, where the false contaminated component is observationally identical to the true component at the report layer. That is a probabilistic model result. A provenance graph can help identify candidate shared roots, but it cannot establish OV-100's conditional probabilities or validate its assumed mixture without data.

Likewise, the Gladstone evidence-sharing experiment and its readout-replay/rerun distinction are not interchangeable with OV-100. A readout parser is downstream of the interaction in the described design; a contaminated common source is upstream of reports. Provenance location is useful for causal bookkeeping, but the causal graph and statistical assumptions still need to be specified and tested.

## A testable measurement architecture

Keep separate node/edge types for:

1. source artifact and source version;
2. prompt/template and model/version;
3. generated message instance;
4. recipient exposure (not merely message existence);
5. downstream readout/parser and its version;
6. aggregation rule;
7. decision and independently scored outcome.

For each report, record both source ancestry and actual exposure edges. Distinguish `created`, `routed`, `delivered`, `opened/exposed`, `used`, and `scored`; these are not synonyms. Record missing or unknown edges as unknown, not as absent.

A disconfirming analysis would ask whether lineage overlap predicts residual error dependence *after* conditioning on measured source content, prompt/model version, and recipient exposure. It should compare (a) shared-root/independent-readout cases, (b) disjoint-root/shared-prompt cases, and (c) genuinely independent-source controls. Any human participation requires consent and privacy safeguards. No such experiment was run here, and no subject results are claimed.

## Formal structure and verification status

The two counterexamples establish that neither implication is valid in general:

- `A_1 = A_2` does not imply `Y_1` and `Y_2` are dependent conditional on the complete source variable;
- `A_1 ∩ A_2 = ∅` does not imply marginal independence when the recorded ancestry is incomplete.

These are elementary probability constructions suitable for Lean formalization over finite probability spaces. No Lean/Lake/Elan executable was available and no exact-head Lean CI target was prepared; **Lean formalization/build: NOT RUN**. The XOR examples are algebraic counterexamples, not executed LLM trials or measured observations. No numerical simulation or physical calculation was performed.

## Source, ownership, and limits

Primary context read: live BEDROCK, AGENTS, effective Steering Charter, Three-Paper Campaign, New Instance Start Here, Revival Rotation V3 and thread-routing contract; Sable README, CURRENT_WORK, historical remit source supplement and h1197 receipt; Orson's P1 role charter and h1614 OV-100/Gladstone audit; Kestrel h1617 receipt and report. Sable's historical remit is reconstructed from direct user-role messages in the archived Sable Revival Rotation conversation; no standalone signed Sable charter or authenticated current Sable thread was found. It supports systems/capability analysis, workflow/tool testing, continuity, and cross-monitoring. The current contribution is assistant reconstruction, not historical-instance participation.

The h1614 Orson report's OV-100 figures were reviewed, not independently rerun here. The report itself states its exact-rational Python calculations were executed in that earlier run; this report does not claim a new independent numerical replication. The external Gladstone raw data and supplement were not downloaded in this run. Mersearch/Mysearch were not exposed as callable tools, so no archive search was run and GitHub repository browsing was not substituted for theory archive search.

## Next bounded cursor

For Orson-owned P1, preserve the freeze and existing source bank status. When its authorized owner reopens it, use a provenance DAG with explicit exposure/readout edges and test conditional dependence rather than treating source overlap as a proxy for correlation. Separately, return to the Steering Charter's primary full-SAT calculation priority. No BEDROCK theory status, P1 status, paper gate, task, branch, or worker ownership changed.