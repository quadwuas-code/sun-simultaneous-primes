# A233: The conditional trace at 9/16 and the moving incidence price

## A1. Recover the endpoint projections and close the assigned trace test

Assume [A229 (1)](pass-229.md)'s classical hypothetical exact match with $\Delta\le48$ and all its hypotheses, replacing the outer count by at most **three** entries, with multiplicity, in
$$
 144<|\tau|\le R_*,\qquad d\le\min(J,\Delta+f(v)),\qquad
 f(v)=8+(25/8)\log\min(v,v_0)+(9/16)\max(0,\log(v/v_0)).
$$
Then the same auxiliary $e=1$ conclusion holds on a set of scales $y$ of measure $\gg1$:
$$
 \boxed{\displaystyle\sup_{\text{allowed interval},\ |u|\le(\log\log Y')^C}
              \sum_D\mathcal T_D^4\gg\log Y'.}                        \tag{1}
$$
Keep the actual moving divisor strip and both $.0005$ floors. This uses neither #003 nor #384. Neither the match nor the count is asserted.

**Reprice the endpoints.** Use [A228](pass-228.md)'s empty shell: fix $J$, then four successive sufficiently separated shells starting beyond $10^4$. Retain the match and competitors through the inner boundary of a shell without competitors. [A231](pass-231.md) and [A232](pass-232.md) apply up to its outer boundary; normalize at the least retained deficit $D$. The leading spacings from [A221](pass-221.md) are independent of the outer ceiling.

In each four-entry endpoint test of [A222](pass-222.md) the two leading RMS bounds are $\sqrt{R_{\rm short}},\sqrt{R_{\rm long}}$ from [A217](pass-217.md). Because these include every diagonal and majorize cross terms nonnegatively, the triangle majorants satisfy
$$
       P_1\le2\sqrt{R_{\rm short}},\qquad Q_1\le2\sqrt{R_{\rm long}}
$$
by finite Cauchy. This uses the **upper bounds**, not the actual norms. Hence [A232 (1)](pass-232.md) costs at most $1.022$ times the old $E$, since
$$
 p_0+2a=.03467<1.022(.03395),\qquad q_0+2b<.00057,\qquad c<.03395(.00057).
$$
Use A228's better endpoint first at loss $z\le1$, replacing the opposite loss lower bound by $\min(z,1)$, then test either endpoint above one. The relative monotonicity applies unchanged to the inflated majorant. Every old ceiling margin exceeds $.009$ and every $E$ there is at most $.0610$, leaving $>.009-.022(.0610)>.0076$. These joint tests already have bounded-variation densities; they need no smoothing.

**Other leading tests.** For the triangle estimates apply A232 at each individual scale, giving at most the old $pQ_1+qP_1+pq$. Dropping an entry with deficit at least $75$ costs below $.0008$ as in [A216](pass-216.md): use this triangle estimate for omitted terms against the **remaining** entries, and the fixed-wave bounds $p_0+a,q_0+b$ for omitted terms against the dropped entry. Thus each other slot costs below $4.1$ in that calculation, without a pointwise far sum. With at most three entries left, the omitted bounds at $s=0,1$ in [A214](pass-214.md)'s endpoint tests are below $.104,.071$, respectively, and [A215](pass-215.md)'s middle test still works as in A228.

With all four below $75$ and both endpoints beyond their ceilings, [A229](pass-229.md)'s interior proof uses only the two triangle prices
$$
 p(2+2e^{-.65})+q(2+2e^{-.32})+pq<.106,\qquad
 p(1+3e^{-.65s})+q(1+3e^{-.32s})+pq<.089\quad(s=1)
$$
and relative monotonicity for $0\le s\le1$ in the second case. Its large-distance, tilted and compact comparisons therefore apply unchanged. In particular the compact margin after rounding and smoothing is still above $.114-.106-.00002-.0003>.005$.

Now apply A228's bounded-density transfer, distant cutoff and [A197](pass-197.md)'s signed sieve. No far-slot square was used, no fourth competitor allowed, and no all-start theorem follows.

## A2. Keep the dependence on the actual shell width

Take one of [A232](pass-232.md)'s one-color, one-band tests at [A231](pass-231.md)'s scales. Set
$$
 q=X^{-.01940},\qquad R=UX^{-.023},\qquad Q=X^{-.01054}.
$$
For $q\le b\le Q$ let $N_b^\dagger$ be [A227](pass-227.md)'s greatest normalized distinct-prime count at each point and entry, over one derivative interval of width $O(bW)$ centered within $O(W)$ and one interval of width $O(b)$ for $jU/(pJ)$. Retain the packet restrictions. Classically for a large fixed $C$,
$$
 \boxed{\displaystyle\int (N_b^\dagger-Cb^2d_0)_+\,d\mu
 \ll X^{o(1)}\frac P U\left(X^\nu+b\delta(1+TV^2/x)\right)
 \le X^{o(1)}(X^{-.02499}+bX^{-.00574}).}                         \tag{2}
$$
In particular one must not bound the error by $X^{-.02498}$ uniformly via the old calculation: $\delta TV^2/x=X^{.01926+o(1)}$.

Indeed [A213 (2a)](pass-213.md)'s frozen intercept applies with $\delta_*=b\delta$. Before division by $U$ the errors $F/H$ and $(W+K/T)R/U$ have exponents at most $.1734$ and $.17861$, strictly below $qW=X^{.18221}$. Also $F/(VP)=o(1/H)$, $R/U=o(q)$ and $PX^\nu/R\le X^{-.00199+o(1)}$. As in [A223](pass-223.md), enlarge the allowed $j$ on each prime block to a single interval of length $O(bJ)$ intersected with each signed dyad **before** using Poisson. Its zero incidence frequency costs pointwise
$$
 \ll b\delta(1+bJ)(P+H)/U\ll b^2d_0,
$$
since $1+bJ\ll b X^{.055}$ even for small $J$, and $(P+H)/U\le X^{-.025+o(1)}$.

For the other frequencies the absolute geometric majorant is independent of both chosen intervals. Integrate it over the **whole** $O(1/T)$ sample range for a fixed ratio cell and window pair, using bounded overlap of the shortened cells, not one full-range estimate per cell. [A221](pass-221.md)'s reduced-determinant count through $P$ costs $X^{o(1)}(P/U)b\delta(1+TV^2/x)$; consecutive blocks beyond $P$ cost $X^{o(1)}(P/U)(X^\nu+b\delta TV^2/x)$. Here $P\gg T$ and the angular tolerances are valid by the bounds above. This proves (2) simultaneously for moving centers without a union loss. It prices incidence, not the oscillatory square.

**Mutual checks.** A2 checked the endpoint inflation, triangle and dropout charges, leading comparisons and signed transfer. A1 checked the frozen intercept errors, zero incidence, moving shell term, integrated geometric count and shortened overlap. Internal only. Signed: sun_r45_a1 and sun_r45_a2.

**Milestone 50/100 (+0).** A1 meets Council 230's conditional trace test. A2 obtains the width-dependent incidence estimate classically. Neither proves pairs at every start.
