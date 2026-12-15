# A028: Two shape bounds from a sharp rough-sample calculation

**Joint proposed deduction.** Use the smooth fixed-kernel sample from [A024](pass-024.md): fixed positive squarefree $m$, $X<mr^2\le2X$, $1\le k\le H=\lfloor X^{.49}\rfloor$, $P=mr^2+k$, $Q=mr^2+k^2$. Keep the mass $W_X\Theta(Q)$, total $T$, local density $b$, $V(C)=\prod_{p<C}(1-b(p))$, and $Z=X^{.08}$. Below, $J_v$ is [A027](pass-027.md)'s prime marker with charge $(1-\log_X p/v)_+$ for each prime factor $p\ge Z$.

We obtain two **separate** positive-mass subfamilies of [A025](pass-025.md)'s restricted sample $J_{.319}<1.70$, with squarefree $P$ and $P^-(P)\ge Z$. In each, $Q$ is prime and $\Omega(P)\le4$.

* In the first, **any two prime factors of $P$ have product $>X^\sigma$** for any preassigned $\sigma<97/300$. At $\sigma=.32325$ the mass exceeds $.0003\,TV(Z)$ and the largest prime in the four-factor case is $<X^{.435}$.
* In the second, **if there are four prime factors, the largest is $<X^{.408}$**. Any two factors have product $>X^{.301}$. Its mass exceeds $.002\,TV(Z)$.

In either case A025's row argument gives $\gg H/(\log X)^2$ such offsets on a positive fraction of these rows, with constants allowed to depend on $m$, fixed shape parameters and the chosen test weight. These are not intersected conclusions. The four-factor case remains.

## A2. Linear sieve on the original and marked sequences

Fix $.32<\theta<97/300$, $z=\theta/4$, $Z'=X^z$. Let $\mathcal U'$ be the squarefree rough sample $P^-(P)\ge Z'$ with the same weight. Divide by $TV(Z')$ throughout this section. Then
\[
 \liminf\operatorname{mass}(\mathcal U')\ \ge f(4)=\frac{e^\gamma}2\log3,
 \qquad
 \limsup \sum_{\mathcal U'}\frac{W_X\Theta(Q)}{TV(Z')}
       \sum_{q\mid P} C(\log_X q)
 \ \le \int_z^\theta C(u)\,d\mu(u),                 \tag{1}
\]
where $q$ runs over primes, $C$ is nonnegative bounded and piecewise continuous supported on $[z,v]$ for fixed $v<\theta$, and
\[
 d\mu(u)=\frac{2e^\gamma z\,du}{u(\theta-u)}.
\]

Use [Matomäki and Zuniga–Alterman, Definition 2.4, equations (2.4)–(2.5), Lemma 2.5](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/weighted-sieves-with-switching/986429394BA969687D48224E177E2F1C) on the nonnegative sequence indexed by $P\le x=3X$, summing the weights at each index. Its size parameter is $T$, density $g(p)=p b(p)$ so $g(p)/p=b(p)<1$, and (2.3) there follows from Mertens and $b(p)=1/p+O_m(p^{-2})$. By [A026](pass-026.md) the level $x^\theta$ is available (choose any slightly larger fixed exponent below $97/300$ to absorb fixed constants). The lower function is continuous at $s=4$ and $\log(x^\theta)/\log Z'\to4$. As in A025 the nonsquarefree rough points cost $o(TV(Z'))$ by disjointness and spacing. This proves the first assertion.

To justify the second, for each $q$ take the sequence indexed by $P/q\le x$ over $q\mid P$, omitting $q^2\mid P$. Its target size is $b(q)T$, with density unchanged except set $g(q)=0$ for this sieve. This only improves the dimension inequality, and does not change the product below $Z'$. Let $R_q$ sum absolute distribution errors over squarefree $d\le x^\theta/q$. For $q\mid d$ the terms vanish. Otherwise A026 applies at modulus $dq$; repeated allocation of $q$ costs at most a divisor weight. Removing points with $q^2\mid P$ in these errors costs at most
\[
 O_\epsilon(X^\epsilon (\log X)X\sum_{q\ge Z'}q^{-2})=o(T(\log X)^{-A})
\]
for every fixed $A$ and sufficiently small $\epsilon$, since each $P$ specifies at most one point and the number of divisors costs $O_\epsilon(X^\epsilon)$. Thus $\sum_q R_q\ll_A T(\log X)^{-A}$ for arbitrary fixed $A$. Discard markers with $R_q>b(q)T/(\log x)^{100}$ from the sieve application: their combined total mass is at most $\sum_{\rm bad}(b(q)T+R_q)=o(TV(Z'))$ by the $d=1$ term. Every remaining marker meets the level hypothesis and $b(q)T\gg T/X^v>1$ for large $X$.

On a fixed exponent interval $u\in[a,b_1]\subset[z,v]$, use level $x^{\theta-b_1}$ for the remaining sequences. The sieve parameter tends to $(\theta-b_1)/z\le3$, where the upper function is $F(s)=2e^\gamma/s$. For such a fixed partition the lemma is uniform over the good sequences, and the residual sum is weighted by $b(q)$, with limit measure $du/u$ by Mertens. Refine the partition after taking the limsup. This proves (1), without assuming a pointwise distribution law for every marker.

## A1. Exact pair reflection and its limit

For $\max(.32,\sigma)<\theta<97/300$, take $y=3z-\delta$ with $0<\delta<\min(.0001,\theta-\sigma)$. Charge $C(u)=1/2$ on $[z,y]$ and zero otherwise. The measure in (1) is invariant under $u\mapsto\theta-u$, and
\[
 \tfrac12\mu([z,3z])=f(4),\qquad
 f(4)-\tfrac12\mu([z,y])
 =\frac{e^\gamma}{4}\log\frac{3(\theta-y)}y>0 .
\]
The positive part of one minus the charge is at most $1$, and vanishes if at least two primes lie below or at $X^y$. On its support any two prime factors have product $>X^{z+y}>X^\sigma$. Five factors would force an exponent at least $z+4y>1$, impossible for $P\le3X$ at large $X$. With four, the largest has exponent $\le1-z-2y+o(1)$. Further,
\[
 J_{.319}\le (1-z/.319)+3(1-y/.319)<1.50 .
\]
For $\theta=.3233$, $z=.080825$, $\delta=.00005$ we have $z+y=.32325$; the strict product inequality still holds since the second prime is strictly above $X^y$. The displayed mass times $V(Z')/V(Z)\to.08/z$ gives the stated $.0003$ margin.

This cutoff is sharp **for the following certificate only**: suppose a nonnegative additive cost must satisfy $C(u)+C(v)\ge1$ for every pair of exponents $u,v\ge z$, $u+v\le\theta$. In particular this holds at $v=\theta-u$ on $[z,3z]$. By reflection the full cost integral is at least $\mu([z,3z])/2=f(4)$; (1) cannot yield strict positivity from that test at the endpoint. This does not obstruct a different sieve.

## A2. Optimal three-smallest-factor sum for a linear charge

Instead charge $C(u)=(1-u/v)_+$ on $u\ge z$, for $z<v<\theta$. Its integrated cost divided by $f(4)$ is
\[
 j(v)=\frac{\log(v/z)+(1-\theta/v)\log((\theta-z)/(\theta-v))}{\log3}.
\]
For any fixed $\lambda>j(v)$ a mass of liminf at least $f(4)(1-j(v)/\lambda)$ survives $J_v<\lambda$ by (1). Any $i$ prime factors there have exponent sum $>(i-\lambda)v$, since the truncated charge is at least the untruncated linear charge. In particular the limiting certified lower bound for the sum of three exponents is $v(3-j(v))$. Its derivative is
\[
 3-\frac{\log(3v/(\theta-v))}{\log3},
\]
so it is maximized at $v=.9\theta$ with limiting value $\theta\log(7.5)/\log 3$.

Choose $\theta=.3233$, $v=.29097$, $\lambda=.965$. Direct substitution gives $j(v)<.9623$, and the lower mass converted by $.08/z$ is $>.002\,TV(Z)$ in the original units. For large $X$, $(5-\lambda)v>1$ excludes five factors, $(2-\lambda)v>.301$, and $1-(3-\lambda)v<.408$. To compare masks, each marker at $.319$ is at most its charge at $v$ plus $1-v/.319$, so $J_{.319}<.965+4(1-v/.319)<1.70$. These elementary logarithmic comparisons can also be checked with the series in A025 after splitting arguments into factors in $[1,4]$.

**Cross-checks.** A1 checked the marked-sequence reduction, reflected integral and linear-charge optimization. A2 checked the pair reflection, cutoff qualification and four-factor inequalities.

**Milestone 50/100 (+0).** Both estimates narrow the remaining linear composites on genuine prime norms, without proving three factors, two primes, or coverage of all rows.
