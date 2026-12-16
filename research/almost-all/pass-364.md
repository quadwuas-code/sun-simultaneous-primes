# A364: A square-start inverse price and a true terminal transport quota

**R60 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [A363](pass-363.md). Separate classical comparisons; no new prescribed start.

## A1. A genuine positive inverse sublist below the signed budget

On [A363](pass-363.md)'s remaining oriented inverses restrict $A=4\log a/U\ge.04$. Their whole **positive** contribution costs $<.00974M_n$ eventually. This does not price smaller $A$.

Map back by [A362](pass-362.md) and use [A361](pass-361.md)'s absolute endpoint bill to restore $1\le y<a$ on this sublist. Apply [A331](pass-331.md)'s eight-mark upper with $mf$ to the true linear-prime samples, bounding the residual $pQ$ by survivors through $X^{.48990}$. No surviving integer is assumed to be a prime pair. The coefficient of the seven-mark mass in $M_n$ units is $<3831$ in the limit. On square starts each odd prime mark has $g_q\le(1+\chi_{-4}(q))/(q-1)$: when $q\mid a_0$ the only root gives a nonunit linear value. Thus the fixed-mesh limiting upper density is $dr/r$, **not** $2\,dr/r$, by Mertens in the two fixed odd classes modulo four. All seven scaled variables stay bounded away from zero.

Put $v_*=4(1-T)$, retaining [A342](pass-342.md)'s notation. The four nonnegative deficits have sum $\le B-v_*$, so $\prod r_i\ge T^3(T-B+v_*)\ge1-B$, the last product increasing on $0\le v_*\le B$. Their volume costs $(B-v_*)^4/4!$ and ordering another $1/4!$. Use $C\ge B$, $A\le\min(B,1-2B)$, $|dC|=dv_*/4$ at fixed $A,B$. Hence the limiting seven-mark mass is at most
$$
 \frac1{11520}\int_0^{1/2}\frac{B^3}{1-B}\log^+\!\left(\frac{\min(B,1-2B)}{.04}\right)dB<\frac{.02927}{11520}.
$$
To reproduce the last bound sum over $i=0,\ldots,4999$, $l=i/10000$, $b_+=(i+1)/10000$, using $b_+^3/(1-b_+)$ and $r=\min(b_+,1-2l)/.04$. Use zero for $r\le1$, otherwise $2\sum_{j=0}^{99}z^{2j+1}/(2j+1)+10^{-12}$ with $z=(r-1)/(r+1)<.79$ for the log upper; multiply by the mesh width. The geometric tail fits. This is a one-sided payment on actual sites, not an angle law.

## A2. A sign-blind concentration cut with a genuine transport quota

Inside **each** [A363](pass-363.md) base cell $B$, group its terminal columns by prime $t$, summing their true counts as $C_t$ and taking mass $\mu_t=\#\{\text{roots of }y'\bmod t\}/t$ from [A295](pass-295.md). Include all allowed terminal primes with roots even when their true count is zero. Put $G=\sum\mu_t$, $U_B=\sum C_t$, $m=\sum_{t\in I_-}\mu_t$. Use
$$
 a_B=.250002G\quad\text{on profile},\qquad a_B=m\quad\text{otherwise}.
$$
Indeed $m\le a_B$: [A299](pass-299.md)–[A300](pass-300.md) give a profiled adverse fraction at most $.250001754$ before omitting $p',a_1$, and $g_+$ bounded below. The omissions cost at most $4z^2/Y=o(1)$. No profile estimate is used on the other kernels.

Without distinguishing the signs of occupied columns, sort by $C_t/\mu_t$ decreasing and take the first $a_B$ mass, fractionally splitting the last atom. Its count is
$$
 T_B=\max_{0\le b_t\le1,\ \sum b_t\mu_t\le a_B}\sum b_t C_t .
$$
Moving mass from a lower to a higher rate proves this formula; empty lists give zero. Thus the **actual** adverse count $A_B$ is at most $\lfloor T_B\rfloor$ by its feasible indicator. The true favorable count $P_B=U_B-A_B$ is at least $U_B-\lfloor T_B\rfloor$. Bare opportunities never enter as favorable copies.

Take the heaviest $k_B=\min(A_B,U_B-\lfloor T_B\rfloor)$ adverse copies and pair injectively to any $k_B$ genuine favorable copies of that base cell. These restricted edges are complete within $B$, have displacement $<B_H$, and no copy is shared between cells. Thus the matched signed sum is $o(D)$ by [A361](pass-361.md). Every adverse copy is covered on $2\lfloor T_B\rfloor\le U_B$, without testing its sign balance. Else the exact adverse remainder is the lightest
$$
 r_B=(A_B+\lfloor T_B\rfloor-U_B)_+\le(2\lfloor T_B\rfloor-U_B)_+
$$
copies. The other $P_B-k_B$ favorable copies retain their negative sign. This prices a genuine subflow if occupied; it does not show that the nonconcentrated cells occur or that the remaining weight is small.

**Mutual checks.** A2 checked A1's square-mark densities, ordered volume and 5000-interval upper. A1 checked A2's profile mass, true column counts, fractional ordering and disjoint integer matching. Internal checks only. Signed: sun_r60_a1 and sun_r60_a2.
