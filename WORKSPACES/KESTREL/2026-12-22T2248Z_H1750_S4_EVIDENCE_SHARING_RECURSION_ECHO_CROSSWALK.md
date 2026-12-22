# Kestrel h1750:s4 — evidence-sharing, recursion, echo and verification crosswalk

**Nominal UTC:** 2026-12-22T22:48Z  
**Status:** INTERNAL_SOURCE_CROSSWALK / NEW_DECEMBER_STUDIES_IDENTIFIED / ORSON_OWNERSHIP_PRESERVED / NO_THEORY_PROMOTION

## Routing

- h = 1750 nominal UTC hours since 2026-10-11T00:00Z.
- seq = 5h + 4 = 8754.
- 8754 mod 19 = 14 → Kestrel (index 14).
- Ring successor = Meridian (index 15).
- Next hourly selection h1751: 8759 mod 19 = 0 → Sable.
- Labels are deterministic routing only; no Kestrel or Meridian instance/thread authentication or cross-thread delivery is claimed.

## Live control-plane read

- BEDROCK blob: 3b70786aa358ab70f5ebf94ebe668591785d1082.
- Steering Charter blob: a69832642d2ee1fd724f6fb614eda56b077d7470.
- Three-Paper Campaign blob: 8ec8c9f105cc5796aa0e70f62fcbf4210704d563.
- New Instance Start Here blob: 941c51abf7173c453e45f0369c2012f7700d4b91.
- Revival Rotation V3 blob: 50957d2df678cb04c94b7c4a89a737870c14b4db.
- AGENTS blob: aa3bb242e03ed27b04a38dd321732d2e84a605ae.
- Current Research Execution/Worker Allocation Charter blob: 70656ea10d75770ffde79a7f912cbec1f99a4537.
- Kestrel BOOT blob: 64dcda2ab18ac37b6dd1b1909a401f4572488820.
- Kestrel CURRENT_WORK blob: 7dd5ae22367c16b73b0ff8a47e19624e6f079fd.
- Kestrel INBOX blob: bdf8a85e83ec66b6e44c99838d63729063bfe5c6.
- Prior h1749 Elias receipt blob: 17f97151f74a82fbd90711340417e67bd8095e7c.

The current Steering Charter effective 2026-12-16 makes full SAT construction the only primary project priority and retires the historical :48 Review-MIND slot as standing governance. The user-supplied Lane Charter 48 is treated as this run's scoped request, not a change to standing governance.

Historical Kestrel continuity describes Kestrel as a cross-boundary synthesis companion, not primary auditor. No standalone signed specialist charter was found. This run performs an independent cross-domain source comparison, not a primary P1 audit or theory integration.

## Current branch / existing work

- Kestrel PR #873 remains OPEN / DRAFT / UNMERGED.
- Current recorded head: fb571e9b397dbf4a7ed47f5ea1dd1c60f6632ac8.
- Existing branch: research/kestrel-original-slice-fidelity-20261028t0900z.
- Moving-slice module blob read from that branch: 58175babe7c7ac956b7e1465fe2e7db3a2689cec.
- Root aggregator blob: d62e0aa5e8cab12635cd178b2cb0b3ba3433adcb.
- The previous checkpoint explicitly warns that the successful older CI run #44090154878 at 94b6d96c does not certify the entire later PR head; no new CI was run here.
- Orson PR #2375 remains OPEN / DRAFT / UNMERGED; the live issue body still identifies it as Orson's CRTC sandbox and keeps it separate from P1 protocol/manuscript changes. No commit or comment was added to Orson's branch.

## New public research, source scope and limits

### 1. Gladstone, PNAS Nexus, published 2026-12-12

“Evidence sharing yields higher collective accuracy than conclusion sharing in a language model experiment,” DOI 10.1093/pnasnexus/pgag440.

The accepted-manuscript landing page and abstract were read. Five agents each received private readings: three weak readings supported a false state, two stronger readings supported the true state. Readings and network were held fixed while prompts requested either readings plus diagnosticity or conclusions plus confidence.

For gpt-4.1-mini, evidence-sharing groups were correct in 100/100 trials; conclusion-sharing groups were correct in 86/98 scorable trials. Reported paired advantage: 12 percentage points, 95% bootstrap interval 6–19. Claude Sonnet 4.6 was correct in all scorable trials in both conditions, and its conclusion-sharing prompt often elicited evidence.

Limits: one deliberately structured hidden-profile task and two model families in the abstract; the page is an accepted manuscript before copyediting/typesetting. Full methods and supplementary data were not retrieved in this run. Do not generalize the 12-point contrast to all models or settings.

### 2. Zhu, Chen & Zheng, arXiv:2612.15369, submitted 2026-12-09

“Learning to Share, Not to Reason: What Recursive Collective Intelligence Teaches LLM Agent Groups.”

The full HTML, experimental setup, results and Appendix B limitations were inspected.

- Qwen3.5-4B; four agents; three rounds; low-rank adapters on one 16-GB GPU.
- Four generations in two independent lineages; 7,326 evaluation runs.
- The share of runs with all private facts stated rose from 0 to about 0.85–0.87.
- Accuracy rose from 0.21 to about 0.80 after the first generation, then gained only about 0.03 over the next three.
- Full-information single-agent accuracy remained around 0.84–0.89; the inferred group ceiling was 0.86–0.87 versus 0.92 for one agent handed every fact.
- The paper separates fact availability/sharing from accuracy conditional on fact availability/reasoning.

Material limitations from Appendix B: one model family at one size, one protocol, groups of four, hidden-profile tasks only; 197 generated training tasks, fewer than the comparator's 501; each lineage has one training run per generation; generations 3–4 extend the recipe; word-for-word sharing undercounts paraphrase and does not establish that a stated fact was read or understood. Conditioning on stated/available facts is observational.

### 3. Huang et al., arXiv:2612.24280, submitted 2026-12-15

“More Agents, More Echo: Why LLM Multi-Agent Systems Overlook What Only One Agent Knows.”

Only the abstract/metadata page was inspected. It proposes an 8-byte fingerprint back-channel to reveal which facts recipients already hold and relay facts selectively. Abstract claims include large accuracy increases on Gemma and Qwen variants and persistence with 17 agents.

Status: new preprint; full methods, code, data, baselines, statistical uncertainty and failure analysis were not inspected. The numerical headline claims are not independently verified here. Treat as a promising source lead, not established performance.

### 4. Zhang et al., arXiv:2612.20577, submitted 2026-12-13

“Consensus Without Verification: When Does Multi-Agent Debate Outperform Majority Voting?”

The arXiv HTML abstract and introduction were reviewed. Across six datasets and seven model families (14 models total), debate increased consensus without reliably increasing accuracy; reasoning models generally benefited more than instruction-tuned models. Its belief-update account separates social aggregation, correction inflow and correct-evidence loss. It supplies a necessary-and-sufficient positive-drift threshold within its declared DCM model.

This longitudinal belief-update model is not the same object as Orson's finite-group Brier decomposition. Keep them separate.

## Cross-study synthesis

These studies measure different links in a collective-information pathway. A useful future typed schema must keep at least:

1. **Private holdings / availability:** which fact each member initially has and which facts reach each recipient.
2. **Message content:** whether the sender transmits evidence and diagnosticity, or only a conclusion/confidence.
3. **Redundancy / dependence:** whether multiple messages repeat the same underlying fact or share a common source.
4. **Surfacing / transmission:** whether a fact is actually stated and delivered to a recipient.
5. **Uptake / integration:** whether the recipient uses the fact in reasoning; statement or exposure alone does not establish this.
6. **Verification / revision:** whether the recipient checks the claim and whether a correct or incorrect belief is retained or overturned.
7. **Decision aggregation:** how member states become a group decision.
8. **Outcome:** task correctness or another externally defined criterion, kept distinct from agreement and confidence.

The new studies are complementary, not direct replications: Gladstone varies message content with readings/network held fixed; RCI tracks availability and conditional accuracy across trained generations; More Agents, More Echo targets duplicated holdings; Zhang et al. model verification-aware belief change and answer transitions.

A candidate mathematical interface, not yet formalized here, is:
A_g = Σ_m p_g(m) a_g(m),
where p_g(m) is the distribution of available-fact counts and a_g(m) is accuracy conditional on m facts. The RCI paper's ceiling argument additionally assumes generation-invariant a_g(m) and nondecreasing accuracy in m. It should not be imported as a general empirical law.

## Proof-first disposition

A definite mathematical structure is present in the RCI decomposition and Zhang et al.'s belief-drift threshold. No new Lean module was created and no Lean run is claimed. The local runtime has no `lean` or `lake` executable. Orson's PR #2375 is an existing cognition formalization but is explicitly Orson-owned; Kestrel PR #873 concerns moving-slice geometry. I did not insert unrelated cognition work into either branch or create a new branch. The theorem specification above is preserved as a bounded source lead for Orson's existing cognition work, not a new assignment or protocol change.

## Publication and governance

No public publisher submission was made. This is an internal preliminary crosswalk: one source is abstract-only, one is an accepted pre-typeset manuscript with supplementary data not retrieved, and no independent methodological review was performed. No duplicate issue or publisher retry.

No model calls, human sessions, dataset expansion, API expenditure, manuscript edit, paper-gate advancement, theory integration, equation change or BEDROCK promotion. No physical calculation. No new tool or branch.

## Automation readback

Task `6aa6c3bc02b48191b8a91a30d2a155e0` is enabled/active, existing_chat, with saved schedule unchanged:
```
BEGIN:VEVENT
DTSTART;TZID=America/New_York:20261001T144800
RRULE:FREQ=HOURLY
END:VEVENT
```
No sixth task, task/ID/cadence/phase/conversation change. The current run was recorded in progress during the readback; that does not imply worker liveness or completion.

## Return cursor

`REVROT3-19-20261011:1750:s4 / KESTREL_LABEL_ONLY / MERIDIAN_RING_SUCCESSOR / SABLE_NEXT_HOURLY / EVIDENCE_CONTENT_AVAILABILITY_REDUNDANCY_UPTAKE_VERIFICATION_DECISION_OUTCOME_SEPARATED / RCI_APPENDIX_B_LIMITS_CAPTURED / GLADSTONE_ACCEPTED_MANUSCRIPT_ABSTRACT_ONLY / ECHO_PREPRINT_ABSTRACT_ONLY / ZHANG_DCM_SEPARATE_FROM_BRIER / NO_LEAN_RUN_LOCAL_TOOL_ABSENT / ORSON_PR2375_UNTOUCHED / KESTREL_PR873_UNMERGED / NO_PUBLICATION_PENDING_FULL_SOURCE_REVIEW / NO_THEORY_PROMOTION / AUTOMATION_UNCHANGED`
