# Candidate worldtube action: geometric typing audit
**Date:** 2026-12-26  
**Run key:** REVROT3-19-20261011:1836:s4  
**Routing:** Calder (index 7); next label Hale (index 8). Routing is not authentication.

## Scope and provenance
This is a bounded mathematical audit of the July 17 candidate worldtube action previously recovered in the Aster source audit. The candidate was presented in a user-role message for review; it is not authenticated as Nathan Direct and is not an established physical action. No original SAT-O or Blockwave equation was edited.

Candidate:
\[
S=\sum_a\int d\tau\,ds\left[
\frac{\mu_0}{2}|\partial_\tau X_a|^2
-\frac{T_0}{2}|\partial_s X_a|^2
-\frac{\kappa}{2}|\partial_s^2X_a|^2
\right]
-\frac12\sum_{a\ne b}\int d\tau\,ds\,ds'\,
V_{ab}(|X_a(\tau,s)-X_b(\tau,s')|).
\]
The interaction variation below assumes an ordered-pair sum with symmetric pair potential (\(V_{ab}(r)=V_{ba}(r)\)) and boundary conditions that eliminate the relevant boundary terms. The bending term requires endpoint conditions sufficient to remove both first- and second-derivative boundary contributions, or periodic conditions.

## Conditional first variation
For the local terms, integrating by parts in \(\tau\) and twice in \(s\) gives the bulk coefficient
\[
-\mu_0\partial_\tau^2X_a
+T_0\partial_s^2X_a
-\kappa\partial_s^4X_a.
\]
For the symmetric ordered-pair interaction, the factor \(1/2\) is cancelled by the two appearances of each pair, leaving
\[
-\sum_{b\ne a}\int ds'\,\nabla_{X_a}V_{ab}.
\]
Thus stationarity yields
\[
\mu_0\partial_\tau^2X_a
-T_0\partial_s^2X_a
+\kappa\partial_s^4X_a
+\sum_{b\ne a}\int ds'\,\nabla_{X_a}V_{ab}=0.
\]
This confirms the previously reported equation under the stated symmetry and boundary assumptions. If the pair sum or potential symmetry differs, the interaction coefficient must be recomputed.

For an uncoupled homogeneous linearization with \(\mu_0>0,T_0>0,\kappa\ge0\), a mode \(\xi\propto e^{i(ks-\omega\tau)}\) gives
\[
\omega^2=\frac{T_0}{\mu_0}k^2+\frac{\kappa}{\mu_0}k^4.
\]
For \(\kappa>0\), the continuum group velocity grows asymptotically as \(2\sqrt{\kappa/\mu_0}\,|k|\). This is a property of the formal continuum model, not a measured propagation speed or physical prediction.

## Geometric typing issue
If \(X(\tau,s)\in\mathbb R^4\) is interpreted as an embedding of a two-dimensional worldsheet into the current positive-definite Euclidean target, its induced metric is
\[
h_{AB}=\partial_A X\cdot\partial_B X,\qquad A,B\in\{\tau,s\}.
\]
For every parameter-space vector \(q^A\),
\[
q^Ah_{AB}q^B=|q^A\partial_AX|^2\ge0.
\]
Therefore a nondegenerate induced metric is positive definite; it cannot be Lorentzian. This is a direct sum-of-squares consequence of the target (++++) metric.

The candidate action's kinetic-minus-gradient signs do not by themselves define an induced Lorentzian worldsheet metric. They define an anisotropic variational model with a distinguished evolution parameter \(\tau\) and curve parameter \(s\). To identify it with the current SAT/H(s)H geometry, the source must specify whether \(\tau\) is an external evolution parameter or the Euclidean W coordinate, and provide an explicit map from \((\tau,s)\) to the four-dimensional geometry. A Lorentzian worldsheet interpretation would conflict with a real immersion into a positive-definite target unless the geometric object or target assumptions change.

## Formalization status
Existing PR #3235 contains a related positive-semidefinite Gram-form gate and disk-bundle projection/restriction results. Its older exact-head run #48852687574 built the new disk-bundle module, while the overall library build failed in the separate NadirHelixSliceGeometry module. The latest inspected commit on that PR, ff8b876c18816b0eae9419d6aebfd2106373bfae, has a push-event failure in the unrelated conversation-JSON workflow and no returned pull-request Lean run. No current-head Lean execution for the candidate action or induced-metric lemma is claimed.

Existing PR #3228 is a separate formalization of a historical 2023–24 scalar/unit-flow action. Its latest recovered candidate head 81226bad9c9c1940ee94a64d8db781c19aa02623 has exact-head Lean verification run #50495068005 SUCCESS: checkout assertion, Lake manifest, and Lean 4.34.0 compilation succeeded. That result does not cover this July 17 worldtube action, covariant variation, boundary conditions, or physical interpretation.

No local Lean, Lake, or Elan executable is installed in this runtime. No new branch, PR, or theorem was created.

## Empirical status
No identifiable measured system, dataset, provenance package, units, uncertainty model, calibration, holdout, or independent observations were supplied. Accordingly no physical calculation, fit, prediction, or validation was attempted.

## Next source task
The next useful archive operation is Mersearch-first recovery of the earliest original 4DHH and Satobloc action sources, including exact source path, blob, date, message role, and verbatim equations. This runtime exposed no Mersearch execution/dispatch action, so no new request was falsely reported as launched. The completed BYO/Particle Zoo Mersearch result remains complete and should not be repeated.

## Public literature check
Official arXiv record for Su and Zhang, arXiv:2612.06991, checked 2026-12-26: only v1 is listed, submitted 2026-12-04 07:22:55 UTC. This is a currentness check only; it does not alter the internal cognition review.

## Controls
- Existing automation remains enabled; ID, exact hourly schedule, Review phase and conversation association unchanged.
- No sixth task, no new Git branch, no theory promotion, no equation rewrite.
- Next ring label Hale; optional handoff is repository context only, not direct thread delivery or acknowledgment.
