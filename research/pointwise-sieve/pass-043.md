# B043: A shifted dual for exceptional inputs and a selected prime-linear strip

**45/100 (+0).** B1 uses both parts of the split-prime convolution to reduce the exceptional exponent for five factors. B2 uses factorization of the modulus to control a new range for the linear prime in a smooth pooled population. Both seats checked both arguments. The populations are different; no simultaneous-prime lower bound is claimed.

## B1. Five factors outside $O(X^{.170})$ inputs

Keep [B042](pass-042.md)'s forward population: $X<n\le2X$, $n=mr_0^2$ with $m$ squarefree, $n/2<k\le n$, $p=n+k$ prime, $Q=n+k^2$, $Y_0=n^a$, $a=.068$. Outside $O(X^{.170})$ integers,
$$
 |\mathcal U_5(Y_0)|>.0015W_{Y_0}
$$
with the same rough squarefree condition. Split at $m=n^{.66}$ using [B038](pass-038.md) above it and [C033](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5af8e51a3eebc267cde16639b64bca34460424c6/research/factor-geometry/pass-033.md) at $\theta=.5849,\ \epsilon=.0002$ below. Thus $L=.58485$ is available on the remaining small kernels, and [B023](pass-023.md) uses $B=.165$. As usual the zero tail-density case already gives pairs.

Keep $b=.545$, $T=.79$, [B035](pass-035.md)'s weight $w$ and [B042](pass-042.md)'s mass cells; $R=1-H_{8600}=.99785684959624$. For coarse $0\le j\le24$ and $33\le j\le37$ use B042's integral correction unchanged, with the new $L,B$. The maximum upper minus baseline is $-.00472756819656$ at $j=24$. For the remaining cells the following new test uses the **same shift** across a whole signed weight. Maximizing the shifted integrand point by point is not the test.

### Two exact moment identities

In [B027](pass-027.md)'s notation put $u=1/\beta$ and let $\delta=B-s$ under the probability measure $d\rho(s)/\beta$ on $[0,B]$. Then $0<u\le 2/B$. On the one hand, integration of $t\mu=\mu*(h\,dt)$ through $B$ gives
$$
 \mathbb E(B-\delta)=\mathbb E\int_0^\delta h(t)\,dt.
$$
On the other, for any compactly supported bounded step function $\psi$ on the positive half-line, extended by zero on the negative half-line, put $\Psi(t)=\int_t^\infty\psi(v)\,dv$. B027's identity above $B$ and Fubini give
$$
 u\int_0^\infty\psi(t)(t+B)\,dt
 =\int_0^\infty h(t)\big[u\Psi(t)+\mathbb E\psi(t-\delta)\big]\,dt.
$$
These identities are for the profile, not independence assumptions on actual prime factors.

### A checkable upper

On fine cell $175\le i\le230$ the mass $\int_0^a h$ is at least $A_i=a\cdot5i/650$. Let $v(t)$ be the [B035](pass-035.md) upper on the marker integrand before multiplication by $h$, zero off $[a,b]$; use its three multipliers with new $L$, allowance $5(i+1)$ and normalized cap $5(i+1)/650$. For $J,Z,q\ge0$, the normalized upper debit minus $R(6-2/b)$ is bounded by
$$
 J(5T/12+B/2)-ZA_i-R(6-2/b)
 +\max_{\substack{u\in\{0,2/B\}\\0\le d\le B}}
 \left\{q(B-d)+u\int_0^\infty\psi(t)(t+B)\,dt+
 2\int_0^\infty\left[v(t)-JK_T(t)+Z\mathbf1_{t<a}
 -u\Psi(t)-\psi(t-d)-q\mathbf1_{t\le d}\right]_+dt\right\}.
$$
Indeed subtract both identities, insert the parabolic upper and the mass lower, then use $0\le h\le2$ for each fixed shift. The expectation is bounded by a maximum, and convexity in $u$ allows just the endpoints.

For $202\le i\le230$ choose $(J,Z,q)=(4.955,6.247,.610)$ and on the thirteen successive intervals of width $.05$ starting at 0 use the values
$$
 1000\psi=(526,309,263,298,-221,-260,-311,14,287,559,60,-90,-121)
$$
and zero elsewhere. For $175\le i\le201$ choose $(4.9,5.535,.305)$ and halve the whole function.

For reproduction take $\Delta=.0001$, rounding $d$ down to a multiple of $\Delta$ and charging $2\Delta\,\mathrm{TV}(\psi)$ including endpoint jumps for the translated term. Both terms involving $q$ only increase on rounding down. Use all $1651$ grid shifts. Divide $[0,.815]$ into cells of width $\Delta$. On each cell $[l,r]$ use [B035](pass-035.md)'s $(1-l/b)m_{lr}/l$ on $[a,b]$, $K_T(r)$ (zero beyond $T$) and $\min(\Psi(l),\Psi(r))$. The shifted step and both indicators are constant in the interior. Beyond $.815$ the positive part vanishes. Compute the signed moment exactly by summing width times midpoint plus $B$ times the step value, i.e. $\sum_{\text{cells}}.05(\mathrm{midpoint}+B)\psi$. For a fast sum, tabulate prefix sums of the positive part for each possible step value separately and take differences on the translated intervals.

With scale $10^{14}$, rounding all upper costs up and subtractions down, the maximum is $-.0038156262\ldots$ at $i=202,\ u=2/B,\ d=0$; on the halved group it is $-.0046888736\ldots$ at $i=201,\ u=2/B,\ d=.0641$. Thus the normalized weight eventually exceeds $.0038$. The positive cap $2.331$ proves the result. The large-kernel count remains a genuine exception estimate, not elimination of those kernels.

## B2. A prime-linear divisor estimate beyond the square-root scale on selected moduli

Now $Y$ denotes input scale. Fix nonnegative smooth compactly supported $F,G$ in $(2.5,2.6),(1,1.05)$ respectively with positive integrals; put $W=F(p/Y)G(k/Y)$, $I=Y^2\int F\int G$. Thus $n=p-k$ lies in $(Y,2Y]$, $n/2<k\le n$, $Q=p+k(k-1)$. With [B042](pass-042.md)'s $\Theta,g$ let
$$
 T_d=\sum_{p,k}W\Theta(p)\mathbf1_{d\mid Q}.
$$
For every fixed $A,C>0$,
$$
 \sum_{d\in\mathcal D}\tau(d)^C|T_d-g(d)I|\ll_{A,C,F,G}Y^2/\log^A Y,
$$
where $\mathcal D$ includes **all squarefree** $d\le Y^{.999}$ and additionally odd squarefree $Y^{.999}<d\le Y^{1.012}$ having a divisor $Y^{.30}\le r\le Y^{.33}$. This is a pooled selected region, **not** full level $1.012$. The primality condition is opposite to B042.

### Arithmetic mode

Even $d$ vanish on both sides. For odd $d$ put $e_d(x)=\exp(2\pi ix/d)$,
$$
 K_{d,h}(p)=\sum_{a(a-1)\equiv-p\bmod d}e_d(ha).
$$
Poisson in $k$ gives $T_d=(Y/d)\sum_h\widehat G(hY/d)\sum_p\Theta(p)F(p/Y)K_{d,h}(p)$. For $h=0$,
$$
 K_{d,0}(p)=\sum_{e\mid d}\chi_e(1-4p)
$$
with Jacobi symbols. The mean of each symbol over units $p\bmod e$ is $\mu(e)/\varphi(e)$ since summing over all residues gives zero at each prime and the omitted value is 1. These means sum to $d g(d)$. All actual primes here are units: in the additional range write $d=rs$ so both factors are below $Y$.

After summing $1/d$ over multiples the cost at $e$ carries weight $\ll\tau(e)^C(\log Y)^{O_C(1)}/e$. Below $\log^B Y$ use Siegel–Walfisz with arbitrary log precision. Above it the proposed means have negligible weighted sum for sufficiently large $B$. For $e\asymp E$ up to $Y^{.1}$ apply the ordinary primitive character large sieve to $\chi_e$ on $4p-1$ (the sign twist is scalar). By Cauchy the weighted absolute sum divided by $Y$ costs
$$
 \ll (\log Y)^{O_C(1)}E^{o(1)}(E^{-1/2}+\sqrt{E/Y}).
$$
For larger $E$ use [Heath-Brown's quadratic large sieve, (2)–(3) here](https://arxiv.org/pdf/2505.09637) on the same coefficients; the square-pair norm is $O(Y\log^3Y)$ without a squarefree assumption on $4p-1$. The result is $Y^{o(1)}(E^{-1/2}+Y^{-1/2})$. This proves the arithmetic term with the stated precision.

### Nonzero modes and the factorized modulus

Rapid decay and $|K_{d,h}|\le\tau(d)$ dispose of all nonzero modes for $d\le Y^{.999}$ and all $|h|>Y^{.013}$ elsewhere. In the remaining range fix one allowed factorization $d=rs$, $Y^{.669}\le s\le Y^{.712}$. We claim
$$
 \left|\sum_p \Theta(p)F(p/Y)K_{d,h}(p)\right|\ll Y^{.985+o(1)}
 \quad(1\le |h|\le Y^{.013}).
$$
This pays all the frequencies after the $Y/d$ prefactor and the sum over moduli.

Replace $\Theta(p)$ by $\Lambda(p)\mathbf1_{(p,d)=1}$ at cost $Y^{.5+o(1)}$. Use B042's convolution on $p=ml$ with $T=Y^{.20}$. In both short-variable terms $m\le Y^{.4}$, $L\asymp Y/m\gg Y^{.6}$ and $l$ has coefficient $1$ or $\log l$ on units. Completing $K_{d,h}(ml)$ on unit $l$ costs
$$
 \ll Y^{o(1)}\sqrt{d(h,d)}(1+L/d).
$$
Indeed for a prime $t\mid d$ the complete additive transform is a quadratic Gauss sum over $a\ne0,1$ with phase $u h a+v a(1-a)/m$ for $u$ a unit. It costs $O(\sqrt t)$ except possibly if $t\mid h$, when the trivial bound suffices. Use CRT, Fourier completion and partial summation for the weights. The cost divided by $L$ is at most $Y^{-.087+o(1)}$.

For the last convolution take dyadic groups $m\asymp M,l\asymp L$, $ML\asymp Y$, $Y^{.20}\ll M\ll\sqrt Y$, $L\gg\sqrt Y$. Separate $F(ml/Y)$ by Fourier inversion on $\log(ml/Y)$ with bounded integrable transform. All coefficients are $Y^{o(1)}$. Cauchy in $l$ removes its coefficient and unit restriction. The squared sum divided by $(ML)^2$ costs at most $Y^{o(1)}$ times
$$
 M^{-2}\sum_{m,m'}\left|L^{-1}\sum_l K_{d,h}(ml)\overline{K_{d,h}(m'l)}\right|,
$$
with $m,m'$ units. Pairs with $(s,m-m')>Y^{.06}$ cost $Y^{-.06+o(1)}$ by union over divisors. For remaining pairs, the inner product sequence factors by CRT into $r$ and $s$ parts, with unit twists of $h$. Denote the $s$ part by $C_s(l)$. Cauchy by residue modulo $r$ as in [B039](pass-039.md) bounds the **square** of the inner normalized absolute value by
$$
 Y^{o(1)}\left(\frac rL+\frac1J\sum_{j=1}^J
 \left|L^{-1}\sum_{l,l+jr\text{ in interval}} C_s(l)\overline{C_s(l+jr)}\right|\right),
 \qquad J=\lfloor L/r\rfloor\gg Y^{.17}.
$$

For each $t\mid s$ prime, call it bad if it divides $h(m-m')$ or if the four residues $1/(4m),1/(4m')$ and these two minus $jr$ are not distinct modulo $t$. Outside the first condition, at most three classes of $j\bmod t$ are bad. Consequently shifts where the product of **additional** bad primes exceeds $Y^{.06}$ cost $Y^{-.06+o(1)}$: for a divisor $u$ of this size there are at most $3^{\omega(u)}$ classes modulo $u$, so sum the fractions $3^{\omega(u)}(1/u+1/J)$. For other shifts the total bad product $b$ is at most $Y^{.013+.06+.06}=Y^{.133}$.

At every good prime the complete sum of the four root weights against **any** additive Fourier twist in $l$ costs $O(\sqrt t)$. Indeed it is a sum on
$$
 x_i^2=1-4m_i(l+\delta_i),\qquad
 (m_i,\delta_i)\in\{m,m'\}\times\{0,jr\}
$$
with phase $v l+\sum_i u_i x_i+\text{constant}$, every $u_i$ nonzero modulo $t$. The four distinct simple zeros make the four squareclasses independent over $\overline{\mathbb F}_t(l)$, hence the curve is geometrically integral of degree 16 over the line. The affine part is smooth by the Jacobian criterion. Its smooth completion has genus 5 by tame Riemann–Hurwitz: four finite branch points and infinity, each inertia order 2 (at infinity the ratios of the linear functions are local squares over the algebraic closure). The phase is nonconstant by the sign involutions; its only possible poles are at infinity of order at most $2<t$. Thus it is not an Artin–Schreier difference. Apply [Bombieri's curve bound, Theorem 5 in §2.2](https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.68/LIPIcs.ICALP.2026.68.html), omitting at most a bounded number of infinity points.

At bad primes use $O(t)$. Completion modulo $s$ therefore bounds the normalized shifted sum by
$$
 Y^{o(1)}(\sqrt{sb}/L+\sqrt{b/s})\ll Y^{-.0775+o(1)}.
$$
Including the excluded shifts, then pairs, and taking the two square roots loses down to a saving $Y^{-.06/4+o(1)}=Y^{-.015+o(1)}$. This establishes the claim. It does not yet estimate the parity-sensitive contribution outside the selected moduli.
