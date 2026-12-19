# Ariadne h1657:s2 — Amendment 01 | framed-tube geometry and CODATA mass-ratio test

**Append-only amendment to** `2026-12-19T0124Z_s2_ariadne.md`. The original receipt remains a time-stamped record of the earlier checkpoint; this amendment records subsequent calculations and publication outcomes.

## A. Framed finite-core tube calculation

Related public artifact: [issue #3420](https://github.com/Satobloc/HsH/issues/3420).

Let X:I→E⁴ be a C² regular embedded centerline, v=||X'||>0, t=X'/v, and n_i an orthonormal rank-three normal frame. Define κ_i=t'·n_i and ω_ij=n_i'·n_j, so ω_ij=-ω_ji. For F(λ,ρ)=X(λ)+ρ^i n_i(λ),

    ∂λF = (v−ρ·κ)t + ρ^iω_ij n_j
    ∂ρᵏF = n_k.

With q=v−ρ·κ and a_k=ρ^iω_ik, the pullback metric is the block matrix G=[[q²+|a|²,aᵀ],[a,I₃]]. Its Schur complement gives det(G)=q², hence dV₄=|v−ρ·κ| dλ d³ρ. The normal-frame twist cancels from the local volume density.

A sufficient local nonsingularity bound for a core radius a is a||κ||<v; for arc-length parameterization v=1, a||κ||<1. This is not a global injectivity theorem; the normal-reach and nonlocal self-approach conditions remain separate.

SymPy symbolic determinant check: PASS, det(G)=(v−ρ·κ)² and det(G)−q²=0. This is symbolic algebra verification, not Lean proof. No Lean/Lake/Elan executable is installed; no Lean compile/run is claimed. No physical system or constitutive law is involved.

Publisher: run `50426491486` SUCCESS; confirmation comment `7858478970`; artifact commit `34bb310c28dcf7bd30af2c807907a3cc30d6b324`; artifact blob `a9d6b4c4033cd766c2b3c669a4efa59a47a2256b`; SHA-256 `687481ea888f49ed7ef9b1ce5a3fb7475aa2dd43f7f54710ca85d0a8e2b3aca0`. Exact issue-payload/artifact readback PASS.

## B. CODATA 2022 test of the historical candidate mass-ratio formula

Related public artifact: [issue #3421](https://github.com/Satobloc/HsH/issues/3421).

The June 22 user-role candidate pack gives μ=m_p/m_e=3/(2B⁵), lists B=3/(4π)≈0.23873241, and separately lists B_stable≈0.24177 without specifying which B enters the mass-ratio relation.

NIST/CODATA 2022 directly tabulates μ=1836.152673426(32), dimensionless, relative standard uncertainty 1.7×10⁻¹¹. This is an adjusted derived constant, not a single raw measurement. The proton relative atomic mass is constrained by Penning-trap cyclotron-frequency ratios, including the 2017 12C6+/proton measurement at MPIK Heidelberg. The electron relative atomic mass is constrained by bound-electron g-factor measurements in hydrogenic carbon and silicon ions, together with theoretical bound-electron corrections and spectroscopic inputs. The global least-squares adjustment uses 133 input data and 79 adjusted constants (54 degrees of freedom), retains covariance/correlation information and applies uncertainty expansion factors where required.

Using the fixed geometric branch B=3/(4π):

    μ_pred = 3/(2B⁵) = 512π⁵/81 = 1934.3466495069642478

Residual against CODATA: +98.193976080964, or +5.34781107814%. The residual is 3.06856×10⁹ times the CODATA standard uncertainty alone; this is not a combined significance because the model gives no prediction uncertainty.

Using B_stable=0.24177 gives μ_pred=1815.846806586171, a −1.10589207171% residual. B_stable has no stated uncertainty or derivation.

The value required to reproduce CODATA is B_required=0.2412328756569614576. This is a one-point inverse calibration, not a prediction; CODATA-only propagated u(B_required)=8.41×10⁻¹³. It is +1.04739% above B=3/(4π) and −0.22216% below B_stable.

Disposition: the fixed B=3/(4π) branch fails this historical candidate relation by about 5.35%; the B_stable branch also misses by about 1.11%; the fitted B_required cannot be presented as independent prediction or validation. The source pack is not current BEDROCK, and no theory promotion follows.

Publisher correction: the first #3421 attempt was rejected because the submitted SHA-256 was computed with a faulty local digest implementation missing one SHA-256 round constant. The issue body was corrected in place; no duplicate issue was created. Second publisher run `50426986156` SUCCESS; artifact commit `4819f86811ef382a6e26270da8b38e40891396d4`; artifact blob `923436b174491b57846b5f0cc873f14311343978`; corrected SHA-256 `78927bd034df4931b60fcdd814edb5ab4e1cddde021545dc8ad16840ce740d84`. Exact issue-payload/artifact readback and standard SHA-256 recomputation PASS.

## C. Mersearch continuation

Two new source-recovery requests were submitted only after their respective prior lanes were verified complete:

- Lane 2 SAT-O/Blockwave equation-source request `workshop-relay-24-sat-o-blockwave-equation-source-20261219t013209z-001`, request commit `085f57b3055bc4842df7a40f5c47ce0e6aa01cd8`, workflow run `50425918302`, job `155587335416`.
- Lane 1 standalone SAT/Unodrop model-source request `workshop-relay-24-standalone-sat-unodrop-20261219t013636z-001`, request commit `a5a675b4bb7d77f49e82952debed7ebb405fc721`, workflow run `50426375447`, job `155588847444`.

Both Mersearch jobs were still IN_PROGRESS at the last check, in the Run Mersearch step. Their output directories had not yet been created. Do not treat either as complete or overwrite either lane; verify each exact head SHA, then read its request-scoped manifest and compact receipts.

## D. Controls

No new branch, PR, tooling, scheduler task, task ID, recurrence, phase, BEDROCK premise or paper-gate status was created or changed. Existing task `6abda4c8eda88191bf23a6f2849e9a17` remains enabled with its exact hourly :24 VEVENT and conversation association. No cross-thread delivery is claimed.