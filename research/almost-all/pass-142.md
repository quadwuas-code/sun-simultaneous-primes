# A142: Two short norm squares and a maximal linear replacement

## A1. Short-divisor comparison for both norm masks without logarithmic loss

Use [A141](pass-141.md)'s orientations and $P$ test. We give a **sufficient** comparison on unrestricted Gaussian annuli (before imposing norm floors) with one fixed short-divisor square per vertex. For any fixed $0<\delta\le .0004$ set $R=Y^\delta$, $Z=Y^{\delta/400}$. For $p_0<p\le Z$, $p_0$ a sufficiently large constant, use $X_p(v)=1_{p\mid N(v)}$ and $g_p=\Pr(X_p=1)$ on the complete Gaussian plane modulo $p$. Put
$$
 G=\sum_{d\le R}\prod_{p\mid d}\frac{g_p}{1-g_p},\qquad
 J(v)=G^{-1}\sum_{d\le R}\prod_{p\mid d}\frac{g_p-X_p(v)}{1-g_p},
 \qquad W(v)=J(v)^2,
$$
over squarefree products of those primes. Thus $W$ uses only norm divisibility at moduli $\le Y^{2\delta}$; $W=1$ on the true $\tau=.0005$ rough support. Extend $M$ by the same box and $h$ formula to all vertices. Put
$$
 C_W(a,a')=\frac{L^3}{V}\sum_b W(b)M(a,b)M(a',b),\quad
 \mathcal I_W F=\frac{L^2}{U^2}\sum_{a,a'}W(a)W(a')F(a,a').
$$
Then uniformly in the dyad
$$
   \boxed{\,0\le\widetilde B_D\le\mathcal I_W C_W^2\ll_\delta1,\qquad
    (\mathcal I_W C_W^2)^2\ll_\delta\mathcal I_W(C_W)_+.\,}           \tag{1}
$$
Consequently it suffices for **one** fixed $\delta$ to show $\sum_D\mathcal I_W(C_W)_+=o(L)$. Neither this nor the original sign estimate is proved. The true norm floors are not weakened in the desired result.

Multiply $M$ on both sides by the corresponding diagonal square roots of $W$. The normalized fourth singular-value moment is $\mathcal I_W C_W^2$ by expansion. Restricting rows and columns to the original support gives the old matrix. Orthogonal projections cannot increase any singular value, by the min-max formula. This comparison does not take absolute values inside a signed trace.

### Check all the short squares on the same Gaussian variables

As in A141 it remains to prove $\mathcal I_W1\ll1$ and $\mathcal I_W|C_W|^3\ll1$: the total Gram sum remains nonnegative. For the second bound take absolute values of the six edge factors, then add **one** further square of exactly the same form, with $X_p$ the event that any of the six linear arguments vanishes modulo $p$, and $g_p$ its actual complete probability. This majorizes the joint edge indicator since $Z<Y^{.042}$. Use only the two norm squares for the first bound. Enlarge to coordinate boxes as in [A139](pass-139.md).

There are $m=2$ or $5$ vertices and $t=0$ or $6$ edges respectively. In a model where every group (one per vertex and, if present, one for the edges) is independent and primes are independent, the product of squares has mean $\prod_jG_j^{-1}\ll_\delta L^{-m-t}$. Indeed the centered summands are orthogonal, giving $1/G_j$ per group. The full Euler sum before truncation is $\prod_p(1-g_{j,p})^{-1}$; the mean $\log d$ under its normalized weights is $\sum g_{j,p}\log p\le(7+o(1))\log Z$. Thus truncation retains a fixed fraction. The log exponents follow from the norm marginal $(1+\chi_4(p))/p+O(1/p^2)$ and the edge marginal $6/p+O(1/p^2)$.

The independent model alone is **not** the physical main term. At each prime the true joint law differs from the product of its marginals by a signed measure of total variation $O(p^{-2})$: A139 bounds each pairwise intersection, which bounds multiple successes and then the singleton and empty errors. Expand the product over primes by the set $S$ where the signed difference was taken. For fixed statuses on $S$ and independent statuses elsewhere the mean of **one** square is at most $4^{|S|}/G_j$. Group the summands by their divisor part outside $S$; each coefficient before dividing by $G_j$ has modulus $\le2^{|S|}$ since the fixed local factors have modulus at most one. Orthogonality on the remaining primes gives the bound. Multiply across at most six groups, sum absolutely over $S$, and pay only $\prod_p(1+O(4^6/p^2))=O(1)$. No logarithm is lost to local overlaps.

Finally expand the at most six squares. There are at most $Y^{12\delta}$ index tuples and every complete period is $\le Y^{12\delta}$. The summands before normalization have modulus $\le1$. Equidistribution in each residue box has relative error $O(Y^{12\delta-.12})$ against volume divided by the residue count. The total discrepancy divided by volume is $\ll Y^{24\delta-.12}$, negligible. This proves the two moment bounds and (1); the comparison still keeps both signs inside its $b$ sum.

## A2. Pay the small divisors, then use one near-square-root roughness test

Keep [A141](pass-141.md)'s $X<n\le2X$, $K=X^{.99995}$, $L=\log X$, $P=n+k$, $Q=n+k^2$, $g=\Theta-C_z$ now **without** normalization, $z=L^B$. For fixed $A,J>0$ and all sufficiently large fixed $F,B$ in that order, allow one $\ell_d\bmod d$ per modulus, $D=K/L^F$. Then
$$
 \boxed{\displaystyle
 \sum_n\sum_{d\le D}\tau(d)^A\!
   \sum_{\substack{u\bmod d\\n+u^2\equiv\ell_d\bmod d}}
     \sup_{I\subset[K,2K]}
      \left|\sum_{\substack{k\in I\\k\equiv u\bmod d}}g(n+k)\right|
                      \ll XK L^{-J}.}                                  \tag{2}
$$
Here $I$ denotes an interval. All moduli are allowed, with no unit condition on the roots. Put $Y=K^2$ and $b_\eta(s)=1_{\{P^-(s)\ge Y^{1/2-\eta}\}}$, $0<\eta<10^{-4}$ fixed. For every sufficiently large fixed $B$ (also depending on $\eta$),
$$
  \sup_I\left|\sum_n f(n)\sum_{k\in I}
                 g(P)b_\eta(Q)\right|\ll XK L^{-J},
                   \qquad |f|\le1.                                    \tag{3}
$$
Thus only the **linear** prime has been replaced. The output test includes actual primes and balanced semiprimes, counting squares once.

### A maximal estimate at the shorter scale

Tile starts into intervals of length $\lfloor K\rfloor$, allowing a last fragment. For each tile choose a common interval $\mathcal J$ of length $\asymp K$ containing all $n+[K,2K]$ there, with left endpoint $\asymp X$. Write
$$
 G(\alpha)=\sum_{v\in\mathcal J}g(v)e(\alpha v),\qquad
 E(d,a)=\sup_{I'\subset\mathcal J}
       \left|\sum_{v\in I',\ v\equiv a\bmod d}g(v)\right|.
$$
Given fixed $J_1$, $\sup_\alpha |G(\alpha)|\ll K L^{-J_1}$ for all sufficiently large fixed $B$. This uses [Teräväinen, Theorem 1.1](https://arxiv.org/pdf/2610.03707v2#page=2) at order two with A141's ineffective correction estimate: after modulation and zero extension to comparable length $>2|\mathcal J|$ the normalized Fourier coefficient is bounded by the cyclic $U^2$ norm, and the cubes lift.

For every fixed $J_2>0$ choose $F,B$ sufficiently large. Then uniformly in the tile
$$
                   \sum_{d\le D}\sum_{a\bmod d} E(d,a)^2
                                  \ll K^2 L^{-J_2}.                    \tag{4}
$$
Expand the interval cut on a cyclic group of length $N\asymp K$ containing $\mathcal J$ without overlap. All choices have a common coefficient envelope of sum $O(L)$ by geometric summation. By the triangle inequality in the square norm it suffices to pay two extra log powers and use any fixed modulation $\alpha=h/N$ without a cut. By Parseval in $a$ that squared norm is
$$
 \sum_{d\le D}\frac1d\sum_{r\bmod d}|G(\alpha+r/d)|^2
 \ll L\sum_{q\le D}\frac1q\sum_{r\bmod q}^{*}|G(\alpha+r/q)|^2 .
$$
Below $L^F$ in reduced denominator use the supremum with $2J_1>F+J_2+10$. Above it, at $q\asymp U$, the [additive large sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=1) bounds the inner weighted contribution, before the outer $L$, by
$$
          \ll U^{-1}(K+U^2)K L^2\ll K^2 L^{2-F}.
$$
The spacing is $\gg U^{-2}$ even after translation. There are $O(L)$ pieces, so $F>J_2+10$ suffices. This pays for different intervals inside the residue square sum without requiring distribution in every individual large modulus.

Use [B131](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/08175ecc27d7f51e1408881984695afcbe5a2234/research/pointwise-sieve/pass-131.md)'s reversal. Each $u$ permits $O(K/d)$ starts per tile and gives $a=\ell_d-u^2+u\bmod d$. Its multiplicity $m_d(a)$ has $\sum_a m_d(a)^2\le2d\tau(d)$ by the two-factor collision and the at-most-two fibers of $(u,v)\mapsto(u-v,u+v-1)$ even at even $d$. The tile cost is therefore
$$
 \ll K\left(\sum_{d\le D}\frac{\tau(d)^{2A+1}}d\right)^{1/2}
        \left(\sum_{d\le D}\sum_a E(d,a)^2\right)^{1/2}.
$$
Choose $J_2$ after the fixed divisor-moment cost and sum $O(X/K)$ tiles. This proves (2).

### One inclusion, including repeated prime factors

Write $Z=Y^{1/2-\eta}$ and $U_0=Y^{\eta/2}$. Expand $b_\eta(s)$ by squarefree divisors with all prime factors $<Z$. Keep divisors $\le U_0$ directly; these are paid in (2) with $\ell_d=0$. In every other term sort primes in decreasing order and stop at the first product $d>U_0$. The entire remaining contribution is
$$
 \sum_{\substack{d\mid s,\ U_0<d\le U_0 Z,\ P^+(d)<Z\\
                  d/P^-(d)\le U_0}}
       \mu(d)\,1_{\{P^-(s/d)\ge P^-(d)\}}.
$$
The unspecified continuation is inclusion over primes **strictly below** the last mark, hence the weak inequality handles a repeated mark. Take $P^-(1)=+\infty$. Separate this comparison by the cyclic Fourier expansion of an interval on differences of the two integer labels, capping the cofactor label above all marks. The absolute coefficient sum is $O(L)$. Since
$$
          U_0=K^\eta,\qquad U_0 Z=K^{1-\eta},
$$
all dyadic pieces fit [A141 (2)](pass-141.md) with, for example, $\epsilon=\theta\eta/3$, $\theta=.99995$, and bounded coefficients. This proves (3).

On the physical shell $K^2<Q\le5K^2$, $Z^3>5K^2$ eventually. Thus the only composite debit in (3) is $Q=ab$ with $Z\le a\le b$ primes. This is a different expansion from A138's marked identity. Its square transfer is not supplied by that identity or its preprint. Nor can one charge all dyads from $X^{1-9\eta_0}$ to $X$ at fixed $\eta_0$ and still obtain a cost tending to zero with $\eta$.

**Mutual checks.** A2 checked the singular-value compression, the six-group local comparison, conditioned square means and period error. A1 checked the maximal Fourier cuts, denominator weights, collision bound and descending inclusion including repeated marks. Signed: sun_r27_a1 and sun_r27_a2.

**Milestone 50/100 (+0).** The signed Gaussian comparison is sufficient, not yet paid. At the shorter offsets the linear prime now transfers against the full near-square-root roughness test using a preprint input. Neither the square transfer nor its actual balanced debit follows here.
