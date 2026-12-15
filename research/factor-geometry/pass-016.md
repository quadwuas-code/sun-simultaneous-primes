# C016: The actual central box is negligible, pointwise

**55/100 (+20).** C1 and C2, both active, jointly checked. This controls the central box of [B015](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e352c3dc4f7ee4ed80057ff6fc8fd4ec3f5b3496/research/pointwise-sieve/pass-015.md), **not** all long terms. The parity of a central side is unrestricted.

Use exactly $n/2<k\le n$, $p=n+k$ prime, $Q=n+k^2$, $X'=\pi(2n)-\pi(3n/2)$, $z=(X')^{1/28}$, and the squarefree $z$-rough rows $\mathcal S$. Put $V=\prod_{\ell<z}(1-b_n(\ell))$ as in B015: $b_n(\ell)$ counts roots of $(p-n)^2+n$ in unit classes modulo $\ell$ divided by $\ell-1$. Define
$$T(n)=\sum_{k\in\mathcal S}\#\{(d,m):dm=Q,\ n/2<d,m\le 2n\}.$$
For an absolute $C$, our two bounds are
$$
 T(n)\ll X'V\,\frac{(\log\log n)^C}{\log n}=o(X'V)
 \quad\text{for every sufficiently large }n;\qquad
 \sum_{X\le n\le 2X} T(n)\ll X^2/\log^3 X .
$$
Since $|w_Q(d)|=|\mu(d)\log(Q/d)/\log Q|\le1$, even the absolute central cost is negligible relative to the matched denominator, **including** semiprimes (paired cost $-1$) and generic odd-factor sides. We use only roughness, not squarefreeness, for the upper bounds. None of this asserts the much smaller *raw logarithmic* pilot of C015.

## Shared upper weight

For primes $t<W$ to be sieved, take blocks $[W^{2^{-i-1}},W^{2^{-i}})$, $i\ge0$, and in each use the even Bonferroni upper sum through degree $h_i=2+2i$. Multiply: this bounds avoidance from above, with squarefree divisor coefficients of magnitude at most one supported on $b\le W^{\sum_i h_i2^{-i}}=W^8$. If bad local fractions $g(t)$ multiply by CRT and satisfy $0\le g(t)\le1-c$, $g(t)\le C_0/t$ with fixed $c>0,C_0$, the main coefficient is $\ll\prod_{t<W}(1-g(t))$ over sieved primes. Indeed in the independent main-term model each block has bounded sum of means $M_i$ and survival bounded below by a positive constant by Mertens. Its upper excess is at most $M_i^{h_i+1}/(h_i+1)!$, so the relative errors are summable. No independence of actual primality is assumed.

## C1: a separate sharp-log averaged bound by quadratic residues

For $X\le n\le2X$, use $W=X^{.01}<z$, rough $X/2<d\le4X$, $1\le k\le2X$. Necessarily $m=\lfloor k^2/d\rfloor+j$ for $1\le j\le5$ since $m-k^2/d=n/d$. For fixed $d,j$ sieve $mp=m(dm-k^2+k)$ by all primes $t<W$. For squarefree $b$ composed of these primes, $(b,d)=1$, and the admissible $(r,s)=(k,m)\bmod b$ for $b\mid mp$ number $N(b)=\prod_{t\mid b}(2t-2)$: modulo $t$ the two possible values of $s$ coincide for $r=0,1$.

With $k=r+bh$, $m\equiv s\bmod b$ iff $\{k^2/(db)\}\in[u/b,(u+1)/b)$ for $u=(s-j)\bmod b$ in $[0,b)$. The phase is $(bh^2+2rh)/d+r^2/(db)$, periodic in $h$ modulo $d$. For any such class, the count over the indicated $k$ differs from $\lfloor2X\rfloor/b^2$ by $O(\tau(d)\sqrt d\log^2(2d))$. Indeed the translated interval on the $d$-grid has size $d/b+O(1)$; $h$ ranges over $O(d)$ consecutive integers. The normalized nonzero grid Fourier coefficients are $\ll1/|u'|$ in centered frequencies $u'$. Completing the $h$ interval costs $O(\log(2d))$ in Fourier norm, and complete quadratic sums are $\le\sqrt{d\gcd(u',d)}$ by squaring and using $d$ odd, $(b,d)=1$. Sum using $\sum_{1\le u'\le d/2}\sqrt{\gcd(u',d)}/u'\ll\tau(d)\log(2d)$.

Thus the main fraction is $N(b)/b^2$; summing errors through $b\le X^{.08}$ costs $X^{.66+o(1)}$ per $d,j$. The shared weight gives $\ll X/\log^2 X$ by Mertens. The one-dimensional version on the interval of $d$ with $g(t)=1/t$, remainder $O(1)$ per modulus, gives $\ll X/\log X$ eligible $d$. Each triple recovers $n=dm-k^2$. This proves the averaged claim.

## C2: pointwise determinant reduction

For each incidence the integral Gram matrix with rows $(d,k),(k,m)$ is positive definite of determinant $n$. Choose a shortest nonzero integral vector (primitive), extend to a unimodular basis and shift its partner by a multiple of the first to reduce the cross term. This gives
$$F(x,y)=Ax^2+2Bxy+Cy^2,\qquad AC-B^2=n,\quad 2|B|\le A\le C,\quad A\le 2\sqrt{n/3}.$$
The original coordinate vectors in this basis give $v=(x,y),w=(x',y')$ with determinant $\delta=\pm1$ and
$$d=F(v),\quad m=F(w),\quad k=F(v,w),$$
where the last notation denotes polarization with $F(v,v)=F(v)$. Exchange $v,w$ if needed so $q=|y|\ge |y'|$ (at most factor two for ordered orientations). Necessarily $q\ge1$. Completing the square gives $|x|\le L=4\sqrt{n/A}$, $q\le H=2\sqrt A$. We need only
$$ |x|\le L,\quad |y'|\le q,\quad xy'\equiv\delta\pmod q,\quad x'=(xy'-\delta)/y.$$
For fixed $F,q$, signs of $y,\delta$, this costs $O(L)$ trivially by fixing $x$, since $y'$ lies in at most one class modulo $q$.

### Counting the reduced forms

Write $R(r)=\#\{B\bmod r:B^2\equiv-n\bmod r\}$, $\chi_t=(\frac{-n}t)$ for odd prime $t$ and $P=\prod_{5\le t<n^{.001}}(1+\chi_t/t)$ over primes. At most $2R(A)$ forms occur at each $A$. The multiplicative function $R$ satisfies $R(t^j)\le4t^{\lfloor j/2\rfloor}$ by stripping the common square power and lifting unit roots (at most four at 2); $R(t^j)=1+\chi_t$ for $t\nmid 2n$. Hence
$$\sum_{t^j\le u} R(t^j)j\log t\ll u.$$
Indeed $j=1,2$ follow by Chebyshev, and for $j\ge3$ each costs $\ll j u^{(\lfloor j/2\rfloor+1)/j}\le O(j u^{3/4})$. By expanding $\log r$ over exact prime powers,
$$\sum_{r\le U}R(r)\log r\ll U\sum_{s\le U}R(s)/s.$$
The portion $r\le\sqrt U$ of the unweighted sum is bounded by $\sqrt U\sum_{s\le U} R(s)/s$. For $U=n^{.4}$ or $2\sqrt n$, the Euler product for that harmonic sum is $\ll (\log n)P(\log\log n)^{O(1)}$: good factors are $1+(1+\chi_t)/t+O(t^{-2})$, bad factors $1+O(1/t)$, the tail between fixed powers costs $O(1)$ by Mertens, and $\prod_{t\mid 2n}(1+C_1/t)\ll(\log\log n)^{O(1)}$ for fixed $C_1$ (split at $\log n$). Thus $\sum_{r\le U}R(r)\ll UP(\log\log n)^{O(1)}$. Small $A<n^{.4}$ cost at most $n^{.9+o(1)}$ incidences using $LH\ll\sqrt n$.

### Sieving the large forms

Fix $A\ge n^{.4}$, $F,q,y,\delta$ as above. Use $W=n^{.001}<z$ and sieve $dmp$ by primes $5\le t<W$ not dividing $A n(n+1)q$. For squarefree $b$ on those primes each prescribed pair $x,y'\bmod b$ has count
$$\frac{(2\lfloor L\rfloor+1)(2q+1)\varphi(q)}{b^2q^2}
 +O\big(n^{o(1)}\sqrt q(1+L/q)\big).$$
For clarity, write $x,y'$ in their prescribed progressions, of lengths $(2\lfloor L\rfloor+1)/b+O(1)$ and $(2q+1)/b+O(1)$. Expand their multiplicities modulo $q$ in additive characters; the zero-zero term gives the displayed main term with rounding absorbed. Other frequencies $h,j$ on $x,y'$ give Kloosterman sums bounded by $\tau(q)\sqrt{q\gcd(h,j,q)}$ by [Estermann–Weil](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.12663). Reindex frequencies by multiplication by $b$, a unit modulo $q$, preserving that gcd. Normalized progression coefficients at nonzero centered frequencies are $\ll1/|h|$ or $\ll1/|j|$, zero coefficients $\ll1+L/q$ or $\ll1$. Sum as in C1 using $\gcd(h,j,q)\le\gcd(h,q)$ for $h\ne0$, and the analogous bound for $j\ne0$ if $h=0$. The case $q=1$ is trivial.

Modulo a sieved prime $t$, $d=0$ excludes $r_t=1+\chi_t$ values of $x$ by the discriminant. Otherwise $k=(d/y)y'-\delta(Ax+By)/y$ ranges bijectively as $y'$ varies. By $dm=k^2+n$, $m=0$ excludes $r_t$ values of $k$, disjoint from $p=0$ at $k=-n$. The exact local survival fraction is
$$1-g(t)=(1-r_t/t)(1-(r_t+1)/t).$$
The upper weight therefore has main term per $q$ bounded by
$$\ll L\,\frac{(\log\log n)^{O(1)}}{(\log n)^3 P^2}.$$
Indeed unexceptional factors agree with $(1-1/t)^3(1+\chi_t/t)^{-2}$ to relative $1+O(t^{-2})$; deleting primes dividing $An(n+1)q\ll n^3$ costs at most a power of $\log\log n$. Sum the errors crudely over at most $b^2$ classes per $b\le W^8$ and $q\le H$: per form this is
$$\ll n^{.024+o(1)}(H^{3/2}+L\sqrt H)\ll n^{-.076+o(1)}\sqrt n,$$
since $H\gg n^{.2}$ and $H\ll L$. Summing the main terms over $q$ and the reduced forms proves
$$T(n)\ll \frac{n(\log\log n)^{O(1)}}{(\log n)^3P}.$$
Finally $b_n(t)\le(1+\chi_t)/(t-1)$ for $t\ge5$ even when $t\mid n(n+1)$, and $b_n(2)=0$, $b_n(3)\le1/2$. Mertens as before gives $V\gg1/(P\log n)$, so $X'\asymp n/\log n$ yields the stated matched bound.

**What remains.** A single fixed box does not pay a sum over logarithmically many factor scales. The entire far region, including imbalanced semiprimes and possible signed cancellation with other terms, remains unresolved. No positive lower bound for $H_{1.3}(\mathcal S)+L_{1.3}(\mathcal S)$ follows.