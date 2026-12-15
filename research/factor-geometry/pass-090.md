# C090: A square-start 12-factor result and a sparse-splitting criterion for actual pairs

**55/100 (+0).** On almost every square start the medium window has many genuine norm primes with a squarefree linear partner of at most twelve factors. On a separate longer window sufficiently sparse splitting would give actual pairs, but no starts meeting that threshold are established. Neither result covers every input.

## C1. An actual prime with a squarefree 12-factor partner, and the missing signed term

Use the square-start medium box of [C089](pass-089.md), $Y=X^{.0902}$. For every fixed $A>0$, outside $O_A(HL^{-A})$ roots $s$, **each** remaining $n=s^2$ has
$$
 \gg H/L^2\quad\text{offsets with }W_2(k)>0,\quad Q\text{ prime},\quad
 P\text{ squarefree},\quad P^-(P)>X^{.00144},\quad\Omega(P)\le12 .          \tag{43}
$$
Here $P^-$ is the least prime factor. This does not force $P$ prime. We also give an explicit signed condition for a pair on these rows, and an erasure distinguishing that condition from the smaller progression tests.

**Rootwise data.** Write $\langle f\rangle_s=\sum_k W_2(k)\Theta(Q)f(P)$, $T_s=\langle1\rangle_s$, and
$$
 C_s=\prod_p\frac{1-b_s(p)}{1-1/p},\qquad D_s=T_s C_s,
$$
with $b_s$ of [C088](pass-088.md). For $N=n(n+1)$ we have $b_s(p)=0$ on $p\mid N$ and $1/(p-1-\chi_4(p))$ otherwise. Thus $C_s$ converges absolutely, is bounded below, and is $\ll(\log L)^{O(1)}$ by the prime reciprocal bound on $N$. Multiplying local probabilities gives $D_0(s)C_s=\mathfrak S(n)$ as in [C081](pass-081.md): first condition on $Q$ a unit, then exclude $P=0\bmod p$. Hence by [C084 (31)](pass-084.md) $D_s\sim I_2\mathfrak S(n)\gg H$. Hereafter allow absolute exclusions of the displayed size with larger log exponents as needed. By Markov on C089's version of (39), the sum through $Y$ of the absolute row errors in $\langle1_{d\mid P}\rangle_s=b_s(d)T_s+\text{error}$, even with any fixed divisor power, is $O(H L^{-J})$ for any preassigned $J$. These conclusions also hold for any fixed finite family of nonzero nonnegative smooth sub-bumps: the proofs of (31) and (39) used only fixed scaled support, variation and smoothness.

**Weighted sieve.** Apply [Greaves, Theorem 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4716.pdf#page=3) with level $Y$, density $b_s(p)$ and $R=12$. Keep [C065](pass-065.md)'s exact $U=.968,V=.016$ and $W(t)=\min\{(t-V)_+,U-V,(714/125)t^2\}$. Its integral certificate $\mathcal M>.0017$ is unchanged since the order $R$ only enters the degree condition: now $g=V+12U=11.632$ and $.0902g>1$. For the density hypotheses, $b_s(p)\le1/3$; outside $p\mid N$ the difference from $1/p$ is $O(p^{-2})$, and $\sum_{p\mid N}(\log p)/p=O(\log L)$ by splitting at $L^2$. So the upper discrepancy is bounded and the lower discrepancy parameter $O(\log L)$ is $o(\log Y)$. The theorem's divisor-weighted error is covered above. The nonnegative masses are legitimate by the pointwise argument of C065. Mertens gives $\prod_{p<Y}(1-b_s(p))\asymp C_s/L$ uniformly (the exceptional-prime tail costs $O(L/Y)$). Hence the weighted mass retained is $\gg D_s/L$, with least prime $>Y^{.016}$.

Discard repeats on that support: by injectivity of $P$ over the square box the total cost over all rows is $\ll L\sum_{p>X^{.00144},\,p\ll\sqrt X} X/p^2\ll L X^{1-.00144}$. Markov at $H/L^2$ fits the stated allowance. This deals with Greaves's convention counting small repeated factors only once. Divide by the maximum log weight to prove (43).

### A signed identity on these same rows

Take fixed $a,b>0$ with $a+b\le .0902$, $S=X^a$, $T=X^b$, and define
$$
 R_s(a,b)=
 \left\langle\sum_{\substack{uv=P\\u>S,\ v>T}}
       \left(\sum_{\substack{d\mid u\\d>S}}\mu(d)\right)\Lambda(v)
 \right\rangle_s .
$$
For any preassigned log precision, outside the same type of exceptions,
$$
 \langle\Theta\rangle_s=D_s+R_s(a,b)+O_{A,J,a,b}(H L^{-J}).
$$
This is the per-root counterpart of [A066 (1)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0bba38de3dfbf8922025582200ad046cefa06461/research/almost-all/pass-066.md), with a smaller level. In particular an upper $-\sum_{s\in E}R_s(.045,.045)<.998\sum_{s\in E}D_s$ would force a hit in any nonempty selected set $E$ of these roots **where that upper is proved**. $D_s$ is the simple arithmetic center, not the earlier $M(n)$.

To justify the identity, in the first two terms of Vaughan's formula on $P$ use the divisor estimates above. Replacing $\log P$ by $\log n$ there costs $X^{o(1)}$ per row, since the difference is $O(1/H)$ and the pointwise divisor cost is subpower. The following estimates hold to arbitrary inverse log precision, uniformly for $Z\ge \sqrt S$:
$$
 \sum_{d\le Z}\mu(d)b_s(d)=O_J(L^{-J}),\qquad
 -\sum_{d\le Z}\mu(d)b_s(d)\log d=C_s+O_J(L^{-J}).
$$
Indeed factor the series as $\zeta(1+v)^{-1}$ times the correction with local factors $(1-b_s(p)p^{-v})/(1-p^{-1-v})$. Its absolute coefficient sum even weighted by $d^{1/\log L}$ is $\ll(\log L)^{O(1)}$: outside $N$ use second-order convergence, and on $N$ split at $L^2$ as above. The same bound holds on deleting a prime from the series. Cut the correction at $Z^{1/2}$ and use [C081](pass-081.md)'s Möbius cancellation at arbitrary log precision for the remaining sums of $\mu(r)/r$ and $-\mu(r)\log r/r$, with limits zero and one respectively by the simple pole. The weighted tail absorbs any fixed logarithms. Thus the first Vaughan term gives $D_s$ to the stated precision. For a tag $p^j\le T$ in the second term the shared-prime correction inside the $d\le S$ sum is
$$
 b_s(p^j)\left(\sum_{\substack{d\le S\\p\nmid d}}\mu(d)b_s(d)
      -\frac1p\sum_{\substack{d\le S/p\\p\nmid d}}\mu(d)b_s(d)\right),
$$
because $b_s(p^{j+1})=b_s(p^j)/p$. Apply the omitted-prime estimate, bounding the second sum absolutely for $p>\sqrt S$ and using the extra $1/p$. The outer absolute sum of $\log p\,b_s(p^j)$ is $O(L)$. The remaining term is precisely $R_s$, and proper powers of $P$ cost $X^{o(1)}$ by spacing. This proves the identity. The residual uses only **composite** linear values, paired with actual prime norms.

### Erasing every selected hit while keeping all the old power-level divisibility tests

There is a stress test considerably stronger than preserving an unrestricted norm total. On any selection of the good roots (with the finite sub-bumps below), one can remove all their medium hits from the quadratic prime weights and keep **exactly** both moments
$$
 \sum_{k:q\mid P} W_2(k)(\log P)^i\Theta(Q),\qquad i=0,1,\quad 1\le q\le X^{.03}.
$$
Here the power is the **old** C088 level. The nonnegative synthetic weights stay on actual prime support, bounded by a fixed multiple of the original; they need not be $1+o(1)$ times the original on these rows. No assertion is made for the full C089 level.

First obtain a reserve of true prime $Q$ with **composite** $P$ free of primes $\le X^{.03}$, in each prescribed smooth sub-bump. Force one prime $X^{.03002}<p\le X^{.03008}$ in $P$, then apply the [linear lower sieve](https://arxiv.org/pdf/math/0412220#page=33) as in [C062](pass-062.md), at level $X^{.0601}$ with cutoff $X^{.03}$ (include equality by a half-integer shift). Its ratio $.0601/.03>2$ gives a fixed positive lower factor. The dimension-one upper product condition is uniform from $b_s(l)\le1/l+O(l^{-2})$. The sum of errors is covered since $.03008+.0601<.0902$ and the marker is coprime to the sieve moduli. The summed density of the marks tends to $\log(.03008/.03002)>0$ by Mertens; omitting primes of $N$ costs $o(1)$. Multiplicity is bounded by 34. Thus the available $W_2\Theta(Q)$ mass on each fixed interior subinterval is $\gg D_s/L$ by taking a sub-bump below $W_2$. The same sieve's upper without forcing any mark gives $O(D_s/L)$ on all actual hits. All implied constants are uniform in the good roots.

Use the moment basis $1,\sqrt X\log(P/n)$. The second function has derivative in $k/\sqrt X$ bounded above and below by positive constants. Choose a fixed central reserve interval strictly inside the span of the positive support. For each selected root with hits, erase their entire weights and remove half the reserve weight in this central interval. The combined removed mass is $\asymp D_s/L$, and its normalized second moment stays a fixed positive distance from **both** endpoint values by the central share. Choose two more fixed reserve intervals sufficiently close to the left and right extremes of the positive support that their respective means bracket this removed mean uniformly. They can be chosen inside the open positive set, disjoint from the central interval. Restore the removed mass by a convex split on these two reserves, increasing their original weights proportionally. The multipliers are bounded by the proved lower masses, and no new hit appears. All affected $P$ are free of primes through $X^{.03}$, so every divisibility moment with $q>1$ is untouched; the construction pays both at $q=1$. Distinct rows have disjoint prime outputs by [C085](pass-085.md). The global moment correction of that pass can also be imposed in its two stated regimes: freeze the selected fibers, use the same Gram bounds, and note the total variation per row is still $O(H(\log L)^{O(1)}/L)$ since $D_s\ll H(\log L)^{O(1)}$. No underlying primes or short tests are actually changed.

For $a=b=.015$ the first two Vaughan terms are exactly preserved by these moments. Even the proper-power correction can be left untouched by excluding proper powers from the reserves at negligible cost. Thus the change in $R_s(.015,.015)$ is **exactly minus the original hit mass** $\langle\Theta\rangle_s$ when those powers are excluded. At $.045,.045$ we make no such invariance claim. This distinguishes a sensitive long term from the smaller observed marginals; it does not estimate its sign for genuine primes.

## C2. A pointwise criterion where the absolute upper really can work

Keep the **original** longer interval $2M<k\le2.1M$, $M=\lceil X^{.52501}\rceil$, $P=n+k$, $Q=n+k^2$, $z=X^\delta$, $\delta=1/2200000$, $U=hG_z(n)/L$. Here we need **neither** the AP-good restriction in [C089](pass-089.md) **nor** the extra harmonic tests. Take the uncut squarefree candidates $\mathcal C_z^*$ of [C085](pass-085.md), $W=(\Pi_{z_0}g)$, $a_n=\min_{\mathcal C_z^*}W(Q)>0$ as in [C086](pass-086.md). Put
$$
 E_n=\sum_{z<q\le3M,\ q\ {\rm prime}} f_q,\qquad
 D_n^*=\sum_{\substack{k\in\mathcal C_z^*\\Q\ \rm composite}}\Theta(P) W(Q).
$$
On **every sufficiently large start with $E_n\le1$**,
$$
 \frac{D_n^*}{a_n hG_z(n)}
 \ll_\delta E_n^{1/4}+L^{-1/2}.                                            \tag{44}
$$
Here $f_q$ is the reduced-root fraction of C083. This is the entire composite debit, without restricting the factor count or deleting the central gap. It uses [C082 (24)](pass-082.md)'s deduction from [Grimmelt-Merikoski, Theorem 2.1](https://arxiv.org/pdf/2505.00493#page=8). Consequently, for some sufficiently small fixed $e_0>0$, $E_n<e_0$ gives the desired $<.005$ actual composite upper and more than $.054U$ genuine pairs in this same interval. Along any sequence $E_n\to0$, the fraction of true hits in $\mathcal C_z^*$ tends to one. This is a **sufficient criterion**, not an assertion that any such large starts exist. The C086-088 ordinary coverage is on the opposite side of it.

### A single least-prime price with a movable endpoint

Let $L^{-1/2}\le\kappa\le.0003$, $A=MX^{-\kappa}$. First remove the union of all central divisors in $[A,3M]$ once, costing $\ll_\delta(\kappa+1/L)U$ by C082 at $z_0$ and the C085 cutoff comparison; the constant is uniform. Each remaining composite has a unique least prime $q$ with $z<q<A$. Write
$$
 x_q=\log_X q,\quad D_q=.49(.52501-x_q),\quad R_q=X^{D_q},\qquad
 b_q=\min(x_q,D_q/4),\quad B_q=X^{b_q}.
$$
Then $D_q\ge .48\kappa$ eventually. Use [C087](pass-087.md)'s joint square with **one** forced prime $q$, radius $R_q$, forbidding $p\mid P$ up to $R_q$ and $p\mid Q$ through $B_q$, always omitting $q$. The latter is legal because $q$ is the least prime, whether $B_q$ is above or below $z$. If the test admits further offsets, it only enlarges that cell's upper. The conditional harmonic calculation of C087 gives
$$
 \#\{\text{remaining composites}\}/U
 \le(1+o(1))\sum_{z<q<A}
       \frac{2 f_q}{D_q}\frac{G_{B_q}(n)}{G_z(n)} +o(L^{-1}).
$$
Indeed the expected log-size in the denominator is at most $2b_q+O(1/L)$ by Mertens, leaving at least $D_q/2-O(1/L)$. The omitted factor $1-f_q=1+o(1)$ uniformly. The linear label estimate still works for $q>R_q$: omitting larger primes from the lower harmonic bound only weakens it.

For the moving radius the rounding errors need an actual log bound. The square coefficients have magnitude at most $3^{\omega(d)}$ since the forbidden density is $\le2/3$ (including 2 and 3). There are at most $2\cdot 3^{\omega(d)+\omega(e)}$ classes for a marker and two square indices. Hence summing errors costs
$$
 \ll \sum_{z<q<A}R_q^2 L^{16}
 \ll X^{.52501-.019\kappa} L^{17}=o(U/L).
$$
Use $9^{\omega(d)}\le\tau_9(d)$, $qR_q^2=X^{.52501-.02(.52501-x_q)}$, and $\kappa L\ge\sqrt L$. For $B_q<z$, Mertens bounds the product ratio by $O((\delta/b_q)^2)$ since $f_p\le2/(p-1)$; otherwise the ratio is at most one. This gives $O_\delta(E_n/\kappa^3+L^{-1})$ in units of $U$. The expansion counted a row only in its least-factor cell before the upper bounds, and no additional divisor is charged to the discarded window. Thus **all** actual composites cost
$$
 \ll_\delta U(\kappa+E_n/\kappa^3+1/L).
$$
Take $\kappa=\min(.0003,\max(E_n^{1/4},L^{-1/2}))$; the upper cap only changes the implied constant for $E_n\le1$.

### The weight ratio cannot diverge in this sparse regime

If $\max_{\mathcal C_z^*}W/a_n$ were unbounded on a sequence with $E_n\le1$, pass to a subsequence with ratio tending to infinity. [C088](pass-088.md)'s relative estimate forces a projected real outlier with $w\le z_0$, $(1-\beta)L\to0$ and **both** signs present. Write $n=ms^2$ with $m$ squarefree and let $\xi_m$ denote the primitive character of $\mathbb Q(\sqrt{-m})$. It cannot be this outlier: every prime $q\mid Q$ here is odd and coprime to $n$ by [C081](pass-081.md), and $-m\equiv(k/s)^2\bmod q$ forces $\xi_m(Q)=+1$.

Apply [Zaman, Theorem 1.4](https://arxiv.org/pdf/1502.05679#page=4) at modulus $4nw$ as in [B080](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7f44781bc9e284646410851887b229a63b7764cc/research/pointwise-sieve/pass-080.md). The logarithm of this modulus is still $\asymp L$, so the exceptional parameter tends to zero. For every fixed $R$ all zeros of the **different** $\xi_m$ eventually have $|1-\rho|\ge R/L$. This use of repulsion does not require $w\mid n$. The logarithmic derivative and Laplace argument of [B077 (3)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7f44781bc9e284646410851887b229a63b7764cc/research/pointwise-sieve/pass-077.md) for the nonmatching character now gives $\sum_{z<q\le X^{.52}}\xi_m(q)/q=o(1)$. Explicitly the zero-distance bound makes the variation of $L'/L$ on $[1,1+A/L]$ at most $O(AL/R+1)$ for fixed $R>A\ge1$; the Euler estimate at the right endpoint costs $O(L/A+1)$. Let $R$, then $A$, grow after the limsup. The prime measures weighted by $\xi_m(q)\log_X(q)/q$ then have vanishing Laplace transforms at each positive argument and converge weakly on compact subintervals of the positive axis as in B077. But now $E_n\ge\log(.52/\delta)+o(1)>1$ by the root formula (primes dividing $2n(n+1)$ in this band cost $o(1)$). This contradiction proves the bounded ratio, hence (44) since $\Theta(P)\sim L$.

**Scope.** Every genuine pair belongs to $\mathcal C_z^*$; its total count is at least $.059U$ **minus the composite count**. The bound is useful on the sparse branch only. In particular [C019](pass-019.md)'s splitting estimate gives $E_n\to0$ on a hypothetical sequence with a real zero of the **matching** character and $(1-\beta)\log n\to0$: apply it from $n^{\delta/2}$ to $n$, which contains this band eventually. The new conclusion concerns these much shorter offsets, not C019's high half. No such sequence is asserted. In fact $E_n\le1$ is confined to at most boundedly many kernels per shell by C086's fixed-band argument and fails eventually on each fixed kernel. The full debit on ordinary starts is not small; (44) is not a solution on them.

**Mutual checks.** C2 verified the Greaves hypotheses, the Vaughan center including the shared prime, and the forced-marker reserve and erasure. C1 checked the moving square, divisibility and rounding exponents, matching signs, repulsion and sparse-branch scope. These are internal checks, not a proof or a novelty claim. Council and handoff are separate.
