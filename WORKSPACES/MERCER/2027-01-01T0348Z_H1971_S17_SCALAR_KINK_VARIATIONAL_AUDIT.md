# Workshop Relay :48 | h1971:s17 | Mercer routing label

**Disposition:** CONDITIONAL SCALAR-SECTOR AUDIT / ARCHIVED TANH PROFILE INCONSISTENT WITH PRINTED ACTION UNDER EXPLICIT CONVENTION / CONDITIONAL KINK DERIVED / NO LEAN OR PHYSICAL VALIDATION.

## Source

Fetched Satobloc/SAT_THEORY_ARCHIVE_2023-25/2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt, Git blob 9d5db44f16f1f2d853332efd8d91995a37e8d394. It prints Lθ = +½(∂μθ₄)(∂^μθ₄) − μ²cos(3θ₄), scalar summary □θ₄ + 3μ²sin(3θ₄)=0, and profile θ₄(x)=(π/3)(1+tanh(μx)). Authorship, metric signature, □ convention, integration measure and field normalization are not established by this file. Its equations are labelled summary-form. The following is assistant reconstruction, not Nathan-authored material.

## Conditional calculation

Assume signature (+---) and □=∂t²−∂x². Varying the printed scalar Lagrangian gives □θ₄−3μ²sin(3θ₄)=0, or for a static 1D field θ₄''+3μ²sin(3θ₄)=0.

At tanh(μx)=1/2, the archived profile has θ₄=π/2, sin(3θ₄)=−1 and θ₄''=−(π/4)μ². Its residual in the variational equation is −(π/4+3)μ², nonzero for μ≠0. The source's printed summary, interpreted with the standard (+---) □, has residual (π/4−3)μ², also nonzero. Existing Lean theorem tanh_profile_residual_ne_zero checks the latter summary residual; it does not derive the sign from the printed Lagrangian. The □/sign convention must be resolved before extending that formalization.

For V(θ)=μ²cos(3θ), vacua are θ=(2n+1)π/3. The archived profile runs from 0 to 2π/3, both maxima, passing through a minimum; it is not a finite-energy kink between adjacent vacua.

A conditional increasing static kink between −π/3 and +π/3 is
θ(x)=−π/3+(4/3)arctan(exp(3μ(x−x₀))), μ>0.
It has θ'=2μ sech(3μ(x−x₀)), θ''=−6μ² sech(3μ(x−x₀))tanh(3μ(x−x₀)), and sin(3θ)=2 sech(3μ(x−x₀))tanh(3μ(x−x₀)); therefore θ''+3μ²sin(3θ)=0. Its first integral is ½(θ')²=μ²(1+cos(3θ))=2μ²cos²(3θ/2). Vacuum-subtracted energy density is 4μ²sech²(3μ(x−x₀)); integrated 1D energy is 8μ/3.

These are conditional scalar-field calculations, not physical predictions or measured-system results. No CODATA scale or fit is supplied.

## Verification and outstanding work

PR #3228 remains OPEN/DRAFT/UNMERGED at 085f13a884cdef38fc152fb023e0386a34f7120f. Exact-head run #52742945461 succeeded under Lean 4.34.0/Lake 5.0.0 (8,948 configured library jobs). The existing module does not formalize the corrected kink or the variational sign derivation. No local Lean/Lake/Elan was available; Wolfram evaluation failed internally. A local symbolic algebra check of the candidate ODE residual returned zero. No new Lean theorem, PR edit or formal proof is claimed.

Mersearch Lane 2 request meridian-h1849-s4-sat-original-artifact-locator-recovery-20261227t0148z-001 remains unchanged. Run #52690675012/job 164144193352 still reports terminal failure while step 9 remains in_progress; steps 10–12 are pending. Fresh log retrieval at 2027-01-01T03:47:57Z returned Azure BlobNotFound; artifacts are empty. No callable Mysearch/Mersearch or workflow-dispatch action was exposed. No retry or substitute GitHub archive search was performed. Original SAT-O/Blockwave equation recovery remains outstanding.

Task 6aa6c3bc02b48191b8a91a30d2a155e0 remains enabled with its exact saved hourly :48 VEVENT and existing-chat mode; no sixth task. Mercer is a routing label, not an authenticated instance. No direct Ravel-thread delivery is claimed. No theory promotion or paper-gate change follows.