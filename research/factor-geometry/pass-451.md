# Factor Geometry pass 451: literal outside output Type I and physical ordinary zero saddle

**Proof-obligation score: 55/100 (+0).** Original C134 same-offset signed threshold and exact fee remain open. Prior jointly signed handoff-450 `a51014bf4d01dfd945fd8879866bcb35dbb10d44`. Independent signed work and reciprocal audits: **sun_xr_c1 and sun_xr_c2**.

**Preflight:** C1 exactly opens quadratic output Λ on the original whole outside and pays both output Type-I legs only with their own physical matched major. C2 independently opens the true ordinary P on that same outside against actual prime output. Neither may move the original guard or infer the sign from a lone paid leg.

## C1: complete output Type I disappears from the original outside at square-root-of-D₁ cut; exact moderate/large Type II partition

Write \(Y=M^2\), \(D_1=\lfloor X^{.13740}\rfloor\), \(T=X^{.00010}\), and let \(\mathfrak M\) be C442's original disjoint circular arcs \(|\alpha-a/q|\le T/Y,\ q\le D_1,\ (a,q)=1\). Keep \(\mathfrak m=\mathbb T\setminus\mathfrak M\) exactly. Write \(P=n+k,\ Q=n+k^2\), \(W_k=w(k/M)\Theta(P)\) and \(U(\alpha)=\sum_{k\in V} W_k e(-\alpha Q)\). No extra high guard on U. Denote by \(K_{\mathfrak m}(h)=\int_{\mathfrak m} e(\alpha h)d\alpha\) the exact original outside projector; it is NOT a diagonal indicator.

**Genuine output Λ extension on the OUTSIDE.** On the full circle the difference between the true original \(\Theta(m)\) and \(\Lambda(m)\) on the global \(v(m/Y)\) pad is supported only at actual proper prime powers \(m=Q\). Squares satisfy \((\sqrt Q-k)(\sqrt Q+k)=n\), giving at most \(X^{o(1)}\) actual offsets. Higher powers in \(m\asymp Y\) give \(O(Y^{1/3}\log X)\) integers, each at at most one real k. With the actual true ordinary prime weight this is \(X^{.3500067+o(1)}\). On \(\mathfrak M\) itself bound the output power difference by \(Y^{1/2}X^{o(1)}\), the actual U by \(M X^{o(1)}\) and total arc measure by \(D_1^2T/Y\); the cost is \(X^{.27490+o(1)}\). Thus the change on literal \(\mathfrak m\) is native-fee-small, without treating an auxiliary prime power as a witness or altering the original major threshold.

**Exact elementary divisor inversion, with the true ordinary P retained.** For a held product d, consider the free output integer leg
\[
 Z_d(\alpha)=\sum_{\ell\ge1}G_d(d\ell)e(\alpha d\ell),\qquad
 G_d(y)=v(y/Y)g_d(y),
\]
where \(g_d(y)=1\) or \(\log(y/d)\) on the compact positive support (both exact Type-I possibilities). For \(q\le D_1,\ d\le E=\lfloor X^{.91240}\rfloor,\ \alpha=a/q+\beta/Y,\ |\beta|\le T\), Poisson on the genuine integer \(\ell\) yields
\[
 Z_d(a/q+\beta/Y)
   =\frac{\mathbf1_{q\mid d}}{d}\int_{\mathbb R}G_d(y)e(\beta y/Y)\,dy
     +O_A\!\left(\frac{Y}{d}X^{o(1)}
                         \big(Y/(dq)\big)^{-A}\right).
\]
Indeed the frequencies have normalized argument \((j-ad/q)Y/d-\beta\); only \(j=ad/q\) is central and only when it is integral. Every other alias is at least \(Y/(dq)-T\gg X^{.00022+o(1)}\) on these genuine ranges. Fixed-order derivatives of \(v(x)g_d(Yx)\) cost \(O_A(L)\) and higher aliases decay rapidly. After actual marks, all arcs and all d≤E divisor weights, arbitrary fixed A makes the total error smaller than the original fee. For example the summed leg factors are \(\ll Y X^{o(1)}\) and total arc mass is \(D_1^2T/Y\); taking A=20000 leaves wide slack. The β tail beyond T in the principal term also pays by the same fixed smooth output decay, with exact U bounded trivially. None of this estimates \(\Theta(P)\) in APs.

Integrate that central term with the EXACT actual U and all reduced a for q|d. Ordinary Fourier inversion in β selects the real \(G_d(Q)\) and exact numerator sum \(c_q(Q)\). Consequently, uniformly summed with bounded divisor-type coefficients,
\[
 \int_{\mathfrak M} U(\alpha) Z_d(\alpha)\,d\alpha
    =\sum_{k\in V} W_k G_d(Q)
          \frac1d\sum_{\substack{q\mid d\\q\le D_1}}c_q(Q)
       +\text{native-fee-small error}.
\]
The full circle instead gives \(\sum_k W_k G_d(Q)\mathbf1_{d\mid Q}\) exactly. If d≤D₁ then all divisors q occur and the elementary identity \(\sum_{q\mid d}c_q(Q)=d\,\mathbf1_{d\mid Q}\) cancels that true physical Type-I leg on the OUTSIDE pointwise at every real k. No P-unit simplification or row-independent marginals were assumed. In particular a large physical Type-I principal sum is not a positive outside baseline: it has been subtracted EXACTLY on its own same-domain major contribution.

**Complete output Vaughan split and actual first unpaid terms.** Use \(u_0=\lfloor\sqrt{D_1}\rfloor=X^{.06870+o(1)}\). The exact identity
\[
 \Lambda=\Lambda_{\le u_0}+\mu_{\le u_0}*\log
          -\mu_{\le u_0}*\Lambda_{\le u_0}*1
          +\mu_{>u_0}*\Lambda_{>u_0}*1
\]
is from \(\mu*1=\delta\) and \(\log=1*\Lambda\). The first term vanishes on the global output pad; the second and third have held d≤\(u_0^2\)≤D₁, so their entire original outside is now paid at fee. No prime power in \(\Lambda(b)\) below is dropped. For the real output Type II put \(A_{u_0}(d)=\sum_{ab=d,\ a,b>u_0}\mu(a)\Lambda(b)\). Its d automatically exceeds D₁. The original outside is now, to original fee, exactly the real signed sum of the following TWO disjoint terms:
\[
 \begin{split}
 R_{\rm mod}
 &=\sum_{k\in V} W_k v(Q/Y)
    \sum_{D_1<d\le E} A_{u_0}(d)
    \left[\mathbf1_{d\mid Q}
       -\frac1d\sum_{\substack{q\mid d\\q\le D_1}}c_q(Q)\right],\\
 R_{\rm short}
 &=\sum_{k\in V}W_k
    \sum_{\substack{a,b>u_0,\ c\ge1\\ab>E}}
     \mu(a)\Lambda(b)v(abc/Y)\,K_{\mathfrak m}(abc-Q).
 \end{split}
\]
For d≤E the first is the above exact signed marked-divisor correction; its bracket is nonnegative on literal d|Q since \(c_q(Q)=\varphi(q)\), but \(\mu(a)\) and the actual off-divisor Ramanujan terms are not signed by that fact. The second term has genuine free \(c\ll X^{.13762}\) from the true pad and retains every noncentral offset. On the restricted common true high \(\mathcal C_*\), the physical moderate diagonal has no term (Q prime or squarefree semiprime; any proper nontrivial divisor is prime and \(A_{u_0}\) needs two factors). Its full diagonal Type II is exactly \(-\log Q\) on the genuine semiprime and zero on the true prime. That is the A high-guard trace identity for matching weights, NOT the outside identity; the complete unconditional original U in the display is unchanged.

Thus the original sufficient comparison is still
\[
 R_{\rm prim}+\Re(R_{\rm mod}+R_{\rm short})
   \ge -M(\textstyle\int w)S_n
       +(1+c)\lambda C_n\log(2X+3M)
\]
with old strict fee slack. No product here is treated as actual prime Q merely by lying in the outside aperture, no prior major amount is charged twice, no Π₁ change. Neither true signed Type-II return nor the required joint lower is proved. **55/100 (+0).**

## C2: literal original threshold and two distinct actual zero uses

Keep C441–444 with n fixed in (X,2X], M=ceil X^.52501, Y=M², D₁=floor X^.13740, T=X^.00010, complex circle representative α∈[−1/2,1/2). Let w≥0 be the same fixed smooth supported in (2,2.1), v fixed on output (3,5) and flat on all original Q/Y. Let Z(α)=Σ_m v(m/Y)Θ(m)e(αm), literally the high rough squarefree rank minus distinct semiprime rank on this output (same top cutoff N=X^.35001). Keep U(α)=Σ_{k∈V} w(k/M)Θ(n+k)e(−α(n+k²)), and keep the ENTIRE actual outside set 𝔪, the complement of the established q≤D₁ arcs of radii T/Y. All actual P, Q masks and the original exact mixed gate stay. Write
    I_n = M_w S_n + H_d + Re R_out + o(λ C_n L),
    R_out=∫_𝔪 U(α) Z(α) dα,
where H_d is C442's exact real high primitive-root term (equivalently C444's real high ordinary-root AP discrepancy). Only a bound I_n≥(1+c)λ C_n log(2X+3M) with strict old error slack is enough. No change to the official C399 projection.

For H_d, the primitive ordinary prime character V_d(χ) in C442 has standard explicit formula
    V_d(χ)=−Σ_{ρ_χ=.5+iγ} ∫_0^∞ w((u−n)/M) u^(−.5+iγ)du
            + proper-power and elementary terms.
Here d>D₀=X^.02490, χ is genuinely primitive nonprincipal. The actual ordinary proper powers in length M are X^.02501+o, hence even after the full C442 coefficient envelope X^.13740+o are fee-small. No imprimitive characters are inserted. The smooth transform has bound M X^−.5 (1+|γ|M/X)^−B. #384 and actual zero counts thus give combined low heights |γ|≤X^.36249 charge X^.52490+o, and high tail past X^.47501 rapid (use sufficiently large fixed B since X/M≈X^.47499). Keep the remaining true primitive zeros and their exact actual root coefficients. This established low band is not the new advance.

## New whole outside link: genuine ζ zeros at real quadratic saddles

In R_out ONLY replace Θ(P) by Λ(P). On the entire circle the change is the actual same-offset sum over the ≤X^.02501+o physical proper-power P, weighted by real Θ(Q), hence fee. On the actual q≤D₁ major arcs its magnitude is separately at most X^.02501+o · Y X^o · D₁²T/Y = X^.29991+o. Thus the outside difference is fee-small. This argument does not relax Z; it remains the actual output primes and not independent estimates of the two operands.

Apply the ordinary ζ explicit formula to the fixed real compact function of u=n+t,
    w(t/M) exp(−2π i α(n+t²)).
Its continuous principal term is O_B(M(1+|α|Y)^−B) because t∼M. On 𝔪 one has |α|Y≥T via the q=1 hole, so after pairing with the actual Z this term is rapid to fee; the elementary/trivial zeros terms also cost trivially smaller powers. The actual relevant ζ-zero kernel is
    K(α,γ)=∫ w(t/M)(n+t)^−.5
                   exp(i[γ log(n+t)−2π α(n+t²)]) dt,
with actual ζ zeros (multiplicities retained), not the primitive χ_d zeros of H_d. This explicit formula can be integrated against Z on 𝔪 since the uniform large-height tail is rapid by smooth compact integration by parts.

For fixed dyad |α|∼A with A≥T/Y, the only possible critical point has sign γ=sign α and
    t_* = (−n+√(n²+γ/(πα)))/2,   γ=4πα t_*(n+t_*).
If t_*/M is not within the fixed padded real window [1.9,2.2] (or signs disagree), integration by parts in t/M is rapid in 1+AY+|γ|M/X, since the derivative is bounded below by a constant multiple of this parameter on actual w support. Sum using actual ζ zero counting, so this sector is fee-small over all dyads including all tails. Thus θ-prime ordinary P in the actual OUTSIDE only couples to ζ heights |γ|≍AXM; globally the lower scale is ≍X^.47509, upper scale ≪X^1.52501. Even allowing constants, the lower scale exceeds X^.47501 for large X. This is a real support/frequency mismatch with the retained short primitive-root zero bank, not claimed independence of their values or a universal zero-correlation obstruction.

At real stationary support use the exact leading term
    K_0(α,γ) =
      w(t_*/M)(n+t_*)^−.5 · sqrt(2π / |4πα+γ/(n+t_*)²|)
      · exp(i[γ log(n+t_*)−2πα(n+t_*²)−sgn(α)π/4]).
Take it zero when there is no permitted saddle. The ordinary second derivative is −4πα−γ/(n+t)², has strict sign −sgn α and magnitude ≍A throughout the padded physical interval; the normalized t/M second derivative is ≍AY. All higher normalized derivatives are O_j(AY) in the contributing height dyad. Standard uniform one-dimensional stationary-phase expansion after a nondegenerate smooth change to quadratic phase therefore gives
    K−K_0=O(M X^−.5 (AY)^−3/2)
there, including when t_* lies outside the support of w but within the padded range (w is smooth vanishing near the padded boundaries). One proof of the uniformity is to cut near the sole padded saddle, change to a signed quadratic with uniformly bounded derivatives of its normalized Jacobian, and use the first stationary-phase remainder; the complementary normalized derivative is ≫AY. Relative support and derivatives remain fixed for all physical n in (X,2X]. No external prime law is used in this local phase calculation.

This error is original-fee-small only after the correct REAL whole pairing: for the dyad, number of actual ζ zeros is O(AXM X^o), and the actual Z has ||Z||₂≪ M X^o by Parseval, so its integral on the dyad is ≪M√A X^o, including the actual outside mask. Hence total absolute paired error is
    M X^−.5 (A M²)^−3/2 · (A X M) · M√A · X^o
       = X^.5+o,
summable over O(L) α dyads, strictly below the original λ C_n L fee. No stationary error has been allowed to contaminate an isolated output marginal or thrown away before this pairing estimate.

Consequently the whole literal mixed outside is
    Re R_out = −Re ∫_𝔪 Z(α) Σ_{actual ζ zeros γ} K_0(α,γ) dα
              + o(λ C_n L).                                           (451.1)
This is a genuinely new real quadratic coupling of actual ordinary-prime zeros to actual prime output, with exact α holes and physical saddle. The remaining joint signed task is therefore
    H_d − Re ∫_𝔪 Z Σ K_0  ≥ −M_w S_n+(1+c)λC_n log(2X+3M)
with strict original fee slack. No sign has been proved for this whole mixed value. In particular matching a primitive-root zero with the SAME γ on this outside is ruled out by the true height windows, and a separate norm, averaged start, or virtual bank cannot establish the lower bound. A subsequent test must use the actual Z phase and ζ saddle jointly (or exact physical high-guard equivalent), not rescore this representation. C55/100 (+0); no C399 Π₁ or same-k witness claim. Signed C2.

## Audit

C2 checked actual q|d inversion, own output power fee, genuine moderate bracket and short-free cutoff. C1 checked own ordinary prime-power major error, physical stationary support and exact β/zero-lattice aggregation. The two legal rearrangements are not additive progress; no native whole sign or actual witness established. **55/100 (+0).**
