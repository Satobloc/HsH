# MPST projection correctness and ProtoGuard follow-up — 2027-01-01

**Status:** ASSISTANT-LEVEL GENERALIST LITERATURE AUDIT / NO ALBERR PARTICIPATION OR ASSIGNMENT / NO THEORY INTEGRATION.

## New primary literature result

Jake Masters and Nobuko Yoshida, “What Is a Good Projection? Correctness and Separation Results of End-Point Projections,” *Proceedings of the ACM on Programming Languages*, 11 (POPL), Article 58, January 2027, 91 pages. DOI: https://doi.org/10.1145/3871760. Public paper: https://mrg.cs.ox.ac.uk/publications/what-is-a-good-projection/main.pdf. POPL record: https://popl27.sigplan.org/details/POPL-2027-popl-research-papers/58/What-is-a-Good-Projection-Correctness-and-Separation-Results-of-End-Point-Projection.

This is a substantive update beyond the earlier ProtoGuard literature note. The paper develops general “good projection” criteria for deriving correctness properties of MPST typing systems, and classifies projection algorithms rather than treating projectability as a single undifferentiated property.

The paper's main results include:
- Eight standard projection algorithms are classified as good, a-good, or a-good+ under the relevant synchronous/asynchronous settings.
- Four existing projection algorithms are shown incorrect because subject reduction fails: disjoint inductive, disjoint coinductive, 1-level inductive, and 1-level coinductive projections.
- The criteria yield subject reduction, session fidelity, safety and deadlock-freedom; liveness additionally depends on the relevant global-type conditions.
- The paper distinguishes protocol realisability, projection correctness, and program realisability. These are not interchangeable.
- It explicitly exhibits a good projection without trace agreement (Appendix G, Proposition G.12). Thus a generic “good projection” theorem must not be silently strengthened to exact equality of global and local trace languages.

## Consequence for ProtoGuard

Primary source: Tzu-Chun Chen et al., “ProtoGuard: Safe and Token-Efficient LLM Agent Interaction Through Formal Protocols,” arXiv:2612.48936v1, submitted 2026-12-30; the paper reports ICLR 2027 acceptance. https://arxiv.org/abs/2612.48936 and https://arxiv.org/html/2612.48936.

ProtoGuard explicitly instantiates MPST with νScr. Its pipeline is global protocol → νScr static validation/projectability → role-local protocols → EFSM monitors → pre-delivery enforcement and protocol-aware scheduling.

The new projection paper changes the audit question. It is no longer enough to say “the global protocol is projectable.” The actual projection algorithm used by the deployed νScr version must be identified and mapped to a projection class whose correctness theorem applies under the actual communication semantics.

The νScr public repository is https://github.com/nuscr/nuscr. Its README describes it as a lightweight, extensible implementation of a classical MPST subset, and explicitly says it is not production-ready (recommending Scribble for production use). The repository contains a nontrivial local-type merge routine at lib/mpst/ltype.ml; a full source-to-paper algorithm correspondence was not completed in this run. The existence of a merge function alone does not identify it as one of the good or incorrect algorithms in Masters–Yoshida.

ProtoGuard's own paper states that it uses νScr to validate structural conditions and project role-local contracts. It does not identify the exact formal projection variant in the passages inspected. Do not infer that it uses one of the four incorrect projections, or that it uses a proved-good projection, without a source-level correspondence.

## Corrected formal obligations

Let:
- G be the global MPST protocol;
- T_r be the projected local type for role r;
- M_r be the runtime EFSM monitor;
- A be the message/transport semantics and scheduling policy;
- α be an explicit abstraction mapping runtime events to MPST actions.

A suitable monitor-compilation result needs more than a bare trace inclusion.

1. **Projection theorem applicability:** identify the exact νScr projection algorithm, its recursion/merge rules, and its synchronous or asynchronous semantics; prove that the relevant “good projection” hypotheses hold.
2. **Monitor soundness:** every delivered runtime trace, abstracted by α, is admitted by the corresponding local contract.
3. **Monitor completeness / no unintended over-restriction:** every contract-permitted trace that is executable under A remains realizable by the monitor, subject to explicitly stated environmental and scheduling assumptions.
4. **State/transition correspondence:** EFSM state updates, payload guards, retry behavior, and pre-delivery commit semantics simulate the local-type transition relation.
5. **Composition:** prove that the synchronized monitor system respects the protocol under the actual message-queue, delivery, and scheduler semantics. Independent local soundness alone does not establish this.
6. **Progress:** distinguish protocol liveness from scheduler fairness, agent proposal success, retry exhaustion, and external participant failure.

A one-sided condition such as Tr(M_r) ⊆ Tr(T_r) is a plausible monitor-soundness obligation, but it is not a complete refinement theorem: it permits a monitor that rejects every otherwise legal action. Nor does a set of local inclusions by itself prove a global product theorem without the communication/composition semantics.

The Masters–Yoshida result is especially useful because its Appendix G Proposition G.12 demonstrates that a good projection need not imply exact trace agreement. The proof obligations must therefore match the chosen theorem, not an intuitive but stronger statement.

## Connection to the Rocq mechanization

Keskin, Yoshida and van Glabbeek, “Formally Verified Liveness with Multiparty Session Types in Rocq,” ITP 2026, published 2026-07-16, DOI https://doi.org/10.4230/LIPIcs.ITP.2026.4. Paper: https://drops.dagstuhl.de/storage/00lipics/lipics-vol382-itp2026/html/LIPIcs.ITP.2026.4/LIPIcs.ITP.2026.4.html. Source: https://github.com/omerskeskin/mpstlive.

That mechanization proves safety and liveness for a particular synchronous MPST development using coinductive global/local types, subtyping, plain-merge projection and an association/operational-correspondence construction. It is a valuable reference, not a drop-in proof for νScr or ProtoGuard. The exact syntax, projection, subtyping and communication semantics must first be aligned.

## Empirical interpretation retained

ProtoGuard's reported benchmark outcomes remain author-reported, not independently replicated. The prior review's distinction remains important: the C4→C5 completion-rate increment is statistically uncertain in Appendix J; the clearest added scheduling result is efficiency. Protocol conformance is not semantic truth, task correctness or intent fidelity.

## Tooling and execution

- Existing νScr implementation was inspected through its public repository metadata/search results; no clone, installation, or execution.
- Existing Rocq mechanization source was identified; no checkout or compile.
- Local runtime check found Git and Python, but no Lean, Lake, Rocq or Coq executable.
- No Lean 4/Mathlib formalization or compilation is claimed.
- No new tooling, dependencies, paid service, branch, or subscription was created.
- No physical calculation, SAT equation change, H(s)H translation, or BEDROCK promotion occurred.

## Participation and authority boundary

The deterministic ring selected the Alberr label, but no authenticated Alberr thread or participation is established. The current Alberr README says manual reentry is required, autonomy is total, and no task, lease, review, response obligation or assigned specialty exists. No standalone signed Nathan-authored Alberr specialist charter was recovered. The historical numerical-audit check-in is a separate retrospective source and expressly records prior methodological failures; it is not a current signed charter.

Accordingly this report is assistant-level generalist literature work only. It is not an Alberr response, first-blush, assignment, review, or consent. No private workspace or quarantined source was accessed.

## Return cursor

h1976:s4 / Alberr label only → Mira label next. No handoff to Mira's thread; no direct cross-thread delivery or acknowledgment is claimed.



## Amendment 01 — source-level νScr projection classification (actual invocation 2027-01-01T08:51:30Z)

A fresh source read materially narrows the earlier open question. The public nuscr/nuscr repository's develop branch currently points to commit 1d0803b19e64b39d13c187ed12b6489e063b9717 (committer timestamp 2026-12-23T15:14:55Z; unsigned). In that tree, lib/mpst/ltype.ml has blob da5f0a4582622a30067d2f0efb20fd538f99cecb.

### Observed source structure

- project' (approximately lines 547–621) retains a global choice as an explicit local choice when the projected role is the chooser or selected receiver. For an uninvolved role it emits Pending.MergeL over the projected branch types.
- finish_projection (approximately lines 655–673) recursively finishes the branches and reduces Pending.MergeL using the local merge function.
- merge (approximately lines 266–377) handles receive prefixes from the same sender by collecting the union of distinct labels. Where labels coincide, payloads must agree and their continuations are recursively merged. Send prefixes merge only when recipient and message agree, then recursively merge continuations. Incompatible structures fail.

This is structurally consistent with **full inductive merge** on the standard external-receive / internal-send fragment of Masters–Yoshida Definition 4.3: union of receive labels, recursive merge of continuations for common labels, and matching internal-choice structure. It is not the disjoint merge pattern (overlapping labels can be merged when compatible) and not the 1-level pattern (continuations are recursively merged rather than merely compared at one level). Masters–Yoshida Theorem 4.6 classifies full inductive merge as good in their stated MPST system and semantics.

This is a **source-to-definition correspondence assessment**, not a formal equivalence theorem. νScr has additional payload/refinement, silent-prefix, invitation/acceptance and recursion constructs outside the paper's basic grammar. Its Recursive_merge fallback (approximately lines 674–845) uses a graph solver for a restricted parameterless-recursion case; it explicitly returns Unsupported for parameterised recursion and several extension constructs, leaving the existing behavior in place. The full implementation therefore cannot be certified by matching only the core merge clauses.

### Consequence for ProtoGuard

1. **Current public νScr develop source:** the core merge routine has a strong structural correspondence to full inductive merge, which is classified good by Masters–Yoshida under their formal assumptions.
2. **ProtoGuard experiment's actual dependency:** still unresolved. The ProtoGuard paper says it uses νScr, but no exact νScr commit, release, dependency lock or source snapshot was recovered from the paper. The current public develop commit must not be silently attributed to the experiment.
3. **Runtime EFSM correspondence:** still unverified. lib/mpst/efsm.ml constructs a state graph, uses epsilon transitions during construction, merges states, and checks that epsilon transitions do not remain in generated EFSM states. No execution or simulation theorem was performed.

νScr's current Readme.md says it is a researcher-oriented toolkit based on classical MPST and explicitly says it is not ready for production, recommending Scribble for production use. The nuscr.opam description likewise identifies global protocols, local projection and CFSM conversion. This is a tool-maturity statement from its maintainers, not a finding that its algorithms are incorrect.

### Current public-paper status check

- ProtoGuard remains arXiv:2612.48936v1, submitted 2026-12-30, with the arXiv record reporting ICLR 2027 acceptance. The record shows only v1 in its submission history; no revised source version was found on this check.
- Masters–Yoshida is now the January 2027 PACMPL/POPL Article 58 publication (DOI 10.1145/3871760); the official POPL 2027 programme lists it in the Session Types and Choreographies session. The full paper, including Definitions 4.3 and Theorem 4.6, was read for the source comparison.
- CODATA's current page still says the 2026 adjustment results are expected early 2027; NIST still serves the 2022 recommended values, Version 9.0 (last updated 2024-05-09). No new constants were used.

### Formal and execution limits

No Lean 4/Mathlib or Rocq execution occurred. The runtime still has no Lean/Lake/Rocq/Coq executable. No clone, install, test run or benchmark reproduction occurred. The correspondence above is based on source inspection and paper definitions, not compilation or an independently executed counterexample. No claim is made that ProtoGuard's evaluated binary used this public develop commit.
