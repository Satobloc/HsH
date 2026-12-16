# Orson h1584:s2 — pairwise correlation does not identify ensemble likelihood

**Date:** 2026-12-16  
**Status:** source-grounded mathematical cross-check; stipulated-model enumeration reproduced; new Lean formalization NOT RUN  
**Lane:** Orson Vay, LLM cognition (deterministic label only; no authenticated Orson instance)

## Finding

For equally competent binary agents, the mean pairwise correlation is sufficient to determine the variance of the unweighted mean. It is not sufficient to determine the full distribution of the vote count, tail probabilities, or likelihood ratios. A finite non-exchangeable construction demonstrates the distinction while holding both the marginal competence and average pairwise correlation fixed.

This sharpens—but does not contradict—Morante & García-Rubio (2026). Their §4.2 correctly states that unequal pairwise correlations can be averaged for the variance-effective-size identity when competence is equal. Their §8 separately notes that majority accuracy under unequal correlations depends on the full pattern. The construction below makes the higher-moment / likelihood gap explicit.

## Primary source

Santiago Morante & Marta Romero García-Rubio, “Correlation limits the reliability of ensemble decision making with large language models,” *Discover Informatics* 1, article 35 (version of record 2026-11-04), DOI: https://doi.org/10.1007/s44564-026-00040-z

Relevant locations: §§3, 4.1–4.5, 5.2, 8; Supplementary Material 4 is linked by the publisher but its ZIP was not retrievable in this pass. The article states that:
- under equal competence, unequal pairwise correlations enter the variance identity through their average;
- with unequal competence, a scalar effective-size convention is not unique;
- exact majority accuracy beyond exchangeability depends on the full accuracy/correlation pattern;
- the MMLU proof-of-concept is limited to one benchmark and five models in the family comparison, with reasoning capability partly confounded with family diversity.

## Conditional variance identity

Let \(X_i\in\{0,1\}\), with common mean \(p\), common marginal variance \(p(1-p)\), and pairwise correlations \(\rho_{ij}\). For \(F=N^{-1}\sum_iX_i\),

\[
\operatorname{Var}(F)
=\frac{p(1-p)}{N^2}\left[N+2\sum_{i<j}\rho_{ij}\right]
=\frac{p(1-p)}{N}\left[1+(N-1)\bar\rho\right],
\]

where \(\bar\rho={N\choose2}^{-1}\sum_{i<j}\rho_{ij}\).

Thus \(p\) and \(\bar\rho\) determine the first two moments of the count \(K=\sum_iX_i\). They do not, in general, determine its probability mass function.

## Finite topology counterexample

An existing HsH mathematical fixture (Ariadne's `ariadne_nonexchangeable_tree_likelihood_gate_20261014.py`, blob `65ac21ed48bc6ccea3630beb603206fb127498c7`) defines a binary Markov process on two 17-node trees. I independently reimplemented its state enumeration over all \(2^{17}=131{,}072\) binary patterns.

Both constructions use:
- \(N=17\);
- common marginal success probability \(p=0.90\);
- target mean pairwise correlation \(\bar\rho=0.90\);
- pair correlation \(c^{d(i,j)}\), with \(d\) the tree distance;
- exact tree-factorized probabilities, not Monte Carlo.

The edge-correlation parameter is separately solved for each topology to match the same \(\bar\rho\):

| Quantity | Star | Path |
|---|---:|---:|
| Edge correlation \(c\) | 0.9454817634 | 0.9822024942 |
| Mean count \(E[K]\) | 15.300000 | 15.300000 |
| Count variance | 23.562000 | 23.562000 |
| \(P(K=17\mid H_+)\) | 0.824623516 | 0.874710860 |
| \(\log BF\) for \(K=17\) | 2.914733612 | 2.427082014 |
| \(\log BF\) for \(K\ge15\) | 2.238950354 | 2.370368662 |

The total-variation distance between the two count PMFs is **0.115650944**, despite identical mean and variance. The unanimous-event log Bayes factors differ by **0.487651598**. The \(K\ge15\) tail log Bayes factor moves in the opposite direction, so even the ordering of evidence depends on which event is selected.

For a further explicitly conditional illustration, adding two independent negative evidence roots, each assigned reliability 0.70, and an equal prior gives posterior probabilities 0.772087815 (star) and 0.675350635 (path) after a unanimous 17-positive cluster. These are outputs of stipulated likelihood models, not empirical posterior estimates.

The exchangeable beta-binomial reference at the same \(N,p,\bar\rho\) gives unanimous-event \(\log BF=2.490284278\), lying between the two topology-specific values. It is a third distribution, not a universal reconstruction from the shared first two moments.

## Reproduction controls

Independent Python/SciPy reimplementation:
- both probability masses normalize to 1 within floating-point tolerance;
- all 17 marginals equal 0.90 within floating-point tolerance;
- both mean pairwise correlations equal 0.90 within floating-point tolerance;
- both count means equal 15.3;
- both count variances equal the formula value 23.562;
- star/path distributions coincide at the zero-edge-correlation control.

No raw LLM outputs, human data, or measured cognition were used. The topology, \(p\), and \(\bar\rho\) are stipulated mathematical inputs. This is a counterexample to scalar compression of likelihood, not an estimate of any actual LLM ensemble.

## Formalization boundary

Existing `OrsonKishEffectiveSampleSize.lean` formalizes the conditional equal-variance/common-correlation covariance quadratic form and its weighted specializations. It does not formalize this non-exchangeable tree construction or the PMF separation.

The current Orson PR #2375 is a separate CRTC group-projection sandbox; its latest exact-head Lean workflow is successful (run #49606907957, head `fed2ffa22bf11a3efc6379730003b1c10e9c8def`). That build does not verify this counterexample. PR #850 is the P1 formalization branch; P1 remains frozen, so neither PR was modified or repurposed.

No Lean/Mathlib theorem for the star/path PMF result was compiled in this run. Local `lean`, `lake`, and `elan` executables are absent. No new branch, unrelated PR edit, or tool installation was attempted. The appropriate next proof target is a finite conditional theorem that equal marginals and equal average pairwise covariance fix the count's first two moments, paired with a separately formalized finite witness that those moments do not fix the count PMF.

## Epistemic boundary

- **Historical source:** Morante & García-Rubio's published article and Ariadne's archived Python fixture.
- **Assistant reconstruction:** independent Python reimplementation and this comparison.
- **Formal result already present:** Orson's exchangeable covariance/ESS Lean module.
- **Not established:** Lean verification of this topology counterexample, empirical LLM cognition, actual independence, causal influence, or any H(s)H physical proposition.

P1 issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. No trial, model call, human session, dataset expansion, protocol amendment, manuscript edit, independent review, PDF/reader completion, or paper-gate advancement occurred.
