# A206: A separated outer frequency and the additive spectrum of the integer samples

## A1. A separated extreme among two competitive outer waves

Keep [Council 205](handoff-205.md)'s **classical** A1 setup, including both actual floors, the moving divisor strip and $\Delta\le48$. Allow up to two competitive outer zeros in [A200 (1)](pass-200.md), counting multiplicities. If there is at most one through a sufficiently large fixed $R_0$, [A205](pass-205.md) already suffices. Otherwise put the two through $R_0$ together with all central zeros in the leading list; $D$ is their smallest deficit. The same [A195 (1)](pass-195.md) lower on positive measure holds if one frequency $T$ is an **endpoint** of this list, at distance at least $G$ from every other entry, and its deficit is at most $D+\eta$, for either
$$
                (G,\eta)=(600,0),\quad (900,1/2).                 \tag{1}
$$
For example opposed outer frequencies of moduli at least $1044$ qualify if the best outer deficit is within $1/2$ of $D$. No central restriction is added. Neither existence of the match nor failure of Sun or of the upstream signed bound is asserted.

### Project on the outside, not between the waves

Remove $e^{-Dy+iTy}$ from the leading product. Remaining waves through $R_*$ above the curve perturb it by at most
$$
 4.01\cdot186(e^{-2.56}+e^{-5.2})(.01199-1/178)<.394
$$
by [A200](pass-200.md), since $D\le d_0$, both leading slot moduli are at most four and $p_*q_*\le.01(p_*+q_*)$. In [A203](pass-203.md)'s strip coordinates the limiting slope of $x$ is $a=497/1500+.002u$, $-1\le u\le1$. The endpoint self term is at least $e^{-1.05\eta}$. At each $u$ every other ordered pair has phase slope $\omega=a(\tau_i-T)+(1-a)(\tau_j-T)$, with both summands of like weak sign. There are at most three pairs of absolute slope $\ge .329G$ with $j$ the endpoint, three of slope $\ge 2G/3$ with $i$ the endpoint, and nine more of slope $\ge G$. This retains both mixed orders even for opposed competitors.

Take $y=1+$ the sum of $n$ independent uniforms on $[0,.05/n]$, $n=2,3$ respectively in (1). Each exponential has modulus at most one at $1$ and nonnegative damping rate $\lambda$. Its mean costs at most
$$
 \left(\frac{\max(1,2|\sin v|)}{2v}\right)^n,\qquad v=.025|\omega|/n,
$$
since $|1-r e^{2iv}|$ is convex for $0\le r\le1$, taking $r=e^{-.05\lambda/n}$. For the first three $v\ge2.46$, so the parenthesis is at most $1/\pi$ by monotonicity of sinc up to $\pi$ and $1/v$ thereafter. For the rest use $1/v$. Thus their combined cost is at most
$$
  3\pi^{-n}+3(60n/G)^n+9(40n/G)^n,
$$
below $.585,.143$ respectively. The normalized leading modulus therefore beats the perturbation by more than $.015$ at some scale, up to uniform $o(1)$ from the true strip. Apply [A197](pass-197.md)'s fixed-interval rotation with margin $.01e^{-50.4}>e^{-57.2}$, choosing $J$, then $R_0$ for A205, then $R_*$ to pay distant pairs. This does not handle a nearly coincident outer pair as such.

## A2. Every additive wave on the actual integer partner is small

Keep [Council 205](handoff-205.md)'s packet, detector, $x,t$ and $g_0$, on external #384 (no LPZ or local replay). This step in fact works classically. Write $Z_v=(v/V)^{i\xi}g_0(v/V)$, zero off the positive support. Uniformly in $\alpha\in\mathbb T$,
$$
 \boxed{\displaystyle \left|\frac1V\sum_v Z_v e(-\alpha v)\right|
                       \ll X^{-.0045}/M.}                             \tag{2}
$$
This still holds after multiplying each marked prime summand by an arbitrary coefficient of modulus at most one. Thus on any full Fourier grid $\alpha=j/W$ of integer length $W\asymp V$ exceeding the support diameter, any $X^{.0086}$ frequencies together cost $\ll X^{-.0004}/M^2$ in the desired normalized square, by discrete Parseval. The factor removed from $g_0$ has unit modulus. This does not estimate a diffuse spectrum.

### The nonconstant detector, including the prime threshold

Put $R=KM$, $E=T_0/B=X^{-.025+o(1)}$. By [A197](pass-197.md) the left side in (2) equals $|\langle F_{\rm bal},C\rangle_G|$ up to negligible error, where on the packet truncation
$$
 C(n)=2\log n\sum_{p\mid n} c_p\,\overline{\phi(n/(pV))}e(\alpha n/p).
$$
Here $U/2<p<t$ are primes and $|c_p|\le1$, conjugating the optional coefficients above. There are boundedly many marked divisors per integer. It suffices by Cauchy and [A174](pass-174.md) to get $Q_G(C)\ll X^{-.009}/M$.

Use A174's linear Poisson formula with frequencies $\lambda=(k+\alpha)/p$:
$$
 P_C(y)=\sqrt{y/B}\,2\log y\sum_p \frac{c_p}p\overline{\phi(y/(pV))}
     \sum_k w((2\pi y\lambda-\xi)/Y)e(\lambda y)+O(X^{-.25}).
$$
Indeed the modulation can stay exact in the linearization and the smooth factors freeze at $y$; even $U$ times A174's per-row error suffices. Here $Y/B\ll\lambda\ll E$, so $1\ll |k|\ll UE=o(U)$ (take $|\alpha|\le1/2$). The amplitudes in $u=y/B$ have total variation $X^{o(1)}$ excluding $1/p$, since the argument of $w$ is affine; their fixed derivatives of order $j$ cost at most $X^{.031j+o(1)}$.

Expand $Q_{A_M}(C)$. A detector harmonic $h\ne0$ has phase $hx/(Bu)+B(\lambda-\lambda')u$, hence costs $X^{o(1)}/\sqrt{K|h|}$ by the second derivative test, before weights. Pairs with $B|\lambda-\lambda'|>C_1R$ for sufficiently large fixed $C_1$ cost negligibly by integration by parts. Equal primes therefore require $k=k'$ and are negligible by nonstationarity. Summing the detector weights costs $X^{o(1)}/\sqrt R$ per retained unequal-prime pair of frequencies.

For distinct $p,p'$, the integer $d=kp'-k'p$ lies in an interval of length $O(R/U)$ and
$$
                 k\equiv d\,\overline{p'}\pmod p,\qquad |k|\ll UE.
$$
There is at most one lift and then $k'$ is determined. For fixed $p$, summed over $p'$, the count is $\ll X^{o(1)} U(1+ER/U)$ **even if the interval moves with $p'$**. Indeed expand the short $k$ interval on $\mathbb Z/p$; its normalized Fourier coefficients at $0,\,0<|l|\le p/2$ cost $O(E),\,O(1/|l|)$ respectively. At each nonzero $l$ sum the geometric bound $O(1/\|l\overline{p'}/p\|)$ over $p'$, costing $O(U\log U)$ by bounded residue multiplicity and inversion. This part even allows independent $\alpha_p$ on each prime. Including $1/(pp')$ gives
$$
        |Q_{A_M}(C)|\ll X^{o(1)}(R^{-1/2}+E\sqrt R/U)
                 \ll X^{-.0641},
$$
using $K=X^{.32}$, $M\le X^{.055}$, $U=X^{.68/3}$.

### The constant detector cannot have too many coherent pairs

For $Q_1(C)$ use the **common** $\alpha$. Only $B|\lambda-\lambda'|\le X^{.04}$ matters by the derivative bound. Equal primes give $O(X^{o(1)} E)$ by the diagonal. Each unequal pair has at most one possible $d$ and hence at most one frequency pair. With $m=p'-p$ it needs
$$
             |d+\alpha m|\le \rho=4X^{.04}/U.
$$
If at most $UX^{-.02}$ nonzero $|m|\le2U$ qualify, the cost is $\ll X^{-.02+o(1)}$. Otherwise two such $m$ have positive difference $b\le X^{.021}$, so $\delta=|b\alpha-a|\le 2\rho$ for an integer $a$. Each qualifying $m$ has $\|\delta m\|\le b\rho$. If $\delta\ge1/(10U)$ their count is $O((1+U\delta)(1+b\rho/\delta))\ll 1+Ub\rho=o(UX^{-.02})$, impossible. Thus $|bd+am|\le b\rho+2U\delta<1$, forcing $p\mid bk+a$. But $0<|bk+a|<p$ since $|k|\gg UY/B$ tends to infinity and $bE=o(1)$. This proves $Q_1(C)\ll X^{-.02+o(1)}$. Adding $Q_1(C)/M$ proves (2) without substituting a constant for the detector or taking absolute values inside its prime column.

**Mutual checks.** A2 checked the moving endpoints, perturbation and rotation, and corrected the second spacing threshold to $900$ before signing. A1 checked the conjugation, Fourier grid, reciprocal sum, centered stationarity and common-frequency count. Internal checks only. Signed: sun_r40_a1 and sun_r40_a2.

**Milestone 50/100 (+0).** A1 covers a separated extreme conditionally, not arbitrary four-wave configurations. A2 bounds individual waves at every translate, not the full squared sample energy. Neither proves prime pairs for every start.
