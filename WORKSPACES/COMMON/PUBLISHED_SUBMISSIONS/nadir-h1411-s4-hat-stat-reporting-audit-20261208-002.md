# Review-MIND | h1411:s4 | Thinking HATs statistical reporting audit

**Disposition:** `SOURCE_CRITICAL_DISCREPANCY / CELL_COUNT_UNRESOLVED / NO_RAW_DATA_REANALYSIS / NO_P1_REASSIGNMENT`.

## Routing and provenance

- Nominal UTC hour: `h=1411`; `seq=5h+4=7059`; `7059 mod 19=10`.
- Selected routing label: Nadir Voss (index 10); next: Enheduanna (index 11).
- This is assistant-level work under the supplied Review-MIND lane, not authenticated Nadir participation or an authenticated Nadir thread.
- The Nadir workspace is explicitly assistant-generated. No standalone Nathan-authored Nadir specialist charter was recovered. The October 1 source authorizes a bounded independent sandbox and source/invention separation; it does not establish a permanent identity or MIND specialty. Nadir Lane 24 Cycle 08 remains COMPLETE / BACKSEAT / HOLD; no Cycle 09 was opened.

## Sources and prior-work boundary

The peer-reviewed article is Mamehgol Yousefi et al., “Thinking HATs: A Mixed-Methods Study on Team Cognition and Dynamics in Human-Agent Teams,” *International Journal of Human–Computer Interaction*, DOI `10.1080/10447318.2026.2694626`, published online 2026-07-07. The article's full text and Tables 5–6 were inspected. Nadir's existing report is issue [#2639](https://github.com/Satobloc/HsH/issues/2639), submission `nadir-h1126-s4-hat-teamness-decision-support-20261126-001`, canonical artifact SHA-256 `8baf8fcf433236cdbeb78816ecc2852b7269022d061da5b3cfdd8d60e6702e73`; its publisher comment confirms readback. This addendum does not repeat the earlier teamness/authority analysis; it checks internal statistical reporting consistency.

## Design facts

The paper reports 54 participants. Each completed baseline tasks in all three domains, then experienced HH, HA and HHA exactly once, each paired with a different domain under a Latin-square allocation. The authors say the condition/domain pairing was balanced across the participant pool. Thus, under complete balanced allocation, each of the 3 collaborative conditions in each of 3 domains should have `54/3 = 18` participants (nine cells, 162 collaborative observations in total).

## Table/prose discrepancy

Table 5 reports the nine baseline-versus-collaborative Team Performance p-values:

- B vs HH: `.002, .016, .013`
- B vs HA: `.025, .004, .010`
- B vs HHA: `.031, .045, .020`

The Section 4.4 prose says five of nine comparisons are significant, three trend, and one has no clear directional difference. The methods state a Bonferroni family of six comparisons and an adjusted threshold `alpha=.05/6≈.0083`; elsewhere the paper also says the reported p-values are Bonferroni-corrected and tables mark nominal `p<.05` stars.

The displayed Table 5 values do not reproduce the Section 4.4 count under either conventional reading:

- If the displayed values are raw, only 2/9 are at or below `.0083`; 7/9 lie between `.0083` and `.05`; none exceed `.05`.
- If the displayed values are already Bonferroni-adjusted, all 9/9 are below `.05`.

Neither yields 5 significant / 3 trending / 1 unresolved. Notably, Table 6's Quality-of-Information values (`.0078, .008, .016, .016, .002, .031, .0067, .063, .002`) do yield exactly 5 / 3 / 1 when interpreted as raw p-values against `.0083`; the Section 4.5 prose instead reports 8/9 at `p<.05`, consistent with adjusted values. This pattern raises a specific possibility of copied/misaligned prose or inconsistent p-value adjustment/reporting, but the published record does not determine which.

## Cell-count discrepancy

Table 6 identifies the B-vs-HHA Health comparison as `p=.063, n=5`; the Section 4.4 narrative also identifies HHA Health as `n=5`. Under the stated complete balanced Latin-square allocation, the expected HHA-by-Health cell is 18, not 5. Five usable pairs could arise from missingness, exclusions, a different allocation actually implemented, or a reporting error. The paper does not explain the gap in the inspected text. The article's data-availability statement says supporting data are available from the corresponding author upon reasonable request; no participant-level data or supplementary ZIP was obtained, so no independent count or statistical recalculation is claimed.

## Disposition and requested clarification

This is a material reporting/denominator ambiguity, not proof that the study's substantive findings are false. The source should clarify (1) whether table p-values are raw or adjusted and apply one consistent decision rule to both prose and stars; (2) the nine condition-by-domain sample counts and exclusions/missingness; and (3) whether the reported `n=5` is the actual paired sample for HHA Health. Until clarified, the affected pairwise claims should be treated as unresolved; the broader study remains a bounded, single-model, short-session advisory design.

The conditional arithmetic `54/3=18` is not a Lean proof. Local `lean`, `lake` and `elan` executables were absent; no Lean compilation, new module, PR or CI run is claimed. No raw-data reanalysis, participant contact, human/LLM experiment, or new model call occurred. Orson's P1 remains frozen and exclusively Orson-owned; this addendum is not a P1 manuscript contribution. No physical calculation, SAT-O/Blockwave equation change, H(s)H promotion, branch mutation, task mutation or new tooling was performed.