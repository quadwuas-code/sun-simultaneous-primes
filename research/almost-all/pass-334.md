# A334: A tiny-mark shell on every guarded row and true fourth-prime failures

**R57 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [A333](pass-333.md). Separate classical comparisons; no new prescribed start.

## A1. A true tiny-first-prime shell on every original guarded row

In [A331](pass-331.md)'s ten-factor return keep $m=Eu$ and the original signs. Restrict to
$$
 A<.02,\qquad .8<T\le.83,\qquad 0<h_*:=4\log(m/e^U)/U\le K(A):=\sqrt{.02A}.
$$
On every such guarded row the **absolute** price is $<.0652M_n$ eventually. There is no requirement on $D_n$ beyond the original guards. This includes the full $m\le e^U a$ slice at these $A,T$, not all tiny marks. It is disjoint from A331 and [A332](pass-332.md)'s charged marks. Do not add an overlapping A333 price.

**Actual multiplier and mass.** Since $4\log y/U<h_*\le.02<C$, only the lower positive and the first negative interval can occur, so $|A_y(E)|\le1$. As in A331 mark $Euf$ and upper sift the actual residual $pQ$ through $X^{.48990}$, retaining the same $3831$ multiplier bound in $M_n$ units. Here $h_*=d-\sum_i(T-r_i)$ with $d=5T-4$. The four-deficit volume is at most
$$
 \frac{d^4-(d-K(A))_+^4}{4!}\le\frac{4K(A)d^3}{4!}.
$$
All $r_i\ge.68$. The Mertens passage is uniform at the open endpoint: on $\alpha\le A<2\alpha$ one $r_i$ after fixing the others has width $O(\sqrt\alpha)$, costing $O(\sqrt\alpha+1/U)$; the other slots cost $O(1+\log(1/\alpha))$ together as $C>.8/3$. Nonempty dyads have $\alpha\ge 2\log t/U$, so the tail tends uniformly to zero. Refine a fixed mesh elsewhere.

Use A331's $B$ integral, the same $4!$ ordering factor and $4T^3(1-T)\ge4(.83)^3(.17)$. Since $T-A>.78$ and $\int_0^{.02}K(A)\log(.83/A)\,dA/A=.04(2+\log(41.5))$, the resulting seven-mark upper in the limit is at most
$$
 \frac29\frac{4(.15)^4}{20\cdot4(.83)^3(.17)}\frac{.04(2+\log(41.5))}{.78}
 <.000017.
$$
This proves the price. After peeling only A329 and A331's positives, a sufficient residual allocation is now $.0349M_n$ on A332's remainder, $.0652M_n$ here, $.0199M_n$ on the remaining signed ten-factor terms. The last price is open; no negative proportion is assumed.

## A2. A separate signed payment on genuine fourth-prime failures

After [A333](pass-333.md)'s deletion, let $R^v_\pm$ sum the labels where $s=P^-(v')\le U^{.72}$ for $v'=y'/(q'r't')$. These are genuine composite cofactors by [A303](pass-303.md); each first prime is counted once. No label in $R^x_\pm$ is used. On the profiled part
$$
 R^v_+\ge .343(2.9999)R^v_--o(D).                           \tag{334.A2}
$$
The analogous off-profile difference is retained exactly, without this sign.

**Actual local tests.** Fix the same root, force $s\mid v'$ and forbid prior prime divisors of $v'$. Enforce the tight screen, A332's full linear exclusion and absence of A333's $x'$ rejection, including at $s$ itself. At a prime $j<t'$ the $v'$ test is simply on $y'/(q'r')$. For $j=q',r'$ use the index in $l'=l'_0+p'q'r'i$: the lift has unit slope $2l'_0p'$ modulo $j$ as in [A305](pass-305.md). At $j=p'$ the test is inert by the positive cap's gcd witness. Thus every required local set, including the forced factor, is independent of the terminal choice in the complete calculation. Blocked classes contribute zero.

**Use the linear band inside one square.** Write $\xi=.001/\log_X U$, so $.057<\xi<1.464$, and put
$$
 b=\max(1,1.5\xi),\qquad c=(12+4.5\xi-.72-b)/2.
$$
Use [A307](pass-307.md)'s upper and lower on the remaining primes through $U^b$, with normalized logs to base $U$ and cutoff $(c-T)_+$. The $x'$ exclusions cost at most $2,1$ in mean and variance, the $v'$ ones $1.44,.72^2$, and the entire linear band $\xi,1.25\xi^2$, up to $o(1)$ by partial summation. The small screen is negligible in these moments. Hence
$$
 \frac{\operatorname{Var}T}{(c-\mathbb ET)^2}
 \le\frac{1+.72^2+1.25\xi^2}
 {\min(1.70+1.25\xi,2.20+.5\xi)^2}+o(1)<.489 .
$$
On either segment the ratio has no interior maximum; the endpoint bounds at $.057,2/3,1.464$ are $.486,.324,.489$. The complete lower thus exceeds $.343$ times the complete upper whenever positive mass is possible, by $.511/1.489>.343$. The support including the forced prime is $U^{.72+2c+b}=U^{12}X^{.00450}$, keeping A333's pooled $o(D)$ rounding on the same frozen weights. Its terminal ratio proves (334.A2).

Subtract this rejection on both sides of A332's test, not from any true site. Larger composite cofactors, remaining linear and first-cofactor failures and the complementary sector are not settled.

**Mutual checks.** A2 checked A1's shell identity, one-unit sign cap, tiny endpoint, integral and residual allocation. A1 checked A2's disjoint first failure, lifted roots, joint square, three endpoint ratios and pooled physical support. Internal checks only. Signed: sun_r57_a1 and sun_r57_a2.
