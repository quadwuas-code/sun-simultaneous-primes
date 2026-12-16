# A349: A genuine prime-residue estimate and the last possible layer

**R58 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [A348](pass-348.md). Classical, separate supports. No new prescribed start.

## A1. The genuine prime cofactor cannot concentrate in short residue sets

On [A346](pass-346.md)'s actual completed slice choose, separately for every $w,r$ and **every** $p\mid v\mid w$, a union of at most $e^{.04U}$ arcs of $\mathbb R/\mathbb Z$, total length at most $\lambda\le1$. The choices may depend on all actual data. The absolute price of the union where $Q/v\bmod1$ belongs to the chosen arcs is
$$
 \ll \lambda\,\frac{G(Y_0)}G M_n+o(M_n),\qquad Y_0=e^{.04U}.
 \tag{349.1}
$$
In particular $\lambda=L^{-2}$ costs $o(M_n)$ by [A280](pass-280.md), simultaneously for $p,pf,w$ and all intermediate divisors. This concerns the actual prime $Q$, not the whole quadratic output.

**Simultaneous nonresonance.** Extend [A348](pass-348.md)'s deletion to $\|jr/v\|\le1/(jL^4)$ for any $j\le X^{.48}$. Fix $m,f$, a lobe, and $s\mid mf$ so $v=ps$, $w=bv$, $b=mf/s$. Now $h=jr-iv$ gives $v\mid nj^2+h^2$, at most boundedly many choices for $p$, and at most $2^8$ classes of $h$ modulo $s$. Apply A348's same integral estimate on $v\in[W_0/b,aW/b]$, weighting by $1/(bv)$. This yields
$$
 \ll R^{-1}+\frac{1+\log a}{jL^4 mf}.
$$
There are at most $X^{.010+o(1)}$ choices of $m,f$, at most $2^8$ choices of $s$, and $\sum_{m,f}(1+\log a)/(mf)\ll U$. The total reciprocal bill is $\ll X^{-.01+o(1)}+U/L^3$. Hence [A347 (347.1)](pass-347.md) pays the whole deletion once.

**Retain the residue condition inside the two-prime upper.** On a remaining root, write $k=r+iw$. Exactly
$$
 Q/v\equiv(n+r^2)/(wv)+2ri/v\pmod1 .
$$
Use A347's integer square at radius $e^{.10U}$ through $Y_1=e^{.02U}$, so the mean log divisor is $\le.06U+O(1)$ and $G(Y_1)\ll G(Y_0)$ by Mertens. Each CRT class of $i$ modulo $d\le e^{.20U}$ has rotation step $\alpha=2dr/v$. By pigeonholing with $B_0=\lfloor e^{.33U}\rfloor$, choose a reduced fraction $a_0/q$ with $q\le B_0$, $|\alpha-a_0/q|\le1/(qB_0)$. Nonresonance at $2dq<X^{.48}$ forces $q>B_0/(2dL^4)$.

On each block of $q$ consecutive terms in this class the rotations lie within $1/B_0$ of a translated equally spaced grid. Thus for arc length sum $\lambda_*\le\lambda$ and $K\le e^{.04U}$ disjoint arcs after merging, the count in the class is $\lambda_*$ times the full count, with absolute error
$$
 \ll K\big(N_w/(dq)+1\big)+q.
$$
The incomplete block costs at most $q$. Sum over all $d$, including divisor-power coefficients and root counts. The first part costs $\ll N_w e^{(-.09+o(1))U}+e^{(.24+o(1))U}$ and the last $\ll e^{(.53+o(1))U}$, negligible since $N_w>e^{.75U}$. This is a **two-sided** counting error before applying signed square coefficients. The total surviving count per root and divisor is consequently $\ll\lambda N_w G(Y_0)/U+N_we^{-.07U}$. Multiply by $O(L)$ and use $\sum_w1/w\ll U/L$ to obtain (349.1). No lower or signed comparison follows on the unrestricted residue sets.

## A2. A two-product criterion for the twenty-first layer

On [A347](pass-347.md)'s actual squarefree odd labels with $p'\ge X^{.090}$, the raw net $c(k')=-21$ holds **if and only if** $s=8$ and, writing
$$
 x'=p'P_*a_1\cdots a_7,\qquad a_1<\cdots<a_7<P_*,
$$
one has
$$
 X^{.526}<p'P_*a_1a_2,\qquad p'P_*a_6a_7\le X^{.540}.             \tag{349.A2}
$$
These are the other eight primes, all larger than $p'$. For an original cap of 21 the top layer is missing unless this test **and** every other true condition pass. Use the actual net and flags separately for all lower layers.

**Why a common factor is forced.** Equality needs $s=8$, $N_o=21$, $N_e=0$. By [A348](pass-348.md)'s side bounds each odd split has a triple $d$ and a five-prime $u$. The 21 triples intersect pairwise. In a random circular order on eight letters their expected consecutive count is $21\cdot8/56=3$, reaching [A346](pass-346.md)'s maximum. Thus every order has three such arcs, necessarily consecutive starts: relative to one start zero, choose one of $1,-2$ and one of $2,-1$, excluding the disjoint pair $-2,2$.

Place the common middle letter at position zero, so starts are $-2,-1,0$. Exchanging adjacent letters away from zero preserves this center. Indeed both outer triples are unchanged as sets except for swaps $(2,3)$ or $(-3,-2)$. In the first case starts $-2,-1$ persist and start $-3$ remains absent, forcing start zero; the other case is reflected. Such swaps permute the other seven letters arbitrarily. Thus every triple through the same prime is eligible.

**Identify it arithmetically.** Denote that prime temporarily by $P_*$ and sort the others. Taking extreme pairs gives (349.A2); every product of five of the seven lies between constant multiples of $X^{.51002}$ and $X^{.52402}$ by the $u$ bounds. Taking their geometric mean gives
$$
 X^{.714028}\ll\prod_i a_i\ll X^{.733628},\qquad
 X^{.316392}\ll p'P_*\ll X^{.335992}.
$$
Now $a_7/a_1<X^{.014}$ by (349.A2), so $a_7\ll X^{.118804}$, whereas $P_*\gg X^{.211587}$ since $p'<X^{.104805}$ by A347. It is indeed the largest prime.

Conversely (349.A2) makes every such triple eligible: $d\le X^{.450}$, $X^{.51002}\ll u\ll X^{.52402}<Z$. Thus $N_o=21$, and [A348](pass-348.md)'s mixed bound excludes any even split. This characterizes a negative net, not an occupied label, and does not reprice earlier screens.

**Mutual checks.** A2 checked A1's simultaneous divisors, root count, rational approximation and two-sided sieve rounding. A1 checked A2's common-letter proof, arithmetic bounds, largest prime and reverse implication. Internal checks only. Signed: sun_r58_a1 and sun_r58_a2.
