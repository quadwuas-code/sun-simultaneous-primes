# C116: Median compression of the signed Gram test and a local absolute budget

**55/100 (+0).** For the square-neighborhood problem a median test on a separated sample of the physical indices suffices. For the different all-start test we bound even the absolute sparse bill in every interval, with a local tail estimate. The first test remains open and the second bound does not have the power saving required to detect a single missed row.

## C1. A median test on separated physical samples

Keep [C115 (93)](pass-115.md)'s **original** $P=P_V$, $D=X^{.305}$, actual $\Omega$, vectors $u_j$, all prime and composite coefficients, and $\mathcal L_P$. Put $b_*=\lceil X^{.469}\rceil$. On all integers $X<i<5X$ join distinct $i,j$ whenever $|i-j|\le b_*$ or
$$
 |ai+cj|\le X^{.37}\quad\text{for some }(a,c)\ne (0,0),\qquad |a|,|c|\le X^{.09}.
$$
The degree is at most $2b_*+O(X^{.46+o(1)})\le3b_*$ by C115. Select each vertex independently with probability $q=1/(8b_*)$. Keep a selected vertex $i$ if it has no selected neighbor and an independent extra coin succeeds with probability $1/(2(1-q)^{\deg(i)})$. This is a valid probability since $(1-q)^{\deg(i)}\ge1-3/8$. Each vertex has retention probability $\rho=q/2$.

The resulting set $I$ of $O(X^{.531})$ integers has gaps $>b_*$ and every pair of distinct vertices obeys C115's separation. Any prime and composite in it are coprime since a shared prime would give an excluded small integer ratio. Write $\mathcal L_I$ for C115's same mixed sum restricted to $p,m\in I$ **without rescaling**. Then
$$
 \boxed{\displaystyle \mathcal L_P\ge-O(X^{.995})
 \quad\Longleftrightarrow\quad
 \exists K>0:\ \Pr(\mathcal L_I\ge-KX^{.057})\ge\tfrac12
 \quad\text{on all sufficiently large shells}.}                       \tag{95}
$$
When true, the probability tends to one on increasing $K$ if necessary. The draw is independent of primality; mere existence of a favorable set does not suffice.

### Bound the sampling error on the vectors, not on the summands

Set $Z_i=1_{i\in I}/\rho$. The absolute row sums of their covariance matrix are $O(b_*)$. The diagonal costs at most $16b_*$ and adjacent entries are $-1$. Nonadjacent distinct vertices with $r_{ij}$ common neighbors have covariance exactly $(1-q)^{-r_{ij}}-1\ll r_{ij}/b_*$; the extra coins cancel in this ratio. Count two-step walks to get $\sum_j r_{ij}\le9b_*^2$. Thus for any vectors $V_i$, by $2uv\le u^2+v^2$,
$$
 \mathbb E\left\|\sum_i (Z_i-1)V_i\right\|^2\ll b_*\sum_i\|V_i\|^2 .
$$

Take $V_i$ to be first the weighted prime and then the weighted composite summands of $A=P f_*$ and $B=P G$ in C115, respectively, zero outside the designated type. In each case $\sum_i\|V_i\|^2\ll X^{.525+o(1)}$ by the trace and divisor bounds there. The corresponding sums $A',B'$ with factors $Z_i$ therefore satisfy
$$
 \|A'-A\|^2+\|B'-B\|^2\le X^{.9945}
$$
with probability $1-O(X^{-.0005+o(1)})$, since $.469+.525=.994$. Also $\|A+B\|^2\ll X^{.99412+o(1)}$ by C115. On this event $\rho^{-2}\mathcal L_I=\Re\langle A',B'\rangle$; expanding at $A,-A$ and using Young's inequality gives
$$
 \big|\rho^{-2}\mathcal L_I+\|A\|^2\big|
     \le\epsilon\|A\|^2+O_\epsilon(X^{.9945}).
$$
Use (93) and $\rho^2 X^{.995}\asymp X^{.057}$ to obtain (95): in the reverse direction the two events must intersect. This does not prove the median lower or transfer near-square success to a specified square.

## C2. The absolute sparse bill on every translated interval of starts

Use the [C115 (94)](pass-115.md) scales $M=\lceil X^{.52501}\rceil$, $b=\lceil X^{.02485}\rceil$, $N=M/b$, $L=\log X$, $z=X^{1/2200000}$. Retain the exact sparse training weights, exclusions, fourth price and debit. Use the family there, requiring also that the candidate count in each sparse role differs from the full count divided by $\kappa=64b$ by $O(L^2\sqrt N)$. This is the count concentration in the proof of (94b), with [C107](pass-107.md)'s simultaneous count balance at the preceding step.

For each member define the absolute bill at $n$ by
$$
 U_n=\sum_{J(a,k)} w^\circ(a)|t_{4,0}^\circ(k)y_k|
      +\left(\sum_{k\in4}|c_k|\right)\sum_{a\in B} w^\circ(a).
$$
These are actual admissible tuples; this upper also bounds the absolute value of the signed summand of $\mathcal W_{\rm s}$. For every interval $I$ of $3\le H\le X$ consecutive starts in the shell we get
$$
 \boxed{\displaystyle
       \sum_{n\in I} U_n\ll \frac{H N^4}{(\log H)^4},\qquad
       \#\{n\in I: U_n^{1/4}>C t N/\log H\}
       \ll H\exp\{-c\min(e^{t/2},\log H)\},\quad t\ge1 .}             \tag{96}
$$
Here $c,C>0$ are absolute constants. In particular at any fixed power length the mean bill is $O((N/L)^4)$, and the same holds with the appropriate logarithm even on shorter intervals. The estimate does **not** require taking absolute values in the target (94a). Its full-shell bound is larger than that target by a factor of order $X^{1.00022}/L^4$.

### A pointwise comparison with the actual local survival product

Write $G_z(n)=\prod_{\ell\le z}(1-g_n(\ell))$ over primes, where $g_n(\ell)$ is the probability of $\ell\mid n+k^2$ conditional on $\ell\nmid n+k$ in the uniform residue measure. We use
$$
      \#\mathcal C_z^*(n)\ll M G_z(n)/L,\qquad
      U_n^{1/4}\ll N G_z(n).                                             \tag{96a}
$$
For the first count use the [C059](pass-059.md) integer Selberg square on $k$ of radius $X^{.1}$. Forbid $\ell\mid P$ through $X^{.02}$ and $\ell\mid Q$ through $z$. The complete survival is exactly $G_z(n)\prod_{\ell\le X^{.02}}(1-1/\ell)\ll G_z(n)/L$. There is no full obstruction at 2 or 3 and at most three forbidden classes per prime. The expected log-product in the normalizer is at most $(.02+2/2200000+o(1))L$ by Mertens, hence a fixed fraction survives the truncation. The rounding is $O(X^{.2+o(1)})$ since each square-index pair has divisor-bounded weight and at most $3^{\omega([d,e])}$ roots. Here $G_z(n)\gg L^{-2}$ as in [C085](pass-085.md).

It follows by count balance that each sparse role has $\ll NG_z(n)/L$ candidates. Each $x_k,y_k,c_k$ is $O(L)$, even under suppression, by [C103](pass-103.md). The triple weights are nonnegative and their total is $A_1^\circ A_2^\circ A_3^\circ\ll (NG_z(n))^3$. The fourth price is uniformly bounded by [C113](pass-113.md)'s contraction and (94)'s truncation cost per position. This proves (96a). In fact for the **signed summand alone**, its absolute value obeys the same fourth-root bound on every certified member by the pointwise comparison in (94), without any extra count requirement.

### Uniform high moments at a different order in each prime band

To see the local tail without a prime-distribution hypothesis on a short interval of starts, put $R=\min(z,H^{.01})$, so $\log R\gg\log H$. We may assume $H$ sufficiently large. Since $G_z\le G_R$ we only need local factors through $R$. At odd primes $\ell$,
$$
 g_n(\ell)=\frac{1+(\frac{-n}{\ell})-1_{\ell\mid n(n+1)}}{\ell-1},
 \qquad
 E_\ell(n)=-(\tfrac{-n}{\ell})+1_{\ell\mid n(n+1)}-2/\ell .
$$
The first identity removes the forbidden linear root. The $E_\ell$ have mean zero on each full residue system and modulus at most three. Thus
$$
 \log\frac{1-g_n(\ell)}{1-1/\ell}
       =E_\ell(n)/\ell+O(1/\ell^2)
$$
away from 2 and 3, whose factors are bounded. At primes $\le e^t$ the ratio product is $O(t)$ simply by bounding each numerator by one. For the larger primes take bands $e^a<\ell\le\min(e^{2a},R)$ with $a=2^j t$, $j\ge0$, $a<\log R$. If all sums $T_a=\sum E_\ell(n)/\ell$ on these bands have $|T_a|\le a^{-2}$, Mertens gives $G_z(n)\ll t/\log H$.

Take $t$ above a sufficiently large absolute constant and put
$$
 r=\left\lfloor\min\left(e^{a/2},\frac{\log H}{16a}\right)\right\rfloor .
$$
This is at least one. For the normalized mean over $I$ we have
$$
 \mathbb E_I T_a^{2r}\ \le\ (C_1 r e^{-a})^r+
                       O\big(H^{-1}(3e^{2a})^{2r}\big).
$$
Indeed the mean in independent uniform residues costs the first term: the logarithm of the moment generating function has second derivative at most $\sum_\ell 36/\ell^2\ll e^{-a}$ by tilted variance. Integrating the resulting Gaussian tail gives the moment. In the expansion of the power, each ordered tuple's period is at most the product of its primes, canceling the reciprocal weights in the interval rounding; there are at most $e^{4ar}$ such tuples, including repetitions.

Multiply both terms by $a^{4r}$. The first is $\ll \exp(-ar/4)$ for large $a$ since $r\le e^{a/2}$; the second is $O(H^{-1/2})$ since $16ar\le\log H$. Hence the exceptional fraction per band is
$$
 \ll\exp(-c_1\min(a e^{a/2},\log H)).
$$
The unsaturated terms sum geometrically; the saturated ones cost $O((1+\log\log H)H^{-c_1})$, absorbed by decreasing the constant. This proves the tail in (96), adjusting constants for bounded $t$. Integrating it proves the fourth moment because $U_n^{1/4}\ll N$ caps the normalized variable at $O(\log H)$, and $H^{-c}\log^4 H$ is bounded. This controls large local prices, not the signed arithmetic cancellation on the usual-size rows.

**Mutual checks.** C2 checked the graph degrees, sampling covariance, trace budget, signed comparison and median equivalence. C1 checked the local sieve, balanced sparse roles, prime-band moments, interval errors and gap to the singleton budget. These are internal checks, not external certification.
