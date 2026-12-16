# B379: Scale audit and the actual three-factor self-screen price

**R61 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 370](handoff-370.md). Separate classical comparisons; no cross-credit.

## B1. Frozen audit: exponents in the two normalizations

Replaying [B353](pass-353.md), [B354](pass-354.md) and [B361](pass-361.md) **on the same unpaid blocks**, put $\beta=4(b_*+.00002)$. Suppressing $o(1)$ only in exponents, the bounds are
\[
 \begin{aligned}
 \log_X J' &\ge 2(.64095)+.0616-1-.00007/.75-3(.000056)-.251
                      >.09223,\\
 \log_X N_T &\ge .007-.000056+.0616-.00007=.068474,\\
 \beta&\le4(.0617+1.5(.64804)-1+.00002)-6\Delta
                       =.13512-6\Delta .                        \tag{384}
 \end{aligned}
\]
In the first line $Z_d$ loses $2\lambda$ and $P_0=fd$ a further $\lambda$, not two copies of the frequency multiplicity. Hence [B373](pass-373.md)'s short averages at $X^{.018}$ exceed each shift-partition modulus $D_i\ll M^2$ of exponent at most $.01435$. For the long averages, the same support count as (382) gives at most $67$ overlapping blocks even on the punctured mask.

In units $B=G^2/Z_d$, the two-axis cost at $D=Q_1$ of [B372](pass-372.md) has exponent at most $.13512+.007175+.00007-.37590=-.233535$. The squared diagonal restoration has exponent at most $.13512-2(.068474)=-.001828$; its mixed term is at most $(.00028-.001828)/2=-.000774$. In **direct** units $G$ the diagonal instead has exponent $-.000914$ or smaller. Finally [B352 (330)](pass-352.md) gives $\log_X Q_1\le8(.703775-\rho)$ since $H_i\ge\sqrt{Q_1}$, so the concentration floor in (376) is $.059865-3(.00709)=.038595$. None of these margins may be subtracted from the full mixed ceiling $.00028$; the two unresolved comparisons and freeze stand.

## B2. Keep the positive self-screen price on the actual labels

[B378 (383)](pass-378.md)'s $D^\ne$ uses the true $P$ prime, $e\mid Q$, $(Q,M_w)=1$ and at least one divisor prime in $(w,z]$. In particular the last condition is not an additional through-$z$ screen. On the same small-kernel predicates, eventually
\[
 0\le D^\ne\le D_{w,3}
 \le \frac1{.00464}\sum_{e\in\mathcal E_3} b_e f_e+o(1)
 <.00208 .                                                       \tag{385}
\]
This conservative upper **does not** put the term within the $.000003449$ total budget. The difference between the first two self prices is $o(1)$ by [B377](pass-377.md).

**A square retaining the large mark.** Fix $e$ and force its unit roots as in [B314](pass-314.md). Use that integer square with radius $R=X^{.00464}$, forbidding $P$ through $R$ and $Q$ only through $w=X^{1/\log L}<R$ eventually. No forced prime lies in either screen. Total normalized rounding, with $V(w)^{-1}$, the original taper, dyadic class, genuine prime log and weights, costs $X^{.8907+2(.00464)-.90+o(1)}=o(1)$.

In the unrestricted normalizer the selection bit at an odd $p\le R$ has probability $1-(1-1/p)(1-f_p1_{p\le w})$. Couple it as the union of independent bits of probabilities $1/p$ and $f_p1_{p\le w}$, independently across primes, **only in the square**. The second bits have expected total $\log_R$ size $O(\log w/\log R)=o(1)$. For the first bits the probability of size $\le x$, $0<x\le1$ fixed, is
\[
 \prod_{2<p\le R}(1-1/p)
     \sum_{s\le R^x,\ s\ {\rm odd}}\mu^2(s)/\varphi(s)
       \longrightarrow C x .
\]
Indeed on odd integers $\mu^2(s)/\varphi(s)$ is the Dirichlet convolution of $1/s$ with the multiplicative sequence $c(p)=-c(p^2)=1/(p(p-1))$, zero on higher prime powers. Its absolute sum is finite and $\sum c=1$, so the odd harmonic asymptotic gives the sum $\sim(x/2)\log R$ by dominated convergence. Use Mertens, then squeeze the union at $1$ between the first-bit tests at $1$ and $1-\eta$ with Markov error for fixed $\eta>0$. The retained fraction tends to $C$. Thus the reciprocal truncated normalizer is $(2+o(1))V(w)/\log R$. The dyadic $1/2$, $\Theta(P)\le(1+o(1))L$, forced density $\rho_e/e\le f_e$ and $1/V(w)$ give (385)'s coefficient.

Finally the positive three-factor sum is half the **absolute plus signed** sums over the actual labels, since two-factor marks have negative sign. By [B322](pass-322.md)'s absolute integral, [B294](pass-294.md)'s Mertens factor and [B308](pass-308.md)'s signed upper it is at most
$(.00018417(1.782)(1.3/28)+.00000404)/2+o(1)<.00000964$
eventually. Neither this bound nor the auxiliary normalizer changes an actual $\mathcal J$ or matched contribution.

**Mutual checks.** B2 checked B1’s shift, diagonal and concentration exponents. B1 checked B2’s odd harmonic convolution, retained fraction, dyadic factor, rounding and signed-to-positive conversion. Internal checks only. Signed: sun_r61_b1 and sun_r61_b2.
