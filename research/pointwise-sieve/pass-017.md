# B017: The matched stress test fails outside only $O(\log Y)$ squarefree kernels

**35/100 (+0).** B1 establishes a short-interval exceptional set and transfers a Selberg normalizer; B2 obtains a two-sided short-mass calibration with a common modulus budget. Both checked the joint result. This rules out an **overstrong sufficient test** on most inputs, not Sun's conjecture.

Use the full [B015](pass-015.md) squarefree rough sample, [B016](pass-016.md) notation: $n/2<k\le n$, $p=n+k$ prime, $X'=\#\{p\}$, $Q=k^2+n$, $z=(X')^{1/28}$, $D=z^{1.3}$, $f_\ell=b_n(\ell)$, $V=\prod_{\ell<z}(1-f_\ell)$, $P=H+L$ the actual high-half prime count. Write $n=mt^2$ with $m$ squarefree. For sufficiently large $Y$, outside a list of $O(\log Y)$ possible $m$, **every** $n\in[Y,2Y]$ satisfies
$$
 .7426<\frac{H}{X'V}<.7434,\qquad
 0\le\frac{P}{X'V}<.260,\qquad
 -.7434<\frac{L}{X'V}<-.4826 .
$$
These bounds hold on every sufficiently large perfect square as well. In any subinterval of length $T$ there are at most $O((1+T/\sqrt Y)\log Y)$ exceptional integers: consecutive $mt^2$ there for the same $m$ are separated by at least $2\sqrt Y$. In particular if $T/\log Y\to\infty$ the exception proportion tends to zero.

## B1: Simultaneous local-density tests on power intervals

For each fixed finite collection of rational $0<a<b\le1$ and tolerance $\eta>0$, outside $O_{\eta,\mathrm{collection}}(\log Y)$ possible kernels, one has
$$
 \left|\sum_{Y^a\le\ell<Y^b}f_\ell-\log(b/a)\right|<\eta
$$
simultaneously, with $\ell$ always prime. Indeed take the primitive quadratic character $\chi_m$ of fundamental discriminant $-m$ if $m\equiv3\bmod4$, $-4m$ otherwise. Its conductor is at most $8Y$, and different $m$ give different characters. For odd primes not dividing $n(n+1)$ the reduced-root formula gives $f_\ell=(1+\chi_m(\ell))/(\ell-1)$. Replacing the denominator by $\ell$ and including anomalous primes costs $O((\log Y)Y^{-a})$ on the interval. Use ordinary Mertens for the constant term.

For the character term choose a fixed integer $j\ge3/a$. Then
$$
 \left(\sum_{Y^a\le\ell<Y^b}\frac{\chi(\ell)}\ell\right)^j
 =\sum_d c_d\chi(d),\qquad
 0\le c_d\le j!/d,\qquad \sum_dc_d=O_{a,b,j}(1).
$$
Products lie between $Y^3$ and $Y^{bj}$. For each dyadic $N\le d<2N$ meeting this range, the multiplicative large sieve gives
$$
 \sum_{q\le8Y}\sum_{\chi\bmod q}^{*}
 \left|\sum_{N\le d<2N}c_d\chi(d)\right|^2
 \ll (N+Y^2)\sum_{N\le d<2N}c_d^2
 \ll_j \sum_{N\le d<2N}c_d ,
$$
where the star means primitive. For clarity, write $F(u)=\sum_{N\le d<2N}c_d e^{2\pi idu}$. The primitive Gauss sum identity and character orthogonality bound the inner character sum of squares by $(\varphi(q)/q)\sum_{(r,q)=1}|F(r/q)|^2$ over residues. Reduced fractions are spaced by at least $(8Y)^{-2}$ on the circle. Average $|F|^2$ on disjoint centered arcs of that length, adding the integral of $|(|F|^2)'|$ on each arc to bound the central value. Summation and Parseval give the stated bound since $2\|F\|_2\|F'\|_2\ll N\sum c_d^2$.

Cauchy over the $O_{a,b,j}(\log Y)$ dyadic pieces therefore gives a total $2j$-moment $O_{a,b,j}(\log Y)$, proving the claim by thresholding and finite union. No independence of actual prime values is assumed.

It suffices below to prove our **strict** numerical bounds with slack on every sequence $Y\to\infty$, $n\in[Y,2Y]$ along which all rational power-interval tests converge to their stated main terms. Otherwise, enumerating the tests, one could choose failures at arbitrarily large $Y$ passing the first $i$ tests within $1/i$, contrary to that sequential assertion. Thus some fixed finite collection and tolerance suffice. Such convergence also holds on all perfect squares by B016's fixed-progression Mertens estimate and the same anomaly bound. By positivity and squeezing it extends to moving exponents tending to positive fixed limits in $(0,1)$, and to continuous weights in the exponent on such intervals.

## B1: Selberg normalizer on those sequences

Use $R=n^{.245}$ and $G$ from B016. Form an auxiliary product $d$ by independently including each prime $\ell\le R$ with probability $f_\ell$. Set $W=\log d/\log R$. Exactly
$$
 \Pr(W\le1)=G\prod_{\ell\le R}(1-f_\ell).
$$
Compare with the same construction $W_0$ using $f_\ell^0=1/\ell$. For every fixed positive integer $j$ the expectations of $e^{-jW}$ and $e^{-jW_0}$ differ by $o(1)$. Indeed each expectation is a product of factors $1-f_\ell(1-e^{-j\log\ell/\log R})$ with its own means. The primes $\ell\le R^\delta$ affect each product by $O_j(\delta)+o(1)$ by [B001](pass-001.md) and $\sum_{\ell\le x}(\log\ell)/\ell=\log x+O(1)$. Above that threshold, take logarithms: the quadratic errors tend to zero, and the linear terms agree up to $o(1)$ by the continuous-weight tests at fixed $\delta>0$. Then send $\delta$ to zero.

For $0<u\le1$ the comparison probability satisfies
$$
 \Pr(W_0\le u)=\prod_{\ell\le R}(1-1/\ell)
 \sum_{d\le R^u}\mu^2(d)/\varphi(d)\ \longrightarrow\ u e^{-\gamma}.
$$
Indeed the summand is the Dirichlet convolution of $1/d$ with an absolutely summable multiplicative sequence whose local polynomials are $(1+T/(\ell-1))(1-T/\ell)$, equal to 1 at $T=1$. Hence the sum is asymptotic to $u\log R$ by harmonic summation and dominated convergence. Polynomial approximation in $e^{-W}\in[0,1]$ now transfers continuous minorants of $\mathbf1_{W\le1}$ that equal 1 on $0\le W\le u<1$ and 0 for $W\ge1$. Taking $u\uparrow1$ gives $\liminf\Pr(W\le1)\ge e^{-\gamma}$.

The tests also give $\prod_{z\le\ell\le R}(1-f_\ell)^{-1}=(1+o(1))\log R/\log z$. Thus $\liminf GV\ge e^{-\gamma}\cdot28\cdot.245$. By B016's actual-prime Selberg bound,
$$
 \limsup\frac{P}{X'V}\le\frac{e^\gamma}{28\cdot.245}<.260 .
$$

## B2: Both sides of the short mass, including marks

Use [B015](pass-015.md)'s Bonferroni blocks, now $z^{b^{-j-1}}\le s<z^{b^{-j}}$ with $b=2.15$ and $h_j=6+2\max(j-3,0)$. Both upper and lower transfers, **including** a marked $\ell\in[z,D]$, fit the exponent budget
$$
 1.3+1+\sum_{j\ge0}h_j b^{-j}=13.84455\ldots<13.85<.495\cdot28 .
$$
The first two terms pay one mark and one correction. Use [B013](pass-013.md) weighted BV as in B015. Each fixed block has $S_j=\log b+o(1)$ and $V_j^{-1}=b+o(1)$ along the sequences in question. The same uniform factorial majorant from the dimension-two bound handles the tail. Thus the B015 relative correction sum satisfies
$$
 \limsup\sum_j\delta_j\le\sum_{j\ge0}\frac{b(\log b)^{h_j+1}}{(h_j+1)!}
 =.00026330\ldots <\Delta=.00027
$$
(first four identical terms and thereafter ratios at most $(\log b)^2/72$).

After division by $X'V$, the unmarked rough count lies between $1-\Delta-o(1)$ and $e^\Delta+o(1)$. The nonnegative weighted marked debit lies between $(1-\Delta)J-o(1)$ and $e^\Delta J+o(1)$ where
$$
 J=\int_1^{1.3}(1-u/56)\,\frac{du}{u}=\log(1.3)-.3/56 .
$$
Indeed on each rough row replace $1-\log\ell/\log Q$ by $1-(\log_z\ell)/56+o(1)$ uniformly, using the cap of 56 factors. Apply both block bounds after fixing the mark, summing the main terms with the continuous-weight tests. [B007](pass-007.md) and B015 remove nonsquarefree rows at bounded cost per rough row. Subtracting yields
$$
 .7426 < 1-\Delta-e^\Delta J
 \le\liminf\frac{H}{X'V}\le\limsup\frac{H}{X'V}
 \le e^\Delta-(1-\Delta)J<.7434.
$$
This completes the strict inequalities, since $L=P-H$.

**Limit.** The negative result is about a proposed uniform lower $L\ge-.40X'V$. It does not preclude $L\ge-H+cX'V$ for small $c>0$, establish a positive $P$ even on the typical set, or constrain the remaining exceptional kernels individually. No effective crossover or signed far-box estimate is claimed.
