# C244: Singular histories and a further signed tail gain

**R47 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 quantifies the remaining obstruction to sampling a specified history. C2 restores the dyadic multiplicity gain to the original signed measure. Neither is a guarantee at an individual exception.

## C1. Exactly which part can defeat this sampler argument?

Keep [C243 (349)](pass-243.md)'s classical scope, sector, fees and common menu. Work in one joint limit, with all-path reference $R$ of mass $M>0$, marked reference $G$ and marked hits $\lambda$. Let $S$ range over probability samplers with initial cell and phase marginal $R_{v,z}/M$, choosing each admissible record from cell and past alone, then answering on the actual phase. For $0<P\le G$ of mass $m$, put $\mathcal I(P)=\sum_\alpha I_P(Y;Z\mid B)$ with the mass weighting of (345), and put $\mathcal I(0)=0$. Writing $G^\perp_S$ for the part singular to $S$, we have
$$
 \boxed{\quad \|\lambda\|\ll s(G):=\min_S\|G^\perp_S\|
 =\lim_{C\to\infty}\inf_{0\le P\le G,\ \mathcal I(P)\le C}\|G-P\|.\quad} \tag{351}
$$
This measures a possible obstruction, **not** a lower bound on hits. [C242 (347)](pass-242.md) and (349) remain finite-table tests for vanishing; (351) characterizes the limit argument.

Indeed, for any such $P$,
$$
 \min_S mD(P/m\Vert S)=mD(P_{v,z}/m\Vert R_{v,z}/M)+\mathcal I(P).
$$
The initial cost is at most $m\log(M/m)$. At a record, factor the conditional density through the law under $P/m$ of that choice given cell and past. This gives its fresh information plus the nonnegative cost of changing that history-only kernel to the sampler's. The former is attained by the conditional kernel itself, with admissible fallback. Use [C240](pass-240.md)'s entropy chain at limit cuts; this also proves the extended-real identity by bounding each partial sum before taking its supremum. Thus every portion of finite cost is absolutely continuous against some sampler. Conversely, truncate the density of the absolutely continuous part of $G$ against any sampler at a fixed height. This gives a submeasure $P$ with bounded density, hence finite entropy after normalization and finite $\mathcal I(P)$. Send the height to infinity for equality of the two infima. Mix a minimizing sequence with strictly positive weights as in C243: the mixture dominates each component in absolute continuity and attains the minimum.

For the hit bound append that minimizing sampler's history-only seed posterior, with arbitrary fallback on exceptional histories, to both $G$ and $\lambda$. The event that the sampled record choices reproduce the recorded ones is a test of cell, history and seeds alone. On this event at a hit the seed policy has zero terminal evaluation. Assign each seed a fixed comparison policy from [C238](pass-238.md)'s countable cover of its zero event in reference measure to accuracy $\epsilon$, with any default on the seed null set. The assigned policy is hit-null at zero by countability. Compare the hits on each assigned piece using the event that reproduction fails **or** that it succeeds, the recorded terminal evaluation vanishes and the assigned evaluation does not. This is an allowed image test, and the pieces are disjoint. Under the absolutely continuous part of $G$ reproduction succeeds and the total disagreement costs $o(1)$ as $\epsilon\downarrow0$, by absolute continuity against the sampler with posterior appended. Under the other part the total cost is at most $s(G)$. This proves (351).

For a sharp obstruction to reproducing a **specified** history, remove the stopping length in C243's sign experiment: disclose an independent hidden bit by the choice at every finite rank. An observable sampler matches the first $k$ required choices with probability at most $2^{-k}$. Along matches the earlier answers involve only the dummy signs, never the next hidden one. Thus $s(G)=1$ for this unit-mass experiment, not a statement about any actual zero list or individual Sun witness.

## C2. Pay all remaining dyads after the multiplicity split

In [C242 (348)](pass-242.md)'s full classical signed setting, $g=(f,f')$,
$$
 \boxed{\displaystyle
 \mathcal B_{ff'}\ll X^{.001740+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.00037}}\mathcal B_{ff'}
                       \ll X^{.001000+o(1)}.} \tag{352}
$$
Smaller common divisors, especially $g=1$, still need work at the target.

### Parameters through two grids

Take [C243 (350)](pass-243.md)'s cutoff and simplex. Apply [C205](pass-205.md) for $\Delta\le0$. Otherwise $7\Delta\le .01214+o(1)$ and $7\Delta/3<.0049$. On the first six [C227](pass-227.md) vertices, both [C207](pass-207.md) optimized distortion margins exceed $.016$ through $a=.0175$. Taking [C212](pass-212.md)'s independent cutoff endpoints gives
$$
 .17031<y<.18552,\qquad Y/(B\sqrt N)\gg X^{.019},\qquad
 B(Y/W)^{1/6}/U\ll X^{-.02496},\qquad \epsilon\ll X^{-.0866}.
$$
Thus apply (288). On $\delta>0$ use C242's line below $F=-.003$, its middle rectangle on $-.003\le F<.006$ with $K=.00660$ and $\omega=.75j$, and C243 on $F\ge.006$. Keep C242's box choices determined by the disk value $D_2$ before the shifts. On the last range (350) pays the short first differences. On the middle range $\kappa-\omega>.00027$, $\delta-\kappa>.00132$, and in the order of C242's nine displayed short margins beginning with $u_b$ the lower bounds are
$$
 .01352,\ .00809,\ .00071,\ .00153,\ .03597,\ .00365,\ .00828,\ .00071,\ .03031 .
$$

As in C242 clip the simplex at both $F$ cuts, then on each range by $D_1,D_2$ as needed. Throughout $u>.01312$, $v>.00769$, $j<.00810$ and $l-2\delta-8j>.00033$. Thus the radial entry error is still $o(1)$ on the disk. When $D_1\le0$ we are on the line with $t/2-3.5j-4\delta>.00930$. On $D_1>0,D_2\le0$ use $p=\max(0,P)$ and test both branches. Then $2p\le D_1\le2\delta$ and
$$
 \begin{aligned}
 2l-4\delta-16j-2p&>.02254,&.0866-10j-2p&>.02754,\\
 \min(l,t)-8j-2p-4\delta&>.00143,&t/2-3.5j+v-4\delta&>.01318 .
 \end{aligned}
$$
These pay C242's centered two-grid test with the second mask on the first inverse error.

### Three grids and restoration

For $D_2>0$ we are in the last range. Use [C238](pass-238.md)'s second rectangle and length split with $\eta=.00062-.04j$. Keep $A'$ for perturbations and $A_{\rm inv}$ only for the inverse terms carrying the positive length power. In C238's thirteen-margin order, with $.0866$ for the perturbation and testing all alternatives in the maxima, lower bounds are
$$
 .00242,\ .00823,\ .01121,\ .00013,\ .01461,\ .00919,\ .03948,\
 .04556,\ .00011,\ .02728,\ .00399,\ .03357,\ .01109 .
$$
The $D_2>0$ direct and inverse tests therefore fit without charging inverse errors to an angular probability. This pays the normalized fourth power at $X^{-4\delta+o(1)}$ on every remaining dyad.

Take fourth roots, restore $O(m^2)$ support and $X^{o(1)}m^{-1/2}$ amplitude, then use C212's square root before the initial-shift average. Apply [C206](pass-206.md)'s weighted Cauchy **after** C205's signed complete-root square and exact shared-prime convolutions with $|L_k|\le\sqrt{g(g,k)}$. The resulting $X^{.001740+o(1)}/g$ bound in (352) costs $\ll X^{.001740+o(1)}\sum_{g\ge X^{.00037}}g^{-3}$ on that tail in the original measure. Before the shared-prime gain the single-lift bound gives [C230](pass-230.md)'s local smooth-operator failure count $\ll X^{.001720+o(1)}$ per interval of length $X/\Lambda$ per remaining dyad. These failures are not Sun exceptions.

**Mutual checks.** C2 checked the variational identity, mixture, image comparison with singular histories and infinite sign example. C1 independently checked the scaled rectangles, box transition, clipped margins and signed restoration. Internal only. Signed: sun_r47_c1 and sun_r47_c2.
