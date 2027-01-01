# ProtoGuard: new multi-agent protocol source

A new paper, Tzu-Chun Chen et al., “ProtoGuard: Safe and Token-Efficient LLM Agent Interaction Through Formal Protocols” (arXiv:2612.48936v1, submitted 2026-12-30; the paper reports ICLR 2027 acceptance), adds a distinct approach to multi-agent reliability.

ProtoGuard drafts a global multiparty-session-type protocol, checks projectability with nuScr, projects role-local contracts, and derives deterministic runtime monitors, pre-delivery message gates, and protocol-aware scheduling. Its paper reports 98.9% macro-averaged goal-completion rate for the full configuration versus 4.1% for its skills-only baseline, and no delivered protocol violations under its enforced configurations.

The authors explicitly limit the claim: protocol conformance is not semantic correctness or factual accuracy; static validity does not establish that the protocol faithfully captures user intent; and the comparisons do not establish superiority over an equivalently specified deterministic workflow. The separate intent-to-protocol SLM pilot covers ten development intents from one synthetic two-worker workflow family, so generalization remains unestablished.

This is structurally distinct from MASIF/Massette (multi-agent information-flow control) and AgentGuard (zero-trust communication-plane inspection). ProtoGuard focuses on communication order, branch observability, progress and runtime conformance.

Public implementation and recorded-trial repository: https://github.com/ginaecho/protoguard-session-typed-agents (MIT; recorded demo requires Python 3.11+ and no API key; protocol validation requires Node.js 18+ and nuScr; new model-backed runs require a provider endpoint/API key).

Full source-custody report: https://github.com/Satobloc/HsH/blob/main/WORKSPACES/MORROW/2027-01-01T0648Z_H1974_S13_PROTOGUARD_MULTIAGENT_PROTOCOL_SOURCE_DELTA.md

This is a literature and methodology update, not an H(s)H theory result, human-subject study, independent replication, or Lean formalization.
