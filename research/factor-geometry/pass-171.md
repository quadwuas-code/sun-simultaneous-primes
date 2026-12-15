# C171: Quadratic major arcs and close cross-prime frequencies

**55/100 (+0) on the every-start prime-pair target.** Both arguments are classical. C1 extends the common physical phase to power-sized quadratic major arcs while retaining the exact twisted presieve center. C2 pays the entire equal-prime part of a joint dual packet. The complementary phases and close distinct-prime terms are not controlled here.

## C1. One resonance for an entire quadratic major arc

Classically keep [C169 (201)](pass-169.md)'s exact pieces, central columns and $\mathcal D$: here $M=\lceil X^{.52501}\rceil$, $X^{.52}/2\le N\le .02M$, $K=(\log X)^{.49}$, $w=e^K$, $W=\prod_{p<w}p$. Use $Q=n+(P-n)^2$ and
$$
 T_d(\alpha,\theta)=\sum_{P\in\mathcal P\ {\rm prime}}\sum_{n\in\mathcal N}
 e(\alpha n^2+\theta n)1_{(Q,W)=1}1_{d\mid Q}.
$$
For $\alpha=a/r+\beta$, $r\ge1$, $a,r$ integers, we get
$$
 \boxed{\displaystyle
 r(1+N^2|\beta|)\le M^{.0018}\ \Longrightarrow\
 \sup_{\theta}\sum_{d\in\mathcal D}3^{\omega(d)}
 |T_d(\alpha,\theta)-T_1(\alpha,\theta)/d|\ll MN e^{-.4K}.}           \tag{205}
$$
This reaches **power** denominators, in contrast with applying (201) as a black box. The supremum is still outside the sum. The complement is not settled by (205).

First detach $\rho_d(P)/d$ just as in (201), with
$c_P=N^{-1}\sum_{n\in\mathcal N}e(\alpha n^2+\theta n)1_{(Q,W)=1}$.
The character cost is $O(MN e^{-.45K})$. Replace the presieve in the remaining centered discrepancies by the same upper Bonferroni polynomial, paying the gap **once**, without the twist, as in (201). Neither loss should be multiplied by a growing Fourier norm.

Write $n=n_0+u$, $0\le u<N$, $\theta_0=\theta+2\beta n_0$, $A=1+N^2|\beta|$. Up to a constant phase expand $e(an^2/r)$ on $\mathbb Z/r$ with coefficient sum in absolute value at most $\sqrt r$ by Parseval. Expand $\psi(t)e(\beta N^2t^2)$ at $t=u/N$ in a period-four Fourier series using a fixed smooth cutoff supported on $(-1,2)$ and equal to one on $[0,1]$. Its coefficients have squared mass $O(1)$ and absolute value $\ll_j |l|^{-j}$ for $|l|\ge 32A$: repeated integration by parts in the full phase, whose first derivative has magnitude $\gg |l|$ and second derivative is $O(|l|)$, proves the latter. Thus the absolute sum is $O(\sqrt A)$; truncating at $|l|\le M^{.003}$ costs $O(M^{-5})$ uniformly, taking $j$ large. The truncated phases have linear frequencies
$$
                       \theta_0+i/r+l/(4N) \qquad(0\le i<r).
$$
The tail is negligible even by absolute divisor bounds.

For any of these frequencies a resonant reduced fraction $h/s$ in (201) has $s\le M^{.30}$ and
$\|\theta_0+i/r+l/(4N)+h/s\|\le M^{-.70}$.
Then $i/r+h/s$ has denominator at most $M^{.3018}$ and lies within $2M^{-.70}$ of $-\theta_0$ on the circle. By spacing there is **at most one** such combined rational for the entire expansion. Write its denominator as $v$, taking $v=1$ if absent. Every possible $s$ divides $rv$. Discard from the centered discrepancies all $d$ sharing a prime with $rv$, **before** expanding the twist. There are $O(\log X)$ possible primes, each at least $w$ if in $d$. C169's untwisted positive bound for that prime, and its density counterpart, cost together
$$
       \ll MN(\log X)^7/w + M^{1.9895+o(1)} .
$$
This also applies with the upper polynomial as proved there. For all remaining $d$, every retained CRT frequency after centering has denominator containing a prime of $d$, so no resonance is left.

Apply just the nonresonant part of (201) to each linear frequency. The total there is
$$
      \ll\sqrt{rA}\,M^{1.9895+o(1)} \le M^{1.9904+o(1)}
               \ll MN e^{-K}
$$
because $.52/.52501>.99045$. Restoring the preceding separate costs proves (205). The center is the actual twisted presieve mass; no sign of $Q$ is being estimated.

## C2. Pay the equal primes in a joint dual packet

Take exactly [Council 170](handoff-170.md)'s C2 test. Classically, after one Cauchy inequality we can discard **all equal-prime terms**, not just equal frequencies. We give the remaining criterion explicitly. Take arbitrary phases on $X^{.029}<p\le X^{.030}$ to realize the absolute sum. Smooth once at $MX^{-.0002}$ as in [C166 (196)](pass-166.md), costing $MX^{-.0002+o(1)}$ by the pointwise divisor bound. Keep dyads $p\asymp D$, $\Omega\le X^{.4755}$ with $D\Omega\gg X^{.4998}$; smaller ones cost $MX^{-.0002+o(1)}$ by (196)'s per-frequency estimate. Put
$$
 Q_0=D^2\Omega^2/(UZ),\qquad J=D\Omega/T,\qquad
 \Delta=Q_0/(\Omega D^{3/2}),\qquad x=(jC/(cJ))^{1/3}D/p.
$$
In particular $Q_0\gg X^{.397}$, $JC\ll X^{.310}$, and $\Delta=o(1)$. Use [C163](pass-163.md)'s normalized three-variable Fourier coefficient $F_p$ at cofactor one. For units $j,c$ put
$$
 p^2 F_p(mj\bar c)=\sum_{t\bmod p}G_{p,j,c}(t)e(mt/p).
$$
Here $G(0)=0$: averaging in the first dual coordinate forces a zero physical coordinate, where $h_p$ vanishes. Also $\sum_t |G(t)|^2\ll1$ by the residue square bound of C163 and Parseval. Reflection of the common frequency sign can go into $F_p$.

After stationary phase and separation as in C166 the normalized price (divided by $M$) is bounded, up to $X^{o(1)}$ and negligible stationary errors, by the supremum of
$$
 \frac{\min(1,X/(M\Omega))}{C\Omega D^2}
 \left|\sum_{m\asymp Q_0} A_m\sum_I\sum_p Y_{I,p}(m)\right|,
\qquad
 Y_{I,p}(m)=\sum_{\substack{j\asymp J,\ c\asymp C\\ x\in I,\ (jc,p)=1}} B_{pjc}\sum_{t\ne0\ (p)} G_{p,j,c}(t)e(mt/p+\kappa\Omega(m/Q_0)^{1/3}x).
$$
Here $I$ partitions a fixed bounded range into bins of width $\Delta$, $|\kappa|\asymp1$, and all $A_m,B_{pjc}$ are bounded up to subpowers. Indeed $m=rl$ as in C166, the phase has $\kappa=\pm 3(y/(CUTZ))^{1/3}$, $y\asymp X$, and $D^2/p^2$ is bounded. Use fixed enlarged frequency dyads for $p\asymp D$ and include $p/D$ among the smooth arguments separated by Fourier series, so $A_m$ is common to the primes. C166's single integration in $y$ is unchanged.

Cauchy over $m,I$ costs $O(Q_0/\Delta)$ up to subpowers in the square. Insert a fixed nonnegative smooth majorant $\psi(m/Q_0)$ supported on a compact subinterval of the positive axis. We claim
$$
 \boxed{\displaystyle\sum_{I,p,m}\psi(m/Q_0)|Y_{I,p}(m)|^2\ll Q_0 D J C X^{o(1)}.} \tag{206}
$$
In the expansion at the same prime, distinct $t$ give negligible terms by Poisson summation in $m$: the nonlinear difference has derivative $O(\Omega\Delta/Q_0)=O(D^{-3/2})$, whereas the linear difference is at distance $\ge 1/p$ from the integers. For equal $t$, unequal $j/c$ have $|x-x'|\gg1/(JC)$, so $\Omega|x-x'|\gg X^{.15}$. The zero Poisson mode is negligible by parts; nonzero modes again have separated derivatives. In both uses all higher derivatives on the scaled interval are bounded by constants times the nonlinear phase size and arbitrary powers are saved. For equal fractions, the multiplicity at $j,c$ is $O((j,c))$; sum the gcd by divisors and use the $G$ square bound to prove (206).

Thus the equal-prime price after the square root is
$$
 \ll X^{o(1)}\frac{Q_0}{C\Omega D^2}\sqrt{DJC/\Delta}\min(1,X/(M\Omega))
 \ll X^{o(1)}D^{3/4}\sqrt X/M\le X^{-.00251+o(1)}.
$$
For **distinct** primes only $0<\|t/p-t'/p'\|\ll D^{-3/2}$ can survive the same argument, i.e. a nonzero determinant of size $O(\sqrt D)$ modulo $pp'$. It would suffice to bound the sum of $\psi(m/Q_0)Y_{I,p}(m)\overline{Y_{I,p'}(m)}$ over $I,m,p\ne p'$ by $Q_0 DJC X^{.0047}$ in absolute value **after summation**. This allows $X^{.00235}$ at the last square root. No such cross-prime bound, composite-modulus estimate or prime-pair consequence is asserted.

**Mutual checks.** C2 checked C1's combined rational, discarded prime list, Fourier norm, tail and exponent margin. C1 checked C2's frequency normalization, common product weight, bin widths, same-prime Poisson separations, multiplicities and terminal exponent. Internal only. Signed: sun_r33_c1 and sun_r33_c2.
