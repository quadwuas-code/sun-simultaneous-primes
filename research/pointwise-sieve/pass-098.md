# B098: Price actual composites from one band and localize pairs to translated blocks

**45/100 (+0).** B1 shows that one band of root fractions controls when the actual rough composite loss vanishes on logarithmic high-half cells. Separately B2 derives a relative prime-pair formula for almost every start in every translated block of length $X^{7/8}$. Neither covers an arbitrary failed input.

## B1. A two-sided price for the actual composite loss from just one band

Keep [B097](pass-097.md)'s high half and every logarithmic dyadic cell. Put
$$
 B_n=\sum_{Y^{.0464}<\ell\le n^{.297}} f_\ell(n),\qquad
 D_c=\frac{\mathcal L_c[R_0\,\mathbf1_{m\ {\rm composite}}]}{L V_D}.
$$
This is the actual composite population with all the original weights. Uniformly, for some fixed $\delta>0$ and each fixed $A_*>0$,
$$
 .0024 B_n-O_{A_*}(L^{-A_*})\ \le\ D_c\ \ll B_n+n^{-\delta}.             \tag{1}
$$
In particular B097's raw lower becomes $1.745-O(B_n+n^{-\delta})$ after dividing by $L V_D$, not a fourth-root loss on the full band. Indeed the unsigned-to-signed subtraction has an exact price between $.9984D_c$ and $1.04D_c$:
$$
 .9984D_c \le
 \frac{(.9984-\kappa_c)\mathcal L_c[R_0]-\mathcal L_c[G_c]}{L V_D}
 \le1.04D_c .
$$
No small upper constant on typical inputs is asserted. The point of (1) is that no arithmetic progression, class selection or short window of the allowed size can substantially decouple **vanishing composite mass** from vanishing of this local quantity. This does not identify a prime-pair-free input.

### The lower: a marked dimension-two recursion

Sum actual hits $\ell\mid m$ over this band, keeping $P^-(m)>Y^{.0464}$ on the genuine linear primes. Every hit is composite and the multiplicity is $\le43$. It suffices to retain $.053$ of the marked main term *before* summing the two log weights. The level left after one mark is at least $.499-.297=.202$ in base $n$, and $.202/.0464>522/120$. The following check does not assume the weak law of [B080](pass-080.md).

For a sieve through $n^v$ and available level $n^{l}$ use $i/N\le l/v$, $N=120$, $N\le i\le J_0=22N$. Let $U_i,H_i$ be relative upper and lower errors against the product of survivals, **apart from** the usual summed progression errors. Start with $H_i=1$ and $U_i=p/(1-p)$ where $p$ is the [B025](pass-025.md) two-copy upper tail at index $\lfloor i/2\rfloor$ with full allowance. This is its upper square at radius $n^{vi/(2N)}$; the tail is below one from index 60 on. For 19 simultaneous rounds at $2N\le i\le J_0$ use
$$
 H_i'=\min\left(H_i,\frac{.000019 J_0^2+
      \sum_{j=i-N}^{J_0-N-1}(2(j+N)+1)U_j}{i^2}\right)
$$
and interchange $U,H$ for $U_i'$. Leave indices $<2N$ unchanged.

Indeed take $l'=vi/N$ and begin at $n^{l'/22}$, where B025's even blocks and their one lower correction cost $\le21.25l'/22$ and have relative error $<.000019$ on both sides. The product ratio to the target is at most $(22v/l')^2+o(1)$. Subtract the least new prime of exponent $x$ between $l'/22$ and $v$. The main terms telescope. The child has available ratio $y-1$ with $y=l'/x$. The limiting upper error measure is bounded by
$$
                 (v/x)^2\,2|dx|/x = 2y\,dy/(i/N)^2
$$
in increasing $y$ orientation by [B001](pass-001.md), giving the displayed weights on cells of width $1/N$ and child index $j=\lfloor N(y-1)\rfloor$. These are upper comparisons on a fixed mesh; refining within cells justifies the integral by Mertens. Every recursion keeps the new marks distinct from the primes still being sieved. Depth is fixed and available powers stay bounded away from zero as in [B032](pass-032.md). The regrouped square, block and mark moduli including the first mark are $\le n^{.499}$ with divisor-bounded multiplicities. Thus [B095](pass-095.md)'s weighted BV estimate absorbs these errors at any fixed log precision, **after** summation over the marks and including the dyadic restriction and taper.

Integer reproduction: use B025's code through `const Q=rec(1300n,1320n);` with $S=10^{14}$. Set $H_i=S,\ U_i=\lceil S Q[\lfloor i/2\rfloor]/(S-Q[\lfloor i/2\rfloor])\rceil$. In each round initialize both suffix accumulators to $19J_0^2 S/10^6$. For $i=J_0$ down to $2N$, update each new error by the minimum with the corresponding accumulator divided by $i^2$ rounded **up**, then add $(2i-1)$ times the old opposite error at $i-1-N$ to that accumulator. The output is $S-H_{522}=5354123630793$. Restoring $\log p\log m\sim 2 L^2$ and $\prod_{\ell\le Y^t}(1-f_\ell)\ge V_D$, $t=.0464$, gives the first inequality since $2\cdot.053/43>.0024$.

### Only the lower band is needed for a linear upper

Use [B023](pass-023.md)'s $\chi$ of the actual quadratic field, $a_\chi=1*\chi$, $M(x)=\sum_{j\le x}a_\chi(j)/j$ and $\lambda_n=L(1,\chi)\log n/M(n)$. Then
$$
       \lambda_n\ll B_n+n^{-\delta},\qquad
       \sum_{n^{.297}<\ell\le n}f_\ell\ll\lambda_n+n^{-\delta}.          \tag{2}
$$
For the first repeat [C020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-020.md)'s log convolution on $n^{.2967}<j\le n^{.297}$, using B023's Burgess extension of the harmonic asymptotic down to any exponent $>1/4$. In detail, sum
$a_\chi(j)\log j=\sum_{uv=j}a_\chi(u)(1+\chi(v))\Lambda(v)$
after dividing by $j\log n$. The left side is at least $.2967\cdot.0003\,\lambda_n M(n)-O(n^{-\delta})$. The terms $v\le n^{.0464}$ cost at most $(.0928+o(1))\cdot.0003\,\lambda_n M(n)+O(n^{-\delta})$ since $.2967-.0464>.25$. Larger primes cost $\ll M(n)(B_n+n^{-\delta})$ by C020's local comparison, and larger proper powers have a power saving. This proves the first claim. For the second multiply $M(n)$ by the sum of $1/\ell$ on split primes in the upper range. Each resulting product lies between $n^{.297}$ and $n^2$, has at most seven such marked choices, and its $a_\chi$ coefficient dominates the original one. Apply B023 to $M(n^2)-M(n^{.297})$ and use $f_\ell\le3/\ell$ with no nonsplit hits. Decrease $\delta$ as necessary. For least factors $\le n^{.75}$ the fixed-power progression sieve in B097 (e.g. cutoff $n^{.005}$) now costs $\ll B_n+n^{-\delta}$ in the normalization of (1), with power-saving rounding.

### Remove the endpoint loss in the actual cell

In B097 (2) for $U>n^{.75}$ we can multiply the upper by $\lambda_n+n^{-\delta}$. Here is the local correction needed to use a true class count rather than the unweighted root majorant. Keep B097's notation $A,B,C,q=|y|,L_0,H_0$ for the form and coordinates. Actual forms have $\gcd(A,2B,C)=1$: common odd primes are impossible by primitivity, and $A,C$ cannot both be even since $d$ is odd. Take a single reduced representative of each proper class. For $5\le\ell<n^{.001}$ put $r_\ell=1+(\frac{-n}{\ell})$. Keep primes dividing $A$ **in** the sieve when $\ell\nmid q$. The root count of $d=F(x,y)$ as $x$ varies drops from $r_\ell$ to $r_\ell-1$ there: it is linear with one root if $\ell\nmid B$, and a nonzero constant otherwise. On $d\ne0$ the map from $y'$ to $k$ is still bijective modulo $\ell$. Thus relative to B097's usual local factors the extra cost is $K_\ell=1+1/(\ell-r_\ell)$ per such prime. No Kloosterman step requires coprimality with $A$, only with $q$ and 2.

Let $A_s$ be the product of those sieve primes dividing $A$. Necessarily $(q,A_s)=1$ since $d$ is rough. The cost of dropping primes dividing $q$ is still bounded by $J(q)=\prod_{\ell\mid q}(1+20/\ell)$ as in [C017](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-017.md). But
$$
 \sum_{q\ll H_0,\ (q,A_s)=1}J(q)
    \ll H_0\varphi(A_s)/A_s+n^{o(1)}.
$$
Expand $J$ on squarefree divisors $e$ coprime to $A_s$, counting multiples by inclusion-exclusion. The main uses $\sum20^{\omega(e)}/e^2<\infty$, the rounding costs $\tau(A_s)\sum_{e\ll H_0}20^{\omega(e)}/e=n^{o(1)}$. Now $K_\ell(1-1/\ell)=1+O(1/\ell^2)$. Thus B097's per-form main bound holds **without** an $A$-dependent multiplier after summing $q$.

By [C029](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-029.md)'s primitive-orbit formula the number of forms is
$$
   \frac{2\sqrt n}{\pi} L(1,\chi)\prod_{\ell\mid2n}(1-\chi(\ell)/\ell)
        \ll\sqrt n\,\lambda_n\,\mathcal P,\qquad
 \mathcal P=\prod_{5\le\ell<n^{.001}} (1+(\tfrac{-n}{\ell})/\ell).
$$
Indeed the local root series at one for $\ell\mid2n$ in C029 telescopes to $1+1/\ell$; at other primes its quotient by that of $a_\chi$ is $1-1/\ell^2$. C020 gives $M(n)\asymp(\log n)L_z$, and $L_z\prod_{\ell\mid2n}(1-\chi(\ell)/\ell)\asymp\mathcal P$ by Mertens and the bounded fixed-power tail. This cancels the $\mathcal P^{-1}$ in C017's per-form bound, leaving the factor $\lambda_n$. The discarded form and rectangle errors of B097 save fixed powers independently. Sum over $O(L)$ scales and use (2) to complete (1). The class number and local ideas here come from C028–C029; they are used with the simultaneous interval and residue restriction, not merely summed over the high half.

## B2. A translated interval of length $X^{7/8}$, via a local zero count

[Pass 097](pass-097.md)'s relative formula can be localized to a shorter block of **starts**, not merely a shorter offset interval. Put $X$ large, $L=\log X$, $Y=\lfloor X^{7/8}\rfloor$, $K=\sqrt Y$ and take **any** integer $A$ with $(A,A+Y]\subset (X,2X]$. Use the same two bands, retention rule, and $(u,v,d,h),z_*$ as B097 at log scale $L$, now with $B(c)=1-\chi(c)X^{\beta-1}$ when active. Then B097 (B), with its stated relative $O(1/L)$, holds outside $O(Y\exp(-c L^{.304}))$ starts in this block, simultaneously over the same $r\le\exp(L^{.30})$, legal $b$, and $J\subset(0,2K]$ of length $\ge K\exp(-L^{.302})$. The arguments $P=n+k,\ Q=n+k^2$ are **not** translated in the primality tests.

This is an internal derivation. Compared with [C080](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0f6596678301b00146bda15d014f32109e9be315/research/factor-geometry/pass-080.md), this shortens the block but uses subpower, not power, savings on its exceptional fraction. [C095](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-095.md)'s much shorter translated **positive proportions** are a different assertion. Even one exceptional start is not excluded here.

### Local clustering at the linear height

Put $T=X^{.563}$, $V=X^{.125}$, $M=\lceil V\rceil$, $Z=X^{.315}$. For **one** Dirichlet character $\psi$ modulo $D\le\exp(L^{.327})$, in any ordinate interval of length $V$ inside $[-T,T]$, we have
$$
 N_{\rm loc}(a)=\#\{\rho:\ 0<\Re\rho<1,\ 1-\Re\rho\le a\}
       \ll L^C Z^{2a}\qquad(0\le a\le1).                             \tag{B}
$$
Counts include multiplicities. For $a\ge.2$ this follows from the unit-height zero count since $.63\cdot.2>.125$. Likewise the part $|\Im\rho|\le L^2$ costs only log powers. Otherwise retain a maximal one-spaced set of ordinates, costing $O(L)$ by that same zero count. Work with the inducing primitive character, still denoted by $\psi$; conductor one is allowed.

Take $F(s)=\sum_{j\le M}\mu(j)\psi(j)j^{-s}$, $b(m)=\sum_{j\mid m,\,j\le M}\mu(j)$. At each selected zero $\rho=\alpha+i\gamma$, Mellin inversion of $L(\rho+s,\psi)F(\rho+s)\Gamma(s) Z^s$ gives at least one of
$$
 \left|\sum_{M<m\le ZL^2} b(m)\psi(m)m^{-\rho}e^{-m/Z}\right|\gg1,\quad
 Z^{1/2-\alpha}\int_{|v|\le L^2} e^{-|v|}
    |L(1/2+i(\gamma+v),\psi)F(1/2+i(\gamma+v))|\,dv\gg1.              \tag{C}
$$
Indeed the initial term $e^{-1/Z}$ is followed by zero coefficients through $M$. Shift to $\Re s=1/2-\alpha$; the zero cancels the pole at zero, and a pole at $1-\rho$ in the zeta case is negligible by $|\gamma|>L^2$. Stirling controls the gamma factor uniformly since $\alpha>.8$; both tails cost $o(1)$ by the exponential weights and polynomial bounds.

For coefficients supported through $N$ of polynomial size in $X$, sampled at one-spaced points $t_j$ in any interval of length $V$, use
$$
    \sum_j\left|\sum_{m\le N} c_m m^{-it_j}\right|^2
          \ll L^{O(1)}(V+N)\sum_m|c_m|^2 .                           \tag{D}
$$
Integrate the polynomial and its derivative in squared modulus on the interval enlarged by one at each end. Each point value is controlled by those integrals on its disjoint unit neighborhood by the fundamental theorem of calculus and Cauchy. In the integrated square the off-diagonal kernel is $\ll N/|m-m'|$, costing only a logarithm, and differentiation costs $O(L)$ per coefficient. A maximum over prefixes is allowed by binary splitting with another log-power cost.

For the first test in (C), split dyadically at sizes $R$ from $M$ to $ZL^2$. Take coefficients $b(m)\psi(m)m^{-1+a}e^{-m/Z}$ and absorb $m^{1-a-\alpha}$ by partial summation using that maximum. Their squared norm per block is $\ll R^{-1+2a}L^3$ by $\tau^2\le\tau_4$ and the elementary divisor sum. Thus (D) bounds the number passing by $\ll L^C Z^{2a}$, since $R\gg V$.

For the second test use [Hiary, Theorem 1.2](https://arxiv.org/pdf/1510.00950#page=2) in its **general modulus** form. It yields
$|L(1/2+it,\psi)|\ll D^{O(1)}(2+|t|)^{1/6}L^{O(1)}$ through $|t|\le T+L^2$: his analytic parameter is conductor times $|t|$, and all other arithmetic factors are bounded by fixed powers of the conductor. For $|t|<200$ use summation by parts with periodic partial sums, or compactness for zeta. By Cauchy in $v$ and (D) applied to $F$ at the shifted ordinates, the number passing is
$$
 \ll Z^{-1+2a} T^{1/3} X^{o(1)}(V+M)
 \ll Z^{2a}
$$
since $.563/3+.125<.315$. The $X^{o(1)}$ is absorbed by this **fixed** margin, not by a zero-free region. This proves (B).

### Linear mean square and quadratic AP comparison

Difference the same [prime-power formula as B097](https://arxiv.org/pdf/2108.10878#page=9) at height $T$; the endpoint error $O(X^{.437}L^2)$ is power smaller than $K$. In the mean square now integrate over $y\in[A,A+Y+1]$ and divide by $Y$. For zeros with $a_\rho=1-\Re\rho$ in a bin $(a-1/L,a]$ the cross kernel after removing both $X^{-a_\rho}$ weights is
$$
 \ll (1+|\Im(\rho-\rho')|/V)^{-1}
$$
by partial integration. The row sum is $\ll L^{C+1}X^{.63a}$ by (B) and a harmonic sum of adjacent intervals, **not** $O(VL^2)$. By [Thorner–Zaman (2.1)](https://arxiv.org/pdf/2108.10878#page=4) the global count through distance $a$ is $\ll(DT)^{2.41a}$. Thus each bin contributes at most
$$
 \ll L^{O(1)}X^{(-2+.63+2.41\cdot.563+o(1))a}
       \ll L^{O(1)}X^{-.013a}
$$
to the normalized mean square. The $o(1)$ in the exponent here multiplies $a$. Except for the retained correction, $a\gg L^{-2/3}(\log L)^{-1/3}$ by B097's two-band argument. Summing by Cauchy across bins costs only log powers. Discretization, Chebyshev and the simultaneous class and grid unions in B097 therefore give its (C) on the translated block with the same error and exceptional **fraction**.

For the quadratic comparison the long-interval Page remainder in B097 is too large. Instead difference the same explicit formula at height $X^{.13}$ on every subinterval of $(A,A+6Y]$, with modulus $[m,q]$ from that proof. The remainder including higher powers is $\ll X^{.87}L^2+\sqrt X L^2$. Each unretained zero contributes $\ll Y X^{-a_\rho}$; the same global density bins with $2.41\cdot.13<1$ give an error $\ll Y\exp(-c_1(L/\log L)^{1/3})$ after the retained term. For small moduli this uses the same zero-free region and retention rule as B097. Partial summation gives the unweighted prime comparison. It suffices in that proof to replace its final Fourier saving $\exp(-L^{.34})$ by $\exp(-L^{.329})$, which still beats all fixed powers of $\exp(-L^u)$ in both bands.

Apply Peluse–Prendiville to the three translated slots $n-A,P-A,Q-A$ at $N=\lceil7Y\rceil$, evaluating the prime functions and residue conditions at the **original** integers. Translation changes Fourier magnitudes by no factor. The model's roughness counts, root lifting, relative freezing, grid and sign averaging are unchanged from B097 since the lengths used for the roughness comparison are $O(Y)$ and all actual prime arguments are between $X$ and $3X$. This proves the stated localization.

**Mutual checks.** R18 B2 independently reproduced the 19-round lower and verified B1's mark level, harmonic comparison, primitive class count and local cancellation. R18 B1 checked B2's detector and local mean square, Hiary's general-modulus theorem, the linear and quadratic exponent margins and the translated two-band transfer. Signed: sun_r18_b1 and sun_r18_b2.
