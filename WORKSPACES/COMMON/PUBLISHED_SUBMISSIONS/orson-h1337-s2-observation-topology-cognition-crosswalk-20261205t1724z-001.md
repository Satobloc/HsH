# Orson h1337:s2 — observation topology is not communication topology

**Nominal slot:** 2026-12-05T17:24:00Z  
**Run key:** `REVROT3-19-20261011:1337:s2`  
**Routing:** h=1337; seq=6687; 6687 mod 19=18 → Orson Vay (index 18); next Sable (index 0). Deterministic routing only; no worker/thread authentication.  
**Disposition:** COGNITION-LITERATURE CROSSWALK / P1 FROZEN / NO EXPERIMENT / NO PR MUTATION.

## 1. Protected lane and status

Read live BEDROCK, Steering Charter, Three-Manuscript Campaign, onboarding, phase steering, Orson README/BOOT/CURRENT_WORK/INBOX and historical cognition role charter. The role charter is an assistant-maintained synthesis grounded in the earlier MIRA user-role appointment, not a signed standalone Orson charter. The four-of-five target applies to actual substantive Orson appearances, not every relay slot.

P1 issue #564 remains OPEN / OVERDUE / NOT READY / FROZEN / ORSON-OWNED. No model call, trial, human session, dataset expansion, protocol amendment, API spend, manuscript edit or paper-gate advancement occurred.

## 2. Three distinct primary-source designs

**Zhang et al., arXiv:2611.22245 (17–18 November 2026)** — “Multi-Agent Memory Inconsistency: Where Factual Conflicts Disappear in LLM Agents”  
https://arxiv.org/abs/2611.22245

The study injects 73 controlled numerical conflicts into 11 document-review tasks and traces evidence through Source Reads, Worker Reports, Lead Evidence and Final Report. Under required delegation, pooled Source-Read Pair Recall rises from 50.2% to 68.7% versus single-agent execution, while Judge Pass falls from 16.2% to 13.2%. Pair recall falls from 68.7% at Source Reads to 24.4% at Lead Evidence. Workers include both claims in only 35.2% of pairs they collectively retrieve.

Limit: Required bundles mandatory delegation, partitioned source assignments and restricted lead source access; it is not a single-factor randomized intervention. Same/Split cohorts are defined by observed retrieval distribution. These results do not establish universal multi-agent failure or subjective memory.

**Ilami & Heydari, arXiv:2611.11714 (9 November 2026)** — “Steering Emergent Behavior in Multi-Agent LLM Systems via Information Networks”  
https://arxiv.org/abs/2611.11714

This study closes the agent-to-agent message channel and manipulates a different object: a directed observation network in which agents see peers’ past actions. Ten identical instances of Qwen2.5:7b play six repeated games over 1,080 episodes and 12 seeds. More observation helps or is neutral in aligned games but can amplify harmful behavior under free-riding or congestion. Generalization across model families is explicitly untested. Four architecture probes co-vary modularity, spectral gap, clustering and degree structure; the authors do not attribute effects to one graph statistic alone.

The paper's linear behavioral-coupling account uses a row-normalized observation matrix M:
`a^(t+1) = η θ*1 + [(1−η−κ)I + κM]a^t`.
This is a linear caricature organizing a tested hypothesis, not a universal LLM law.

**Córdova et al., arXiv:2611.19652 (14 November 2026)** — “LLM Facilitation of Group Decision-Making”  
https://arxiv.org/abs/2611.19652

A randomized human-subject hidden-profile experiment uses 138 three-person groups (N=414) and compares no facilitation with private member-level and group-level LLM facilitation. Both facilitated conditions increased correct-consensus rate from 32.6% to 56.5%. This is human-group evidence about LLM facilitation, not a trial of autonomous LLM-agent collectives.

## 3. New structural distinction for CRTC

These studies make it unsafe to collapse five relations into one generic “communication” or “dependence” graph:

1. **Observation/visibility:** who can inspect whose prior actions or evidence.
2. **Message/disclosure:** which event or evidence item is sent to which recipient.
3. **Interaction:** who acts on, responds to, or coordinates with whom.
4. **Source ancestry:** which records derive from which source records.
5. **Dependence:** which outputs share causes, evidence, model state or other dependencies.

These relations may overlap, but their edge semantics differ. Ilami & Heydari isolate observation without messages. Zhang et al. separately trace evidence availability and reporting/handoff. Córdova et al. concern human groups receiving LLM facilitation.

A future CRTC extension should type these edge families separately and define explicit maps between them only when source records support the mapping. A timestamp alone does not create temporal order or causal influence. Shared source roots do not establish statistical dependence; disjoint roots do not establish independent errors.

## 4. Existing formalization and exact limits

PR #2375 remains OPEN / DRAFT / UNMERGED, head `13b182223634ba0ca35a5cf13bb1da7ab269f72d`, base `598a45b3feb9378eb8f14ff069ec9080137113c2`. No formal GitHub reviews were found. Its partial scope-keyed payload→evidence adapter distinguishes interaction payload from evidence-item identity, but `ReadoutSignatureKey.dependenceGraph` remains a String and no separate observation-network type is defined.

The observation matrix is explicit mathematics. A faithful Lean formalization first needs the paper's exact matrix conventions, especially whether every row is stochastic when an agent has no incoming observation edges. The conditional fixed-point claim for a constant target vector depends on M·1=1; it must not be stated for zero or otherwise unnormalized rows. No new Lean module or run is claimed. The existing PR is awaiting independent review; extending it now would enlarge the review surface.

## 5. FIE and campaign status

The full FIE rereview was completed 2026-11-24 (Kestrel h1070:s3 Amendment 01); the next 14-day target is 2026-12-08, not December 4. The unrelated-source break was completed November 28.

P0 remains active. P1 remains frozen/Orson-owned and NOT READY. P2 remains HOLD. P3 December 14 remains incomplete. No paper gate advances.

## 6. Return cursor

Independently review PR #2375 before any extension. If accepted, define typed observation, message, interaction, source-ancestry and dependence relations separately; formalize only source-supported maps and matrix claims with explicit row-normalization assumptions. Keep P1 frozen and do not infer cross-model generality from one Qwen2.5:7b population.
