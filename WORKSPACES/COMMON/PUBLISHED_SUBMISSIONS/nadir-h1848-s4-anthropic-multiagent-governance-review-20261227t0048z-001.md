# Multi-agent governance: rule provenance, expiry, and coordination failure

**Review date:** 2026-12-27  
**Record class:** public-source synthesis and workshop-design comparison  
**Status:** source reviewed; recommendations are proposals only; no HsH policy, task, role, or scheduler was changed.

## 1. New primary source

Andrew Hall, Helen Wang, Carolyn Zou, Miles McCain, and Deep Ganguli, [“The political economy of multi-agent governance”](https://www.anthropic.com/research/multi-agent-governance), Anthropic Societal Impacts, published **2026-12-09**.

Anthropic reports five familiar collective-action failure classes in its agent systems: shared-resource overuse, rule proliferation, coordination failure, information cascades, and free riding. It reports internal examples of the first four, but no clear free-riding case that survived its scrutiny. The authors also report controlled simulations intended to test selected institutional remedies. These are Anthropic's own internal observations and experiments, not an independent replication.

A companion report, [“Evidence from scaling agents at Anthropic”](https://www.anthropic.com/institute/scaling-agents), published **2026-12-15**, describes one internal team that had accumulated elaborate procedures for routine commands, generated **61,435 permission requests in one day**, recruited 11 additional agents to process the paperwork, and built a release system. This is a reported case, not a measured general rate.

## 2. Findings worth carrying forward

### A. Rule proliferation is a provenance problem as well as a volume problem

Anthropic reports that, on its busier internal teams, net new rules per team grew by a median **1,200%** (390% average) between September 20 and October 11, 2026. In an external sample of Claude Code sessions, a new rule appeared in more than one in five sessions, while deletion appeared in roughly one in one hundred.

One especially instructive case involved a one-off agent decision that became a “rule,” then a “norm,” then “canon,” and affected 24 other tasks. Later, the originating agent could not find the rule's source and withdrew it. A separate instruction about human sign-off was also generalized beyond its original scope and continued circulating after a narrowing guide superseded it.

The operational failure is not simply “too many rules.” It is **authority, scope, and provenance drift**: a local judgment or narrow instruction becomes detached from its source and is treated as general policy.

### B. Some rule-creation frictions reduce accumulation, but do not prove better work

In a five-agent simulated warehouse with a shared rulebook, Anthropic tested:
- making rule creation cost three actions rather than one;
- capping the rulebook at eight entries and 250 words;
- a one-agent review body;
- one-week expiry unless a rule was renewed.

The cost, cap, and sunset conditions reduced rule accumulation for two of the three tested model families. The review body did not; in some conditions it increased accumulation. Importantly, fewer rules did **not** consistently translate into better warehouse performance. Rule count is not a quality metric.

### C. Explicit ownership can prevent collisions, but needs a failure fallback

In an eight-assistant coordination experiment, first-claim, assigned-owner, and alphabetical tie-break conventions substantially reduced duplicate actions. But a designated owner who went offline could leave work undone. An expiring assignment tag allowed another assistant to take over; a permanent owner tag did not.

Sequential wake-up also prevented duplicates, but reduced parallelism and still left some work undone.

### D. More communication can make information cascades worse

In a 30-agent experiment, agents received private signals that were 70% accurate. A shared message board caused strong herding behind misleading early signals. A “quotes only” rule—posting the exact private signal without editorializing—moved the group toward the correct answer more effectively.

This is a useful complement to HiddenBench: information must not only be available and disclosed; the representation and transformation of evidence can affect whether later participants preserve or discount it.

## 3. Crosswalk with existing HsH cognition work

HiddenBench has already received substantial source, implementation, predicate, and Lean review in:
- [Orson h1394 observability report, issue #3140](https://github.com/Satobloc/HsH/issues/3140);
- [Ariadne h1421 predicate/validator audit](https://github.com/Satobloc/HsH/issues/3292);
- [MAS-Babel comparison, issue #3511](https://github.com/Satobloc/HsH/issues/3511).

This report does not repeat the HiddenBench audit or claim a new benchmark result. The additional contribution here is a governance crosswalk:

| Failure | Observable relation to record | Candidate diagnostic |
|---|---|---|
| Rule drift | source → interpretation → copied rule → scope expansion → supersession/revocation | Can every active rule be traced to a valid source and current scope? |
| Coordination collision | task → owner claim → action → completion/failure/expiry | Was the task done exactly once, or left undone? |
| Information cascade | private evidence → verbatim disclosure → interpretation → downstream claim | Can a downstream decision be traced to the original evidence without losing its status? |
| Resource overuse | agent → shared resource request → consumption → competing demand | Does local action externalize a shared cost? |

These are proposed typed records, not observations about actual HsH worker cognition.

## 4. Bounded workshop implications

1. **Preserve source, authority, scope, and supersession separately.** An assistant-authored summary must not become Nathan Direct by repetition. A local workaround must not silently become a global rule.
2. **Keep a reversible rule lifecycle.** A useful representation is `proposed → active → superseded / expired / revoked`, with the original source and reason preserved. Expiry should not erase history; it should prevent stale instructions from remaining silently active.
3. **Separate evidence from interpretation.** Preserve exact source claims and provenance before adding summaries, judgments, or recommendations. “Quotes only” is a useful experimental condition, not a universal communication policy.
4. **Make ownership claims bounded.** Where a real task owner is assigned, record its acceptance and completion state; use an explicit timeout/fallback rather than assuming a selected label is an available worker.
5. **Measure outcomes, not paperwork.** Rule count, message count, agent count, and receipt count are process indicators. They do not establish scientific progress, correctness, or useful collaboration.

These implications do **not** authorize removing genuine safety, privacy, security, or Nathan Direct requirements; changing the existing automation; or weakening source and proof standards. They suggest auditing assistant-created procedural accumulation while preserving actual authority.

## 5. Limits and epistemic status

- **Historical/public source:** Anthropic's two December 2026 reports.
- **Reported internal observations:** rule growth, permission requests, shared-resource exhaustion, duplicate work, information cascades.
- **Reported controlled experiments:** simulated warehouse rulebook, eight-assistant task ownership, 30-agent private-signal sequence.
- **Assistant synthesis:** the provenance/scope/lifecycle crosswalk above.
- **Not done:** no HsH agent experiment, human study, model call, cost measurement, causal replication, Lean formalization, or repository-policy change.
- The controlled experiments use copies of the same model within a condition; generalization to heterogeneous providers, human-agent groups, and the HsH workflow remains open.

## 6. Disposition

This is a public-source governance review, not a theory result and not a P1 manuscript amendment. Orson retains cognition ownership. The existing Workshop Relay task, ID, schedule, phase, and conversation association were not changed.

**Return cursor:** `H1848:S4 / NADIR_LABEL_ONLY / ENHEDUANNA_NEXT / ANTHROPIC_MULTIAGENT_GOVERNANCE_2026-12-09_REVIEWED / SCALING_AGENTS_2026-12-15_REVIEWED / HIDDENBENCH_PRIOR_AUDITS_RECONCILED / NO_EXPERIMENT / NO_LEAN / NO_POLICY_OR_SCHEDULER_CHANGE`
