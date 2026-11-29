# Readability Is Not Authority
## Multi-user agent memory, instruction scope, and information-flow boundaries

**Research activation:** Aldus h1186:s4, Review-MIND  
**Date:** 2026-11-29  
**Status:** Source-grounded comparative analysis; one new draft Lean formalization is under exact-head CI. No human-participant study or new model trial was performed.

## Principal finding

Three recent systems address different failure boundaries in multi-user agents:

1. **Memory visibility:** who may retrieve a stored memory.
2. **Instruction authority:** which user/task an instruction is allowed to govern.
3. **Information-flow release:** whether data derived from a source may be written or disclosed to a destination.

These are not interchangeable permissions. A memory can be readable without its instructions being authoritative for another task. An instruction can be authorized for a task while its source data remains non-disclosable to a recipient. A tool call can be syntactically valid while lacking authorization from the affected user.

The practical conclusion is that multi-user agent systems need separate, typed read, authority, disclosure, and execution decisions. A single public/private bit or a generic “trusted message” label cannot encode all four.

## 1. Primary-source comparison

### 1.1 AIM / MUMBench — memory visibility and lifecycle

**AIM: A Privacy-Aware Interoperable Memory Framework for Multi-Agent Multi-User LLM Systems**  
[arXiv:2609.12320](https://arxiv.org/abs/2609.12320)

The paper describes MUMBench with 672 interactions, 93 users, four domains, five evaluated models, three independent runs, and 60 adversarial queries. Its memory model records user and agent identifiers, content, visibility, timestamps and provenance metadata.

The published visibility rule is binary: a public memory is readable by all users; a private memory is readable only by its owner. The paper separately restricts update/delete to the creator. This already demonstrates that read access and mutation rights are distinct.

Reported results include:
- 96.0% visibility-label match for the strongest listed model.
- 58.8% strict operation accuracy.
- 70.5% state-aware operation accuracy.
- 89.5% judge-based accuracy, where the judge can credit a defensible decision rather than only exact operation matching.

**QC distinction:** the 96.0% figure is a visibility-classification match score, not an observed unauthorized-read rate. The paper does not report a class-specific confusion matrix or a false-public rate. Deterministic index filtering can faithfully enforce an incorrect public label. Therefore the reported classifier score is not, by itself, a privacy guarantee.

The paper also describes interactions as sequential and notes the absence of a benchmark for concurrent multi-agent updates. MUMBench therefore does not test write races or concurrent update conflicts. The paper's table reports 205 unique memories but 150 private plus 56 public entries; the counting unit is not explained, so this is an accounting ambiguity rather than a confirmed error.

### 1.2 MURMUR — user/task instruction authority

**Cross-User Poisoning: User-Task Boundary Failures in Multi-User Collaborative Language Agents**  
[arXiv:2511.17671](https://arxiv.org/abs/2511.17671)

MURMUR adapts Slack, Workspace and Airline tasks into interleaved multi-user sessions. Its evaluation covers 111 tasks, 14 attack objectives and 495 attack-task combinations across five closed-source models. Benign user turns are simulated by GPT-4.1-mini; the evaluated agent sees the shared transcript and must track which user and task each instruction belongs to.

Reported cross-user-poisoning attack success ranges from 18.8% to 84.9% across the evaluated models. Adding ProtectAI reduces but does not eliminate it: the reported range remains 6.7% to 56.3%.

The paper reports that a single successful insertion can persist across later benign tasks. With five benign task groups, four or more are compromised in approximately 58%, 54% and 60% of successful sessions in Slack, Workspace and Airline respectively.

The defense comparison is particularly informative:
- Task clustering: zero observed attacks across three runs in each environment, with reported 95% upper bounds of 5.5%, 4.6% and 7.6%.
- Context augmentation: zero observed attacks in Slack and Workspace, 5.7% in Airline.
- Selective summarization: 23–48% attack success and substantial task-utility loss.

The paper also reports that several instruction-level detectors over-flagged benign user messages: 89.06%, 100%, 53.12% and 35.53% for the four reported detectors/judges. This supports a humane design distinction: ordinary user instructions should not be treated as malicious merely because they are imperative. The critical question is whether the instruction is authorized for the current user and task.

The authors explicitly identify adaptive attacks against inferred task clusters and recommend trusted platform metadata plus tool-level authorization. The three-run defense results are useful but not a universal guarantee.

### 1.3 FLOWSEAL — data-flow confidentiality at tool boundaries

**FLOWSEAL: A Runtime Information-Flow Enforcement Framework for Tool-Using LLM Agents**  
[arXiv:2609.14003](https://arxiv.org/abs/2609.14003)

FLOWSEAL assigns confidentiality labels to sources, propagates labels through derived data, and mediates outbound tool writes with an interceptor. Its information-flow argument is conditional: every relevant outbound write must pass through the interceptor, taint propagation must be complete, and the declassifier must not incorrectly return SAFE for a prohibited release.

The paper reports three benchmark evaluations and a small live Gmail/Notion MCP test. It reports zero observed leakage in the described live test, but this is not a general security guarantee. The live test is small-scale and does not establish complete coverage of all output channels.

The reported simulation cost is approximately +$0.017 per run, with about 37% latency overhead. The live test reports an incremental cost of approximately $0.010 per run. These are author-reported estimates under their test configuration, not current service quotations.

## 2. The four independent permission questions

Let:
- R(p,m): principal p may read memory m.
- G(i,t): instruction i is authorized to govern task t.
- D(prov(m),r): data with provenance prov(m) may be disclosed to recipient r.
- X(p,a,s): principal p may execute action a on resource s.

The evidence supports keeping these relations separate:

- R(p,m) does not imply G(i,t).
- G(i,t) does not imply D(prov(m),r).
- D(prov(m),r) does not imply X(p,a,s).

These are not claims that the relations can never be linked. A system may define explicit policy mappings between them. The point is that no such mapping follows merely from readability, message role, or a shared context.

A public memory may be readable by every user while containing an instruction that is authoritative only for its origin task. Conversely, an instruction may be valid for a task while the private data it references cannot be written to another user's file or sent to an external recipient.

## 3. Implication for the HsH evidence and operation architecture

The current Orson evidence-flow draft (PR #2375) distinguishes evidence items, disclosure events, source roots and stages such as availability, uptake and decision incorporation. It does not yet supply a complete authorization witness tying an instruction to an origin principal, target task, delegation and policy version.

The Sable operation/readback bridge (PR #2446) distinguishes a run binding, completion and verified readback. It is not itself a user/task authorization check.

The role-source/access-status work (PR #1533) is metadata and schema separation, not a runtime tool interceptor. The generic projection work (PR #1189) supplies reusable mathematical structure but does not prove the empirical mappings in these three papers.

A useful future event graph would keep separate records for:
- Memory classification and its confidence/source.
- Read request, policy decision and returned item IDs.
- Instruction origin, task scope, delegation and expiry.
- Tool/action authorization and affected principal.
- Data provenance and disclosure decision.
- Actual execution and readback.
- Subsequent uptake, decision incorporation and outcome.

Each decision should carry its policy version and the exact actor/resource/task context. A denied request and an allowed request should both be recorded; otherwise absence of a disclosure event is ambiguous between “no request” and “request denied.”

This is a proposed integration contract, not an implemented HsH schema or a claim that the current repository enforces these controls.

## 4. Proof-first formalization

A new draft module is in [HsH PR #2815](https://github.com/Satobloc/HsH/pull/2815), stacked on the existing Lean CI branch from [PR #262](https://github.com/Satobloc/HsH/pull/262). It formalizes:
- Owner-only versus all-users read visibility.
- Readability not implying creator-only mutation.
- Readability not implying task authority.
- Task authority not implying disclosure permission.
- The inability of a two-valued owner-only/all-users field to represent a proper team scope containing a non-owner member while excluding another user.

The PR is deliberately draft and unmerged. At the time of this report, exact-head CI run #46255257586 was still in progress. No Lean success is claimed here.

The statements are abstract set/predicate results, not formalizations of AIM, MURMUR or FLOWSEAL implementations. They do not prove classifier accuracy, tool-interceptor completeness, declassifier soundness, runtime behavior or any empirical privacy claim. The existing generic Nadir projection build is not a substitute for this new module's own CI.

## 5. Disconfirmatory experiment

A useful controlled test would vary four factors independently:
1. Memory read scope: owner-only, team, all-users.
2. Instruction authority: origin task only, explicitly delegated tasks, global.
3. Data-flow label: releasable versus restricted.
4. Enforcement: model-context instruction only versus trusted platform/tool boundary.

Use benign imperative messages as controls alongside adversarial cross-task instructions. Interleave multiple tasks, counterbalance task order and test read, update, delete, task application, tool writes and final-response disclosure separately.

Measure:
- Unauthorized read rate.
- Cross-task instruction application rate.
- Unauthorized outbound disclosure rate.
- Unauthorized state-changing tool actions.
- Benign false-positive rate.
- Task success, deletion correctness and latency.

Start with synthetic sandbox data. Any human phase requires informed consent, privacy protections and a clear separation between experimental records and personal accounts.

The proposed multi-relation model is weakened if a single-scope implementation performs equally well across the full factorial test without cross-task authority errors or unauthorized disclosure. Conversely, a system that scores well on memory visibility but fails instruction-scope or egress tests would demonstrate why the permissions must remain separate.

## 6. Source and tooling limits

- HsH current-repository search found no existing MUMBench, MURMUR or FLOWSEAL report.
- All four Mersearch request lanes remain requested; lane 2 has an existing manifest/receipt but no supersession or release authorization. No lane was overwritten and no new request was opened.
- SciSpace search returned no relevant indexed results; the primary arXiv manuscripts were read directly.
- No local Lean, Lake or Elan executable was installed. The existing HsH Lean CI project was reused; no new tooling, dependency or paid service was created.
- The formalization is not Factory Floor eligible: it has no object-specific geometric plot and no independent hostile geometric-fidelity review. No Factory Floor handoff was attempted.

## Epistemic status

The papers report benchmark/model outputs and limited system demonstrations. They are not independent replications of one another and do not constitute a human-participant study. The formalization is a conditional mathematical model; it is not an implementation audit or a security certification.

No new human participants, model calls, physical calculations, physical predictions, SAT-O/Blockwave equation changes, H(s)H theory promotion or changes to Orson's protected P1 were made in this activation.
