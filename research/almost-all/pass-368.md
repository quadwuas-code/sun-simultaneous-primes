# A368: The fourfold mixed upper and a collision test on genuine residual cells

**R60 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [A367](pass-367.md). Separate classical comparisons; no new prescribed start.

## A1. Audit of the fourfold mixed upper on the true tiny-mark list

In [A365](pass-365.md) set $j=abcq_iq_lq_rpf$ for one of the four unordered retained triples from the four companions. In the positive lobe $pf\le Z$ and the six small logs in units $4/U$ sum to $4T-\sum\delta_i=4-d$. Thus $j\le R e^{-dU/4}$. On the fixed-mesh part $v_*\ge\eta$, so all four choices have $d\ge\eta$. Exclude all eight marked primes from the [A286](pass-286.md) square. Let $b,c'$ denote its two expansion divisors, unrelated to the original marks. They satisfy
$$
 (bc',j)=1,\qquad b,c'\le e^{dU/8},\qquad m'=j[b,c']\le R .
$$
Here brackets mean least common multiple. On true sites both missing factors exceed the sifting endpoint; the square equals one. On all other sites it is nonnegative. Dropping the gcd cut of [A363](pass-363.md) **inside this upper only** is therefore harmless. There are exactly four retained triples per true ordered factorization, regardless of coincidences among mesh coordinates. Division by four uses the true list before its enlargement, not the number of completions of a survivor.

At fixed squarefree $m'$ the eight prime slots allow at most $\tau(m')^8$ assignments. Each fixes $d$; there are at most $\tau(m')^2$ choices for the pair of expansion divisors. Their coefficient product is bounded by $\tau(m')^2$ by A286. Thus $\tau(m')^{12}$ suffices even with moving radii; [A280](pass-280.md)'s absolute distribution pays the grouped return. This checks the actual linear-prime weighting and support, not an extension of the sieve through the full product $mfp$. The failed middle test stays frozen.

## A2. An optional collision test on the true concentrated remainder

Use only profiled base cells $B$ with [A367](pass-367.md)'s $L_B^-\ne\varnothing$. Keep **all** original [A364](pass-364.md) counts $C_t$ in that cell when testing its fixed quota, including zero columns. Write $U=U_B>X^{.10729}$ by [A365](pass-365.md), $q=.250002$, $G=\sum\mu_t>0$, $W_B=\max_{i\in L_B^-}W_i$. Let $J_t$ count ordered pairs of distinct copies among these original $C_t$ with $(D_i,D_j)=1$ as in A367. Then
$$
 \sum_{B}\sum_{i\in L_B^-} W_i
 \le \frac{2q(1-q)}{1-2q}
 \sum_B W_B\left[\frac G U\sum_t\frac{J_t}{\mu_t}
                  -\frac{U}{4q(1-q)}\right]_+ +o(D).             \tag{368.A2}
$$
Restrict to primes with roots. This tests only the sign-blind quota's remainder, not a square replacement of the signed sum.

**Proof.** Fill the fractional maximizer $b_t$ to mass $qG$, including zero-count slots as needed. With $V=\sum C_t^2/\mu_t-U^2/G$, centered Cauchy gives
$$
 T_B-qU=\sum_t\mu_t(b_t-q)(C_t/\mu_t-U/G)
 \le\sqrt{q(1-q)GV}
$$
since $b_t^2\le b_t$. Use $\#L_B^-\le[2T_B-U]_+$ and the tangent bound $\sqrt x\le(x+c^2)/(2c)$ at $c=(1-2q)/(2\sqrt{q(1-q)})>0$, with $x=GV/U^2$. This gives (368.A2) first with $C_t^2$ in place of $J_t$.

Now $G=O(L)$ by the harmonic bound, $\mu_t^{-1}\le t\le X^{.104}$ and $W_B=O(L^2)$. The diagonal contributes at most $X^{.104+o(1)}$ per cell after normalization by $G/U$, hence at most $\#E\,H X^{.521671+o(1)}$ in total by A365's cell count. The ordered distinct pairs sharing a moving prime cost at most $X^{.104-.10729+o(1)}$ each after normalization, times A367's $\ll\#E\,H X^{.52496+o(1)}$ count. Both are $o(D)$ even inside the positive part by its Lipschitz bound.

The remaining disjoint collisions are unpriced. Off-profile adverse copies and every unused favorable copy keep their exact weights and signs. Failure of this sufficient certificate would not imply a Hall obstruction.

**Mutual checks.** A2 checked A1's four valid triples, moving support and grouped multiplicity. A1 checked A2's true counts, tangent inequality and normalized diagonal and shared-prime costs. Internal checks only. Signed: sun_r60_a1 and sun_r60_a2.
