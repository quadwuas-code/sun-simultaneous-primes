# C018: Gross adverse prime-side losses outweigh the size of the unmarked sample

**55/100 (+0).** C2 gives a lower bound for the adverse prime-side contribution; C1 localizes both sides of the compensation in the same range of products. Jointly checked. We now see costs on the actual [B015](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e352c3dc4f7ee4ed80057ff6fc8fd4ec3f5b3496/research/pointwise-sieve/pass-015.md) rows that are invisible one dyadic interval at a time. This is **not** a positive simultaneous-prime lower bound.

Keep [C017](pass-017.md) notation, $D=z^{1.3}$, $W=X'V$. Let $\mathcal U\subset\mathcal S$ be the **unmarked** rows (no prime factor $\le D$), $U=|\mathcal U|$, $P$ the high-half prime-pair count. These claims hold for every sufficiently large square, and for all $n\in[Y,2Y]$ outside $O(\log Y)$ exceptional squarefree kernels as in [B017](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/60e44503a5ad2762b14db6ac9a78f60fc8a6b90c/research/pointwise-sieve/pass-017.md). We do not make these numerical claims on arbitrary exceptional kernels.

For $k\in\mathcal U$ pair each $1<d<m$, $dm=Q$. By B015,
$$c_Q(d)=w_Q(d)+w_Q(m)=\mu(d)\left(1-(1-\mu(Q))\frac{\log d}{\log Q}\right).$$
Summing all such pairs gives $P-U$: the $1,Q$ pair is $+1$ on each row. Let $N(v)$ denote **minus** the sum of $c_Q(d)$ over prime $D<d\le D^v$, and $M$ the sum over positive pairs with $d\le D^{4.25}$. All these sides are below $\sqrt Q$ for our $v\le4.25$. Then

$N(2)>.488W,\qquad N(4.25)>.91W,\qquad U<.771W,\qquad .255W<M<.395W.$
Thus:
* On $\mathcal U$ the **entire** signed window $D<d\le D^{4.25}$ contributes less than $-.515W$, even with substantial positive compensation inside it. Triple sides only subtract further.
* Removing just the prime sides in that window, the remaining pairs on $\mathcal U$ have signed sum $P-U+N(4.25)>.139W$. The compensation is genuine but this last identity alone cannot force $P>0$.
* These conclusions concern far-side pairs with the **smaller** side in the stated window and include both orientations. They are compatible with C017 since the window occupies order $\log n$ dyadic scales.

## C2: successive prime-side slabs

Work along any sequence passing B017's rational power-interval density tests. As there, all sufficiently large squares pass them in the limit, and strict bounds with slack on every such sequence give the stated exceptional-kernel result by finite testing. Denote $V_D=\prod_{t\le D}(1-f_t)$, so $V_D/V\to1/1.3$. Moreover $\sum_{D^l<t\le D^h} f_t\,g(\log_D t)\to\int_l^h g(u)\,du/u$ for continuous $g$ and the fixed positive endpoints below; $t$ runs over primes.

For completeness use B015's block upper and lower sieve through $D$, blocks $(D^{b^{-j-1}},D^{b^{-j}}]$, $j\ge0$. Use even upper degrees $h_j=4$ for $j\le a$ and $6+2\max(j-8,0)$ thereafter. For the lower subtract, in turn, each single-block term of degree $h_j+1$ times the other upper blocks. When marking a prime $D^l<t\le D^h$, the largest modulus exponent in base $z$ is bounded by
$$1.3\left(h+1+\sum_j h_j b^{-j}\right).$$
The correction sum relative to the upper main term has limsup at most
$$\sum_j b\,\frac{(\log b)^{h_j+1}}{(h_j+1)!},$$
by the same finite-block limits and uniform factorial tail as B017. Each modulus has a unique marked prime above $D$ and distinct block support below it. Thus the weighted Bombieri–Vinogradov estimate of [B013](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/60e44503a5ad2762b14db6ac9a78f60fc8a6b90c/research/pointwise-sieve/pass-013.md) pays the errors, since every exponent below is less than $13.82<.495\cdot28$. Removing nonsquarefree rows costs $o(W)$ by B015 and the bounded factor count. This tracks incidences, not distinct $k$.

For $d=t$, $-c_Q(t)\ge1-2\log t/\log Q=1-(2.6/56)\log_D t+o(1)$ uniformly. Thus for any upper bound $\Delta$ on the indicated correction sum,
$$
 \liminf\frac{N(h)-N(l)}{W}\ \ge\
 \frac{1-\Delta}{1.3}\left(\log(h/l)-\frac{2.6}{56}(h-l)\right).
$$

| $(l,h]$ | $b$ | $a$ | exponent below | $\Delta$ | lower above |
|---|---:|---:|---:|---:|---:|
| $(1,2]$ | 2.22 | 2 | 13.802 | .019 | .4880 |
| $(2,3]$ | 2.80 | 1 | 13.806 | .059 | .2598 |
| $(3,3.5]$ | 3.18 | 1 | 13.811 | .123 | .0883 |
| $(3.5,4]$ | 3.80 | 1 | 13.802 | .309 | .0586 |
| $(4,4.25]$ | 4.30 | 1 | 13.784 | .558 | .0166 |

The exponents follow by geometric summation; for the correction sum one can include terms through $j=8$ then bound the remaining tail using successive ratios at most $(\log b)^2/72$. For $U$ alone take $b=2.5$, $h_j=6+2\max(j-4,0)$ and the upper weight only: exponent $1.3\sum h_j b^{-j}<13.08$ and relative correction sum $<.0014$. Therefore $\limsup U/W\le e^{.0014}/1.3<.771$.

## C1: how much compensation lies inside?

Write $v=4.25$. Positive pairs in this window have $\Omega(d)=2$ or $4$, since every prime on an unmarked row exceeds $D$. For $d=\ell t\le D^v$ with distinct primes $D<\ell<t$, the local main coefficient is $f_\ell f_t$. Its sum tends to
$$
 S=\frac12\int_1^{v-1}\frac{\log(v-u)}u\,du\in(.475,.476),
$$
and its sum weighted by $\log_D d$ tends to
$$
 T=(v-1)\log(v-1)-(v-2)<1.581.
$$
Indeed take product measures of B017's power-interval tests in the variables $\log_D\ell,\log_D t$, restrict to the triangle $u,w\ge1$, $u+w\le v$, and divide by two. The boundary has measure zero and repeated primes have total mass $o(1)$ since $f_t\ll1/t$. The bounds on $S$ follow from 10,000 equal left and right strips for the decreasing integrand, giving between $.47506$ and $.47520$. Four-prime sides have limiting coefficient at most $(v-4)^4/(4!)^2<.000007$ by simplex volume, the unordered factor and bounding each reciprocal by one.

For upper and lower sieving use variable block ratios $b_j$ with $e_0=1$, $e_{j+1}=e_j/b_j$ and blocks $(D^{e_{j+1}},D^{e_j}]$. Set
$$
 A=\sum_j h_j e_j,\qquad \Delta=\sum_j b_j(\log b_j)^{h_j+1}/(h_j+1)! .
$$
* Upper: $b_0=1.75$, $h_0=2$, then $b_j=2.2$, $h_j=4+2\max(j-4,0)$. This gives $1.3(v+A)<13.786$ and $\Delta<.074$.
* Lower: $b_0=b_1=1.85$, $h_0=h_1=2$, then $b_j=2.25$, $h_j=4+2\max(j-5,0)$. This gives $1.3(v+1+A)<13.662$ and $\Delta<.171$.

For example $A=6.35445\ldots,5.25868\ldots$ respectively, using geometric tails. The same correction argument applies because the primes of the marked squarefree product are recovered uniquely above $D$; use each unordered choice once. Deleting nonsquarefree rough rows again costs $o(W)$ even with the bounded divisor multiplicity. The paired weight for two-prime sides is between $1-(1.3/28)\log_D d+o(1)$ and $1$, and four-prime sides contribute between $0$ and $1$. Hence
$$
 \liminf M/W\ge \frac{.829}{1.3}\left(.475-\frac{1.3}{28}1.581\right)>.255,\quad
 \limsup M/W\le \frac{e^{.074}}{1.3}(.476+.000007)<.395.
$$

**Limit.** The target remains to beat the exact deficit on *all* other pairs and rows, not merely to prove some compensation exists. The estimates above leave $P=0$ possible. No conclusion about every individual kernel or the $P_8$ restriction follows.