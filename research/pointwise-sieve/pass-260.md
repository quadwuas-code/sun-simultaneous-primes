# B260: Quantify the sparse-pair rate and extend the original signed cutoff

**R49 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B259](pass-259.md), [Council 250](handoff-250.md). B1 improves a real high-half prime-count estimate in a specified sparse matching regime. B2 extends the original .502 necessary signed debit to a wider matching-parameter range on its distinct shorter cells. Neither proves a witness at a named unresolved start or settles the every-start theorem. Stop after pass 260 for the separate Council gate.

## B1. A quantitative genuine high-prime count in the already sparse matching regime

Keep the **full** original B015/C019 high half $n/2<k\le n$, not the $.90$ subcells of the other section. Let $X'$ count the actual prime linear labels, $z=(X')^{1/28}$, $D=z^{1.3}$ and $V(t)=\prod_{p\le t}(1-f_p(n))$ as in [C019](../factor-geometry/pass-019.md); a strict endpoint convention changes none of the bounds. Put $W_D=X'V(D)$ and let $J_n$ count **genuine prime pairs** at the same high offsets. For each fixed $0<K\le.05$, there is a positive $\delta(K)$ such that all sufficiently large $n=mr^2$, $m\le n^{\delta(K)}$, satisfying [B024](pass-024.md)'s matching condition $\mathcal H_K$ obey
\[
                     \frac{J_n}{W_D}=1+O\big(K(1+\log(1/K))\big).      \tag{156}
\]
The implied constant is absolute but this proof does not evaluate it or $\delta(K)$. One must fix $K$ before the large-$n$ assertion. The theorem is on a specified matching sparse regime, not on ordinary rows or on the existence of the input's real zero. C019 already gives genuine witnesses in a sufficiently close real-zero branch, and the limit as that scale vanishes. The new estimate here is the improved dependence of the actual prime count on a small fixed splitting parameter for these small kernels.

**Keep the true least-prime progression and choose its auxiliary scale.** Along any subpower-kernel limit satisfying $\mathcal H_K$, [B023](pass-023.md) and [B258](pass-258.md) give prime measure $h(t)\,dt/t$ on fixed positive exponent bands, with $0\le h(t)\le Kt$. Write $a_D=(1.3)/28$, the limiting exponent of $D$. Take fixed $0<\eta\le .05$. For an actual prime divisor $p=n^v\le n^{1-\eta}$ of $Q$, and true sites rough through a cutoff $T$ with fixed positive exponent at most $a_D+o(1)$, use the real reduced roots at $p$. In each root progression put a joint integer upper Selberg square on the actual $P,Q$ congruences, as in [XR012 section 1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-012.md), at radius
\[
             \mathcal R_p=n^{(1-\eta/2-v)/2},\qquad
             b=(1-v)/8
\]
with linear cutoff $n^b$ and quadratic cutoff $n^{b_Q}$, $b_Q=\min(b,\log_n T)$. In the two uses below $p>T$, so the actual sites survive this weaker quadratic sieve. Omit the mark from the sieve where needed, at a relative $1+o(1)$ cost. At the small primes the density for joint avoidance is exactly $(1-1/q)(1-f_q)$, and after the quadratic cutoff only the linear factor remains. The mark itself has ordinary integer root density $(1-1/p)f_p\le f_p$, so this calculation does not use primality in a progression modulo $p$.

Uniformly in the compact positive cutoff ranges as $n\to\infty$ on this subsequence, the auxiliary product's log mean divided by $\log n$ is at most $b+\int_0^{b_Q}h(t)\,dt+o(1)\le b+Kb^2/2+o(1)$. Use the two-root log bound near zero before passing to the compact-band limit. The logarithmic radius divided by $\log n$ is at least $(1-v)/4=2b$, and $b\le1/8$. Markov leaves $>.46$ of the full normalizer by $K\le1$. Also
\[
    V(n^{b_Q})/V(D)\ \longrightarrow\
         \exp\!\left(\int_{b_Q}^{a_D}h(t)\frac{dt}{t}\right)
         \le e^{Ka_D},
\]
where the statement for moving cutoffs means uniform errors on their compact range. Since $X'\sim (n/2)/\log n$ and the linear small-prime product is $(e^{-\gamma}+o(1))/(b\log n)$, the upper on marked incidences is at most
\[
                              \frac{11 f_p}{1-v}\,W_D                 \tag{157}
\]
before the jointly negligible rounding; $8e^{-\gamma}e^{a_D}/.46<11$. Indeed the CRT moduli obey $p[d,e]\le n^{1-\eta/2}$, and the actual residue and square coefficient counts are divisor bounded. Sum the per-mark rounding $n^{1-\eta/2+o(1)}/p$ over $p$ and compare with $W_D\gg n/(\log n)^3$. Nothing in (157) invokes prime asymptotics on those marked progressions.

**A true composite-count bound, including the central region.** For a squarefree $D$-rough composite take its actual least prime, at most $\sqrt Q<n+1$. Up through $n^{1-\eta}$ use (157) with $T=D$. The limiting marked contribution divided by $W_D$ is at most
\[
             11\int_{a_D}^{1-\eta}\frac{h(t)}{t(1-t)}\,dt
                         \le 11K\log(1/\eta).
\]
For the rest, $n^{1-\eta}<p\le n$, use the actual proper-divisor bound of [C017](../factor-geometry/pass-017.md): there are $O(1+\eta\log n)$ dyadic intervals, each costing $O(X'V(z)/\log n)$ on the true squarefree $z$-rough high parent. This larger parent is only used for the upper, and $V(z)/V(D)$ is bounded absolutely by the two-root product bound. The tail therefore costs $O((\eta+1/\log n)W_D)$. This is a real count of composites, not inference from an almost-prime cap.

**Calibrate the parent before subtracting.** Let $U$ count the actual squarefree $D$-rough sites. Choose a two-sided block truncation to relative error $<K$ at cutoff $n^\epsilon$ with a fixed $\epsilon=\epsilon(K)<a_D$, using [B025](pass-025.md)'s dimension-two block argument and full-cell weighted BV. One first fixes the block degrees to this accuracy, then chooses $\epsilon$ so their grouped level fits. The resulting genuine $P$-prime rough count is $(1+O(K))X'V(n^\epsilon)$. Its normalization differs from $W_D$ by at most $e^{Ka_D}+o(1)$ in this profile. To remove the actual marks between $n^\epsilon$ and $D$ use (157) with $T=n^\epsilon$: here $v\le a_D+o(1)$ so their total cost divided by $W_D$ is at most $12\int_\epsilon^{a_D}h(t)\,dt/t+o(1)\ll K$. Delete squareful $D$-rough outputs at $o(W_D)$ by [B005](pass-005.md). Together this gives $U/W_D=1+O(K)+o(1)$, with the constant independent of fixed $K$. Every genuine high prime pair is in $U$.

Subtract the composite bound and take $\eta=K$. The constants in the resulting limiting estimate are absolute; the power errors may depend on fixed $K$. If no $\delta(K)$ admitted (156) with a sufficiently large absolute constant, extract violating $m=n^{o(1)}$ inputs at that fixed $K$ and apply their B023/B258 limit above, a contradiction. The same order of error holds in $X'V(z)$ units since the two product cutoffs differ by $1+O(K)$ in this class. Along small positive matching profiles, the harmonic mass used by C019 is of order the profile's parameter, so the $K\log(1/K)$ dependence improves its fourth-root error on this subclass; it is not a uniform rate when $K$ is allowed to vary with $n$. The bounded away from sparse regime, the original strict mixed upper and the independent C134 every-name comparison are still open.

## B2. Almost double the matching-profile range of the actual .502 debit

Keep [B259 section B1](pass-259.md)'s literal \(X^{.90}\) to \(2X^{.90}\) high subcells, genuine \(\Theta(P)\), old taper and odd dyadic class, roughness through \(z_h=X^{.0464}\), actual \(D_{.502}\) and the precise \(LV_D\) normalization. Set \(K=.3485\). With the same two **alternative** inputs of B024's \(\mathcal H_K\) (harmonic ratio \(\le K/(1+K)\) or a genuine matching real zero of scaled distance \(\le K\)), for some fixed, unspecified \(\delta>0\) and all sufficiently large \(n=mr^2,\ X<n\le2X,\ m\le X^\delta\),
\[
                         \mathcal L_I[D_{.502}]>.023 LV_D .             \tag{158}
\]
It holds on the actual original significant subcells without the stronger \(.6485\) AP-good predicate. B259's larger margins in its smaller \(\mathcal H_{.18},\mathcal H_{.12}\) ranges remain separate. This is a classical necessary-sign result if its actual profile inputs hold; it does not presume any matching zero exists.

### Variable integer-square cost on each true divisor

Put \(z_0=.0464,\ u=.502,\ \theta=.8998\) in exponent notation. For a true rough squarefree mark \(d=X^v\), \(z_0<v\le u\), use B259's original integer root classes with Selberg radius \(X^{r(v)}\), \(r(v)=(\theta-v)/2\), and sift the linear label through \(X^{r(v)/2}\), still the quadratic label through \(X^{z_0}\). Omit the actual mark primes and omit \(2\) in the fixed odd dyadic class. The linear sifting exponent is always \(>.0994>z_0\). On any subsequential eligible subpower-kernel profile B258 gives \(h(t)=1-e^{-\kappa t}\) with \(\kappa\le K\), including the limit zero. The mean log-product in the auxiliary Selberg normalizer in \(L\) units is at most
\[
                  r(v)/2+K z_0^2/2+o(1).
\]
Here the Q-side first moment uses \(h(t)\le Kt\) and the two-root origin estimate as in B259; all \(r(v)\) lie in a fixed positive interval, so the prime Mertens remainder is uniform. Since \(r(v)\ge.1989\), the retained fraction is at least \(1/2-K z_0^2/(2\cdot .1989)-o(1)>.4981\). The dyadic half again cancels the missing linear factor at \(2\). Using the actual residue density and \(\Theta(P)\le L+O(1)\), the normalized mark incidence is at most
\[
                  \frac{4.509}{\theta-v}\,f_d V(z_h),
       \qquad 4e^{-\gamma}/.4981<4.509 .
\]
The omission cost for marks is uniformly \(1+o(1)\). Grouped integer rounding is \(X^{\theta+o(1)}\) for all actual marks together by B259's divisor multiplicity argument (the odd grouped modulus is at most \(dX^{2r(v)}\)); the \(X^{.90}\) cell, taper and dyadic log weights absorb it. No actual prime AP asymptotic at these marked moduli is needed. Keep the true divisor log weight \((2-v)L+O(1)\), not a worst-case replacement by \(2L\).

### Use the actual odd-product simplex

The unit is still at least \(2(.97997-o(1))L V(z_h)\) by B252. Drop positive nonunit terms for a lower bound. With \(W(v)=4.509(2-v)/(\theta-v)\) (increasing, \(<17\) in this range), the limiting one-mark subtraction in \(LV(z_h)\) units is bounded by
\[
       \int_{z_0}^{u} W(v)\,(1-e^{-Kv})\frac{dv}{v}.
\]
For odd orders \(j\ge3\) retain the actual product cutoff: distinct prime exponents are \(\ge z_0\) and their sum is \(\le u\). The limiting density \(h(t)/t\le K\) and the genuine unordered subset expansion bound the \(j\)-th harmonic mass by \(K^j(u-jz_0)^j/(j!)^2\). One factorial is the simplex volume, the other removes the ordering. All measures concern the same actual row; diagonals and cutoff boundaries disappear in the fixed-band limit. Only \(j=3,5,7,9\) can occur. So the remaining subtraction is bounded by
\[
                  17\sum_{j=3,5,7,9}\frac{(K(u-jz_0))^j}{(j!)^2}.
\]

**Outward arithmetic.** For the one-mark integral partition \([z_0,u]\) into \(10^4\) equal cells. Use \(W\) at the right and \((1-e^{-Kv})/v=\int_0^K e^{-tv}\,dt\) at the left. Upper-bound the latter by its alternating exponential expansion through the positive term \(K^9v^8/9!\), rounding positive terms up and negative terms toward zero at \(10^{24}\); its argument is \(<.175\). Round each entire cell upper up at \(10^{18}\), and each of the four exact simplex charges at that scale. The resulting sums are \(1935822117312177203/10^{18}\) and \(954466225914729/10^{18}\). Subtracting from \(1.95994\) gives \(>.0231634\) before vanishing errors. Since \(V(z_h)\ge V_D\), compactness as in B259 gives (158) with its strict margin and some fixed positive \(\delta\). The error is not assigned uniformly to all growing kernels.

On each original low-true-debit subcell \(T_I\le.020 LV_D\) of a covered row, negligible proper powers leave literal far debit \(d>X^{.502}\) below \(-.003 LV_D\). That actual old-taper sector of mass at least \(.19\) on the original strict rows is adverse against the **same** long \(B_n>0\) with old \(Z_c\) and the high marginal preserved, by more than \(.00057(LV_D/Z_c)B_n\). The broader profile range does not pay the signed mixed upper, imply a witness at a specified row, or add any earlier cutoff credit. B1's distinct genuine sparse-pair abundance concerns a different conclusion.

**Mutual checks.** B2 independently checked the true least-prime marking, normalization and endpoint divisor bound, and the dependence on fixed (K). B1 independently checked the dyad-dependent square, odd simplex and exact outward arithmetic, preserved original high/long scales and distinct scope. Internal review only. Signed: sun_r49_b1 and sun_r49_b2.
