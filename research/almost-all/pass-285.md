# A285: A large-arity short price and the two-rough native upper

**R52 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A284](pass-284.md), [Council 280](handoff-280.md). Classical work on two separate populations. No designated unresolved start is certified. This is a numbered pass only.

## A1. An absolute large-arity price with a row-specific least-prime cutoff

Keep [A281](pass-281.md)'s short predicates. On an actual rough squarefree $x$ write
$$
 r=\Omega(x),\qquad T_n(x)=\sum_{\substack{P^-(x)\le q\le4X\\q\ {\rm prime}}} g_q
$$
using [A277](pass-277.md)'s unit-root densities on this row. Then eventually
$$
 \sum_{\substack{k\in\mathcal R,\ r\ge80\\ T_n(x)\le .08r}}
                 a_k |b(x)| < .0041 M_n .                            \tag{285.1}
$$
This covers **all** $r\ge26\log L$ eventually since $\sum_{q\le4X}g_q\le2\log L+O(1)$ over primes. At fixed $r\ge80$ the cutoff on $P^-(x)$ in log-$X$ coordinates tends to $e^{-.08r}$ by [A278](pass-278.md)'s prime law. The adaptive definition, not that limit, is used below.

**Mark many factors, retaining multiplicity.** At each $r$ let $y$ be the smallest prime $>w$ whose inclusive tail through $4X$ is at most $.08r$. It exists below $X^{.009}$: use the law on $[X^{.008},X^{.009}]$ and the upper $\log(1/.008)+o(1)$ on the tail there. Put $m=\lfloor .48r\rfloor$. Among the $\binom rm$ divisors with $m$ distinct primes, the mean log-$X$ size is
$(m/r)\log_X x\le .48+O(1/L)$. Thus at least $1/50$ of them are $\le X^{.49}$. Each such mark $d$ has all primes $\ge y$ and the true $x$ has no prime below $y$.

For fixed $r,d$ use the upper sieve on all $d\mid Q$ forbidding primes $<y$. In units $I G(z)$ the complete upper is at most $4e^{.08r}g_d$. Indeed
$\prod_{q<y}(1-g_q)/G(z)\le\exp(.08r+O(1/w))$ by the tail and the reciprocal-square bound. If $y\le\exp(L/\ell^2)$, $\ell=\log L$, A278's preliminary even truncation alone suffices, with relative error $o(1)$ since $G(z)\gg L^{-2}$. Otherwise follow that preliminary stage by its linear upper with level $y$, endpoint exclusive at $y$, and $F(1)=2e^\gamma<3.563$. All sifted primes avoid $d$. The support fits $X^{.49+.009+o(1)}<X^{.49996}$. Progression errors are negligible **in total** even after multiplying by $50\cdot2^{r-1}/\binom rm$: $2^{r-1}\le\tau(d)^3$, each final modulus has only divisor-power multiplicity at fixed $r$, and there are $O(L)$ possible $r$. Apply (277.1) with fixed larger powers.

Since $\sum_d g_d\le(.08r)^m/m!$ on these marks, [A284](pass-284.md)'s $|b|\le 2^{r-1}$ bounds the normalized per-arity main by
$$
 100\cdot 2^r e^{.08r}(.08)^m \prod_{j=0}^{m-1}(1-j/r)^{-1}
 \ \le\ 1250 e^{-.299r}.
$$
Indeed the log of the product is at most $r\int_0^{.48}-\log(1-v)\,dv$, and $\log 2+.08+.48\log(.08)+.48+.52\log(.52)<-.299$. The geometric sum from $80$ is $<1.98\cdot10^{-7}$, proving (285.1). This absolute price and A284's $.1999$ cut are disjoint; excluding both leaves a required signed debit of at least $(1.4349-o(1))M_n$ on a surviving row. It may still come from the remaining five-factor, intermediate-arity, or small-least-prime sites. No overlapping mask is billed again.

## A2. Directed upper on the real two-rough sector, and the missing power

Keep (283.A2) on the unchanged [A281](pass-281.md) graph. Let $U_n$ be the sum of its **positive terms only** with $P^-(x),P^-(y)>Y=X^{.104}$. This includes the whole [A283](pass-283.md) self-interaction, not just its high-$p$ triples. Put $\delta=.02162$, $T=X^\delta$ and use [A271](pass-271.md)'s actual local product $G_T(n)$, not the true debit $G_n$. On every sufficiently large row in $E$,
$$
 U_n\le 4(1.06)^2\cdot3(.57/\delta)^2
 \left(1+18\log(.135/.104)+92\log(.104805/.104)+o(1)\right)
 H N G_T(n)^2 .                                                       \tag{285.A2}
$$

**Charge only adverse partitions.** Here $a(l)=1$, so only $c(k)<0$ matters. Its negative pieces require odd arities on both $d,u$. We have $d\le X^{.436}$, $u\ll X^{.52402}$, so their odd arities are at most $3,5$ respectively. A singleton side contributes at most one by A283. Otherwise the $(3,3)$ case costs at most $\binom63/2=10$ partitions and requires $p^4\le pd\le X^{.54}$. The $(3,5)$ case costs at most $\binom83=56$ and requires $p^5<u\ll X^{.52402}$. Thus with $J_b(x)$ the number of prime factors of $x$ in $(Y,X^b]$,
$$
 (-c(k))_+\le 1+9J_{.135}(x)+46 J_{.104805}(x).
$$
In the last case both marks count $p$. Each unit costs at most $4(1.06)^2L^2w_h$.

**Physical upper.** For a single marked prime $q$ there are at most two classes $k\bmod q$ with $q\mid x$. On each, majorize the four genuine prime/rough requirements by the integer Selberg upper square of [A275](pass-275.md), sifting $P_k P_l x y$ through $T$ at radius $X^{.1949}$. The mark lies outside this sieve. Use the same square without a mark for the first unit. At most six roots give mean log divisor $\le 6\delta L+O(1)$ in the complete normalizer, so the retained fraction exceeds $1/3$; a full local obstruction gives zero instead. Total rounding including the marks and weights is $O(H X^{.135+2(.1949)+o(1)})$, negligible since $.5248<.52501$ and $G_T\gg L^{-2}$. By A275's short-shift calculation the sum of the complete survival products with triangular weights is at most $(1+o(1))H(.57G_T/(\delta L))^2$, using the small-prime period and retaining only nonzero shifts for the large-prime collision bound. The marked classes cost at most $2\sum_{Y<q\le X^b}1/q=2\log(b/.104)+o(1)$ over primes. This proves (285.A2). Dropping conditions was only for this nonnegative upper, not a change in the signed test.

For scale, if $G_T/G_z\le1.01/(2200000\delta)$ then (285.A2) and A271's candidate lower give $U_n<.008 L^2 H C_n^2/N$. No such profile is presumed for a selected row. Even this smaller upper exceeds the required $.01K^2\lambda^2 H C_n^2/N$ by a factor growing like $L^2/\lambda^2$ up to constants. It neither prices the signed net nor excludes the adverse occupancy in A283; outside this sector the opposite divisor sum $a(l)$ need not be one.

**Mutual checks.** A2 checked A1's row threshold, many-mark support, summed progression errors and geometric bound. A1 checked A2's adverse partition counts, marked Selberg support, short-shift product and profile arithmetic. Internal checks only. Signed: sun_r52_a1 and sun_r52_a2.
