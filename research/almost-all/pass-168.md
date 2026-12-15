# A168: Sparse output energy and arbitrary dual thinnings

## A1. Aggregate energy on a sparse set of actual vertex pairs

Use [A167 (1)](pass-167.md)'s $W$, and let $\mathcal E_D$ consist of the original pairs in the sharp box for which $P=P(ab)$ has some divisor in $(U,Q_1]$. We obtain
$$
 \boxed{\displaystyle \sum_D |\mathcal E_D|\ll Y L^{-1.08},\qquad
   \sum_D\frac{L^4}{Y}\sum_{(a,b)\in\mathcal E_D}|W(P)|^2\ll L(\log L)^C.} \tag{1}
$$
The support estimate is classical. For the second estimate and identification with the top test up to A167's fourth-norm error we keep its #003 premise, not #384. Both statements retain **both** $.0005$ floors: summing over dyads, each product $z$ has bounded multiplicity by [A165](pass-165.md). On the single plane retain the resulting restriction $P^-(N(z))\ge Y^{.0005}$.

### Counting the support

Write $Z=Y^{1/(\log L)^2}$, and let $w(n)$ count distinct primes $\le Z$ dividing $n$. For any $l\le Y^{.34}$, the number of plane points with $l\mid P$ and the norm floor is
$$
 \ll Y(\log L)^C/(lL).
$$
Indeed use the same norm upper sieve as in A167 with primes dividing $l$ omitted; $P=0\bmod l$ has exactly $l$ solutions on the plane. The omitted Euler product costs $(\log L)^C$ by splitting the prime divisors at $L^2$ and Mertens. The residue mesh $O(lY^{.0008}/\sqrt Y)$ still pays the upper square.

Take $a_0=1/\log 2$, $b_0=a_0/2$. Outputs with $w(P)\ge a_0\log L$ cost $\ll (Y/L)L^{-I+o(1)}$, where $I=1-a_0+a_0\log a_0>.086$. Use $\binom{w(P)}j$ with $j=\lfloor(a_0-1)\log L\rfloor$, the last sieve bound on products of $j$ primes, $\sum_{p\le Z}1/p=(1+o(1))\log L$, and divide by $\binom{\lceil a_0\log L\rceil}j$ using Stirling.

On the rest charge each eligible divisor $m$ and use $1\le b_0^{w(P)-a_0\log L}$. Impose both $m\mid P$ and the remaining small-prime weight before counting. Uniformly this costs
$$
 \ll \frac{Y}{mL}\,b_0^{-a_0\log L} b_0^{w(m)}L^{b_0-1+o(1)}.
$$
For primes $p\le Z$ outside $m$, expand $\prod(1-(1-b_0)1_{p\mid P})$ by upper Bonferroni to an even depth near $100\log L$, using the following independent nonnegative norm upper square. For odd split primes $p$ take a Bernoulli flag supported on $p\mid N(z)$, thinned to conditional mean
$$
                  g_p=(2p-4)/(p(p-1))
$$
for **both** values of $1_{p\mid P}$. Indeed there are $2p-1$ norm zeros, three of them on $P=0$ by $r^2(1+r^2)=0$. On that fiber thin the flag with probability $pg_p/3$; on the rest keep it. Randomize independently by prime. Apply [A139](pass-139.md)'s upper square to these flags through $Y^{.000001}$ with radius $Y^{.0004}$, omitting primes of $m$. Its expectation majorizes the norm floor, with complete mean $\ll (\log L)^C/L$ since $g_p=2/p+O(p^{-2})$. The complete mean is independent of the divisibility indicators of $P$ outside $m$ by construction and CRT.

Thus the main Bonferroni factor costs $L^{b_0-1+o(1)}$ by Mertens, omitting primes of $m$ at most at $(\log L)^C$ loss. The tail after the stated depth is $\ll L^{-20}$ by the factorial bound. The expanded extra products are $Y^{o(1)}$ in size and number, so all lattice errors still save powers relative to $Y/m$ by the same mesh calculation (take absolute values for errors only). Also $\sum_{U<m\le Q_1}b_0^{w(m)}/m\ll L^{b_0-1+o(1)}$ by this same Bonferroni argument on each of $O(\log L)$ integer dyads without the norm mask. Since $2(b_0-1)-a_0\log b_0=-I$, the support bound follows.

### Complete energy including all lower frequencies

Write $W=\sum_{k\le Q_1}c_k(P)\beta_k(s)$ as in A167 (1b), now **including** the high $k$. Pointwise in $s$,
$$
       \sum_k\varphi(k)|\beta_k(s)|^2\ll (\log L)^C/L^2.                \tag{1a}
$$
To see this, in A167's calculation for general squarefree $k$ write $e=e_1e_2$, $e_1\mid k$, $(e_2,k)=1$, $m=ke_2w$. There are boundedly many rough $e_1$. The remaining factors in (1d) there use $e_2$ in place of $e$, with $C_{e_1e_2}^*$ unchanged. Its Mellin proof bounds the partial sum by $\ll G(k)t^2x^{-\nu}$ where $G(k)=\prod_{p\mid k}(1-p^{-.98})^{-1}$, by retaining the Euler factors of $k$. For $k\le U/L^F$ and $F$ sufficiently large the same split gives $|\beta_k|\ll G(k)(\log L)^3/(L^2\varphi(k))$: in the upper range $e_2>U/(kL^F)\ge1$, hence $e_2\ge Y^{.042}$, sufficient for the dyadic rough count. For larger $k$, $e_2=1$ and the absolute harmonic bounds give $\ll (\log L)^2/(L\varphi(k))$. Now $\sum_{k\le Q_1}G(k)^2/\varphi(k)\ll L$ by the Euler product, while $\sum_{U/L^F<k\le Q_1}1/\varphi(k)\ll\log L$ by A166 with $l=1$ (squarefree $k$). This proves (1a).

### Transfer (1a) with the same thinned norm mask

On the product plane take a fixed smooth compact upper on the scaled box, supported away from zero imaginary coordinate. Use exactly the preceding expected upper square, now omitting no primes. At a frozen $s$ the complete average of $|W|^2$ against this square is at most $O(1/L)$ times (1a). Indeed every squarefree $c_k(P)$ depends only on the divisibility indicators, and without the norm square the $c_k$ are orthogonal with squared masses $\varphi(k)$.

To justify this replacement, each square term of modulus $d\le Y^{.0008}$ has mask Fourier $\ell^1$ cost $\le d^2$ trivially, and there are $\le Y^{.0008}$ terms with divisor-size coefficients. For each Fourier mode use [A161](pass-161.md)'s calculation with $\alpha=c-c'+j/d$ modulo one at reduced centers of denominators $\le Q_1$; do **not** require $d$ to divide either. By [A167](pass-167.md) the sum of squared integrated absolute amplitudes is $L^{O(1)}$ since $\int|b_k|\ll L^C/k$, and scaled derivatives cost fixed log powers at each order. At zero $\alpha$ use Poisson modulo $d$, giving the complete mean; above $Y^{-.486}$ take arbitrarily many differences. For $0<|\alpha|\asymp\rho\le Y^{-.486}$ we now have $\rho\gg Y^{-2/3}/d$ and $O(1+\rho Y^{2/3})$ neighbors either way by ordinary spacing. Thus A161's quadratic estimate and Cauchy cost per mode after division by $Y$
$$
 L^{O(1)}(1+\rho Y^{2/3})(d\sqrt\rho+Y^{-1/2}/\sqrt\rho)\ll Y^{-.05}.
$$
This pays every mask and term. Integration of the frozen upper proves (1).

For instance Cauchy now gives $\sum_{D,a,b}|W(P(ab))|\ll YL^{-2.04}(\log L)^C$ on the actual sharp tests. This **aggregate first moment** does not itself bound the fourth trace, whose singular vectors can concentrate on sparse subsets.

It **does** remove the whole top band from the actual bounded-coefficient bilinear obstruction in [A140](pass-140.md) under #003. Against arbitrary $O(1)$ weights on each side and each dyad the same $o(Y/L^2)$ aggregate bound holds for the projected entries: the A167 error adds $O(L\cdot (Y/L^3)L^{-1/2})$ by [A139](pass-139.md). Thus directly replacing $h$ in the separated forms by its complementary part costs $o(1)$ in the original normalization. This is weaker than the requested trace estimate but sufficient for that step of the original obstruction.

## A2. An obstruction must survive arbitrary thinning of the dual test

Keep [A167 (2)](pass-167.md)'s #384 premise, here just RH, and all of [Council 165](handoff-165.md)'s original scales. Write
$$
 \delta=K\tau=J/B,\quad H=Je^{-12\lambda},\quad
 M=\left\lfloor(1000\lambda\delta)^{-1}\right\rfloor,\quad
 N_*=\left\lceil X^{.030-\epsilon}e^{10\lambda}\right\rceil.
$$
Take fixed smooth nonnegative $\psi$ supported in $(1/2,3)$, equal to one on $[.9,2.1]$. For $j\ge1$ define the **single** signed wave
$$
 W_j(T)=\frac1B\Re\sum_{\substack{H<\gamma'<\gamma\le T\\
                     t=\gamma-\gamma',\ r=t/(2\pi Kj)}}
       \sqrt{\frac{2\pi}{t}}\,\psi(r)
       \exp\!\left(it\log\frac{e x}{K r}+i\pi/4\right).
$$
The second line under the sum defines $t,r$, not extra conditions. Each $j$ selects $t\asymp Kj$, with multiplicities. Let $\overline W_j$ denote the average with **any probability measure** on $[T_0,2T_0]$, including a point mass.

If $x$ violates the required exclusion, then for every nonnegative $(c_b)_{1\le b\le M}$ with $\sum c_b=1$ and $\sum c_b^2\le1/N_*$,
$$
 \boxed{\displaystyle
       \sum_{1\le b'< b\le M} c_b c_{b'}\overline W_{b-b'}
                       \gg\delta e^{-4\lambda}.}                   \tag{2}
$$
In particular **every** subset of $[1,M]$ of cardinality at least $N_*$ has a positive difference $j$ with $\overline W_j\ge\delta e^{-5\lambda}$. This includes the first $N_*$ multiples of each positive integer $q\le X^{.025}e^{-12\lambda}$, since $qN_*\le M$ for large $X$. The required $j$ can depend on both the set and the measure. Even one violating subset or measure would exclude the obstruction at this $x$.

### Obtain a common concentration on the cofactor lattice

For every one of the $\ge K e^{-2\lambda}$ specified $a$ and every allowed $T$, truncate the $F$ integral at $|v|\le4\lambda\tau$. The omitted part after division by $B$ costs $\ll L^4 e^{-8\lambda}+O(X^{-1})$ by [A166 (2a)](pass-166.md) for $|v|\le1$ and the trivial zero count beyond. Bound the kernel above by $1/\tau$ and change variables to $r=(a/K)e^{-v}$, so $y=(x/a)e^v=x/(Kr)$. The windows are disjoint and contained in
$$
       E=\{.9\le r\le2.1:\ \|Kr\|_{\mathbb R/\mathbb Z}\le10\lambda\delta\}
$$
since $\lambda\delta\to0$. The integral of $B^{-1}|Z(x/(Kr),T)|^2$ in $dr/r$ over $E$ is thus $\gg\delta e^{-4\lambda}$. Ordinates through $H$ cost $\ll HL^3/B=\delta e^{-12\lambda} L^3$ on the whole fixed interval by A166's Gram bound. By subtraction in norm and conjugation as in A167, with
$$
 F_T(r)=B^{-1}\psi(r)\left|\sum_{H<\gamma\le T}(x/(Kr))^{i\gamma}\right|^2,
$$
we obtain $\int_E F_T(r)\,dr/r\gg\delta e^{-4\lambda}$.

On $E$ the real part of $\sum_b c_b e(bKr)$ is at least $1/2$, writing $e(u)=\exp(2\pi iu)$. Thus integrating its squared modulus against $F_T(r)\,dr/r$ gives the same lower bound up to a constant. The diagonal costs
$$
 \ll (T_0/B)L^3/N_*\ll\delta e^{-7\lambda}L^3
$$
by the Gram bound. For the differences $1\le j\le M$, put
$$
 I_j(T)=\Re\int F_T(r)e(jKr)\,dr/r.
$$
Then $I_j(T)=W_j(T)+O(X^{-.18})$ uniformly: apply [A167](pass-167.md)'s Fresnel calculation to each ordered pair with amplitude $\psi(r)/r$, so the factor $r$ in the leading term cancels. Pairs outside $\frac14\le t/(2\pi Kj)\le4$, including $t\le0$, cost $O_N((Kj+|t|)^{-N})$ each before normalization. For the rest the total error is $\ll T_0 L^2/(B\sqrt{Kj})$ since each ordinate sees $O(KjL)$ partners. This proves (2) by expansion and averaging; the nonnegative coefficient products have sum at most one.

### The necessary differences are numerous

For any one choice of the measure there must be at least $X^{.025}e^{-13\lambda}$ different $j\le M$ with $\overline W_j\ge\delta e^{-5\lambda}$. Indeed,
$$
              \sum_{1\le j\le M}|\overline W_j|^2\ll (T_0/B)L^7 .     \tag{2a}
$$
For $I_j$ this follows by splitting the $r$-axis into cells of length $1/K$ meeting the support. Use Cauchy over the $O(K)$ cells and Parseval on each, which contributes $K^{-1}\int_{\rm cell}|F_T(r)/r|^2 dr$. As in A167 the full integral is $\ll (T_0/B)L^7$. Apply Jensen in $T$ and absorb the stationary phase errors. With $c_b=1/M$ in (2), each difference costs weight at most $1/M$, and the below-threshold terms contribute at most $\delta e^{-5\lambda}$. Hence the above-threshold terms must have sum $\gg M\delta e^{-4\lambda}$. Cauchy and (2a) imply the stated count. This is a necessary condition using no LPZ conjecture; we have not ruled it out.

**Mutual checks.** A2 checked the thinned norm flags, the two support ranges, reciprocal tail for general squarefree frequencies, and plane energy transfer including shifted near collisions. A1 checked the common concentration set, Gram estimates, stationary phase error, Bessel count and arithmetic progression prices. Signed: sun_r32_a1 and sun_r32_a2.

**Milestone 50/100 (+0).** The aggregate first moment is not the target fourth trace. The necessary positive differences have not been excluded for genuine zero data. No all-start claim.
