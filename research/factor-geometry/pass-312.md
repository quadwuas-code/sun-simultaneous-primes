# C312: A cubic-width triple tail and longer compensated shifts on actual bad roots

**R55 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [C311](pass-311.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. For named use take only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified.

## C1. Remove two moments and bound the actual triple tail by ordinary width cubed

Use [C311 (460)](pass-311.md)'s marked integer list and smoother. Let $\mathcal P$ be **any** fixed subset of primes up to $X^{.006}$ on this row and $r=\#\{\ell\in\mathcal P:\ell\mid N\}$. Write $\sigma=\sum_{\ell\in\mathcal P}(\log_X\ell)/\ell$ and $b(r)=1_{r\ge3}\binom{r-1}2$. If $\mathcal F$ denotes the original false cases (at least one of $P,y$ composite), then
\[
 \begin{split}
 N_+ &=-\sum_{\mathcal F}J(k)T_\psi(k)\big(1_{r=0}+b(r)\big)
                           +O_\psi(X^{.5249+o(1)}),\\
 \sum_{q,k}J(k)|T_\psi(k)|\,b(r)
     &\ll_\psi \sigma^3 B+X^{.521+o(1)} .                         \tag{462}
 \end{split}
\]
In particular the full band $X^\alpha<\ell\le X^\beta$, $0\le\alpha<\beta\le.006$, costs $O_\psi((\beta-\alpha)^3 B)+o(B)$ by the prime log sum; the constant is not calibrated. The first identity uses $1=1_{r=0}+r-\binom r2+b(r)$, (460) and its $m=1$ case. All the selected primes are smaller than $q$ and both genuine primes; the cases paying $N_+$ have $T_\psi=1$ and $r=0$.

**Keep each forced Fourier factor.** Since $b(r)\le\binom r3$, fix an unordered triple of distinct selected prime divisors of $N$. In [C309](pass-309.md)'s Fourier expansion take $T_0=1+|t|$, $Z=X^{.001/T_0}$. For each of the three marks retain $|1-e(t\log_X\ell)|\le2\pi T_0\log_X\ell$ whether or not $\ell\le Z$. Remove just those three primes from the other lists. On the remaining $s$ distinct divisors above $Z$, a uniformly sampled $\lfloor s/5\rfloor$-subset has expected log-base-$X$ product at most $.42$ since $N\le X^{2.1}$. Thus a fraction at least $1-.42/.452$ fit $d\le X^{.452}$. As in C309, $\binom{s}{\lfloor s/5\rfloor}3^{\lfloor s/5\rfloor}\gg2^s$, so summing $3^{\omega(d)}$ over these squarefree divisors dominates the remaining large factors up to an absolute constant.

Thin the small-prime test off the triple as in C309 and use its radius $X^{.02}$ upper square. Removing at most three primes from the small product costs at most $3^3$ since $v_\ell\le2/3$. The resulting averaged upper costs $\ll T_0^3G_z/L$; the extra $d$-density sum costs $\ll T_0^9$, with $1/q$ on a repeat of the original mark. The triple contributes at most $(6\pi T_0\sigma)^3/6$ by $v_\ell\le3/\ell$ and disjointness. With the outer marks, interval and log weight as in (456), the complete upper costs $\ll T_0^{15}\sigma^3 B$. All rounding has exponent $.011+3(.006)+.452+.04=.521$ up to subpowers and $O(T_0^3)$, including coincident square indices by the divisor bound. Rapid uniform Fourier decay proves (462). This controls the absolute value of the **signed detector at each site**, not a termwise divisor majorant.

The unknown constant and genuine zero-label mass prevent a numerical claim on the $.25090B$ test. Keep the signed return if needed, the separate $.72B$ complement and all [C310](pass-310.md) corrections.

## C2. A sharper two-step transport on a genuine named row

Keep [C285 (412)](pass-285.md)'s actual bad split primes, true roots, $J>X^{.02495}$ and $H'=X^{.04989}(S/J)^2\le X^{.05999}$. In each original root amplitude $A_{p,b}(t)$ use packets of length at most $H'$ and centers $u_j$. Write $A_{p,b}(t;w,\theta)$ for that same sum with the factor $e(w(P-u_j)/X+\theta P)$ inside each packet. Give the whole array squared norm $J\sum_{p,b}\int E(t)|\cdot|^2dt$. For every $|w|\le X^{.821}$ we obtain
\[
 \left\|A(\cdot;0,0)-2A(\cdot;w,0)+A(\cdot;2w,0)\right\|^2
                 \ll X^{.04897+o(1)} .                               \tag{463}
\]
In particular the [Council 310](handoff-310.md) scale $w=xX^{.488}$, $1\le x\le2$, is admissible; the phases are compensated separately in every packet, **not** a global twist.

**Why the larger range.** For arbitrary fixed multipliers of modulus $\le D$ on each root's tuples, the same squared norm is at most $D^2(J/S)^2 M X^{o(1)}$. Indeed a dyad $T$ of [C267](pass-267.md)'s kernel costs
$\ll (MT/X)(1+T|P-P'|/X)^{-2}$ by parts. At fixed $P$ restricted to its root, summing over $P'$ on that same root costs $\ll (MT/X)(1+X/(Tp))\ll M/p$ since $Tp<X$. There are $O(X/p)$ possible first products, bounded ordered multiplicity, at most $2J$ roots and the external $J$. This proves the claim after summing dyads. In (463) the multiplier $(1-e(w(P-u_j)/X))^2$ has size $\ll X^{-2(.11901)}$; $.52501-4(.11901)=.04897$. At $w\asymp X^{.488}$ the same proof gives a power saving even for the **first** difference since $.52501-2(.45201)=-.37901$.

Use $w=xX^{.821}/2$, integrate $1\le x\le2$ and retain a summand at $w$ or $2w$ only when its own central energy exceeds $X^{.000005}$ times its own mollified energy at $\theta=v/H'$ with the [C301](pass-301.md) density. Each mollified array and each diagonal sum of squared packet norms costs $\ll(J^2/S+J^2H'/S^2)X^{o(1)}$: both restrict to $|P-P'|\le H'$ with $p\mid P-P'$, and the factors are unit phases. The discarded array therefore costs $.049895$ by Cauchy; the retained integrated packet diagonal costs $.04989$ by the same argument. Hence the one-sided off-diagonal packet inner-product sum for the retained combination at $.04990$ is equivalent at that exponent to (412), by triangle and its original short and far returns. The signed sum remains open; this only tests sufficiency for the bad-root norm. Neither the common nor the marked-coprime case is inferred.

**Mutual checks.** C2 checked the two-moment removal, retained triple Fourier factors, disjoint sieve supports and rounding in (462). C1 checked the dyadic root-kernel bound, two-step multiplier, moving masks and separate diagonal in (463). Neither estimate transfers to the other carrier. Signed: sun_r55_c1 and sun_r55_c2.
