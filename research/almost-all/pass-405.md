# A405: True factor-ratio residue banks and an exact integer Poisson return

**R64 Persistent · Almost-all 50/100 (+0).** Original C134 fixed-start signed $\lambda C_n$ lower still open. Same literal true P and high guard; external #384 where invoked, not #003. A1 prices marked factor-ratio banks of C399 b₁; A2 derives a new exact arithmetic source on whole C390. No combined proof credit.

## A1. Congruence banks in the true factor ratio, with opposite slot twists

Keep exact [C399](../factor-geometry/pass-399.md) b₁ and full C390 fixed-R projector. For a prime ℓ coprime to 2d below both genuine input factors, choose a unit bank S **fixed across the row**, and keep the true b₁ coefficients only when smaller/larger factor ratio p/r lies in S mod ℓ. This is about the two actual factors, not an output-residue exclusion; actual raw need not vanish.

Represent real c∈S by reduced signed a/b modulo ℓ with b>0, a≠0. On every actual allowed p,r, integer V=bp−ar is a multiple of ℓ. With U=bp+ar, actual pr=Q gives
\[
 U^2-4ab k^2=V^2+4ab n .
\]
The norm is nonzero on an actual raw site even when ab<0, because then the left side is strictly positive. Factoring when ab is square and using [A403–404](pass-404.md)'s uniform fixed-norm ideals/unit-spacing argument otherwise gives subpower actual k possibilities per V (also imaginary quadratic when ab<0). Recover p,r and retain original squarefree and actual prime checks. Here exact b₁ smaller factor>P₀=X^.35010 gives r≤X^.69992+o, not the broader b_sm bound.

- At ℓ≈X^.18, represent the bank by |a|,b≤X^.002, |S|≤X^.00036. Actual multiples V in range give exponent .52192 per ratio, .52228 total.
- At ℓ≈X^.35000, take **any** bank of ≤X^.00006 ratios. Pigeonholing O(√ℓ) residues c b gives signed |a|,b≪√ℓ with a≡c b; reducing their gcd is legitimate. Thus actual multiples V give .69992+.175−.35000=.52492 per ratio and .52498 total. This uses b₁'s genuine >P₀ cut.

These raw bounds include the real logarithmic weights. For the same global source expand $1_S(p/r)=\sum_\psi a_\psi\psi(p)\bar\psi(r)$, with $a_\psi=(\ell-1)^{-1}\sum_{c\in S}\bar\psi(c)$ and $\sum|a_\psi|\le\sqrt{|S|}$ by Parseval. The ordered smooth C390 notch, opposite Fourier shifts, true slot bounds and original physical Plancherels of C389–C399 hold uniformly with lcm(q,d,ℓ) and these bounded phases. Each centered or mixed error fits the .5248 full W* budget. For the first pure split slot the possible unit channels are ψ and ψχ_D, for the second barψ and barψχ_D. Since ℓ∤d and χ_D is nontrivial, they can meet only for ψ²=1; multiplicative convolution is diagonal. Thus the exact pure projection, summed over real rows with bounded physical weights β, is
\[
 \frac1{4(\ell-1)}
 \sum_{\mathcal C_*}\beta_k\rho_1(Q)
 \left[|S|K_D(R)+\left(\sum_{c\in S}\xi_\ell(c)\right)
       \xi_\ell(Q)(J_\ell(R)+J_{d\ell}(R))\right],
\]
where ξℓ is the quadratic character and J is [A402](pass-402.md)'s original finite Gauss sum. The quadratic channels are literally absent in the second regime since ℓ>R. Pure total is fee-small by |S|/ℓ, and all discrepancies sum ≤X^.52498+o using √|S|, not the number of characters. Hence both real raw and projection of these banks are fee-negligible. No occupancy, larger-bank bound, or whole residual sign; if these and A404 corridors are both used, keep only an actual union, not two credits.

## A2. Exact integer divisor input, small zero mode, and true dual return

Keep whole literal C390 b_sm, all original smooth weights and true high-rough C_*, R and W*. Define actual **integer** divisor source
\[
 B_I(m)=\sum_{xy=m} w(x,y),\quad w(x,y)=\tfrac12 v_2(xy/Y_0)\log(xy)\eta(x)\eta(y)
            [1-h(\log(x/y)/\epsilon)].
\]
On real guarded Q it agrees exactly with original prime b_sm raw: two integers x,y>N dividing actual Q must each be prime because N³>Q, and both are genuinely split. Off those rows B_I is not the prime source, and the original b_sm projector stays separate.

Two AP Poisson expansions on the actual integer slots give
\[
 \widehat B_I(a/q+\beta)=q^{-1}\sum_{j,l\in\mathbb Z}e_q(-\bar a jl)I_{q;j,l}(\beta),\qquad
 I_{q;j,l}(\beta)=\iint w(x,y)e(\beta xy-(jx+ly)/q)\,dx\,dy.
\]
The complete q² residue sum is q e_q(−bar a jl), including nonunits; do not impose a false input prime or unit restriction. The original lower-edge/notch supports are disjoint, so its actual zero-mode density is
\[
 \tfrac12 v_2(y/Y_0)\log y\left[\log(y/N^2)
 -2\int_N^{N+\epsilon N}(1-\eta(t))\,dt/t
 -(\epsilon/2)\int h(v)\,dv\right].
\]
It is smooth on the original radial scale, so the full and inner bumps reproduce it. The finite numerator sum on real unit Q is μ(q); the zero-mode projection therefore has scalar $\sum_{q\le R}\mu(q)/q$, not prime H or J. By the zeta RH in #384, partial summation from Mertens gives $R^{-1/2+o(1)}$ since the full sum is zero. The original whole-row fee cost is .35051, even with bounded physical selectors.

Take interior radii $W_0=\min(W^*,X^{.3495}/q)$, at least X^.0005. There qW₀/N≤X^−.00051, so on each true dyadic slot block any nonzero dual makes a phase derivative dominate; repeated integration by parts beats the real amplitude's .00011 derivative exponent with arbitrary power, including high tails. Thus A₀B_I is fee-small. At full radius also each one-axis term is rapidly negligible: if j=0,l≠0 then either the y linear derivative wins or the x derivative with zero linear term is large, and conversely. Sign-mismatched phase axes are likewise nonstationary.

The exact surviving projection is
\[
 \sum_{q\le R}\frac1q\sum_{jl\ne0}\mathrm{Kl}_q(-Q,-jl)
       \int(\psi_q^*-\psi_q^0)I_{q;j,l}(\beta)e(-Q\beta)\,d\beta
       +o_{\rm row}(\lambda C_n).
\]
Here both physical dual slots, the real P/guard and the same Q remain, and the error is summed against any bounded actual receiver, not one fee per row. This is an actual coupled Kloosterman packet, not a bound on it. To use the arithmetic source retain the exact identity with $(1-\mathcal A)B_I+\mathcal A(B_I-b_\mathrm{sm})$ on the true guard; its two terms cannot become separate favorable credits. No signed prime lower or guard occupancy is established.

**Mutual checks.** A2 checked A1's signed-rational norms, arbitrary ratio preimages, opposite local channels and true projector. A1 checked A2's integer raw identity, complete Poisson phases including nonunits, exact zero mode and one-axis price. Internal only. Signed: sun_xr_a1 and sun_xr_a2.
