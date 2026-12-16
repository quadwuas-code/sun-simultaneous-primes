# A367: Modulo-four normalization and the actual residual supports

**R60 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [A366](pass-366.md). Separate classical comparisons; no new prescribed start.

## A1. Elementary audit of the dimension used at both ends

Check [A364](pass-364.md)–[A365](pass-365.md) on the same guarded squares, without using a prime distribution hypothesis for changing moduli. Write $\chi=\chi_{-4}$ and $L_0=\sum_{m\ge1}\chi(m)/m>0$. Bounded partial sums give $\sum_{m\le y}\chi(m)/m=L_0+O(1/y)$. Hence
$$
 \sum_{m\le y}\frac{\chi(m)\log m}{m}
 =\sum_{d\le y}\frac{\chi(d)\Lambda(d)}d\left(L_0+O(d/y)\right).
$$
The left is bounded by partial summation and the error is bounded by Chebyshev's estimate. Removing higher powers at bounded cost gives $\sum_{q\le y}\chi(q)\log q/q=O(1)$ over primes. A second partial summation gives $\sum_{y<q\le z}\chi(q)/q=O(1/\log y)$ uniformly for $z\ge y\ge2$.

At odd $q\nmid a_0$ the raw root count is $1+\chi(q)$; at $q\mid a_0$ its sole root is forbidden by the linear unit test. Elsewhere the root $k=-n$ can be lost only at $q\mid n+1$. Thus $g_q\le(1+\chi(q))/(q-1)$ and equality holds off $2n(n+1)$; $g_2=0$. By ordinary Mertens this proves both the fixed-mesh upper $dr/r$ and $\sum_{q\le y}g_q\log q\le\log y+O(1)$. For $y\ge e^{\eta U/16}$ with fixed $\eta>0$, the ramified and omitted exceptions above $y$ change the log product by $O(L/y)$, since there are $O(L)$ such prime divisors. Hence
$$
 \frac{G(y)}{G(z)}=\frac{\log z}{\log y}
 \left(1+O(1/\log y+L/y)\right),\qquad z\ge y.
$$
This justifies the square-specific mean and product normalization, not a bound on the middle inverse. In particular the character calculation is not used to certify the moving narrow $p$ interval; that still uses [A278](pass-278.md) under its original strip.

## A2. A residual repeat needs disjoint moving prime packets

Take [A366](pass-366.md)'s unmarked residual adverse copies in each [A363](pass-363.md) base cell $B$. Keep the entire unused favorable list $R_B^+$. Suppress any terminal root column now having at most $X^{.0032}$ such adverse copies at [A363](pass-363.md)'s absolute price again, charging only copies still present. Denote what remains by $L_B^-$. Thus [A365 (365.A2)](pass-365.md) holds with $L_B^-$ instead of $R_B^*$, without rerunning the injection, cell selection or activation.

At a true terminal prime $t$ set $b=p'a_1q'r'$ and $D_i=\Psi(u_i)/(bt)$. Each $D_i$ is a squarefree packet of ten primes: six companions, the center, the fourth prime and both linear primes. All exceed $X^{.090}$ eventually by [A352](pass-352.md) and [A303](pass-303.md). Since $bt\gg X^{.090+.090804+.104}z$, two distinct surviving adverse offsets in the same $B$ and at the same $t$, even on different terminal roots, have $(D_i,D_j)=1$. Otherwise the common part of their full products exceeds $X^{.317}$, contrary to A366. A layer is fixed in $B$, so distinct copies there really have distinct offsets. Each occupied adverse root column in $L_B^-$ therefore needs more than $10X^{.0032}$ distinct moving primes.

**Original count check.** In the unchanged [A364](pass-364.md) counts $C_t$ there can still be collisions. Summed over all $B,t$, the number of ordered distinct-copy pairs at one $t$ sharing a moving prime is $\ll\#E\,H X^{.52496+o(1)}$. Indeed the same large-gcd implication applies, and A366 counted by the ordered data $n,h,s,u$, before projecting to vertices. It covers the full true pool with bounded layer multiplicity; no pair at equal offset enters. This is an unweighted count, not an extra payment or a bound on disjoint packets.

**Mutual checks.** A2 checked A1's elementary convolution, local unit correction and product range. A1 checked A2's ten primes, common factor threshold, distinct offsets and ordered count. Internal checks only. Signed: sun_r60_a1 and sun_r60_a2.
