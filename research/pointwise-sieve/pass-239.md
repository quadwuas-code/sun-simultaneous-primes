# B239: Coherent character rectangles and descending prime relays

**R46 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B238](pass-238.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. The signed ratio test needs whole rectangles of compatible phases

Use [B238](pass-238.md)'s nonexceptional moduli, without the graph cut. Keep [B237](pass-237.md)'s $F_2$ and let $J^\circ_{\chi\psi}$ omit shift zero in $J_{\chi\psi}$, at its previous negligible cost. In the bipartite graph of nonzero
$$
                    b_\chi\overline{b_\psi}J^\circ_{\chi\psi}
$$
color by argument in $m=\lceil X^{.001}\rceil$ equal sectors of the circle. One may additionally split by any subpower number of classes per block. Put $U=\lceil X^{.002}R^{14}\rceil$. Within each color and class, successively remove any edge failing **any** of the following tests in the current graph:

* It lies in a complete $3$-by-$U$ rectangle and in a complete $U$-by-$3$ rectangle.
* It lies in at least $dU^3$ complete $3$-by-$3$ rectangles.

All vertices on the same side of a rectangle must be distinct. Classically the total cost of removed edges is
$$
 \boxed{\displaystyle\sum_{r,d}\sum_{\rm removed}
               |b_\chi b_\psi J^\circ_{\chi\psi}|
                    \ll\mathcal W X^{-.00015}.}                         \tag{129}
$$
In particular on any four-cycle of a surviving rectangle,
$$
 \left|\arg\!\left(J^\circ_{\chi\psi}J^\circ_{\chi'\psi'}
         \overline{J^\circ_{\chi\psi'}J^\circ_{\chi'\psi}}\right)\right|
                    \le 4\pi/m
$$
with principal argument: all vertex phases cancel. The test is not a bound on the remaining signed sum.

### From degrees to the actual spectral norm

Let $M$ be the zero-one matrix of **all** removed edges in a block, $\Lambda$ its Euclidean operator norm. Set $v_\chi=q_\chi^{.495}|b_\chi|$ and $P_{\chi\psi}=|J^\circ_{\chi\psi}|/(q_\chi q_\psi)^{.495}$. By B238's ratio estimate every row and column sum of the entrywise eighth powers of $P$ is $\ll X^{o(1)}D^{-4}Z_d$: use the triangle inequality in the eighth norm over divisors $g$ then the divisor bound. Hölder gives
$$
 \sum M_{\chi\psi}P_{\chi\psi}v_\chi v_\psi
 \le\left(\sum P_{\chi\psi}^8 v_\chi v_\psi\right)^{1/8}
      \left(\sum M_{\chi\psi}v_\chi v_\psi\right)^{7/8}
 \ll X^{o(1)}D^{-1/2} Z_d^{1/8}\Lambda^{7/8}\sum v_\chi^2
$$
by Schur's test. We claim $\Lambda\ll X^{o(1)}m d^{2/3} U^{1/3}$. This suffices since $Z_d\le D X^{.02041}/Y^4$,
$$
 D^{5/24}Y^{-1/2} X^{.02041/8+(.001+.002/3)7/8}R^{49/12}
                   \ll X^{-.02045} R^4
$$
by $D\ll X^{.6851}/R$. Sum using B238's weighted square bound and $.7054-.02045=.68495$.

### First-deletion count

For each color and class divide the removed edges according to one failing test. Edges removed for lacking a $U$-by-$3$ form a graph containing none: consider the first removed edge of a hypothetical rectangle. Likewise for the transpose. In the graph removed for the last test, the number $N$ of ordered $3$-by-$3$ rectangles is $\ll d^3U^3$ by charging to the first removed edge. It suffices by the norm triangle to bound each graph's norm $\lambda$ by $O(d^{2/3}U^{1/3})$.

Write $A$ for its matrix, transposing if needed, and take a nonnegative unit vector $x$ with $\|Ax\|_2=\lambda$. Write $c_{ijk}$ for the common-neighbor count of three columns. Then
$$
 \lambda^3\le d^{1/2}\sum_{i,j,k}c_{ijk}x_i x_j x_k.
$$
Repeated indices cost at most $3d^2$ on the right by $c_{ijk}\le d$ and $\|x\|_1\le\sqrt d$. In the forbidden-rectangle case all distinct triples have $c_{ijk}<U$, so cost at most $Ud^2$. Otherwise triples with $c_{ijk}<3$ cost at most $2d^2$. For the remaining distinct triples $\sum c_{ijk}^3\ll N$ since $c^3\ll c(c-1)(c-2)$ at $c\ge3$. Thus $\sum c_{ijk}^2\ll d N^{2/3}$ by Hölder. Cauchy against the triple products now costs $\ll d N^{1/3}\ll d^2U$ including the leading square root. This proves the claim and (129).

## B2. Polynomial-depth relay trees, with one shared prime per edge

Use [B233](pass-233.md)'s #003 simultaneous lower and [B236](pass-236.md)'s projection. Shrink the B233 exponent $\xi$ if necessary and put $\rho=\xi/20$. Off $O(X^{1-14\rho})$ roots in $(X,2X]$, simultaneously for each **common** $H$ from $\lfloor X^{.219}\rfloor$ to $X^{.49}$, one can build the following directed, decreasing trees:

* Root at the given start. Allow any tree of depth $\le X^\rho$ with $\le HX^{-4\rho}$ edges. At each attachment from an existing vertex $m$, choose **adaptively** any $I\subseteq[H]$ an interval of length $\ge HX^{-\rho}$, and any triple-legal class $b\bmod r$, $r\le X^\rho$.
* There are $\ge .0009 L_0(m)$ choices of $h$ in that test giving a new child $n=m-2h-1$ in $(X,2X]$. The two Sun pairs, with offsets $h$ at $m$ and $h+1$ at $n$, share the quadratic prime $m+h^2$. Require all vertex starts distinct, all the three primes $m-h,m+h,m+h^2$ distinct within and across edges, and all endpoint offsets on different edges distinct. The shared prime is counted once per edge.
* One may attach any fixed $t\ge3$ children together on one test in an arithmetic progression of $h$'s with step $\gg_t|I|$, subject to the same size and depth limits. The child starts then have twice that spacing in reverse order.

### A single sparse deletion for the whole reachable interval

Let $E$ be B233's $O(X^{1-\xi})$ exceptional starts. Discard roots within $4X^{.49+\rho}$ of $X$. For each dyadic $U\le H<2U$ discard roots whose preceding interval of length $6UX^\rho$, including the root, contains more than $UX^{-4\rho}$ elements of $E$. This costs $O(X^{1-\xi+5\rho})$ roots per scale by double counting. Discard $E$ itself. Every possible path stays in this interval since each drop is at most $2H+1$.

Maintain that every chosen vertex is outside $E$. For each new edge, hitting $E$ excludes at most $HX^{-4\rho}$ offsets by injectivity. Prior vertices, output primes and offsets forbid only $O(HX^{-4\rho})$ further offsets: each of the three prime expressions is injective for positive $h$, as are the child and both offsets. Delete $h=1$ also. By [B198](pass-198.md) and B233, $L_0(m)\gg H X^{-2\rho-o(1)}$, so these deletions are $o(L_0)$ against B233's $.001L_0$ lower. This proves the individual claim by induction in any parent-before-child order. For a batch also delete $h\le\sqrt H$, then use [B234](pass-234.md) on the remaining dense offsets. Its macroscopic spacing keeps the endpoint offsets disjoint for large $X$, and it guarantees distinct primes within the batch as well.

This is a network of exact shared witnesses, **not** propagation to a specified bad start: children are chosen, never forced, and none can be $2\bmod3$.

**Mutual checks.** B2 checked B1's phase cancellation, spectral interpolation, rectangle counts and budget. B1 checked B2's exceptional-root count, adaptive choices, collision exclusions and batch progression. Internal review only. Signed: sun_r46_b1 and sun_r46_b2.
