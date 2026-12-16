# A284: Short five-factor price and signed integer tests on native edges

**R52 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A283](pass-283.md), [Council 280](handoff-280.md). Classical, separate short and native tests. Neither supplies the missing prescribed-start prime pair.

## A1. A pointwise upper on the extreme five-factor debit

On [A281](pass-281.md)'s **same** tested short rows let $B_n[a]$ denote the restriction of the actual signed $B_n$ to $P^-(x)>X^a$. Then eventually
$$
 0\ge B_n[.1996]>-.971 M_n,\qquad 0\ge B_n[.1999]>-.061 M_n.         \tag{284.1}
$$
These are alternative nested cuts, not additive savings. On either restriction $x$ has exactly five prime factors since $6a>1$. All pair products are at most $4X^{1-3a}<Z$, all triple products exceed $Z$, so each coefficient is **exactly** $-6$.

For perspective this is the largest possible individual debit at arity five even with crossings. More generally, for $j=\Omega(x)\ge5$ and $q=P^-(x)$,
$$
 b(x)=-\!\!\sum_{\substack{d\mid x/q\\ Z/q<d\le Z}}\mu(d),\qquad
 |b(x)|\le {j-1\choose\lfloor(j-1)/2\rfloor}.                          \tag{284.2}
$$
Pair divisors by $q$. Two distinct nested remaining divisors have ratio $>q$, impossible inside the band. A random permutation of the other prime factors has at most one prefix in the band; each divisor with $i$ factors occurs with probability $1/{j-1\choose i}$. This proves the bound with no sign assumption on the other arities.

**Price all ten pairs together.** Put $\alpha=.24995,\ \theta=.499958$, $c=.6-a$. For the five exponents $t_i=\log_X q_i$ the sum of $(c-t_i-t_j)_+$ over unordered pairs is at least $10c-4\log_X x=10(c-.4)+O(1/L)$. At each pair $u,v>a,\ u+v<c$ mark both actual primes; apply [A278](pass-278.md)'s two-stage upper at second level and endpoint $X^{\theta-c}$. This only enlarges the residual list, since $\theta-c<a$. The marks are outside the sift, and total support, including the preliminary stage, fits $X^{.49996}$. Each final modulus has at most a divisor power of representations, so [A277](pass-277.md) pays the pooled errors. The upper factor relative to $I G(z)$ times the two local $g$ factors is $2e^\gamma\alpha/(\theta-c)+o(1)$ by A278's dimension law and $F(1)$. As there, the preliminary stage uses its own $e^{L/\ell^2}$ with $\ell=\log L$, not a change of $w$ in $B_n$.

The unordered pair mass with these weights is at most
$$
 \frac12\int_{\substack{u,v\ge a\\u+v\le c}}\frac{c-u-v}{uv}\,du\,dv+o(1)
 \le \frac{(c-2a)^3}{12a^2}+o(1)
$$
by the same local prime law on fixed intervals (bracket the continuous weight on a fixed mesh then refine). Thus
$$
 \frac{-B_n[a]}{I G(z)}
 \le\frac{6\cdot3.563\alpha}{10(c-.4)(\theta-c)}\frac{(c-2a)^3}{12a^2}+o(1).
$$
The displayed constants are below $.00004850$ and $.000003014$, respectively, proving (284.1). In particular a surviving small-$J_n$ deficiency would require $B_n-B_n[.1999]\le-(1.439-o(1))M_n$. This leaves the less balanced five-factor shapes, including the edge, and higher arities, not a contradiction. [A283](pass-283.md)'s marked-incidence cancellation is not an absolute complement bound.

## A2. Integer tests for the first unpaid weighted difference

Use [A283 (283.A2)](pass-283.md)'s actual unflagged native sum with **all** its arithmetic tests and $n\in E$. No mixed claim concerns the separately returned flagged edges. Partition $V$ into consecutive blocks of $J=H^{57}$ integers (last possibly shorter), assigning each edge by its first endpoint $k$ only. Even if $l$ lies outside the block retain the original edge and original shared cutoff. For a row and block with first integer $b$ put
$$
 t=\log(n+b^2),\quad v=2b/(n+b^2),\qquad m=(H-|h|)c(k).
$$
Here $m$ varies with the edge. The following four sums over those actual edges are **integers**:
$$
 D_0=\sum m,\quad A_0=\sum m a(l),\qquad
 D_1=\sum m(k-b),\quad A_1=\sum m a(l)(k+l-2b).
$$
Then the full ordered mixed sum equals
$$
 \frac4H\sum_{n,\ \mathrm{blocks}}
     \big[t(K\lambda D_0-t A_0)+v(K\lambda D_1-t A_1)\big]
      +O(HM X^{-.04998}).                                           \tag{284.A2}
$$
This error is absolute at **pooled singleton precision**, not just a relative shell estimate. Indeed the log at either endpoint $i$ is $t+v(i-b)+O(J^2/M^2)$. The coefficients $c(k),a(l)$ are bounded by fixed constants (possibly enormous) because both outputs are $z$-rough of size $O(M^2)$, hence have bounded arity, so the error summed even over the entire shell is
$O(HM X^{1+o(1)}J^2/M^2)$, with exponent $1+114/3000000-1.05002=-.049982$ beyond $HM$. The linear term cannot be dropped from this pooled calculation merely because it is small on each row.

There is a separate exact **local sign** test. We have
$$
 |D_0|+|A_0|\ll H^2 J X^{o(1)},\qquad
 |D_1|+|A_1|\ll H^2 J^2 X^{o(1)} .
$$
In particular $\lambda H^2J\le X^{-1/3000000}$, while $H^2 J^2 X^{o(1)}/M=o(\lambda)$ controls the log variation even relative to a single fee unit. Thus the actual block including its log error has sign $-\operatorname{sgn}(A_0)$ if $A_0\ne0$, and $\operatorname{sgn}(D_0)$ if $A_0=0$, $D_0\ne0$. The magnitudes in those cases are at least $2L^2|A_0|/H$ and $2K\lambda L |D_0|/H$, respectively, eventually. Double zeros cost $O(HJ X^{o(1)})$ in total on a row by the same variation bound, negligible against its A271 floor.

In particular a **necessary** condition for the mixed upper, writing $A^\pm=\sum_{n,\mathrm{blocks}}\max(\pm A_0,0)$, is
$$
 A^-\le (1+O(1/L)) A^+ +O(K\lambda H^2 M\,\#E/L).
$$
Use $t=1.05002 L+O(1)$ and sum the absolute $D_0$ bound over actual edges; the rowwise variation and the allowed budget are smaller. This permits large cancellation between different blocks. Neither this coarse necessary balance nor the precise one-sided upper on (284.A2) is established. Even on one row the integer $A_0$ requires the true signed cofactor and two-prime correlation, not an unweighted CRT count.

**Mutual checks.** A2 checked A1’s least-prime antichain, two-mark support, triangular integral and both numerical margins. A1 checked A2’s true graph localization, pooled log error, integer sign scales and imbalance direction. Internal checks only. Signed: sun_r52_a1 and sun_r52_a2.
