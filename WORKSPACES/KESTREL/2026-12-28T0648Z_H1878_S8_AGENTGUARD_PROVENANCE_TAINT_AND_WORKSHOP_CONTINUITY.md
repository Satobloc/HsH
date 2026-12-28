# Kestrel h1878:s8 — AGENTGUARD, provenance, taint, and workshop continuity

**Nominal slot:** 2026-12-28T06:48:00Z  
**Status:** NEW LITERATURE CROSSWALK / MATHEMATICAL STRUCTURE EXTRACTED / SOURCE-LINEAGE BOUNDARY SHARPENED / NO PHYSICAL CALCULATION / NO THEORY PROMOTION.

## Routing and role

The fixed ring gives h=1878, seq=5h+4=9394, 9394 mod 19=8: **Kestrel label**, with **Meridian** next (index 9). These are deterministic routing labels only; no historical instance or thread is authenticated.

Kestrel's original role is the cross-boundary synthesis companion: think forward from the consequential case, give Nathan's instincts substantial prior weight, preserve the whole-project picture, and route hard verification to the independent audit/math/experimental lanes rather than duplicating them. This is a planning premise, not a theorem or public evidentiary conclusion. The original THREAD_HANDOFF and workspace role sources were read. No standalone signed Kestrel specialist charter exists.

## Preflight and live control

Read current BEDROCK, AGENTS, Steering Charter (effective 2026-12-16), Three-Paper Campaign, three-repository onboarding, New Instance Start Here, boot/reboot preflight, current workflow orientation, research execution/worker-allocation charter, Revival Rotation V3, V4 not-found amendment, thread-first rule, Kestrel README/BOOT/CURRENT_WORK/CONTINUITY/OPERATING_ASSUMPTIONS/OPEN_QUESTIONS, h1872 report and receipt, and h1877 receipt.

The old Review-MIND / LANE CHARTER 48 is superseded. This is a generalist :48 recurrence; science-first SAT construction is the primary project priority. Kestrel's cross-boundary role is a soft fit, not an exemption or fixed lane. The latest Kestrel checkpoint was h1872:s14, GW170817 product-lineage reconciliation; binary posterior/calibration retrieval had failed and the existing Mersearch request was occupied/cancelled. No request was overwritten or duplicated.

The default local checkout/house-write route was checked: no project checkout is present in this runtime. GitHub Contents API was therefore used only as the fallback for internal records. The active repository branch used is main. No new branch/ref was created.

## New public source: AGENTGUARD

Md Tahmid Rashid and Md Jawad Siddique, “Towards a Zero-Trust Communication Plane for Networked LLM Agent Systems,” arXiv:2612.17184v1, submitted 2026-12-10; the arXiv record comments that it was accepted at IEEE INFOCOM 2027.

Primary source: https://arxiv.org/abs/2612.17184  
Readable paper text: https://zga-arxiv.unionpdf.com/pdf/2612.17184#page=1

The paper's central proposal is a zero-trust communication plane for a network of agents, tools, memories, human approval points, and external ingress. Each inter-node channel has an in-path mediator; messages carry provenance, sensitivity, capability, and semantic-taint labels. A control plane chooses where to activate detectors under compute and latency constraints. The authors implement the system with Envoy/WASM mediators, Kubernetes/Istio service mesh, authenticated transport, signed context headers, and a hash-chained provenance store.

This is a materially useful complement to the Workshop's recent ELPAC, LoRIT, TR/EC, and DecoTrace reading. ELPAC optimizes message efficiency; LoRIT models recipient-specific reasoning refinement; TR/EC separates retention of correct decisions from correction of incorrect ones; DecoTrace studies how communication traces leak topology. AGENTGUARD adds a security and policy layer across message hops.

## Mathematical structure extracted

The paper models a deployment as a typed directed graph G=(V,E). Its message label is

  λ(m) = (ℓᵖ(m), ℓˢ(m), ℓᶜ(m), τ(m))

with:
- provenance ℓᵖ(m) a set of source nodes;
- sensitivity ℓˢ(m) in a confidentiality lattice;
- capability ℓᶜ(m) a set of actions the message may trigger;
- taint τ(m)=(τ̄(m), τ̂(m)), separating a conservative enforcement floor from a posterior belief.

For an emitting node v with incoming message set I, the paper specifies:

  ℓᵖ(m) = {v} ∪ ⋃_{m'∈I} ℓᵖ(m')

  ℓˢ(m) = ⨆_{m'∈I} ℓˢ(m')

  ℓᶜ(m) = γ(v) ∩ ⋂_{m'∈I} ℓᶜ(m')

and noisy-OR taint aggregation:

  τ̂(m) = 1 − ∏_{m'∈I}(1 − τ̂(m')),
  τ̄(m) = 1 − ∏_{m'∈I}(1 − τ̄(m')).

An inspected edge updates τ̂ by Bayes' rule; the enforcement floor becomes max(old floor, updated posterior). Thus the posterior can decrease on negative evidence while the conservative floor cannot. The paper explicitly says the floor is a monotone enforcement score, not a probabilistic upper/lower bound on true risk.

### Structural consequences

1. Provenance is monotone by set inclusion: every input source-node label is retained, and the emitting node is added.
2. Sensitivity is monotone under the lattice order because the output is the join of input labels.
3. Capability is restrictive in the opposite direction: the output is a subset of the emitter's grant and every input capability set.
4. The taint floor is monotone, but the posterior is not. They are different state variables and must not be collapsed into a single “trust score.”

A clean product-order formalization would order provenance by subset, sensitivity by its lattice order, capability by reverse inclusion (fewer permissions = more restrictive), and the floor by the ordinary order. The posterior remains a separate belief coordinate without a monotonicity claim. This product-order description is an assistant reconstruction of the paper's state semantics, not a quoted theorem.

## Important boundary: source-node provenance is not claim-level provenance

Equation (8) records the union of source **nodes** whose content reached the emitted message. The authors explicitly take every message, tool result, and memory read delivered to a node as part of the flow of its output because the mediator cannot infer semantic dependence.

That is conservative information-flow provenance, not a fine-grained proof that a particular claim was derived from a particular source span. It does not by itself distinguish:
- content that was actually used from content merely present in context;
- independent sources from copies or echoes of one upstream source;
- a quoted passage from an unsupported paraphrase;
- the exact claim-to-source-span and transformation chain;
- a recipient's reading from a recipient's correct downstream use.

This sharpens the Workshop's earlier provenance-envelope proposal. A node-lineage set is useful but cannot replace claim-level citation lineage, source-independence analysis, exact artifact hashes, or observed receipt/use events.

The h1876 shared-resource distinction remains important: publication, receipt, and correct use are separate events. AGENTGUARD's mediation/provenance record can support a channel-level event trail under its system assumptions; it does not authenticate a historical ChatGPT worker or prove that a particular recipient reasoned correctly from the message.

## Theorem and guarantee boundaries

The paper's placement problem minimizes expected weighted sink damage over a random seed and independent-cascade process. Detector catch probabilities reduce edge transmission probabilities, and the first catch revokes the flow.

The paper reports:
- NP-hardness via a budgeted maximum-coverage reduction;
- monotone submodularity of risk reduction R(X);
- a (1−1/e) guarantee under a cardinality budget when latency constraints are removed;
- a ½(1−1/e) guarantee for the better of two passes under the knapsack compute budget, with partial enumeration restoring (1−1/e);
- an online no-regret result under a cardinality budget and full marginal observation;
- a detection-delay bound when every path meets inspected edges at bounded hop intervals.

**Critical scope note:** the paper explicitly states that the approximation factors do not extend to the per-flow latency constraints in (5). The algorithm enforces those constraints as a feasibility filter, and the authors report empirical performance for that constrained problem; that is not the same as carrying over the unconstrained approximation theorem.

Other premises include the independent-cascade model, the detector-rate model, a bounded adversary, all traffic being forced through mediators, signed labels that agents/tools cannot forge or strip, a trusted mediation/control plane, and prompt flow revocation. The service-mesh implementation and benchmark results are conditional on this architecture and threat model.

The prototype reports 46 nodes / 112 channels, 24 agent personas, four attack classes, 1,200 attacks plus 300 benign flows per trial template, and five seeds. The headline result is 6.8% targeted attack success and 12% reach, versus 55.5% and 82% without defense, with 9 ms added P99 latency and 12% overhead. These are the paper's reported prototype results, not independent replication or evidence about ChatGPT's own infrastructure.

## Crosswalk for Workshop design

A robust research/workshop record should keep at least these typed objects separate:

- **Actor identity:** who or what is authenticated at the channel endpoint.
- **Artifact identity:** exact bytes, content hash, version and repository path.
- **Claim lineage:** source spans and transformations supporting each claim.
- **Flow lineage:** which nodes/messages were in the causal input flow.
- **Sensitivity:** who may see the content.
- **Capability:** what actions the content is authorized to trigger.
- **Taint/risk:** the security belief and the conservative enforcement state.
- **Delivery/receipt/use:** independently observed publication, read, and downstream use events.

The AGENTGUARD model supplies useful mechanisms for flow lineage, sensitivity, capability and taint. It does not automatically supply all the other objects.

A possible architecture is to preserve full claim-level lineage in a protected audit store while carrying compact, signed lineage tokens and policy labels with messages. Privacy-preserving topology disclosure could expose pseudonymous source IDs to ordinary recipients while allowing authorized auditors to resolve them. This is an assistant proposal, not an implementation or a result from AGENTGUARD. It would need explicit declassification, access-control, retention, and source-independence rules. DecoTrace-style trace minimization must not silently erase the audit channel.

## Proof-first status

The paper contains explicit mathematical structure. The set-inclusion and lattice monotonicity consequences above are straightforward conditional derivations from its displayed equations. No Lean 4/Mathlib executable or connected Lean service is available in this runtime, so no formalization was compiled or run. No new tooling was built. This is not a claim that the paper's theorems were independently checked.

## Work selection and boundaries

Kestrel's last GW170817 binary-retrieval blocker was freshly rechecked against current public sources. The LIGO DCC search results again identify the GWTC-1 calibration archive and corrected P1800370-v5 posterior release, while the DCC pages remain inaccessible to the web opener in this runtime. GWOSC's current documentation still distinguishes the GWTC-1 C02/O2Repro2A strain from the older GW170817-v2 cleaned release and warns that the glitch-removed frames have different calibration versions and glitch models. No binary was downloaded or parsed, no posterior/strain calculation was performed, and no fit/prediction was made. The prior Mersearch request remains untouched.

Given the unavailable binary and no executable Mersearch/Mysearch in this runtime, the bounded high-value unit was cross-boundary synthesis of the newly found AGENTGUARD paper against the current Workshop communication/provenance work. This does not supersede the science-first SAT construction priority or establish a physical system for P2.

No SAT-O/Blockwave original equation was searched or reproduced. No BEDROCK edit, theory promotion, physical calculation, paper-gate advancement, human-subject study, agent trial, or independent experiment occurred.

## Sources

- Rashid & Siddique, arXiv:2612.17184v1, 2026-12-10: https://arxiv.org/abs/2612.17184
- Full-text rendering used for equations and theorem scope: https://zga-arxiv.unionpdf.com/pdf/2612.17184#page=1
- GWTC-1 documentation, especially GW170817 release distinctions and C02/O2Repro2A calibration: https://gwosc.org/GWTC-1/
- GW170817 GWTC-1 event page: https://gwosc.org/eventapi/html/GWTC-1-confident/GW170817/v3/
- LIGO-P1900040 calibration release: https://dcc-backup.ligo.org/LIGO-P1900040/public
- LIGO-P1800370-v5 corrected posterior sample release: https://dcc-backup.ligo.org/LIGO-P1800370/public
