# C288: Fractional composite charges and a local six-slot covariance

**R52 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 280](handoff-280.md), [C287](pass-287.md). Under external #384, C1 removes a genuine part of the nine-factor loss while keeping the short mean and shell accounting. C2 shows that products of lower-order local averages cannot by themselves violate the common matrix test. Neither the remaining composite loss nor the full six-slot term is bounded as needed. No unresolved A011-deficient start is certified.

## C1. Reuse the full cover on the actual residual, including its fractional 2–9 charges

Keep the [C287](pass-287.md) marked sum $W(Q)$ from its three rows, **not** the unrelated $W=1$ in (403). Define on the original $\mathcal C_n$
\[
 \theta(Q)=1_{P^-(Q)>X^{.0075}}\,(1-W(Q))_+,\qquad
 S_\theta=\sum\theta(Q)\log Q,\qquad
 T_\theta=\sum_{Q\ {\rm composite}}\theta(Q)\log Q .
\]
By (414)'s proof the **whole** upper on $\sum W$ above that roughness is $.686\,U(.0075)$, not merely an upper on occurrences with ten factors. Consequently under #384 on every row
\[
 \sum\theta>.149\,U(.0075),\qquad S_\theta>11.70\,B_n^{\rm sh},\qquad
 H_n=-U_n+S_\theta-T_\theta .                                             \tag{416}
\]
Indeed every true prime has $\theta=1$, every survivor with at least ten factors has $\theta=0$, and any fractional deletion on composites subtracts the identical amount from both sides of the count difference. This is not an extra credit: use **either** (416) **or** C287's unweighted version. No transformation inside the first-dyad projection is made.

**Strict improvement in support and weights.** For nine factors repeat the C287 hinge argument with $l=9-h$. For $h=5,6,7,8,9$ small factors the lower minima of the cover are respectively
$.544296968,.464463045,.39598524,.373006095,.270868752$,
at total small exponent $u=.06003,.30753,.55503,.82003,1.05003$. Hence every nine-factor debit now costs at most $.72914\log Q$. Moreover if the largest prime has exponent at least $.651$, the other eight have sum below $.4$. At most one of them is large. With all eight small the quadruples alone give
$.0561{8\choose4}(.505-4\cdot.4/8)=1.197735$.
With seven small, $u\le.17$, the quadruples and mixed triples on the eight give at least
\[
 .0561{7\choose4}(.505-4u/7)
 +.0725{7\choose2}(.415-2u/7-(.4-u))\ge1.00854 .
\]
Thus this entire nine-factor range has **zero** residual weight. For eight factors with largest exponent at least $.90$ the remaining seven are small with total below $.151$, giving at least $.822$ from the quadruples alone and leaving at most $.178\log Q$.

The exact sufficient test is $T_\theta\le S_\theta-(U_n-U_n^*)-2\epsilon LC_n$. The original $11.69\,B_n^{\rm sh}$ upper would now suffice on this smaller weighted residual. This does not settle even the two-factor part: every semiprime in $\mathcal R$ has $W=0$, since its only possible two-large mark exceeds the tangent cutoff. No named hit follows.

## C2. Remove every disconnected product in the common squared test

Under #384, [C282](pass-282.md)'s common test reduces to one **connected six-slot** quantity on genuine [C287](pass-287.md) packets, not six separate size estimates. Use $\tau=.02525$, $W=X^{.157}$ and a fixed nonnegative smooth probability density $\psi$ on $[-1,1]$. Define the height average
\[
 M_y(f)=\int\psi(u) f(y+Wu)\,du .
\]
For $p\ne q$, nonprincipal $\chi\bmod p,\xi\bmod q$, let $F$ be the three conjugated packets $\overline{R_{j,\chi}}$ and the three $R_{j,\xi}$. Form the joint cumulant
\[
 K_y(F)=\sum_{\pi}(-1)^{|\pi|-1}(|\pi|-1)!
           \prod_{B\in\pi}M_y\!\left(\prod_{i\in B}F_i\right),
 \qquad I^\circ_{\chi,\xi}=\int E(y)K_y(F)\,dy ,
\]
summing over set partitions of the six positions. For $I_{\chi,\xi}=\int E\overline{Z_{p,\chi}}Z_{q,\xi}$ we have
\[
 \sum_{p\ne q}\frac{p^2q^2}{(p-1)^3(q-1)^3}
       \sum_{\chi,\xi\ne1}|I_{\chi,\xi}-I^\circ_{\chi,\xi}|^2
                    \ll X^{.03475+o(1)}.                                \tag{417}
\]
Thus the original $.03477$ test is equivalent at its exponent with $I^\circ$ in place of $I$ by the triangle in this weighted norm.

**One block.** Telescoping, (415) and Cauchy price the packet replacement at $S^2X^{-\tau+o(1)}$ in summed squares. Local averaging changes the full integral by $\ll W X^{-.4698+o(1)}$ per entry since each dyad of $E$ has derivative integral $O(1/T)$ and the packets are bounded on the enlarged support by the same proof. No independence of heights or zeros is assumed.

**More than one block.** For these terms replace packets by their **smoothed** normalized prime slots at uniform cost $N^{-1/6}X^{o(1)}$ per entry by C287's contour and power estimates. All factors cost $X^{o(1)}$. Every proper partition contains a block of size at most three. If its signs are unbalanced, the log frequency has magnitude $\gg\log N$ and smooth averaging saves arbitrary powers even by counting. Otherwise it is one opposite pair. Its local moment has coefficient on $x,x'$ equal, apart from the characters and $(x'/x)^{iy}$, to
\[
 N^{-1}w_j(x/N)w_k(x'/N)\int\psi(u)e^{iu W\log(x'/x)}\,du .
\]
This is negligible unless $|x-x'|\le X^{.1764}$ since $.157+.1764>1/3$. Bound the other block moments first, then apply Cauchy against $E(y)$, leaving the integral of the squared pair moment. This is precisely [C283](pass-283.md)'s character-average **intermediate bound** in (408), before treating prime-ratio repeats, with the displayed smooth mask. Hence its summed price is $\ll X^{.034744+o(1)}$. The finite partition coefficients are harmless. This proves (417), retaining the actual covariance on each packet of height radius $X^{.02526}$ inside each short averaging interval. The signed connected integral itself still needs arithmetic cancellation.

**Mutual checks.** C2 replayed the weighted reassembly, all five nine-factor minima, dominant-factor subranges and semiprime exception. C1 checked the packet replacement, height translations, character normalization, proper partitions and short ratio costs. Internal checks only. Signed: sun_r52_c1 and sun_r52_c2.
