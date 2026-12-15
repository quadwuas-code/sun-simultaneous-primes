# B045: Cross the half-product in the reverse direction; a full strip in the forward direction

**45/100 (+0).** B1 uses a second switch to remove all unbalanced triples from the reverse lower bound. B2 adapts a prime-modulus fourth-moment bound to every squarefree modulus, extending the controlled signed region of the forward calculation. Both seats checked both parts. These are pooled results on different populations; neither resolves simultaneous primality.

## B1. Reverse triples with every pair beyond the square root

Use [B044](pass-044.md)'s full high half $Y<n\le2Y,\ n/2<k\le n$, $Q=n+k^2$, $p=n+k$. A positive proportion of distinct $n$ each have $\gg Y/\log^2Y$ rows with $Q$ **prime**, $p$ squarefree, $P^-(p)\ge Y^{.10}$, $\Omega(p)\le3$ and, at exactly three factors,
$$
 P^+(p)\le Y^{.46},\qquad
 \text{every pair of prime factors has product }>Y^{.54}.
$$
The second condition follows from the first since $p>Y$. This improves the earlier $.38$ pair cutoff. It is not a two-factor theorem.

### Credit

Write $c=.10$, $y=.23$. Use [B042](pass-042.md)'s $\Theta(Q)$ population with normalizer $Z=T_1\bar V(Y^c)$ and [B036](pass-036.md)'s $g,\bar V$. On the squarefree $Y^c$-rough $p$ parent count prime factors through $Y^y$ by $N$. As in B044 the normalized mass with weight $(1-N/2)_+$ is bounded below using the untruncated weight and [B032](pass-032.md):
$$
 1-H_{3990}-\sum_{[l,r]}\frac{r-l}{2l}
   (1+U_{\lfloor1000(.399-r)/c\rfloor})-o(1)
 =.3508539230\ldots-o(1)
$$
on 10,000 equal cells of $[c,y]$. Five or more factors force $N\ge2$ since $c+4y>1$. To leave just the stated rows it suffices to subtract the following four shapes at **half price apiece**:

* $p=q_1q_2q_3$, $q_1\ge Y^a$, $q_2>Y^y$, $q_3>Y^{.46}$;
* $p=q_1q_2q_3q_4$, $q_1\ge Y^a$, $q_2>Y^y$.

Use increasing primes, and for each line use both $a=c$ and $a=y$, taking the lower bound strict at $a=y$. The two copies charge a row with no marked factor twice and one with one marked factor once.

### An integer switch for these shapes

For each shape temporarily drop primality of $Q$. Write $S_d$ for the count with $d\mid Q$. Then for each fixed $A,C>0$,
$$
 \sum_{d\le Y^{.999}}^{\rm squarefree}\tau(d)^C|S_d-g(d)S_1|\ll_{A,C}Y^2/\log^AY .
$$
Indeed at fixed $p$ the $k$ interval is $p/3<k\le p/2$ intersected with $p-2Y\le k<p-Y$. Its length $J(p)$ is piecewise linear of total variation $O(Y)$. Counting roots gives $J(p)K_{d,0}(p)/d+O(\tau(d))$ with the kernel of [B043](pass-043.md); rounding summed over all $p,d$ costs $Y^{1.999+o(1)}$. Even $d$ give zero. For odd $d$ apply B043's arithmetic-mode proof with coefficients $J(p)/Y$ restricted to the given shape. The larger-conductor estimates there only need bounded coefficients on $p\asymp Y$, not primality. For $e$ below a fixed log power all the factors are units. Fix all but the largest prime and use Siegel–Walfisz on its interval with partial summation against $J(p)/Y$; the largest prime has power size. Multiplication by the fixed factors permutes the unit classes, giving the same $\mu(e)/\varphi(e)$ mean. The errors sum with only bounded reciprocal mass of the fixed primes by Mertens. This proves the estimate with arbitrary log savings.

For these integer rows $S_1\sim M_j(a)\,3Y^2/(4\log Y)$, $j=3,4$. Here the exponents have positive lower bounds, the final prime has exponent $1$ minus the sum of the others up to $O(1/\log Y)$, and the area $\int J(p)\,dp=3Y^2/4$. More explicitly, fix the first $j-1$ primes of product $m$. Off a fixed small neighborhood of the ordering and threshold boundaries, partial summation of the prime number theorem for the last prime gives main term $\int J(p)\,dp/(m(1-\log_Y m)\log Y)$ on admissible exponent cells and zero off them. Boundary cells cost arbitrarily little by the same upper estimate without those cuts and Mertens on the fixed primes. Thus integrate the reciprocal of the product of all exponents on the ordered simplex in the first $j-1$ variables. Integrating the penultimate exponent gives
$$
 M_3(a)=\int_a^{1/3}\frac1{u(1-u)}\log\frac{w(1-u-v)}{v(1-u-w)}\,du,\quad
 v=\max(y,u),\quad w=\min((1-u)/2,.54-u)
$$
with zero integrand for $w\le v$, and
$$
 M_4(a)=\int_a^{1/4}\int_{\max(y,u)}^{(1-u)/3}
 \frac{\log((1-u-2v)/v)}{uv(1-u-v)}\,dv\,du ,
$$
using zero for empty intervals. Upper bounds in order $M_3(c),M_4(c),M_3(y),M_4(y)$ are $.82923,.07774,.05038,.00093$. For reproduction use mesh $.0001$ in both variables. For the single integral take $u$ at the left endpoint except in the denominator factor $1-u$, where the right is used. The log decreases, as is seen separately for $w=(1-u)/2$ and $w=.54-u$. For the double integral include each full cell with lower-left corner $u\ge a,\ u<1/4,\ v\ge\max(u,y),\ 3v<1-u$; $y$ and the diagonal lie on the mesh or its cell diagonals. Use the lower-left corner except for $1-u-v$ in the denominator at the upper-right.

Finally apply [B036](pass-036.md)'s Selberg upper with radius and cutoff $Y^{.999/2}$, this time sifting $Q$. The normalizer times $\bar V(Y^{.999/2})$ is at least $.56145-o(1)$. Since $\Theta(Q)\le(2+o(1))\log Y$ on the support and $\bar V(Y^{.999/2})/\bar V(Y^c)\to 2c/.999$, the normalized half debit is at most
$$
 \frac{2c}{.56145\cdot.999}\sum_{a\in\{c,y\}}(M_3(a)+M_4(a))+o(1)<.3418
$$
eventually. This leaves more than $.009Z$ in actual $\Theta(Q)$ mass. Use B044's per-input upper and second-moment transfer unchanged to obtain the asserted positive proportion. No actual distribution on the shapes at a fixed input has been assumed.

## B2. A full level above 1 for the prime-linear margin

On [B043](pass-043.md)'s exact smooth support we may replace $\mathcal D$ by **every squarefree $d\le Y^{1.014}$** in its theorem and in [B044](pass-044.md)'s matched signed reduction. In particular the high-high remainder now uses $d>Y^{1.014}$ without any factorization qualifier. This is an unconditional **pooled** result in one orientation, not a pointwise theorem. It does not establish the strict correlation gate.

The new ingredient is a squarefree-modulus adaptation of [Shparlinski–Xiao, §4, especially (4.3)–(4.5)](https://arxiv.org/pdf/2601.10113#page=11). Their modulus is prime. We use their **complete local sum** over each good prime and give the composite amplification and collision accounting here.

Even moduli in B043 remain zero. Its arithmetic-mode proof still applies: the large-sieve bounds for $\chi_e(1-4p)$ allow the slightly longer range and do not require $(p,d)=1$. For the small conductors where unit means are used $p>e$; for larger conductors we bound the actual sum and model separately. For $Y^{.999}<d\le Y^{1.014}$ odd squarefree, it remains to show uniformly for $1\le |h|\le Y^{.0145}$ that
$$
 \sum_{p}\Theta(p)F(p/Y)K_{d,h}(p)\ll Y^{.985+o(1)}. \tag{2}
$$
The remaining nonzero frequencies are negligible by rapid decay. Use all of $\Lambda$, without a coprimality restriction, losing only $Y^{.5+o(1)}$ for powers. Apply the unequal-cutoff version of [B042](pass-042.md) with
$$
 U=Y^{.545},\quad V=Y^{.033},\qquad
 \Lambda=\mu_{\le U}*\log-(\mu_{\le U}*\Lambda_{\le V})*1
                +(\mu_{>U}*1)*\Lambda_{>V}.
$$

### Unbalanced Type II

In the last convolution use groups $m\asymp M\gg Y^{.545}$ and $l\asymp L\gg Y^{.033}$, $ML\asymp Y$, separating the smooth weight as in B043. Cauchy in $m$ reduces the squared normalized bound to the average absolute normalized $m$ correlations over $l,l'$. The diagonal costs $Y^{o(1)}/L$. For $l\ne l'$ additive completion costs, before normalization,
$$
 \ll Y^{o(1)}\sqrt{d\,(d,h)\,(d,l-l')}\,(1+M/d).
$$
At a prime not dividing $h(l-l')$ this follows from the two-root version of B043's distinct-branch curve estimate with arbitrary linear twist. If one slope is zero, one factor is constant and the other has a quadratic Gauss transform. Use trivial bounds at the other primes. Since the average of $\sqrt{(d,l-l')}$ off the diagonal is $Y^{o(1)}$ by summing over divisors of nonzero differences, the squared normalized bound is
$$
 \ll Y^{o(1)}(L^{-1}+Y^{.51425}/M+Y^{.51425}/d)
 \ll Y^{-.03075+o(1)}.
$$

### Balanced Type I: the composite amplification

In the first two convolutions $m\asymp M\ll Y^{.578}$ has arbitrary divisor-bounded coefficients up to logarithms; the $l$ variable of length $N\asymp Y/M$ is unweighted after partial summation. For $M\le Y^{.4}$ [B044](pass-044.md)'s Gauss bound applies with $u=(m,d)$ and $d'=d/u\gg Y^{.599}$, saving more than required. Suppose $Y^{.4}\ll M\ll Y^{.578}$, so $N=o(d)$. Set
$$
 E\asymp Y^{1/3},\qquad D\asymp N/E,\qquad DE\le N,\qquad DM\asymp Y^{2/3}.
$$
For an arbitrary interval of indices $l$ of length $O(N)$ inside $[1,O(N)]$ (allowed to depend on $m$), average the translation $l=n+aj$ over $1\le a\le D$, $(a,d)=1$, $E<j\le2E$. There are $DY^{-o(1)}$ such $a$ by inclusion-exclusion. The new $n$ runs over a fixed interval of length $O(N)$. For each $a,m,n$ the cut on $j$ is an interval; expand it in finite Fourier series modulo an integer $\asymp E$ larger than $2E$. As in B041, summing the uniform coefficient bounds costs $O(\log Y)$. At each frequency we may thus estimate sums of absolute values of
$$
 \sum_{E<j\le2E}\eta_j K_{d,h}(s(r+j)),\qquad
 s=am,\quad r=n/a\bmod d
$$
with unit phases $\eta_j$ independent of $a,m,n$. Each $(s,r)$ has multiplicity $Y^{o(1)}$ because $s$ is an **integer** with only divisor-many splittings and the interval for $n$ is shorter than $d$. Hölder therefore bounds the fourth power of the Type I sum divided by $(MN)^4$ by
$$
 \frac{Y^{o(1)}}{DMN E^4}\sum_{s\ll DM}\sum_{r\bmod d}
 \left|\sum_{E<j\le2E}\eta_j K_{d,h}(s(r+j))\right|^4 . \tag{3}
$$

Expand the fourth moment. The $O(E^2)$ quadruples with no singleton as integers cost $Y^{o(1)}DM\,d E^2$. In any other quadruple fix a singleton, say $j_1$. Complete the $s$ interval by Fourier expansion. At a prime $t\mid d$ not dividing $h$ and at which the four shifts are not paired, the complete two-variable transform costs $O(t)$ for **every** $s$-frequency: this is the local calculation in Shparlinski–Xiao §4.2 before the logarithmic completion loss. Indeed $x=2a_0-1$ turns $a_0(a_0-1)=-s(r+j)$ into $x^2=1-4s(r+j)$, and the CRT twist on $x$ is a unit. The other primes cost $O(t^2)$. Thus the completed estimate per tuple, including the interval loss, is
$$
 \ll Y^{o(1)} d\, (d,h)\left(d,\prod_{i=2}^4(j_i-j_1)\right).
$$
The last gcd has sum $\ll Y^{o(1)} E^4$ over such tuples: for any divisor of $d$ contributing to the gcd, assign each of its primes to one of the three nonzero differences it divides. For resulting factors $u_i$ we have $u_i\ll E$ and at most $O(E/u_i)$ choices for each $j_i$ once $j_1$ is fixed. Their product cancels the divisor weight; the number of assignments over all divisors is $Y^{o(1)}$. This is why using an integer singleton matters.

Substitution in (3) gives
$$
 \ll Y^{o(1)}\left(\frac d{N E^2}+
                   \frac{d(d,h)}{DMN}\right)
 \ll Y^{-.06016+o(1)}
$$
since $N\gg Y^{.422}$. Taking fourth roots and combining with Type II proves (2). The saving $.015$ pays the full $.0145$ frequency exponent. No assumption that a large divisor of $d$ lies in a convenient range remains.

Finally [B044](pass-044.md)'s matching model still works: the normalized nonzero-mode bound there uses $\sqrt{d'|h|}/L\ll Y^{.51425-.601}$ and $d'\ge Y^{.600}$; a factor at 2 costs only an absolute constant. Hence the full newly controlled strip cancels in its signed formula. The unreduced part still includes both variables near their full sizes, and positivity yields only the nonstrict $-1$ endpoint.
