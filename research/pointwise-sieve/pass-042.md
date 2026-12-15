# B042: A tighter five-factor exception count and a genuine prime-Q switch

**45/100 (+0).** B1 improves coverage on the prime-linear side. B2 proves a new averaged divisibility estimate with the quadratic side prime instead. These are not the same population. Both contributed and cross-checked each argument; neither gives simultaneous primality.

## B1. A compulsory low-end cost in the parabolic test

Write $X<n\le2X$, $n=mr_0^2$ with $m$ squarefree. Use [B041](pass-041.md)'s forward population and notation, but denote the floor by $Y_0=n^a$, $a=.068$. Then outside **$O(X^{.175})$ inputs**,
$$
 |\mathcal U_5(Y_0)|>.002 W_{Y_0}.
$$
This gives many $n/2<k\le n$ with prime $p=n+k$ and squarefree $Q=n+k^2$ having least prime $>Y_0$ and at most five factors. It does not prove this for every input.

Split at $m=n^{.65}$. Above it use [B038](pass-038.md) as in B041: each of the boundedly many exceptional kernels contributes $O(X^{.175})$ integers. Below it take [C033](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5af8e51a3eebc267cde16639b64bca34460424c6/research/factor-geometry/pass-033.md) at $\theta=.5874,\epsilon=.0002$, giving actual-prime level $L=.58735$ outside $O(X^{.175})$ inputs. Use [B023](pass-023.md)'s profile argument as in B041 with $B=.1625$, again disposing of $\lambda=0$ by its prime-pair result.

Take [B035](pass-035.md)'s **unmodified** weight $w$ and parabolic certificate with $b=.545,T=.79$. There is more compulsory mass below the floor than the old endpoint estimate $aL_jK_T(a)$ charged. In fact
$$
 \int_0^a h(t)K_T(t)\,dt\ \ge\
 2\{F(a)-F(a-aL_j/2)\},\qquad
 F(x)=x-\frac{5x^3}{3T^2}+\frac{5x^4}{4T^3}-\frac{x^6}{6T^5}.
$$
Here $L_j$ is the lower endpoint for $\int_0^a h(t)\,dt/a$. Indeed $F'=K_T$ on this interval. Since $0\le h\le2$ and $K_T$ is nonnegative decreasing, the cheapest admissible allocation fills the rightmost $aL_j/2$ at density 2.

For reproducibility keep B035's other choices with these changes:

* Replace $.592$ by $L$ throughout the prime bounds, so $R=1-H_{8637}=.99795561221503$; put $B/2=.08125$ in place of $.07875$.
* Split each normalized mass cell $j=25,\ldots,32$ into seven equal cells. Their endpoints are $5i/650,5(i+1)/650$ for $i=175,\ldots,230$. Use the latter numerator $5(i+1)$ for the conditional recursion and $J=5$ on all these cells; retain the previous choices elsewhere.
* In the constant cost subtract the new compulsory integral bound in place of $aL_jK_T(a)$ before multiplying by $J$. Round the bound down. B035's 10,000 marker cells at scale $10^{14}$ then give maximum upper minus baseline $-.00490270577487$ at $i=212$; an independent floating-point recomputation gives $-.00490270581$.

Thus the normalized weight is eventually $>.0049$, each positive term is below $2.331$ and requires at most five factors. This proves the assertion without needing the nonlinear correction from B041.

## B2. Genuine prime quadratic term, switched divisibility through every fixed level below .4

Here $Y$ denotes the **input scale**. For $Y<n\le2Y,\ n/2<k\le n$, write $p=n+k$, $Q=n+k^2=p+k(k-1)$. Let $\Theta(q)$ be $\log q$ on primes and zero otherwise, and set
$$
 T_d=\sum_{n,k}\Theta(Q)\,\mathbf1_{d\mid p},\qquad
 g(d)=\prod_{s\mid d}\frac{s-2}{s(s-1)}
$$
with the product over primes. Then for all fixed $0<D<.4$ and $A,C>0$,
$$
 \sum_{d\le Y^D}^{\flat}\tau(d)^C
 \left|T_d-g(d)\frac{3Y^2}{4}\right|\ll_{A,C,D}Y^2(\log Y)^{-A}.
 \tag{1}
$$
The flat sum is squarefree. Thus in particular the $d=1$ reference has the claimed constant. The estimate with $g(d)T_1$ follows by increasing the log saving. These rows need **not** have $p$ prime.

### Geometry and the arithmetic mode

Use [C036](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/3ee4633e13e2236261845197bce6a565e5f4452d/research/factor-geometry/pass-036.md)'s $(v,t)=(\sqrt Q/Y,\{\sqrt Q\})$ bracket with no factor thresholds: $k=\lfloor\sqrt Q\rfloor$ since $k\le n<2k$. On a radial interval $v\in J$ and angular interval $t\in I$ of mesh at most $\delta=(\log Y)^{-K}$, use its Selberg majorant and minorant for the intervals $(a+I)/d$ in $\{\sqrt Q/d\}$, where $a(a-1)=Q\bmod d$. Take degree $\lceil d\log^F Y\rceil$. True prime $Q$ always exceeds $d$; even $d$ contribute zero to (1) since $p$ is odd. For odd $d$ the roots are at most $\tau(d)$, so the constant-mode approximation errors are bounded in aggregate as in C036, allowing one extra logarithm for $\Theta$.

In the exact constant $\lvert I\rvert/d$, the distinct choices of $a$ with $a(a-1)$ a unit number $\prod_{s\mid d}(s-2)$, counting **each** $a$ even when the class repeats. Apply [Bombieri–Vinogradov](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) to $\Theta$ at scale $O(Y^2)$ on the interval $Q\in Y^2 J^2$. Higher powers contribute $O(Y\log^2Y)$ per modulus in a maximal discrepancy, so their removal costs $Y^{1+D+o(1)}$. There are at most $d$ classes against the $1/d$ coefficient. Divisor weights are harmless by Cauchy using the trivial discrepancy $O(Y^2\log Y\,\tau(d)/d)$ and fixed divisor moments. Thus the main term on this cell is
$$
 g(d)|I|Y^2\int_J 2v\,dv
$$
to arbitrary aggregate log precision. The limiting domain is $1<2vt\le2$, $1/2\le t<1$; the exact constraints differ only within $O(1/Y)$ of its boundary by $k/Y=v-t/Y$, $n/Y=2vt-t^2/Y$. Under $(v,t)\mapsto(v,2vt)$ the density $2v\,dv\,dt$ becomes area on $1<w\le2,w/2<v\le w$, namely $3/4$. The two brackets have discrepancy $O(\delta)$ in normalized area. Choose $K$ first, then $F$ and the BV log savings sufficiently large to pay all fixed log losses.

### Nonzero modes: the large and small variables

The nonzero frequencies carry coefficients $\ll1/d$ before the root weight
$$
 K_{h,m}(l)=\sum_{a(a-1)\equiv ml\bmod d}\exp(-2\pi iha/d)
$$
and the phase $h\sqrt{ml}/d$ in turns. Replace $\Theta(Q)$ by $\Lambda(Q)\mathbf1_{(Q,d)=1}$ at aggregate cost $Y^{1+D+o(1)}$ again, by the frequency length and divisor bound. On $Q\asymp Y^2$ put $T=Y^{1/2}$ and use the convolution
$$
 \Lambda=\mu_{\le T}*\log-(\mu_{\le T}*\Lambda_{\le T})*1
          +(\mu_{>T}*1)*\Lambda_{>T}.
$$
This follows by $\log=1*\Lambda$ and $\mu*1$ being the convolution identity; the omitted $\Lambda_{\le T}$ vanishes here. Retain coprimality separately on both factors.

In the last term both displayed groups exceed $T$ on the support; dyadically take the shorter as $m\asymp B$, $Y^{1/2}\ll B\ll Y$. In the middle term, whenever the first group $m$ exceeds $T$ it is at most $T^2=Y$. These are precisely [B041](pass-041.md)'s composite Type II estimates, including the sharp radial product endpoints. The fixed log powers of boxes and dyadic intervals are absorbed by its power saving.

In the remaining terms $m\le T$, $l\asymp Y^2/m$ has coefficient $1$ or $\log l$ on units. Split $l$ into unit progressions modulo $d$ so the root weight is constant. The derivative in the progression index has monotone absolute size $\asymp |h|m/Y\ll Y^{D-1/2}\log^F Y=o(1)$, hence the first derivative bound and partial summation cost $\ll Y\log Y/(|h|m)$ per progression before the root weight. There are at most $d$ progressions, paid by $1/d$. Summing the divisor-bounded coefficients, frequencies and moduli costs $Y^{1+D+o(1)}$. This finishes (1).

Unlike [B036](pass-036.md)'s primality-free switch on integer triples, (1) starts with a **genuine prime** on the quadratic side and no imposed factorization. It is pooled, not an estimate for individual inputs or a parity-sensitive lower bound on joint primality.
