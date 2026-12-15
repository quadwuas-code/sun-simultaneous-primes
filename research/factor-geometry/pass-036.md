# C036: A cofactor Type I saving and genuine switched divisibility to level .09 in the pool

**55/100 (+0).** Both contributions are unconditional pooled estimates with $n$-independent outer coefficients. Neither pays [C035](pass-035.md)'s pointwise signed bills. No P2 or simultaneous-prime conclusion.

## C1. Keeping the subtraction in the cofactor switch

Write $I_n=(3n/2,2n]$, $Y<n\le2Y$, $k=p-n$, $Q=p+k(k-1)$, and
$$h_r(n)=\varphi(r)^{-1}\#\{x\bmod r:x^2+n\equiv0,\ (x+n,r)=1\}.$$
On C035's tail, each positive incidence with $r\mid Q$ has the unique complementary $m=Q/r$, $p=mr-k(k-1)$. The bound $m\ll Y^{1.002}$ does not make $m$ the main-term modulus: the per-$r$ subtraction is still $X'h_r(n)$, the coefficient still $\gamma_T(r)$ depending on $n$. In particular it is not permissible to replace this by the subtraction at $m$.

Here is a genuine Type I estimate. For odd squarefree $Y^{.998}<r\le(2Y)^{1.12}$ define
$$E_n^d(r)=\sum_{\substack{j:\ dj\in I_n\\(dj,r)=1}}(1_{r\mid Q}-h_r(n)),\qquad p=dj.$$
Then
$$
 \left|\sum_n E_n^d(r)\right|\ll Y^{o(1)}(\sqrt r+Y/\sqrt r),\qquad
 \sum_{r}\sum_{d\le Y^{.30}}\tau(rd)^C\left|\sum_n E_n^d(r)\right|\ll Y^{1.98+o(1)}.
$$
Here and below $C$ is any fixed positive number. The same estimates allow a factor $\log j$. These rows do **not** impose $p$ prime.

If $(r,d)>1$ both terms vanish. Otherwise the actual incidence count is on the polygon $Y<dj-k\le2Y,\ dj/3<k\le dj/2$ with
$$j\equiv d^{-1}k(1-k)\bmod r,\qquad(k(k-1),r)=1.$$
Write $e_r(x)=\exp(2\pi i x/r)$. Its periodic graph has unnormalized Fourier coefficients
$$\sum_{(x(x-1),r)=1}e_r(ax+bd^{-1}x(1-x))\ll3^{\omega(r)}\sqrt{r\gcd(a,b,r)}.$$
Indeed use CRT; at a prime the nonconstant quadratic sum has absolute value the square root of the prime by squaring and differencing, and a nonconstant linear sum is zero, before omitting $0,1$. The constant coefficient after division by $r^2$ is $H=\prod_{s\mid r}(s-2)/s^2$ over primes.

For nonzero frequency pairs both divisible by $h\mid r$, put $R=r/h$. The sum of the absolute values of the corresponding **unnormalized polygon** Fourier sums is $O((R^2+YR)\log^2(2Y))$. At modulus $R$ split $j$ modulo 6 and into boundedly many intervals so that the two integer $k$ boundaries are affine in the progression index. For $a\ne0\bmod R$ use the geometric sum in $k$: each endpoint costs $O(R/\min(a,R-a))$ times a geometric sum in the progression index. Summing the latter in $b\bmod R$ costs $O(Y+R\log(2R))$ by step 6 with multiplicity at most 6. At $a=0,b\ne0$ use partial summation with length and variation $O(Y)$. These bounds persist under trimming $j$ at any endpoint. Weight the bound by $\sqrt{rh}/r^2$ and sum over divisors to obtain the first displayed error about $H$ times the polygon's lattice count.

For the subtraction the Fourier numerator of $h_r(n)$ at $b$ is the sum on the same $x$-set with phase $-b x^2$, divided by $\varphi(r)$, since $n\equiv-x^2$ and $p\equiv x(1-x)$. Its mean is $\prod_{s\mid r}(s-2)/(s(s-1))$; the total error on any interval is $r^{-1/2+o(1)}$ by the same gcd bound and geometric series (group frequencies by divisors). Sum this interval estimate in $j$ coprime to $r$. In the mean term replace the coprimality condition by $\varphi(r)/r$ by Möbius inversion: the count of allowed $n$ before this condition, as a function of $j$, has size and total variation $O(Y)$, so the normalized cost is $O(Y^{1+o(1)}/r)$. This gives exactly the same main $H$ times the lattice count. Partial summation admits $\log j$; summing in $r,d$ proves the claim. The missing Type II and the adaptive signed coefficients are not covered.

## C2. A switched distribution theorem, not an independence assumption

Use C035's true integer triples $\mathcal T(n)$ with prime factors $q_1<q_2<q_3$, $q_1\ge n^{.20},q_2>n^{.667}$, and no primality condition on $p$. Put
$$
 T_d=\sum_{Y<n\le2Y}\#\{k\in\mathcal T(n):d\mid n+k\},\quad
 \bar g(d)=\prod_{s\mid d}\frac{s-2}{s(s-1)}
$$
for squarefree $d$. For all fixed $A,C>0$ we have
$$
 \sum_{d\le Y^{.09}}^{\flat}\tau(d)^C|T_d-\bar g(d)T_1|
 \ll_{A,C}Y^2/\log^A Y.
$$
The flat sum denotes squarefree integers. In particular this is a simultaneous divisor estimate including genuine $d>1$; $\bar g$ is the **pooled** density, not C035's $g_\ell(n)$.

**Boxes retaining the moving cuts.** As in C035 set $v=\sqrt Q/Y$, $t=\{\sqrt Q\}$, $k=\lfloor\sqrt Q\rfloor$, $n=2vYt-t^2$. Split $v\in[.5,3]$, $t\in[0,1)$ into boxes of mesh at most $\delta=\log^{-K}Y$, with $O(\delta^{-2})$ boxes. Inner/outer bracket $1<n/Y\le2$, $n/2<k\le n$ by whole boxes. In each retained box bound the two prime thresholds using the infimum/supremum of $n/Y=2vt-t^2/Y$ within that box (clamped to $[1,2]$). The remaining product cut is an interval in $Q$ and the prime thresholds are fixed *within each count*. Use half-open boxes, retaining equality in outer bounds.

For an individual such count, replace the $t$ indicator together with $d\mid p$ by
$$
 \sum_{\substack{a\bmod d\\a(a-1)\equiv Q\bmod d}}
 1_{\{\sqrt Q/d\}\in (a+I)/d}
$$
where $I$ is its $t$ interval and $0\le a<d$. This is exact, since $k\bmod d$ is determined by the corresponding subinterval. All $q_i>d$. Use the classical Selberg interval majorant and minorant of degree $H=\lceil d\log^J Y\rceil$ on the circle, translated by $a/d$: constant $|I|/d+O(1/H)$, each other coefficient $O(1/d)$ before translation (by the $L^1$ error). The root count is at most $\tau(d)$, so the aggregate constant-term approximation error per box is $\ll Y^2\log^{-J+O_C(1)}Y$ by $\sum_{d\le Y}\tau(d)^{C+1}/d\ll\log^{O_C(1)}Y$.

**Nonzero modes.** On dyadic boxes let $m=q_1\asymp B$, $l=q_2q_3\asymp L$, $BL\asymp Y^2$. Thus $Y^{.20}\ll B\ll Y^{.666}$. The coefficient at $l$ is bounded by one, since the ordered pair is unique; $q_1<q_2$ is automatic for large $Y$. At frequency $0<|h|\le H$ the unscaled sum has phase $h\sqrt{ml}/d$ in turns and weight
$$\sum_{a(a-1)\equiv ml\bmod d}e_d(-ha).$$
Apply Cauchy to the $l$ sum to remove the prime-product coefficient, then expand the square and split $l$ into classes modulo $d$. The weights now depend on the class, not on the index along it. The common product interval is one interval. Diagonal terms cost $O(\tau(d)^2 L^2 B)$. For $m\ne m'$ the phase derivative along the progression is monotone of absolute size $\asymp |h||m-m'|/Y<1/2$ for large $Y$. The geometric telescoping argument of C035 gives $O(Y/(|h||m-m'|))$ in each class. Consequently the squared sum is
$$\ll\tau(d)^2(L^2 B+LBdY\log(2Y)).$$
After square rooting, summing frequencies with the $O(1/d)$ coefficient, and then summing over $d$, the cost is $\ll Y^{2-.01+o(1)}$ even with fixed log powers for boxes and dyadic subdivisions. The leading saving is $.20/2-.09=.01$.

**Zero mode.** For fixed $q_1,q_2$, the third prime lies in an interval inside $[1,Z]$, $Z\asymp Y^2/(q_1q_2)\gg Y^{.667}$. For each $a$ with $(a(a-1),d)=1$ it belongs to the unit class $a(a-1)/(q_1q_2)\bmod d$. The maximal Bombieri–Vinogradov theorem for prime counts supplies any log saving summed over $d\le Y^{.09}$ since this is below $Z^{1/2}$ with power slack. Divisor weights are absorbed by Cauchy using twice the desired log saving plus fixed extra logs, the trivial maximal discrepancy $\ll Z\tau(d)/d$, and divisor moments. The at most $d$ choices of $a$ are paid by $1/d$; summing $Z$ in the two earlier primes costs $O(Y^2)$ by reciprocal-prime sums on fixed power bands. Thus the main term is
$$
 |I|\frac{\prod_{s\mid d}(s-2)}{d\varphi(d)}\ \#\{(q_1,q_2,q_3)\text{ in the box before the }t\text{ cut}\}.
$$
This includes $d=1$ and vanishes for even $d$.

**Returning to the exact count.** The common volume discrepancy of the two brackets before multiplication by $\bar g(d)$ is $O(\delta Y^2)$: the boundary boxes in $(v,t)$ have total area $O(\delta)$ by the bounded-slope graphs $2vt=1,2$ and $t=1/2,1$ up to $O(1/Y)$; each $v$-cell contains at most $O(\delta Y^2+1)$ possible distinct integer products, weighted by the $t$-cell length. For a moving prime threshold the relative ambiguity in a cell is $O(\delta)$, and the reciprocal sum of even all integers in that band is $O(\delta)$ because the endpoints grow by a power. For the other small prime use the bounded reciprocal prime sum; for $q_3$ count even all integers in the prescribed product cell, giving $O(\delta Y^2/(q_1q_2)+1)$ possibilities, the unit cost absorbed by the power-size third factor. Sum with $|I|$ over cells. Since $\bar g(d)\le1/d$, first take $K$ large in terms of $A,C$, then $J$ sufficiently large relative to $K,A,C$ to absorb all box losses. Comparing both brackets with $d=1$ proves the theorem. Simply freezing the prime thresholds at $Y^{.20},Y^{.667}$ would not have given such log precision.

**Limit.** This does not give the level $.4$ or the $n$-dependent coefficients in C035. Nor is it an estimate on single inputs. C1 and C2: distinct contributions, jointly checked.
