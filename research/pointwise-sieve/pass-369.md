# B369: Coupled frequency cuts and the two signed returns

**R60 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 360](handoff-360.md). Separate classical comparisons; no cross-credit.

## B1. Use the true local multiplicities and the difference weight together

On the strict complement of [B368 (362)](pass-368.md), keep $\mathcal H_*,K,B,R_*,R,L_h,W_h$ unchanged. Define
\[
 \begin{aligned}
 \beta&=4(b_*+.00002),&
 Y_0&=\sqrt{R_*}X^{-\beta-.00007},&
 D_0&=(\sqrt{R_*}/Z_d)X^{\beta+.00007},\\
 g&=(j,R),& q_h&=(h,R),& \theta_h&=1-|h|/J_s,\\
 m_h&=\min(1,\theta_h^2/q_h+\theta_h/J_s).
 \end{aligned}
\]
Let $D$ be the product of $p\mid g$ at which **all** actual affine maps in $T_h$ have even multiplicities. Thus $D\mid KB$, including possible repeated variable primes; intercepts still matter. Put $\Lambda=gK^2 B^{3/2}/\sqrt D$. We may remove
\[
 \Lambda\ge m_h D_0,\qquad\text{then}\qquad
 |j|\le \frac{Y_0\Lambda}{B m_h}                                  \tag{364}
\]
on what remains, together at $O((G^2/Z_d) X^{-.00007+o(1)})$. These tests are for this four-label expansion alone.

**Difference mass.** For each quadruple freeze $q_h\mid R$ and a dyad $\theta_h\asymp t$. The number of possible shifts of either sign is $O(J_s t/q_h+1)$, so their total triangular weight is $O(m_h)$ at this scale, including the last incomplete progression. This costs only subpowers in choices. Also freeze $g,D$ among divisors of $R$ for each quadruple. [Corollary 3.3](https://arxiv.org/pdf/1405.2293#page=18) applies off $D$: either the twist is nonzero or a map occurs oddly. Consequently
\[
 |L_h(j)|\ll X^{o(1)}\sqrt{D/R}.
\]
On the remaining $K,B$ dyads the relative label count is $\ll X^{o(1)}/(K^2 B)$ by B368, since $K<X^{.05610}$.

**High divisor gain.** For $g\mid j$, $j\ne0$, summing $|W_h(j)|$ costs $X^{o(1)} R/g$. Thus per quadruple at the first test, summed with difference weights, the cost up to subpowers is at most
\[
 m_h\sqrt{R_*}\frac{\sqrt D}{g\sqrt B}
       \le K^2 B\,\sqrt{R_*}/D_0 .
\]
**Low numerator.** At the second test use $|W_h(j)|\ll Z_d$. There are $O(Y_0\Lambda/(B m_h g))$ choices, without an additive one because zero is excluded. This gives at most
\[
 m_h Z_d \sqrt{DB/R_*}\frac{Y_0\Lambda}{B m_h g}
       =K^2 B\,Z_d Y_0/\sqrt{R_*}.
\]
Both bounds are uniform before summing labels; $K^2 B$ cancels their relative count. This proves (364).

For scale, $D_0\le X^{.1121925+o(1)}$ by B368 and $\log_X Y_0\ge 4-4(.0617)-5.5(.64804)+1.5(.007)-.00008-.00007+o(1)=.19933+o(1)$, using $6\lambda+4\tau\ge0$. Thus even with $g=K=B=1$ all $|j|\le X^{.19932}$ are covered eventually. Generic higher frequencies need a new signed estimate.
## B2. Combine the two prices once, with the literal signed returns

Extend $M_{2,\pm},M_2,P_{\pm,2},H_2$ of [B365 (357)](pass-365.md) to index $3$ by changing $\mathcal E_2,\mathscr A_2,K_2$ to $\mathcal E_3,\mathscr A_3,K_3$. Use the exact $C$, not $C_*$. Put
\[
 \begin{aligned}
 M_{\rm extra}&=\delta_X\sum_{e\in\mathcal E_3}L|c_e|\,
       \mathcal L_I^0[1_{\mathscr A_3}(\nu-1)],\\
 P_{\pm,\rm left}&=P_\pm-P_{\pm,2}-P_{\pm,3},\\
 Z_{\rm ret}&= Z_0-F_2-F_3+H_2+H_3+P_{+,\rm left}-P_{-,\rm left}.
 \end{aligned}
\]
On exactly [B360 (347)](pass-360.md)'s small-kernel predicates,
\[
 Z_{\rm lead}\le Z_{\rm ret}
   -1.46M_2-.26M_3-1.77M_{\rm extra}+o(1).                       \tag{365}
\]

Indeed [B361](pass-361.md) and [B366](pass-366.md) subtract disjoint full-label incidences of $R_3$, not all coefficients at those moduli. Leave the longer complement and $D_w$ untouched. [B362](pass-362.md) and [B366](pass-366.md) restore the signed sums **before** partitioning each into its matched rows and $H_j$. [B364](pass-364.md) and [B368](pass-368.md) now apply on different label arities, even if the physical sites coincide. Extra present primes change only the packet term; no leading mark is counted twice.

This is not free negative mass. Both $H_j$ keep every off-list row with its actual sign; $P_{\pm,\rm left}$ retain in particular the $g\ne1$ cases. No lower bound on any $M$ or price for $Z_{\rm ret}$ follows. The $.000002495921$ debit is still applied just once outside (365).

**Mutual checks.** B2 checked B1’s shift masses, actual multiplicities, two cut inequalities and power floors. B1 checked B2’s restored complementary rows, label disjointness, extra-prime count and debit once. Internal checks only. Signed: sun_r60_b1 and sun_r60_b2.
