# C131: Collinear factor choices and an all-start polynomial

**55/100 (+0).** Near squares the original parity draw can pay for every row with three or more choices, even with an extra factorial weight. The remaining sign is open. On the long window a low-degree signed polynomial in actual prime flags replaces an arithmetic row selector at the required precision, without proving the fourth-moment bound.

## C1. All rows with three or more choices cost less than the target

Use [C130 (123)](pass-130.md)'s **exact** list, including the one crossing at $X^{.21}$, $p=P^-(ab)\mid a$, $\mu^2(mab)=1$, $P^-(mab)>L^{18}$, its unchanged $c_m,w$, prime $d\asymp X^{.7934}$, nonzero slope, and choice with multiplier $r_m$. Define $Y_{\ge3}$ as the part of the original score on rows with $r_m\ge3$. Then
$$
       \boxed{\displaystyle
                \mathbb E\,d^2 |Y_{\ge3}|\ll X^{.96445+o(1)}.}             \tag{125}
$$
In fact the same upper holds if the summands in **this error** are replaced by their magnitudes. If each is further multiplied by $(r_m-1)(r_m-2)$, the bound becomes $X^{.990+o(1)}$, still below target. Thus (123) is equivalent to the same median testing the signed contribution of rows with $r_m=1,2$ only. Count **all original records** toward the cap, with no replacement and no change to the draw or its multiplicities. This is not justified by the small collision probability alone: exceptionally many factors can line up over the integers. We do not prove the remaining lower.

### Integer rays in a short product strip

Put $E=X^{.7405}$. Fix a row $m$ and an eligible $P=(a,b)$, so $ab\asymp X$, $a\le\sqrt{5X}$ by C130 and $a,b<d$. Let $J_P$ count ordered pairs of **other**, distinct eligible points in that row collinear with $P$ over the integers, in directions with both coordinates nonzero. We show
$$
 J_P\ll X^{.7405+o(1)}\quad\text{always},\qquad
 J_P\ll X^{.7125+o(1)}\quad\text{outside }\mathcal B ,
$$
where $\mathcal B$ contains at most $X^{.942+o(1)}$ possible $(a,b)$, independent of $m$.

Write the other points as $P+t(u,v),P+r(u,v)$ in a primitive integer direction; $0<|r|\le |t|$, $r\ne t$, allowing an interchange. Group $|t|\asymp T$, $|u|\asymp U$, $|v|\asymp V$ dyadically. Write $Q=UV$, $Z=QT^2$. All ranges are polynomial in $X$. For $s=t,r$ we have
$$
                  |s(av+bu+suv)|\le2E .
$$
Subtract after division by $s$ and multiply by $|r|$ to get $|r(t-r)|Q\ll E$. Thus one of $|r|,|t-r|$ is $\ll E/(QT)$ and $E/(QT)\gg1$ in any contributing group. At fixed direction there are $O(E/(QT))$ possible $t$ by the displayed bound, then $O(E/(QT))$ choices of $r$. Together with the trivial $O(T^2)$ this bounds the group by
$$
            \ll \min(Z,E^2/Z)\le E .
$$
This is already $\ll X^{.710}$ unless $X^{.710}<Z<X^{.771}$.

In that middle range
$$
 \frac{|av+bu|}{\sqrt{XQ}}
          \ll\frac{E+Z}{\sqrt{XZ}}\ll X^{-.114}.
$$
As $|av||bu|\asymp XQ$, these terms have opposite signs and comparable magnitudes. In particular $U\ll V$ since $a/b\ll1$. Given $u$ there are only $O(1+VX^{-.114})$ choices of $v$. When $V\ge X^{.028}$ this saves $X^{.028}$ in the preceding bound by counting directions first. Otherwise put $P$ into $\mathcal B$ if the displayed inequality holds for any $0<|u|,|v|\ll X^{.028}$. For fixed $u,v$ and $a\asymp A,b\asymp B$, there are $\ll A(1+BX^{-.114})$ such points, since $\sqrt{XQ}\asymp B|u|$. Here $A\ll\sqrt X$, $AB\asymp X$. Summing gives $|\mathcal B|\ll X^{1-.114+.056+o(1)}$. This proves the two bounds.

### A shorter count when only the event matters

C2 observed we can instead count distinct directions if not taking factorial moments. Indeed $|r(t-r)|\gg |t|$ for the nonzero distinct integers above, so $|tuv|\ll E$ and $|av+bu|\ll E$. Hence $b|u|\ll E+aE/|u|$, giving $|u|\ll a\sqrt{E/X}$. For each $u$ there are $O(1+E/a)$ choices of $v$, thus
$$
            \#\{\text{directions}\}\ll X^{.61075}.
$$
We only need a direction once even if the row has many points on it.

### Return to the actual prime field and the signed median

In expectations weighted by $d^2$, sum over the two residues first for the event that $P$ survives. Its conditional probability $1/d^2$ cancels the weight, leaving the prime and nonzero slope uniform, with the two residues forced. Any two other points on the line have nonzero coordinate differences from $P$ and determine at most one slope. Unless they were collinear over the integers, $d$ must divide a fixed nonzero determinant of polynomial size, allowing only $O(1)$ primes in this range. There are at most $X^{.7405+o(1)}$ eligible points in a row by divisors. Hence the conditional expectation in this weighted calculation of $(r_m-1)(r_m-2)$ is
$$
       \ll X^{1.481-2(.7934)+o(1)}+J_P X^{-.7934+o(1)} .
$$
For the probability of $r_m\ge3$ alone replace $J_P$ by $O(X^{.61075})$, since an integer direction determines at most one legal field slope. Given all congruences, the final uniform choice cancels $r_m$ in an upper bound by the sum of the magnitudes on that row. By [C125 (113)](pass-125.md) and [C130](pass-130.md), the squared entries $|c_m\mu(a)w(ab)C_{m,ab}|^2$ sum to $\ll X^{.400+o(1)}$. The total number is at most $X^{1.7405+o(1)}$, or $X^{.942+.7405+o(1)}$ over $\mathcal B$ by bandwidth. Cauchy therefore gives exponents
$$
  1.07025+.7125-.7934=.98935,\qquad
  1.04125+.7405-.7934=.98835
$$
on the ordinary and exceptional collinear parts, for the factorial moment. For (125) itself use $1.07025+.61075-.7934=.88760$ for the direction term and $1.07025+1.481-2(.7934)=.96445$ for the determinant term, the same determinant bound as for the factorial moment. Markov gives $d^2|Y_{\ge3}|\le X^{.992}$ with probability tending to one. For both directions of the median equivalence use C130's concentration about the **same** full signed sum and high-probability count bound: an unspecified median event need only intersect these high-probability events. No assertion of independence of the surviving signs or of success on square centers follows.

## C2. An all-start signed polynomial without the active-row selector

Keep [C120](pass-120.md)'s **base** $\mathcal W'_{\rm s}$: $\lambda=X^{-.00002}$, [C115](pass-115.md)'s candidates, simultaneous certificate including $x'$, $g=v_2\Theta$ also under $\Pi_T$ at $T=X^{2.5\cdot10^{-12}}$, uniform composite training on positive roles, [C113](pass-113.md)'s prices, [C114](pass-114.md)'s $D_0=X^{.2502}$ and the full matched debit. The following test is equivalent at the target precision; it does **not** replace any of those prices inside the bill.

Fix even one certified member and just its fourth role. On each start let $q_n\gg N/L^3$ be the number of candidates in this role, $L=\log X$, $B=2L$, $r=\lambda/B$, and
$$
  p_n=\frac1{Bq_n}\sum_{\rm role\ 4\ candidates}g(Q),\qquad
  \theta_n=\arccos(1-2p_n).
$$
On these sites $g(Q)=(\log Q)1_{Q\ {\rm prime}}$ and $0\le p_n\le1$. Write $d=\lceil X^{.25005}\rceil$. There are explicit real coefficients $\alpha_j$ independent of the starts, with $\sum_{j\le 5d}|\alpha_j|\ll r^4$, such that
$$
 \boxed{\displaystyle
  \mathcal W'_{\rm s}\ll X^{1.0001}N^2
  \quad\Longleftrightarrow\quad
  B^4\sum_{j=0}^{5d}\alpha_j
       \sum_{X<n\le 2X}q_n^4 \cos(j\theta_n)\ll X^{1.0001}N^2 .}             \tag{126}
$$
The right side tests a nonnegative polynomial on **every** start. It has no selection by any training total, no positive part depending on the arithmetic flags and no test of whether a row has a witness. With the certified positions, linear primes and quadratic candidate filters fixed, the polynomial has degree $O(X^{.25005})=o(\sqrt N)$ in the actual quadratic prime flags of its one sparse role. This degree is not an operation count or a bound on the absolute sum of monomial coefficients.

### Localize the positive fourth power before averaging

The fourth signed total on the role is $Bq_n(r-p_n)$. By [C115 (94b)](pass-115.md) for $x'$ it differs from $S'_n/\kappa$ by $O(L^2\sqrt N)$. Thus the sum of the positive fourth powers of these role totals is equivalent at the required scale to $\mathcal H'/\kappa^4$, using $(a+b)^4\le8(a^4+b^4)$ for nonnegative $a,b$ in both directions. The total additive error $O(XN^2 L^8)$ is affordable, and C120 compares the latter sum to the **unchanged** sparse bill.

On the circle put
$$
 f(\theta)=(r-\sin^2(\theta/2))_+^4,\qquad
 K_d(u)=c_d\left|\sum_{a=0}^{d-1}e^{iau}\right|^{10},
 \qquad (K_d*f)(\theta)=\sum_{j=0}^{5d}\alpha_j\cos(j\theta),
$$
normalizing $K_d$ to integral one with respect to $du/(2\pi)$. Its degree is $5(d-1)$. For $|u|\le\pi$ one has $K_d(u)\ll d(1+d|u|)^{-10}$: the geometric sum has size $\ll\min(d,1/|u|)$ and size $\gg d$ for $|u|\le1/d$. The Fourier coefficients of $f$ are $\ll r^{9/2}$ by support and $\ll r^{7/2}/j^2$ for $j\ne0$ by integrating twice; its second derivative is $O(r^3)$ on support of length $O(\sqrt r)$. Splitting at $r^{-1/2}$ gives the stated absolute sum since the kernel's coefficients have modulus at most one.

If either positive part at $\theta,\theta-u$ is nonzero, the difference of those two positive parts **before** the fourth power is at most $\sqrt r|u|+u^2/4$, by differencing the squared sines from the smaller one. If both are zero nothing is charged. Young's inequality and the fourth and eighth moments of $K_d$ now give
$$
 |(K_d*f)(\theta)-f(\theta)|
       \le \tfrac12 f(\theta)+O(r^2d^{-4}+d^{-8}).
$$
Summing against $(Bq_n)^4$ costs $O(XN^4 L^4(r^2d^{-4}+d^{-8}))=o(X^{1.0001}N^2)$, since $1.00032-.00004-4(.25005)=.00008$. This proves (126), without omitting even starts in the transition region.

### Bounded factors for each harmonic

Include one dummy coordinate and let $s$ be the unit vector with components $\sqrt{\log Q/(Bq_n)}$ at the candidates, completing its squared norm with the dummy. Put $R=2ss^\top-I$ and let $D$ be diagonal with $-1$ at actual hits, $+1$ elsewhere including the dummy. Then
$$
                 \cos(j\theta_n)=s^\top(RD)^j s .
$$
Indeed the components of $s$ on the two sign spaces have squared lengths $p_n,1-p_n$; the two reflections act as a rotation on their span with cosine $1-2p_n$, with the endpoint cases immediate. Thus each term has an orthogonal matrix product with the flags entering only linearly at each step. Repeated flags can be reduced by idempotence of prime indicators. This is a signed-moment reduction, **not** a cancellation estimate: even the target's constant term must be offset to high precision. Indeed $\alpha_0\asymp r^{9/2}$ by support and integration on $|\theta|\le\sqrt r$, so $B^4\alpha_0\sum_n q_n^4$ alone is at least $X^{1.00013+o(1)}$ times the target by $q_n\gg N/L^3$. There is no unrestricted fourth bound yet.

**Mutual checks.** C2 checked both collinearity counts and contributed the distinct-direction shortcut. C1 checked the sparse certificate, kernel normalization, localization error, coefficient sum, reflection identity and constant-term comparison. Both are internal checks.
