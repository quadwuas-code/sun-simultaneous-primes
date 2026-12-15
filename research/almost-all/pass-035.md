# A035: Large grids of actual successes and a parity obstruction for the linear input system

Keep [A033](pass-033.md)'s fixed squarefree $m>0$, $L=\log X$, $X<mr^2\le 2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$; any [A030](pass-030.md) windows of lengths $R\ge\sqrt X/L^A$, $H\ge X^{.49}/L^A$ and any prescribed legal residue pair $(a,b)$ modulo squarefree $W\le L^A$. The pair is legal if $P,Q$ are units in it. The constants may depend on fixed $m,A$ and grid size, not on the cell. Keep $C(W)=W^2/N_{PQ}(W)$.

## A1: One common offset progression shared by a progression of rows

Fix any integer $t\ge2$; put $J=\{0,\ldots,t-1\}^2$ and $s=t^2$. In the given cell call a pair **successful** exactly as in A033: $Q$ prime, $P$ squarefree, $\Omega(P)\le3$, least prime factor $\ge X^{.0808}$, at most one $\le X^{.210}$, and in case of three, the largest strictly between $X^{.347}$ and $X^{.700}$. We propose the following order of magnitude for the number of grids
\[
 (r+i d,\ k+j d)\quad ((i,j)\in J)
\]
entirely successful inside the cell and windows, with common **positive** spacing $d$ a multiple of $W$ and $d\ge cH$ for a sufficiently small fixed $c>0$:
\[
 \asymp \frac RW\left(\frac HW\right)^2
 \left(\frac{C(W)}{L^2}\right)^s . \tag{1}
\]
Thus the $t$ offset values are shared by all $t$ rows, not independently chosen on them. It is the **square roots of the row indices divided by $\sqrt m$**, i.e. the $r$ coordinates, that are equally spaced, not the $n=mr^2$ themselves. The estimate allows a composite linear partner at every grid point.

### Two-coordinate envelope

Initially assume $W$ contains all primes through $w=w(X)\to\infty$. Work in integer coordinates of the cell, $(r,k)=(a_0,b_0)+W(x,y)$, with any translation within the same residue class. Put $M$ equal to the number of eligible $k$ in the window, so $M\sim H/W$. Choose
\[
 D=X^\eta,\qquad 0<\eta<.01/(s2^{s-1}).
\]
Use primes $p\le D^{.05}$ outside $W$. Now $g_p$ is the density of $p\mid PQ$ on the **two-variable** residue space. Then $1-g_p=(1-1/p)^2\bar f_p$, with $\bar f_p$ in [A022](pass-022.md). Use [A034](pass-034.md)'s centered square with this density:
\[
 \pi_p=\frac{g_p-1_{p\mid PQ}}{1-g_p},\quad h_p=\frac{g_p}{1-g_p},\quad
 G=\sum_{l\le D}h(l),\qquad
 \nu=\frac1G\left(\sum_{l\le D}\pi_l\right)^2.
\]
Here $l$ runs over squarefree products of the selected primes, with multiplicative extensions. The full sum of $h$ without the cutoff is $\prod(1-g_p)^{-1}\asymp_m L^2/C(W)$ by A022, with fixed $\eta$ understood. The corresponding mean of $\log l$ is at most $3\log(D^{.05})+O_m(1)$ by the union bound on the local zero sets and Mertens. Markov therefore gives $G\asymp_m L^2/C(W)$; $\nu=G$ at every successful point.

Recall why a uniform expansion works: $\pi_p^2=h_p+(h_p-1)\pi_p$. Thus $\nu=\sum_{l\le D^2}\lambda_l\pi_l$ with $\lambda_1=1$ and $|\lambda_l|\le3^{\omega(l)}$ for all large $X$. A prime of $l$ may be supplied by the first term, the second, or both; the common primes not in $l$ sum with nonnegative weight $h$ to at most $G$. All primes here are large.

### Checking the multidimensional theorem

Use [Conlon–Fox–Zhao, Definition 2.8 and Theorem 3.1](https://www.its.caltech.edu/~dconlon/relative-szemeredi.pdf#page=8), not a separate application of the one-dimensional theorem to each row. Choose a prime $4M<N<8M$. On the target group $(\mathbb Z/N)^2$ use $\nu$ evaluated at the canonical representatives of its two coordinates. The source group is $\mathbb Z/N$, and $\phi_j(u)=j u$ for $j\in J$ a two-component vector. The differences generate the target by the two unit directions.

The required test is the average of any subproduct of the $s2^{s-1}$ weights on the forms
\[
 L_{j,\omega}=\sum_{i\ne j}(i-j)x_i^{(\omega_i)},\quad
 \omega\in\{0,1\}^{J\setminus\{j\}} ,
\]
with independent cyclic variables $x_i^{(0)},x_i^{(1)}$. For clarity, the exponent notation labels copies. Each form has rank two for large $p$, since the grid differences from $j$ span the plane. Any two distinct forms have a variable present in one and absent from the other: for different omitted indices use one of those indices, and otherwise use a changed copy. For that variable the direction is some fixed nonzero $(u,v)$. Along the resulting line, $P$ is quadratic with nonzero leading coefficient if $u\ne0$, otherwise linear with nonzero slope. The leading coefficient of $Q$ is $W^2(mu^2+v^2)$, nonzero for all sufficiently large selected primes. Hence there are at most four forbidden parameter values independently of all translations. Conditional on the other variables this gives a bound $4/p$ for failure at the first form, while the second form has unconditional failure probability $g_p\ll1/p$. Thus two failures cost $O_t(1/p^2)$ even though two joint vector values need not be independent.

To pass from cyclic representatives to these complete local tests, divide the input cube into boundedly many polytopes according to the multiples of $N$ subtracted in each output coordinate; each piece now has affine lifts with constant translations. In the expanded product of $h\le s2^{s-1}$ copies of $\nu$, the joint modulus $q$ is at most $D^{2h}$. Tiling each polytope by $q$-cubes costs $O_t(q/N)$ in normalized boundary error, as the faces are bounded in number with fixed directions and the local $\pi_l$ are bounded by one. Summing over at most $D^{2h}$ choices, with divisor weights $D^{o(1)}$, costs $O_t(D^{4h+o(1)}/N)=o(1)$. In a complete cube one occurrence of $p$ alone averages to zero; any two or more cost $O_t(1/p^2)$ in absolute mean by expanding the centered factors and using the two-failure estimate. The absolute total away from the constant term is bounded by
\[
 \prod_{p>w}(1+O_t(p^{-2}))-1=o(1).
\]
This verifies the required linear forms condition uniformly over the translations.

### Tiling the long side, and controlling the step

Partition the eligible $r$ coordinates into consecutive blocks of $M$ rows, padding the last block by zeros in the success indicator. Since $R/H\to\infty$, the padded area is negligible relative to the total area. On each translated $M\times M$ square define $f=G1_{\rm success}$, zero elsewhere on the cyclic group. Then $0\le f\le\nu$ and $\mathbb E f\le1+o(1)$ by the single-form test. The average of these means over blocks is bounded below by a positive constant by [A033 (1)](pass-033.md) and the value of $G$. Consequently a positive fraction of blocks meet a fixed positive mean threshold. On each such block the cited theorem gives at least $\gg N^3/G^s$ grid parameters. The cyclic step has a unique signed integer lift of magnitude below $M$ by taking adjacent differences: all such differences are congruent and have magnitude below $M<N/2$. Reverse the two axes together if the lift is negative. Step zero contributes at most $M^2$. Thus after summation over blocks the positive-step lower bound has order (1) before imposing $d\ge cH$.

For a step cutoff, sum $\prod_{j\in J}\nu(x+j_1 u,y+j_2 u)$ in actual integer cell coordinates over the two base intervals and $1\le u\le cH/W$. No wrap or restriction on the endpoints is needed for this upper bound. The local pair estimate still holds: condition on the first site's two coordinates, leaving $u$ uniform and the second site moving in a fixed nonzero grid direction. Single-site averages are uniform. The same cube argument, normalized by $(R/W)(H/W)^2$, has boundary error $O_t(D^{4s+o(1)}/M)$, hence gives $O(c)+o(1)$ after normalization. Since each successful grid contributes $G^s$, a small enough fixed $c>0$ preserves the desired lower bound. The same argument with $c=1$ gives the upper bound. For the upper bound when $W$ lacks small primes simply omit all primes up to a fixed threshold depending on $m,t$; $G$ changes in its comparison by at most a constant, and the convergent Euler error is bounded rather than $o(1)$.

### Returning the lower bound to every legal cell

All lower constants and the step cutoff above can be chosen independently of the rate at which $w\to\infty$, for moduli up to $L^{A+1}$: the complete error is $O_t(1/w)$, all boundary errors vanish uniformly, and the relative theorem is applied at a fixed density. Equivalently these conclusions apply along any sequence on which $w\to\infty$.

If the lower ratio to (1) for general $W$ tended to zero on a subsequence, put $W'=\operatorname{lcm}(W,\prod_{p\le w}p)$ and choose $w\to\infty$ along it so slowly that $F=W'/W\le L$ and that ratio times $F$ still tends to zero. The original cell has exactly $F^2 C(W)/C(W')$ legal lifts by CRT. Grids counted within distinct lifts are disjoint; their physical step still exceeds the same $cH$ and is a multiple of $W$. Summing the lower estimates at $W'$ bounds the original ratio below by
\[
 \gg \frac1F\left(\frac{C(W')}{C(W)}\right)^{s-1}\ge \frac{\mathrm{const}}F,
\]
a contradiction. This proves (1) under the preceding research deductions.

## A2: A single parity witness even when the marker floor is removed

This is a limitation of **particular input inequalities**, not a model of the simultaneous distribution on grids. Work in [A033](pass-033.md)'s units $.08e^\gamma T_cV_c(X^{.08})$, $\theta=.3232$. Allow any fixed positive tag and cut exponents, including below $.0808$. For ordered distinct tags with exponents $t_i$, sum $\sigma<\theta$, require every untagged factor exponent to be at least $\rho>0$. Include zero tags. Suppose the available lower and upper prices per $\prod_i dt_i/t_i$ are
\[
 \frac{f((\theta-\sigma)/\rho)}{\rho e^\gamma},
 \qquad
 \frac{F((\theta-\sigma)/\rho)}{\rho e^\gamma},
\]
the usual [linear-sieve functions](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/weighted-sieves-with-switching/986429394BA969687D48224E177E2F1C). Also allow switched upper prices of at least $5.49$ times the unordered simplex volume on any residual product shapes. We construct a single witness respecting all these prices with **no one- or two-factor points**. This does not assume a switch has actually been proved on every shape. The stronger $3.1$ obstruction in [A034](pass-034.md) remains for the narrower range there.

### Appending an invisible factor

Choose $b\in(\theta,1-\theta)$ with probability density $h(b)/(J_0 b)$, where $J_0=\int h(b)\,db/b$ and $h$ is zero outside the interval. Let $\alpha=1-b$. For each even $l\ge2$ take $l$ virtual exponents $x_i>0$, $\sum_i x_i=\alpha$, with measure
\[
 \frac{2\,dx_1\cdots dx_{l-1}}{l!\prod_i x_i},
\]
and append $b$. The combined positive measure is sigma-finite, finite on every fixed positive roughness cut; it is not a probability distribution on all shapes. Every shape has odd cardinality at least three. Relative to the symmetric simplex volume $dt_1\cdots dt_{j-1}/(j!\prod_i t_i)$ at $j=l+1$, its density after symmetrizing is
\[
 \frac{2}{J_0}\sum_{i=1}^j h(t_i).
\]
Indeed each choice of the appended slot has probability $1/j$ under the label symmetrization; the remaining slots were already symmetric, and the coordinate-elimination Jacobian is one.

Use
\[
 h(b)=
 \begin{cases}
 (125b-39)/8 & \theta<b\le.344,\\
 1/2 & .344<b\le.656,\\
 1-h(1-b) & .656<b<1-\theta.
 \end{cases}
\]
It is positive and nondecreasing on the interval. At most three terms of the sum can be nonzero. Two sum to at most one by reflection and monotonicity. If three occur, each is at most $1-2\theta=.3536$, so $h(b)\le(125b-39)/8$ for each, and the sum is at most $(125-117)/8=1$. Finally
\[
 J_0=.65-\frac{39}{8}\log(.344/.3232)+\frac12\log(.656/.344)
 -\frac{78}{8}\log(.6768/.656)
 =.36435776\ldots >2/5.49
\]
by the logarithm series with tail in [A025](pass-025.md). Thus all the indicated switched volume upper bounds hold simultaneously.

### Matching the tagged inequalities

Since $b>\theta$ it can never be tagged. For $j$ ordered tags, $v=\alpha-\sigma>0$, so the remaining virtual count $n=l-j$ is positive with $n\equiv j\bmod 2$. At fixed $b\ge\rho$, the ordered incidence per $\prod_i dt_i/t_i$ is
\[
 \frac2\rho \sum_{\substack{n\ge1\\ n\equiv j\bmod2}}\frac{D_n(v/\rho)}{n!},
\]
where $D_n$ are the simplex convolutions of [A032](pass-032.md). There are $l!/(l-j)!$ choices of the tags. Scaling the remaining exponents by $\rho$ costs $1/\rho$, since one coordinate is eliminated. If $v/\rho<1$ this is zero, as allowed by the lower price. For $u=v/\rho\ge1$ the even and odd sums $2e^\gamma\sum D_n(u)/n!$ are respectively $f(u)$ and $F(u)$. Indeed $D_1(u)=1/u$ there and $(uD_n(u))'=nD_{n-1}(u-1)$ for $n\ge2$ off endpoints. This gives the linear-sieve delay equations and initial functions: $f=0$ through $2$, $F(u)=2e^\gamma/u$ through $3$ on this range.

To see the bracketing directly, $D(u)=u(F(u)-f(u))/(2e^\gamma)$ is one on $[1,2]$ and has derivative $-D(u-1)/(u-1)$ above two. Hence $(u-1)D(u)=\int_{u-1}^u D(t)\,dt$ there, excluding a first zero. The lower function is nondecreasing and the upper nonincreasing: this holds directly through three, and a first derivative failure thereafter would still have $F(u-1)\ge F(u)>f(u)\ge f(u-1)$, contradicting the delay equations. Thus either parity at $u$ is within the prices at $(\theta-\sigma)/\rho\le u$. If $b<\rho$, the cut deletes the shape but $\rho>\theta$ makes the lower price zero. Averaging over $b$ completes the simultaneous check.

This obstruction includes signed combinations of these inputs and tests with varying cutoffs. It is **not** integer data and does not rule out additional correlations, better prices on specific shapes, or a new route. At a uniform switched price $2/\delta$ one would need $\delta>2/5.49$ just to get outside the displayed guarantee by raising that level alone; that is not a sufficient level for a two-factor theorem.

**Mutual checks.** A2 checked the multidimensional form ranks, one-variable restrictions, cyclic lift, block counts and refinement. A1 checked the symmetrization, parity convolution, monotonicity and the piecewise capacity integral. Both sign these proposed deductions; no claim of external verification.

**Milestone 50/100 (+0).** The grid result concerns genuine prime $Q$ and a restricted almost-prime $P$. It supplies neither simultaneous primes nor coverage of all rows. The pricing obstruction is about the specified inequalities only.
