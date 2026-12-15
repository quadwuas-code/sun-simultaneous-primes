# B103: Control shifted phases and shorten the almost-all witness range

**45/100 (+0).** B1 gets arbitrary logarithmic accuracy at each additive frequency of the short side of the mixed loss. This is not a sum over an arbitrary failure mask. B2 gets a genuine witness at offsets no larger than $X^{2/15+\epsilon}$ on almost every start of the full shell without the Chen-Gupta-Li preprint, not on every input.

## B1. Uniform additive twists at the longer offsets, with genuine linear primes

We keep the two windows disjoint. Here is progress on the **short-side term of the mixed loss** at $M=\lceil X^{.52501}\rceil$, beyond the square-root scale at which a translation of the starts fits a box of length comparable to $M^2$. Unlike [C094 (52a)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-094.md), we twist the **start** $n$, not the linear value $p$. The result is uniform even when the twist shifts the stationary point of the quadratic sum. The linear coefficients are now genuine primes, not arbitrary.

Take $L=\log X$, $2M<k\le2.1M$, $p=n+k$, $m=n+k^2$, and the exact C093 phase $F$ and C094 principal density $f$ including their smooth cutoffs. For any fixed $A>0$ set
$$
 R=L^{10(A+10)},\qquad Z=R^2,\qquad
 W(m)=\frac{f(m)\mathbf1_{P^-(m)>Z}}{\prod_{\ell\le Z}(1-1/\ell)}
$$
with products over primes. Then
$$
 \boxed{\displaystyle
 \sup_{\alpha\in\mathbb R}\left|
 \sum_{X<n\le2X} e(\alpha n)
 \sum_{k:\,p\ {\rm prime}}(F-W)(m)\right|
              \ll_A XM L^{-A}.}                                       \tag{A}
$$
Here $e(t)=e^{2\pi it}$. The same statement holds with $F$ restricted to [C096's uncut sample](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-096.md) while **not** restricting $W$: apart from the filters built into $F$, only $(m,n+1)=1$ needs enforcing. For fixed $n$ any prime spoiling this exceeds $z=X^{1/2200000}$ and requires $k\equiv\pm1$ at that prime. The $O(1)$ such divisors cost $O(L(M/z+1))$ per row, negligible here. This is a comparison for the physical term, **not** a replacement for the actual projected price in $S_n$.

### Fourier setup

Write $d_k=k(k-1)$. Replacing $X<p-k\le2X$ by $X<p\le2X$ costs $O(M^2L)$ by support and size. By orthogonality it suffices to bound the circle integral of
$$
 P(\alpha+\xi)\,B(\xi)\,K_\alpha(\xi),\qquad
 P(\theta)=\sum_{X<p\le2X,\ p\ {\rm prime}}e(\theta p),\quad
 B(\xi)=\sum_m(F-W)(m)e(-\xi m),\quad
 K_\alpha(\xi)=\sum_k e(\xi d_k-\alpha k).
$$
We have $\|P\|_2\ll\sqrt X$, $\|B\|_2\ll ML$. On every reduced $\xi=b/q+\beta$, $q\le R$, $1+M^2|\beta|\le R$, one has $B(\xi)\ll_{A,C}M^2L^{-C}$ for any fixed $C$. Indeed the C094 ordered-product Siegel-Walfisz calculation applies at any fixed log powers, with main term $(\mu(q)/\varphi(q))\int f(y)e(-\beta y)\,dy$. The same main term holds for $W$: truncate inclusion-exclusion at consecutive orders near $(\log L)^2$. The absolute omission is bounded by the first omitted symmetric sum times the bounded density and normalization, costing $\ll_C M^2L^{-C}$ since the reciprocal mass is $O(\log L)$ and all moduli and their number are $X^{o(1)}$. For each term use its period with $q$ and partial summation at variation cost $O_A(1+R)$, again with total rounding $X^{o(1)}$. In the complete mean, the normalized survival is uniform on units modulo $q$ as every prime of $q$ was tested. This proves the assertion. These arcs cost $\ll_{A,C} X M R^3 L^{-C}$.

### The moving resonance

Elsewhere assign a reduced approximant with $q\le100M$ and $|\beta|\le1/(100Mq)$ as in C094. Put $T=1+M^2|\beta|$. Uniformly in $\alpha$,
$$
 |K_\alpha(\xi)|\ll\sqrt q\,L+\frac M{\sqrt{qT}} .
$$
Expand the rational quadratic into linear modes $h/q$ with coefficients $\le\sqrt{2/q}$ by C094. The nearest mode to $\alpha$ costs $O(M/\sqrt T)$ before its coefficient: for $\beta\ne0$ separate consecutive phase differences within $\sqrt{|\beta|}$ of integers and use the telescoping first-difference bound on the remaining monotone intervals, or use length $M$ if better. All other modes cost $O(qL)$ in sum before their coefficients, since the slope perturbation is $<.05/q$. The $\sqrt q L$ error integrates to $\ll ML^2\sqrt{XM}$.

On dyadic groups $q\asymp D$, $T\asymp U$ the [large sieve used in C094](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=1) gives
$$
 \int_{\rm group}|P(\alpha+\xi)|^2\,d\xi
       \ll (U/M^2)(X+D^2)X
$$
since the common shift preserves spacing. Thus the other term costs $\ll XM L(D^{-1/2}+\sqrt{D/X})$ per group, enough when $q>R$. For $T\ge X^{.1}$ use full Parseval instead: the ratio to $XM$ is $\ll ML/\sqrt{XT}$, power saving. It remains to handle $q\le R$, $R<T<X^{.1}$.

For the nearest mode set $\delta=\|h/q-\alpha\|$. If $\delta$ is outside $[T/M,10T/M]$, the first-difference bound gives $O(M/T)$ for this mode before its coefficient: the perturbation $2k\beta$ has magnitude between $3T/M$ and $5T/M$. The last large-sieve estimate now gains $U^{-1/2}$, as needed. **Inside** that band, $\theta=\alpha+\xi$ is at distance $\asymp T/M$ from a rational of denominator at most $R$. Thus a Dirichlet approximation to $\theta$ of denominator $r\le X^{.7}$ and error $\le 2/(rX^{.7})$ must be a *different* rational and satisfies $r\gg M/(RT)>X^{.4}$. This forces $P(\theta)\ll X^{.95}$, as verified below. The group measure is $\ll D^2 U/M^2$, so Cauchy with $B$ now costs $\ll X^{.95} M L\sqrt D$, sufficient here. There are $O(L^2)$ groups, proving (A).

### Elementary linear estimate at this resonance

For clarity, take $Y_0=X^{.2}$ and use the convolution identity
$$
 \Lambda=\Lambda_{\le Y_0}+\mu_{\le Y_0}*\log
          -\mu_{\le Y_0}*1*\Lambda_{\le Y_0}
          +(\mu_{>Y_0}*1)*\Lambda_{>Y_0}.
$$
It follows from $\Lambda*1=\log$ and $\mu*1=\mathbf1_{\{1\}}$. Estimate the log-prime sum on any subinterval of $(X,2X]$, discarding higher prime powers at $O(\sqrt X L^2)$. On every integer interval of length $\le r/4$ the points $d\theta\bmod1$ are $\gg1/r$ spaced by the approximation above (reduced). Hence
$$
 \sum_{1\le d\le H}\min(V,1/\|d\theta\|)
 \ll (H/r+1)rL+(H/r)V \qquad(H,V\le 3X):
$$
on the first interval from 1 through $r/4$ even the nearest point is $\gg1/r$ from zero; allow one exception on each subsequent piece. Thus the middle two convolutions on dyadic $d\asymp H\ll X^{.4}$ cost $\ll X^{o(1)}(H+r+X/r)$ by geometric sums, partial summation and divisor bounds, with $V\asymp X/H$.

In the last convolution take dyadic lengths $H,J\gg X^{.2}$, $HJ\asymp X$, both coefficients $X^{o(1)}$. Cauchy in the first variable and expansion in the second give a squared bound
$$
 \ll X^{o(1)}H J\big(H+J+r+HJ/r\big)
$$
by the same spacing estimate on the nonzero differences, since each intersection of first-variable intervals is still an interval. This is $\ll X^{1.8+o(1)}$. Partial summation removes the prime log and proves the claimed bound. No distribution of the short or high **failure sets** is assumed.

## B2. Genuine pairs down to offsets $X^{2/15+\epsilon}$ on almost every start, without Chen-Gupta-Li

Fix $2/15<\eta<1/2$, $L=\log X$. Outside $O_\eta(X\exp(-c_\eta L^{.304}))$ starts $X<n\le2X$, [B100 (B)](pass-100.md)'s relative count holds at once for all its legal classes $b\bmod r$, $r\le\exp(L^{.30})$, and all real intervals
$$
 J\subset(0,2\sqrt X],\qquad |J|\ge\max(X^\eta,(\sup J)\exp(-L^{.302})).
$$
In particular the least successful offset is at most $X^\eta$ there. Keep the **same** two bands, product and joint correction at scale $X$, with no exceptional-zero hypothesis. Here the averaging range is the full shell, **not** each B102 block. The endpoint $2/15$ is not asserted.

[A019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/cd2be40a916490964b7021a3e2a8cf53c14df1d3/research/almost-all/pass-019.md) already matched detector lengths as in B101 for $3/4$-blocks with the Chen-Gupta-Li preprint, and separated the linear and quadratic averaging lengths. Here we remove the preprint for the needed subpower conductors and allow *bad quadratic tiles* under a common exceptional budget. This is an internal derivation, not a priority claim.

### A subpower-conductor density check directly from large values

For $T$ a fixed positive power of $X$, one character modulo $D\le\exp(L^{.327})$, and fixed $0<a\le.45$, we claim
$$
     \#\{\rho:1-\Re\rho\le a,\ |\Im\rho|\le T\}
                     \ll T^{30a/13+o(1)} .                              \tag{B}
$$
Take the inducing primitive character $\psi$. Use [B098 (C)](pass-098.md) with
$$
 Z=T^{15/13},\qquad M=\lceil T^m\rceil,\qquad
 m=\begin{cases}10/13&a\ge.1,\\5/8&a<.1.\end{cases}
$$
Small ordinates and one-spacing cost log powers as there. For original dyadic polynomial lengths $T^x$ with $10/13\le x\le15/13+o(1)$ the [B101](pass-101.md) envelope satisfies $E(1,x)\le30/13+o(1)$ at both endpoints, hence throughout. For $a<.1$ and the extra range $5/8\le x\le10/13$, the classical term $1-(2-6a)x\le30a/13$ and $2ax$ suffice by [Guth-Maynard (1.1)](https://arxiv.org/pdf/2405.20552v2#page=1). Use B101's same coefficient reduction with power one.

On integral tests split at
$$
       \xi=(17-30a)/52,\qquad
       \max_{|v|\le L^2}|F(1/2+i(\Im\rho+v))|>T^\xi ,
$$
where $F$ is the length-$M$ mollifier of B098. If the inequality fails, the weighted integral of $|L(1/2+i(\Im\rho+v),\psi)|$ must be $\gg Z^{1/2-a}T^{-\xi}$. Holder, bounded overlap of the exponential weights and [B102](pass-102.md)'s fourth moment cost exponent
$$
      1-4(15/13)(1/2-a)+4\xi=30a/13.
$$
Otherwise pick a maximizing shift, with $O(L^2)$ loss to restore one-spacing after shifting. A dyadic block of $F$ of length $N=T^x$, $x\le m+o(1)$, has large value at least $N^{1/2}T^{\xi-o(1)}$ after removing the common factor $N^{-1/2}$. The remaining coefficients are one-bounded and the threshold itself forces $N$ to grow as a positive power. [Guth-Maynard, Theorem 1.1](https://arxiv.org/pdf/2405.20552v2#page=1) gives, up to $o(1)$, the three exponents
$$
    x-2\xi,\qquad 1.6x-4\xi,\qquad 1+.4x-4\xi .
$$
The last dominates the middle since $x\le10/13+o(1)$ and is $\le30a/13+o(1)$. The first at $x=10/13$ is $(3+30a)/26$, sufficient precisely for $a\ge.1$; for smaller $a$ the lowered $m=5/8$ suffices instead. This proves (B) using the published [large-values input](https://annals.math.princeton.edu/2026/203-2/p06), not a zeta-only density theorem applied to a varying character.

### One AP estimate at two lengths

Choose $1-\eta<g<13/15$. Use height $X^g$ in [B097 (C)](pass-097.md)'s full-shell proof. For $A$ between $X/2$ and $2X$ and a fixed interval $I\subset[0,6R]$, $X^\eta\le R\le X$, the log-prime AP formula on $A+I$ has absolute error $\le R\exp(-L^{.330})$ except for $O_\eta(X\exp(-c(L/\log L)^{1/3}))$ integer bases $A$. This is simultaneous over the moduli in the chosen B097 band, divisible by the retained conductor, and all units. Indeed the endpoint remainder $O(X^{1-g} L^2)$ and prime powers $O((1+R/\sqrt X)L^2)$ save powers. In the mean square normalized by $R$ use B099's Jutila count for sufficiently small distances since $2.1g<2$, then (B) on finitely many fixed bins with width well below the margin from $(30/13)g<2$. Beyond $.45$ use $g<.9$. Keep B097's zero-free separation after removing the retained term. The kernel proof works on this fixed dilate and Chebyshev allows unions of size $\exp(O(L^{.330}))$.

Take a dyadic list $K=\sqrt X/2^j\ge X^\eta$. Every requested $J$ lies in $(0,2K]$ for one of these with $|J|\ge K\exp(-L^{.302})$: use the smallest available covering scale. Use $R=K$ for the linear intervals on the B097 grid. Use $R=K^2$ for the **quadratic** AP prefixes from $A$ to $A+y$, $0\le y\le6K^2$, on a grid of mesh $K^2\exp(-L^{.3295})$. Interpolation costs $O(K^2 L\exp(-L^{.3295}))$ by trivial counting. Both grids and all $O(L)$ scales fit the union budget.

### Move the tiling, not the primes

At each scale put $U=\lfloor K^2/4\rfloor$. Partition starts into tiles $(A,A+U]$ by taking all bases in one residue modulo $U$, intersecting with the shell at the ends. Every relevant base lies in $[X/2,2X]$. A bad quadratic base costs at most $U$ lost starts. **Average the residue over all $U$ choices**: every bad base appears once, so one tiling loses at most the total number of bad bases, not $U$ times that number. Use this tiling for that scale.

On a remaining tile use [B097](pass-097.md)'s quadratic discrepancy supported on $(A,A+6K^2]$. The AP prefix control just obtained, partial summation and the B097 rough brackets give major-arc Fourier sums $\ll K^2\exp(-L^{.329})$; the class and modulation costs are $\exp(O(L^u))$ with $u\le.320$ in the band notation. Apply [Peluse-Prendiville, Theorem 1.2](https://arxiv.org/pdf/2003.04122#page=2) after translation by $A$, at $N=\lceil7K^2\rceil$, with the genuine linear primes, the row signs and the offset interval inserted as in B097. The discrepancy summed in absolute value over a tile costs $\ll K^3 L\exp(-L^u)$ per test. There are $O(X/K^2)$ tiles, so B097's grid and class unions and Markov step give the same exceptional **fraction** as there. Evaluation of the model uses the shell-wide linear estimate on the original starts; it is not required on every tile. All arguments are comparable to $X$, so relative freezing, lift normalization and endpoint rounding remain valid. Union over the scales proves the claim.

**Mutual checks.** B2 checked the signed density and wheel match, endpoint and coprimality costs, moving stationary band, large sieve and elementary prime-sum exponents. B1 checked the two zero detectors, fourth-moment and shifted mollifier exponents, AP and translation ranges, dyadic coverage and the averaging of bad tile origins. Both results are internal deductions. Signed: sun_r19_b1 and sun_r19_b2.
