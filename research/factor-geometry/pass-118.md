# C118: A smaller obstruction space and vanishing sparse bills on almost every start

**55/100 (+0).** For neighborhoods of squares the geometric test now needs fewer than $X^{1/2}$ modes in total, but their actual prime energy remains unpaid. Separately, on the longer offset window the actual fourth-moment bill vanishes off an exceptional set smaller than any fixed inverse-log share. That claim uses the preprint input of C117 and does not exclude even one missing start.

## C1. A triangle count cuts the rank of the original greedy test below the square-root scale

Use exactly [C110 (83)](pass-110.md)'s positive smooth operator $T_0$ and either the original $P_V$ or [C111](pass-111.md)'s $P^\sharp$. We obtain
$$
 \boxed{\displaystyle
    \operatorname{tr}(T_0^3)\ll X^{1.910+o(1)},\qquad
    \operatorname{rank}P\ll X^{.4775+o(1)}.}                              \tag{99}
$$
The latter was $.525$ and is a **total**, not per-packet, exponent. Indeed the union of the packet bases is orthonormal and each selected vector $v$ has $\|T_0 v\|>X^{.4775}$, using the original greedy ordering or the canonical eigenvectors. Positivity and Jensen give $\langle T_0^3v,v\rangle\ge\|T_0v\|^3$. The estimate uses $1.910-3(.4775)=.4775$ and requires no change of clipping or geometry.

### Count closed paths on the physical side

Write $H=\lfloor\sqrt X\rfloor$, $h=\lfloor\lfloor X^{.24}\rfloor/4\rfloor$ and $d_k=k(k-1)$. By [C101](pass-101.md) and [C110 (83c)](pass-110.md) the matrix in exponential coordinates is real symmetric, entrywise nonnegative and positive semidefinite, with an edge from $n_i$ to $n_{i+1}=n_i+d_{k_i}-d_{l_i}$ weighted by
$$
     \ll (1+|n_i-s_i^2-l_i^2|/h)^{-2}.
$$
Here $s_i$ is an original root and $k_i,l_i\asymp H$ are in the same original offset block. We bound the sum over three such edges, cyclic indices. This is the trace by the Hilbert-Schmidt bound in (83c), or finite coordinate truncation and passage to the limit. Paths with some $k_i=l_i$ cost at most $3\max_n(T_0)_{nn}\operatorname{tr}(T_0^2)\ll h X^{1.480+o(1)}$ by the diagonal estimate there and summing its local kernel bound over $O(h)$ packets.

For each edge write $n_i-s_i^2-l_i^2\in[z_i h,(z_i+1)h)$ and fix the three integer $z_i$. We will bound counts uniformly, paying $\prod_i(1+|z_i|)^{-2}$ at the end. The closure and proximity conditions are
$$
 \sum_i(d_{k_i}-d_{l_i})=0,\qquad
 s_{i+1}^2-s_i^2=k_i^2-l_{i+1}^2+(z_i-z_{i+1})h+O(h).
$$
The linear terms are absorbed since $|k_i-l_i|\le h$. Given all offsets and roots there are $O(h)$ choices for $n_1$, after which the path is fixed.

Discard also any **crossed equality** $k_i=l_{i+1}$. There are $O(Hh^2)$ choices for these two within-block pairs, and the last pair is determined up to $X^{o(1)}$ choices by its prescribed nonzero difference $d_k-d_l=(k-l)(k+l-1)$. There are $O(H)$ root triples per choice, by choosing the first root and using square spacing twice. Including $n_1$ this costs $X^{1.720+o(1)}$.

### Two tables, at resolution $h$

Bin each coordinate on the real line into successive intervals of length $h$. Let $N$ count root triples by the bins of $(s_2^2-s_1^2,s_3^2-s_2^2)$. Then
$$
     \sum N^2\ll (H^3+H^2h^2)X^{o(1)}\ll X^{1.500+o(1)}.
$$
Indeed two triples in the same bins have all $s_i^2-(s'_i)^2$ within $2h$ of the first such difference. If this first one vanishes then all three vanish by spacing. Otherwise the other two differences are nonzero, with $O(h)$ possible values each and $X^{o(1)}$ representations each.

Dyadically group the offsets by $|k_2^2-l_3^2|\asymp\theta X$, $1/H\ll\theta\ll1$. Let $M_\theta$ count the remaining closed offset sextuples by bins of $(k_1^2-l_2^2,k_2^2-l_3^2)$. We claim
$$
 \sum M_\theta\ll \theta H^2h^2 X^{o(1)},\qquad
 \max M_\theta\ll h\sqrt{h/\theta}\,X^{o(1)}.                           \tag{99a}
$$
For the sum choose $k_2,l_3$ in $O(\theta H^2)$ ways and $l_2,k_3$ in $O(h^2)$ ways. The remaining within-block pair has prescribed nonzero difference. For the maximum there are $O(h X^{o(1)})$ choices of $(k_1,l_2)$ by the nonzero difference of squares in the first bin. Given $(k_2,l_3)$, the crossed pair $(k_3,l_1)$ is determined up to $X^{o(1)}$ by its prescribed nonzero $d_{k_3}-d_{l_1}$. It remains to count $(k_2,l_3)$, where $k_2$ lies within $h$ of the fixed $l_2$.

### All dense short clusters have one rational slope

For the second bin with center $b$ the points $(x,y)=(k_2,l_3)$ obey
$$
     |y-f(x)|\ll h/H,\qquad f(x)=\sqrt{x^2-b},\qquad
                       |f''(x)|\asymp\theta/H .
$$
The derivative bounds hold across the whole $O(h)$ interval if any solution exists, since $y\asymp H$ and $|b|\asymp\theta X$. There is at most one $y$ per integer $x$. Divide the interval into pieces of length $\sqrt h$. Pieces containing at most one point cost $O(\sqrt h)$ in all. Every secant in any denser piece has reduced slope $r/q$ with $q\le\sqrt h$; all these slopes over **all** pieces differ by $O(h/H)$ by the derivative bound and the error in $y$. Since $h/H=o(1/h)$, they coincide by rational spacing.

If there are any such secants, $f'(x)-r/q=O(h/H)$ throughout. Thus $y-rx/q$ lies in an interval of length $O(h^2/H)$, giving $O(1+qh^2/H)$ parallel lines. On one line of intercept $c$ the set $|f(x)-rx/q-c|\ll h/H$ is a union of at most two intervals of total length $O(\sqrt{h/\theta})$: the second derivative has fixed sign and magnitude $\gg\theta/H$, so the midpoint second difference bounds the length of each component. Integer abscissas on this line are spaced at least $q$ apart. The resulting count is
$$
 \ll \sqrt h+(1+qh^2/H)(1+\sqrt{h/\theta}/q)\ll\sqrt{h/\theta}
$$
since $q\le\sqrt h$ and $h^2=o(H)$. This proves (99a).

Finally $\sum M_\theta^2\ll\sqrt\theta\, H^2 h^{7/2}X^{o(1)}\ll X^{1.840+o(1)}$. For each fixed shift triple the proximity conditions match the two tables up to translations by fixed bin indices and boundedly many neighboring bins. Cauchy, including the $n_1$ choices, costs
$$
        h X^{(1.500+1.840)/2+o(1)}\ll X^{1.910+o(1)} .
$$
Summing dyadic groups and the summable shift weights gives (99). The rank saving is unconditional but does **not** bound the energy of the actual prime vector on these modes.


## C2. The actual sparse fourth bill vanishes on almost every start

We now bound the **sign** of [C096 (56)](pass-096.md)'s original uncut $S_n$ on the longer offsets, not just the genuine pair count. This uses [C117 (98a)](pass-117.md), hence the same quantitative short-interval Gowers preprint and ineffective Siegel input. For each fixed $A>0$, except on $O_A(X L^{-A})$ starts,
$$
 \boxed{\displaystyle
 S_n\le -.05 W_n,\qquad W_n\gg_A \frac{M}{L\log L},
 \qquad A_j^\circ=0\quad(1\le j\le3)\text{ on every certified member}.}    \tag{100}
$$
Here $M=\lceil X^{.52501}\rceil$, $L=\log X$ as before and $W_n\gg_A M/(L\log L)$ is the actual positive linear-prime comparator defined below. The second conclusion uses the unchanged [C115 (94b)](pass-115.md). Consequently even the **absolute** sparse bill of [C116](pass-116.md) sums to $O_A(XN^4 L^{-A})$ on the whole shell, since each remaining bill is $O(N^4)$ by (96a) (or directly by a log-power allowance). This is still larger than the singleton threshold $X^{1.0001}N^2$ by a power up to logarithms. In particular (100) does not exclude a single counterexample.

### Transfer an upper sieve without assuming large moduli on short prime intervals

For $p=n+k$ put $Q_p(n)=n+(p-n)^2$, $I_n=(n+2M,n+2.1M]$, and
$$
 R=X^{.13},\quad w=L^B,\quad
 E_n(p)=1_{P^-(Q_p(n))>w},\quad
 W_n=\frac1{V(w)}\sum_{p\in I_n,\ p\ {\rm prime}}E_n(p),
$$
with $V$ as in C117. Take $B$ sufficiently large depending on $A$. For arbitrary common real coefficients $|\lambda_d|\le C_0^{\omega(d)}$ on squarefree $d\le R^2$ with primes in $(w,R]$, define
$$
 U(m)=\sum_{d\mid m}\lambda_d,\qquad U_*=\sum_d\lambda_d/d .
$$
Off $O_A(X L^{-A})$ starts we have for each such prescribed array
$$
 \sum_{p\in I_n,\ p\ {\rm prime}} E_n(p)U(Q_p(n))
     =V(w) W_n U_* +O(M L^{-10}).                                      \tag{100a}
$$
No supremum over arrays is taken. In particular we use coefficients **independent of $n$**, unlike the optimizers on individual rows. Adapt the covariance idea of [B104 (2)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8f57d24cfc1d1020a7210c57cfe62aa384a5ebd1/research/pointwise-sieve/pass-104.md) as follows.

Let $r_d(p)$ count roots of $Q_p(n)$ modulo $d$; it is multiplicative and $r_\ell(p)=1+(\frac{1-4p}{\ell})$ at odd primes. Put $C(p)=\sum_d\lambda_d r_d(p)/d$. We have
$$
 \sum_{X<p\le3X,\ p\ {\rm integer}} |C(p)-U_*|^2
         \ll X L^{O(1)}/w+X^{.52+o(1)}.
$$
In a complete average over $p$, each $r_\ell$ has mean one and second moment at most two. Thus only pairs sharing a prime contribute to the covariance. Their total absolute cost is bounded by $L^{O(1)}\sum_{\ell>w}\ell^{-2}$: at a shared prime charge $O(1/\ell^2)$, dropping size cutoffs in the other absolute factors $1+O(1/\ell)$ through $R$. Incomplete-period errors per $d,e$ cost $O(X^{o(1)})$ since the period divides $de$ and the coefficients already include $1/(de)$. Summing $R^4=X^{.52}$ choices proves the display.

We also have
$$
 \sum_{X<n\le2X}
 \left|\sum_{p\in I_n,\ p\ {\rm prime}} E_n(p)(U(Q_p(n))-C(p))\right|^2
 \ll XM^2\left(\frac{L^{O(1)}}w+X^{-.005+o(1)}\right).                  \tag{100b}
$$
For fixed $p,p'$ at distance at most $M$, the available $n$ form an interval of length $O(M)$. In the complete residue mean the small wheel is independent of the large divisor events and costs at most one. At $p\ne p'$ common roots at $\ell>w$ require
$$
             \ell\mid (p-p')((p-p')^2+2p+2p').
$$
This follows by subtracting the two quadratics and substituting. For shared primes of $d,e$ outside this nonzero product, the joint root probability is zero versus at most $4/\ell^2$ independently. At primes dividing it the two probabilities differ by $O(1/\ell)$. Nonshared primes agree. Telescope the difference between joint and independent probabilities and sum absolutely over the two divisor indices. All other local factors, including weights, cost $1+O(1/\ell)$, so the complete covariance is $O(L^{O(1)}/w)$ by the size of the product. On the diagonal the complete cost is $L^{O(1)}$ by the same absolute factors.

For the incomplete means of each event or joint event, bracket $E_n(p)E_n(p')$ by adjacent inclusion-exclusion of orders near $(\log L)^2$ on the union of at most four roots per prime. The complete gap is smaller than every fixed inverse log power by the factorial bound and reciprocal mass $O(\log L)$. Multiplying by the large-index events preserves this **relative** error against their own complete density by CRT. The sum of their absolute complete densities with coefficients is $L^{O(1)}$, also for the terms involving $C(p),C(p')$. The number of small terms including root choices is $X^{o(1)}$, and the large-index congruences cost $X^{o(1)}$ roots per $d,e$. The total rounding per pair is therefore $X^{.52+o(1)}$, fitting (100b) since there are $O(XM)$ pairs and $.52501-.52>.005$. The superlogarithmic gap is absorbed in the first term for each fixed $B$. Finally replacing $C(p)$ by $U_*$ uses Cauchy in each interval and the preceding mean square over integers, each $p$ occurring $O(M)$ times. Chebyshev proves (100a) for sufficiently large $B$ since the displayed log powers are independent of $B$.

### A soft upper bound which charges less than one genuine unit

Put $Y=4.5M^2$, $v=1.05002$, $u_\ell=\log\ell/\log Y$ and
$$
 T(u)=\sqrt{4eu}\,e^{-2u}\le1,\qquad c_*=\frac{e^2}{(4e)^{5/2}}.
$$
For a candidate composite $Q$ with nonzero [C093 (50)](pass-093.md) phase, $j=\Omega(Q)$ is odd and at least five. Using $\sum_{\ell\mid Q}u_\ell\le1$ and $|b_j|\le(j-3)/2$ we get
$$
   -F(Q)\le c_*\log Y\prod_{\ell\mid Q,\ w<\ell\le R} T(u_\ell).
$$
Indeed the full product is at least $(4e)^{j/2}e^{-2}\prod\sqrt{u_\ell}$ and $(4e)^{(j-5)/2}\ge(j-3)/2$. We do not need to optimize the price further by removing hits from the majorant.

Use [C092 (48)](pass-092.md)'s independent switches only in the upper bound, now **just on $Q$**, with exclusion probability $1-T(u_\ell)$ at each $w<\ell\le R$. Average [C059](pass-059.md)'s fixed Selberg square of radius $R$ with densities
$$
     a_\ell=(1-T(u_\ell))/\ell.
$$
For each switch choice the square majorizes survival; after averaging it majorizes the displayed product on every $Q$. Group by the lcm of the two indices to obtain $U$ of (100a). Its coefficients are bounded by $12^{\omega(d)}$ since each index coefficient costs at most $2^{\omega(d)}$, there are at most $3^{\omega(d)}$ splittings, and a switch occurs only once per prime in the lcm. The complete uniform integer mean is exactly
$$
 U_*=\frac{\prod_{w<\ell\le R}(1-a_\ell)}{\Pr(Z\le1)},\qquad
 Z=\sum_{w<\ell\le R} \frac{\log\ell}{\log R}\,I_\ell ,
$$
where the $I_\ell$ are independent Bernoulli variables of parameters $a_\ell$. This is C059's denominator identity. The arithmetic $Q_p(n)$ do not have this law; it is (100a) that transfers the price to the selected primes.

Let $a=.13/v$. By Mertens and partial summation, with $T(at)=O(\sqrt t)$ at zero,
$$
 \begin{aligned}
 V(w)\prod(1-a_\ell)&=\frac{e^{-\gamma_{\rm E}}}{\log R}
           \exp(J+o(1)), &J&=\int_0^1 T(at)\frac{dt}t,\\
 \mathbb E Z&=m+o(1), &m&=\int_0^1(1-T(at))\,dt,\\
 \operatorname{Var} Z&=s+o(1), &s&=\int_0^1 t(1-T(at))\,dt .
 \end{aligned}
$$
In the first line the ratio to $V(R)$ has logarithm $\sum T(u_\ell)/\ell+o(1)$; the part below any fixed normalized cutoff $\epsilon$ costs $O(\sqrt\epsilon)$ by partial summation. The tail bound $\Pr(Z>1)\le\mathbb E Z^2$ now yields
$$
 \limsup c_*\log Y\,V(w)U_*
       \le \frac{c_* e^{J-\gamma_{\rm E}}}{a(1-m^2-s)}
       < .942 .                                                        \tag{100c}
$$
For example use $J<2.14240$, $m<.33189$, $s<.11060$ from the alternating expansion of $\exp(-2at)$ through terms six and seven, multiplying by $\sqrt{4ea t}$ and integrating, with $2.71828<e<2.71829$ and $\gamma_{\rm E}>.5772$.

Every candidate is counted by $E_n(p)$ since $w<z=X^{1/2200000}$. By (100a), (100c) and C117's lower for $W_n$, the total negative composite phase is at most $.943 W_n$ on the good rows. To pay the **actual** projected price, run (100a) also on the ordinary square forbidding every $\ell\mid Q$ for $w<\ell\le z$ at the same radius $R$. Here $\mathbb E Z=(1+o(1))\log z/\log R<.00001$, hence the candidate count is at most $2 V(z)W_n$ eventually. The cost per candidate $0<(\Pi_D F)(Q)-.80(\Pi_Dg)(Q)\le5\cdot10^{-15}L$ by C093's expansion (including the suppression branch), so this debit costs less than $.00001 W_n$ in total.

Finally on true hits $F(Q)=\sqrt{\log Y\log Q}\ge\log Q$, and C117's transfer with $J>A+20$ and sufficiently large common $B$ gives genuine log-prime mass at least $.999 W_n$ off $O_A(XL^{-A})$ starts. Thus $S_n\le(.943+.00001-.999)W_n<-.05W_n$. By (94b) each sparse role has negative total there: $W_n/(64b)\gg_A N/(L\log L)$ dominates $L^2\sqrt N$. This proves (100) without deleting any exceptional row from the open signed test.

**Mutual checks.** C2 checked positivity and trace normalization, within-block and crossed equalities, both bin tables, the cluster slope bound and the rank calculation. C1 checked the fixed-prime covariance, small wheel and CRT rounding, soft-square price including the numerical margin, and the sign transfer on every certified member. These are internal checks, not independent publication or proof of Sun's conjecture.
