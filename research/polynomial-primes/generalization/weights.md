# Sparse shift sets and simultaneous primes in moving quadratic families

**Research draft for independent verification.** The analytic inputs are [Grimmelt, Merikoski, Pandey and Pascadi, v1, Definition 1 and Propositions 2.2–2.4](https://arxiv.org/pdf/2610.41356v1#page=5) (GMPP). This note uses **2.3 in addition to the two inputs of the earlier draft**. I checked the statements and parameter ranges. A proof of the inputs is outside this note. The two common-variable conclusions below are elementary consequences of the one-polynomial information.

## 1. Three claims with precise quantifiers

Write $L=\log X$, fix $b\in\{0,1\}$, let $t$ be an integer in $[cX,CX]$ for fixed $0<c<C$, and set
$$
 Q_t(k)=k^2+bk+t,\qquad h=\begin{cases}t& b=0,\\4t-1& b=1.\end{cases}
$$
For $b=1$ require $t$ odd. Even $t$ gives a fixed divisor 2. Set $z=X^{1/8}$ and
$$
 S_t=2^b\prod_{2<\ell\le z}\left(1-\frac{\chi_\ell(h)}{\ell-1}\right),
 \qquad \chi_s(h)=\left(\frac{-h}{s}\right).
$$
Products indexed by $\ell$ are over primes, and the symbol is Jacobi on odd squarefree indices. This is the local product through $z$ for the polynomial $Q_t$, with $\rho_t(\ell)$ denoting its number of roots modulo $\ell$. Its local factors are $(1-\rho_t(\ell)/\ell)/(1-1/\ell)$. In particular $L^{-1}\ll S_t\ll L$ uniformly by Mertens.

**A. Arbitrary sets of shifts and adaptive intervals.** For each fixed $A,B>0$, all but $O_{A,B}(X/L^A)$ eligible shifts satisfy, simultaneously for **every** interval $I\subset[aX,a'X]$ with fixed $0<a<a'$ and $|I|\ge X/L^B$,
$$
 \#\{k\in I:Q_t(k)\text{ prime}\}=(1+o(1))\,\frac{|I| S_t}{2L}. \tag{1}
$$
The same exceptional-set conclusion holds for the [symmetric factor tests of the earlier draft](../audit/critical-scale.tex), using the fixed cutoff $X^{1/8}$, with $1+o(1)$ replaced by $\mathcal H(\Phi)+o(1)$ for each fixed test. Here $\mathcal H$ is the simplex integral with density $1/(j!\prod_i s_i)$ on $s_i\ge1/16$, $\sum s_i=1$, including the prime atom of mass 1. The shifts in the exceptional set may depend on the test.

Consequently every subset of eligible shifts of size at least $X/L^D$ inherits convergence of the normalized counts in every fixed finite absolute moment, even with the supremum over $I$ taken first. Indeed the normalized count is $O_\Phi(L^2)$ everywhere, so choose $A>D+2m$ for moment $m$. These statements allow simultaneous applications to polynomially many in $L$ shifts per base point when the multiplicities of each shift under the base maps are suitably bounded. They do not permit an arbitrary sign depending jointly on $t$ and $k$.

**B. Several quadratic polynomials at one input.** Fix an integer $r\ge2$. For every good $t$ from (1), with the negligible extra exceptions specified below, put $\lambda_t=S_t/(2L)$. For
$$
 C_r/\lambda_t\le H\le |I|/4
$$
and every interval as in (1), a positive proportion of all integer tuples $0=d_1<d_2<\cdots<d_r\le H$ satisfy
$$
 \#\{k:\ k+d_i\in I,\ Q_t(k+d_i)\text{ prime for every }i\}
   \asymp |I|\lambda_t^r. \tag{2}
$$
The proportion and comparison constants can depend on the fixed parameters. Thus the perturbations can be on the scale of the mean spacing between successful inputs. Each counted $k$ works for all polynomials
$k^2+(2d_i+b)k+t+d_i^2+bd_i$. The tuple can vary with $X,t,I$. In particular (2) says nothing about a specified pair such as $d_2=2$.

**C. Several nearby prime constants at one input.** For either $b$, fix $r\ge2$ and $C_r$ sufficiently large. For $C_r L^2\le H\le X/4$ there are
$$
 \gg_r X H^{r-1}/L^r \tag{3}
$$
tuples of primes $X\le p_1<\cdots<p_r\le 2X$, $p_r-p_1\le H$, for which
$$
 \#\{X\le k\le2X:\ k^2+bk+p_i\text{ prime for every }i\}
     \asymp_r X/L^r. \tag{4}
$$
The quantity in (3) is of the same order as the total number of prime tuples with this diameter bound. At $H=C_r L^2$ both the input primes $p_i$ and the output primes at every successful $k$ lie in clusters of diameter $O_r(\log^2 X)$. The argument for C already works from an order-of-magnitude lower bound on the original two-variable count.

There is also a robust version. Require all $p_i$ to belong to **any** subset of the primes of $[X,2X]$ of size at least $\alpha X/L$ for fixed $\alpha>0$. Then (3) and (4) hold with constants depending also on $\alpha$, including the minimum allowed constant in $H$. Consequently, for each such $H$, all but at most $\alpha X/L$ primes in the full interval belong to $\gg_{r,\alpha}(H/L)^{r-1}$ different tuples satisfying (4).

## 2. Signed transfer and the local multiplier for A

Let $Y\asymp X^2$, $r_0=2^b k+b$, $m=4^b q=r_0^2+h$. Use a nonnegative smooth $f(r_0^2/Y)$ on $(1/2,1)$ with derivatives bounded by fixed powers of $L$ as in [GMPP §2.1](https://arxiv.org/pdf/2610.41356v1#page=4). Put
$$
 K_f=2^{-b}\sqrt Y\int_0^\infty f(u^2)\,du .
$$
Give each eligible $h$ an arbitrary coefficient $\gamma_h$ of modulus at most 1. With shift limit $H_0\asymp X$ large enough, use the sequences $a_m,b_m$ and kernels $K_s$ of [the earlier draft, §§3–5](../audit/critical-scale.tex). The actual and model sequences on $q$ are $\mathbf1_{q\ {\rm odd}}a_{4^bq}$ and $\mathbf1_{q\ {\rm odd}}b_{4^bq}$. Hold fixed $0<\delta<1/500$, $\eta=\delta/10$, $R=Y^{\eta/100}$, $V=Y^{\delta/4}$, $Z=Y^{1/4-\delta}$ and $U=Y^{1/2-\delta}$. All occurrences of a power saving here allow dependence on fixed $\delta$.

For $b=1$ the three comparisons and their inclusion-exclusion consequences in those sections hold verbatim. The shift support has $h\equiv3\bmod 8$ so even $m$ forces $m\equiv4\bmod 8$. The earlier small-divisor and factorable-divisor comparisons use this support and the [additive large sieve](https://www.renyi.hu/~gharcos/large_sieve.pdf), with no use of primality of the shift parameter. For $b=0$ the odd restriction on a multiple of odd $d$ is the difference of the $d$ and $2d$ progressions. Both the actual root count and completed model have the same main term at the prime 2 since $K_2=0$. For factorable divisors apply Proposition 2.2 twice, placing the extra factor 2 on the first variable for the second progression. The bilinear comparison in either case puts $4^b$ on the unrestricted large variable. Its squarefree small variable lies between $V$ and $VZ$, strictly inside the bounds of Proposition 2.4. The factorable sizes $D_1\le Y^{0.39},D_2\le Y^{0.34}$ have $2.5(0.39)+3(0.34)=1.995$. These applications have exponent slack.

Fix any desired logarithmic saving $M>0$. Choose $W=L^J$ with $J$ sufficiently large in terms of $M$ and fixed parameters. Write $S_t(W)$ for the product defining $S_t$ with endpoint $W$. In the model calculation for ordered prime-factor boxes on $q$, evaluate frequencies through $W$ by Siegel–Walfisz on the final prime as in [the earlier draft §4](../audit/critical-scale.tex), **without** averaging the shift. Higher frequencies through $R$ cost $O_M(Y/L^M)$ in all by the two additive large sieves there, on increasing $J$. At odd $\ell$ the only nontrivial surviving power is the first, with mean $-\chi_\ell(h)/(\ell-1)$. At 2 the sum of the local means is 4 for $b=1$. For $b=0$ it is 1, since for every $j\ge1$ the mean number of roots over odd $q\bmod 2^j$ is the number of roots of the required parity divided by $\varphi(2^j)$, which is 1. The unit-density integral of the smoothed model before local factors is $\sqrt Y\int f(u^2)du /4^b$.

Here is the replacement of a conductor truncation by an Euler product under completely arbitrary shift weights. Put $G_s=\sum_h\gamma_h\chi_s(h)$. For $T\le R$ the reduced Fourier expansion of the Jacobi symbol and the additive large sieve give
$$
 \sum_{s\sim T}^{\rm odd,sf}|G_s|^2\ll(H_0+T^2)H_0\ll X^2 .
$$
Thus for fixed $D_0\ge1$,
$$
 \sum_{s\sim T}^{\rm odd,sf}\frac{D_0^{\omega(s)}}s |G_s|
   \ll X L^{O_{D_0}(1)}T^{-1/2}. \tag{5}
$$
Use Cauchy–Schwarz and $\sum_{s\le 2T}D_0^{2\omega(s)}\ll T(\log(3T))^{O_{D_0}(1)}$, which follows by expanding over squarefree divisors. In replacing each sum to $W/2^i$ by the full expansion over primes through $W$, terms added up to $R$ now have arbitrary logarithmic saving by (5), taking $J$ large. For larger terms use
$$
 \sum_{\substack{s>R,\ s\ {\rm sf}\\P^+(s)\le W}}\frac{D_0^{\omega(s)}}s
 \le R^{-1/\log W}\prod_{\ell\le W}(1+eD_0/\ell)\ll_{M,J,\delta,D_0} L^{-M}.
 \tag{6}
$$
The same estimates cover coefficients $1/\varphi(s)$ by $2^{\omega(s)}/s$.

Consequently, for any fixed ordered box of factor sizes at least $1/20$ in base $Y$, the signed model count is
$$
 \frac{K_f}{\log Y}\big(\mathcal J+o(1)\big)
         \sum_h\gamma_h S_t(W)+O_M(Y/L^M), \tag{7}
$$
where $\mathcal J$ is the ordered simplex mass. For the prime atom take the whole prime range. The $o(1)$ is a common scalar from the last-prime integral, uniform for a fixed list of boxes and the given smoothness bounds. Keeping the integral intact until after summing the multipliers avoids a logarithmic loss here. The factor $2^b$ in $S_t(W)$ comes from the integral and the local factor at 2 together.

Finally, outside $O_A(X/L^A)$ shifts,
$$
 S_t/S_t(W)=1+O(1/L),\qquad
    (\log L)^{-1}\ll_J S_t\ll_J\log L. \tag{8}
$$
Indeed in the logarithm the quadratic remainder beyond $W$ is $O(1/W)$. The mean square of the linear tail over all eligible $t$ is $O(1/W+z^2/X)$ by completing periods for pairs of distinct primes and bounding the diagonal separately. The affine coefficient of $t$ is a unit at odd primes also along the required parity progression. Apply Chebyshev and Mertens, increasing $J$. We use a finite product throughout.


## 3. A uniform estimate for both discarded bands

This is the step that permits sparse shift sets. A band estimate summed over **all** shifts with a fixed $O(\delta)$ loss would not suffice on a set of size $X/L^D$.

For $0\le\gamma_h\le1$ let $E$ count the actual tuples with $P^-(q)\ge Z$ having a prime factor of size in either $[1/4-\delta,1/4+3\delta]$ or $[1/2-\delta,1/2]$ in base $Y$, including the weights $\gamma_h f$. Then
$$
 E\ll (\delta+1/L)\frac{K_f}{L}\sum_h\gamma_h S_t(W)+O_M(Y/L^M). \tag{9}
$$
The implied constant multiplying $\delta+1/L$ is independent of $\delta$. The additive error may depend on it. We give details because the shift weights cannot be allowed to depend on a sieve divisor.

### 3.1. An upper sieve with fixed coefficients

Take $y=Y^{1/1000}$. There are coefficients $|\lambda_d|\le1$ on odd squarefree $d\le y^8$ composed of primes $<y$, depending only on $y$, with
$$
 \mathbf1_{(q,\prod_{2<\ell<y}\ell)=1}\le \sum_{d\mid q}\lambda_d,\qquad
 \sum_d\lambda_d g(d)\ll \prod_{2<\ell<y}(1-g(\ell))
 \tag{10}
$$
simultaneously for multiplicative $g$ with $0\le g(\ell)\le\min(4/\ell,4/5)$. For a proof split the primes into blocks $y^{2^{-j-1}}\le\ell<y^{2^{-j}}$, $j\ge0$, and multiply the inclusion-exclusion polynomials truncated at the even orders $2j+2$. Each polynomial is a nonnegative upper bound by Bonferroni. The support bound follows from $\sum_{j\ge0}(2j+2)2^{-j}=8$. Under independent failures of probabilities $g(\ell)$, each block has total failure mass at most an absolute constant $C_0$ by Mertens, and survival product bounded below by a positive absolute constant. Its additive truncation error is at most $C_0^{2j+3}/(2j+3)!$ by the next Bonferroni bound. The product of relative losses is bounded, proving (10).

### 3.2. Transfer of a smooth divisor weight

Cover the two bands by $O(1+\delta L)$ multiplicative intervals with a smooth nonnegative upper majorant $\psi(j/K)$ on each, supported inside $1<j/K<1.21$. A fixed bump positive on $[1.03,1.14]$ suffices with suitable geometric spacing. Here $K\gg Y^{0.24}$ and $K\ll Y^{1/2}$. Majorize the prime divisor by all squarefree divisors $j\mid q$ in that support. Keep $j$ odd for $b=1$. For $b=0$ we may drop the restriction that $q$ be odd for this upper bound. Apply (10) to $q$.

For fixed $d\mid q$ split $d_1=(d,j)$, $d_2=d/d_1$ and $j=d_1v$. Put $e=2^b$. The resulting sum over the actual sequence for one majorant is
$$
 \sum_{d=d_1d_2}\lambda_d
 \sum_{v,n}\mu^2(edv)\,
     \psi(d_1v/K)\,a_{edvn}. \tag{11}
$$
The outer sum includes all $d$ and their factorizations. Indeed $\mu^2(edv)$ enforces the required squarefreeness and $(j,d_2)=1$. For $b=0$ the divisibility is $jd_2\mid q$. For $b=1$, $m$ even already forces $m=4q$ with $q$ odd on the actual sequence. Hence $2jd_2\mid m$ imposes precisely $jd_2\mid q$. This identity is used before replacing $a_m$ by $b_m$.

Apply [GMPP Proposition 2.3](https://arxiv.org/pdf/2610.41356v1#page=6) with divisor $ed\le2Y^{0.008}$ and smooth scale $M_0=e D K$ for $D\le d_2<1.1D$. The test at $x=edv/M_0$ is $\psi(x/\tau)$ with $\tau=d_2/D\in[1,1.1]$, supported in $[1,2]$. The supremum over $\tau$ is handled by the value at 1 plus the integral of the absolute derivative, each a permissible test in the proposition. Uniformity on this compact smooth family also follows from the uniform boundedness principle on smooth tests supported in a fixed closed subinterval of $(1,2)$, after reducing the fixed power saving slightly. Indeed the normalized linear maps into the finite $\ell^1$ spaces indexed by the divisors are pointwise bounded by the proposition. There are only $O(L)$ scales and $Y^{o(1)}$ decompositions per divisor. Since $M_0\ll Y^{0.508}<Y^{1-\eta}$ and $ed<Y^{1/4-\eta}$, replacing $a$ by $b$ in (11) saves a power.

### 3.3. Evaluation of (11)

The completed model sum over multiples of $edv=e j d_2$ for each $h$ is
$$
 \frac{K_f}{jd_2}
 \sum_{\substack{s\mid jd_2,\ s\ {\rm odd}\\s\le R}}
        \chi_s(h)
$$
up to negligible error by smooth Poisson summation, as the period is at most $O(Y^{0.508}R)$ and $K_2=0$. The sum can be replaced by $\prod_{\ell\mid jd_2,\ 2<\ell\le W}(1+\chi_\ell(h))$ with aggregate error $O_M(Y/L^M)$. In fact for odd squarefree $s$, after absolute values on the divisor coefficients, its total coefficient apart from $K_f G_s$ is
$$
 \ll\sum_{d_1,d_2\le y^8}\ \sum_{\substack{j\asymp K,\ d_1\mid j\\s\mid jd_2}}
       \frac1{jd_2}
 \ll \sum_{uv=s}\sum_{d_1\le y^8}\frac{1}{[u,d_1]}
                      \sum_{\substack{d_2\le y^8\\v\mid d_2}}\frac1{d_2}
 \ll L^2\,3^{\omega(s)}/s .
$$
For the middle estimate the harmonic sum over multiples of $[u,d_1]$ on a fixed multiplicative interval is $O(1/[u,d_1])$. Now apply (5) above $W$ and (6) above $R$. In (5) the coefficient is independent of $h$, because the sieve in (10) is universal.

Set $\alpha_\ell=1+\chi_\ell(h)$ at odd primes through $W$, $\alpha_\ell=1$ for larger odd primes, and $\alpha_2=1-b$. The value 0 at 2 when $b=1$ encodes the restriction on $j$. Write
$$
 F(v)=\mu^2(v)\prod_{\ell\mid v}\alpha_\ell,\qquad
 U_h=\prod_\ell(1-1/\ell)(1+\alpha_\ell/\ell).
$$
After extracting $K_f$ the model for a fixed $d=d_1d_2$ and $h$ is
$$
 \frac{\prod_{\ell\mid d}\alpha_\ell}{d}
 \sum_{(v,d)=1}\frac{F(v)}v\psi\!\left(\frac{v}{K/d_1}\right).
$$
Uniformly in $h,d,d_1$, the sum here is
$$
 \left(\int_0^\infty\psi(u)\frac{du}{u}\right)
 U_h\prod_{\ell\mid d}(1+\alpha_\ell/\ell)^{-1}
 +O_{M,J}(L^{-M}).
$$
To verify this, set $F_d(v)=F(v)\mathbf1_{(v,d)=1}$, $B_d=F_d*\mu$. At a prime take $a_\ell=\alpha_\ell\mathbf1_{\ell\nmid d}$. Then $B_d(\ell)=a_\ell-1$, $B_d(\ell^2)=-a_\ell$ and higher powers give zero. At $\sigma=1-1/\log W$,
$\sum_n |B_d(n)|/n^\sigma\ll L^{O(1)}$ by the Euler product. Primes $\le W$ cost at most a power of $\log W$, and the primes dividing $d$ above $W$ cost $\exp(O(L/W))$. Inserting $F_d=1*B_d$ and using Riemann summation on multiples of $n$ gives error
$\ll (K/d_1)^{\sigma-1}\sum_n |B_d(n)|/n^\sigma$, which beats every fixed logarithmic power. This remains sufficient after summing all decompositions with prefactors bounded in total by $\sum_{d\le y^8}4^{\omega(d)}/d\ll L^{O(1)}$.

Each prime of $d$ has two assignments, so the main term contains $U_h\sum_d\lambda_d g_h(d)$, with
$$
 g_h(\ell)=\frac{2\alpha_\ell}{\ell+\alpha_\ell}\quad(\ell>2).
$$
Apply (10). For each odd sieving prime the surviving factor is exactly
$$
 (1-1/\ell)(1+\alpha_\ell/\ell)(1-g_h(\ell))
  =(1-1/\ell)(1-\alpha_\ell/\ell).
$$
This equals $(1-1/\ell)^2$ times the local factor of $S_t(W)$ through $W$ and equals $(1-1/\ell)^2$ thereafter. The factor at 2 is bounded and the factors above $y$ are $1-1/\ell^2$. By Mertens the cost per majorant is
$\ll K_f\sum_h\gamma_h S_t(W)/L^2+O_M(Y/L^M)$. Summing the majorants, increasing the input saving, proves (9). The signed model has only been evaluated by identities. The inequalities on divisor counts were applied to the positive actual sequence.


## 4. Closing A and obtaining simultaneous intervals

Use the factor-recovery argument of [the earlier draft §5](../audit/critical-scale.tex) with (7) and (9). To spell out the losses, for each fixed error tolerance $\epsilon>0$ and $M>0$ the resulting smoothed discrepancy obeys
$$
 \left|\sum_h\gamma_h
 \left(N_{t,f}(\Phi)-\frac{K_f}{\log Y}\mathcal H(\Phi) S_t(W)\right)\right|
 \le \epsilon\,\frac{K_f}{L}\sum_h|\gamma_h|S_t(W)
       +O_{\epsilon,M}(Y/L^M). \tag{12}
$$
Here $N_{t,f}$ is the actual factor count, and $X$ is sufficiently large depending on the fixed parameters. The power $J$ in $W$ can be chosen from the desired logarithmic saving independently of the tolerance. All $o(1)$ losses from the factor integrals multiply the weighted mass, since (7) applies to the same coefficients.

For detail, transfer all prescribed factor boxes with a factor below $Z$ using that label in the Type II estimate. Above $Z$ the three sums needed are the unmarked rough count, the count marked by a prime in $[Z,U]$ and the two-prime marked count with separate weights at sizes $\le0.34,\le0.38$. Inclusion-exclusion for the unmarked quotient transfers these sums by the earlier draft's prefix split at $V$. The small terms use $UV\le Y^{1/2-3\delta/4}$ or the factorable sizes of §2. Larger terms have a squarefree prefix in $(V,VZ]$, with the ordering separated by finite Fourier inversion at logarithmic cost. Repeated factors $\ge Y^{1/20}$ cost a power saving, since the actual sequence is bounded by square spacing and the model by $O(R^{3/2})$.

With all factors $\ge Z$, four factors force the first discarded band. Ordered triples have smallest size at most $1/3$ and middle size at most $3/8+\delta/2$. On a fixed grid the two marked primes recover the smallest two away from the boundaries of the ordering triangle. The total contribution of boundary cells is bounded by positive actual marked counts with coefficients $|\gamma_h|$, evaluated by (7), and tends to zero as the mesh tends to zero apart from the four-factor loss. Across the grid every quadruple receives at most twelve ordered marks. Subtract the triple multiplicities from the one-prime marked sum to recover semiprimes, losing only the second discarded band at the upper end. Subtract both from the unmarked sum to recover primes. Bound each discarded band on the actual sequence by (9) with $|\gamma_h|$, and on the model by (7) with the corresponding ordinary integral of size $O(\delta)$. The changes from $\log Y$ to $\log q$ and to the threshold $X^{1/8}$ are bracketed near $1/16$ by positive actual factor boxes. This proves (12) by choosing small fixed $\delta$, fine fixed mesh and then sufficiently large $X$. No logarithmic rate of decay for the relative error is claimed.

To pass to intervals, partition $[aX,a'X]$ into comparable cells of length $\asymp X/L^{B+2}$. Use finitely many scales $Y=c'X^2$ so every cell fits in an interior smooth support. Smoothly majorize and minorize each cell with relative transition length $1/L$. Their derivative bounds in the scaled square variable are powers of $L$, and $K_f$ equals the length up to relative error $O(1/L)$. Use positive and negative parts for signed tests. In (12) choose phases of the discrepancies on the set where each absolute discrepancy exceeds $2\epsilon K_f S_t(W)/L$, with weights zero elsewhere. Since $S_t(W)\gg_J1/\log L$, this set has size
$$
 \ll_{\epsilon,M,J} X L^{B+3-M}\log L
$$
per test and cell. Union over the $O(L^{B+2})$ cells, taking $M>A+2B+10$. Combine with (8), applied with a larger exponent. A partial end cell of $I$ is bounded by the corresponding positive count on its entire cell, a relative $O(L^{-2})$ loss. Also $\log Y=2L+O(1)$. For every fixed tolerance this leaves $o(X/L^A)$ exceptions. A diagonal choice of tolerances tending to zero sufficiently slowly gives (1) with at most $O(X/L^A)$ exceptions and a uniform $o(1)$. This completes A.

## 5. Proof of B by a one-variable sieve

Take a shift satisfying (1) and (8). Fix $I$ and $H$ as in B. Partition the integer points of $I$ into at most $2|I|/H$ blocks of diameter at most $H$. By (1) the mean number of successes per block exceeds $2r$ for large enough $C_r$. Discrete convexity of $n\mapsto\binom nr$ gives at least
$$
 \gg_r |I| H^{r-1}\lambda_t^r
$$
increasing successful $r$-tuples lying in individual blocks. Each such tuple determines its initial $k$ and the offsets $d_i$. Thus the mean of the left side of (2) is at least a constant times $|I|\lambda_t^r$.

For an upper bound write
$$
 \Delta=\prod_{i<j}(d_j-d_i)\big((d_j-d_i)^2+4t-b^2\big),
 \qquad G(\Delta)=\prod_{\ell\mid\Delta}(1+C'_r/\ell).
$$
This integer $\Delta$ is nonzero. Outside the odd primes dividing $\Delta$ the $r$ root sets modulo each odd prime are disjoint. Indeed if $Q_t(u)=Q_t(u+d)=0\bmod \ell$ and $d$ is a unit, subtraction gives $2u+b=-d$ and hence $d^2+4t-b^2=0$.

We use the [Selberg upper sieve, Heath-Brown §2](https://arxiv.org/pdf/math/0209360#page=11). For the one- and three-variable applications below take divisor cutoff $X^{1/100}$, with sieve primes between $10r$ and $X^{1/(10000r)}$. Local failure probabilities $g(\ell)\le3r/\ell$ suffice for the bound by twice the mass times the survival product plus the sum of $3^{\omega(d)}|R_d|$ over squarefree $d<X^{1/50}$. Indeed the denominator times the product is the probability that the product of independent primes, each selected with probability $g(\ell)$, lies below the divisor cutoff. Its expected logarithm is at most $3r\log(X^{1/(10000r)})+O_r(1)$, so Markov gives the factor 2. Local obstructions at omitted small primes cause no difficulty for an upper bound.

In the present case $g(\ell)\le 2r/\ell$ and $|R_d|\le (2r)^{\omega(d)}$ by counting residue classes. At good primes the survival factor is $1-r\rho_t(\ell)/\ell\le(1-\rho_t(\ell)/\ell)^r$. At the other primes the ratio to the right side is $1+O_r(1/\ell)$. Mertens and the fixed ratio of the logarithms of the cutoffs bound the left side of (2) by
$$
 \ll_r |I| \lambda_t^r G(\Delta)+X^{1/50+o(1)} . \tag{13}
$$

The mean of $G(\Delta)^2$ over the tuples is bounded uniformly. By Hölder it suffices to bound a fixed moment for $v(v^2+4t-b^2)$ with $1\le v\le H$, because each pairwise difference takes any one value with frequency $O_r(1/H)$. Primes above $H$ contribute at most $\exp(O_r(L/(H\log H)))=O_{r,J}(1)$ by (8) and the lower bound on $H$. For smaller primes expand the moment using factors $1+C''_r/\ell$. Each squarefree modulus $d$ has at most $3^{\omega(d)}$ roots. Thus the average is bounded by
$$
 \prod_{\ell\le H}(1+3C''_r/\ell^2)
  +\frac1H\prod_{\ell\le H}(1+3C''_r/\ell)\ll_r1 .
$$
This also proves the fixed-moment bound for the simpler polynomial $v$. By (13) the second moment of the count in (2) is $O(|I|^2\lambda_t^{2r})$. The lower first moment and Cauchy–Schwarz give a positive proportion exceeding a small constant times the predicted scale. Markov removes those above a sufficiently large constant times that scale. This proves (2).

## 6. Proof of C by a three-variable sieve

First
$$
 \sum_{X\le p\le 2X}^{\rm prime}
 \#\{X\le k\le 2X: Q_p(k)\text{ prime}\}\gg X^2/L^2. \tag{14}
$$
For $b=1$ this follows from the prime-shift box calculation of [the earlier draft](../audit/critical-scale.tex). For both $b$ it follows directly from A. Indeed the mean of $S_p(W)$ over primes tends to 1 for $b=0$ and to $2\prod_{\ell>2}(1+1/(\ell-1)^2)$ for $b=1$. To see this, expand the product and keep conductors through $L^K$ with $K$ sufficiently large. The discarded part has arbitrarily small logarithmic size in the prime average by (5) with prime-supported coefficients and (6), increasing $K$ as needed. For the terms retained apply Siegel–Walfisz to $p$, with local character mean 0 for $b=0$ and $-1/(\ell-1)$ for $b=1$. The resulting mean factors are absolutely summable after subtracting 1. The exceptional shifts in A and (8) cost negligibly since $S_p(W)\ll_J\log L$.

Partition the $p$-interval into blocks of diameter at most $H$ with at most $2X/H$ blocks. For each $k$ and each block count the prime $p$ giving a prime $Q_p(k)$. The average over these cells is $\gg H/L^2$ by (14). Taking $C_r$ large and using the same discrete convexity as above gives a lower bound
$$
 \sum_{\boldsymbol p} N(\boldsymbol p)\gg_r X^2 H^{r-1}/L^{2r},
$$
where $N$ denotes the count in (4) and the sum is over prime tuples as in C before imposing (4).

Fix the differences $0=d_1<\dots<d_r\le H$, set $D=\prod_{i<j}(d_j-d_i)$ and write $P(k)=k^2+bk$. To bound the second moment over $p=p_1$, sieve the integers $(p,k,l)\in[X,2X]^3$ by the product
$$
 \prod_{i=1}^r (p+d_i)(p+d_i+P(k))(p+d_i+P(l)).
$$
At each prime $\ell$ the failure probability is at most $3r/\ell$. For $\ell\nmid D$ it equals $3r/\ell+O_r(1/\ell^2)$. Indeed for each pair $(k,l)$ there are $3r$ candidate forbidden residues in $p$. Each possible collision across the three groups has at most $2\ell$ solutions in $(k,l)$ since a monic quadratic in one variable has at most two roots. Within a group the candidates are distinct. For squarefree $d<X^{1/50}$ there are at most $d^3$ residue triples, each with rounding error $O((1+X/d)^2)$. The total weighted error is $O(X^{2.04+o(1)})$. The sieve in §5 gives
$$
 \sum_{p:\ p+d_i\ {\rm all\ prime}}N(p+d_1,\ldots,p+d_r)^2
 \ll_r \frac{X^3}{L^{3r}}\prod_{\ell\mid D}(1+C'_r/\ell),
$$
with $p$ restricted to the stated box. The same one-variable sieve on $\prod_i(p+d_i)$ bounds the tuple count for these differences by $O_r(X L^{-r}\prod_{\ell\mid D}(1+C'_r/\ell))$. The factor involving $D$ has bounded mean by the argument for (13) with polynomial $v$ alone. Consequently
$$
 \sum_{\boldsymbol p} N(\boldsymbol p)^2\ll_r X^3H^{r-1}/L^{3r},
 \qquad
 \sum_{\boldsymbol p}1\ll_r XH^{r-1}/L^r .
$$
Retain counts between two suitable constant multiples of $X/L^r$. The lower tail contributes at most the lower threshold times the tuple count, and the upper tail at most the second moment divided by the upper threshold. Both are less than a quarter of the first-moment lower bound for appropriate constants. This proves (3)–(4).

For the robust version observe that the prime average of $1/S_p(W)$ is bounded. Indeed for $x=\chi_\ell(h)/(\ell-1)$ one has $(1-x)^{-1}=(1+x)/(1-x^2)$, and the product of the denominators inverted is bounded by an absolute constant. The mean of $\prod_{2<\ell\le W}(1+\chi_\ell(h)/(\ell-1))$ is bounded by exactly the same conductor expansion used for (14), with the signs changed. Delete the negligible exceptions from A and (8). Cauchy–Schwarz on any remaining subset of size $\ge\alpha X/(2L)$ now bounds its sum of $S_p(W)$ below by $\gg_\alpha X/L$. This gives (14) restricted to that subset. The upper bounds above hold unchanged on restriction by positivity, proving the robust version. Finally, if $\alpha X/L$ or more primes belonged to fewer than $c_{r,\alpha}(H/L)^{r-1}$ qualifying tuples each, apply the robust version to just these primes. Counting incidences contradicts (3) for sufficiently small $c_{r,\alpha}$. This argument fixes $H$ before the exceptional primes are selected.

## 7. Scope and prior work

[GMPP Theorem 1.1](https://arxiv.org/pdf/2610.41356v1#page=2) already proves almost-all prime asymptotics for the unscaled square plus a shift, including logarithmically sparse exceptions. Their §10 also handles thin factor bands, using a further sieve decomposition. [Blanco-Chacón, McGuire and Robinson Theorem 1.4](https://arxiv.org/pdf/1707.06014#page=2) treats the identical odd-linear polynomial with prime constant, in a much longer averaging range for the discriminant parameter and with a squarefreeness restriction. The proposed additions here are the odd-linear transfer with sparse exceptional sets, uniform interval and factor tests, and the two precise common-input statements. The latter use classical sieve and moment arguments. The distinction between density of moving tuples and results for a prescribed tuple is essential. For comparison, [Goldston, Pintz and Yıldırım](https://arxiv.org/abs/1103.5886) prove positive proportions for arbitrarily small fixed fractions of the ordinary prime spacing. The constants in B and C here must be sufficiently large.

Neither common-input claim gives a Bateman–Horn asymptotic for any fixed tuple. There is no conclusion for a designated constant such as $t=1$ or $41$ as $X$ tends to infinity. These deductions await independent checking, including of their analytic inputs. No priority claim is made.

The [finite checks](weights_check.py) cover the divisor conversion in (11), the surviving one-prime factor in §3.3, the collision polynomial in §5 and direct counts for small prime shifts. Run `python -B generalization/weights_check.py` from the project root. They test algebra and illustrate the counts only.
