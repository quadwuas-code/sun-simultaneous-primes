# A377: Audit of the square normalization and physical block exponents

**R61 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [A376](pass-376.md). Separate classical comparisons; no new prescribed start. Audit only.

## A1. Audit of the moving square and the direction of the product ratio

No change to [A375](pass-375.md)'s failed gate. Expand [A373](pass-373.md)'s correction at a prime $q$. Its last two possible coefficients are
$$
 b(q^2)=\chi(q)/q^2-h(q)(1+\chi(q))/q,\qquad b(q^3)=h(q)\chi(q)/q^2.
$$
At an ordinary split prime $h(q)=2/(q-3)$, so $b(q)=6/[q(q-3)]$. An inert prime contributes just $1-t^2/q^2$; at two the factor is $1-t/2$. Even at an exceptional split prime, $0\le h(q)\le2/(q-3)$ and the signed local factor at one is at least $(1-1/q)^2$. Through $L^2$ the reciprocal loss is therefore $O(\ell)$ by [A367](pass-367.md), not a product over all primes with dimension two. The absolute coefficient product costs $O(\ell)$ by the same calculation.

Explicitly the normalizer's main term from $h_0$ is
$$
 L_0 K\log V,\qquad
 K=\prod_q(1+h(q))(1-1/q)(1-\chi(q)/q).
$$
Indeed $\sum_{s\le v}h_0(s)=\sum_{m\le v}m^{-1}(L_0+O(m/v))$. Extending the main term in the convolution to all $s$ costs at most a constant times $\sum |b(s)|(1+\log s)$, since $\log V\le\log s$ on its tail. The relative error is $O(\ell^3/\log V)=O((\log\ell)^3/\ell)$. This remains small at the smallest permitted $d$. Since $1+h(q)=(1-g_q)^{-1}$, taking the reciprocal puts **$G(z)$ in the numerator**, and $L_0$ cancels. Restoring any of the six omitted marks changes the product by a relative $O(e^{-.000025 U})$. This checks the weighted upper, not a density for true prime completions.

## A2. Audit the physical endpoint and label powers without rounded decimals

Use exponent units $1/11000000$ throughout this check of [A371](pass-371.md)–[A372](pass-372.md), suppressing $\#E\,H$ and polylogarithms. The [A271](pass-271.md) reference exponent is $5774670$, from $M\lambda^2$. The low-activation and weight-variation exponent is $5775110-451=5774659$. The full-block cap exponent is
$$
 5775110-3486549+3486010=5774571.
$$
The margins are respectively 11 and 99 units; neither is a logarithmic tie. A physical integer interval can meet at most two partially occupied grid intervals. Their cap has exponent $3486010$; even charging their entire true support instead, as in [A373](pass-373.md), has exponent only $3486549$. Use disjoint bills or a union upper, never extra favorable credit.

On the larger-block test, $d_J>\lfloor X^{.31691}\rfloor$ means the integer $d_J$ exceeds $X^{.31691}$ strictly. Count the actual unmatched copies chosen in that block, not every possible choice of an injection. The three distinct ordered primes give $m>Yz$ of lower exponent $1144005$; at most eight roots per $m$ (a ramified prime has one) and four layers per offset suffice. Other tags cannot multiply a genuine copy at fixed offset and layer. Thus the distinct-label lower exponent is
$$
 3486010-(3486549-1144005)=1143466.
$$
The support ceiling from $m\le Yz^2$ is $1144010$, still 544 units away. The diagnostic concerns only this subset and block. It neither pools other lags nor detects true favorable occupancy.

**Mutual checks.** A2 checked A1's local factors, convolution tail and sign of the product ratio. A1 checked A2's integer margins, clipped ends, root counts and label gap. Internal checks only. Signed: sun_r61_a1 and sun_r61_a2.
