# B048: Reverse P2 on a positive proportion of inputs, including logarithmically short windows

**45/100 (+0).** B1 removes the entire triple debit by retuning the sieve. B2 sharpens the genuine prime-$Q$ divisibility level to every fixed $D<8/17$. Both workers checked both arguments. This pooled milestone does not establish simultaneous primality or an all-input guarantee.

## B1. A positive proportion with prime $Q$ and at most **two** linear factors

For $Y<n\le2Y$, a positive proportion of distinct inputs each have $\gg Y/\log^2Y$ offsets $n/2<k\le n$ such that

$$
 Q=n+k^2\ \text{is prime},\qquad p=n+k\ \text{is squarefree},\qquad
 P^-(p)\ge Y^{.10},\qquad \Omega(p)\le2.
$$

More locally fix $L_0>0$, take any interval $J\subset(Y,2Y]$ and any interval $I\subset(1/2,1]$ with $|J|\ge Y(\log Y)^{-L_0}$, $|I|\ge(\log Y)^{-L_0}$. Then $\gg |J|$ distinct $n\in J$ each have $\gg |I|Y/\log^2 Y$ such offsets with $k/n\in I$. Constants may depend on $L_0$. Neither conclusion says that $p$ is prime.

### A retuned weighted switch

First work on the full high half. In [B045](pass-045.md) retain $c=.10$ but increase $y$ to $.28$, and use **genuine** level $.47058$ from B2 in this pass. No majorant is used on the credit side. On squarefree $Y^c$-rough $p$ put $W=(1-N/2)_+$ where $N$ counts prime divisors through $Y^y$. Normalize by $Z=T_1\bar V(Y^c)$, $T_1=\sum\Theta(Q)$. The [B032](pass-032.md) arrays and B045 calculation give

$$
 \frac1Z\sum W\Theta(Q)\ \ge\
 1-H_{4705}-\sum_{[l,r]}\frac{r-l}{2l}
 \big(1+U_{\lfloor1000(.47058-r)/c\rfloor}\big)-o(1)
 >.34510
$$

eventually. On 10,000 equal cells of $[c,y]$ the two terms before subtraction are $.9961807076\ldots$ and $.6510726917\ldots$ (use exact rational floors).

Five or more factors cannot contribute since $c+4y>1$. Now charge **all** triples as well as fours by B045's integer switch: at each of the thresholds $a=c,y$ take increasing prime factors with first at least $Y^a$ (strict at $a=y$) and second $>Y^y$, no other cut. The two half charges again exactly reproduce $W$, including on triples with largest prime at most $Y^{.400}$. Use $w=(1-u)/2$ in its triple integral and unchanged four-factor formula. Its upper sums with mesh $.0001$ give

$$
 M_3(c)<.88045,\quad M_3(y)<.05882,\quad M_4(c)<.00208,\quad M_4(y)=0.
$$

Here $4y>1$ makes the last shape empty eventually. The [B045](pass-045.md) bound for their total normalized $\Theta(Q)$ debit is therefore

$$
 \le \frac{.2}{.56145\cdot.999}(.88045+.05882+.00208)+o(1)<.33567 .
$$

Thus the **actual** mass of the stated prime-$Q$, linear-P2 rows exceeds $.0094 Z$ since $W\le1$. This removes the balanced triples as well; just changing the reverse level while keeping the old marker threshold would not give this calculation.

### Localization and transfer to distinct inputs

For the restricted population replace $3Y^2/4$ throughout by $\mathcal A=|I|\int_J x\,dx$. This is $\gg Y^2(\log Y)^{-2L_0}$. The genuine switch applies with the same powers: in [B042](pass-042.md)'s geometry the input restrictions are on $n/Y$ and $(k/Y)/(n/Y)$ inside a fixed compact set with $n/Y$ bounded below. Their boundaries are a bounded number of line segments in $(n/Y,k/Y)$, so the same angular and radial mesh brackets lose $O(\delta+1/Y)$ in normalized area uniformly. Use the arbitrary log savings with mesh and transition widths sufficiently small, including the $d=1$ estimate $T_1\sim\mathcal A$. Sieve errors can absorb the same log factors. Nonsquarefree rough $p$ cost at most $O(Y^{2-c}\log Y)$ globally.

In the integer switch at fixed $p$ the new $k$ interval is determined by $p-k\in J$ and $k/(p-k)\in I$. Its length is piecewise linear in $p$ with boundedly many pieces and total variation $O(Y)$, and its integral is $\mathcal A$. The [B045](pass-045.md) rounding, large-conductor and Siegel–Walfisz estimates therefore retain arbitrary log savings. For the shape integral itself, fixing the first factors of product $m$, use partial summation on the last prime with the interval-length weight. Without ordering or threshold cuts on that last prime the result is bounded by $O(\mathcal A/(m\log Y))$ plus $O_B(Y^2/(m\log^B Y))$ for arbitrarily large $B$ in the relevant range $Y/m\gg Y^c$. Thus boundary cells of the exponent simplex still have arbitrarily small relative cost. Away from these boundaries the same main term as in B045 holds with the stated area replacement. Hence the $.0094Z$ lower holds locally, implying $\gg |J||I|Y/\log^2Y$ rows.

Finally let $C_n$ count these rows at $n\in J$. The per-input integer upper of [B044](pass-044.md), now with interval length at most $2|I|Y+1$, yields

$$
 C_n\ll |I|Y\,V_n(Y^{.05})/\log Y+Y^{.48+o(1)}.
$$

Its rounding is independent of the length. The centered product estimate of [B037](pass-037.md) is uniform for $|J|\ge Y^{.998}$, giving $\sum_{n\in J}V_n(Y^{.05})^2\ll |J|/\log^2 Y$ by the same proof or bounded Mertens comparison. Discard $C_n$ below a sufficiently small constant times $|I|Y/\log^2Y$, then use Cauchy on the remaining counts to get $\gg |J|$ inputs. The positive fraction here need not meet a positive fraction in a different orientation; there is no transfer to every input or simultaneous primality.

## B2. Genuine reverse level $D<8/17$ by a first-moment repair

In [B047](pass-047.md)'s dual calculation the previous maximum multiplicity estimate is only needed **once**. This gives [B042](pass-042.md) (1) through every fixed $D<8/17=.4705882\ldots$ on actual prime-$Q$ rows, not the longer majorant with extra terms.

Use B047's notation. For each denominator $t$, write $m_{a/t}$ for the multiplicity of $a/t$ among $r^2/J\bmod1$, in reduced form. In addition to $\max_a m_{a/t}\ll Y^{o(1)}(P+K)/t$, we have
$$
 \sum_{a\bmod t}^{*}m_{a/t}
 \ll \sum_{z_1u^2\ll K/t}\frac{P}{z_1u}
 \ll P Y^{o(1)}.
$$
Indeed write $J=t z_1 u^2$, $z_1$ squarefree. Then $z_1u\mid r$ is still necessary when the numerator varies. The number of its **positive** multiples up to $O(P)$ is $O(P/(z_1u))$ without an additive one. Thus
$$
 \sum_t\sum_a^*m_{a/t}^2\ll Y^{o(1)}P(P+K)
$$
by multiplying the two bounds for each $t$ and summing. The same improvement carries over to neighboring pairs by B047's spacing argument, and to the $J=J'$ contribution with exact collisions only.

In B047's factor grouping replace $[5/11,19/22]$ by $[8/17,14/17]$. The dichotomy still holds since $4(8/17)<2$ and $4/5<14/17$. Type II saves by $D<8/17$ and $5D/2+14/17<2$. In Type I we now have $M\ll Y^{20/17}$, and $P+K$ in B047's final bound is replaced by $\sqrt{P(P+K)}$. The resulting normalized error is
$$
 \ll Y^{\epsilon+o(1)}\sqrt{\frac HY}\,(1+M/Y)^{1/2}
 \left(1+\frac{H\sqrt M\,R^{1/4}}Y\right).
$$
The two exponents before $\epsilon$ are at most $(D-1)/2+3/34$ and $7D/4-14/17$, both strictly negative. In particular $D=.47058$ is allowed, with very little slack; constants are not claimed effective.

The separate smooth signed expansion also works with $e>Y^{.47058}$ and $d>Y^{1.014}$. Indeed [B044](pass-044.md)'s low-linear model has $L\ge Y^{.52942}$, $d'\ge Y^{.52842}$ for the relevant nonzero modes, and $.51425+.0145=.52875<.52942$. The strict normalized tail bound $>-1$ remains open.
