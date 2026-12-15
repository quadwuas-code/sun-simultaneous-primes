# C049: A larger direct strip from the short-factor frequencies

**55/100 (+0).** We use the [C035](pass-035.md) moving high-half switch. [C047](pass-047.md) paid its true oriented conditional errors through $Y^{.019}$ for $q_1\le Y^{.38}$. We now reach $Y^{.038}$ on the **narrower** strip $q_1\le Y^{.30}$. As before this means arbitrary fixed log savings on the divisor-weighted shift mean absolute errors, not a pointwise level.

## C1. Removing the old norm restrictions

Continue C047's modification of [GMMP, arXiv:2610.41356v1](https://arxiv.org/pdf/2610.41356v1), §§7–8, not a direct invocation with their stock parameters. Use their $X\asymp Y^2,\ H=2Y$, and shorter prime $q_1$ at scale $X^{.10}\ll N\ll X^{.15}$, hence $n_0=1$ off the first diagonal. Take
$$
 q\le Y^{.038}\le X^{.0191},\quad R_0=X^{.078},\quad L=qR_0\le X^{.0971}.
$$
Here $q$ is the squarefree divisor on the $p$ side; $L$ is only a frequency cutoff. Use exactly the twisted weights of C047, at fixed $j\bmod q$ with conjugation in second copies. For the model the reduced frequencies $\theta=\alpha/r$ have $r\le L$, coefficients $A(\theta)\ll X^{o(1)}/\sqrt r$ before the smooth weight and phases $e(-\theta K)$. Thus $\sum|A|^2\ll X^{o(1)}L$ and $\sum|A|\ll X^{o(1)}L^{3/2}$. All following bounds permit subpowers. The new parameters violate the old sufficient tests $R_0^{5/2}\ll N$ and $L^2\ll N$, so we prove the required norms again.

**First diagonal.** For $b_Q=\sum_{h\le H}\gamma_h\sigma_0^{[j]}(Q-h)$ replace $w_X(Q-h)$ by $w_X(Q)$ at a cost $\ll H^2 X^{-3/2}L^{3/2}$ per $Q$, by the derivative bound. This has squared sum $o(H^2)$ by a power. By the additive large sieve in dual form on $Q$ and then ordinary form on $h$, exploiting the $L^{-2}$ spacing,
$$
 \sum_Q |b_Q|^2
 \ll H^2+X^{-1}(X+L^2)\max |A|^2(H+L^2)\sum_{h\le H}|\gamma_h|^2
 \ll H^2 .
$$
The actual diagonal still costs $\ll H^2+H\sqrt X$. This suffices for (8.1).

**Mixed terms.** Write $u=n_2 K_1-n_1 K_2$, $|u|\le4U$, $U=HN$, with distinct primes $n_1,n_2\asymp N$. For $K_1=x^2$ and $K_2$ the model, at fixed $u$ there are $O(\sqrt X/N)$ possible positive roots, by reduction modulo $n_1$. Apply Cauchy there and sum over $u$, then interchange the sums. At fixed $x$ each $K_2$ occurs at most once on an interval of length $O(H)$. The dual large sieve on that interval gives model squared sum $\ll X^{-1}(H+L^2)L$. Thus
$$
 \sum_{|u|\le4U}|Q_{1,0}(u)|^2
 \ll (\sqrt X/N)\sqrt X\, X^{-1}(H+L^2)L\ll H,
$$
since $L\ll N$. The other mixed term follows by reversing labels.

**Model-model term.** Parameterize the line by $K_i=n_i m+c_i$ and expand both models. The smooth product has size $\ll X^{-1}$ and length $O(X/N)$ in $m$, with the usual scaled smoothness. Poisson leaves only
$$
 n_1\theta_1-n_2\theta_2\in\mathbb Z,
$$
since a nonintegral frequency has distance at least $L^{-2}$ from an integer, with $X/N\gg L^2$ by a power. All discarded terms after both expansions are smaller than any inverse power by integration by parts. As $n_i$ are primes $>L$, the denominators must coincide, say $r$, and $\alpha_1\equiv n_2\overline n_1\alpha_2\bmod r$. The remaining phase is $e_r(-\alpha_2\overline n_1 u)$; the integral factor is common to all frequencies at each $u$ and is $O(X^{o(1)}/N)$. The new frequencies are distinct modulo one and separated by $L^{-2}$, with coefficient square sum $\ll\sum_{r\le L}\varphi(r)/r^2\ll X^{o(1)}$. Therefore
$$
 \sum_{|u|\le4U}|Q_{0,0}(u)|^2\ll (U+L^2)/N^2\ll H .
$$
The purely quadratic term uses the same untwisted majorant as in C047. This gives all four bounds needed for the second diagonal and the large-conductor treatment.

### Closing the comparison on this strip

In C047 take the $h_1$ majorant width $U/X^{.0784}\gg H$, auxiliary threshold $D=X^{.079}N$, and $\epsilon=.0001$. Then $V_0\ll N^2H^2/X^{.0784}$, and $N^4H+N^3H^2/D\ll N^2H^2/R_0$ suffices for large conductors. On small conductors $Td\ll D$, $X^\epsilon TdNL=o(U)$ and $X^\epsilon qd=o(\sqrt X)$. The dual difference budget ratio to $N$ is $\ll X^{.0002+2(.0191)+2(.079)+.30-.50}=X^{-.0036}$ and the final nonzero contribution divided by $N^2H^2$ is $\ll X^{.0002+2(.0191)+.079+.30-.50}=X^{-.0826}$. Zero modes are as in C047. The resulting $R_0^{-1/4}\asymp Y^{-.039}$ absorbs summation over $q$.

After Fourier recombination [C044](pass-044.md)'s arithmetic calculation needs one change. For character conductors $v\asymp V\le Y^{.038}R_0\ll Y^{.194}$ on dyadic pieces $B\asymp q_1\gg Y^{.20},\ B'\asymp Y^2/B$, retain the factor $v^{-1/2+o(1)}$ **through** Cauchy and the two primitive large sieves. The bound relative to $Y$ is, up to fixed log powers,
$$
 V^{-1/2+o(1)}
 (1+V^2/B)^{1/2}(1+V^2/B')^{1/2}
 \ll V^{-1/2+o(1)}+Y^{-.003+o(1)}.
$$
This saves arbitrary log powers above a sufficiently large log threshold; below use C044's Siegel–Walfisz argument as before. The product variables are units, $R_0^4/Y$ is power-small, and freezing costs $\ll Y^{.038+o(1)} (Y^{.038}R_0)^{3/2}$ per shift summed over the moduli, power-small relative to $Y$. Thus the same smoothing and conditional local factors apply.

**Price paid.** On $q_1\le Y^{.30}$ the sum of the absolute values of the genuine $\xi_q(n)(T_q-g_n(q)T_1)$ **restricted to this shape in both counts**, for $Y^{.019}<q\le Y^{.038}$, is $o(W_A)$ outside $o(Y)$ inputs. By subtraction across cuts keep the C047 levels $.019,.0058$ on the next two disjoint strips ending at exponents $.38,.46$ and [C048](pass-048.md)'s $.0029$ above that. A combined signed upper $\le .010 W_A$ from those respective endpoints through $n^{.4}$ is still open.

## C2. A majority alternative on each of three matched samples

For each fixed $a$ in the table split the switch into low $q_1\le Y^a$ and high $q_1>Y^a$. Let $\zeta_L$ be the low level in the table divided by 1,000 and $\zeta_H=.0029/1000$. A prime share on side $i$ means $T_p^i/T_{\rm rough}^i$ there, with $P^-(p)\ge Y^{\zeta_i}$ in the denominator. The two sides therefore **do not** have the same roughness cutoff. Use the above theorem, [C047](pass-047.md) and [C048](pass-048.md), subtracting from the full shape for the high-side level.

For every fixed class modulo a fixed squarefree integer and every fixed macroscopic subinterval of $(Y,2Y]$, the limsup fraction with **both** $P_2(.20)\le .002W_A$ and low prime share $\le K\zeta_L$ is below the last entry in the corresponding row.

| $a$ | low level | $K$ | $M_L^+$ | $M_H^+$ | high price $P$ | fraction below |
|---:|---:|---:|---:|---:|---:|---:|
| .30 | .038 | 3 | .1127 | .1323 | .0765 | .493 |
| .38 | .019 | 7 | .1695 | .0755 | .0434 | .497 |
| .46 | .0058 | 8.3 | .2075 | .0375 | .02145 | .482 |

Here $M_i^+$ are strict upper bounds for [C043](pass-043.md)'s actual leading constants, using the C035 upper sum separately on $[.20,a]$ and $[a,.666]$ with 10,000 cells on each. For ordinary inputs outside $o(Y)$ exceptions the two [C045](pass-045.md) rough estimates give
$$
 \frac{T^i_{\rm rough}}{W_A}\le \frac{1.0001\cdot .08\,M_i^+}{\zeta_i}.
$$
On the joint failure and low-lag event in question this forces
$$
 T_p^H/W_A>\delta=.1824-1.0001\cdot.08\,M_L^+K,
 \qquad T_p^H/T^H_{\rm rough}>14.4\zeta_H .
$$
Indeed the respective $\delta$ values are $.1553492952,.087470508,.044606222$, and $\delta/(1.0001\cdot .08 M_H^+)>14.4$ in each case. This part is a **same-input** implication.

For the sizes of these events apply C048's locally normalized **pooled** estimate only to $q_1>Y^a$, with the same $W_A$. In its 200-cell upper price take $w,W$ between $.667$ and $1-a/2$ and replace $.20$ in the cell logarithm by $a$. The same endpoint fringe convention applies. The price is thus bounded by
$$
 \sum_{\rm cells}\frac{.16}{.56145 D}
 (W-w)\frac{\log((2-w-a)(2-2w)/(a w))}{w(2-W)},\qquad
 D=\min(.5,(2-W)/2.5)-.0001.
$$
The sums are $.07646783,.04336906,.02144148$ to rounding, below $P$. C048's local normalization in probability followed by the positive first-moment inequality gives limsup at most $P/\delta$, strictly below the tabulated fractions.

Consequently for each cut **separately**, a majority of inputs in these fixed classes and intervals have either the stated P2 success or low-strip prime enrichment. This does not give simultaneous majorities for several cuts, individual high-strip upper bounds, or exclusion of enrichment. No almost-all P2 or simultaneous-primality result. Joint C1/C2 signoff.
