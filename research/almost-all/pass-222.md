# A222: Endpoint losses and a classical shifted projection

## A1. Both endpoint losses rise, separately by their gaps

Keep [A221 (1)](pass-221.md)'s classical conditional configuration. For **either** endpoint let $z$ be its excess deficit above $D$ and $g$ its gap to its neighbor. The [A215 (1)](pass-215.md) lower follows unless $z$ exceeds the indicated ceiling, in particular both endpoints must lose more than $1.13$.

Project outward from this endpoint using [A217](pass-217.md)'s conjugate tilt on the two-uniform law, radii $a,.025-a$, preserving the moving strip. With $g_-,g_+$ the row endpoints take distance and excess lower vectors ordered inward
$$
 d=(0,g_-,\max(820,g_-+244),\max(1340,g_-+820)),\qquad l=(z,w,0,1).
$$
Here $w=0$ except on the first row where $w=6$: if $z\le1.70$ the endpoint has deficit $\le50$, and [A221](pass-221.md)'s kernel at $h=.0138$ gives $K_h(50,150)+K_h(54,150)>.007912$ against a budget below $.007903$. The neighbor's deficit must then exceed $54$.

Use A217's $C$ with $2/3$ replaced by $.666$ in its lower arguments and damping exponents, and A217's omitted cost $E$ with [A219](pass-219.md)'s $p=.03395,q=.00057$ replacing $p_*,q_*$. In its cross terms use $d_{0j}=d_j,d_{13}=820,d_{12}=d_{23}=244$, retaining all diagonal terms. In $R_{\rm long}$ use $.666$ in the envelope argument; the damping exponent $.60$ uses the actual slope coefficient $\ge2/3$. Index zero is always the projected endpoint, not necessarily the match. Only the A219 omitted budget is centered at the match.

| $g$ | $z$ ceiling | $a$ | $\theta$ | Self above | $C$ below | $E$ below |
|---|---:|---:|---:|---:|---:|---:|
|244 to 300|1.70|.01475|28|.1677|.0703|.0441|
|300 to 325|1.13|.01550|92|.1911|.1186|.0610|
|325 to 350|1.20|.01500|82|.1996|.1202|.0610|
|350 to 390|1.28|.01550|76|.1932|.1204|.0605|
|390 to 450|1.40|.01550|62|.1914|.1182|.0602|
|450 to 550|1.55|.01550|40|.1866|.1176|.0596|
|550 to 660|1.70|.01475|20|.1712|.0955|.0598|
|660 to 800|1.80|.01350|12|.1567|.0677|.0602|
|800 to 1000|1.90|.01475|22|.1388|.0616|.0595|
|1000 to 1200|2.00|.01600|6|.1283|.0484|.0582|
|1200 up|2.10|.01400|16|.1145|.0390|.0596|

Use A217's supremum grid, now on all intersecting tenth cells through $3000$ with midpoint allowance $.00063$ and the same elementary tail starting at $3000$. The slope minima exceed $80$, so the $.0125$ Lipschitz check still applies. Use A215's reduced sine on arguments below $50$ and A217's exponential check. The table already rounds each self down and each cost up with a $.0001$ safety adjustment to the initial four-decimal bounds. The self is bounded below by $e^{-1.025z}\operatorname{sinc}(a\theta)\operatorname{sinc}((.025-a)\theta)$; relative costs are nondecreasing in $z$ by A217. The margin exceeds $.009$ at each ceiling. Rotate and order the distant cutoff as in [A216](pass-216.md), keeping both original floors. This is still only a necessary condition on the hypothetical obstruction.

## A2. The assigned weighted shifted projection is paid classically

Use [A220 (2)](pass-220.md)'s exact sample, supports, $T=X^{.123}$, $H=X^{.1958}$, real shifts and bounded prime marks. For $1\le L\le X^{.004}$, with no external zero premise,
$$
              \boxed{\mathcal P(c,\sigma)\ll L X^{-.00500}.}          \tag{2}
$$
Thus [A217 (2)](pass-217.md)'s weighted sum is $\ll B_*L X^{-.00500}$, including $0/1$ and the original Fourier character on $v$, with arbitrary band choices on every row. At $B_*=X^{.00365}$ and $L=\lfloor X^{.001}\rfloor$ this gives $O(X^{-.00035})$ against the requested $O(X^{-.00032})$ in the $M^2$ normalization. This covers selected bands, not the whole shifted square.

### Clip only the error

In [A219](pass-219.md)'s sample cells let $N$ be [A212](pass-212.md)'s normalized center count restricted to the genuine packet slope ranges. Take $N_q$ at each $r$ as in [A221 (2)](pass-221.md), with constants large enough that $N\le N_1$ throughout the cell, by the second derivative bound. The measure $d\mu$ has bounded total mass by bounded overlap. Put $d_0=X^{-.000855}$ and $u=X^{-.00831}$. For $u\le q\le1$ we have
$$
 \int N\,d\mu\ll d_0,\qquad
 R_q=(N_q-Cqd_0)_+,\qquad \int R_q\,d\mu\ll X^{-.02498}
$$
by A221. From [A218 (2a)](pass-218.md) and [A218 (2b)](pass-218.md), retaining **only their elementary count bounds**, we get
$$
\begin{aligned}
 \int N N_q\,d\mu
 &\le C q d_0\int N\,d\mu+C_1\int R_q\,d\mu
          +\left(\int(N-C_1)_+^2\,d\mu\int N_q^2\,d\mu\right)^{1/2}\\
 &\ll q d_0^2 + X^{-.02498}+ X^{-.012925}\sqrt{qX^{-.00085}}
 \ll q X^{-.00171}.
\end{aligned}
$$
In particular this pays $\int N^2$ at $q=1$. Removing the zero Poisson incidence frequency outright would not justify this gain: its density must be paid in **both** factors.

### Restore the oscillation

Repeat A219's curvature shells. The derivative-separated pairs cost at most $X^{o(1)}u^2/q$ times the full second moment on each shell. The core with close derivatives costs $\ll u d_0^2$; in the other close-derivative shells multiply $O(qd_0^2)$ by $X^{o(1)}u/\sqrt q$. Thus uniformly for each pair of modulation indices
$$
          \int |S_{st}|^2\,d\mu\ll X^{o(1)}u d_0^2=X^{-.01002+o(1)}.
$$
By [A214 (2b)](pass-214.md)'s joint energy argument and [A220](pass-220.md)'s zero detector estimate, the projected energy $P_0$ of the good sample satisfies
$$
     P_0^2\ll X^{o(1)}(L X^{-.00501}P_0+X^{-.011}).
$$
Here $L^2 X^{-.02498}$ and $L^2ETW/K$ fit the remainder even at $L=X^{.004}$. Restore the discarded sample by contraction as in [A216](pass-216.md). This proves (2). Summing over reduced numerators costs $\sum_{b\le B_*}\varphi(b)/b\le B_*$ and the oversampling weights have bounded sum. Nothing here removes the external premise from [A203](pass-203.md)'s separate equivalence.

**Mutual checks.** A2 independently replayed all eleven endpoint rows, compact-kernel margin, projection and cross-term bounds. A1 checked the incidence clipping, dyadic prices, oversampling weights and energy restoration. Internal checks only. Signed: sun_r43_a1 and sun_r43_a2.

**Milestone 50/100 (+0).** A1 tightens both endpoint exclusions but leaves a conditional interior case. A2 meets the classical projected test, not the full shifted square. Neither establishes simultaneous primes for every start.
