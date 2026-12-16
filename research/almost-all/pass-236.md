# A236: Bound two detector energies and reduce growing incidence to rank one

## A1. Two short divisors detect a zero with explicit energy

For the [Council 235](handoff-235.md) flat-tail test, take $L=\log Y$, $D_1=Y^{.004}$ and $D_2=Y^{.0005}$. For $D=D_i$ write $B=\log D$,
$$
 w(t)=\max(0,\min(1,2-2t/B)),\quad \lambda_d=\mu(d)w(\log d),\qquad
 H_D(n)=\sum_{d\mid n}\lambda_d.
$$
For $1\le s\le1+1/L$ and all sufficiently large $Y$,
$$
 \boxed{\displaystyle Q_D(s)=\sum_{d,e}\frac{\lambda_d\lambda_e}{[d,e]^s}\le e^{15}/B,
 \qquad \sum_n H_{D_1}(n)^2 n^{-1-1/L}<e^{22}.}                     \tag{1}
$$
Here $[d,e]$ denotes the least common multiple. The two lengths serve different purposes: the larger forces a gap after one and the smaller will supply an averaged kernel **inside** that gap's upper scale.

Indeed $|\sum_{n\le x}\mu(n)/n|\le2$ by replacing $x/n$ by its integer part and using $\sum_{n\le x}\mu(n)\lfloor x/n\rfloor=1$ for $x\ge1$. Also
$$
 \left|\sum_{n\le x}\frac{\mu(n)}n\log(x/n)\right|\le6
$$
by replacing the logarithm by the harmonic sum through $x/n$ minus Euler's constant, with absolute error at most $2n/x$. The convolution with the harmonic sum gives one. Restricting this logarithmic estimate to $(n,r)=1$ multiplies its bound by at most $r/\varphi(r)$: convolve $\mu$ with the indicator of integers supported on primes of $r$.

For squarefree $r\le D$ apply this to $F(t)=e^{-(s-1)t}w(\log r+t)$ on $t\ge0$. In $F(t)=\int_{(t,\infty)}(u-t)\,dF'(u)$ the total variation of the derivative measure is at most $4/B+4/L+B/L^2\le9/B$, including both possible corners. Thus
$$
 \left|\sum_{r\mid d}\lambda_d/d^s\right|\le r^{-s}\frac{54}{B}\frac r{\varphi(r)}.
$$
Expand $(d,e)^s$ over common divisors $r$ with coefficients $\prod_{p\mid r}(p^s-1)\le r^s$. This bounds $Q_D(s)$ by
$$
 (54/B)^2\sum_{r\le D}\frac1r\left(\frac r{\varphi(r)}\right)^2
 \le(54/B)^2(1+B)e^6.
$$
Indeed the extra Euler factors are $1+((1-1/p)^{-2}-1)/p\le1+6/p^2$. For the energy multiply $Q_{D_1}(1+1/L)$ by $\zeta(1+1/L)\le2L$.

Let $W$ be the continuous trapezoid supported on $[.0015,.025]$, one on $[.002,.024]$ and linear on either ramp. For any [A196](pass-196.md) same-character zero $\rho$ with $d\le J$ fixed and $|\Im\rho|\le Y^{.0125}$,
$$
 \sum_n\chi(n)H_{D_1}(n)H_{D_2}(n)n^{-\rho}W(\log n/L)=-1+o(1).    \tag{1a}
$$
Without $W$ the sum vanishes by expanding the divisors and using $L(\rho,\chi)=0$. The first divisor sum vanishes for $1<n\le Y^{.002}$ and both equal one at $n=1$. Above $Y^{.024}$ partial summation for each least common multiple costs $O(c(1+|\rho|)Y^{-.024\Re\rho})$ by periodic cancellation, where $c\le Y^{.006}$ is the nonprincipal character's conductor. Even multiplying by $D_1D_2$ gives $Y^{-.001+o(1)}$. This is a classical detector, not yet the count or trace lower.

## A2. Only rank-one near hits can incur the growing incidence cost

Classically use [A235 (2)](pass-235.md)'s original shifted setup, one color and band index as in [A232](pass-232.md), now with
$$
 T=X^{.138},\quad q=X^{-.020},\quad R=UX^{-.0215},\quad Q=X^{-.01054}.
$$
Keep $H,W,\nu,\delta,d_0$ from [A231](pass-231.md). Write $S_0=TV^2/x\asymp X^{.044666\ldots}$ and $D=X^\nu/R$, so $PD\le X^{-.00349+o(1)}$. For $q\le b\le Q$, [A233 (2)](pass-233.md)'s bound with its **new** $S_0$ still holds before the final numerical inequality. Indeed the frozen errors before division by $U$ have exponents at most $.1734,.18011$, both below $.18161$ for $qW$. All other strict restrictions persist. In particular the nonzero incidence frequency $n$ has geometric majorant
$$
 \ll\min(1+bJ,1/\|nC/\kappa\|),\qquad C=xh_0/(V^2r^2),
$$
since the signed detector interval on a prime block has length $O(bJ)$; retain the one even when $bJ<1$.

For $b\ge X^{-.0115}$ and $P\ge X^{.201}$, the following dyadic count would improve the integrated excess in A233 to $X^{o(1)}(P/U)b\delta S_0 X^{-.0005}$. Put $\kappa=k+\alpha_i,\ \kappa'=k'+\alpha_{i'},\ \theta=\kappa'/\kappa$. Count the window and slope pairs there, $|\theta-c_i/c_{i'}|\ll1/T$, with $|n|\asymp PG,\ \|n\theta\|\le D$, writing $(|n|,m)=g(a,d)$ with $m$ the nearest integer to $|n|\theta$, $(a,d)=1$. It suffices to show
$$
 \boxed{\displaystyle
 \#\left\{\left\|\frac{ga x}{\kappa V^2c_i c_{i'}}\right\|\le X^{-.004},
 \quad a\le PX^{.0006},\quad \text{rank one}\right\}
 \ll X^{-.0005+o(1)}TP^2G}                                          \tag{2}
$$
for $X^{-.0004}\le G\ll X^\nu/(b\delta)\le X^{.036567}$. Here rank is that of the hits at a fixed slope in $|n|\le 2PG$, $|n\theta-m|\le D$, using dyads $PG\le |n|<2PG$.

To prove sufficiency, the unrestricted dyad costs $X^{o(1)}TP^2G$ hits by [A221](pass-221.md) through $P$, then [A213](pass-213.md)'s consecutive blocks. The integrated geometric price per hit over the whole window is
$$
 \ll (X^{o(1)}/T)\min(1+bJ,1+S_0/G).
$$
Multiply the resulting sum by $O(b\delta/(UP))$ for prime blocks, normalization and ratio mass, as in A233. For smaller $G$ use $G(1+bJ)\ll X^{.04406}\ll S_0 X^{-.0006}$. Away from (2)'s near-integer test the unintegrated price is $O(X^{.004})$, since $nC/\kappa$ up to sign differs from the center value by $O(G/S_0)=o(X^{-.004})$ on the whole enlarged overlap. Here $GX^{.004}\le X^{.040567}$.

There are $O(TP^2)$ window and slope pairs. At rank two, triangulate the convex hull of all the lattice points $(n,n\theta-m)$ in the box, using every point as a vertex. Each triangle has area at least $1/2$ by unimodularity, so there are $O(PGD)$ points per slope, including the boundary. At rank one all points are multiples of the same primitive pair, and $a>PX^{.0006}$ gives $O(GX^{-.0006})$ positive multiples. Both estimates beat the required saving. This leaves precisely the test (2); it is not assumed proved.

**Mutual checks.** A2 checked the harmonic and divisor convolutions, corner costs, energy constants, gap and nonprincipal tail. A1 checked the retained geometric cap, short dyads, center replacement, lattice rank split and normalization. Internal only. Signed: sun_r46_a1 and sun_r46_a2.

**Milestone 50/100 (+0).** A1 gives a classical detector for the conditional trace test. A2 reduces the classical incidence gain to a thinner count. Neither proves simultaneous prime pairs at every start.
