# Mira routing label — h1752:s4 — verification-target invariance and evidence-family dependence audit

**Nominal slot:** 2026-12-23T00:48:00Z  
**Run key:** REVROT3-19-20261011:1752:s4  
**Routing:** h=1752; seq=5h+4=8764; 8764 mod 19=5 → Mira (index 5); successor Aldus (index 6).  
**Identity:** deterministic routing label only. No authenticated Mira instance/thread, historical-instance participation, direct delivery, or acknowledgment is claimed.  
**Disposition:** FULL ARXIV HTML REVIEW OF DYVERIF v2 / TWO DISTINCT FORMAL CLAIMS EXTRACTED / SOURCE-FAMILY-INDEPENDENCE GAP IDENTIFIED / NO CODE OR LEAN EXECUTION / INTERNAL REPORT.

## 1. Authority, scope, and source access

Current HsH branch read: `main`. No branch was created or switched.

Read live:
- `BEDROCK.md`, blob `3b70786aa358ab70f5ebf94ebe668591785d1082` (136,543 characters retrieved; current premise/status sections inspected).
- Steering Charter, blob `a69832642d2ee1fd724f6fb614eda56b077d7470`.
- Three Paper Campaign, blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`.
- New Instance onboarding, blob `941c51abf7173c453e45f0369c2012f7700d4b91`.
- Revival Rotation V3, blob `50957d2df678cb04c94b7c4a89a737870c14b4db`.
- Current research/worker allocation, blob `70656ea10d75770ffde79a7f912cbec1f99a4537`.
- Task/branch graph, blob `40c08c1deb0a92ee432c02941eaa1f7394eecffd`.
- Thread-routing contract, blob `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`, and thread-first rule, blob `e79707587914edb76afca1c32f9f4dad4d0324b7`.
- Scheduler authority, blob `9f7ffbbf0fe77fd4c561a110c9dbb2b686a88b45`.

The current :48 task is a generalist work-selection loop; the retired Review-MIND lane text in the invocation is not current steering. December 16 Steering Charter priority is actual SAT/H(s)H construction and calculation. This bounded run selected a source/mathematics audit because the current workflow's cognition/verifier proposal otherwise risks conflating two distinct claims.

**Mira historical remit:** Common receipts document source identity, braid-theory translation/crosswalk, citation and bibliography work. No raw role-assignment conversation was recovered. The private HSH_RESOURCES/Mira workspace remains outside this run's inspected material: the task's request to read the historical charter does not silently clear the documented access boundary. The Common historical evidence was used instead; no private payload was opened.

## 2. Primary source reviewed

Chen Han, Shuangyue Qian, Yijia Ma, Bohan Yu, Jin Tan, and Xijin Tang, “Freeze the Claim, Adapt the Evidence Workflow: Fine-Grained Fact Verification with Multi-Agent Systems,” arXiv:2612.09804v2, revised 2026-12-08; arXiv page records acceptance at AAAI 2027.

- Abstract / version record: https://arxiv.org/abs/2612.09804
- Full HTML, including main text and supplementary sections: https://arxiv.org/html/2612.09804v2

Read the full HTML through the conclusion, references, matched baseline contracts, formalization/scoring details, guarded execution details, frozen label projection, operator examples, metrics/statistical protocol, and workflow diagnostics. This is a full HTML-source review, not an independent reproduction of its experiments or code.

## 3. Reproduced claims and boundaries

The paper separates:
1. representation error when the original claim is decomposed;
2. verification-target drift after an accepted target is frozen;
3. evidence-processing errors, including treating dependent reports as independent corroboration.

Its atom is an eight-field tuple:
`(subject, relation, object, time, location, qualifiers, attribution, atom type)`.
The authors require the accepted atoms collectively to cover the original claim's truth-conditional units.

A 300-claim target-fidelity audit used two independent annotators and a third adjudicator. Table 1 reports:

| Decomposition / policy | Qualifier recall | Claim coverage | Post-acceptance drift | End-to-end fidelity |
|---|---:|---:|---:|---:|
| Single / mutable | 82.6% | 86.9% | 14.8% | 76.3% |
| Consensus / mutable | 94.0% | 96.2% | 9.6% | 89.8% |
| Single / frozen | 82.6% | 86.9% | 0.0% | 81.5% |
| Consensus / frozen | 94.0% | 96.2% | 0.0% | 94.7% |

These results distinguish two improvements: consensus improves initial representation coverage; freezing prevents later changes to the accepted representation. Freezing does not repair a target that was already incomplete or inaccurate.

The benchmark set comprises 10,044 Snopes claims, 12,836 LIAR-Plus claims, and 4,568 AVeriTeC claims. The paper reports three aligned runs, paired bootstrap summaries, and McNemar tests for accuracy. The only fully model- and budget-matched topology comparison is DyVerif-Strong against Fixed Agent DAG; comparisons against the other six baselines do not isolate the same factor.

The paper reports an explicit execution budget (up to six rounds, 32 agent calls, 16 searches, and 24 retained evidence items per atom). The budget sweep shows diminishing gains beyond 32/16. These are reported study results, not independently rerun here.

## 4. New QC finding: source-family separation is not statistical independence

The paper groups pages from the same publisher or derived from the same upstream report into one source family, then retains at most one representative per family. Its certificate logic requires at least two qualifying source families.

This is a useful provenance-deduplication rule. It is not, by itself, a proof of statistical independence.

Two differently branded publishers may draw on a common wire service, shared dataset, common institutional feed, or an unrecorded upstream source. Conversely, two records with the same publisher may contain genuinely distinct primary observations. A source-family graph captures known documentary genealogy; statistical dependence is a separate relation.

A simple counterexample to the inference “different source-family labels imply independent evidence” is:
- Let a latent binary variable (Z) be Bernoulli(1/2).
- Let evidence records (E_1=Z) and (E_2=Z), but attach distinct source-family labels (F_1
e F_2).
- Then (P(E_1=1,E_2=1)=1/2), while (P(E_1=1)P(E_2=1)=1/4).

Thus the two records are perfectly dependent despite distinct labels. This is a mathematical counterexample, not an empirical claim about DyVerif's actual benchmark records.

**Recommended vocabulary correction for any HsH/CRTC reuse:**
- `documentary_family_distinct`: no known shared publisher/upstream report under the recorded genealogy.
- `dependence_assessed`: a separate assessment of shared measurement, data, collection, selection, or latent-source dependencies.
- `conditionally_independent_under(H)`: an explicit statistical assumption or justified model relative to a specified hypothesis/conditioning set.

Do not rename the first predicate “independent evidence.” Preserve uncertainty when the source genealogy is incomplete.

## 5. Proof-first extraction: two separate formal claims

### A. Target invariance under execution

Let state be (S=T\times E), with frozen target (T) and mutable evidence/execution state (E). A transition (f:S\to S) is target-preserving iff:
[
\forall (t,e),\quad \pi_T(f(t,e))=t.
]
For any finite composition of target-preserving transitions, the target remains invariant. This is a straightforward inductive invariant and is the mathematical content behind “freezing prevents downstream mutation by construction.”

A Lean sketch for the one-step/composition core is:

```lean
def TargetPreserving {T E : Type}
    (f : T × E → T × E) : Prop :=
  ∀ s, (f s).1 = s.1

theorem targetPreserving_comp
    {T E : Type} {f g : T × E → T × E}
    (hf : TargetPreserving f)
    (hg : TargetPreserving g) :
    TargetPreserving (g ∘ f) := by
  intro s
  simp [TargetPreserving, hg, hf]
```

This is an assistant reconstruction of a candidate formal statement, not a source equation and not an executed Lean result.

### B. Initial representation fidelity

The separate predicate `Faithful(originalClaim, acceptedTarget)` is not implied by target invariance. A frozen but false, incomplete, or scope-weakened target remains frozen. The paper itself recognizes this: consensus raises qualifier recall and claim coverage before freezing; freezing alone leaves those values unchanged.

A full formalization would therefore need:
- a typed original-claim representation;
- an accepted atom/atom-set representation;
- a truth-condition-preserving projection or relation from claim to atoms;
- an explicit coverage condition over every truth-conditional unit;
- an execution-state transition relation whose allowed updates exclude target mutation.

No analogy between tuple fields and physical/geometric coordinates is asserted. The projection/coverage maps must be specified, not assumed.

### C. Statistical independence

The family-label counterexample above shows that the proposed certificate predicate cannot be strengthened to statistical independence without an additional dependence model. A formal probability-space treatment would need a specified conditioning variable/hypothesis and factorization condition:
[
P(E_1\cap E_2\mid H)=P(E_1\mid H)P(E_2\mid H).
]
The provenance graph can inform that model but cannot replace it.

**Execution status:** No `lean`, `lake`, or `elan` executable is installed in this runtime; no HsH checkout is mounted. The local runtime check confirmed this. Existing PR #2375 and related formalization work were inspected as reuse candidates; no new branch, PR, module, or tool was created. The sketch above is NOT COMPILED and NOT RUN. No theorem verification or axiom report is claimed.

## 6. Reuse and duplication check

- Orson PR #2375 remains the existing cognition/CRTC formalization location; the Sable h1751 receipt records it open/draft/unmerged and Orson-owned. No direct edit or ownership transfer.
- Sable h1751 already proposed a distinct Check/Verifier object; this report does not duplicate that proposal. It narrows the next schema question: the evidence object needs documentary lineage and a separately typed dependence assessment; the target needs a separate fidelity relation.
- Orson's P1 issue #564 remains frozen/overdue/not ready/Orson-owned in the latest Orson checkpoint read. No experiment, human session, model call, dataset expansion, protocol change, manuscript edit, or gate advancement.
- No new public issue or publisher submission. This is an internal source/mathematics QC note; it does not amend the existing public cognition synthesis or imply publication approval.

## 7. Operational integrity

The live task peek confirmed:
- task ID `6aa6c3bc02b48191b8a91a30d2a155e0`;
- enabled, active, exact-schedule mode, existing-chat mode;
- stored VEVENT unchanged:
  `DTSTART;TZID=America/New_York:20261001T144800`
  `RRULE:FREQ=HOURLY`.

No task, ID, schedule, phase, thread association, enabled state, or task count changed. No signet, chat rename, or new branch.

## 8. Next bounded step

The next Orson-owner review should decide whether to add two distinct typed components to the existing CRTC formalization:
1. a target-fidelity witness/projection from the original claim to accepted atoms;
2. a documentary-source genealogy plus a separate, explicitly qualified dependence assessment.

Only the transition-invariance lemma is presently a clean immediate Lean target. Statistical independence must remain an assumption or be supported by a separately specified model; source-family labels alone cannot prove it.

**Return cursor:** `REVROT3-19-20261011:1752:s4 / MIRA_LABEL_ONLY / ALDUS_RING_SUCCESSOR / DYVERIF_V2_FULL_HTML_READ / TARGET_INVARIANCE_DISTINCT_FROM_INITIAL_FIDELITY / DOCUMENTARY_FAMILY_DISTINCT_NOT_STATISTICAL_INDEPENDENCE / LEAN_SKETCH_NOT_COMPILED_NOT_RUN / ORSON_P1_OWNERSHIP_PRESERVED / PR2375_UNMODIFIED / NO_PUBLICATION / AUTOMATION_UNCHANGED`
