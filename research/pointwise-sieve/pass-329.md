# B329: Thin signed rectangles and the whole three-large-prime sector

**R56 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 320](handoff-320.md). Separate classical tests; no cross-credit.

## B1. A power overrun must recur in almost every thin two-angle rectangle

Keep [B328 (282)](pass-328.md)'s actual surviving $M$. Write $S=\sum M_{\chi,\psi}$, $\delta=X^{-.232}$ and $I_a=[a,a+\delta)$ modulo one. Choose $r,s$ independently and uniformly in the CRT units, $a,b$ independently uniform in turns. These indices **only locate a rectangle in a fixed array**, not a new slope, row, or prime input. Let
\[
 Z=\sum_{\langle\chi(r)\rangle\in I_a,\ \langle\psi(s)\rangle\in I_b}
                                    M_{\chi,\psi}.
\]
Then
\[
 \mathbb E|\delta^{-2}Z-S|^2\ll X^{-.00329+o(1)}.                  \tag{284}
\]
Except on a fraction $\ll X^{-.00069+o(1)}$, the signed scaled sum agrees with the full sum within $X^{-.00130}$ and there are at most $X^{.428+o(1)}$ pairs in the rectangle. Hence the one-sided upper on $\Re S$ is equivalent, up to subpowers, to the unscaled price $\Re Z\ll X^{-.464-s_*+o(1)}$ on at least half the rectangles in this measure. In fact for sufficiency any fraction $\ge X^{-.0006}$ works. Neither an arbitrary chosen rectangle nor an unsigned estimate is asserted to meet this price.

**Proof.** With $m=\varphi(P)$ and $j\ne0$ write $g(j)$ for the kernel size of the $j$th power on the character group. By cyclicity at each prime and [B269](pass-269.md)'s original modulus deletions,
\[
 g(j)=\prod_{p\mid P}(|j|,p-1)
       \ \le\ X^\kappa (|j|,m),\qquad \kappa=.001/\lceil1/\epsilon\rceil^2<10^{-8}.
\]
Here the gcd of the two local orders is $\le X^\kappa$ in the pair shape, and the singleton needs no extra factor. If $c_j$ are the Fourier coefficients of $\delta^{-1}1_{I_0}$, $c_0=1$ and $|c_j|\le\min(1,1/(\delta|j|))$. Thus
\[
 R=\sum_{j\ne0}|c_j|^2g(j)\ll X^{\kappa+o(1)}\delta^{-1}
\]
by dyadic summation and $\sum_{j\le J}(j,m)\le J\tau(m)$.

Apply Parseval in the two continuous origins $a,b$ first; this handles the hard edges without pointwise Fourier inversion. The $(0,0)$ term cancels. At $(j,0)$, orthogonality over $r$ groups $\sum_\psi M_{\chi,\psi}$ by equal $\chi^j$, with at most $g(j)$ entries per fiber. Cauchy and (282) cost at most $R X^{-.2353+o(1)}$ over this axis, likewise for the other. For $jk\ne0$ the two independent unit averages cost at most $g(j)g(k)$ times [B320 (266)](pass-320.md)'s energy, which only decreased under the common mask. Thus the combined squared error is
$\ll X^{o(1)}(2R X^{-.2353}+R^2 X^{-.4921})$,
proving (284). Chebyshev gives the exception stated. Units of order below $\delta^{-1}$ have proportion $\ll X^{\kappa+o(1)}/(\delta m)$ by the same cyclic count over divisors of $m$. At every other unit there are at most $2\delta m$ characters per interval, proving the size bound since $P\le X^{.446+o(1)}$.

The average signed contrast is controlled at the **target** precision, but its unknown common level is not. In particular applying (266) to an individual rectangle by size alone gives only $X^{-.03205+o(1)}$ **before** the factor $\delta^{-2}$, not the required unscaled power. No credit from (280) is added to (284).

## B2. Double intersections reverse the sign: pay all three-large-prime products

Take **every** $d=p_1p_2p_3\le X^{1.109}$ with distinct prime factors of exponents $x_i>.3505$. The contribution to [B307 (241)](pass-307.md) on the same eligible small kernels is eventually
\[
                        \le .000000126 .                           \tag{285}
\]
These products lie strictly above $X^{1.0515}$ and are disjoint from all three priced sectors and both packets. Each $x_i<.408$ and every pair sum is below $.7585$. Use [B327](pass-327.md)'s $B=U+D$ and $c$. Define
\[
 C(a,b)=c\int_{\substack{.8905<h\le.8907\\ .504<h-a\le.540}}
             \frac{2-h+a}{(2-h)(h-a-b)}\,dh,\qquad
 F=-S+\sum_i B(x_i)-\sum_{i\ne j} C(x_i,x_j).
\]
With unordered products but **ordered** intersections the requested sum is
$\sum_d F(I_d-f_dT_1)+o(1)$, since $\mu(d)=-1$.

Indeed expand $F_*(d)$ of B307 at the three indicators. No full label can divide $d$; a two-factor label needs a prime mark above $.504$, and $d$ exceeds every three-factor label. Two changes at once are possible only on a three-factor label with one distinguished prime of exponent $a$ and another of exponent $b$ in the composite mark; they cannot both belong to that mark since their sum exceeds $.540$. The coefficient change from these two indicators is negative, weighted by the remaining factor of exponent $h-a-b\in(.132,.1897)$. Summing it by [B306](pass-306.md) gives $-C(a,b)$; a second eligible orientation must be counted separately.

For [B295](pass-295.md)'s deletion correction on this coefficient, the absolute pair error $\Delta_{ij}$ is uniformly bounded with $\sum_{p_i,p_j}f_{p_i}f_{p_j}\Delta_{ij}\ll X^{-.002+o(1)}$ by counting each removed label with its roles. Summing absolute centered factors over the third prime costs a bounded amount per site. Expand the other two factors in absolute majorants $1_{p\mid Q}+f_p$; [B261 (159)](pass-261.md) on **pairs** and singletons pays the error by the stated proper depths and bounded grouped coefficients. The singles use B327 unchanged. All uniform errors and removing $1/v(d)$ are summable by bounded physical divisor counts in the bands. Expand $T_d$ now: the proper terms are paid by the same pair and singleton tests and sum to $-f_d T_1$ in aggregate. No estimate at the triple level has been assumed.

**Sign and edge.** We have $U(a)<.000024$ by using $.036$ for the full width and lower denominators $1.1093,.096,.3505$; $D(a)<.000046$ by the upper numerator $1.496\log(.540/.0464-1)-2$ and lower denominators $1.1093,.504$. Every $C(a,b)<.0001691$ using $h-a-b>.132$. For any $a\in[.3507,.3865]$ its two outgoing terms each exceed $.0001147$ using the full $.0002$ width, lower numerator $1.46$ and upper denominators $1.1095,.1897$. Thus $F<0$ there, even ignoring the other four intersections. Use [B294](pass-294.md)'s log bounds and $1.781<e^\gamma<1.782$ for these inequalities.

Otherwise at least two primes lie in $(.3505,.3507)$ in exponent, since two above $.3865$ are impossible. For an upper, pay their possible **positive** actual terms by marking such a pair. At most three other primes in the band occur on any such site since $\log_X Q=2+o(1)$. The pair AP estimate bounds this cost by
$.000210\cdot3\log^2(.3507/.3505)/2+o(1)$.
Over the entire sector the harmonic sum of $f_d$ is at most
$.0575^3/(36\cdot.3505^3)+o(1)<.00012265$
by the simplex volume after subtracting $.3505$ from each exponent and dividing by $3!$. The adverse model therefore costs at most
$(.00000404+6\cdot.0001691)\cdot.00012265+o(1)$.
Together these prices are below $.00000012504$ before vanishing errors, proving (285). With [B328 (283)](pass-328.md) this leaves $.000004582$ sufficient on the remaining signed B325 core. This is not an upper on that remainder.

**Mutual checks.** B2 checked B1's two origins, power-map kernels, exceptional measure and signed scaling. B1 checked B2's ordered double intersections, proper-depth corrections, edge count and numerical upper. Internal checks only. Signed: sun_r56_b1 and sun_r56_b2.
