# C167: Pool the divisor densities and retain the exact output denominator

**55/100 (+0) on the every-start prime-pair target.** C1 gives one common classical sieve model on actual prime columns at the enlarged, tapered level. C2 bounds the full three-factor test at all cutoffs and weights off a small local exceptional set, also classically. Both statements have residual gaps.

## C1. Average the changing local densities on actual prime columns

This section is classical, with neither external premise. Use [C166 (195)](pass-166.md)'s notation, $L=\log X$, $w=L^{200}$ and
$$
 \mathcal D=\{d\le M^{1.041}:\ \mu^2(d)=1,\ p\mid d\Rightarrow p\ge w,\quad
             d\,P^+(d)^{1/4}\le M^{1.239}\},
$$
where $P^+(1)=1$ and otherwise $P^+$ is the largest prime factor. Take the multiset $\mathcal A$ of **actual** $Q=P+k(k-1)$ with prime $P\in\mathcal P$, $k\in P-\mathcal N$, $p_{\min}(Q)\ge w$. Write $\mathcal A_d$ for its multiples of $d$, and
$$
 \alpha_P=\prod_{p<w}(1-\rho_p(P)/p),\qquad
 X_G=N\sum_{P\in\mathcal P\ {\rm prime}}\alpha_P\gg \frac{MN}{L\log w}.
$$
Indeed [C165 §2](pass-165.md) supplies $\gg M/L$ such columns with $\alpha_P\gg 1/\log w$: replacing its $L^{20}$ by $L^{200}$ costs a bounded factor by Mertens and $\rho_p(P)\le2$. We prove
$$
 \boxed{\displaystyle \sum_{d\in\mathcal D}3^{\omega(d)}
             \big|\,|\mathcal A_d|- X_G/d\,\big|\ll MN/L^{10}.}       \tag{197}
$$
In particular the density used above the presieve can be the **same** $1/p$ at all primes. The absolute values in (197) are outside pooling over columns.

### More latitude for the small-mark part of (195)

First (195) itself holds with $1.032$ replaced by $1.042$, keeping $1.2395$ and $2.979$. Keep $d\le M^{.98}$ separate as before. Split at largest prime $M^{.685}$ instead of $M^{.74}$; discard $g=(d,d')>M^{.105}$ in each square at cost $M^{1+2.084-.105+o(1)}$.

In the small-mark square build $g\mid B\mid d$ by decreasing insertions to
$\min(M^{.504},\sqrt d)$. The first insertion gives at most $M^{.790}$. If a later insertion overshoots $M^{.790}$, the last inserted prime $p$ exceeds $M^{.286}$ but is below the lower threshold by the preceding insertion. Use $B=d/p$ instead: it contains $g$, is at least $\sqrt d$ and at most $M^{.756}$. Thus $B\le M^{.790}$ and $d/B\le M^{.538}$, so
$$
 M^{1.065}\le [d,d']/B\le M^{1.580}.
$$
Take $H=\lfloor M^{.210}\rfloor$ for a per-pair cost $M^{.895+o(1)}$ in the same shift bound. For the large-mark dyads $q\asymp Y$ the two cofactors in (195) are now at most $M^{.357}$, hence $B\le M^{.714}$. Take the same $H$; the pair cost is $\ll X^{o(1)}(M^{.895}+\sqrt{MY})$. The first term sums at exponent $2.084+.895=2.979$, the second as in (195). This proves the upgrade.

### Presieve without column-dependent divisor coefficients

Apply the adjacent Bonferroni bounds of C165 §3 to the primes below $w$, of orders near $(\log L)^2$. Their support consists of $b\le M^{o(1)}$ and their CRT means differ from $\alpha_P$ by $O_A(L^{-A})$ for every fixed $A$, by the factorial tail there. Multiply the bounds by $1_{d\mid Q}$ for $d\in\mathcal D$. In the CRT mean this multiplies by $\rho_d(P)/d$. To sum absolute discrepancies of either polynomial over $d$, take coefficients $3^{\omega(d)}$ times the signs of the **pooled** discrepancies. The resulting single polynomial on $db$ obeys the upgraded (195) by the slack in both exponents, and has subpower coefficients by the disjoint prime ranges. Cauchy over $P$ gives a cost $M^{1.9895+o(1)}$. Since $\sum_{d\in\mathcal D}6^{\omega(d)}/d\ll L^6$, the inequalities give
$$
 \sum_{d\in\mathcal D}3^{\omega(d)}
 \left|\,|\mathcal A_d|-\frac Nd\sum_{P\in\mathcal P\ {\rm prime}}
                       \alpha_P\rho_d(P)\right|\ll MN/L^{20}.
$$

### Two ranges of quadratic characters

For odd squarefree $d$ expand $\rho_d(P)=\sum_{r\mid d}(\frac{1-4P}{r})$. The $r=1$ term gives (197)'s main term. With $S_r=\sum_{P\in\mathcal P\ {\rm prime}}\alpha_P(\frac{1-4P}r)$, the remainder costs at most
$$
 \ll NL^3\sum_{w\le r\le M^{1.041}}^{*}\frac{3^{\omega(r)}}r|S_r|,
$$
summing the complementary divisor first; the star keeps odd squarefree integers. On each dyad $T<r\le2T$ the inner sum is
$\ll L^{9/2}T^{-1/2}(\sum^* |S_r|^2)^{1/2}$
by the Euler product for $9^{\omega(r)}/r$ on squarefree integers.

* For $T\le M^{.98}$ the square sum is $\ll ML(M+T^2)$. Indeed the additive Fourier coefficients of the shifted Jacobi character in $P$ have squared mass at most one and are supported on reduced fractions by primitivity (or CRT and local zero means). Apply Cauchy for each $r$, then the geometric-sum Gram bound to all the fractions separated by $\gg T^{-2}$, with squared input norm $\le M$. The dyadic bound is $\ll ML^5(T^{-1/2}+\sqrt{T/M})$.
* For $T>M^{.98}$ apply [Heath-Brown, Corollary 2, p. 238](https://matwbn.icm.edu.pl/ksiazki/aa/aa72/aa7234.pdf#page=4) to the primitive real characters $(\frac{\cdot}r)$, using coefficients at **positive** integers $4P-1\le12X$ (the factor $(\frac{-1}r)$ is harmless). No squarefreeness of $4P-1$ is assumed. For each $P$ the integers $4P'-1$ giving square product have the same squarefree part, hence are spaced by $\gg\sqrt X$ on this interval. The square sum is therefore
$$
 \ll X^{o(1)}(X+T)M(1+M/\sqrt X)
       \ll M^{2.953+o(1)}.
$$
  Here $X\le M^{1.905}$ and $M/\sqrt X\ll M^{.048}$. The dyadic bound after Cauchy is $\ll M^{.9865+o(1)}$.

Since $T\ge w/2$, these bounds give (197). This removes the density issue for a pooled weighted sieve, not the tapered support condition. A positive lower still has to be proved within that support.

## C2. Every cutoff and every cofactor weight outside a small local set

This part too is classical. Write $T(n,S;a)$ for [C166 (196)](pass-166.md)'s sum with the full $D$, keeping the exact three scales and smooth weights fixed. In every interval $I$ of at most $M$ starts, for $0\le\epsilon\le.0001$,
$$
 \boxed{\#\{n\in I:\sup_{S,a}|T(n,S;a)|>M X^{-\epsilon}/(\log X)^A\}
         \ll_A X^{44\epsilon+o(1)} .} \tag{198}
$$
Here $A>0$ is fixed; $R\le S\le X^{.030}$ and all $|a_c|\le1$ can be chosen separately for every start. In particular the assigned power price holds except at most $X^{.0044+o(1)}$ times per $M$ starts. This is not (184) for primes. The moment is taken at the *actual output denominator*, including all its small values, so no reciprocal character input is required.

By (196)'s proof the part $f\le R$ of $D=\sum_{e,f} b_e(n)h_f(n,P)$ costs $O(M X^{-.00011+o(1)}+M X^{-.0002+o(1)})$. Use $f>R$, $(e,f)=1$, $ef\le S$. Since $|b_e(n)|\ll X^{o(1)}/e$, triangle in the $\ell^{44}(I)$ norm permits fixing $e$ at subpower total cost. Also fix $c$ by triangle even for the supremum, setting $P=cu$, $J=M/c\gg X^{.421}$; we seek a norm bound $J X^{o(1)}$ before summing $c$. The weights on $u$, combining all three free factors, are fixed and divisor-bounded. The moving interval $cu-n\in V$ is a subinterval of a common interval of $O(J)$ integers as $n\in I$ varies.

Take a dyad $f\asymp D_0$. Keep the start Fourier modes of reduced denominator $r\mid f$ with $f/r\asymp H$. For fixed subintervals in $u$ and $f$, with $u$ length $K$, the sum is a polynomial in $n$ of total squared coefficient mass at most
$$
 X^{o(1)} H D_0^{-2}\sum_{f}\sum_{j\bmod f}^{*}
          \left|\sum_u v_u e(ju/f)\right|^2
 \ll X^{o(1)}H D_0^{-2}(K+D_0^2)K ,
$$
where $v_u$ are the fixed weights and the star takes units; the $f$ sum retains its prescribed subset. In fact $(c,f)>1$ contributes zero. Otherwise the matrix $h_f(n,cu)$ on the full residue grids has absolute row and column sums $X^{o(1)}$ by [C161](pass-161.md)'s root bound in each direction. It kills input frequencies not of exact denominator $f$ by local centering over $u$. Thus input and output Parseval each cost $1/f$ in squared norm for the unnormalized input sums and normalized output coefficients. A reduced output repeats $O(H)$ times, and the displayed second bound is the ordinary additive large sieve by spacing. Both estimates apply also to the **sum** of squared masses over disjoint $f$ subintervals by adding the inputs; then over disjoint $u$ subintervals the rightmost factor $(K+D_0^2)K$ sums to $O(J^2)$ since $J\gg D_0^2$.

Use [C159 (182)](pass-159.md)'s moment lemma with $s=22$ on each rectangle. Binary interval decompositions on both axes allow both maxima: each rectangle uses at most a bounded number of tree nodes per pair of depths, and at fixed depths the maximum to power $44$ is at most the sum of those powers over nodes. Bound the sum of $22$nd powers of masses by the $22$nd power of their sum. Thus the $44$th moment costs, up to $X^{o(1)}$,
$$
 \left(M(D_0/H)^{21}+(D_0/H)^{44}\right)
       (H J^2/D_0^2)^{22}
   =J^{44}(M H D_0^{-23}+H^{-22})\ll J^{44},
$$
since $H\ll D_0$ and $22(.0249)>.52501$. Sum the dyads, $e$ and $c$ in norm as above; $\sum_{c\asymp C} M/c\ll M$. Markov gives (198). No possible exceptional start is discarded from the original conjecture.

**Mutual checks.** C2 checked C1's modulus splits, presieve and shared coefficients, and both character ranges including the square-product norm. C1 checked C2's moving interval, input centering, both Parseval factors, output multiplicities and binary moment bound. Internal only. Signed: sun_r32_c1 and sun_r32_c2.
