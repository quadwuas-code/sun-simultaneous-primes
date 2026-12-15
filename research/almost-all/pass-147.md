# A147: Stationary prime-power averages and two-scale quadratic replacement

## A1. Average the prime-power stationary cubic before taking an absolute maximum

Take [A143 (1a)](pass-143.md)'s $g_q$, with only primitive additive frequencies on $\mathbb Z/q$, and normalized unit-group coefficients $b_q(\chi)$ of $g_q(P(z))$. A nonzero coefficient still requires $q=cd$ with $c$ the rational conductor, $d$ squarefree and $(c,d)=1$. Write
$$
 c=s t,\qquad t=\prod_{p^j\parallel c,\ j\ge3}p^j.
$$
Then $s$ is cube-free, and
$$
 \boxed{\displaystyle
 |b_q(\chi)|\ll_\epsilon q^\epsilon\,d^{-1}s^{-1/2}t^{-2/7}\|g_q\|_2.}     \tag{1a}
$$
In particular the active conductor gives at least $c^{-2/7}$ up to divisor losses. This improves the $c^{-1/9}$ sufficient on complete periods. Here $\|\cdot\|_2$ is for the uniform probability measure, not counting measure.

At $p^j$, $j\ge2$, put $m=\lfloor j/2\rfloor$. The subgroup character on $1+p^{j-m}(x+iy)$ is $e((A x+B y)/p^m)$ with at least one coefficient a unit modulo $p$. For fixed $u=P(z)$ the fiber average
$$
 F(u)=\mathbb E_{r\bmod p^j}\chi(u-r^2+ir)
$$
uses zero extension. Averaging $r\mapsto r+p^{j-m}v$ as in A143 gives
$$
 |F(u)|\le p^{-m}R(u),\qquad
 R(u)=\#\{r\bmod p^m: 2Ar^3+Br^2+Ar+(B-2Ar)u=0\bmod p^m\}.
$$
The cubic has a unit coefficient for every $u$: use the quadratic coefficient when $B$ is a unit, the cubic one when $A$ and $2$ are units, and the linear one otherwise. Hence $\max_u R(u)\le3p^{m-\lceil m/3\rceil}$ by A143's interpolation.

The new point is the **first** moment, including where the coefficient of $u$ degenerates. Counting the linear congruence for fixed $r$ gives
$$
 \mathbb E_u R(u)\le\mathbb E_{r\bmod p^m}\gcd(B-2Ar,p^m)\le1+2m .
$$
If $p\mid A$ then $B$ is a unit. Otherwise for each $1\le i\le m$ the probability that $p^i\mid B-2Ar$ is at most $2p^{-i}$, also at two. Expand the gcd as a sum of totients. It follows that
$$
 \mathbb E_u |F(u)|^2
   \le 3(1+2m)p^{-m-\lceil m/3\rceil}.
$$
Cauchy in $u$ costs only a further inverse unit fraction, bounded absolutely per prime. For $j=2$ this gives $O(p^{-1})$. For $j\ge3$, $(m+\lceil m/3\rceil)/2\ge2j/7$ since $j\le2m+1$ and $7\lceil m/3\rceil\ge m+4$. Use A143's prime estimate on the other active primes and its $O(1/p)$ on the principal primes. The local primitive additive subspaces tensor by CRT, so their functional norms multiply even on a nonproduct input. Absorb the constants and $(1+2m)^{1/2}$ factors by $q^\epsilon$. This proves (1a).

### A frozen estimate on the new dyads

Let $Q\le q<2Q$ lie in the additional band of [handoff 145](handoff-145.md), allowing clipped endpoints. On any pair of squares as in [A146](pass-146.md), sides $H_1=Y^{-.0125}\sqrt D,\ H_2=Y^{-.0125}\sqrt{Y/D}$, form
$$
 M(a,b)=\sum_q1_{(q,N(ab))=1}g_q(P(ab)).
$$
For these **fixed** inputs we have
$$
 \boxed{\displaystyle
 \frac{\|M\|_{\rm op}}{H_1H_2}\ll Y^{-.001}
                         \left(\sum_q\|g_q\|_2^2\right)^{1/2}.}           \tag{1b}
$$
Indeed expand on Gaussian units and fix $d$. Split $c$ into $O(1)$ dyads $C\asymp Q/d$. Both sides are $\ge2C$ for large $Y$. By A146 (1b) and its last power checks the cluster square root costs $\ll L^{1/2} C^{1/4} Y^{.0005}$, where $L=\log Y$. Apply (1a) with $s^{-1/2}t^{-2/7}\le c^{-2/7}$ to get, after summing $d$,
$$
 \ll_\epsilon Q^{\epsilon-1/28}Y^{.0005}
   \sum_{d\le 2Q}d^{-27/28}
       \left(\sum_{q:d\mid q}\|g_q\|_2^2\right)^{1/2}
 \ll_\epsilon Q^{2\epsilon-1/28}Y^{.0005}
       \left(\sum_q\|g_q\|_2^2\right)^{1/2}.
$$
Here $L^{1/2}$ is absorbed by adjusting $\epsilon$, then Cauchy and the divisor bound pay the sum. Since $Q\gg Y^{.052}$ this gives (1b) with room for sufficiently small $\epsilon$. The estimate is not yet for $g_{q,T}$ varying across a tile, and the nonunit discrepancy on the actual norm-rough vertices still needs a separate estimate.

## A2. Difference first, localize second: a two-scale quadratic replacement

Let $\mathcal N$ be any $N$ consecutive starts in $(X,2X]$, $I$ any $H$ consecutive offsets in $[K,2K]$, $H\le K\le X$, $Y=X+K^2$. Assume for fixed $\epsilon>0$
$$
           H\min(H,N/K)\ \ge\ Y^{5/8+\epsilon}.                      \tag{2}
$$
For any one-bounded $g$, $L=\log X$, and any fixed $J$, taking $z=L^B$ with $B$ sufficiently large, we get
$$
 \boxed{\displaystyle
 \sum_{n\in\mathcal N}\left|\sum_{k\in I}
       g(n+k)(\Theta-C_z)(n+k^2)\right|\ll_{J,\epsilon,B} NH L^{-J}.} \tag{3}
$$
The same bound holds with error $NH\exp(-L^c)$ for some $c=c(\epsilon)>0$ if we instead use $z=\exp(L^{.08})$ and **retain** the full level-$z$ exceptional correction of [Teräväinen v2, Theorem 1.1](https://arxiv.org/pdf/2610.03707v2#page=2). This is still an internal deduction using a preprint. For $H\asymp K$, the available uniformity length is now essentially $\min(K^2,N)$, not $\min(K,N/K)^2$. In particular (3) covers every fixed $5/16<\log_X K<4/5$ on $N\asymp X$, uniformly away from the endpoints.

### Two long differences and only then a short slab

Take $F=(\Lambda-\text{model})/(20L)$ on $[Y/2,10Y]$, zero elsewhere, with $\Lambda$ von Mangoldt. It is one-bounded there. Proper powers cost $O(H\sqrt Y L^2)$ absolutely by counting separately at each $k$, negligible since $N\ge Y^{5/8+\epsilon}$. Suppose the normalized correlation with some one-bounded $f(n)g(n+k)$ has magnitude at least $\delta$; take $\delta=L^{-J-3}$ or $\delta=\exp(-2L^c)$. Put $g$ to zero off the sum interval $\mathcal P=\mathcal N+I$, of size at most $2N$ by (2).

Cauchy in $n$, extending the nonnegative squares to all $n$, gives after opening and putting $p=n+k$, $u=k'-k$, $d(k)=k^2-k$,
$$
 \delta^2NH^2\le
 \sum_{|u|<H,\ p\in\mathcal P}g(p)\overline{g(p+u)}
       \sum_{k,k+u\in I}F(p+d(k))\overline{F(p+d(k+u)+u)} .
$$
Here and below all masks are zero-extended. Cauchy in $(u,p)$, **retaining** $p\in\mathcal P$, then opening with $v=k''-k$ gives a sum $\gg\delta^4 NH^3$ over $u,v\in[-H,H]$, $k,k+u,k+v,k+u+v\in I$ and $y\in\mathcal P+d(k)$. Its four $F$ arguments are
$$
 y,\quad y+2uk+u^2,\quad y+2vk+v^2-v,\quad
 y+2(u+v)k+(u+v)^2-v ,
$$
with the middle two conjugated.

Only now split $k$ into slabs $b+[1,R]$, $R=\lfloor\delta^{10}\min(H,N/K)\rfloor$. For each $(u,v)$ keep slabs entirely inside the fourfold offset intersection: the cost is $O(R/H)$ relative to $NH^3$. Freeze the $y$ range at $\mathcal P+d(b)$ with relative cost $O(KR/N)$ by endpoint displacement. Both are $O(\delta^{10})$. Consequently some **one** slab has a fraction $\gg\delta^4$ of all pairs $(u,v)$ with the absolute sum over $y$ of the averaged product $\gg\delta^4 N$. Zero and coincident slopes cost $O(1/H)$ in this fraction.

Use [KKL v3, Lemma 4.4](https://arxiv.org/pdf/2407.08636v3#page=27) with $M=\lfloor\delta^{50}R\rfloor$, small enough at density $\gg\delta^4$ for three slopes. Target the stationary function $F_0=F1_{\mathcal P+d(b)}$ by shearing by another slope to make that one stationary instead. Indeed absorb the large constants separately in the three other functions and restrict each translated support to the common range of $y$ enlarged by $O(HR)=O(N)$. After the shear the target is still the **same function** for all $(u,v)$, only now on a nonzero slope. The resulting difference directions, up to signs, are
$$
           2u[\pm M],\quad 2v[\pm M],\quad 2(u+v)[\pm M].
$$
Thus the unnormalized three-direction box eighth powers of $F_0$ average $\gg\delta^{O(1)}N$ over all pairs by positivity. The exchanged order of differencing and partitioning is essential: $H$ can be much larger than $M$.

### Concatenate with the gcd argument reversed

Apply [KKL, Corollary 2.1](https://arxiv.org/pdf/2407.08636v3#page=13) with eight summands, one-dimensional support of length $O(N)$ and bounded enlargement since $HM\le N$. This gives a fixed-degree box power averaging $\gg\delta^{O(1)}N$; each direction sums eight independent-index copies of one of the preceding types. In contrast to [C125 (114a)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/feff42550b8980491e49de2f56d79f23d0d41550/research/factor-geometry/pass-125.md), the slopes range farther than the shift parameters. Write $\mu$ for the law of the difference of two independent draws in any one concatenated direction. We have
$$
                   \mathbb E\mu(0)\ll (HM)^{-1}.
$$
Indeed, after removing the common factor two this is the probability $\sum_{i=1}^8 a_i m_i=0$ for independent slopes with atom bound $O(1/H)$ and size $O(H)$, and independent triangular differences with atom bound $O(1/M)$ and size $\le2M$. Condition on the **differences**. If $Q=\max|m_i|>0$, $e=\gcd_i|m_i|$, reduce modulo $Q$ omitting one maximal index. Each remaining slope has atoms $O(1/Q)$ there since $M\le H$; the image has size $Q/e$. Hence the necessary congruence costs $O(e/Q)$, the last slope then $O(1/H)$. On $Q\asymp W$ summing $e/Q$ over vectors costs $\ll W^{-1}\sum_{j\le 2W} j(O(W/j))^8\ll W^7$. Weight by $O(M^{-8})$ and sum dyadically. All differences zero cost $O(M^{-8})\ll1/(HM)$ because $M\ge Y^{1/8+\epsilon-o(1)}$ by (2) and $H\le\sqrt Y$.

By Markov and the union bound retain a large box where every $\mu(0)\ll\delta^{-O(1)}/(HM)$, since every box power is $O(N)$. Set $D=HM$. Partition the target interval into blocks of $D$ sites, padding the final block. All shifts are $O(D)$, so only $O(N/D)$ vertex assignments occur (constants depend on the fixed degree $s$). For each assignment expand the shift probabilities by Fourier inversion. Their transforms are nonnegative with integral $\mu(0)$, and each phase is absorbed by the base and a singleton vertex. Unrestricted integer Gowers Cauchy-Schwarz thus bounds this assignment by
$$
 \delta^{-O(1)}D^{-s}\,O(D^{s+1})\,
       \max_J\|F_0\|_{U^s(J)}^{2^s},
$$
where $J$ runs over the padded blocks with interval-normalized norms. The maximum is $\ll L$ times the corresponding maximum for the uncut model discrepancy divided by $20L$: restriction to any subinterval costs $O(L)$ by Fourier expansion on a cyclic group of size $\asymp_s D$ without wrap, and modulation preserves the norm. The padded blocks stay within $[Y/2,10Y]$ for large $X$: $b\in[K-1,2K]$, the translation is $d(b)$, and $D=o(Y)$. The translated blocks lie at scale $\asymp Y$ and $D\ge Y^{5/8+\epsilon/2}$, $D\le\delta^{60}N$. Thus Teräväinen applies, with margin for constants. At logarithmic level take $B$ large after the fixed losses and use Siegel as in [A146](pass-146.md). At stretched level retain the correction, and take $c$ positive below both $.08$ and the theorem's fixed stretched exponent. In either case the sum over assignments contradicts the lower. This proves (3).

As in [A146](pass-146.md), normalized additive characters allow any fixed class restriction without further cost. The estimate gives **no** corresponding estimate for genuine linear primes in short progressions inside every $\mathcal N$. That is a separate step, as is the infinite product on such localized starts.

**Cross-lane checks.** [C146 (155)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c75bd5375f29ea9d68329003aa35ef052f44f96b/research/factor-geometry/pass-146.md) tests a rapidly moving archimedean phase on a signed composite vector. A1 controls rational Gaussian coefficients; it does not interpolate that phase at no cost. [B146 (1)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/76b4612d53491bd2d71672a201074b79e755eb2e/research/pointwise-sieve/pass-146.md) requires the split on a fixed start and the actual hidden cofactor. Neither averaging over starts in (3) nor controlling the quadratic prime indicator estimates those cofactor signs.

**Mutual checks.** A2 checked the stationary cubic including two, the totient first moment, the exponent at $j=7$ and the fixed-$d$ sum. A1 checked the two differencing identities including the last $-v$, the common slab and shear (absolute value after summing in $y$), the eight-fold concatenation, reversed gcd bound, zero vector, Fourier inversion and padded blocks. Signed: sun_r28_a1 and sun_r28_a2.

**Milestone 50/100 (+0).** A1 has a power saving for frozen inputs, not yet the full rational band. A2 extends the replacement step as an internal preprint deduction, not by itself the pair count for every such interval, let alone every start.
