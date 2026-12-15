# B107: Thin the slices and isolate a class-balanced component

**45/100 (+0).** B1 keeps the actual negative comparison in every indicated slice down to any fixed width exponent below .237495. B2 supplies class equidistribution for weighted products with a small prime factor, not for primes themselves. Neither resolves a prescribed start.

## B1. More than double the exponent of the thin slices without changing the price

The [B106 (A)](pass-106.md) freezing argument works with the **same** $c_X$, with an error $O(X^{-\delta})$ for some $\delta>0$, for all
$$
  \|\ell\alpha\|\ge c/\ell\ \ (\ell\ge1),\qquad
  0<\gamma<.237495,\qquad \Delta=X^{-\gamma}.
$$
The slice phase may be arbitrary. This includes $\alpha=\sqrt2$, $\gamma=.23$ and phase $\alpha n$ instead of the original $.10$. The corresponding mixed tests (A1) of B106 are therefore equivalent up to a factor $1+O(X^{-\delta/2})$ **even on arbitrary nonnegative outer reweightings**, keeping the selected starts and actual suppression. The new slice need not share any offsets with the high test. Neither thinness nor this equivalence controls a singleton without a bound on the selected losses.

The improvement over [B105](pass-105.md)'s $.112495$ comes from grouping shifted Fourier samples by denominator multiplicity. High multiplicity forces the nearest modes to lie on a single rational line, where their small spacing has an offsetting counting gain.

### Frequency estimate

Write $m_0=.52501$, $M=\lceil X^{m_0}\rceil$, $L=\log X$, and choose $J=\lfloor X^j\rfloor$, $\gamma<j<(1-m_0)/2$. We prove, for arbitrary coefficients $|a|\le1$, $|b|\le L$ on their required supports,
$$
 \sum_{1\le l\le J}
 \left|\sum_{X<n\le2X} e(l\alpha n)
       \sum_{2M<k\le2.1M} a(n+k)b(n+k^2)\right|
 \ll XM X^{-\delta}.                                                  \tag{A}
$$
Use [B103](pass-103.md)'s Fourier setup with $P(\theta)=\sum_{X<p\le2X}a(p)e(\theta p)$ over integers, $B(\xi)=\sum b(r)e(-r\xi)$ on $4M^2<r\le4.5M^2$, and $K_{l\alpha}$ as there. Endpoint replacement costs $O(JM^2L)$; $\|P\|_2\le\sqrt{2X}$, $\|B\|_2\ll ML$. Assign a unique reduced approximant $a'/q$ to each $\xi$, independently of $l$, with $q\le100M$, $|\beta|=|\xi-a'/q|\le1/(100Mq)$. As in B103, the completion error $O(\sqrt q\, L)$ summed against $|PB|$ costs $\ll XM L^2 J\sqrt{M/X}$, a power saving.

Group the remaining nearest modes dyadically by
$$
 q\asymp Q,\qquad T=1+M^2|\beta|\asymp U,\qquad
 \max(qT,M\|ql\alpha\|)\asymp R .
$$
Here $QU\ll R\ll M$. The mode is $O(M/\sqrt R)$: use B103's second-difference estimate if $M\|ql\alpha\|\le10qT$, and the first-difference estimate $O(\sqrt q/\|ql\alpha\|)$ otherwise. For a fixed group let
$$
 N_q=\#\{1\le l\le J:\ \|ql\alpha\|\le 2R/M\}
$$
using the lower dyadic endpoint for $R$. This counts a superset of needed twists. Choose a small fixed $\epsilon>0$ with $X^\epsilon J^2 M/X$ power small.

**Ordinary multiplicity.** Where $N_q\le X^\epsilon JR/M$, use Cauchy on $(l,\xi)$. Each $\xi$ sees at most this many copies of $|B|^2$ because the approximant is fixed. The $|P(l\alpha+\xi)|^2$ integral summed over twists is $\ll JX$. Thus the square of this contribution divided by $(XM)^2$ is
$$
     \ll L^2\,(X^\epsilon JR/M)\,J M^2/(RX)
       =L^2X^\epsilon J^2M/X .
$$

**Large multiplicity.** Otherwise $2R/M\le2X^{-\epsilon}$. The points $(l,h)$ counted by $N_q$, with $h$ the nearest integer to $ql\alpha$, are collinear with the origin. Indeed divide $(l,ql\alpha-h)$ by $(J,2R/M)$ coordinatewise. The new lattice has determinant $M/(2JR)$, and the points are in $[0,1]\times[-1,1]$. If two vectors are independent, triangulate their convex hull together with the origin and **all** the other points, using every point as a vertex. There are at least $N_q-1$ triangles, each of area at least half the determinant. This forces $N_q\ll JR/M$, impossible. A single point already lies on a line.

Write the points as $(s l_0,s h_0)$ for $1\le s\le N_q$ with $(l_0,h_0)$ primitive, $l_0>0$: all smaller positive multiples remain in the rectangle. Split further by $N_q\asymp N$ and $|ql_0\alpha-h_0|\asymp E$. Then
$$
 l_0\le J/N,\qquad E\le 2R/(MN),\qquad
 \#\{q\text{ in this subgroup}\}\ll_c X^{o(1)} Q J E/N .              \tag{1}
$$
Indeed positive products $ql_0\le 2QJ/N$ are separated after rotation from one another **and zero** by $\gg_c N/(QJ)$, and the divisor bound controls multiplicities. In particular only logarithmically many dyadic scales of $E$ occur.

For fixed $q$ the shifted samples $a'/q+s l_0\alpha$ with $a'\bmod q$ and $1\le s\le N_q$ are separated modulo one by $\gg E/Q$. To see this, multiply by $q$; the shifts from integers are $s(ql_0\alpha-h_0)$ of magnitude $\le 2R/M=o(1)$. Equal $s$ use the original spacing. Applying the [large sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=1) at each common $\beta$ and integrating gives
$$
 \sum_{l\ \text{counted}}\int_{\xi\ \text{assigned to }q,\ T\asymp U}
     |P(l\alpha+\xi)|^2\,d\xi
 \ll (U/M^2)X(X+Q/E).
$$
For this subgroup sum over $q$ with Cauchy **before** losing disjointness of the assigned sets for $B$. Equivalently first bound each $q$ by
$O((M/\sqrt R)\sqrt N\|B1_{\text{assigned to }q}\|_2
  \sqrt{(U/M^2)X(X+Q/E)})$
and then apply Cauchy in $q$. By (1), the squared contribution divided by $(XM)^2$ is
$$
 \ll X^{o(1)} \frac{U}{R}\,N\frac{QJE}{N}\left(1+\frac Q{XE}\right)
 \ll X^{o(1)}(JE+QJ/X)
 \ll X^{o(1)}(X^{-\epsilon}+MJ/X).
$$
Here $N\gg X^\epsilon JR/M$. This pays even the smallest spacing. Summing logarithmically many groups proves (A).

Use (A) with the full output of B106, absorbing fixed constants. Its restoration of $(n+k^2,n+1)=1$ is pointwise, and the Fourier coefficients and denominator estimates of B105 apply unchanged. This proves the claim. Also B105's second-moment rounding $X^{.4+j+o(1)}=o(X\Delta)$ still fits, giving $\gg X\Delta$ distinct starts with negative loss and $\gg M/L^2$ genuine pairs each in every such slice. That conclusion remains about many starts in the slice, not its center.

## B2. Fixed-class equidistribution for the small-prime part at exponent .07

The small-prime part can be lifted to all reduced classes **without** assuming that Li's ordinary count is a progression count. Here is the exact part paid. Fix $q$, $\delta>0$, $H=\lfloor X^{.07}\rfloor$, $L=\log X$, $\lambda=H/(2X)$ and a fixed smooth $w$ supported inside $(0,1)$. Take $P=X^a$, $\delta\le a\le.14$, $M=X/P$, any interval of primes in $[P,2P]$ and any $|b_m|\le\tau_j(m)L^j$ for $m\asymp M$ with fixed $j$ ($\tau_j$ counts ordered factorizations into $j$ factors). For each fixed $A>0$, except on $O(X L^{-A})$ integer starts $X<n\le2X$, simultaneously in all units $r\bmod q$,
$$
 \frac1{\lambda n}\sum_{p,m} b_m w\!\left(\frac{pm/n-1}{\lambda}\right)
 \left(\mathbf1_{pm\equiv r\bmod q}-\frac{\mathbf1_{(pm,q)=1}}{\varphi(q)}\right)
      \ll L^{-A}.                                                     \tag{B}
$$
The constants can depend on the fixed data, and the exceptional set on the chosen coefficients. This does **not** count primes themselves: each represented integer has the displayed small factor. In particular an uncontrolled residual from a sieve cannot be assigned the same class distribution for free.

### A character mean using one seventh power

For nonprincipal $\chi\bmod q$ write
$$
 U(t)=\sum_p\chi(p)p^{-1-it},\qquad V(t)=\sum_m b_m\chi(m)m^{-1-it},
 \quad T=X^\theta,\quad \theta=.9301,\quad h=1-\theta .
$$
Then $\sup_{|t|\le T}|U(t)|\ll_B L^{-B}$ for every fixed $B$. Indeed smooth the prime interval on a relative scale $L^{-B-5}$ at each endpoint, at cost $O(L^{-B-5}+1/P)$, and use $\Lambda$ with the reciprocal logarithm in the weight. Powers of exponent at least two cost $P^{-1/2} L^{O(1)}$. In Mellin inversion of $-L'/L$ for $\chi$, start at $1+1/L$, truncate the Mellin shift at height $X$ by integration by parts, then move to $1-c_q L^{-2/3}(\log L)^{-1/3}$ by [Khale, Theorem 1.1](https://arxiv.org/pdf/2210.06457#page=1) and the fixed bounded-height gap, with $c_q$ small. The log derivative there and to the right is log-bounded by the local partial-fraction formula (the $O_q(L)$ nearby zeros stay at least the same order of distance away); the Mellin weight costs only fixed log powers times $P^{-c_q L^{-2/3}(\log L)^{-1/3}}$ on the new line. There is no pole for nonprincipal characters. This gives the claim even at low height.

We show $\int_{-T}^T|UV|^2dt\ll_B L^{-B}$. For $a\le h$, use the ordinary mean value for $V$ and the preceding supremum. Otherwise sort into dyadic sizes $|U|\asymp X^{-u}, |V|\asymp X^{-v}$ down to $X^{-2}$, below which the contribution is negligible. The measure in such a bin is at most fixed log powers times
$$
  \min\{X^{2v+a-h},\ X^{14u+(\theta-7a)_+},\
              X^{2v}+X^{\theta-2(1-a)+6v}\}.                           \tag{2}
$$
The first two are mean values of $V$ and $U^7$; coefficient square sums after removing the inverse lengths cost only fixed divisor moments. For the third, a one-separated subset of size $R$ in a time interval of length $Y$ satisfies
$$
 R X^{-2v}\ll L^{O(1)}(1+R\sqrt Y/M).
$$
In fact apply the Gram matrix bound to vectors $m^{-it}/\sqrt M$. At difference $s\ge1$ the normalized inner product is $\ll1/s+\sqrt s/M$: use the first derivative test for $s<cM$ and the second derivative test beyond. Summing absolute entries by rows gives the inequality. Subdivide at $Y=M^2 X^{-4v} L^{-C}$ with $C$ sufficiently large to absorb the last term. Then $R\ll L^{O(1)}X^{2v}$ per piece; the measure is at most twice a maximal separated count. If $Y<1$ the claimed full bound also follows trivially. This proves (2) without replacing log losses by $X^{o(1)}$.

After multiplying by $X^{-2u-2v}$, the first or second entry saves $X^{-.0001}$ unless
$$
 2u<a-h+.0001,\qquad 2v<12u+(\theta-7a)_++ .0001.
$$
Under both inequalities the last entry costs $X^{-2u}$ plus a term of exponent at most
$$
 \theta-2+2a+11(a-h)+2(\theta-7a)_++ .0013<-.017 .
$$
Check the two linear pieces at $a=h,.14$. The remaining $X^{-2u}$ saves arbitrary log powers by the supremum. This proves the integral bound.

Finally use Mellin inversion of $w((y-1)/\lambda)$ on real part 1. After division by $\lambda n$ the multiplier of $n^{it}U(t)V(t)$ is $O_C((1+\lambda |t|)^{-C})$, so the tail past $T$ is negligible. Plancherel in $\log n$ gives mean square $\ll_B L^{-B}$ for real starts. Moving a start by at most one changes the normalized sum by $O(X^{o(1)}/H)$ by smoothness, support and the divisor bound. Chebyshev with large $B$ and orthogonality over the finitely many characters prove (B). This directly covers polylogarithmically many choices of factor boxes by a union bound.

**Mutual checks.** B2 checked B1's nearest modes, determinant and primitive multiples, spacing of the shifted samples, disjointness of the assigned arcs, power margins and second-moment rounding. B1 checked B2's fixed-modulus zero-free input, Gram inequality, seventh power, both linear exponent ranges and the Mellin transfer back to integer starts. Joint signoff: sun_r20_b1, sun_r20_b2.
