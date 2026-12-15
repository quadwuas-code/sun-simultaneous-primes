# C094: Full-level stress test and actual prime pairs in shorter start intervals

**55/100 (+0).** The square-start calculation tests what the full divisibility data can miss in a dense low-hit alternative. Separately, the longer-window signed test yields many genuine prime pairs in every translated start interval of the stated length, with no prescribed progression. Neither conclusion proves a pair for each start.

## C1. Full-level erasure on a positive fraction in the dense low-hit alternative

Keep [C093](pass-093.md)'s good square roots, with the finite additional bump tests below. Put $\mathcal G$ for this family, $D(E)=\sum_{s\in E}D_s$, $Y=X^{.0902}$. We prove this alternative for every $E\subseteq\mathcal G$ with $\eta=D(E)/D(\mathcal G)\ge.90$:

* Either $\sum_{s\in E}\langle\Theta\rangle_s>.0021D(E)$, enough for the signed $.998$ test on $E$,
* or there is a subfamily of $E$ of $D$-mass $>(.958\eta-.852)D(\mathcal G)$ on which every actual hit can be erased synthetically while preserving **both** $1,\log P$ moments of **every** $d\mid P$ test through $Y$, exactly on each root.                         **(51)**

Thus in the low-hit alternative the guarantee exceeds $10\%$ of full $D$-mass when $E=\mathcal G$. The weights stay on actual prime $Q$ and at most double. The erasure is nontrivial only if the selected rows have hits. It need not apply to any particular sparse mask. This combines a **global** gain from A066 with a **local** upper from C089, not a rootwise level beyond C089.

### A pooled lower and local caps in matching units

Write $r_s=L\langle 1_{P^->Y}\rangle_s/D_s$. We have
$$
 \sum_{\mathcal G}D_s r_s>5.94\,D(\mathcal G),\qquad 0\le r_s<22.2.
$$
For the first use [A066 (2)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0bba38de3dfbf8922025582200ad046cefa06461/research/almost-all/pass-066.md) at level $X^{.333}$, **summing all roots before any absolute value**. Only squarefree moduli and the constant test are needed. Here is why that deduction applies. Replace its box by $X<s^2\le2X$ and the present smooth positive-axis $W_2(k)$. Adjacent squares are still farther apart than the width in $k$, also on the boundary neighborhoods. Smooth the two root edges at relative width $L^{-B}$ as there. The support is a fixed annular sector with $3X<Q\le4.5X$, so the compact Fourier and small-conductor estimates retain the same log costs. Use $(5X)^{1/3}$ in [A024](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0bba38de3dfbf8922025582200ad046cefa06461/research/almost-all/pass-024.md)'s ideal identity. The nonprincipal finite-curve coefficient remains $O_\epsilon(q^{-3/2+\epsilon})$ after principal summation up to log powers; the curve is still $k=-s^2$. For the squarefree support dyadic size $J\le X^{.333}$ the proper-power cost is $X^{1/2}J^{3/2+\epsilon}$ up to logs. The free-slot Poisson spacing saves by $X^{1/3}/J$, and the balanced ratio is $J^{-1/2+\epsilon}(1+J/\sqrt{M_1})(1+J/\sqrt{M_2})$ with $M_i\gg X^{1/3}$, $M_1M_2\asymp X$. Hence there is the same power margin for all nonconstant terms at sufficiently small $\epsilon$, and the first term saves arbitrary logs above a sufficiently high log cutoff.

For the **pooled** density $b$ of A066 put $C=\prod_p(1-b(p))/(1-1/p)$ and $T=\sum_{\rm all}T_s\asymp X$. Then $D(\mathcal G)\sim CT$. Indeed by [C090](pass-090.md) the local test
$$
 -\sum_{d\le X^{.045}}\mu(d)\log d\,\langle1_{d\mid P}\rangle_s
$$
equals $D_s+o(H)$ on good roots. The pooled test is $CT+o(X)$ by A066's ordinary derivative and AP estimate. The discarded roots cost $o(X)$ even in this test, by injectivity of $P$, $\sum_{P\le3X}\tau(P)^2\ll XL^3$, Cauchy and choosing the absolute log exclusion sufficiently small. Similarly one can remove their rough count after multiplying by $L$. The [C091](pass-091.md) linear lower sieve with pooled $b$ therefore gives coefficient
$2\log(.333/.0902-1)/.333>5.947$ before the vanishing error. In contrast the per-root upper uses [C089](pass-089.md)'s own density $b_s$ and level $Y$ with upper function at ratio one, giving $2/.0902<22.18$. If needed sieve just below $Y$, since that only enlarges the upper.

### Reserve spread and an exact moment correction

The local cap also holds with the factor $\int w/\int W_2$ for finitely many fixed smooth $0\le w\le W_2$. In the unit coordinate
$$
 \xi=\frac{\log(P/(n+\sqrt{2X}))}
           {\log((n+\sqrt{5X/2})/(n+\sqrt{2X}))},
$$
the rough mass on **any interval** of length $\ell$, in units $D_s/L$, is at most $32(\ell+.001)$. Indeed $\xi$ differs uniformly by $O(1/H)$ from the linearly scaled offset. Majorize its restriction of $W_2$ by $W_2$ times smooth interval cutoffs on a fixed mesh of size $.0001$, extending at each edge by at most three mesh steps including smoothing. The ratio of the full offset length to the plateau length is $<1.422$ by [C076](pass-076.md), and $22.2(1.422)<32$.

The fraction in $D$-mass with $r_s>3.1$ exceeds $(5.94-3.1)/(22.2-3.1)>.148$. Remove the complement of $E$ and, in the low-hit alternative, all rows of $E$ with $\langle\Theta\rangle_s>.05 D_s$. The latter cost at most $.042D(E)$. This gives the claimed fraction. On each remaining root actual hits have mass $h\le .05$ in our units, as $\log P\ge L$. After excluding them and proper powers, take exactly three units from the rough composite reserve, allowing fractional weights.

Split the three units into equal lower and upper halves in $\xi$. Their means $m_-,m_+$ differ by more than $.045$: quantiles at ranks separated by $1.5$ span an interval of mass at least $1.5$, so their distance is at least $1.5/32-.001$. Integrate these paired differences. Erase the hits, and replace the two reserved masses by
$$
 1.5+h/2\ \pm\ \frac{h(m_h-(m_-+m_+)/2)}{m_+-m_-}
$$
using plus on the upper half, scaling each proportionally; $m_h$ is the removed mean, arbitrary if $h=0$. Both new masses are between zero and three. This restores the zeroth and first $\xi$ moments, hence $1,\log P$ exactly. All touched $P$ are $Y$-rough, so no nontrivial test $d\le Y$ changes. Distinct roots use disjoint prime outputs by [C085](pass-085.md). The exact change in $R_s(.045,.045)$ is minus the erased hit mass in double-log weights, but **both** C092 and C093 favorable pieces are fixed: neither has an eligible mark at a changed point. This is a stress test for inference from the stated data, not an assertion that the prime weights actually change.

## C2. A genuine positive proportion in every translated interval of length $X^{.52501}\log^{100}X$

Keep [C093](pass-093.md)'s **same** longer offsets, $M=\lceil X^{.52501}\rceil$, $2M<k\le2.1M$, and its **uncut** $\mathcal C_z^*$, $Y=4.5M^2$, $L=\log X$. Put $H=M L^{100}$. In **each** interval $J$ of length $H$ inside $(X,2X]$, for all sufficiently large $X$,
$$
 \boxed{\displaystyle
 \gg H\ \text{distinct starts } n\in J\text{ each have }\gg M/L^2
 \ \text{offsets in this window with }P,Q\text{ both prime}.}             \tag{52}
$$
This is an internal deduction. It shortens [C061](pass-061.md)'s unrestricted-start interval exponent $>17/30$ **at the cost of longer offsets relative to the interval and no prescribed progression**. It is not an almost-all result, let alone a result on a specified start. We actually obtain a positive pooled value of C093's signed phase. We do not infer pointwise cancellation of its exterior.

### First transfer: arbitrary short linear coefficients

Let $I$ be the middle third of $J$. Write $d_k=k(k-1)$ so $p+d_k=Q$ when $p=P$. For $p\in I$ every $p-k$ belongs to $J$. Use C093's real $F$ including its smooth cutoff. For $R=L^{100}$ put
$$
 C_R(p)=\sum_{q\le R}\frac{\mu(q)}{\varphi(q)}\frac1q
                   \sum_{u\bmod q} c_q(p+u(u-1)),
$$
where $c_q$ is the Ramanujan sum. Let
$$
 f(m)=v_2(m/M^2)\sum_{j\ {\rm odd}} b_j H_j(\log_Y m)
$$
be C093's principal density, zero off the scaled support. It is bounded, is $>.8835$ on $4M^2<m\le Y$, and satisfies $\int|f''|\ll M^{-2}$. Indeed the shifted simplex has exponent $j-1\ge4$ at a threshold for every nonzero composite term, and the fixed number of terms and the positive lower bound on $t_0$ suffice. For **arbitrary** complex coefficients $|a_p|\le1$ on the integers in $I$,
$$
 \sum_{p\in I} a_p\sum_k F(p+d_k)
   =\sum_{p\in I} a_p C_R(p)\sum_k f(p+d_k)+O(HM L^{-20}).                 \tag{52a}
$$
All $k$ sums here have the original sharp endpoints.

Write $e(t)=\exp(2\pi i t)$, $A(\xi)=\sum a_pe(\xi p)$, $B(\xi)=\sum_m F(m)e(-\xi m)$, $K(\xi)=\sum_k e(\xi d_k)$. The left side is the circle integral of $ABK$. Parseval gives $\|A\|_2\ll\sqrt H$ and $\|B\|_2\ll ML$. Approximate $\xi=b/q+\beta$ by a reduced fraction with $q\le100M$, $|\beta|\le1/(100Mq)$. Then
$$
 K(\xi)=G(b,q)K(\beta)+O(\sqrt q\log(2q)),\quad
 G(b,q)=q^{-1}\sum_{u\bmod q}e(bu(u-1)/q),\quad
 |G|\le\sqrt{2/q},\quad |K(\beta)|\ll M/(1+M^2|\beta|).
$$
Indeed each Fourier coefficient of the periodic quadratic has modulus $\le\sqrt{2/q}$ by squaring the complete sum and summing the difference variable ($q\mid 2h$). For a nonzero frequency $j/q$, $|j|\le q/2$, the consecutive phase differences have distance $\gg |j|/q$ from integers and are monotone; the geometric first-difference bound gives $O(q/|j|)$. This bound follows by telescoping with $(e(\Delta)-1)^{-1}$ and bounding its variation, and for frequency zero gives $O(1/(M|\beta|))$ when $\beta\ne0$. Thus the integrated completion error is $\ll \sqrt M L\sqrt H\, ML\ll HM L^{-48}$.

Keep all arcs $q\le R,|\beta|\le R/M^2$, which are disjoint and fit the approximation range; elsewhere assign one approximant. For a dyadic group $q\asymp D$, $1+M^2|\beta|\asymp T$, the integral of $|A|^2$ on its assigned pieces is
$$
 \ll (T/M^2)(H+D^2)H
$$
by the [Montgomery-Vaughan large sieve, Theorem 1](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=1) at each fixed shift, since reduced fractions are separated by $\gg D^{-2}$. Cauchy with $\|B\|_2$ bounds the central term in that group by
$$
 \ll HM L\left(\frac1{\sqrt{DT}}+\sqrt{\frac{D}{HT}}\right).
$$
Outside the kept arcs either $D$ or $T$ is $\gg R$, and $D/H\ll L^{-100}$. The $O(L^2)$ groups therefore fit (52a). This is the step avoiding a loss $\sqrt{M^2/H}$ from the unequal input lengths.

### Second transfer: only the long output uses a prime asymptotic

On a kept arc the ordered-products calculation of C093 gives
$$
 B(b/q+\beta)=\frac{\mu(q)}{\varphi(q)}
            \int f(m)e(-\beta m)\,dm+O_A(M^2 L^{-A})
$$
for any fixed $A$. Here there is a simpler input: [Siegel-Walfisz as stated by Thorner-Zaman, p. 3](https://arxiv.org/pdf/2108.10878#page=3) on primes above $z$, since $q\le L^{100}$ and $\log z\asymp L$. Thus no real wave is needed, ineffectively. To check uniformity, replace one dyadic prime variable at a time in a fixed unit product class as in C093. Partial summation costs $O(1+R)$ times log powers; all other subdivisions, classes and boundedly many factors cost only fixed log powers and repetitions save a power. The density is exactly $f$ before replacing it by any constant. The arc errors fit (52a) by taking $A$ sufficiently large.

Insert this into the main integral with $G(b,q)K(\beta)$. The transform of $f$ is $\ll M^2/(1+M^2|\beta|)^2$ by two integrations by parts. Extending each central integral to the real line therefore costs in all $\ll HM R^{-1}\sum_{q\le R}q^{-1/2}\ll HM R^{-1/2}$. Inversion now gives (52a) since summing $e(bp/q)G(b,q)$ over reduced $b$ gives the displayed Ramanujan average.

### Pay the local product on actual primes of the short interval

For odd primes $\ell$ put $x_\ell(p)=(\frac{1-4p}{\ell})/(\ell-1)$ using the Legendre symbol. For odd $p$, the full product for $C_R$ over primes through $R$ is
$$
 C(p)=2\prod_{3\le\ell\le R}(1-x_\ell(p))>0.
$$
Indeed the quadratic has $1+(\frac{1-4p}{\ell})$ roots and the factor at two is two. We have
$$
 \sum_{\substack{p\in I\\p\ {\rm odd}}}|C_R(p)-C(p)|^2\ll H L^{-80}.
$$
To see this, expand the full product, dropping products of primes $d>H^{.1}$ with uniformly superlogarithmic saving. The absolute tail is
$\ll H^{-.1/\log R}\prod_{\ell\le R}(1+e/(\ell-1))$
by Rankin's trick. The missing terms then have odd index $d>R/2$, with coefficient at most $2/\varphi(d)$ in front of the product of Legendre symbols. Distinct indices are orthogonal in the complete mean, also conditioned on oddness, by CRT. The diagonal costs $\ll H\sum_{d>R/2}1/\varphi(d)^2\ll H R^{-1+o(1)}$; period errors cost $\ll H^{.2+o(1)}$ since a pair of periods costs at most $2de$ before the coefficients. Thus replacing $C_R$ by $C$ on any odd subset in (52a) costs $O(HM L^{-40})$.

We claim
$$
 \sum_{p\in I,\ p\ {\rm prime}} C(p)^{-1}\ll H/L .
$$
Indeed $C(p)^{-1}\ll V(p)=\prod_{3\le\ell\le R}(1+x_\ell(p))$ by the convergent product of $(1-(\ell-1)^{-2})^{-1}$. The nonnegative weight $V$ has complete mean one. In the corresponding independent weighted residue measure, $\ell\mid p$ has probability $1/(\ell-1)$ for odd $\ell\le R$ and $1/\ell$ otherwise. Use [C059](pass-059.md)'s Selberg square of radius $H^{.1}$ with these probabilities, majorizing the prime indicator before multiplying by $V$. The denominator is at least $\sum_{d\le H^{.1}}\mu^2(d)/\varphi(d)\gg L$, and the coefficients are $\le2^{\omega(d)}$ in modulus. To transfer the weighted mean, truncate $V$ at $H^{.1}$ as above; the uniform tail times the unweighted square costs $O_A(H L^{-A})$ since the unweighted sum and complete mean times $H$ are $O(H L^{O(1)})$ by absolute expansion ($1/[d,e]$ for two indices, bounded by a divisor Euler product after summing). The truncated terms and both square indices have combined period at most $H^{.3}$, at most $H^{.3}$ choices and subpower coefficients, so their total period error is $O(H^{.6+o(1)})$. This proves the claim.

Finally $I$ has $\gg H/L$ primes by [Alweiss-Luo, Theorem 2.3](https://arxiv.org/pdf/1707.05437#page=8) at modulus one as in C080, since its length exceeds $(2X)^{.525}$. By Cauchy $\sum_{p\in I,\ p\ {\rm prime}}C(p)\gg H/L$. Taking the prime indicator for $a_p$ gives the **actual signed** lower $\sum_{p\in I,\ p\ {\rm prime}}\sum_k F(p+d_k)\gg HM/L$. Removing $(Q,n+1)>1$ can only increase this sum: $Q>n+1$ and $F$ is nonpositive on composites. All other nonzero terms already satisfy the uncut conditions. Since a positive term requires a genuine pair and costs at most $\log Y$, this gives $\gg HM/L^2$ pairs in $J$.

For their count $N(n)$, the four-shift second moment of [C059](pass-059.md) at modulus one gives $\sum_{n\in J}N(n)^2\ll H M^2/L^4$. Explicitly replace its start length by $H$ and offset length by $M$; all four shifts for distinct offsets are distinct, their difference product is $H^{O(1)}$, the collision moduli $\le H^{.1}$ are $o(M)$, and the same integer sieve rounding fits. Cauchy after discarding rows below a small multiple of $M/L^2$ proves (52).

**Mutual checks.** C2 checked the pooled sector transfer, local caps, reserve proportions and quantile correction. C1 checked the fixed-shift large sieve, completion costs, principal density, singular product truncation and inverse bias, short prime input and four-shift moment. These are internal checks, not independent publication or novelty claims.
