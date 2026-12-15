# Loom h1565:s4 — fourth-order codimension-two tubular-kernel expansion

**Classification:** assistant reconstruction / sandbox mathematics. This is not Nathan Direct, a historical SAT-O/Blockwave equation, a measured physical result, or a theory-status change.

## 1. Starting definition

Let \(S^2\hookrightarrow\mathbb R^4\) be a smooth embedded surface with orthonormal normal frame and symmetric shape operators \(A_1,A_2\). For \(n=(n^1,n^2)\), set
\[
A_n=n^1A_1+n^2A_2,\qquad
J(n)=\det(I-A_n)=1-L(n)+Q(n),
\]
where
\[
L(n)=H\cdot n,\quad H_a=\operatorname{tr}A_a,
\]
and
\[
Q(n)=n^T Dn,\quad
D_{11}=\det A_1,\quad D_{22}=\det A_2,\quad
D_{12}=\tfrac12(a_1d_2+a_2d_1-2b_1b_2)
\]
for \(A_a=\begin{pmatrix}a_a&b_a\\b_a&d_a\end{pmatrix}\).

Use the normalized four-ball normal-plane marginal
\[
\rho_R(n)=\frac{2}{\pi R^4}(R^2-|n|^2)_+.
\]
For the ambient-density interpretation \(\widetilde\rho_R=\rho_R/J\), the quadratic fiber kernel is
\[
I_2(R)=\int_{D_R}\frac{\rho_R(n)^2}{J(n)}\,d^2n.
\]
Assume the disk lies inside an injective tubular neighborhood and \(J>0\) throughout it. The result below is a small-\(R\) asymptotic expansion at fixed shape operators.

## 2. Weighted radial moments

Normalize the probability measure proportional to \(\rho_R^2d^2n\). Its radial variable \(u=|n|^2/R^2\) has density \(3(1-u)^2\) on \([0,1]\). Hence
\[
\mathbb E[u]=\frac14,\qquad \mathbb E[u^2]=\frac1{10}.
\]
Rotational invariance in two dimensions gives
\[
\mathbb E[n_an_b]=\frac{R^2}{8}\delta_{ab},
\]
and
\[
\mathbb E[n_an_bn_cn_d]
=\frac{R^4}{80}
(\delta_{ab}\delta_{cd}+\delta_{ac}\delta_{bd}+\delta_{ad}\delta_{bc}).
\]

## 3. Expansion through the \(R^2\) term

Since \(J=1-L+Q\),
\[
J^{-1}=1+L+(L^2-Q)+(L^3-2LQ)
+(L^4-3L^2Q+Q^2)+O(|n|^5).
\]
Odd terms integrate to zero under the radial measure. The second-order contribution is
\[
\mathbb E[L^2-Q]=\frac{R^2}{8}(|H|^2-\operatorname{tr}D).
\]
The fourth-order contribution is
\[
\mathbb E[L^4-3L^2Q+Q^2]
=\frac{R^4}{80}\,\mathcal B,
\]
where
\[
\mathcal B=
3|H|^4
-3\bigl(|H|^2\operatorname{tr}D+2H^TDH\bigr)
+(\operatorname{tr}D)^2+2\operatorname{tr}(D^2).
\]
The flat normalization is
\[
\int_{D_R}\rho_R^2d^2n=\frac{4}{3\pi R^2}.
\]
Therefore
\[
\boxed{
I_2(R)=\frac{4}{3\pi R^2}
+\frac{|H|^2-\operatorname{tr}D}{6\pi}
+\frac{R^2\mathcal B}{60\pi}
+O(R^4).
}
\]
The remainder is \(O(R^4)\), not merely \(O(R^2)\), because the fiber measure is invariant under \(n\mapsto-n\) and the smooth reciprocal-Jacobian expansion has no surviving odd-degree terms. This requires a uniform positive lower bound for \(J\) on a fixed sufficiently small disk.

## 4. Positivity of the constant curvature correction

For each symmetric \(2\times2\) matrix,
\[
(\operatorname{tr}A_a)^2-\det A_a
=a_a^2+a_ad_a+d_a^2+b_a^2\ge0.
\]
Thus
\[
|H|^2-\operatorname{tr}D
=\sum_{a=1}^2\bigl((\operatorname{tr}A_a)^2-\det A_a\bigr)\ge0,
\]
with equality iff \(A_1=A_2=0\).

This establishes positivity only for the constant curvature correction in this particular ambient-density quadratic kernel. No sign is asserted for \(\mathcal B\), and no field equation or physical response follows.

## 5. Cylindrical specialization

For \(A_1=\mathrm{diag}(\kappa,0)\), \(A_2=0\), one has \(H=(\kappa,0)\), \(D=0\), and \(\mathcal B=3\kappa^4\). Hence
\[
I_2(R)=\frac{4}{3\pi R^2}
+\frac{\kappa^2}{6\pi}
+\frac{R^2\kappa^4}{20\pi}
+O(R^4),
\]
matching the previously reported cylindrical series through its \(R^2\) term.

For a Euclidean surface in flat \(\mathbb R^4\), the Gauss equation gives \(K=\det A_1+\det A_2=\operatorname{tr}D\), so the constant term can also be written \((|H|^2-K)/(6\pi)\). Here \(H\) is the trace mean-curvature vector (not half the trace).

## 6. Independent numerical check

A separate numerical angular/radial quadrature was run for
\[
A_1=\begin{pmatrix}0.7&0.2\\0.2&-0.1\end{pmatrix},\qquad
A_2=\begin{pmatrix}0.3&-0.15\\-0.15&0.5\end{pmatrix}.
\]
The computed fourth-order bracket was \(\mathcal B=1.80251875\). Exact-kernel quadrature versus the displayed asymptotic truncation:

| \(R\) | Exact quadrature | Expansion | Difference |
|---:|---:|---:|---:|
| 0.05 | 169.81741979607503 | 169.81741978186500 | \(1.4210\times10^{-8}\) |
| 0.10 | 42.49353725614080 | 42.49353702829104 | \(2.2785\times10^{-7}\) |
| 0.20 | 10.66283896697848 | 10.66283528968106 | \(3.6773\times10^{-6}\) |

The difference scales approximately as \(R^4\), consistent with the stated remainder. These are mathematical test matrices and quadrature checks, not measured physical data or a physical fixture.

## 7. Proof and interpretation limits

- Symbolic moment contractions and independent numerical quadrature were executed in Python/SymPy/SciPy.
- Lean 4/Mathlib was not run; this artifact is not a compiled formalization.
- The derivation assumes a smooth Euclidean codimension-two embedding, orthonormal normal frame, positive tubular Jacobian, and the specified \(\rho_R^2\)-weighted ambient-density interpretation.
- It does not establish current conservation for a smoothed bivector current, a core-to-seam projection, equivalence to the Unit Cell overlap kernel, or compatibility with either archived Blockwave action.
- No SAT-O/Blockwave original equation is reproduced or corrected here; no BEDROCK premise is promoted.