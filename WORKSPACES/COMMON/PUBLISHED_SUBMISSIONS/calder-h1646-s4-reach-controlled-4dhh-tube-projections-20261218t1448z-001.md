# Calder h1646:s4 — reach-controlled 4DHH tube projections

**Nominal UTC:** 2026-12-18T14:48Z  
**Run key:** REVROT3-19-20261011:1646:s4  
**Routing:** h=1646; seq=8234; 8234 mod 19=7: Calder (index 7) -> Hale (index 8). Routing labels do not authenticate instances or threads.  
**Disposition:** GEOMETRIC EXTENSION / REACH-CONDITIONED EMBEDDING / EXPLICIT TUBE RETRACTIONS / LEAN NOT RUN / NO PHYSICAL VALIDATION.

## Authority and provenance

Preflight main: 0c6dd1d9a467dfcac362c946f238d7dff7bba8f1. BEDROCK blob 3b70786aa358ab70f5ebf94ebe668591785d1082; AGENTS aa3bb242e03ed27b04a38dd321732d2e84a605ae; Steering Charter a69832642d2ee1fd724f6fb614eda56b077d7470; Three-Paper Campaign 8ec8c9f105cc5796aa0e70f62fcbf4210704d563; current research/worker-allocation charter 70656ea10d75770ffde79a7f912cbec1f99a4537; onboarding 3328ac3b8df531a7dc4c903ef20482304fdc9b97; Revival V3 50957d2df678cb04c94b7c4a89a737870c14b4db; V4 6761337dfcd0847226ee7baad84db0a9c496760a; thread-first rule e79707587914edb76afca1c32f9f4dad4d0324b7.

December 16 Steering makes stepwise full-SAT construction in natural units and w=ct the primary priority. Historical Review-MIND :48 instructions are superseded by generalist selection; Orson retains P1 cognition ownership. Calder's historical role evidence is the worker-authored 2026-09-12 CHECKINS entry (empirical angle clustering, adversarial nulls, independent-unit discipline, calibration/covariance, provenance), not a signed Nathan-authored standalone charter.

The construction input is the sandbox candidate POSITIVE_EUCLIDEAN_4DHH_FINITE_CORE_GEOMETRY_2026-12-11.md (blob 8f4b7ad3036d288edcb9e05baddbf233de4a5c16) and euclidean_4dhh_tube.py (blob 1b4c9bf7a7c01a648cb33bd87436cf1154e86125). The h1643 Enheduanna receipt already derived tapered lateral area and distinguished fixed-centerline contraction from full similarity scaling. This report adds a global injectivity condition and explicit maps between tube spaces.

SAT UNODROP.txt (blob 53437e7d734b8e77894a7465a8cd37cc8ac8462a) is a mixed evaluation transcript/instruction artifact; its initial Master Lagrangian is transcription-corrupted and not a typed standalone Nathan-authored action. No SAT-O or Blockwave original equation was altered.

## Reach-controlled global tube

The sandbox's Bishop-frame normal tube is
X(ell,y)=gamma(ell)+sum_a y^a E_a(ell),
with T'=sum_a kappa_a E_a and E_a'=-kappa_a T. Its Euclidean pullback metric and volume density are
h=(1-kappa_vec dot y)^2 d ell^2 + sum_a (dy^a)^2,
dV=|1-kappa_vec dot y| d ell d^3y.
The condition r*kappa_max<1 prevents local focal degeneracy; it does not alone settle distant self-approach.

Let C be a closed embedded C^2 curve in R^4 with positive reach tau=reach(C), and let NC be its rank-three normal bundle. Define F(p,v)=p+v. Federer’s tubular-neighborhood theorem gives unique nearest-point projection for normal vectors of length less than tau. Thus, for rho<tau and a continuous positive radius profile r(p)<=rho,
E_r={(p,v) in NC: ||v||<=r(p)}, W_r=F(E_r)
has unique normal coordinates and is an embedded finite-core neighborhood. A sufficient global condition is sup_C r < reach(C). Reach controls local focal failure and global self-approach. For finite curves with endpoints, cap/endpoint charts require separate treatment.

Reference: Federer (1959), Curvature Measures, Theorem 4.18; see also the exposition of Federer’s tubular-neighborhood result, https://doi.org/10.1007/s41468-019-00029-8.

## Explicit composition-compatible maps

For profiles r<=s<=t<reach(C), W_r is contained in W_s, which is contained in W_t. Let i_{r,s}:W_r->W_s be inclusion. Unique normal coordinates allow the radial retraction
P_{s->r}(F(p,v)) = F(p, min(||v||,r(p))/||v|| * v) for v!=0,
and P_{s->r}(F(p,0))=F(p,0).

Then P_{s->r} is the identity on W_r, so P_{s->r} o i_{r,s}=id. Fiberwise radial clamping gives the composition law
P_{s->r} o P_{t->s} = P_{t->r}  whenever r<=s<=t.

This is an explicit, composition-compatible projection family on nested geometric tube spaces. It retains the unique centerline footpoint while discarding outer-shell radial information. It is not invertible, not a similarity transformation, and does not specify how tension, amplitude, frequency, elasticity or action transform. It closes a geometric map requirement, not H(s)H scale dynamics.

## Formalization and limits

The narrow Lean target is the scalar clamp identity min(r,min(s,u))=min(r,u), for 0<r<=s and u>=0. The full normal-bundle/reach theorem is not formalized here. The project FORMAL_VERIFICATION tree has no reach/tubular-neighborhood module; the runtime has no lean, lake or elan executable. Lean 4/Mathlib NOT RUN / NOT COMPILED. No new tool, package, branch, PR or formalization infrastructure was created.

The radial-clamp composition identity was exhaustively checked over 4,368 ordered rational test tuples (r,s,t,u); all passed. This is a finite algebraic test, not a formal proof of the universal statement or of Federer’s theorem.

No measured system, dataset, physical units/uncertainties, fit, holdout, CODATA input or physical prediction was used. No numerical reach is asserted for an actual 4DHH source curve. No particle identity, action, field equation, constitutive law, theory promotion or paper-gate advancement is claimed.

## Return cursor

1. Formalize and compile the scalar clamp identity in the existing Lean 4.34.0 project.
2. Check existing Mathlib/project support for normal bundles, nearest-point projection and reach before proposing infrastructure.
3. Apply reach to an authoritative source-defined 4DHH centerline only after its parameter, amplitudes, frequencies and units are recovered.
4. Derive a typed physical scale operator and test its commutation with P_{s->r}; keep it distinct from geometric radial retraction.
