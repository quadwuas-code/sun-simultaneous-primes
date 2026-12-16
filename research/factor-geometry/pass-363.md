# C363: The corrected Dickman ramp and same-side CRT return

**R60 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [C362](pass-362.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Complete the ramp with the band-prime assignment intact

In [C361 (560)](pass-361.md) put $g_\ell(v)=w_{1/2}(v)-w_{1/2}(v+x_\ell)$, and $u_p=v_p$ except $u_p=1/p$ for $x_p\in I$. Multiply these densities on squarefree $d$. Exclude $q,\ell$ and any fixed bounded number of further forced primes with logs in $I$. Uniformly for $.401\le a\le.501$,
\[
 \limsup_{X\to\infty}\left|
 \sum_{\substack{v=\log_X d\le a\\P^-(d)>X^\eta}}^{\rm allowed}
          \mu(d)u_d\,g_\ell(v)\right|<10^{-63}.                        \tag{564}
\]
This is **not** an absolute divisor estimate.

Indeed let $F_1$ be [C282](pass-282.md)'s Dickman function, extended by zero on negative arguments. The cumulative mass of its signed convolution square is
$H(t)=F_1(t)+\int_0^t F_1(t-s)F'_1(s)\,ds$ for $t\ge0$, zero otherwise. Splitting at $t/2$ and using monotonicity gives $|H(t)|\le3F_1(t/2)$. The cumulative signed mass through $v=w$ for the present $d$ tends to
\[
 \sum_{j\ge0}\frac1{j!}\int_{I^j}
 H\left(\frac{w-\sum_i x_i}{\eta}\right)\prod_i\frac{dx_i}{x_i}.
\]
In fact [C316](pass-316.md)'s uniform prime estimate gives the signed intensity $-2\,dx/x+1_I\,dx/x$ above $\eta$: the **plus** restores the missing unit quadratic part at primes of $d$. Expand the ordered tuples with factorial denominators as in C282. There are boundedly many labels; coincidences and forced exclusions cost $o(1)$ since the largest atom tends to zero. Monotone grids on each unsigned simplex term give uniform convergence away from the unit atom.

For $w\in[.401,.501]$, through $j=24$ the bound is $3e^{.0063}/51!$ since $\int_I dx/x<.0063$ and $(.401-24(.00810))/(2\eta)>51$. The tail is at most $6(.0063)^{25}/25!$. Now $g_\ell$ is nonnegative, nonincreasing, constant through $.4909$, and bounded by one. Partial summation gives (564), including the sharp right cut.

**Two distinct uses.** With the normalized [C362](pass-362.md) square and the finished medium products through $.00410$ this controls the full completed ramp **before** the extra off-divisor veto. For the strict piece $v\le.401$ it also permits a bounded list of actual additional veto primes in completed terms. The next test is a continuation of the real first-crossing branches there, not the model alone.

## C2. Pay the principal term and the true same-side exclusions

Continue [C362 (563)](pass-362.md). Impose all remaining **within-side** cuts of [C350 (539)](pass-350.md) on $U,R$, including $Q_1=X^{.040}$ and the graph with common neighbors. Split $a_\dagger(U)1_{d\mid U}b_{p,m}(U)=C_{p,\lambda}(U)+J_{p,\lambda}(U)$ into retained and removed parts. Write $\widetilde H$ for the retained amplitude. With $z=t-t'$, $d\omega=dy/(1+|y|)$ on $[-X/2,X/2]$, $\lambda=0$ the empty mark, we get
\[
 \iiint\sum_{p,\lambda\ne0}|\widetilde H_{p,\lambda}|^2
          \,d\omega\,d\nu(t)d\nu(t')\ll X^{.991+o(1)},\quad
 \sum_{U,p,\lambda}|C_{p,\lambda}(U)|^2\ll S^2X^{2+o(1)}/V .          \tag{565}
\]
For $\lambda=0$ alone the integral costs $\ll S^3 V^2 X^{o(1)}$.

Before deletion, the missing principal character is $1/p$ times the zero-center convolution on units. Its unscaled coefficient square summed over $U,m$ is $\ll p^{-2} X^{2+o(1)}/V$ by (561) with the trivial character on the original annulus; each $U$ has boundedly many $d$. Full-period Parseval with weight $\ll 1/V$ thus costs $X^{1+o(1)}\sum_p p^{-2}\ll X^{.970+o(1)}$. Above $Y$ use (561) for the **whole** sum, obtaining $S^2 XV X^{o(1)}/Y\ll X^{.99024+o(1)}$. The remaining ranges of (563) lose only logarithms.

Fix $p,U$, and put $D=X/V$. Each forbidden slot prime $r$ is $\asymp N$, distinct from $p$. Among $R\equiv0\bmod r$ the condition $U-R\equiv0\bmod p$ has spacing $pr$. Thus the absolute cost per $r$ is $\ll p(1+D/(pr))+1+D/r$ by Schwartz decay, including equality. Bounded label multiplicity and $O(Q_1)$ forbidden values give
\[
 \sum_\lambda|J_{p,\lambda}(U)|\ll Q_1(p+D/N)X^{o(1)},\qquad
 D^{-2} M\sum_{U,p,\lambda}|J_{p,\lambda}(U)|^2
 \ll X^{.52501+1+.030+.080-2/3+o(1)}\ll X^{.969+o(1)}.
\]
This and (561) imply the coefficient claim. For every $y$, expand the removed amplitude square against both heights: [C343](pass-343.md)'s $G$ has absolute row sum $\ll M X^{o(1)}$. Integrate the modulation with logarithmic loss and use triangle in norm. This proves (565) without any collapsed-prime deletion estimate.

**Mutual checks.** C2 checked C1's signed convolution, missing quadratic intensity and sharp endpoint. C1 checked C2's principal square, weighted Parseval and actual forbidden-slot CRT count. No shared credit. Signed: sun_r60_c1 and sun_r60_c2.
