# A218: Local density of omitted waves and centered resonance excess

## A1. Project even the omitted zeros and charge their local density

Retain [A217](pass-217.md)'s classical conditional four-entry setup. Then the [A215 (1)](pass-215.md) trace lower follows for $s\le1$. Thus in the unpaid case **both** endpoint deficits exceed $D+1$. Only the three rows from $280$ to $390$ need work. Use their exact tilts and radii. At $s=1$ the self lower minus $C$, before the omitted perturbation, exceeds $.069,.104,.125$ respectively by A217's grid.

Write $p_*=186 e^{-2.56}(.003803)$ as in A217. Separate all the nonleading zeros inside the final cutoff, calling them low for deficit $<75$ and high otherwise. Each low zero has distance $>265$ from the match by [A213](pass-213.md), hence deficit at least $\Delta+12.4$ by [A200 (1)](pass-200.md). The high zeros also satisfy this last inequality. All terms with an omitted **long** slot therefore cost at most $4.1p_*e^{-.33\cdot12.4}$ by A200's short-slot estimate and the length difference in the exponent bounds $.65-.32=.33$.

For each remaining term with omitted short entry and leading long entry $j$, use the absolute slope $z$ at the actual fixed strip coordinate. Besides the two damping factors at the starting scale $y=1$, gain
$$
 W_0(z)=\min(1,1/(az))\min(1,1/(bz)),\qquad W_0(0)=1.
$$
Indeed the damped integral over a uniform of length $2a$ starting at zero has modulus at most both one and $1/(az)$ by its exact antiderivative, and likewise for $b$. Hold the strip coordinate fixed throughout both integrations. The $j$ factor at the start costs $f_j=e^{-.65l_j}$ with A217's $l=(s,0,0,s)$.

Put $R=2+\pi^2/(3ab(.329\cdot225)^2)$. Partition the short frequencies in intervals of length $225$ starting in either direction at the real frequency where the slope vanishes. On each side the successive bounds are one and $1/(ab(.329\cdot225m)^2)$ for $m\ge1$, summing to $R$ across both sides. In each interval the high short factors sum to at most
$$
 Z=.009421(205+112.5^2/205)e^{-8.64}.
$$
Indeed center [A214](pass-214.md)'s $K$ bound at its midpoint, **without subtracting the match**, as allowed by A213. The total kernel mass is $<.009421$; for $d\ge75$, $(130+d+112.5^2/(130+d))e^{-.32(d-48)}$ decreases. Thus high entries cost at most $R Z f_j$.

For low entries take $(m_0,u,h)=(s,0,265)$ if the projected endpoint is the match, $(0,g_-,225)$ otherwise. Inward low entries have distance $>225$ from the endpoint by A213, giving cost at most
$$
 f_j p_*e^{-.32m_0}W_0(\theta+2d_j/3+.329\cdot225).
$$
An outward low entry at distance $v$ has distance at least $v+u$ from the match. Use
$$
 P(v)=\frac{e^{-2.56-.32m_0}}{1+((v+u)/150)^2},\qquad
 z_j(v)=\max(0,\theta+2d_j/3-.334(v+225),.329v-\theta-.671d_j^+),
$$
where $d^+=(0,g_+,\infty,\infty)$. By A200, $P(v)$ bounds its short damping. Each bin starting at $v=h+225i$ of length $225$ contains at most one low entry, with absolute slope at least $z_j(v)$. Thus outward cost is at most
$$
 f_j\left(\sum_{i=0}^{15}P(h+225i) W_0(z_j(h+225i)) + R P(h+3600)\right).
$$
The tail uses the slope-centered partition again, intersecting each interval with the tail. All bounds are uniform before the strip average.

At $s=1$ the sum of the high, inward and outward costs over $j=0,1,2,3$ plus the omitted long cost is below $.056,.052,.055$ in the three rows, respectively, taking the worse of the two match locations. These follow by direct substitution (round exponentials as in A217, allowing arguments through $9$ here). Relative to the self lower each cost increases with $s$, since $.32+.65<1.025$. The margins permit A216's fixed-interval rotation, keeping both original norm floors. This does not settle the interior case or assert existence of the match.

## A2. Center the repeated-resonance count before taking a square

Use [A217](pass-217.md)'s hypotheses, notation and external #384, no LPZ or local replay. Its bound (2) improves to
$$
 \boxed{\displaystyle B_* L X^{-.00319}}.                             \tag{2}
$$
Here and below these prices are in the $M^2$ normalization. The key is an improved simultaneous count at the two widths, not cancellation across the rational shifts.

### Remove the deterministic density from the square

With $N$ as in [A212 (2a)](pass-212.md), extended to all detector dyads $J$ by [A215](pass-215.md), there is an absolute constant $C_1$ (depending on the fixed support constants) such that
$$
       \int (N-C_1)_+^2\,d\mu
       \ll X^{o(1)} E^2 J\delta\ll X^{-.02585},
       \qquad \delta=W/U,\quad E=T_0/B.                             \tag{2a}
$$
Indeed A212 gives $N\le C_0+X^{o(1)} E R(C)$ after thickening on the whole cell, where
$$
 C=xh/(V^2r^2),\qquad R(C)=\sum_{1\le m\le4J}1_{\|mC\|\le c\delta}
$$
for sufficiently large fixed $c$. The standalone $C_0$ is bounded: for the first label per prime pair, the number of integer pairs in a ratio cell is $O(U^2/H)$ since $U\gg H$. Thus the normalized cost of the first label is bounded with no $X^{o(1)}$ loss. For the others keep A212's condition at the center but thicken **only** the resulting resonance majorant to $R(C)$.

On one period the variance of $R$ is $\ll X^{o(1)}J\delta$. To see this, the Fourier coefficients of $1_{\|\cdot\|\le c\delta}$ at nonzero frequencies $n$ are $\ll\min(\delta,1/|n|)$. For a pair $m,m'$ with $g=(m,m')$ and $m\le m'$, the absolute covariance is therefore at most
$$
 \ll\sum_{l\ge1}\min(\delta,g/(lm'))\min(\delta,g/(lm))
 \ll X^{o(1)}\delta g/m'.
$$
For the last inequality bound the second factor by $\delta$ up to $g/(m\delta)$ and sum the remaining inverse squares. The double sum follows from $\sum_{m\le m'}(m,m')\le m'\tau(m')$. Integrate in $h$ at fixed $r$, where $|\partial_h C|\asymp x/V^2\gg1$, enlarging to fixed intervals and using bounded window overlap. This transfers the same variance bound about the period mean to the cell integrals. As $X^{o(1)}E J\delta\ll X^{-.00085}$, the scaled mean fits a fixed enlargement of $C_0$, proving (2a).

### Keep one factor at its first-moment price

For $X^{-.00831}\le q\le1$ let $N_q$ denote A217's thin count at tolerance $qW$ (not a denominator). Its proof uniformly gives
$$
 \int(N_q+N_q^2)\,d\mu\ll q X^{-.00085},\qquad
 \int N N_q\,d\mu\ll q X^{-.00085}.                                 \tag{2b}
$$
Indeed the error comparisons there hold even at the smaller endpoint, the block with $X^{.00001}/(q\delta)$ costs $O(X^{-.02499+o(1)})$ after the prefactor, and both excess-square terms are admissible throughout. For the second estimate charge $C_1\int N_q$ first, then use Cauchy only on the positive excess in (2a). Its cost $\ll X^{-.012925}\sqrt{qX^{-.00085}}$ fits the claimed bound.

Now choose $q=X^{-.00554}$ as the curvature split in A217. The separated-curvature price is $\le X^{-.00554+o(1)}$, the close-curvature but derivative-separated price is $\le X^{-.01108+o(1)}$, and both multiply $\int N^2d\mu\ll X^{-.00085}$. The remaining contribution has size $\ll X^{-.00639}$ by (2b), without the former loss of half the thin saving. Hence the oscillatory square is $\ll X^{-.006389}$. Applying [A216](pass-216.md)'s energy return as in A217 proves (2), still for selected bands only.

**Mutual checks.** A2 replayed the sixteen-bin bounds for both match locations in all three rows, the self margins and the high-frequency charge. A1 checked the thickening, variance, first-moment recovery and curvature prices. Internal checks only. Signed: sun_r42_a1 and sun_r42_a2.

**Milestone 50/100 (+0).** A1 excludes a conditional obstruction with an endpoint loss at most one. A2 strengthens the shifted adaptive projection estimate, not the whole square. Neither establishes simultaneous primes for every start.
