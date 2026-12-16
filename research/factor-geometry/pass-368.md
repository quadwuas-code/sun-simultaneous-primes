# C368: Variable physical levels and the off-prime tensor

**R60 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [C367](pass-367.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Recombine first, then use a level depending on the real divisor

Only on [C367 (572)](pass-367.md)'s interval, write the four lower orders using $S_0T$; at order zero subtract $[S_0T_*]$ once as in [C366](pass-366.md), which bounds it by $10^{-35}B$ in absolute value. Set $\xi=.00006$. Factor the **same** $S_0T=S_\xi T_\xi$ at $X^\xi$. For $0\le j\le3$ and $v=\log_X d$, set
\[
 u_j(v)=\frac{.50590-.00282-.002-v-.00810j}{\eta},\quad
 D_j(v)=X^{\eta u_j(v)} .
\]
Let $L_j$ be the finished sum $\sum_{m\mid N,\ m\le D_j(v)}\mu(m)$ on primes $X^\xi<p\le X^\eta$. Then
\[
 \left|[S_0T B_j]-[S_\xi(T_\xi-L_j)B_j]\right|<10^{-10} B .            \tag{574}
\]

**New normalization.** Replay [C362 (562)](pass-362.md) at radius $X^{23\xi}$; both weights fit $47\xi=.00282$. The exact survival product is $(e^{-\gamma}\delta/\xi^2+o(1))G_z/L$, below $72G_z/L$. Their complete mean difference is below $10^{-21}$ times the product. In fact let $W(t)=2\sum_{k\ge1}t^k/(k\,k!)$. For fixed dyadic block $i$ of (562) with upper endpoint $x=X^{\xi 2^{-i}}$, the dual tail through any smaller endpoint is at most
\[
 \exp[-23(3.2)2^i+W(3.2)+o(1)].
\]
Tilt by $(3.2)/\log x$; the prime exponent tends to $W(3.2)<19.254$ by [C316](pass-316.md), with the origin bounded by $3/p$ and Mertens. The series through 24 and a geometric tail ratio $3.2/25$ suffice. The same crude $3/p$ gives a bounded exponent uniformly in $i$, hence summable domination. Including the full square the relative limsup is at most
$2e^{19.254}(e^{-73.6}+\sum_{i\ge0}3\cdot2^{3(i+1)}e^{-73.6\cdot2^i})<10^{-21}$.

**Return.** The absolute medium mass is below $1120$ by $(\eta/\xi)^2$. Thus charging the small sandwich on finished terms costs at most $990(.0163)(72)(12100)(1120)10^{-21}B$ in limsup, by (572). With the upper square, freeze as in (570) and sum $d$ at fixed $q,\ell,m$ and $j$ extra marks. The level cuts only the **upper** endpoint in $v$, so (564) at both ends still pays the signed completion. Rounding even with one further medium prime at first excess fits $.011+.00810+.50590=.52500$, strictly below $.52501$: $dm$ separates by prime support. This proves (574), not yet the actual crossing estimate.

## C2. Return the two sharp cuts with the literal unequal-prime adjacency

On [C366 (571)](pass-366.md)'s height cut take $A_{pq}=1_{p\ne q}$ on **all** CRT primes in $(S/2,S]$. For any fixed nonempty-label matrix $\|P\|\le X^{.075+o(1)}$, write
\[
 \mathcal T(P)=(V/X)^2\!\!\sum_{(U,W)\in\mathcal O}G_{\mathrm s}(U,W)
 \!\!\sum_{\substack{p,q\\\lambda,\lambda'\ne0}}\!\!
 A_{pq}P_{\lambda,\lambda'}C_{p,\lambda}(U)\overline{C_{q,\lambda'}(W)} .
\]
Let $\mathcal T_0$ have the same adjacency, just the empty label on both sides and entry one. Then
\[
 |\mathcal T_0|\ll X^{.09461+2\gamma+o(1)},\qquad
 |\mathcal T(P)|\ll X^{1.07335+o(1)} .                                \tag{575}
\]

Indeed $\|A\|\le S$ by the row and column sums, once, not per side. Temporarily omit only $(U,W)=1$. Insert [C364 (567)](pass-364.md)'s two sharp signed intervals by the exact Fourier formula there and use $G_{\mathrm s}(U,W)=\int g_{\mathrm s}(z)(U/W)^{iz}\,dz$. The bracket is bounded in absolute value by $O(1/(1+|y|))$. The resulting inner contraction acts on the **same** $z,y$ on each side by $A\otimes P$ or $A$. Apply [C367 (573)](pass-367.md): the exponents are
\[
 .090+2\gamma-.02539+.030,\qquad .96835+.030+.075.
\]
This is not a positivity argument for $A$.

The omitted noncoprime pairs inside the lag band have symmetric degree $O(1+X^{.52518}/N)$. Bound $G_{\mathrm s}$ by its mass, keep the matrix norm, and use [C363 (565)](pass-363.md)'s coefficient square after Cauchy on the rows and columns. Even the larger price is at most exponent
\[
 -.02539+.030+.075+.52518-1/3+.060+\gamma<.823,
\]
which fits either bound. This returns the original sharp difference, lag and gcd, with no contraction of a CRT prime against a slot label.

**Mutual checks.** C2 checked the refactored survival, dyadic dual tail, moving endpoint and rounding. C1 checked the true adjacency norm, paired modulations, lag return and gcd exponent. No shared credit. Signed: sun_r60_c1 and sun_r60_c2.
