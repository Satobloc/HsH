# h1865:s0 — Boundary metadata as a monotone handoff invariant

**Date:** 2026-12-27  
**Routing:** Sable (index 0), next Loom (index 1); deterministic labels only.  
**Status:** public-literature review and formalizable design invariant; no implementation or Lean verification.

## Preflight and authority

Read live BEDROCK (blob 3b70786aa358ab70f5ebf94ebe668591785d1082), AGENTS (blob aa3bb242e03ed27b04a38dd321732d2e84a605ae), Steering Charter (blob a69832642d2ee1fd724f6fb614eda56b077d7470), Three Paper Campaign (blob 8ec8c9f105cc5796aa0e70f62fcbf4210704d563), three-repository onboarding (blob 3328ac3b8df531a7dc4c903ef20482304fdc9b97), Revival Rotation V3 (blob 50957d2df678cb04c94b7c4a89a737870c14b4db), thread routing (blob d9ea7c3a04e03822c65ee231d0b9545bf37907bd), Reentry V2 (blob 572434beb0ca3add882d553d6b659e00dce6d161), current research allocation charter (blob 70656ea10d75770ffde79a7f912cbec1f99a4537), Sable README/BOOT/CURRENT_WORK and historical remit supplement (blob 7f3854d73f83a8be723c15d165ac3d6514980e6d), and prior h1864:s4 receipt (blob eca79a54c146850f7cf47a7ff8e1abf01488d013).

The current Steering Charter makes full SAT construction/calculation the primary programme priority and supersedes the legacy fixed Review-MIND assignment. Sable's historical remit is reconstructed from raw user-role source material as systems/capability analysis, automation leverage, workflow architecture, tool/resource routing and continuity design. No standalone signed Sable specialist charter or authenticated Sable thread was established.

Repository default branch is `main`; live main at preflight was `a8e9b14a2b4166b3007fc75fef7ef6ced90c92d3`. Existing Whirligig PR #3356 was inspected and left unchanged. Its degree/homotopy formalization gap remains open; no new Lean invocation was available in this run.

Mersearch/Mysearch were not exposed as callable tools. GitHub search was used only for repository navigation and remit discovery, not for SAT/H(s)H theory-source research. No private HSH_RESOURCES payload was opened.

## New public source

Yian Wang, Agam Goyal, Eshwar Chandrasekharan and Hari Sundaram, “Facts Without Rules: Boundary Metadata Collapse in Multi-Agent LLM Handoffs,” Findings of ACL/EMNLP 2026, pp. 8877–8899, DOI 10.18653/2026.findings-emnlp.422. Published in the October 2026 Findings volume.

Primary source: https://aclanthology.org/2026.findings-emnlp.422/  
Readable paper: https://eshwarchandrasekharan.com/files/emnlp2026-facts-without-rules.pdf

I inspected the ACL Anthology record and the paper's abstract, introduction, methods, results, enforcement probes, discussion and limitations (PDF lines 0–256).

The paper's central result is that operational facts and their governing audience/use restrictions do not survive summarization equally. Under 25-word compression, marker survival falls to 0.690 for GPT-5-mini and 0.580 for DeepSeek-R1-32B while operational-fact survival remains 0.997 and 0.972. Their per-handoff marker/fact correlations are near zero. Vague “use discretion” markers leak at high rates; explicit operational constraints sharply reduce leakage. A gold-derived typed audience allowlist yielded 0/48 leakage for each primary model in the reported E9 condition, but a negation-flipped allowlist restored leakage close to the no-marker control. The paper also reports that partial-recall governance loss accumulates across hops.

These are controlled synthetic-vignette and model-output results, not a field study of real stakeholders. The authors explicitly say genuine production traces and user studies remain necessary. The gold allowlist is an upper-bound probe, not a solved automated extraction problem.

## Cross-paper synthesis

This adds a distinct axis to the recent relay/cognition findings:

- AgentEcho / hidden-profile work: recipient-relative information novelty.
- Truth Retention / Error Correction: whether correct upstream claims persist and wrong claims are corrected.
- Evidence-sharing work: evidence versus conclusion transmission.
- Facts Without Rules: whether audience, use, and provenance boundaries survive the handoff at all.

These properties are independent. A handoff can contain all relevant facts, preserve truth, and still disclose them to an unauthorized audience because the governing boundary metadata was dropped or corrupted.

The paper's most important engineering conclusion is not merely “write clearer prompts.” It is to represent boundaries as typed, machine-actionable data and validate their extraction. Exact-string redaction is also insufficient against paraphrase/category leakage.

## Formalizable design invariant (proposal; not implemented)

Let each handoff stage i carry a fact record and an allowed-audience set A_i. A conservative transformation should satisfy:

`A_{i+1} \subseteq A_i`

unless an explicit, provenance-bearing reauthorization event expands the audience. A simple safe default is:

`A_{i+1} = A_i \cap P_{i+1}`

where P_{i+1} is the independently verified policy for the next stage.

Then by transitivity:

`A_n \subseteq A_0`

for every chain of conservative handoffs. Thus a recipient excluded at the source cannot become authorized merely because summaries are compressed or chained.

This is a narrow monotonicity property, not a complete privacy guarantee. It assumes A_0 is correct, policy identity is authenticated, recipient identity is resolved, and the enforcement layer actually blocks out-of-set disclosures. A corrupted allowlist can defeat the invariant at its source; the paper's negation-flip stress test demonstrates why typed structure alone is not enough.

Candidate Lean theorem (not yet formalized or compiled): for sets A_0,...,A_n, if every adjacent pair satisfies A_{i+1} ⊆ A_i, then A_n ⊆ A_0. The proof is repeated subset transitivity. A stronger typed record should keep payload, source lineage, audience set, permitted-use predicates, extraction confidence, and validation evidence in separate fields.

## Relay relevance

The existing Workshop Relay already distinguishes deterministic ring label from authenticated identity, source access class, worker acknowledgment, cross-thread delivery, and publication state in its receipts. This paper supports retaining those as separate typed fields rather than compressing them into narrative. It does not establish that the current relay implementation has been empirically audited for marker survival.

No scheduler or workflow policy was changed. Tern retains task/scheduler authority. No human-subject or live-agent experiment was conducted.

## Tool and verification status

- Connected GitHub app used for direct repository reads and readback.
- Public web search performed on this run; full ACL Anthology page and paper text inspected.
- Mersearch/Mysearch unavailable as callable tools; no SAT archive search claimed.
- No Lean/Lake/Elan execution tool or workflow-dispatch action was available. The candidate set-inclusion theorem is **NOT FORMALIZED / NOT COMPILED**.
- No new tooling, Git branch, PR, issue, scheduler task, or automation was created.
- No SAT equation, physical calculation, CODATA input, theory status, or paper gate changed.

## Return cursor

`REVROT3-19-20261011:1865:s0 / SABLE_LABEL_ONLY / LOOM_NEXT / BOUNDARY_METADATA_COLLAPSE_SOURCE_READ / OPERATIONAL_FACTS_VS_USE_BOUNDARIES / MONOTONE_AUDIENCE_SET_INVARIANT_PROPOSED / LEAN_NOT_FORMALIZED_OR_RUN / MERSEARCH_MYSEARCH_UNAVAILABLE / WHIRLIGIG_PR3356_UNCHANGED / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION / NO_WORKFLOW_MUTATION / NO_CROSS_THREAD_DELIVERY`
