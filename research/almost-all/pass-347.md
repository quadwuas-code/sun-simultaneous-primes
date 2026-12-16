# A347: A true two-prime progression bound and explicit layer caps

**R58 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [A346](pass-346.md). Classical, separate supports. No new prescribed start.

## A1. A uniform two-prime upper on the exact full mixed progressions

For [A346](pass-346.md)'s genuine $w=mfp$, $r$, $N_w$ and $G=G(z)$, set $Y_0=e^{.04U}$. Then
$$
 C_{w,r}\ll N_w G(Y_0)/U.
$$
Indeed for $v\le Y_0$ prime, $v\nmid w$, the progressions $k=r+jw$ give a bijection modulo $v$. The local fraction retaining both primality conditions is
$$
 (1-1/v)(1-g_v):
$$
first exclude the one linear class, then use [A277](pass-277.md)'s exact unit-root count on $x$ since division by $w$ is invertible. Omit $v\mid w$, at cost $1+o(1)$ in product since only nine primes are involved, all exceeding $t$. Both genuine primes exceed $Y_0$.

Use [A286](pass-286.md)'s integer upper square on $j$ at radius $e^{.25U}$ with bad density $1-(1-1/v)(1-g_v)\le3/v$. The mean log divisor is at most $.12U+O(1)$, leaving a constant fraction of the normalizer. The finitely many small primes have survival bounded below uniformly: modulo two the linear unit forces a quadratic unit, and at odd primes the quadratic roots cannot fill the units left by the linear test (at three, if $-n=1$ one root is already the forbidden linear class). Larger local reciprocals are $1+O(1/v)$, so the square coefficients are divisor-power bounded. CRT rounding summed through $e^{.50U}$ costs $e^{.50U+o(U)}$, using at most $3^{\omega(d)}$ classes per squarefree $d$. This is negligible even individually by $N_w>e^{.75U}$ and $G(Y_0)\gg U^{-2}$. Mertens gives the claimed upper.

**Data-dependent payment.** For any selected set of actual mixed roots $\mathcal A$, even selected after all primality tests, the absolute bill in $M_n$ units is
$$
 \ll\frac{L G(Y_0)}{U G}\sum_{(w,r)\in\mathcal A}\frac1w.       \tag{347.1}
$$
Thus any such set with reciprocal mass at most $UG/(JL G(Y_0))$ costs $o(M_n)$. Failure of the completed $.0099M_n$ comparison would require positive roots beyond [A346](pass-346.md)'s sparse cut of total reciprocal mass $\gg UG/(L G(Y_0))$. This is a necessary mixed support condition only; the total $O(U/L)$ bound need not meet it.

## A2. Explicit caps on the original roots, including the one-layer range

Keep every [A346](pass-346.md) test and write $j=\Omega(d)$, $j'=\Omega(u)$. Each split satisfies
$$
 (p')^{j+1}<X^{.540},\qquad (p')^{j'}<u=x'/(p'd)\ll X^{.52402}.
$$
Consequently every positive [A304](pass-304.md) root cap in the following ranges satisfies
$$
 \begin{array}{c|c|c}
 p'\text{ range within }p'\le X^{.150}
  &s\text{ possible for a negative net}&d_\rho\text{ at most}\\ \hline
 p'\ge X^{.135}&2,4&1\\
 p'\ge X^{.104805}&2,4,6&10\\
 p'\ge X^{.090}&2,4,6,8&21
 \end{array}
$$
Use the strongest applicable row, not three separate bounds. Indeed negative splits need both $j,j'$ odd. From top to bottom their upper pairs are $(1,3),(3,3),(3,5)$; $5(.104805)>.52402$. Apply [A346 (346.A2)](pass-346.md) at each actual witness of the original pre-terminal maximum. For $s=2,4$ the odd bound is one, for $s=6$ at most $\binom52$, for $s=8$ in this table at most $\binom72$. Even total arity cannot realize a positive cap by [A291](pass-291.md). The table does not replace $d_\rho$ or change any prior charge.

**One-layer decision.** In the top row every present root has $d_\rho=1$. A singleton side of a split excludes every other split, since any partition would have one side containing that singleton, contrary to the two-sided antichain. Hence an odd split gives $c(k')=-1$ exactly. If there are no odd splits, $c(k')=0$ when there is no split, and $c(k')>0$ otherwise. The sole layer is missing in either of these two cases or on failure of any remaining true flag; it survives precisely for a singleton split passing all tests. Outside this row a negative net can still leave many missing layers. These statements are on physical labels, not a signed population estimate.

**Mutual checks.** A2 checked A1's local exclusions, integer square, rounding and mixed support threshold. A1 checked A2's odd side powers, explicit caps at the pre-terminal maxima and singleton decision. Internal checks only. Signed: sun_r58_a1 and sun_r58_a2.
