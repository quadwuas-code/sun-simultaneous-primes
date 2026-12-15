# A141: Transverse two-value correlations and a mixed-length linear replacement

## A1. A one-sided two-value test on transverse rotations

Use exactly [A140 (1)](pass-140.md)'s dyads, annuli and $\tau=.0005$ norm floors, [A139](pass-139.md)'s $h$ with both original linear floors and the [A125](pass-125.md) square box. In **either** orientation let $U=D$, $V=Y/D$, or interchange them and transpose $M$. Call the two vertex sets $\mathcal A,\mathcal B$ in the chosen orientation. For a row pair put
$$
 C(a,a')=\frac{L^3}V\sum_{b\in\mathcal B} M(a,b)M(a',b),\quad
 \mathcal I F=\frac{L^2}{U^2}\sum_{a,a'\in\mathcal A}F(a,a').
$$
Then the requested cancellation is **equivalent** to the following each-orientation test (it suffices to choose one):
$$
 \boxed{\qquad \sum_D \mathcal I\, C_+=o(L),\qquad C_+=\max(C,0).\qquad} \tag{1}
$$
One may further restrict (1) to pairs with
$$
 \gcd(N(a),N(a'))=1,\quad
  1\le d=\gcd(|\Re(a-a')|,|\Im(a-a')|)\le T,\qquad
 |\Im(\bar a a')|\ge U/T
$$
provided one proves it for **every fixed** $T>1$. In particular failure forces, at $\gg L$ scales on a subsequence, $\gg U^2/L^2$ such pairs with $C\gg1$ for **one fixed** $T$, in both orientations. The implicit thresholds need not be numerically useful. The inner signed sum now uses just two linear values on one common Gaussian argument; its required upper is open.

### Sign and integrability

We have $\mathcal I C^2=\widetilde B_D$, $\mathcal I1\ll1$, and $\mathcal I C\ge0$ since the unnormalized last sum is a sum of squares over $b$. Uniformly,
$$
                     \mathcal I |C|^3\ll1 .
$$
Indeed replace the six edge weights by their $\sigma=.042$ rough indicators and apply A139's upper square with five norm variables and the six edges of the complete two-by-three graph. The joint local exclusion is $(5(1+\chi_4(p))+6)/p+O(1/p^2)$ by exactly the shared-vertex intersections there. Its numerator is at most 16, below the same mean-log budget 20. The shortest coordinate length is $\gg Y^{.12}$. Thus the count is $\ll U^2 V^3/L^{11}$, paying the normalization. Consequently
$$
 \mathcal I C_+\ll \widetilde B_D^{1/2},
 \qquad \widetilde B_D^2
 \le (\mathcal I|C|^3)(\mathcal I|C|)\ll\mathcal I C_+ .
$$
Cauchy over $O(L)$ scales proves the equivalence. If the trace is bounded below by a positive constant, $\mathcal I C_+$ is too, and $\mathcal I1_{C>c}$ is bounded below for a sufficiently small constant $c>0$ by Cauchy. This argument uses positivity of the whole Gram sum, not positivity of each entry.

### Fixed-cost omissions only

* Common norm primes are $\ge Y^\tau$. For $p\ll U$ a disk of squared radius $O(U)$ contains $O(U/p)$ points with $p\mid N(a)$: for split primes use the two rotated sublattices of mesh $\sqrt p$, for inert primes the mesh $p$, excluding zero. Summing the squared bound gives $\mathcal I$-mass $O(L^2Y^{-\tau})$.
* For $a\ne a'$ and $d>Y^{.001}$, summing $O(U^2/j^2)$ pairs congruent modulo $j$ through $O(\sqrt U)$ costs $O(L^2Y^{-.001})$ in this mass. For $T<j\le Y^{.001}$ impose $a\equiv a'\bmod j$ and omit primes dividing $j$ from the two-norm upper square. The density factor $j^{-2}$ is exact on complete periods by CRT, the new side error uses $jY^{.0008}\ll Y^{.0018}$, and the missing product costs $O_\epsilon(j^\epsilon)$ by $\prod_{p\mid j,p>p_0}(1+O(1/p))\ll_\epsilon j^\epsilon$. Thus these pairs together cost $O(T^{-1/2})$ taking $\epsilon=1/2$.
* The determinant strip on scaling both rows by $\sqrt U$ has four-dimensional volume $O(1/T)$ since both radii are bounded away from zero. For each fixed $T$ cover it by finitely many axis-parallel boxes of total volume $O(1/T)$ in these coordinates. A139's two-norm sieve on each gives total mass $O(1/T)+o_T(1)$, with the sieve main bound proportional to volume. This includes the diagonal.

Cauchy with $\mathcal I C^2\ll1$ makes the omitted contribution to the positive test arbitrarily small as $T$ grows, uniformly in the limiting dyadic average. On retained rows there is even a **pointwise** $|C|\ll_T1$: apply A139's upper square in $b$ alone. At sufficiently large $p<Y^{.000001}$ the two rows are units and distinct modulo $p$. On $ab=-r^2+ir$ the other edge for $a'/a=c+ie\bmod p$ vanishes only at roots of
$$
              e^2 r^4-2ce r^3+(c^2-c)r^2-er,
$$
a nonzero polynomial because the ratio is a unit other than one. Each edge meets the norm zero in boundedly many points too, giving exclusion $(1+\chi_4(p)+2)/p+O(1/p^2)$. This bounds the absolute count, not the sign.

Unlike [C140 (143)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/555ce31abf2d0330100c87fef42d7887797da1d2/research/factor-geometry/pass-140.md)'s short-minus-long comparison, no translates of different windows were subtracted. [B140 (A)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b57b3074e0d91f02ae7d5929c71eb6ebf3f0c3c8/research/pointwise-sieve/pass-140.md)'s arbitrary logarithmic deletion cannot be used on these square starts.

## A2. A mixed-length Type II estimate without an $X/K$ loss

Put $L=\log X$, $K=X^\theta$, $\theta=.99995$, $R=X/K$, $P=n+k$, $Q=n+k^2$. Use the normalized wheel $C_z(P)=\prod_{\ell\le z,\ \ell\ {\rm prime}}1_{\ell\nmid P}/(1-1/\ell)$ at $z=L^B$. For each fixed $\epsilon,J>0$ and divisor-power bounds, for **every sufficiently large fixed** $B$ in terms of these data,
$$
 \boxed{\left|\sum_{X<n\le 2X} f(n)\sum_{k\in I}
 (\Theta(P)-C_z(P))\sum_{d\sim D,\ d\mid Q}\beta_d\alpha_{Q/d}\right|
 \ll X K L^{-J},\qquad X^\epsilon\le D\le K X^{-\epsilon}.}           \tag{2}
$$
Here $\Theta$ is the genuine log-prime weight, $|f|\le1$, both coefficient sequences have the fixed divisor-power bounds and $I$ is any interval in $[K,2K]$. This uses a short-interval prime preprint. It does **not** invoke the global norm at a power loss, or evaluate the twisted square model.

### Widen one lattice coordinate, shorten the other

Use [B132](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5945a57a07d43c82fdfa811052f58ec763d48e7c/research/pointwise-sieve/pass-132.md) and [A136](pass-136.md) with “large” meaning $\ge L^{-O(1)}$, on assuming the left of (2) exceeds $XK L^{-J}$. All exponents in this implication are independent of $B$: the wheel costs $\ll L$ eventually. Normalize $g=1_{X<P\le3X}(\Theta-C_z)/(4L)$. Divisor truncation works on scale $XK$ since each $Q\asymp K^2$ occurs $O(R)$ times. Cauchy on $m\ll K^2/D$ gives a large correlation on a large proportion of $p,q\sim D$, now normalized by
$$
  XM=X^2/D,\qquad M=X/D,\qquad N=K/D.
$$
Indeed the squared lower divided by the cofactor length and $D^2$ has this scale up to logs. With $n_1=pm-k^2$, $n_2=qm-l^2$, $\rho=\sqrt{q/p}$, $t=\sqrt{pq}$, the enlarged domain $|n_i|\le10X$ allows $|l-\rho k|\ll R$, hence $O(K R M)=O(XM)$ triples. Retain $\tau(q)\le L^{O(1)}$ as there.

For all eight actions of A136 take $\lambda=L^{-C}$ sufficiently small and use
$$
 U=\{(a,s)\in\mathbb Z^2: |pa|\le\lambda K,\ |ta-s|\le\lambda R\}.
$$
The first shifts change $k,l$ by $pa,s$; the last six by $b,qv$ for $(v,b)\in U$. The strip errors are $O(\lambda KR+\lambda^2 R^2)=O(\lambda X)$ since $R\ll K$, and $|a b-s v|\ll\lambda^2NR=\lambda^2 M$. Thus both starts move by $O(\lambda X)$, both offsets by $O(\lambda K)$. Endpoint costs after normalization are $O(\lambda+1/M+1/K)$, counting $O(R)$ partners for an offset, or $O(\lambda M+1)$ choices of $m$ near a start endpoint. The actions, preserved arguments and six multisets are otherwise identical to A136.

### Keep just one short direction at the last pair

After the six differences use B132's interval Fourier expansion in $y=n_2$. The multiplicity of $k$ at fixed $l$ costs $O(R)$ in the coefficient envelope, **already in** $XM=KRM$. After dividing this out, splitting $l=j+qt,\ y=u+qz'$ with $u\equiv-j^2\bmod q$ gives normalized sums of the form
$$
 \frac1{MN}\sum_{z',t} F(z') V(t)\,G(a+q(z'+t)),\qquad a\equiv j-j^2\bmod q .
$$
Here $G$ is the sixfold difference of $\bar g$, the carry goes in $z'$, and $F,V$ are bounded by one, supported on intervals of lengths $O(M),O(N)$. Use one common interval of $O(N)$ for $t$. Cauchy first in $z'$, extending the square sum over all $z'$, then in the two $t$ indices bounds the **fourth** power by a constant times
$$
 \mathbb E_{h=t-t'}\left|\frac1M\sum_i\Delta_{qh}G(a+qi)\right|^2.
$$
Inside the sum average a common translation $i\mapsto i+v$, $v\in[\,\lceil M\rceil\,]$. Cauchy in $i$ costs $O(M)$ terms by the support of $G$. Opening gives the second, long triangular difference. Average over $j$ and earlier shifts, using B132's $\sum_a m_q(a)^2\le2q\tau(q)$ collision bound and Cauchy to pass to uniform $a$ (the displayed quantities are nonnegative and bounded). Thus we have a large average integer box power normalized by $X$, with six A136 directions and $q[\,\lceil M\rceil\,]$, $q[\,\lceil 10N\rceil\,]$. The latter interval can be used from the outset for $t$ by zero padding. No factor $M/N$ was spent.

### Concatenate at the two different scales

The lattice basis in coordinates $(pa/(\lambda K),(ta-s)/(\lambda R))$ now has reciprocal lengths $M_1M_2\asymp\lambda^2 M$ and $M_2\gg\lambda\min(N,R)$ **for every pair**. Indeed $(0,1)$ and $(1,\operatorname{round}t)$ are independent with scaled lengths $\ll\lambda^{-1}(1/N+1/R)$; the reduced basis has angle bounded below. Hence A136's exact determinant proof and two spacing steps apply unchanged, with some fixed $c_*>0$ depending also on $1-\theta$. For the two progression directions use geometric summation and the second spacing step with $M,N$ respectively. For each direction $S$ of scale $T=X$ (seven cases) or $T=K$ (the last), its averaged squared Fourier coefficient $A_S(\xi)$ on the circle therefore satisfies
$$
 A_S(\xi)\ge\delta\ge X^{-c_*}\ \Longrightarrow\
 \|j\xi\|\le H/T\quad(1\le j\le H),\qquad H=(2/(\lambda\delta))^{O(1)}.
$$
The measure is $\ll H^2/T$. Consequently $\int_0^1 A_S(\xi)^{2^t}d\xi\ll L^{O(1)}/T$ for fixed sufficiently large $t$ by dyadic summation.

Apply [Kravitz-Kuca-Leng, Proposition 6.2](https://arxiv.org/pdf/2407.08636v3#page=43) $t$ times **on the integers** with ambient support $[1,3X]$ of bounded tripling. As in [B134](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/08175ecc27d7f51e1408881984695afcbe5a2234/research/pointwise-sieve/pass-134.md) each final direction is a signed sum of $2^t$ independent draws of one original type. The integral bounds the expected maximum atom of its difference law by Fourier inversion. By Markov and a union bound retain a large box with all atoms $\ll L^{O(1)}/T$, each law supported on $[-O_t(T),O_t(T)]$. For this tuple dominate the laws by uniform intervals after taking the absolute value of the base sum.

### Localize the resulting ordinary cubes

If there are $d$ final directions, partition each shift interval and the base interval into integer blocks of length $\lfloor K\rfloor$, padding the endpoints by zero. A large normalized average forces one such product of blocks with large mean absolute base average (the total padded volume is comparable). Cauchy over the shifts, opening the squared base average, gives a $(d+1)$-cube with two independent base variables $x,x'$ and the same $d$ shifts. Translate the block origins away: each corner now reads a translate of $g$ on an interval of length $O_d(K)$; the new difference variable is $x'-x$. Embed the **local** variables in a cyclic group of order $\lceil100(d+2)K\rceil$ with each corner function restricted to $[-(d+2)K,(d+2)K]$ before reduction. Expand the interval cuts on $x,x'$ and the shifts in Fourier series there, costing $O_d(L^{d+2})$. Every resulting linear phase can be assigned to the base and singleton corners. By Gowers-Cauchy-Schwarz some translated corner has large $U^{d+1}$ norm. There is no wrap in lifting its supported cubes (each two-face relation lifts), and linear modulations preserve this norm.

This contradicts [Teräväinen, Theorem 1.1, v2](https://arxiv.org/pdf/2610.03707v2#page=2). Indeed cover the nonzero part of any such translated corner by a physical interval of length $O_d(K)$, at least $K$, starting at $\asymp X$. Apply the theorem on that interval, costing another $O(L)$ by Fourier expansion if cutting back to the support. The bound for $\Lambda$ minus the Siegel model is $\ll z^{-2^{-(d+1)-2}}+\exp(-L^c)$ for some fixed $c>0$. At $z=L^B$ a possible exceptional conductor is $\le L^B$; Siegel's ineffective lower gives $1-\beta\gg_B L^{-1/2}$, so the correction is negligible. Prime powers cost a power by their $O(\sqrt X L)$ support. Choose $B$ after the fixed box and logarithmic losses. This proves (2). The small divisors, square comparison with shifts $>K$ and final prime restoration remain separate.

**Mutual checks.** A2 checked the six-edge moment, sign recovery, geometric omissions and local quartic. A1 checked the cofactor normalization, two-length Cauchy step, integer concatenation, local cube lifting and order of the wheel choice. Signed: sun_r27_a1 and sun_r27_a2.

**Milestone 50/100 (+0).** The square-grid sign bound is open. Type II now fits the shorter offset scale as an internal deduction with a preprint input. This is not yet the asymptotic, nor a result for every start.
