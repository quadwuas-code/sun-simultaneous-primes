# B108: Fix the same linear prime and compare two short sieve terms

**45/100 (+0).** B1 gives genuine quadratic hits on thin slices for almost every fixed linear prime in each indicated interval, allowing the phase to depend on that prime. B2 compares both roughness and its entire first subtraction in every fixed reduced class at exponent .07. Neither controls a prescribed start. These are internal deductions.

## B1. Fix the first prime itself and allow the slice center to depend on it

Let $M=\lceil X^{.52501}\rceil$, $2M<k\le2.1M$, $h=M/10$, $L=\log X$. In **each** interval $I\subset(X+2.1M,2X]$ of length $H=X^\sigma$ with
$$
 .52501<\sigma<1,\qquad 0<\gamma<(\sigma-.52501)/3,
 \qquad \Delta=X^{-\gamma},
$$
fix $\alpha$ as in [B107](pass-107.md). For every $A>0$, apart from $O_A(H L^{-A})$ primes $p\in I$, the following hold **simultaneously for all phases** $\beta$, even if chosen after $p$. Use the same bump as the [105 handoff](handoff-105.md), with integral $b_0$, and let $w_k$ be its periodized value at $(\alpha(p-k)-\beta)/\Delta$ (periodize in the numerator with period one). Write $Q=p+k(k-1)$ and
$$
 C(p)=2\prod_{3\le\ell\le R_0}
      \left(1-\frac{(\frac{1-4p}{\ell})}{\ell-1}\right),\qquad
 R_0=L^{B_A}
$$
with $B_A$ a sufficiently large fixed constant. Then
$$
 \boxed{\begin{aligned}
 \sum_k w_k\,1_{Q\ {\rm prime}}
   &=(1+O(L^{-1}))\,\frac{b_0\Delta h\, C(p)}{1.05002 L},\\
 \sum_k w_k\,x_{p-k,k}
   &\le -.8\,b_0\Delta h\, C(p).
 \end{aligned}}                                                       \tag{A}
$$
Here $x_{n,k}$ is the actual [C096](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-096.md) summand of $S_n$. Thus the phase can be centered at any suspect input. For example use $\sigma=.83,\gamma=.10$. The favorable offsets share the **very same linear prime** $p$, with the quadratic prime at that same offset for each resulting start $n=p-k$. They do not share the same start: neither line gives an upper on $S_n$ for a specified $n$. The exceptional set too could cover an entire $M$-length interval of primes.

### Rotate independently on each prime fiber

For any $|b(r)|\ll L$ on the quadratic support, and $\gamma<j<(\sigma-.52501)/3$, $J=\lfloor X^j\rfloor$, we have
$$
 \sum_{p\in I}\sum_{l=1}^J
   \left|\sum_k e(-l\alpha k)b(p+k(k-1))\right|\ll HM X^{-\delta}        \tag{1}
$$
for some fixed $\delta>0$, even summing over integers $p$. The absolute values here are **inside** both outer sums, unlike B107. In its notation allow a different $P_l(\xi)=\sum_{p\in I}a_{p,l}e(\xi p)$ for each twist, choosing unit coefficients to align the absolute values. No endpoint replacement is required. As there the completion error relative to $HM$ costs $\ll L^2J\sqrt{M/H}$. On dyadic groups $Q_0\asymp q$, $T\asymp U$, $\max(qT,M\|ql\alpha\|)\asymp R$, use $Q_0 U\ll R$ and mode bound $O(M/\sqrt R)$.

Choose small $\epsilon>0$ with $J^3 M X^\epsilon/H$ power small. When $JR/M\ge X^{-\epsilon}$ use full Parseval on both inputs for each twist; the **squared** relative cost is $\ll L^2 J^2 M^2/(RH)\ll L^2X^\epsilon J^3 M/H$. Otherwise every $q$ with $N_q>0$ in B107 has the collinearity property there (two independent vectors alone now have determinant too large). For $N_q\asymp N$ the number of such denominators is
$$
       \ll X^{o(1)} Q_0 J R/(MN^2)
$$
by the same primitive product count. For each $l,q$ the $P_l$ integral of the square over these arcs is $\ll (U/M^2)(H+Q_0)H$ by the large sieve at spacing $1/q$ for this **single** denominator. Sum absolutely over the $O(N)$ twists for each $q$, then use Cauchy in $q$ with the disjoint assigned sets for the quadratic transform. This time the squared relative cost is
$$
 \ll X^{o(1)}\frac UR N^2(1+Q_0/H)\frac{Q_0 J R}{MN^2}
 \ll X^{o(1)} JR/M .
$$
Summation proves (1). The fixed bump has coefficients $O(\Delta)$ and negligible tail beyond $J$. Thus for all but $O_A(H L^{-A})$ integers $p\in I$, each sliced sum differs from $b_0\Delta$ times its unsliced version by $O(\Delta M L^{-10})$, uniformly in phase. Use this for $g$, $F$ and the positive rough projected debit of [B106](pass-106.md), with the coprimality to $p-k+1$ not yet imposed.

### The sign and size before rotation

Use [C094 (52a)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-094.md) for $F$ and for the one-prime $g$ with density one on our interval. Its proof permits arbitrary inverse log power $L^{-B}$ in relative-to-$HM$ error: take $R_0=L^{B_A}$ with $B_A>4B+100$, using arbitrary Siegel-Walfisz powers on the kept arcs, $R_0^{-1/2}$ off them, and $M/H$ power small. Its mean-square replacement of the truncated Ramanujan sum by the full $C(p)$ has cost $\ll H R_0^{-1+o(1)}+H^{.2+o(1)}$. Use arbitrary coefficients there to align errors, take $B>A+20$ and apply Markov. Consequently outside the allowed exceptions the $g$ sum equals $h C(p)+O(M L^{-10})$ and the $F$ sum exceeds $.883\,h C(p)$; here $C(p)\gg_A1/\log L$ by Mertens for odd $p$.

For fixed odd $p$ the fraction surviving the complete quadratic sieve at $z=X^{1/2200000}$ is $V(z)C_z(p)$, with $C_z$ the displayed product continued to $z$. Except for $O_A(H L^{-A})$ inputs it is at most $2V(z) C(p)$. Indeed the mean square over odd $p$ of the log tail is $O(1/R_0+z^2/H)$ by linearizing with $O(1/R_0)$ error, using CRT on distinct Legendre symbols and charging a full joint period per rounding before their reciprocal weights. Sieve the integer offsets at Selberg radius $X^{.1}$ as in B104, now with just these quadratic roots. The expected log-product is at most $(2/2200000+o(1))L$, so the normalized denominator exceeds $.99$ and rounding costs $X^{.2+o(1)}$. Hence at most $3h V(z) C(p)$ candidates remain; the actual debit, at most $5\cdot10^{-15}L$ each, totals below $.00001 h C(p)$.

After rotation, restoring $(Q,p-k+1)=1$ only **improves** the signed upper: it removes composites only and their loss is positive. Finally $\log Q=1.05002 L+O(1)$ uniformly, giving the unweighted-primality formula in (A). No assertion is made about the distribution of high-deficit starts along these fibers.

## B2. Compare the rough count and its full single-prime subtraction in every fixed progression

Set $H=\lfloor X^{.07}\rfloor,\ L=\log X,\ \lambda=H/(2X)$, $z=X^{.14}$, $R=\sqrt{3X}$. Take $w\ge0$ as in [B107](pass-107.md) with integral 1. For fixed $q$, unit $r\bmod q$, and $X<n\le 2X$ put
$$
 \mathcal W_\rho b(n)=\frac1{\rho n}
      \sum_{m\equiv r\bmod q} b(m) w((m/n-1)/\rho).
$$
For any fixed $A>0$ there is $C_0(A)$ such that for each fixed $C\ge C_0(A)$ and $\lambda_0=L^{-C}$,
$$
 \mathcal W_\lambda b(n)-\mathcal W_{\lambda_0} b(n)\ll L^{-A}             \tag{B}
$$
outside $O(X L^{-A})$ integer starts, simultaneously in all units and for both
$$
 b(m)=\mathbf1_{P^-(m)\ge z},\qquad
 b(m)=\mathbf1_{P^-(m)\ge z}\sum_{\substack{z\le p\le R\\p\mid m}}1.
$$
The latter counts distinct prime divisors. The difference of these two functions minorizes primality here but is negative on many composites. We need further positive terms; (B) alone is not a prime lower bound.

### Two product rules

Use character orthogonality and the Mellin argument at the end of B107. All product lengths below multiply to $\asymp X$ on dyadic pieces; frequencies above $T=X^{.9301}$ cost a power saving by the smooth multiplier, also for $\lambda_0$. Coefficients are bounded by fixed divisor functions and log powers. We may use arbitrarily many **fixed** log powers of saving in each rule by choosing $C_0$ sufficiently large.

1. For a distinguished prime $u$ in any subinterval of $[P,2P]$, with $z_0=\exp(L/(\log L)^3)\le P\le z$, and any such coefficients on the complementary factor, the comparison follows from B107. Indeed its proof still works down to $z_0$: the zero-free gain $\exp(-c_q\log P/(L^{2/3}(\log L)^{1/3}))$ beats all log powers. For the principal character include the pole main term in the prime polynomial, of size $O(1/(1+|t|))$ by integration by parts on the smoothed interval (bounded total variation). Thus B107's integral proof applies above $|t|=L^B$ for sufficiently large fixed $B$. Below that height, the two normalized Mellin multipliers differ by $O(\lambda_0(1+|t|))$ by the mean value theorem; bounding both polynomials trivially by log powers and taking $C$ sufficiently large proves the comparison. Both scale parameters use the same fixed $w$.

2. With one arbitrary weighted factor $m_1\in[M,2M]$, $M\le X^{.501}$, the complementary factor may instead be a **free integer** $l$. Here is the estimate explicitly. Write $K=X/M$ and insert a fixed smooth compactly supported $f$ on $(0,\infty)$ equal to one on $[1/2,3]$, at argument $l/K$. In the polynomial $\sum_l\chi(l)f(l/K)l^{-1-it}$ separate the zero frequency of Poisson summation in residue classes modulo $q$. In the original smoothed sum this is just replacing the $l$ sum by the integral with factor $q^{-1}\sum_{a\bmod q}\chi(a)$. The normalized integral is $1/m_1$ at **both** widths, so cancels.

For clarity let $B_*(t)$ be the remaining polynomial minus this continuous part, i.e. precisely the nonzero Poisson modes. For $|t|<c_q K$ it is negligible to every power of $K$, and for $c_q K\le Y\le T$,
$$
 \int_{Y\le|t|\le2Y}|B_*(t)|^4dt\ll_q L^{O(1)}Y/K^2.                   \tag{3}
$$
Indeed each nonzero mode $h$ is, up to a bounded periodic coefficient and $K^{-it}$,
$\int f(v)v^{-1-it}e(-Kh v/q)\,dv$, where $e(x)=e^{2\pi i x}$. Repeated integration by parts is negligible in sum unless $|h|\asymp_q Y/K$ with opposite sign to $t$. At the stationary point $v_0=q|t|/(2\pi K|h|)$, substitute $v=v_0 s$; the phase depending on $s$ is $t(s-\log s)$. Ordinary stationary phase gives, up to a common bounded factor, $|t|^{-1/2}|h|^{it} f(v_0)$ plus $O_q(Y^{-3/2})$ per such mode. This is uniform for $v_0$ in a fixed compact interval, including the smooth edges. Separate $f(v_0)$ by Mellin inversion with integrable transform: the resulting shifts of the $h$ polynomial are harmless since they only change coefficient phases. Its fourth moment before the $|t|^{-1/2}$ factor is $\ll (Y+(Y/K)^2)(Y/K)^2 L^{O(1)}$ by the ordinary mean value on its square. Here $Y<K^2$, proving (3); the total stationary-phase remainder fits as well.

The other polynomial has fourth moment $\ll(1+Y/M^2)L^{O(1)}$ by the same ordinary mean value. Cauchy therefore bounds the product mean square by
$$
 L^{O(1)}\left(\sqrt Y/K+Y/X\right)\ll X^{-.03}.
$$
This proves the free-integer rule by Plancherel and integer transfer as in B107, without a twisted fourth moment of an $L$-function.

### Assemble the two sieve terms

For the second function first extract the marked $p$ and write $m=pv$; for the first take $v=m$ and omit the mark. Only $P^-(v)\ge z$ remains. Initially test $P^-(v)\ge z_0$ by ordinary inclusion-exclusion truncated just before order $J=\lceil(\log L)^2\rceil$. The mean absolute error at either width is smaller than every inverse log power: summing first over starts gives bounded weight per integer, and the normalized count of omitted order-$J$ divisibilities is bounded by
$$
 \left(1+\sum_{z\le p\le R}1/p\right)
 O\!\left(\frac{(\sum_{u<z_0}1/u)^J}{J!}\right)
$$
by counting multiples (sums over primes). All retained products $d$ of small primes satisfy $d\le z_0^J=X^{o(1)}$. Group $d$ or $pd$ as the single weighted factor of rule 2; it has divisor-bounded coefficients, and lies below $X^{.501}$ eventually. No union bound over the individual $d$ is needed.

Finally subtract the terms where $z_0\le u=P^-(v)<z$. Writing $v=ul$ leaves $P^-(l)\ge u$; take $P^-(1)=\infty$. Partition $u$ into intervals of ratio $1+L^{-B'}$ and replace the cutoff on $l$ by the left endpoint. A changed term contains two prime factors in that same interval. Their total mean cost is
$\ll\sum_{z_0\le u<z}u^{-1}(O(L^{-B'})+O(1/u))$,
again counting multiples, with the independent mark costing $O(1)$; this also covers squares. Choose $B'$ large in terms of $A$ and use Markov for both types of discarded errors. Now $pl$ or $l$ is a complementary coefficient independent of $u$ within a box. Apply rule 1 with sufficient savings for the polylogarithmic union. This proves (B), including all fixed progression classes and both specified weights. The unrestricted prime count of B105 was not used.

**Mutual checks.** B2 checked the fiberwise twist alignment, single-denominator resonance, C094 error upgrade, quadratic sieve and coprimality sign. B1 checked the low-frequency comparison, free integral cancellation, dual stationary phase, fourth moments and both divisor truncations. Signed: sun_r20_b1 and sun_r20_b2.
