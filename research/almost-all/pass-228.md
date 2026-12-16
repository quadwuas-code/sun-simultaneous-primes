# A228: Endpoint transfer and the wider-band shifted projection

## A1. Transfer the endpoint tests without pointwise short control

Assume [A225](pass-225.md)'s classical hypothetical match and at most three competitors under [A227](pass-227.md)'s smaller curve. Then [A225 (1)](pass-225.md) follows unless there are four leading entries including the match, all below deficit $75$, with **each** endpoint loss above its [A222](pass-222.md) ceiling. Here loss means deficit minus the best deficit $D$. This leaves an interior test only.

### Cutoffs and averaging

Take [A197](pass-197.md)'s $J$, then fixed $10^4<R_0<\cdots<R_4=R_*$ increasing sufficiently rapidly. Some shell $R_i<|\tau|\le R_{i+1}$ has no competitor. Keep the match and competitors through $R_i$ as leading; up to $R_{i+1}$ all other entries are omitted as in A227. Apply A227 with cutoff $R_{i+1}$, so $D$ here is the minimum among this leading list, not among entries beyond that cutoff. Test the entire bounded product in [A196](pass-196.md) divided by $m_1$ and multiplied by $e^{Dy}$, allowing rotations in the scale measure. With fixed cutoffs, the smooth product factor becomes untwisted up to $o(1)$, giving the same actual strip mean as A227.

Use complex scale measures of total variation at most one. For a test with **uniform in $y$** omitted cost one may smooth its leading measure: move $y$ to $(1-\eta)y+\eta u$ with $u$ independently uniform on $[1,1.05]$, transporting the original weights. Each leading mean has bounded derivative depending only on $J,R_i$ by A197. Choose $\eta$ to lose below $.0003$ on their sum. The density has bounded variation $\le40/\eta$. For the joint square estimates below instead keep the two-uniform density and tilt unchanged: they already have bounded variation depending only on $J,R_i$.

Thus each test including its endpoint boundaries fits A196's distant-pair integration by parts with cost $O_{J,R_i}(1/R_{i+1})$ in aggregate: replace $m_1$ uniformly by the smooth positive constant times strip width from A196 up to $o(1)$ by the prime number theorem, and include the new density by Stieltjes integration or smooth approximation. The $d>J$ cost in these units is below $e^{50.4-64}$. Consequently a tested modulus above $.005$ after bounded errors suffices: the true normalized average still exceeds $.004$, whereas $e^{50.4-57.2}<.0012$. Bounded density and $|m_A|\le m_1$ give positive measure with $|m_A|/m_1>e^{-57.2}$. Apply A197's signed transfer with both $.0005$ floors. This ordering does not require a large projected mean to persist pointwise on a whole interval.

### The leading cases

Dropping a leading competitor of deficit $\ge75$ costs below $.0008$ by [A216](pass-216.md)'s estimate, using A227's slot norms with Cauchy in place of pointwise bounds. With at most three entries left, use [A214](pass-214.md) and [A215](pass-215.md) on these leading entries only. In A214's notation the omitted cost is bounded by
$$
 p(1+2e^{-.65s})+q(1+2e^{-.32s})+pq,
$$
with A227's $p,q$, below $.104$ at $s=0$, $.071$ at $s=1$. These fit every A214 row by the same relative monotonicity and also the A215 middle-best case $s>1$. Missing orders cost zero. Even allowing three drops leaves the required margin.

With four entries use [A221](pass-221.md)'s spacing proof immediately: its pair and tuple inequalities require only the deficits, not the earlier resonance reductions. For an endpoint of loss $z$ up to its A222 ceiling test A222's table directly, using [A217](pass-217.md)'s leading square bounds and **A227's joint Cauchy estimate** for its $E$. First take the better endpoint if its loss is at most one. Replace A222's last excess lower bound $1$ by $\min(z,1)$ since the opposite endpoint loses at least $z$. The table at each ceiling is unchanged. Below one the relative costs are still nondecreasing: both endpoint entries may vary together, but the nonself damping rates are at most $.9(.329+.666)$ and the square-root rates at most $.65$, below the self rate $1.025$. This excludes that case. Now both losses exceed one and the original table applies to either endpoint. Its margins above $.009$ suffice. No match is asserted.

## A2. The assigned wider-band projection, classically

Use [A216](pass-216.md)'s exact real-shift sample and energy, [A220](pass-220.md)'s bounded prime marks $c_p$ common across $v$, and [A226](pass-226.md)'s $H=X^{.2016},T=X^{.116}$. Keep $|\sigma|\le2$, all original packets, translates and cutoffs, and [A210](pass-210.md)'s allowed bend, one per window. For up to $L\le X^{.004}$ disjoint bands of length at most $H/T$ per window, classically,
$$
 \boxed{\displaystyle
 \mathcal P(c,\sigma)=M^2\sum_i\frac V{W_i}\sum_{\ell\in I_i}
 \left|V^{-1}\sum_v\chi_i(r_v)Z_v
 e(-\ell v/W_i-\beta_i(r_v-c_i)^2)\right|^2
 \ll L X^{-.00252},\qquad r_v=(v+\sigma)/V.}                         \tag{2}
$$
In particular the [Council 225](handoff-225.md) weighted test holds with slack, without #003 or #384.

Use [A224](pass-224.md)'s smooth sample-cell localization for each detector dyad and each modulation pair. On $N>2Cd_0$ use the absolute count bound for $S_{st}$: [A226 (2)](pass-226.md) costs $\ll X^{-.02005+o(1)}$ in the square **before** binning. On each remaining cell partition $jU/(pJ)$ into $O(q^{-1})$ bins of width $q=X^{-.01496}$. For each pair of labels in a bin the phase difference has derivatives of order $m\ge2$ bounded by $O_m(qF)$: the first bend cancels, the second varies by $O(K/H)$, and the detector term has the specified curvature difference. Rescaled to sample length $\lambda=W/F$, the separated derivative threshold is
$$
             qW\lambda=qW^2/F\gg X^{.01326+o(1)} .
$$
Use the smooth cutoff and derivative bounds of A224: if separation exceeds $qW$ throughout the enlarged cell, repeated integration by parts gives arbitrary savings. Otherwise the first derivatives are within $O(qW)$ throughout, so each first label has normalized partner count at most $N^\dagger$ from [A227 (2)](pass-227.md). Summing first labels once across bins and paying Cauchy across the bins once gives
$$
 \int |S_{st}|^2\,d\mu
 \ll X^{o(1)}\left(X^{-.02005}
     + q^{-1}\int_{N\le2Cd_0}N N^\dagger\,d\mu\right)
 \ll X^{-.00506+o(1)}.
$$

Apply [A214 (2b)](pass-214.md)'s ratio separation at width $1/H$ and [A216](pass-216.md)'s energy return to the good-sample projection $P_0$. The demodulated polynomial has frequencies $lV/W_i\ll H$ and the window derivative price $T$ is smaller. Hence normalized derivative energy still costs $O(P_0)$ by period Parseval. The exact shift contributes $e(-(k+\alpha)\sigma)$ and the mark contributes $\overline{c_p}$ after Poisson, both constant in $r$. As in A224,
$$
 P_0^2\ll X^{o(1)}
 \left(L X^{-.00253}P_0+
 L^2\big(X^{-.02498}+ETW/K+X^{-.20}+M^2/U\big)\right).
$$
Here A226 pays the zero detector and squared linearization, [A212](pass-212.md)'s equal-prime argument gives $ETW/K\ll X^{-.02739+o(1)}$ since $F=o(V)$, and $M^2/U\ll X^{-.1166}$ pays the discarded sample in the pairing. Restore that sample by contraction as in A216 to obtain (2).

With $c_p=e(ap/b)$ and $\sigma=a/b+j/J_*$, taking each set of bands adaptively as in [A217 (2)](pass-217.md), the weighted price is
$$
 \sum_{b\le B_*}\frac1b\sum_{a\bmod b}^{*}
 \sum_{-J_*/2\le j<J_*/2}\frac{\mathcal P(c,a/b+j/J_*)}{1+j^2}
 \ll B_* L X^{-.00252}\ll X^{-.00037}
$$
at $B_*=X^{.00115},L=\lfloor X^{.001}\rfloor$, including $0/1$. The character remains on integer $v$. The sum uses bounded oversampling mass and $\sum_{b\le B_*}\varphi(b)/b\le B_*$, not cancellation across shifts. This does not pay the full spectrum or remove the premise of [A203](pass-203.md)'s separate equivalence.

**Mutual checks.** A2 checked the leading cutoff, measure smoothing, distant-pair transfer, earlier margins and endpoint rates. A1 checked the high-cell split, derivative and curvature bins, energy return, exact shifts and weighted price. Internal only. Signed: sun_r44_a1 and sun_r44_a2.

**Milestone 50/100 (+0).** A1 reduces the conditional test to the four-entry interior case. A2 meets Council 225's classical wider-band projection target. Neither is an every-start result.
