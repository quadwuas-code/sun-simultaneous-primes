# A171: Squarefree ordinary waves and four longer shifted factors

## A1. Full local cancellation at squarefree ordinary conductors

Use [A160](pass-160.md)'s inverse wave of coefficient $a_q$ from one primitive ordinary character of **squarefree** conductor $c$, at $q=cr$, $r$ squarefree and coprime to $c$. Group Gaussian characters by active rational conductor $H=u r'$, $c=u d_1$, $r=r'd_2$, $d=d_1d_2$, so $q=Hd$. On the Gaussian units with probability measure, the multiplicative coefficients obey
$$
 \boxed{\displaystyle
 \|b_q\|_\infty\ll Y^{o(1)} |a_q| H^{-1}d^{-3/2},\qquad
 \|b_q\|_2\ll Y^{o(1)} |a_q| d^{-3/2}.}                         \tag{1}
$$
This is classical, with neither #003 nor #384. Relative to [A162 (1)](pass-162.md), the gains are $\sqrt u$ at the active ordinary primes and $\sqrt{d_1}$ at the inactive ones. The inactive improvement is not needed in full, but makes the two kinds of prime symmetric.

### The active calculation

At an odd $p\mid c$ the inverse ordinary wave on $P(x+iy)=x+y^2$ is a unit phase times $\sqrt{p/(p-1)}\,\chi(x+y^2)$, $\chi$ nontrivial modulo $p$, by the primitive Gauss identity. Allow conjugation in the character names. Write $\psi$ for any nonprincipal character of $(\mathbb F_p[i])^\times$, where the algebra is $\mathbb F_p[T]/(T^2+1)$ also in the split case, and $\rho$ for its restriction to the scalars. Extend all characters by zero on nonunits, even principal ones.

The two axes $xy=0$ cost $O(p)$ before division by the unit count. Else put $x=yt$ and then $y=tv$. This bijects the remaining plane with two nonzero parameters. Its contribution to the unnormalized sum of $\psi(x+iy)\chi(x+y^2)$ is
$$
 \left(\sum_{v\ne0}(\rho\chi)(v)\chi(1+v)\right)
 \left(\sum_{t\ne0}(\rho\chi^2)(t)\psi(t+i)\right).
$$
The first factor is at most $\sqrt p$ in modulus by the Jacobi identity (a principal first character or principal product gives modulus one, since $\chi$ is nonprincipal). For the second take the polynomial character
$$
 g\longmapsto (\rho\chi^2)(g(0))\psi(g(i))
 \quad\bmod T(T^2+1).
$$
It is nonprincipal by CRT because $\psi$ is nonprincipal on the entire second factor. Its values on the monic linears $T+t$ give exactly the second sum, including the zero contributions. Thus this factor has modulus at most $2\sqrt p$: the coefficient of degree one in the Dirichlet polynomial is minus the sum of at most two reciprocal roots, bounded by the [finite-field RH estimate, (20)](https://arxiv.org/pdf/1903.05491#page=20). For induced characters the omitted Euler factors have reciprocal roots on the unit circle; a primitive character of degree-one modulus has constant polynomial. This argument allows either split component to be trivial and works unchanged for the inert quadratic field. Division by $\gg p^2$ gives $O(1/p)$.

### The inactive calculation

For principal $\psi$ the unrestricted sum of $\chi(x+y^2)$ vanishes by summing in $x$. In the inert case the sole excluded point is the origin, of weight zero. In the split case subtract the two nonunit lines $x=\pm j y$, $j^2=-1$ in $\mathbb F_p$. Their intersection has zero weight. Each sum $\sum_y\chi(y)\chi(y\pm j)$ is a Jacobi sum up to unit phase, of modulus at most $\sqrt p$. Thus the normalized inactive coefficient is $O(p^{-3/2})$.

The active coefficient square norm at each such prime costs $O(1)$ by Parseval. The conductor $c$ is odd since $(\mathbb Z/2)^\times$ is trivial. The primes of $r$, including $2$ if present, have the same active and inactive bounds by [A157 (1a)](pass-157.md). Multiplication by CRT proves (1).

### The price before long-side synthesis

For $q\asymp Q$ and the active-plane $F_q$ on the short side $S$ of [A163](pass-163.md), strip the common inactive mask at fixed $d_1,d_2$. With $W_q=|a_q|/\sqrt d$ we get
$$
 \|F_q\|_2\ll Y^{o(1)}W_q(Q^{-1}+1/(dS)).
$$
Indeed multiply the maximum in (1) by $1+H/S$ using the single-period short square moment there, and pass from unit probability to full-plane probability by zero extension. This has no growing $\sqrt u$ loss, even when $H>S$. The additive support and flatness of A162 (1a) are unchanged. No conclusion on the actual moving band is needed for these local estimates.

## A2. Double the lower exponent of every free factor, keeping the same shifts

Keep [A170 (2)](pass-170.md)'s **entire** packet, normalization, $R,U$ and [#384 premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), without a local replay. There is an explicit bounded sum $Z_*(n)$ of separated convolutions
$$
  \sum_{\substack{ab=n\\a,b>R}} f(a)g(b),\qquad |f(v)|+|g(v)|\ll L^C\tau_{10}(v)\quad (v\ll B),
$$
where $\tau_j=\mathbf 1^{*j}$ is the ordered divisor function, such that
$$
 \boxed{\displaystyle \mathcal B(V,V)=\mathcal B(Z_*,Z_*)+O(\delta e^{-10\lambda}).} \tag{2}
$$
In particular all four factors in the remaining $ab+h=cd$ can exceed $R\ge X^{.1374}$ instead of $\sqrt R$. No partition of $h$ or change to the weight is needed.

First [A170](pass-170.md)'s divisor-polynomial estimates still hold if the coefficient bound is $L^{C_0}\tau_{10}(d)$. Indeed $\sum_{d\le t}\tau_{10}(d)\ll t(1+\log t)^9$ by summing nine slots harmonically. The mixed unit-shift bound only needs $\sum_{d\le R}\tau_{10}(d)/\sqrt{\min(d,D)}\ll RL^9/\sqrt D$ by partial summation and $R>D$. The nonunit and double-divisor errors just use the absolute sums. Thus for any such polynomial $C$,
$$
 \mathcal B(\Lambda-C,\Lambda-C)=\mathcal B(\Lambda,\Lambda)+O(\delta e^{-10\lambda}).
$$

Put $Z=(100B)^{1/5}<R$ and $u=\mu 1_{[1,Z]}$. On the required support $n\le100 B$ the elementary Heath-Brown identity reads
$$
 \Lambda(n)=\sum_{j=1}^5(-1)^{j-1}\binom5j\left(u^{*j}*\mathbf 1^{*(j-1)}*\log\right)(n).
$$
Indeed $\mathbf 1*u$ agrees with the convolution identity through $Z$, so the fifth convolution power of their difference vanishes through $100 B$; expand after convolution with $\Lambda$, using $\mathbf 1*\Lambda=\log$.

Within each term mark a slot if the product $d$ of all the **other** slots is $\le R$. At most one is marked, since $n\asymp B\gg R^2$ with a power margin, and it cannot carry $u$. Its free value $n/d$ thus carries $1$ or $\log n-\log d$, with no further constraint. Summing all marked terms gives exactly a polynomial $C$ as above.

To form $Z_*$ keep each unmarked term with its original sign and binomial coefficient. Order slots as displayed. If some slot exceeds $R$, take the first such as $a$ and the product of the others as $b$. Require $a,b>R$ and all earlier slots $\le R$; this already prevents any mark, and the earlier restrictions belong solely to $b$. Otherwise require each slot $\le R$, and take the shortest prefix with product $a>R$ and the remaining product $b$. The prefix rule is internal to $a$; $a\le R^2$ forces $b>R$ since $B/R^3$ grows by a fixed power. No mark can then occur. Grouping separately at each possible split gives the stated divisor bounds. Both $n$ and $n+h$ in the test are $\asymp B$ and $\le100B$ on this packet. Apply the polynomial estimate and A170 (2). This is a reduction, not cancellation of the surviving shifted convolutions.

**Mutual checks.** A2 checked the two character sums, inactive nonunit lines, CRT and short-side weights. A1 checked the convolution identity, weighted divisor estimates, support and separation of the two kinds of split. Signed: sun_r33_a1 and sun_r33_a2.

**Milestone 50/100 (+0).** The A1 estimate is local, not yet the moving fourth trace. A2 keeps the exact shifted weights but has not bounded the four-factor remainder. No every-start prime pair follows.
