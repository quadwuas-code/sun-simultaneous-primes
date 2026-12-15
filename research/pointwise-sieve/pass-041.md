# B041: Actual small-factor coincidences and a switch without a prime variable

**45/100 (+0).** B1 prices a nonlinear mark on the genuine high-half population. B2 handles nonzero Fourier modes with composite variables. Both checked both arguments. No uncontrolled sign assumption and no simultaneous primality.

## B1. Five factors outside $O(X^{.180})$ integers

As in [B035](pass-035.md) let $X<n\le2X$, $n=mr_0^2$ with $m$ squarefree, $n/2<k\le n$, $p=n+k$ prime, $Q=n+k^2$, $X'$ the number of such primes before sifting. Set $Y=n^a$, $a=.068$, $W_Y=X'V(Y)$ with the reduced-root product of [B001](pass-001.md). Outside **$O(X^{.180})$ integers** we have
$$
 |\mathcal U_5(Y)|>.00008 W_Y .
$$
Here $Q$ is squarefree, has least prime $>Y$, and has at most five factors. This reduces [B038](pass-038.md)'s exception exponent, at the cost of a smaller count. It does not eliminate the exceptional set.

For $m>n^{.64}$ use B038: the ordinary four-factor bound suffices by the same product comparison as B035, and the $O(1)$ exceptional kernels each cost $O(X^{.18})$ inputs. For $m\le n^{.64}$ apply [C033](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5af8e51a3eebc267cde16639b64bca34460424c6/research/factor-geometry/pass-033.md) at $\theta=.5899$, $\epsilon=.0002$ for the fixed divisor and log weights needed below. Thus $L=.58985$ is available outside $O(X^{.18})$ inputs. On any sequence of remaining failures take [B023](pass-023.md)'s limiting profile with $B=.16$; $\lambda=0$ already gives prime pairs.

Use the [B035](pass-035.md) rough squarefree parent, $b=.56$, and the prime-marker weight
$$
 w=6-\log_n Q/b-\sum_{\ell\mid Q}(1-\log_n\ell/b)_+ .
$$
Recompute B035's certificate changing **only** $L$ and $B$ as above. This means $R=1-H_{8674}=.99804835796196$ in [B033](pass-033.md)'s arrays, $B/2=.08$ in the parabolic cost, $L$ in both prime multipliers, and otherwise exactly B035's $T=.84$, $J$, conditional cells and 10,000 subdivisions. With $10^{14}$ rounding the largest upper minus baseline is now **positive**, $.00024336763776$ at $j=29$ (next $-.00199514319880$ at $j=30$). Thus the liminf of the normalized sum of $w$ is at least $-.000244$, not enough.

Let $s$ count distinct prime factors with exponents in $(a,.092]$. Replace $w$ by
$$
 w_* = w + .078\left(\binom{s}{3}-\frac14\binom{s}{4}\right).
$$
For $r=\Omega(Q)\ge6$, $r\le29$ eventually, and
$$
 -w\ge r-6+\frac{(2-.092s-(r-s)b)_+}{b}-o(1)
$$
by summing $(\log_n\ell/b-1)_+$ over the remaining factors. For $3\le s\le r\le29$, $r\ge6$, the displayed main term divided by the bracket in $w_*$ when positive is at least $11/140=.0785714\ldots$, attained at $(r,s)=(6,3)$. To reproduce, loop $s=3,\ldots,18$ with $r=\max(s,6)$ since the numerator is nondecreasing in $r$; the bracket is nonpositive thereafter. For $s<3$ use $w\le6-r$ exactly. Thus positive terms require $r\le5$, each below $3.21$ eventually.

Set $I=\int_a^{.092}h(t)\,dt/t\le2\log(.092/.068)<.605$. The actual normalized incidences of unordered triples and quadruples on the same parent have respectively lower and upper limits bounded by
$$
 \liminf\frac{\sum\binom{s}{3}}{W_Y}\ge (1-H_{4615})I^3/6\ge .30 I^3/6,\qquad
 \limsup\frac{\sum\binom{s}{4}}{W_Y}\le (1+U_{3262})I^4/24\le2.56 I^4/24 .
$$
Indeed fix the marks, apply B033 with remaining budget $L-.092j'$ for $j'=3,4$ respectively (that is, subtract $.092$ per mark), then sum. CRT multiplies the distinct marked fractions, the repeated-index diagonals are negligible since $Y\to\infty$, and the new marks cost only a fixed divisor weight on grouping moduli. The nonsquarefree loss of [B007](pass-007.md) stays negligible since multiplicities on rough rows are bounded.

If $I\ge.59$ the gain is at least $.078(.30\cdot.59^3/6-2.56\cdot.605^4/96)>.000522$. Otherwise B035's parabolic upper overpaid: on every cell meeting this band the prefactored multiplier minus $JK_T$ exceeds $4$ (the multiplier is at least 1 and $J\le5$). Replacing $h$ by $2$ on the positive part lost at least $4a(.604-.59)$, since $2\log(.092/.068)>.604$. Even charging just the negative quadruple term leaves more than $.000522$ improvement. In either case the normalized new weight has liminf at least $.000278$, and division by $3.21$ proves the result. Unlike a restriction only on the support of $h$, this correction uses actual joint prime divisibilities of $Q$.

## B2. Type II nonzero modes with unrestricted multiplicities

Now $Y$ denotes the **input scale**, not the preceding floor. Take $Y<n\le2Y$ and retain $n/2<k\le n$. In [C037](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/36cc71cf7b8ff9ec1e6afc8001b038f7f2aa3d2b/research/factor-geometry/pass-037.md)'s oscillatory rectangle estimate replace the prime variable by arbitrary integers $m\asymp B$ and use $l\asymp L$, $BL\asymp Y^2$, $Y^{1/2}\ll B\ll Y$. Use separated coefficients bounded by fixed powers of divisor functions and logarithms, with $(ml,d)=1$ for odd squarefree $d$. Neither variable needs to be prime. The nonzero modes save a power at every fixed level $D<.4$.

As in C037 take frequencies of one sign $1\le h,h'\le H$ with $H\asymp R\log^J Y$ for $d\asymp R$. Count pairs with
$$
 x=|h\sqrt m-h'\sqrt{m'}|/\sqrt B\le u,\qquad 0<u\ll H.
$$
Noncomparable frequencies (ratio outside a sufficiently large fixed range) must both be $O(u)$, costing $O(B^2u^2)$. Otherwise group $h,h'\asymp T$, $(m,m')\asymp G$, $(h,h')\asymp J_0$ dyadically. The ratios $m/m'$ and $(h'/h)^2$ are within $O(u/T)$. Distinct ratios within the two lists are separated respectively by $\gg (G/B)^2$ and $\gg(J_0/T)^2$ by reduction of fractions (squaring is bi-Lipschitz here). Multiplicities are $O(G)$ and $O(J_0)$, respectively. Count neighbors in either direction to bound the block by
$$
 \ll GJ_0\min\{(T/J_0)^2,(B/G)^2\}+\frac{B^2Tu}{GJ_0}
 \ll BT+B^2Tu .
$$
Thus the count, including exact resonances, is $\ll Y^{o(1)}(BH+B^2Hu)$.

Use [C038](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/164fccdb648ca44c5ed999afefe48a2c3bad34ad/research/factor-geometry/pass-038.md)'s bins, Cauchy in $l$ and smooth completion. The unit restriction on $l$ disappears along with its coefficient when enlarging the sum of squares; $m,m'$ remain units in the complete conic. For $m\ne m'$ the gcd summation gives its $R^{-1/2}$ saving irrespective of primality. Dyadically summing the new spacing estimate against $\min(1,R/(Yx))$ costs $\ll Y^{o(1)}(BH+B^2HR/Y)$ before this saving. Keep $m=m'$ as in C038 without it. With the $O(1/d)$ Fourier coefficients the squared divisor-weighted absolute sum of nonzero modes over $d\asymp R$, normalized by $(BL)^2$, is therefore
$$
 \ll Y^{o(1)}R^2(1+RB/Y)\left(\frac1{BR}+\frac{R^{-1/2}}Y\right).
$$
The four terms are $R/B,R^2/Y,R^{3/2}/Y,R^{5/2}B/Y^2$, all power saving. A cut $ml\le W$ also works: expand $1_{l\le\lfloor W/m\rfloor}$ on the $l$ interval by finite Fourier series with modulus $N>3L$ of order $L$, clipping the endpoint to the interval. Each centered frequency $v$ has coefficient $\ll(1+|v|)^{-1}$ uniformly in $m$ by the geometric sum, so absorb its rescaled coefficient into the $m$ weight and the twist into the $l$ weight, losing at most a log.

This proves a nonzero-mode bound only. The arithmetic mode, short Type I sums and transfer to actual prime $Q$ require separate estimates. This switch pools inputs and reverses which term is prime; it cannot be combined with B1 by treating the populations as identical.
