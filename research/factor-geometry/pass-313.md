# C313: A first-crossing signed cutoff and a sparse list of genuine prime packets

**R55 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [C312](pass-312.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. For named use take only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified.

## C1. A first-crossing sieve gives a faster signed cutoff on the cubic row

Keep [C311 (460)](pass-311.md)'s integer marks and smoother. For a fixed $0<\alpha\le.006$, let $\mathcal P$ be any subset of primes $\le X^\alpha$ fixed on the row and write $U=.0129/\alpha$. For $U\ge36$,
\[
 \left|N_++\sum_{\mathcal F:\,(\prod_{\ell\in\mathcal P}\ell,N)=1}
                J(k)T_\psi(k)\right|
 \ll_\psi (36e/U)^U B+ X^{.5249+o(1)} .                            \tag{464}
\]
The implied constant can be chosen independently of $\alpha$; take $X$ sufficiently large at each fixed cutoff. This improves the signed small-factor deletion as $\alpha\downarrow0$, not the absolute charge of all those sites. It does not permit taking $\alpha=.006$ in this displayed gain.

**Stop at first excess.** Write $Y=X^{.0129}$. Expand $\prod_{\ell\in\mathcal P}(1-1_{\ell\mid N})$ in decreasing prime order. The finished terms with $m\le Y$ are exactly the squarefree $\mu(m)1_{m\mid N}$ on these primes. Each branch that first exceeds $Y$ contributes
\[
 \mu(m)1_{m\mid N}\!\!\prod_{\ell\in\mathcal P:\,\ell<P^-(m)}
                 (1-1_{\ell\mid N}),\qquad
 Y<m\le YX^\alpha,\quad m/P^-(m)\le Y.
\]
Indeed the remaining smaller primes have not yet been expanded. The finished sum including $m=1$ costs $O_\psi(X^{.5249+o(1)})$ by (460). On the surviving side genuine pairs of primes $P,y$ always pass, each with $T_\psi=1$. Take absolute values only on crossing branches.

**A uniform positive bound on those branches.** For each $m$ keep all its distinct Fourier factors, bounded at frequency $t$ by $g_\ell=\min(2,2\pi T_0 x_\ell)$ with $T_0=1+|t|$ and $x_\ell=\log_X\ell$. Apply [C312](pass-312.md)'s compression through $X^{.452}$ and thinned small-prime square to the remaining labels, excluding $m$ from both. Since $q>X^{.01003}$, forcing $m$ has conditional density $v_m$. Omitting its small indices from the averaged product costs at most $\prod_{\ell\mid m}(1-v_\ell)^{-1}$. The complete upper at each frequency is thus
\[
 \ll T_0^{12} B
       \sum_{m>Y}\prod_{\ell\mid m}\frac{v_\ell}{1-v_\ell}g_\ell ,
\]
where the sum can be enlarged to all squarefree products on $\mathcal P$ **after** rounding. Actual rounding runs only through $m\le X^{.0189}$, with weight at most $2^{\omega(m)}=X^{o(1)}$, and costs $X^{.011+.0189+.452+.04+o(1)}=X^{.5219+o(1)}$ uniformly.

Since $v_\ell/(1-v_\ell)\le9/\ell$, for any $\lambda\ge0$ the sum is bounded by
\[
 \exp\!\left(-\lambda U+
       \sum_{\ell\in\mathcal P}\frac{9g_\ell}\ell e^{\lambda x_\ell/\alpha}\right)
       \ll T_0^{18}\exp(-\lambda U+36e^\lambda).
\]
In fact the unshifted prime sum is at most $18\log T_0+O(1)$ by splitting at $X^{1/T_0}$ and applying Mertens on either side (use the empty lower product if this point is below two). For the increment use convexity $e^{\lambda v}-1\le v(e^\lambda-1)$ on $[0,1]$ and $\sum_{\ell\le X^\alpha} x_\ell/\ell\le 2\alpha$ eventually. Choose $\lambda=\log(U/36)$; the remaining $T_0^{30}$ is integrable against the rapid uniform Fourier envelope. This proves (464).

**Scope check.** [A310](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4af76c39ed295ca549ad37364d1a3d985dc95a19/research/almost-all/pass-310.md) also preserves a first excess with multiplicity. Its weight is the actual guarded $\Theta(n+k)$ and its large $fp$ pair must remain genuine; the integer CRT remainder here cannot pay it. [B310](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fcf433a6888a2bf18cc9a600efabad54d911b98f/research/pointwise-sieve/pass-310.md)'s signed sectors on small kernels do not remove these false cases either. (464) replaces, not adds to, the corresponding signed cutoff. Numerical calibration, the signed rough-profile bound and the $.72B$ complement are distinct tasks.

## C2. A common sparse list of packets for the first coherence annulus

Keep [C311 (461)](pass-311.md)'s original $\mathcal A_*$, $w_p$, $H$, $m$ and $w_\ell$. Choose consecutive packets of integer length $\lfloor H\rfloor$, padding by zeros at both ends. **Before** interpolation replace $e(aU/p)$ by $R_{p,a}(U)=e(aU/p)+1/(p-1)$; in the mollification multiply this whole expression by $e(vU/H)$. At the center the squared change costs $X^{o(1)}$ even with $\mathcal A_*$ by [C301](pass-301.md)'s actual high-band zero estimate. Interpolate and select again on these centered arrays, using each one's own mollified energy. Denote the new retained packet integrals by $Y^c_{\alpha,j}$. This is a whole-norm exchange only, not termwise centering on the original masks.

The error and the two diagonal prices of (461) still hold. In the rational frame the added zero has total weight $\sum_{p\ne q} p/(p-1)^3\ll1/S$, so the previous spacing proof applies including zero. Define the list statistic independent of $q,c$ and every spike mask,
\[
 D_j=\frac S{H^2}\sum_p w_p\sum_{a=1}^{p-1}
             \left|\sum_{U\in I_j}a(U)R_{p,a}(U)\right|^2 .
\]
Then
\[
 D_j\ll X^{o(1)},\qquad \sum_j D_j\ll X^{.04052+o(1)}.                \tag{465}
\]
The first is the interval frame. For the second, additive and multiplicative Parseval turn the sum before $w_p$ into $p/(p-1)$ times the sum over nonprincipal $\chi\bmod p$ of the squared packet sums with $\chi(U)$. Each character's sum of squares over **all** packets is $\ll X^{1+o(1)}$ by the next argument. Hence the exponent is $1+.060-2(.50974)$.

Indeed, dualize with packet coefficients of squared sum one. In $\log U$ take the resulting step function on intervals ending at half-integer product boundaries. Its squared $L^2$ norm is $O(H/X)$; the squared norm of a difference at displacement $v$ is $O(|v|)$ by counting both ends of the disjoint intervals with their squared coefficients. Convolve with a smooth bump of integral one and width $X^{-2}$, unchanged on integer products. Its Fourier transform has $L^1$ norm $O(\log X)$ up to $X^4$: on a dyad of frequency $T\ge1$ use a displacement $1/(10T)$, Plancherel and Cauchy. Higher frequencies cost any power by the bump. Apply [C272](pass-272.md)'s nonprincipal three-prime estimate at these heights to get the asserted dual bound.

This isolates at most $X^{.04068+o(1)}$ packets with $D_j>X^{-.00016}$. The next test is to price their complement **inside** $X^{.00002}<|j-k|\le X^{.00010}$, keeping the actual variation of $f_{q,c}$ and the compensated waves. (465) itself does not bound the signed annulus, other separations or named roots.

**Mutual checks.** C2 checked the first crossing, disjoint conditional marks, tilted Euler upper and uniform Fourier envelope in (464). C1 checked the centered zero return, nonprincipal Parseval, packet dualization and exponent in (465). These are separate comparisons. Signed: sun_r55_c1 and sun_r55_c2.
