# A163: Thinned long-grid synthesis and a prime-supported variance obstruction

## A1. Control the frozen operator to a denominator exponent of .315

Use [A160](pass-160.md)'s fixed ordinary conductor $c$, including $c=1$ for the principal wave. Take $q=cr$ in one clipped dyad $q\asymp Q$ of $Y^{.26}<q\le Y^{1/3}$, with $r$ squarefree and coprime to $c$. Let $g_q$ denote the inverse normalized numerator vector with arbitrary scalar $a_q$ as in [A162](pass-162.md), and $M$ the matrix of
$$
 \sum_q 1_{(N(ab),q)=1}g_q(P(ab))
$$
on one pair of [A149](pass-149.md)'s fine squares, sides $S\le T$, $ST=Y^{.475}$, $S\gg Y^{.1075}$. For $Q\le Y^{.315}$ we get, with **neither #003 nor #384**,
$$
 \boxed{\displaystyle \|M\|_{\rm op}/(ST)
       \ll Y^{-.00125+o(1)}\left(\sum_q |a_q|^2\right)^{1/2}.}       \tag{1}
$$
We keep track of the limitation of the estimate on the rest of the band. Here we work on frozen tiles, not yet with the moving amplitudes of the actual test.

### Charge only the additive mass on the crowded lines

Group as in A162 by $d_1,d_2$ fixed, so $u=c/d_1$ is fixed, $H=q/(d_1d_2)=u r'\asymp C=Q/(d_1d_2)$, and the inactive mask is a common compression. For $x$ of square norm one on the short square put
$$
 F_q(b)=S^{-1}\sum_a x_a J_q(ab),\qquad
 W_q=|a_q|d_2^{-1/2}.
$$
By A162 (1) and A160's two short-side moments, on the full $b$-plane with probability norm,
$$
 \|F_q\|_2\ll Y^{o(1)}W_q B,\qquad
 B=\min\left\{\sqrt u\,(Q^{-1}+S^{-1}),
          u^{1/4}(Q^{-1/2}Y^{.00625}+S^{-1})\right\}.                \tag{1a}
$$
Indeed the first price multiplies the largest coefficient by $1+H/S$. For the second use the geometric mean of both coefficient bounds times $Y^{.00625}+\sqrt H/S$ as in [A152](pass-152.md), using $d_1d_2\ge1$. We passed from unit probability to full-plane probability only for a function extended by zero. By A162 (1a), each additive coefficient $v_q(h)$ of $F_q$ at $h/H$ satisfies
$$
 |v_q(h)|\ll Y^{o(1)}W_q/C,\qquad (h_1,h_2,H)=1
$$
on the support: a unit $a$ only permutes the frequencies and $\sum_a |x_a|/S\ll1$, while all other $a$ give zero.

For $N_0=H/u$ let $\ell_h$ be the shortest nonzero length of the lattice of $v\in\mathbb Z^2$ satisfying $v=\lambda h\bmod N_0$ for some integer $\lambda$. Its determinant is $N_0$, and $\ell_h^2\ll N_0$ by pigeonholing. For $R\ge1$,
$$
 \sum_{\ell_h\le R}|v_q(h)|^2
       \ll Y^{o(1)}W_q^2\min\{B^2,R^2u/C\}.                          \tag{1b}
$$
Indeed the primitive $h$ giving any nonzero such $v$ of length at most $R$ satisfy $(\lambda,N_0)=(v_1,v_2,N_0)=d$. There are at most $N_0/d$ choices for $\lambda$ modulo $N_0$, then at most $d^2$ choices for $h$ modulo $N_0$ and $u^2$ lifts. Sum over $O((R/d)^2)$ possible $v$ and $d\mid N_0$, giving $\ll Y^{o(1)}u C R^2$ frequencies. Use the individual coefficient bound or Parseval. This also treats $N_0=1$.

As in [A151](pass-151.md), the number of neighboring frequencies within $O(1/T)$ of $h/H$ is
$$
 \ll 1+\frac{C^3}{uT^2}+\frac{C^2}{uT\ell_h}.
$$
Indeed after lifting, $v=(H'h-Hh')/u$ lies in that lattice and has length $O(C^2/(uT))$. It fixes $H'/u$ modulo $N_0$ and hence leaves $O(1)$ choices for $H'$ in the dyad, each fixing $h'$ modulo $H'$ and also $q'$ since $d_1,d_2$ are fixed. Count along the shortest vector and across its parallel lines, spaced by $N_0/\ell_h$. This proof does **not** require $C\le T$.

Apply [A146](pass-146.md)'s squared-sinc majorant and charge each coefficient its own neighbor count by $2|xy|\le |x|^2+|y|^2$. The last term uses (1b) on dyads $\ell_h\asymp R$ with $\min(B^2/R,Ru/C)\le B\sqrt{u/C}$. Enlarging $C$ to $Q$ gives
$$
 T^{-2}\sum_{b\ \mathrm{in\ square}}\left|\sum_q F_q(b)\right|^2
 \ll Y^{o(1)}\left(B^2+
       \frac{Q^3 B^2}{uT^2}+\frac{Q^{3/2} B}{\sqrt u\,T}\right)
                 \sum_q W_q^2.                                      \tag{1c}
$$

### Check the exponents

On the entire Council 160 range use the second price in (1a) on the constant term:
$$
 B\ll Q^{-1/4}Y^{.00625}+Q^{1/4}/S\ll Y^{-.024+o(1)}.
$$
On both remaining terms use the first price, giving the square and first power of
$$
 \sqrt Q/T+Q^{3/2}/(ST)\ll Y^{-.0708}+Q^{3/2}Y^{-.475}.
$$
For $Q\le Y^{.315}$ this is $\ll Y^{-.0025}$. Take square roots. Sum over $d_2$ by Cauchy using $\sum_{d_2\le 2Q}1/d_2\ll\log Y$ and the divisor bound on the occurrences of each $q$; sum trivially over $d_1\mid c$. This proves (1). For a list of $Y^{.0008}$ ordinary characters the Cauchy loss in operator norm is at most $Y^{.0004}$ against the joint scalar norm. At $Q=Y^{1/3}$ the second term of the last display is still $Y^{.025}$; (1c) alone does not settle that endpoint.

## A2. The progression variance is insufficient even on the actual prime support

Assume the same #384 input as in [A161](pass-161.md). There are two weights $\Lambda_\pm=\Lambda(1\pm u/2)$ with $|u|\le1$, changing only **primes**, which both satisfy [A160 (3)](pass-160.md) for every lower length $1\le h_0\le B$ in place of $h_B$, yet for the unchanged $A(a)$ and at least one choice of sign,
$$
   \mathbb E_{n\in\mathcal N}|D_\pm(n)|^2\gg L^{-3}. \tag{2}
$$
Here $D_\pm,M_\pm$ mean exactly [A161 (2)](pass-161.md)'s formulas with only the cofactor average changed. Use $m=c=1$, the full offset interval, $x=\lfloor 1.2X\rfloor$, $N=\lceil X^{.625+\epsilon}\rceil$, $0<\epsilon<.01$, $\mathcal N=(x,x+N]$. The weights may depend on $X$. They are **not** von Mangoldt itself and do not inherit its Euler product.

### Nonoverlapping cofactor strips

For every prime $a\in[K,2K]$ keep integers $j$ with $x+4Kh<aj\le x+N-4Kh$, in consecutive full blocks of length $Z=\lceil X^{.040}\rceil$ discarding the last fragment. All strips are disjoint in $j$: changing $a$ by one moves $aj$ by $\asymp X^{.68}\gg N+Kh$. Even a composite $a'$ cannot reuse such a $j$ in $M_\pm(n)$ on these starts.

The total $\Lambda$ mass on primes $j$ in these blocks is $\gg N/L$. Indeed the untwisted product calculation of A161 with $w_a=1_{a\text{ prime}}$ on the whole interval gives $N\sum_{a\text{ prime}}1/a+O(X^{1/2+o(1)})$ (as in A162, $X/N\gg K$). Use PNT, lose $O(K(Z+h)L)$ at edges and $O(X^{.34}L^2)$ for higher powers across the disjoint strips.

### A projection in physical cells

Split the physical axis into integer cells of length $W=\lceil K X^{.027}\rceil$, with independent uniform signs $\xi_i$ on cells meeting $\mathcal N$. Write $i(y)$ for the cell of $y$. In each block use coordinates indexed by cells $i(aj)$ of its primes $j$. Form a matrix with one row per reduced class modulo each $\ell\le\exp(L^{.25})$, each entry the sum of $\Lambda(j)$ for those primes in that cell and class. Let $P$ be the Euclidean orthogonal projection onto the kernel, using the restricted sign vector $\xi$. Put
$$
 u_j=(P\xi)_{i(aj)}/(20\sqrt L)
$$
on these primes and zero elsewhere. Every block annihilates each progression sum of $\Lambda u$. Except with probability $O(X^{-100})$, $|u|\le1$: every row of $P$ has squared norm at most one, so apply $\cosh v\le e^{v^2/2}$ and the exponential moment bound over polynomially many rows.

As $\mathbb E[\xi_i(P\xi)_i]=P_{ii}$, the expected loss in $\sum_{a,j}\Lambda(j)\xi_{i(aj)}(P\xi)_{i(aj)}$ from full prime mass is at most
$$
 O((N/Z+K)(1+W/K)L\exp(2L^{.25}))=o(N/L),
$$
by the block count, maximum mass per cell per block, and $\operatorname{tr}(1-P)$ bounded by the row count. Excluding any event of probability $O(X^{-100})$ still leaves a choice with correlation $\gg N/L$ since the deterministic total is $O(X^3)$.

Now $A(a)=-1$ for these primes. Each $j$ contributes to $M_+-M_-$ on exactly $a(j-h)\le n<aj$, with weight $-\Lambda(j)u_j/(ah)$. Pair against $\xi_{i(n)}$. Replacing this sign by $\xi_{i(aj)}$ costs $O(K(N/W+1)hL)$ before normalization by counting $j$ within $2Kh$ in product of cell boundaries. Thus absolute correlation is $\gg NL^{-3/2}$. Cauchy and A161's unconditional freezing proof, valid for either bounded perturbation, give (2).

Finally in any dyad affected by a perturbation, $B\asymp X^{.68}$. For lengths $D\le h'<2D$, at most $O((N/Z+K)(Z+D))$ starting integers meet the blocks, and only two clipped blocks can contribute. The maximal normalized perturbation is $\ll L\exp(L^{.25})\min(1,Z/D)$. Its squared sum is therefore $\ll (NZ/D)\exp(O(L^{.25}))$, within the budget since $NZ\ll B$. Sum dyadically from $D>h_0/2$ and apply A160 (3) (whose raw proof works for every $h_0$). This is a limitation of the variance input, not a counterexample for genuine primes.

**Mutual checks.** A2 checked the inactive factors, two short moments, thinned lattice, counting in both projections and operator budget. A1 checked cofactor disjointness, prime mass, block annihilation, sign projection loss, cell edges and all-length variance. Signed: sun_r31_a1 and sun_r31_a2.

**Milestone 50/100 (+0).** The .315 frozen estimate is not yet a moving-wave estimate. The prime-supported comparison is not a failure of the original short-average target. No pointwise proof.
