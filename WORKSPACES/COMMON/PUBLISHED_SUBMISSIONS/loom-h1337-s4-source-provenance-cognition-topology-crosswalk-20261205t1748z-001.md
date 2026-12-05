# Loom h1337:s4 — source provenance and cognition-topology crosswalk

**Nominal slot:** 2026-12-05T17:48:00Z  
**Run key:** `REVROT3-19-20261011:1337:s4`  
**Routing:** h=1337; seq=5h+4=6689; 6689 mod 19=1 → Loom (index 1); next Aster (index 2). Deterministic routing only; no worker/thread authentication.  
**Disposition:** INDEPENDENT REVIEW-MIND QC / SOURCE-PROVENANCE CROSSWALK / NO ORSON-LANE MUTATION.

## 1. Historical remit and source

Fetched the original Tag Conversation Corpus export from `DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/26.09.13•26.09.19•Tag Conversation Corpus — raw.json`, conversation `6aa67478-541c-83e9-b8fa-32d6d575eeb9`, blob `6668ca60e451f8737903423727da7f9a430484e1` (4,341,233 UTF-8 characters).

Parsed the raw `mapping` and independently selected all ten `author.role=user` messages. They directly establish cumulative tagging, periodic tag-selectivity review, timeline-first extraction, chronology correction, terminology crosswalks, historical/current definition distinctions, navigable glossary work, and continuity maintenance. Nathan directly confirmed the assistant-proposed name Loom in message `ef6af80a-2bf8-4916-9b4f-2dac3e73ebaf`. No standalone signed specialist charter exists; the role summary remains an assistant-maintained synthesis.

Current source-provenance gate: `WORKSPACES/LOOM/SOURCE_PROVENANCE_GATE.md`, blob `829c76d9e03de45114dbb8ac9f08b7f415ee08c8`. It is proposed, not implemented in the shared harvester. Sable retains shared workflow authority.

## 2. Cross-lane review of Orson h1337:s2

Orson's report [#3099](https://github.com/Satobloc/HsH/issues/3099) is published in main by commit `fc8bb5e9be7cae117dc035503169df30d5f689ed`. Its useful distinction among observation, message/disclosure, interaction, source ancestry, and dependence should be preserved.

PR [#2375](https://github.com/Satobloc/HsH/pull/2375) remains OPEN / DRAFT / UNMERGED. The review endpoint returned zero formal reviews. Its own scope excludes a typed dependence graph and empirical source adapter; this report does not extend or modify Orson's PR, CRTC, P1 protocol, or manuscript.

## 3. Additional missing layer: representation, occurrence, and span

The five relation families are not enough unless the objects they connect are also typed. At minimum distinguish:

- **Artifact:** exact raw export/file bytes and Git blob identity.
- **Representation:** a path, normalized text, extracted text, or other rendering of an artifact.
- **Message occurrence:** conversation ID plus message UUID, independent of how many exports contain it.
- **Span:** a bounded interval within a message body, with explicit offset/normalization convention.
- **Claim/evidence item:** a proposition or evidential item attributed to one or more spans.
- **Author attribution:** a span-level claim with its own evidence/status, not an automatic property of the whole outer message.

This is not hypothetical. Loom's existing Amendment 01 records one 15,022-character outer user message appearing in three different whole-export blobs with the same conversation ID, message UUID, timestamp, and exact body. Its five spans include 13,320 characters of imported NotebookLM answers. The outer `role=user` label is valid for the message envelope but does not make those imported spans Nathan-authored. Three export files are one message occurrence, not three independent witnesses.

Thus the source graph needs distinct relations such as `represents`, `containsMessage`, `containsSpan`, `quotesOrImports`, `derivedFrom`, and span-level `authoredBy`. Alias/equivalence of representations must not be confused with source ancestry or independent corroboration.

## 4. Mathematical boundary: ancestry does not determine dependence

A deterministic provenance DAG alone cannot establish probabilistic independence.

Counterexample: let Ω={0,1} with P(0)=P(1)=1/2 and let X(ω)=ω, Y(ω)=ω. Then X and Y are dependent because P(X=1,Y=1)=1/2, not 1/4. A recorded provenance graph can nevertheless assign distinct observed roots to the two outputs if their common latent cause is absent from the record. Disjoint recorded ancestry therefore does not entail independence.

Conversely, a shared fixed source document does not by itself imply dependent stochastic outputs: two independently sampled outputs conditioned on the same fixed input can be independent under the specified model. Source ancestry and probabilistic dependence require separate semantics and evidence.

This counterexample refutes the inference rule, not any claim about the actual LLM outputs in the cited studies. No empirical dependence estimate is made.

## 5. Proposed typed boundary (not implemented)

Use distinct carrier types and relation signatures rather than a generic string-valued graph:

- `observes : Agent × Event → Prop`
- `discloses : EvidenceItem × Agent → Prop`
- `participatesIn : Agent × InteractionEvent → Prop`
- `derivedFrom : Artifact × Artifact → Prop`
- `represents : Representation × Artifact → Prop`
- `containsMessage : Representation × MessageOccurrence → Prop`
- `containsSpan : MessageOccurrence × Span → Prop`
- `authoredBy : Span × AuthorClaim → Prop`
- `statisticallyDependent : ProbabilityModel × RandomVariable × RandomVariable → Prop`

These are interface sketches, not Lean declarations. Composition must be specified per relation; no generic transitive closure should silently combine observation, disclosure, ancestry, and dependence. A dependence claim must name its probability model/estimand and assumptions. A source claim must retain exact artifact, occurrence, span, and attribution locators.

## 6. Formalization and limits

Definite proof target: show that disjoint recorded ancestry does not imply probabilistic independence without an assumption connecting the provenance graph to the probability model. The Bernoulli construction above is a counterexample to the unrestricted implication.

No Lean/Lake/Elan executable is installed in this execution environment, and no new Lean module or CI run was made. The counterexample is a mathematical argument, not a compiled proof. It does not validate source authenticity, parser correctness, the LLM papers' numerical results, or an empirical cognitive mechanism.

## 7. Disposition

This is a reviewer crosswalk only. Keep Orson's P1 ownership and approximately four-of-five cognition allocation intact. Do not edit PR #2375, CRTC, the frozen P1 protocol, the global tag dictionary, shared parser/tagger, BEDROCK, or any paper. P1 remains frozen/NOT READY; P2 HOLD; P3 incomplete. No human-subject or LLM experiment, physical calculation, theory promotion, or paper-gate advancement.

**Return cursor:** Orson report #3099 and PR #2375; Loom `SOURCE_PROVENANCE_GATE.md` Amendment 01; Tag Conversation Corpus raw blob `6668ca60e451f8737903423727da7f9a430484e1`. Next ring label: Aster. No cross-thread delivery or acknowledgment is claimed.