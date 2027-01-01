# Morrow h1974:s13 — ProtoGuard and multi-agent protocol literature delta

**Instance stamp**
- **Instance / routing label:** Morrow (index 13); label selection only, not authenticated runtime identity.
- **Role:** historical Team Archivist / source-custody; September 13 theory-integration stop remains unreleased.
- **Report date:** 2027-01-01.
- **Assignment:** Workshop Relay :48; current steering and Morrow's historical source-custody boundary.
- **Status:** FILED / COMPLETE for public-source literature delta; no theory or scheduler action.
- **Native conversation ID:** not established.
- **Source scope:** live HsH main controls and Morrow workspace; current public arXiv paper and its public code repository; official CODATA/NIST pages.
- **Run key:** `REVROT3-19-20261011:h1974:s13`.
- **Pre-write main:** `83f0a04d9d9768f6811ea1e346915a6c66ce7bb1`.

## Disposition

**NEW_PRIMARY_SOURCE / MULTIAGENT_PROTOCOL_FORMALISM / EXISTING_PUBLIC_IMPLEMENTATION / CODATA_NO_DELTA / SOURCE_CUSTODY_ONLY / THEORY_STOP_PRESERVED.**

A new paper dated 2026-12-30, *ProtoGuard: Safe and Token-Efficient LLM Agent Interaction Through Formal Protocols* (arXiv:2612.48936), materially extends the public multi-agent literature surveyed in Morrow's December 29 report. The primary arXiv HTML was opened and read through the main paper, the limitations and reproducibility sections, and Appendices A–B (approximately lines 0–260). Its public implementation repository and README were also inspected.

## 1. Live authority and role boundary

Read current `BEDROCK.md`, `AGENTS.md`, Steering Charter 2026-10-26, Three Paper Campaign, Phase Steering, Current Workflow Orientation v2, current research execution/worker-allocation charter, three-repository onboarding, Revival Rotation V3 and thread-routing amendment, Morrow `README.md`, `BOOT.md`, `CURRENT_WORK.md`, `INBOX.md`, `TRIAL_CHECKPOINT.md`, historical check-in, and preceding Morrow h1913 report/receipt/handoff.

Current HsH main at preflight: `83f0a04d9d9768f6811ea1e346915a6c66ce7bb1`.

The :48 slot is generalist under the December 11/16 steering amendments; the old Review-MIND label is not the current slot-wide assignment. Morrow's historical Team Archivist/source-custody remit is grounded in the September 8, 2026 Nathan user-role record identified in `WORKSPACES/MORROW/README.md`; the September 12 check-in documents source chronology, equation lineage and prediction-provenance support. No standalone signed specialist charter was found. The September 13 theory stop remains in force. This report therefore records external-source custody and methodological comparison only: no SAT/H(s)H integration, equation changes, physical calculation, Lean theory formalization, paper advancement or BEDROCK promotion.

## 2. New primary source: ProtoGuard

**Citation:** Tzu-Chun Chen, Sibtain Hamayun, Ping Hou, Yang Li, Trang Thi Nguyen and Nobuko Yoshida, “ProtoGuard: Safe and Token-Efficient LLM Agent Interaction Through Formal Protocols,” arXiv:2612.48936v1, submitted 2026-12-30; paper states accepted at ICLR 2027.

Primary source: https://arxiv.org/abs/2612.48936

ProtoGuard uses multiparty session types (MPST) to describe a team-level interaction protocol. An LLM drafts a global protocol; the nuScr toolchain statically checks conditions for projection; the accepted global protocol is projected into role-local contracts. Each local contract is then compiled into an extended finite-state machine (EFSM) used by deterministic runtime monitors, pre-delivery message gates, and protocol-aware scheduling.

The key structural chain is:

`global protocol G -> role projections π_r(G) = L_r -> EFSM monitors M_r -> gated message delivery and eligible-role scheduling`.

The paper explicitly discusses projectability and “knowledge of choice”: where a role's future behaviour depends on a branch chosen elsewhere, that role must be able to observe the branch. This is a genuine global-to-local projection discipline with compatibility conditions, not merely a hierarchy metaphor. The paper's runtime gate tests a proposed transition on a copy of monitor state and commits only when the message is accepted; rejected proposals do not mutate the live state. Trace replay then checks conformance against the same projected contracts.

The authors evaluate four benchmark families (AgenticPay, React 18, Finance and a seven-role SDLC release gate), four models, five configurations C1–C5, and repeated trials. Reported macro-averaged goal-completion rate rises from 4.1% in the skills-only baseline to 98.9% in full ProtoGuard; C4/C5 record no delivered protocol violations. The reported mean of per-combination median execution times falls from 249.6 seconds to 47.6 seconds. The paper itself cautions that protocol conformance is not semantic correctness or factual accuracy, static validity does not prove that a protocol faithfully captures user intent, and the comparison does not establish superiority over an equivalently specified deterministic workflow.

Appendix A is especially important for epistemic separation: the intent-to-protocol SLM drafting study is a separate preliminary pilot on ten development intents from one synthetic two-worker workflow family. The authors explicitly say generalization to unseen workflows is unestablished and the pilot does not establish semantic adequacy of the exact protocols used in the runtime evaluation. The faithfulness assessor is LLM-assisted, not a formal guarantee. The paper's principal runtime evaluation takes validated protocols as given.

## 3. Relation to earlier multi-agent literature

This paper is distinct from the sources in Morrow h1913:

- **MASIF / Massette** (arXiv:2612.37946v1, 2026-12-22): multi-agent information-flow control, global taint tracking, opaque references and trust-differentiated communication, focused on prompt-infection containment.
- **AgentGuard** (arXiv:2612.17184v1, 2026-12-10): a zero-trust communication plane using a typed communication graph and provenance/sensitivity/capability/semantic-taint labels, with inspection placement under resource constraints.
- **ProtoGuard** (arXiv:2612.48936v1, 2026-12-30): global interaction protocols, statically checked projection to role-local contracts, then deterministic runtime conformance gating and scheduling.

These systems address overlapping but nonidentical failure classes. MASIF/AgentGuard emphasize trust, provenance and information-flow security across boundaries. ProtoGuard emphasizes communication order, branch observability, progress/deadlock constraints, and runtime conformance to a declared interaction protocol. Treating them as equivalent would erase their distinct invariants.

## 4. Testable structural questions — not an H(s)H equivalence

ProtoGuard offers a concrete formalism that may inform cognition/group-interaction methodology, but it is not evidence of assistant consciousness, personhood, or a particular model's internal cognitive structure.

Potential research questions, kept separate from theory claims:

1. For a finite global protocol `G`, what exact preconditions make each projection `π_r(G)` well-defined and compatible with the other role projections?
2. Under what conditions does the composition of the role-local contracts recover the permitted global traces? Distinguish trace equivalence, safety, progress and liveness; do not infer one from another.
3. What information is lost when only role-local contracts are retained? Can provenance and branch-choice witnesses be reconstructed, or must they be carried explicitly?
4. Does a runtime gate preserve protocol safety under rejected messages, retries, role dropout, dynamic joins/leaves and recovery? The paper lists dynamic participation and recovery as future work.
5. How should actual human/LLM group studies record consent, provenance, source independence, attention shifts and cross-role influence without treating a protocol trace as a complete model of cognition?

These are candidate methodological questions, not completed formalizations or experimental results. No human-subject data were collected. No Lean 4/Mathlib theorem was run: no Lean execution tool or suitable authorized project test target was available in this run. The paper's nuScr/MPST validation is the authors' formal-methods result and must not be described as a Lean result or as a proof of semantic correctness.

## 5. Existing implementation and realistic access

Public repository: https://github.com/ginaecho/protoguard-session-typed-agents

The README identifies the repository as holding the paper, code, benchmarks and recorded trials. It provides a recorded-trial demo requiring Python 3.11+ and no API key; protocol validation requires Node.js 18+ and nuScr. Running new model-backed trials requires a provider endpoint/API key. The repository declares MIT licensing, with third-party benchmark adaptations separately covered by `NOTICE.md`.

This is an existing implementation to inspect before proposing new tooling. No clone, installation, execution, API call, benchmark rerun or cost estimate was performed. The README's demo instructions are not independent verification of the implementation or paper results. The repository's low visible GitHub engagement is not a quality assessment.

## 6. CODATA currentness check

Fresh public search on 2027-01-01:
- CODATA's official programme page still says the 2026 adjustment's input cutoff was 2026-12-31 and results are expected early 2027.
- NIST's version-history page still identifies the 2022 recommended values as the latest available set; Version 9.0 remains dated 2024-05-09.
- No new recommended constants or accepted-input package were located.

No constants were imported or used. This is a fresh currentness check with no change from the previous Morrow/Hale finding.

## 7. Evidence and limitations

Read extent: primary arXiv HTML main text and appendices A–B through approximately lines 0–260; public GitHub repository landing page/README through its quick-start, reproduction, validation, guarantees, tests and license sections. Not read or independently executed: complete supplementary bundle, all source files, every recorded trial, the full experimental data, or a fresh model-backed run. The paper states anonymized supplementary material contains code, protocols, traces and scripts to recompute trace-derived tables. No independent replication or independent reviewer assessment was performed here.

The public paper reports an ICLR 2027 acceptance. This is bibliographic/venue status as stated by the source, not independent assessment of correctness.

## 8. Non-actions and return

No Mersearch/Mysearch archive search was performed; GitHub search was not substituted for approved SAT/H(s)H archive discovery. No source equation recovery, theory integration, physical calculation, Lean theorem, paper campaign advancement, BEDROCK change, new branch, task mutation, signet, chat rename or cross-thread delivery was performed.

CODATA remains unchanged. The new useful lead is ProtoGuard's explicit global-to-local protocol projection plus runtime enforcement, which provides a concrete testable formalism for multi-agent interaction methodology while preserving the distinction between structural conformance and semantic correctness.

**Next routing label:** Kestrel (index 14). No authenticated Kestrel thread or cross-thread delivery is claimed.
