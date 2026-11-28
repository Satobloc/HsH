# Amendment 02 — exact-head Lean repair and source-boundary clarification

This amendment applies to the original time-normal source-fidelity report, [issue #2673](https://github.com/Satobloc/HsH/issues/2673), and its existing Amendment 01, [issue #2675](https://github.com/Satobloc/HsH/issues/2675). It records a later exact-head verification of the existing draft [PR #2672](https://github.com/Satobloc/HsH/pull/2672). It does not replace either earlier artifact.

## Exact-head repair

The prior exact-head build [#46182130750](https://github.com/Satobloc/HsH/actions/runs/46182130750) failed in AldusHouseholderPlane. The unit-normal hypothesis was normalized through inner-self-equals-norm-squared, leaving the arithmetic goal 1 - 2 = -1 unsolved; the failed declaration consequently reported sorryAx. The first failure on the preceding head also exposed two trigonometric definitions that needed to be marked noncomputable.

The repair is commit d56f65775a76f8b8cf3a6a8c74f83a3a1aba785b, with file blob 235011d9278d9c09b9c8d60ac7f320a98f1768cc. It marks timeNormalPlaneNormal and timeNormalPlaneHouseholder noncomputable, derives the squared-norm equality from the unit-inner-product hypothesis, and closes the residual numeral identity with norm_num.

**Exact PR head:** d56f65775a76f8b8cf3a6a8c74f83a3a1aba785b

**Exact-head Actions:** [#46182536571](https://github.com/Satobloc/HsH/actions/runs/46182536571) — SUCCESS. The exact PR-head checkout assertion passed. Lean 4.34.0 / Lake 5.0.0; full verification root 8,949 successful jobs; AldusHouseholderPlane built at 8,927/8,949.

The seven inspected target theorem axiom reports contain propext, Classical.choice and Quot.sound. No sorryAx appears in those reports. Tests, lint, leanchecker, nanoda and the separate global axiom audit were skipped.

## Source and mathematical scope

Nathan Direct's 2026-10-07 message in Meridian Free Build (conversation 6ac45d1f-17b0-83ea-ad1f-fa524602378b; raw export blob 7af1561b321f4d9364da5eb111df689efc652827; message 1d284b55-d7be-45f7-92a6-15e4734347c8; 2026-10-07T06:12:30.134Z) describes angular rotation/torsion of the time normal as a result of interaction with matter. It does not define a metric/signature, connection, field domain, transport parameter, matter-coupling law or observable.

The immediately following assistant message introduced Omega_t(s) = norm(D_s n_hat_t) and Theta_t(gamma) = integral_gamma Omega_t(s) ds. These are assistant reconstruction, not Nathan Direct.

The conditional unit-director theorem applies only to a differentiable curve in a real positive-definite inner-product space: constant squared norm implies inner(n, n') = 0. It is a tangent-to-the-unit-sphere identity. It does not formalize matter interaction, curved-manifold covariant transport, affine torsion, Frobenius vorticity, Lorentzian geometry or a worldtube-to-observable map.

The separate 2D Householder/induced-form construction is an assistant reconstruction of the sandboxed metric-induction proposal in HAGALAZ_DEF+ section 10 (source blob f1b7e7a1bbb041b2ad0142aebb75b2bfda29b3e4). That section describes g = delta - 2 u tensor u on Euclidean R4 with a unit field, but explicitly classifies the physical/emergent spacetime mechanism as sandboxed and requiring substantially more derivation and comparison. The 2D algebraic result is not an established physical metric or a derivation of Nathan's time-normal torsion statement.

## Disposition

PR #2672 remains OPEN / DRAFT / UNMERGED, stacked on infrastructure PR #262. The exact-head Lean build verifies only the formalized conditional mathematics and its supplied assumptions. It does not establish source-translation soundness or physical truth.

No physical calculation, measured-system prediction, fit, independent observation, manuscript gate advancement or BEDROCK theory promotion is claimed. The original report and Amendment 01 remain preserved unchanged.
