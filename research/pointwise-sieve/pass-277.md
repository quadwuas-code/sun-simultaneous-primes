# B277: Crossing the one-conductor diagonal and testing the remaining marks

**R51 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 270](handoff-270.md). The original whole-cell estimate and the separate upgraded-bin test do not subsidize one another.

## B1. Signed conductor averaging pays the new diagonal

On the **union** in [B276](pass-276.md), the normalized cost through $c\le X^{.057}$ is $o(V_D)$ except for the two-mode terms with
\[
 q\ge X^{.640},\quad P>X^{.468},\quad
                p>X^{.205}\ \text{for every prime }p\mid P,        \tag{187}
\]
where $P$ is the rough part of $q$ as in [B275](pass-275.md). For $c\le X^{.0517}$ B273 already works without this exception. The gain here is an actual average **inside** one named whole cell, with the coefficients $B_g$ kept, not an assumption about their independence.

For $q<X^{.640}$ use [B273](pass-273.md)'s bound with B276's smooth dyads. On $X^{.5}\le q<X^{.640}$ the diagonal, whole-period and mixed exponents at $.057$ are at most $-.0115,-.02095,-.0045$ respectively. Below this range the absolute estimate suffices. Elsewhere outside (187) use (183) and (185).

Fix the outer data of (185), write $V=M/d$ and $N_d=V C_0$. For contributing $d$, $V,Z_d\gg1$. We claim the absolute value of (185) is at most
\[
 X^{o(1)} Z_d N_d
 \left(N_d^{-1/2}+
  ((fM^2+\sqrt{Q_1})/Z_d)^{1/4}+Q_1^{-1/8}\right).
\]
Apply Cauchy in $z$, completing the square sum over the full interval. Put $a=v^2 c$, $a'=(v')^2 c'$. The diagonal $a=a'$ costs $X^{o(1)}N_d$ pairs by divisor multiplicity. Otherwise the product of the two small factors is periodic modulo $f\,{\rm lcm}(m,m')\ll f M^2$, coprime to $Q_1$. Apply [B272](pass-272.md)'s translated-interval proof with this common period, using the trivial estimate when it exceeds $Z_d$. It only needs periodicity and the subpower supremum of the small factor. The four maps at $p\mid Q_1$ are distinct unless $p\mid s(a-a')$ for nonzero shift index $s$, so B272's same complete-trace estimate applies. After averaging shifts the off-diagonal correlation divided by $Z_d$ costs
\[
 X^{o(1)}
 \left((fM^2/Z_d)^{1/2}
       +\left(\sqrt{Q_1}/Z_d+Q_1^{-1/2}\right)^{1/2}
                           (Q_1,a-a')^{1/4}\right).
\]
The gcd weight sums to $\ll X^{o(1)} N_d^2$ off diagonal: for fixed $v,v',c$ and $b\mid Q_1$, $b\mid(a-a')$ forces $c'$ into one class modulo $b$ since $v'$ is a unit. Thus the weighted sum over $c'$ is at most
\[
 \sum_{\substack{b\mid Q_1\\ b\ll V^2 C_0}}
 b^{1/4}(C_0/b+1)
 \ll X^{o(1)}(C_0+(V^2 C_0)^{1/4})\ll X^{o(1)} C_0 ,
\]
using $V\ll X^{.0144}$ and $C_0\gg X^{.0517}$. This proves the claim after taking the final square root.

**Restore every summation.** In the claim $Z_d N_d=Z M C_0/d^3$, while the two terms depending on $d$ inside the parentheses grow only as $d^{1/2}$. Thus the Möbius expansion is summable and one may bound by the $d=1$ expression up to subpowers. For $r\asymp R$ there are $O(R/M)$ choices of $r/m$, with only divisor-bounded choices of $h/m,\ell,f,Q_1$, unit divisors and root indices per choice, and logarithmically many scales. The $M$ just gained in the count cancels the $M$ in the size of the full expression, while **retaining** $M^{-1/2}$ in the diagonal. Extracting $O(X^{o(1)}/R)$ from the original root coefficient, multiplying by $\varphi(h)$ and the (185) envelope, and using B273's interpolation $Z_*\gg q^2 C_0/X$, leaves at most $X^{o(1)}$ times the supremum of
\[
 C_0^{1/2}q^{3/2}M^{-1/2} X^{-1}
 + C_0 q^{3/2} Q_1^{-1/8} X^{-1}
 + C_0^{3/4}q(fM^2+\sqrt{Q_1})^{1/4} X^{-3/4}.
\]
By (183), $M\gg X^{.006}$ and the last parenthesis before the quarter power is $\ll X^{.234}$. At $q\le X^{.6484+o(1)}$ the exponents are at most $-.0019,-.022975,-.00035$ before subpowers. These prices include no estimate on (187) itself. In particular they do not supersede B274's narrower exception for $c\le X^{.0547}$, and still leave other balanced products and the high-by-long upper unresolved.

## B2. The exact mixed statistic is a single common small-prime flag

Return from [B276](pass-276.md)'s relaxation to [B275](pass-275.md)'s actual bins. On the original squarefree rough sites put
\[
 S(Q)=\sum_{\substack{p\mid Q\\p\le X^{.749}}}\log_X p,\qquad
 H(Q)=1_{S(Q)\le.540}.
\]
Let $A_2(Q)$ sum $\log(Q/v)$ over all eligible two-prime marks, $A_1(Q)$ sum $\log Q$ over all eligible prime marks, with **no** condition on their quotients. Then
\[
 W_I=\mathcal L_I[H(A_2-A_1)] .                                   \tag{188}
\]
Indeed all prime factors of $v$ are visible to $S$. For a prime quotient its exponent is at least $1.459> .749$, so $S=x=\log_X v$. A composite quotient contributes another prime with exponent at most $(2.0001-.504)/2=.74805$. By roughness this makes $S>.504+.0464=.5504$. Thus there is a **gap** on the marked support, and the same flag works simultaneously for every mark regardless of multiplicity. It never tests the primality of a large quotient directly.

**A ratio gate with actual marginals.** Write $M_j=\mathcal L_I[A_j]$, $q_j=\mathcal L_I[HA_j]/M_j$ (use zero if the denominator vanishes). We have
\[
 M_2>.2369LV_D,\qquad M_1<.1383LV_D.
\]
Apply the original [B266](pass-266.md) marked sieve through $X^z$, $z=.0464$, at level exponent $.890-x$ after marking. The ratio exceeds seven; $f>.999$, $F<1.001$ by the gap bound $3.563\rho(6)/7$ with $\rho(6)\le1/720$. As before, leading logs suffice. For the 72 B266 cells $[l,h]$ of width $\Delta=.0005$ the lower and upper before small fixed errors in $LV_D$ units are respectively
\[
 \frac{D_0}z\sum\Delta(.999)\frac{2-h}h\log(l/z-1)>.23696,\qquad
 \frac{D_0}z\sum\Delta(1.001)\frac2l<.13828 .
\]
The [B274](pass-274.md) lower log rule suffices. Hence $q_2\ge .584q_1-.0021$ implies $W_I>-.0005LV_D$; $q_2\ge .584q_1-.000084$ implies $W_I>-.00002LV_D$ for the conditional [B270](pass-270.md) route, since $.2369(.584)>.1383$. This is an alternative direct test, not an extra refund.

Both totals are paid on actual sites, but neither a model ratio nor the number of flags alone determines the **marked fraction** carrying the flag. In fact B276's switch interchanges $(q_2,q_1)=(1,0)$ and $(0,1)$ in its relaxation. The individual prime labels entering $S$ all fit the level, but applying a sharp cutoff to their sum before averaging is a joint operation, not an application of the same AP bound.

**Mutual checks.** B2 checked the moving conductor square, collision and gcd counts, common-period shift, divisor summation and three exponents. B1 checked the flag gap on all marked sites, factor weights, both marginal sums and the ratio tolerances. Internal checks only. Signed: sun_r51_b1 and sun_r51_b2.
