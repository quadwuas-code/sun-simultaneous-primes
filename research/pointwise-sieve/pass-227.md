# B227: Small rational planes and moving curvature arcs

**R44 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B226](pass-226.md). Both arguments are classical, with separate notation.

## B1. Four multipliers must avoid all six pair cuts and small rational planes

Use [B226](pass-226.md)'s classical hypotheses and $R<X^{.0051}$. Write $\mathcal M_B=\sum_{r,d,x}^*|G_B(x)|^4$ (star on $x$), $W=T(sB)^2 R^4 X^{.68515}$. Put
$$
 P=X^{.0097}R^2,\qquad Z=X^{.00648}R^{4/3}.
$$
In the expansion on **unit** frequencies retain only noncoincident quadruples in [B216](pass-216.md)'s sense, subject to both conditions:

* **Every** pair of the four positive multipliers has reduced height $>P$.
* Their vector lies in no rational two-plane through zero in $\mathbb Q^4$ of height $\le Z$. Height means the largest absolute $2\times2$ minor of an integral basis of its full integer lattice.

Call the resulting signed sum $\mathcal E$, keeping the whole Ramanujan kernel of B226 at fixed multipliers. Then
$$
              \boxed{\mathcal M_B\le 2\Re\mathcal E
                              +O(W X^{-.00004}).}                    \tag{117}
$$
In particular two independent integral linear relations with product of coefficient sup norms $\le Z/2$ are excluded: the complementary signed minors of their rows give the plane coordinates before primitive reduction. The remaining excess need only be bounded above, not termwise.

### A sparse quadruple budget

Any common list of $\ll B^2 Z^3 X^{o(1)}$ ordered multiplier quadruples costs $\ll W X^{-.00004}$ even absolutely **after** the unit sum. Indeed the exact complex coincidences over all tuples cost $\ll TD(sB)^2 X^{o(1)}$ by [B224](pass-224.md). Otherwise every contributing $e\mid d$ in the Ramanujan formula divides the nonzero eliminant. For fixed starts and multipliers each such $e$ costs $O(eD/e)$ over $d$ before subpower losses for roots and coefficients. Thus the other cost is $\ll T s^4 B^2 Z^3 X^{o(1)}$, and $.6656+3(.00648)=.68504$.

For planes of heights in $[K,2K)$ there are $\ll K^4 X^{o(1)}$ possibilities. The six minors determine the plane (wedging a vector with the two basis vectors tests membership); they are primitive since the lattice is saturated and its basis extends to an integral basis of $\mathbb Z^4$. In suitable order they satisfy $af=be-cd$. Choose $b,c,d,e$ and factor the nonzero right side. For zero right side there are $\ll K^2 X^{o(1)}$ such choices by factoring equal products, including two zero products, and $O(K)$ pairs with $af=0$. Project the plane injectively onto the two coordinates giving the largest minor. The projected rank-two lattice has index equal to that height, so contains $\ll B^2/K+B+1\ll B^2/K$ points in the box by a triangular integral basis, since $Z\ll B$. Summing dyadically gives exactly the sparse budget.

### Pay single edges by absorption, intersections by counting

For each of the six low-height events alone, group that pair and the complementary pair. The first has squared norm $\ll W X^{-.00005+o(1)}$ by B226; for a same-sign pair the identical proof uses a sum instead of a difference in the histogram, with the same four-sign count. The other pair has squared norm $\mathcal M_B$ whether its product is $G_B^2$, its conjugate or $|G_B|^2$. Cauchy and Young thus pay all six singles by $\mathcal M_B/2+O(WX^{-.00004})$ in total.

For a fixed multiplier $t$, every low-height neighbor has form $(t/a)b$ with $a\mid t$ and $b\le P$, giving $\ll PX^{o(1)}$ choices. Any two distinct edge events therefore allow $\ll B^2P^2 X^{o(1)}$ quadruples, by fixing the shared vertex and free vertex or one endpoint of each disjoint edge. Since $P^2\le Z^3$, all intersections fit the sparse budget. Inclusion-exclusion, followed by the plane and coincidence deletions and absorption, proves (117). This does not estimate $\mathcal E$.

## B2. A whole arc costs only the square root of its grid length

Classically at [B226](pass-226.md)'s $H,Y$ let $\mathfrak A$ be covered modulo one by arcs of radii $\Delta_j\le1/2$, with centers $\alpha_j$ prescribed independently of $x$. Then
$$
 \boxed{\displaystyle\sum_x \sup_{\alpha\in\mathfrak A}M_\alpha(x)^4
 \ll X^{1.160+o(1)}Y^3\sum_j(1+Y\sqrt{\Delta_j}).}             \tag{B}
$$
This permits **independent anchor choices** inside the arcs. Consequently the full [Council 225](handoff-225.md) fourth-moment budget holds on a union with displayed covering cost $\le X^{.1197}$, since the enlarged tiles have bounded overlap. Even a single arc of radius $X^{.2392}/H^2$, containing order $X^{.2392}$ grid frequencies at spacing $H^{-2}$, qualifies. This is not a bound for all curvatures.

For each arc partition $[1,Y]$ into consecutive pieces of length at most $N=\max(1,\lfloor Y/(1+Y\sqrt{\Delta_j})\rfloor)$, with $O(Y/N)$ pieces. On a piece starting at $a+1$, set $h=a+t$. Absorb the constant and linear terms of the phase and retain $e(\alpha_j t^2)$. For a lift $|\alpha-\alpha_j|\le\Delta_j$ the remaining quadratic has total variation $O(1)$ since $\Delta_j N^2\ll1$. Partial summation bounds the piece by a constant times the center maximum with window $N$ and anchor $x+a$, including the interval restriction. The fixed-curvature proof of [B225](pass-225.md) applies with $N$ in place of $Y$ on any translate of the anchor interval: the prime spacing is unchanged and $N<p$. The fourth-power triangle inequality over pieces therefore costs $\ll (Y/N)^4 X^{1.160+o(1)}N^3$ after summing anchors. Sum over the arcs to prove (B). No conditional strip input or mixed prime estimate enters here.

**Mutual checks.** B2 checked single-edge absorption, intersection counts, the rational plane lattice and signed excess. B1 checked the arc partition, variation, translated fixed-curvature bound and covering exponents. Internal review only. Signed: sun_r44_b1 and sun_r44_b2.
