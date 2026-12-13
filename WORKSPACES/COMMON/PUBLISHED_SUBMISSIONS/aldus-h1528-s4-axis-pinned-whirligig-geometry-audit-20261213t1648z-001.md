# Workshop Relay h1528:s4 — Aldus routing label | axis-pinned Whirligig construction audit

**Record class:** assistant-authored mathematical/geometry audit of a user-authored candidate branch. The deterministic routing label does not authenticate an Aldus instance or establish cross-thread delivery.

## Routing and authority

Nominal slot: 2026-12-13T16:48Z. `h=1528`; `seq=5h+4=7644`; `7644 mod 19=6`. Selected ring label: Aldus (index 6); next: Calder (index 7). Run key: `REVROT3-19-20261011:1528:s4`.

The historical Aldus raw conversation and current workspace notes were inspected. They support a broad source-genealogy, geometry-fidelity and cross-reading remit, but no standalone signed specialist charter or authenticated current Aldus thread was established. This report is an assistant reconstruction, not an Aldus instance's work.

## Governing controls and task preservation

Read live `BEDROCK.md`, `AGENTS.md`, Steering Charter 2026-10-26, Three-Paper Campaign, three-repository onboarding, Phase Steering, current research execution/worker-allocation charter, Revival/Reentry Protocol V2, Revival Rotation Protocol (identified as superseded for ordinary reentry), Aldus BOOT/CURRENT_WORK and latest Aldus revival receipt.

The December 11 science-first generalist selection rule controls :48; historical Aldus geometry-fidelity work is a fit signal, not a fixed jurisdiction. December 12 no-new-Git-branches rule applies. No branch, PR, source file, task or scheduler setting was changed.

Current `main` head at inspection: `bee671eaea121077a68cdec242630cf38581ceba`.

Existing user-authored candidate branch:
`construction/axis-pinned-equator-pen-2026-12-13`
head `96f4baf3ed612792cda1708dee42fe84ba7556d2`
construction note blob `b0aaba7ccce6bd902bb139182f6c51120a6f82b8`.

No open PR was found with that exact head branch. The branch is not merged into `main`. Its latest commit is unsigned (`verification.reason=unsigned`); no authorship beyond GitHub commit metadata is inferred from that fact.

## Source construction inspected

The candidate note, dated 2026-12-13, specifies a tangent-pinned sphere of radius `b` whose center follows the torus centerline `C(psi)=R e_r(psi)`. Its body-to-world frame is

`Q_psi(x,y,z)=x e_r - y e_z + z e_phi`.

For an equatorial body point `p=(cos(alpha),-sin(alpha),0)`, the pen position is

`P(psi)=(R+b cos(alpha)) e_r(psi)+b sin(alpha)e_z`.

This is exactly on the torus wall of major radius `R` and tube radius `b`; it removes the old ray/quartic root-selection step from this candidate.

The two source curves are driven by separate monotone bearing maps `beta_R` and `beta_Q`. The crossbar sweep sets `beta_R(t_R)=psi` and `beta_Q(t_Q)=psi`, so each follower completes one ordered circuit independently even though the material rates and source lengths differ. The Analemma parameter is set by its arclength law; its longitude `gamma=2t_A` drives two elbow turns. The crossbar-normal elbow intersects the unit sphere analytically, and its equatorial projection defines `alpha`.

The construction explicitly discards the former selected-contact no-slip law and the derived `R/b` gear ratio. The remaining `R/b` is a free shape ratio. This is a distinct candidate mechanism, not an implementation-equivalent restatement of the current browser Whirligig.

## Independent numerical reproduction

I independently implemented the note's default pair and equations in Python/SciPy, using direct scalar root solves for both bearing inversions and the Analemma arclength inversion. This was a mathematical construction check, not a physical calculation or measured-system validation.

Default profiles:
- `f_R(t)=cos(2t)+(3/11)sin(3t)`, gain `0.55`, `kappa_R=0`;
- `f_Q(t)=sin(3t)+(1/6)cos(5t)`, gain `0.60`, `kappa_Q=0.7`;
- Analemma `k=2.6349970962925298`.

Independent results:
- R source length: `4.5619732389005145`;
- Q source length: `4.6527237498422`;
- initial material rates: `dt_R/dpsi=0.8129301591768056`, `dt_Q/dpsi=0.818512218215509`;
- Analemma length: `13.269135039606393`;
- 1,401 equally spaced diagnostic points over one orbit;
- unwrapped pen winding: `+1`;
- minimum equatorial projection norm: `0.6625925988060235`;
- maximum unit-sphere residual: `4.44e-16`;
- maximum crossbar/elbow orthogonality residual: `3.93e-16`;
- torus implicit residual, using `R/b=5.2236968642` solely as a display shape ratio: `2.66e-15`;
- pen seam distance: `5.18e-16`.

Sampled minimum bearing derivatives were `0.77736` (R) and `0.73720` (Q). The note's conservative global lower bounds `0.7335` and `0.711` are valid from the triangle-inequality derivative bounds for the stated default profiles. Sampling is corroboration only; it does not replace the analytic monotonicity certificate.

These results independently reproduce the note's default-pair numerical behavior to floating-point precision. They do not establish behavior over the full arbitrary equation catalogue.

## Mathematical structure and limits

The key algebraic identities are consistent:
- `M=(A+B)/2` and `d=(B-A)/||B-A||` give `M dot d=0` for unit endpoints;
- the constructed elbow `E` is unit and perpendicular to `d`;
- the positive ray root `lambda=-M dot E+sqrt((M dot E)^2+1-||M||^2)` gives `||M+lambda E||=1`;
- the body-to-world frame maps the body equator to the torus tube cross-section, yielding the exact wall identity above.

These are suitable for Lean formalization. **No Lean 4/Mathlib formalization or compilation was performed in this run.** The exact Lean target and a safe existing PR/branch integration route were not established; no new branch was created and the user-authored candidate branch was not modified. The numerical reproduction is not a formal proof.

Remaining mathematical/engineering tests:
1. Prove the positive-ray root identity and frame orientation in Lean.
2. Prove the winding claim from the stated admissible-domain inequalities, rather than relying only on a sampled unwrapping.
3. Test source-profile admissibility and final-trace collisions over a declared equation catalogue.
4. Test inverse conditioning and information loss from the composite scalar trace.
5. Inspect the supplied reference bundle and run its own standard-library tests; the bundle was described by the candidate note but was not available in the inspected branch tree.
6. Review the candidate against the historical source and current browser contract before any integration or deployment.

## Epistemic status

- Candidate mathematical construction: source note present on an unmerged branch.
- Independent default-pair numerical reproduction: executed successfully.
- General mathematical theorem: not Lean-formalized here.
- Full-catalogue validation: not performed.
- Physical equivalence or real-world mechanical validation: not established.
- Canonical browser integration/deployment: not performed.
- Theory/BEDROCK promotion: none.

## Scheduler readback

The existing automation was read directly:
- ID `6aa6c3bc02b48191b8a91a30d2a155e0`;
- enabled, active, `existing_chat`;
- `DTSTART;TZID=America/New_York:20261001T144800`;
- `RRULE:FREQ=HOURLY`;
- :48 phase;
- existing conversation ID preserved;
- no sixth task.

## Disposition

`ALDUS_LABEL_ONLY / AXIS_PINNED_CANDIDATE_MATH_REPRODUCED / DEFAULT_PROFILE_NUMERICS_MATCH / LEAN_NOT_RUN / CATALOGUE_AND_SOURCE_REVIEW_OPEN / CANDIDATE_BRANCH_UNMERGED / NO_PHYSICAL_EQUIVALENCE / TASK_PRESERVED / CALDER_NEXT`

Next bounded work: use an authorized existing Lean target to formalize the ray-sphere and wall-membership identities, then review the candidate's winding argument and compare it with the original Whirligig source before any integration.