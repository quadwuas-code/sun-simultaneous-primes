# B036: An admissible high-excess profile and an adaptive pooled triple price

**35/100 (+0).** B1 tests the all-input kernel constraints; B2 matches the prime-offset lower and switched integer triple debit with the same pooled local factors. Both checked the calculations. No pointwise upgrade or prime-pair result.

## B1: A genuine obstruction to the profile-only excess test

[B035](pass-035.md) left at most $O(X^{.185}\log X)$ potential five-factor exceptions in a dyadic shell. Can [B023](pass-023.md)'s *exact limiting convolution* by itself rule out [B032](pass-032.md)'s excess alternative there? No. The following is an abstract admissible profile, **not** a construction of actual discriminants.

Take $B=1/4$, $c=B e^{-1/2}$ and probability density $K(t)=2\mathbf1_{[c,B]}(t)/t$. On the positive half-line solve $R(t)=tK(t)+(K*R)(t)$ by successive intervals of length $c$. Then $0\le R\le2$: below $2c$ the convolution vanishes, and past that point $tK(t)=0$ since $2c>B$, leaving an average. Set $h=2-R$ and let $\mu$ have density proportional to
$$f(t)=t-\int(t-u)_+ K(u)\,du=\int\min(t,u)K(u)\,du,$$
normalizing $\mu[0,1]=1$. This density is constant positive beyond $B$. Its unnormalized Laplace transform is $U(s)=(1-\widehat K(s))/s^2$, and for real $s>0$,
$$-U'(s)/U(s)=2/s+\widehat K'(s)/(1-\widehat K(s))=\widehat h(s).$$
By uniqueness this gives precisely $t\mu=\mu*(h\,dt)$, hence also the derived triangle, shifted and parabolic restrictions.

Yet $h=2$ on $(0,c)$, $0$ on $(c,B)$ and $2$ on $(B,2c)$. Taking the first 390 cells of B032 from $a=1.3/28$ up to $v=a+390(.57-a)/2000<c$ gives harmonic excess $\int_a^v(h-1)dt/t=\log(v/a)>1.15$, well above $.20$. At $2c<t<B+c$, $R(t)=4\log((t-c)/c)$ by a single convolution, so $h$ is strictly positive around $1/3$. Six exponents $1/3\pm .001,1/3\pm .002,1/3\pm .003$ sum to 2, lie in this support, and meet **all four** [B033](pass-033.md) subset inequalities at once. This checks support compatibility only, not actual row incidences, aggregate sieve marginals or the general impossibility of a different five-factor test.

## B2: A matched pooled switch with adaptive level

Use [C035](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/2972d491a002b20cb9f6d011dc2e7f59e6d06dc5/research/factor-geometry/pass-035.md)'s high-half notation, $Y<n\le2Y$, $n/2<k\le n$, $p=n+k$, $Q=k^2+n$. Put $c=.19,\ y=.697$. Let $P$ count pairs $(n,k)$ with $p$ prime, $Q$ squarefree, $P^-(Q)\ge n^c$ and $\Omega(Q)\le2$.

For the switched sample take **all integer** $(n,k)$ in these ranges with $Q=q_1q_2q_3$, primes $Y^c\le q_1<q_2<q_3$, $q_2>Y^y$. Put them in bins $i=1,2$ according as $q_2\le Y^{.84}$ or not. Write $T_i(d)$ for the number in bin $i$ with $d\mid p$, $T_{i,p}$ for the number in that bin with $p$ prime. Fixed $Y$ cuts enlarge the triples selected by the $n$ cuts. Define
$$
 g_\ell=\frac{\ell-2}{\ell(\ell-1)},\quad
 \bar V(z)=\prod_{\ell<z}(1-g_\ell),\quad
 Z_c=\frac{3Y^2}{4\log Y}\bar V(Y^c)
$$
over primes, and extend $g$ multiplicatively to squarefree indices.

**Pooled matching.** Over all $n$ modulo $\ell$ the mean reduced-root fraction $f_\ell$ equals $g_\ell$: $Q=p+k(k-1)\equiv0$ gives one unit $p$ for each $k\ne0,1$. Conversely, among uniform $k$ and unit $Q$, the fraction with $\ell\mid Q-k(k-1)$ is exactly the same. The latter is a local model, not a distribution theorem.

We have $\sum_n X'V(n^c)\sim Z_c$ with $X',V$ as in C035. Indeed replace $n^c$ by $Y^c$ with relative error $o(1)$ by Mertens. On fixed proportional intervals the normalized product through $L=.1\log Y$ has period at most $Y^{.2}$, mean 1 per period and supremum $O(\log Y)$. The logarithm of the remaining normalized product is $\sum_{L<\ell<Y^c}(g_\ell-f_\ell)+O(1/L)$. Its sum part has fourth moment $O(L^{-2}+Y^{4c-1}(\log\log Y)^4)$ by CRT: a singleton index gives zero on complete periods, the paired terms use $\sum_{\ell>L}\ell^{-2}\ll L^{-1}$, and the incomplete periods cost their lengths times the suprema. Hence the proportion exceeding $L^{-.1}$ in magnitude is $O(L^{-1.6})$. Both normalized products (short and full) are $O(\log Y)$ even there. Now use $X'\sim n/(2\log n)$ and partial summation or partition. Removing C035's $O(Y^{.9975})$ exceptional inputs from this sum costs $o(Z_c)$ too.

**Credit and debit.** C035's positive-part weight with $N$ counting factors through $n^y$ gives
$$
 P+\tfrac12\sum_i T_{i,p}>.1882 Z_c .
$$
Indeed $3y>2$ forces $N\ge2$ on four-factor or longer rows, and $N\ge1$ on triples. On ordinary inputs the [B032](pass-032.md) lower $1-H_{\lfloor1000(.998)/c\rfloor}$ minus the sum of $(r-l)(1+U_{\lfloor1000(.998-r)/c\rfloor})/(2l)$ over 10,000 equal cells $[l,r]$ of $[c,y]$ is $.18827418754\ldots$. Apply squarefree deletion as in C035 and sum, keeping slack.

Define $I(b)=\int_c^{2-2b}\log((2-u-b)/b)\,du/(u(2-u))$, $M_1=I(y)-I(.84)$, $M_2=I(.84)$. C035's genuine integer mean gives $T_i(1)\sim M_i\,3Y^2/(4\log Y)$ by subtraction. The same 10,000-cell upper sums (and reversed endpoint choices for the subtracted lower) give $M_1<.17942,\ M_2<.02354$.

For $D_1=.38,D_2=.36$ use [B004](pass-004.md)'s Selberg square with radius and cutoff $Y^{D_i/2}$ on positive $g_\ell$, grouped coefficients $\xi_{i,d}$ and normalizer $G_i$. The pooled **sufficient test** is
$$
 \sum_{i=1}^2\sum_{d\le Y^{D_i}}\xi_{i,d}
 \big(T_i(d)-g(d)T_i(1)\big)\le .006 Z_c.
$$
Unlike a pointwise switch, the coefficients do not depend on $n$. Here $G_i\bar V(Y^{D_i/2})\ge.56145-o(1)$ by [B019](pass-019.md)'s canonical argument since $g_\ell=1/\ell+O(1/\ell^2)$, and $\bar V(Y^{D_i/2})/\bar V(Y^c)\to 2c/D_i$. The test thus implies
$$
 \frac{\sum_i T_{i,p}}{2Z_c}
 \le .003+\frac{c}{.56145}\sum_i\frac{M_i}{D_i}+o(1)<.18492,
 \qquad P>.0032 Z_c .
$$
This is conditional on the signed estimate. For comparison the same upper-price calculation with the displayed rounded $M_i$ bounds and a common level $1/3$ costs $.20605\ldots$ before errors, or $.76315\ldots$ at $.09$, both above the credit. These are deficits of a calculation, not impossibility results. Even a successful pooled estimate supplies neither a pointwise conclusion nor simultaneous primality.
