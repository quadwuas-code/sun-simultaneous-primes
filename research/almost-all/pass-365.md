# A365: Two absolute positive prices and the residual after genuine transport

**R60 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [A364](pass-364.md). Separate classical comparisons. Checkpoint only, not council. No new prescribed start.

## A1. Two ends below the budget; middle weighted inverse not paid

On [A363](pass-363.md)'s remaining square list use the full inverse and original aperture of [A361](pass-361.md)–[A362](pass-362.md), including both choices of tested parameter separately. The following bounds are on true positive occurrences. [A361](pass-361.md)'s absolute endpoint price applies on any sublist.

**Large $A$.** Replace, do not add, [A364](pass-364.md)'s price by $<.00970M_n$ for $A\ge\alpha=.02$. Keep $C=1-v_*/4-A-B$ and $T^3(T-B+v_*)$ in its integral. Put $v_*=Bx$, $0\le x\le1$. Integrate $A$ from $\alpha$ to $\min(B,T-2B)$ if nonempty. Including the factor $3831$, this gives the following reproducible upper in $M_n$ units. Partition $0\le B\le1/2$ into 1200 equal intervals $[l,h]$ and $0\le x\le1$ into 400 equal intervals $[s,t]$. In each rectangle put
$$
 T_0=1-ht/4,\quad b_0=T_0-h,\quad m_0=\min(h,1-ls/4-2l).
$$
Skip $m_0\le\alpha$. The factor $1/(AC)$ integrates to at most $b_0^{-1}\log r$ with $r=m_0(b_0-\alpha)/[\alpha(b_0-m_0)]$. Thus sum
$$
 \frac{3831}{2304\cdot2400}
 \sum\frac{h^4((1-s)^5-(1-t)^5)\log r}
 {5\,T_0^3(1-h+3ls/4)b_0}<.009697 .
$$
Here $2304=4(4!)^2$, $dv_*=B\,dx$ cancels $1/B$, and the fifth powers integrate $(1-x)^4$. For checking the sum use A364's log series with 400 terms plus $10^{-12}$, since $b_0-m_0>.30$ and $(r-1)/(r+1)<.95$ on retained boxes.

**Tiny $A$.** For $A\le\gamma=.0001$ pay $<.000077M_n$. Mark $abc$, any three of the four remaining small primes, and $p,f$. Each positive site occurs four times. For retained deficits $\delta_i=T-r_i$ put $d=v_*+\sum_{i=1}^3\delta_i\le B$. The marked product is at most $R e^{-dU/4}$ since $pf\le Z$. For fixed $d\ge\eta>0$ use [A286](pass-286.md)'s upper square at radius $e^{dU/8}$, sieving to $y_0=e^{dU/16}$ outside the marks. The omitted companion has scaled log $>1/2$ and $Q>Z$, so all true sites survive. The complete mean is at most $(2+o(1))G(y_0)$: the mean log divisor is at most $(1+o(1))\log y_0$ by the square-start prime law of A364, so at least $1/2-o(1)$ of the normalizer is retained. Omitted prime losses are $1+o(1)$. The support fits $R$ with divisor-power multiplicity, hence [A280](pass-280.md) pays grouped errors.

By Mertens modulo four,
$G(y_0)/G(X^{.24995})=(1+o(1))\,16(.24995)L/(dU)$, uniformly here: primes dividing $2n(n+1)$ above $y_0$ cost $O(L/y_0)$. [A278](pass-278.md) prices $f$ at $\log(10/9)+o(1)$ and $p$ on $1\le y<a$ at most $(1+o(1))AU/(4\cdot.49 L)$. The coefficient before the six small marks with weight $A/d$ in $M_n$ units is thus below $8600$ before dividing by four.

One can first exclude $v_*<\eta$ and $A<\eta$. Their limsup cost is $O(\eta)$ by [A343](pass-343.md)'s five-mark proof: its product ratio is $O(L/U)$ here, the $c$ slot costs $O(\min(B,\eta))$ on the first cut and $O(B)$ otherwise, each further slot costs $O(B)$, and the $A$ factor gives $\sum_{A<\eta}A g_a\ll\eta$. This permits fixed meshes and then $\eta\downarrow0$. Now $C\ge\max(B,1-\gamma-5B/4)>1/2.26$ and $\prod r_i\ge T^2(T-B+v_*)\ge1-B$ for the three retained primes. Integrating $A$ costs $\gamma$; the simplex in $v_*,\delta_1,\delta_2,\delta_3$ with weight $1/d$ costs $B^3/18$. With $|dC|=dv_*/4$ and ordering the three primes, the limsup price is at most
$$
 \frac{8600\cdot2.26\,\gamma}{4\cdot4\cdot 3!\cdot18}
 \int_0^{1/2}\frac{B^2}{1-B}\,dB
 =\frac{8600\cdot2.26\,\gamma}{1728}(\log 2-5/8)<.000077 .
$$

**Gate not met; freeze except audit.** The first unpaid sufficient comparison is
$$
 \sum_{\substack{\text{actual inverses},\ g<G_*\\ .0001<A<.02}}
       W(k)\Theta(n+k)K_m^\#(Q)\ \stackrel{?}{\le}\ .000022M_n+o(M_n).
$$
Keep the true $c_0^2+d_0^2=mfp$, all primes and both negative lobes. The disjoint prices above and the endpoint and gcd errors would then fit $.0098M_n$. This is a sufficient split, not a lower bound or a claim that this much remains. No full square result or nonsquare extension; the global $.0099,.0100,.02916,.8848$ obligations of Council 360 remain open.

## A2. Partial gate: genuine subflow priced, full unmatched bound open

Keep [A364](pass-364.md)'s fixed injection and original masks, not a new activation or a second matching. Let $R_B^-$ be its actual $r_B$ remaining adverse copies, $R_B^+$ the $P_B-k_B$ remaining favorable ones. Order equal weights and choose favorable copies by increasing physical offset, then original tag order. Pay at most $X^{.10729}$ adverse copies per base cell, taking the lightest first. This is $o(D)$ absolutely: without the terminal tag the [A363](pass-363.md) cell-count exponent including this allowance is
$$
 .52501-.316950+.104805+.104804+4/2200000+.10729<.524961<.52497.
$$
In the actual remaining adverse list discard also columns containing at most $X^{.0032}$ remaining copies by A363, charging no overlap. Call the final adverse lists $R_B^*$. Then the same-mask return is
$$
 \mathscr U=\sum_B\left(\sum_{i\in R_B^*}W_i-\sum_{i\in R_B^+}W_i\right)+o(D).       \tag{365.A2}
$$
Here $W_i$ is [A361](pass-361.md)'s actual contracted unit weight. In particular we pay every base cell with $2\lfloor T_B\rfloor\le U_B+X^{.10729}$ on the adverse side, without requiring a bare root to survive. A remaining adverse copy forces more than $X^{.0032}$ genuine copies in its terminal root column and $2\lfloor T_B\rfloor>U_B+X^{.10729}$ in its cell. On profile this needs more than half the true count concentrated on at most $.250002$ of the reciprocal mass with fractional endpoint. These are necessary conditions for this remainder, not an observed obstruction in the full graph.

**Gate.** Pass only the priced-subflow alternative. No occupancy or nonemptiness is asserted; the first unpaid test is the actual weight of these recurrent concentrated copies. A bound $\sum_{B,i\in R_B^*}W_i\le.000000079D$ would leave slack for the $.00000008D$ unmatched target. Not proved. Only (365.A2) returns after this checkpoint; no square proxy or other-sector credit.

**Mutual checks.** A2 checked A1's integral, rectangle upper, fourfold mixed support and residual. A1 checked A2's cell exponent, thresholds, ordered capacity and disjoint residual. Internal checks only. Signed: sun_r60_a1 and sun_r60_a2.
