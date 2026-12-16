# B270: Balanced primitive boxes and a distinct-site cofactor test

**R50 Persistent. Team B 45/100 (+0) on every-start genuine pairs.** [B269](pass-269.md), [Council 260](handoff-260.md). Ten numbered passes complete. B1 isolates the balanced products in the pointwise obstruction; B2 sharpens a necessary condition for the original cofactor test. Neither a named unresolved start nor the strict high-by-long upper has been settled. Stop for the separate Council 270 gate.

## B1. Only balanced products can carry the remaining named-row correlation

Keep [B269](pass-269.md)'s named high cell, actual root coefficients and deletions. Write $\mathscr P(F)$ for (167) with those retained primitive labels and $F(P)$ in place of $\Theta(P)$ in $T(\chi)$; $w,A_C$ and the true allowed high interval do not change. The sum is real by conjugation symmetry. This pass gives a **classical pointwise reduction**, not a bound on the resulting bilinear sums.

**Replace genuine prime weights with an identity at negligible cost.** At $R_*\le r<2R_*$ the absolute aggregate on a sequence $F$ supported in the cell is
\[
 \ll X^{o(1)}(X+R_*^2)^{1/2}\|F\|_2/X
\]
by B267's argument with at most $O(R_*^2)$ labels and $A_C\gg X/L^J$. Proper prime powers have $\|\Lambda-\Theta\|_2\ll X^{1/4+o(1)}$. Since $R_*\le X^{.6484+o(1)}$, this replacement costs $O(X^{-.1016+o(1)})$. For $Y=(4X)^{1/3}$, $m=\mu 1_{[1,Y]}$, use the exact Dirichlet-convolution identity on $P\le4X$
\[
 \Lambda=\sum_{j=1}^3(-1)^{j-1}\binom3j
      m^{*j}*\mathbf1^{*(j-1)}*\log .
\]
Indeed $\delta_1-m*\mathbf1$ is supported above $Y$, so its convolution cube vanishes through $4X$. Expand the cube and use $\mathbf1*\Lambda=\log$. This is an identity for the prime transform, **not** a new primality assumption on product variables.

**Eliminate the long free variable.** Split every variable into $[B,2B)$ dyads, at most $O(L^6)$ boxes, retaining the exact cutoff on $m$. Suppose some $B\ge X^{.6485}$. This must be a free $\mathbf1$ or $\log$ variable, called $b$. Its complementary product $a'$ satisfies $a'\le4X^{.3515}$ and has divisor-bounded coefficients. On this box restore the primitive labels deleted in (169), (172) and (174) at cost $o(V_D)$ even after summing boxes: their dyadic counts are $\ll X^{.9999+o(1)}$ and every box sequence has squared norm $X^{1+o(1)}$ at most, so (169) still applies. Keep the B269 deletions of original moduli in $B_g$; it is the character subsets, not those moduli, that are restored.

For each actual unit root $u\bmod r$ and $(a',r)=1$ use
\[
 \sum_{\chi\bmod r}^*\overline{\chi(u)}\chi(a'b)
   =1_{(b,r)=1}\sum_{\substack{h\mid r\\a'b=u\bmod h}}\mu(r/h)\varphi(h).
\]
If $(a',r)>1$ the original sum is zero. In the $b$ sum with the literal weight $w(a'b)$ and possible $\log b$, the unit progression modulo $h$ has density $\varphi(r)/(r\varphi(h))$ and error $O_W(L\tau(r))$ by inclusion-exclusion at primes of $r$ not dividing $h$, followed by partial summation. Interval and dyadic cutoffs are harmless. After multiplying by $\mu(r/h)\varphi(h)$ the integral cancels exactly because $r>1$. The total per $a'$ and root is $O_W(r L\tau(r))$ using $\sum_{h\mid r}\varphi(h)=r$. The divisor-bounded root multiplicity and $B_g/\varphi(g)\ll X^{o(1)}/r$ therefore leave $X^{.3515+.6484-1+o(1)}=o(V_D)$ after all conductors and normalization. No imprimitive unit terms were discarded.

**The actual remaining boxes.** In a nonempty box with every $B<X^{.6485}$ the product of lower endpoints is $\asymp X$. If some subset of endpoints has product in $[X^{.3515},X^{.6485}]$, group it against the complement. Both factors are between constant multiples of these two powers. Otherwise merge pairs whose product is below $X^{.3515}$ until no such pair remains. The final blocks are each below $X^{.3515}$ and every two have product above $X^{.6485}$. There are exactly three: two or fewer cannot reach the total scale, and four contain two disjoint pairs already too large. Each then lies between $X^{.297}$ and $X^{.3515}$ in endpoint scale. Thus only a bilinear sum or this genuine three-block case remains, with the actual truncated Möbius, unit and log convolutions, exact physical product and $w$, and the same high-order, nonresonant root coefficients.

If the B269 far-sector comparison fails in its stated profile, the signed sum of these balanced boxes, **including** the displayed binomial coefficients, must still be $<-.0041V_D$ (or $<-.0201V_D$ with zero true high debit). One adverse weighted box has magnitude $\gg V_D/L^6$. Even paying every such box would force a necessary high-sector sign, not a prime witness; no upper on the original high-by-long sum has been proved.

## B2. A distinct-site test for the original prime-quotient inequality

Return to the **original** $W_I$ and [B266](pass-266.md)'s $D_5$ on its $.8905$-good low-true cells with fixed-kernel or ordinary profile. Do not borrow the companion sites of (175) or the earlier cofactor wedge. For each true squarefree rough $Q$ let $M(Q)$ be its total nonnegative $D_5$ charge before $\mathcal L_I$, and set $J_I=\mathcal L_I[1_{M(Q)>0}]$. This measures distinct genuine linear-prime sites, not marks or independent probabilities. Then
\[
 D_5\le 8(1.497)L J_I,\qquad
 W_I\le-.0005LV_D\ \Longrightarrow\ J_I>.000709V_D.             \tag{176}
\]
This more than doubles B266's necessary distinct-site mass. It is **not** the missing upper on $J_I$.

**Count weighted marks jointly.** At a charged site use vertices for the $m=4,\ldots,7$ actual prime factors with exponents $u=\log_Xp>.0464$, and join each pair whose sum $x$ lies in $(.504,.540]$. The vertex sum $N=\log_X Q$ lies between $1.999$ and $2.0001$ for sufficiently large $X$ on the real high half. An edge contributes at most $1.497L(\lambda_v(r))_+$. For $\beta=.889-x$ and $E=\sum_{p\mid r}(\log_Xp-\beta)_+$ the exact penalty gives
\[
 \lambda_v(r)\le \frac{8-m-E/\beta}{\eta},\qquad
 \eta=5-1.1111/\beta>1.816 .
\]
Indeed the penalty sum is $m-2-(N-x)/\beta+E/\beta$. We prove that the **sum** of positive parts over edges is at most eight.

* For $m=4$ there are at most six edges. For $m=5$ two disjoint edges leave an exponent $\ge.919$, an isolated vertex, hence at most six edges. Without disjoint edges a graph is a star or contained in a triangle, again sufficient.
* For $m=6$ no perfect matching is possible since $3(.540)<1.999$. If there are at least nine edges there must be an isolated vertex. To see this, minimum degree three would force a perfect matching: a maximum two-edge matching leaves two nonadjacent vertices with at most two incidences into each matched edge, else one can augment. A maximum matching of size one cannot accommodate nine edges. With degree one, use its edge and the remaining four vertices have at most three edges (no disjoint pair), hence at most eight overall. With degree two, let the neighbors be $P_1,P_2$ and the other three vertices span $e$ edges. Matching to each neighbor in turn shows that the opposite neighbor together with the other three spans at most three edges. Thus there are at most $9-e$ edges; equality at nine forces the $P_i$ adjacent to each other and both adjacent to all four others. Their exponents sum to at most $.540$ and the larger is above $.252$, forcing each other exponent below $.288$, impossible in total. This proves the isolation claim. With an isolate and at least nine edges, the other five span a complete graph minus at most one edge, hence contain a five-cycle. Their sum is $\le5(.540)/2=1.350$. The isolated prime is in every quotient, so $E\ge.649-.385=.264$. Thus each positive weight is at most $(2-.264/.385)/1.816<.724$, and there are at most ten.
* For $m=7$ and at most fourteen edges use $14/1.816<8$. Otherwise there are at most six missing edges. A vertex missing at least two neighbors leaves a six-vertex graph with at least eleven edges, hence a perfect matching: the preceding no-matching count gives at most ten with an isolate and at most nine without one. Its exponent is therefore at least $1.999-3(.540)=.379$. Call any such large exponent high. A high vertex must exist: if all miss at most one neighbor, the entire graph misses at most three edges, so deleting any vertex would give the same matching conclusion. The neighbors of a high vertex have exponents $\le.161$ and are pairwise nonadjacent. Each of them misses at most one neighbor as it is not high, so a high vertex has degree at most two. There cannot be two high vertices, since together they would miss at least seven different edges. If the unique high vertex has degree one or two, its nonneighbors form a clique (they are low and already miss the high vertex). The vertex sum is then at most $.540+5(.270)$ or $.540+.161+4(.270)$, impossible. Thus the high vertex is isolated and the remaining six are complete. Every quotient contains the isolate, so each weight is bounded by
\[
 \frac{\min(\beta,2\beta-.379)}{5\beta-1.1111}<.504,
\]
by checking the endpoints and breakpoint of the two linear-fractional pieces on $[.349,.385]$. Fifteen such weights sum to less than eight.

**Return to the old signed target.** This proves the first bound in (176), and $.0085/(8\cdot1.497)>.000709$ proves its implication via (168). Even the stronger joint-excision requirement would follow from $J_I\le.000669V_D$, since $.0080-8(1.497)(.000669)>-.00002$. On cells satisfying that further **unproved** test and the precise [B259](pass-259.md) hypotheses, $W_I$ is disjoint from B259's five- and six-small-factor deletions and its $v\le X^{.0514}$ sites. Removing it as well would leave the raw exterior $<-.000004LV_D$. In high-loss orientation this gives more than $.000004(LV_D/Z_c) B_n$ times that bin's original taper fraction, with high-only restoration and the old positive long factor. No such upper has been shown for the true four- through seven-factor site mass, nor is an adverse sector alone an exclusion of a failed start.

**Independent replay.** B2 replayed B1's full-cell normalization, primitive sparse-label bound, conjugation symmetry, exact convolution cube and the free-variable cancellation including the unit density. In particular restoring a small set of primitive labels does not restore the deleted original moduli; the product exponent sum in the free-variable price is $.9999$ before normalization. B1 replayed B2's unchanged prime-quotient support and directed weight, the no-perfect-matching count and the six- and seven-vertex caps, and checked the separate thresholds for calibration and B259 compatibility. The two lanes of this pass have different coverage; neither counterbalances the other's remainder. Internal checks only. Signed: sun_r50_b1 and sun_r50_b2.
