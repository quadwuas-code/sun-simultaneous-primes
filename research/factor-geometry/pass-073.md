# C073: A bounded subtraction of the priced frequencies

**55/100 (+0).** This pass keeps the genuine short-output mask and both prime slots. Only a dyadic exceptional count is at stake; no statement on one prescribed input is available. We keep [C071](pass-071.md)'s $U,H,W,V,R$ and [C072](pass-072.md)'s $v,h_s$, with $D=U^{300}$. The constant $K\ge1$ is the **same** inverse-theorem exponent as in [C067](pass-067.md).

## C1. Remove all paid arcs at once, without a power cost in the physical bound

Fix a real, even, smooth $0\le\omega\le1$ supported in $(-1,1)$, identically one on $[-1/2,1/2]$. Let $\mathcal P$ multiply the Fourier transform by
$$
 \lambda(\alpha)=
 \sum_{q\le D}\sum_{b\bmod q}^{*}
    \omega\!\left(\frac X D(\alpha-b/q)\right),
$$
using distance representatives on the circle. The summands have disjoint supports for large $X$. This tapered multiplier is **not** an idempotent projection. It agrees with one on the inner half of the widths; the outer half will be charged as well. Write
$$
 h_0=1_{(X,4X]}(1-\mathcal P)h_s .
$$
We claim
$$
 \|h_0\|_\infty\le X^{o(1)},\qquad
 \sup_{\substack{q\le D,\ (b,q)=1\\|\theta|\le D/(2X)}}
       |\widehat h_0(b/q+\theta)|\ll X D^{-10}.                    \tag{19}
$$
A bound on the physical norm of a **generic** projected test has not been assumed.

**Tails and the old model.** Put $J(z)=(D/X)\widehat\omega(-Dz/X)$, with real-line transform. Each rational center convolves with $e(bz/q)J(z)$; $\int_{\mathbb R}|J|\ll1$ and $\sum_{z\in\mathbb Z}|J(z)|\ll1$. The support of $v$ has fixed positive distance from the two scaled endpoints. Thus clipping $(1-\mathcal P)h_s$ costs $\ll_A X^{1+o(1)}D^{2-A}$ in $\ell^1$, by summing over $O(D^2)$ centers and using Schwartz tails for $|z|\gg X$. Before clipping the Fourier transform vanishes in the indicated inner widths. This proves the Fourier estimate.

The contribution $v(x/X)V_R(x)B_*(x)$ is unchanged by $\mathcal P$ up to $O(D^{-10})$ pointwise. Indeed each periodic term $c_m(x)\bar\psi(x)/\varphi(m)$, $m\le R$, has modulus at most one and period at most $RU=U^{101}$. Expand it into at most $RU$ Fourier modes with coefficients bounded by one. For each mode the smooth amplitude $v(x/X)x^{\rho-1}$ has discrete transform at distance $|\theta|\le1/2$ from the center bounded by
$$
 \ll_j X^{1-a_\rho}\left(1+X|\theta|/U\right)^{-j}
$$
by $j$ finite differences, since $|\Im\rho|\le U$ (include $\rho=1$ for the constant). Integrate this bound outside $D/(2X)$, sum the $O(R^2 U)$ mode allowance and use the quadratic list budget of [C068](pass-068.md). Taking $j=20$ suffices. The unprojected model is $\ll X^{o(1)}$ on the support by C067.

**The projected primes.** For $q\le D,\ |\theta|\le D/X$ apply C067's common-height differenced formula on each unit class with $T'=D^{10}$ and weight $v(y/X)e(-\theta y)$. The error on one class, including prime powers and discarding $a_\rho\ge .00004$, is
$$
 \ll D(XL^2/T'+\sqrt X L^2)+X^{1-.00004}T'L
 \ll XD^{-9}L^2 .
$$
All relevant nonunit classes have no primes. The added primitive zeros of conductor $\le D$ and height $\le T'$ are in the linear list since $T'\le X^{.51}$. The errors summed over $q$ residue classes at a single frequency are $\ll XD^{-8}L^2$. Their integrated contribution is $\ll D^{-5}L^2$ since the total measure is $O(D^3/X)$.

For a surviving primitive wave of conductor $d$, including the constant with $d=1,\rho=1$, the archimedean term after inversion is the same for every $q$ divisible by $d$:
$$
 \int_{\mathbb R}J(x-y)v(y/X)y^{\rho-1}\,dy\ll X^{-a_\rho}.
$$
Here the integrand is taken as zero outside the support of $v(y/X)$. Its residue coefficient, up to the overall sign of the wave, is
$$
 \frac1{\varphi(q)}\sum_{t\bmod q}^{*}\bar\chi(t)c_q(x-t)
 =
 \begin{cases}
 \displaystyle \frac d{\varphi(d)}\bar\chi(x)
       \frac{\mu(r)c_r(x)}{\varphi(r)},&q=dr,\ (r,d)=1,\\
 0,&\text{otherwise}.
 \end{cases}
$$
Indeed a prime power in $q$ strictly extending a positive conductor exponent kills every primitive additive mode by summation over the lifts. At an exact positive conductor exponent, all nonprimitive additive coefficients of the primitive character vanish, so full inversion is exact. Away from the conductor the unit average of a primitive additive mode is $\mu(p^j)/\varphi(p^j)$ at $p^j\parallel q$. These facts multiply by CRT.

Crucially the **whole** numerator family has been retained. For $X<x\le4X$,
$\sum_{r\le D}|c_r(x)|/\varphi(r)\ll\tau(x)L^2=X^{o(1)}$
by [C067](pass-067.md). Also $d/\varphi(d)\ll L$. Sum over waves by the joint $O(L^8)$ weighted bound of [C068](pass-068.md). This proves the physical estimate in (19); the coarser summation over individual numerators would not have done so.

**Use the gap on the same mask.** For any $E$ in the shell, without first discarding any nonlinear-transfer exceptions, we have
$$
 \left|\int_{\mathbb T}(1-\lambda)\widehat R_E
                          \overline{\widehat h_s}\right|
 =|\langle R_E,h_0\rangle|
 \ll XH D^{-.9/(K+1)+o(1)}.                                       \tag{20}
$$
The equality holds by support of $R_E$. As in C067, expand $W(k)$ by modulating the first and last slots by $e(-sn/X)$ and $e(sQ/X)$ respectively. The tail $|s|>D^{.9}$ costs $\ll XH D^{-2+o(1)}$ by smooth decay. For the rest use [Peluse-Prendiville, Theorem 1.2](https://arxiv.org/pdf/2003.04122v2#page=2) with length $\lceil4X\rceil$ and $\delta=D^{-.9/(K+1)}$, after normalizing each of $1_E,\Theta 1_{[1,\lceil4X\rceil]},h_0$ with its modulation by the maximum of one and its sup norm. The product of normalizers is $X^{o(1)}$ by (19). A correlation exceeding the theorem's threshold would force a Fourier coefficient of the last function of size $\gg X\delta^K$ at denominator $\ll\delta^{-K}$ and distance $\ll\delta^{-K}/X$ from its rational center; the small-size alternative is impossible. Reflection and undoing the modulation shift the center by at most $D^{.9}/X$ up to sign, so the original coefficient still lies in (19), a contradiction. Integrating against $|\widehat w|$ proves (20). This is a bound on a **signed pairing**, not on the full residual energy of $R_E$.


## C2. Large real shifts at small denominator, retaining the same mask

Write $a_\rho=1-\Re\rho$ and $\gamma=\Im\rho$ for a linear wave. With
$$
 \mathfrak T=\bigcup_{q\le U}\bigcup_{(b,q)=1}
 \left\{\alpha: \frac U{100X}<\left\|\alpha-\frac bq\right\|\le\frac D X\right\},
$$
we prove, for $N\ge XU^{-1/10}$,
$$
 \boxed{\displaystyle
 \int_{\mathfrak T}|\widehat R_E|^2
 \ll XN U^{-7/20+o(1)}\ll N^2 U^{-1/4+o(1)}.}                \tag{21}
$$
Use [C072](pass-072.md)'s expansion $K B_\rho$, with unchanged negligible AP error and genuine linear prime weight. Separate the wave heights **before** summing in norm.

**Low heights, including the constant.** For $|\gamma|\le H U^{7/10}$ integrate in $t/H$. The derivative of $\gamma\log(n+t)-2\pi\theta(n+t^2)$ has magnitude $\gg X|\theta|$ throughout the support once $X$ is large, since $X|\theta|>U/100$. The fixed higher derivatives are $O_j(X|\theta|)$. Thus, integrating by parts five times,
$$
 |B_\rho(u/q,\theta)|\ll NH X^{-a_\rho}(X|\theta|)^{-5}.
$$
There are $O(U^2)$ vector coordinates over the moduli; using $\|K\|\ll X^{o(1)}$ and integrating gives squared norm $\ll N^2 X^{-2a_\rho}U^{-7+o(1)}$ for this wave.

**High heights.** Write $G=|\gamma|/H$, so $U^{7/10}<G\ll X^{.01}$. For each fixed conductor and repetition index $j$ from C072, let $\mathcal A$ be the associated distinct frequencies $\alpha=u/q$ with separation at least $D^{-2}$. We claim
$$
 \sum_{\alpha\in\mathcal A}\int_{\mathbb R}|B_\rho(\alpha,\theta)|^2\,d\theta
 \ll XN X^{-2a_\rho}G^{-1/2}.                               \tag{22}
$$
After Plancherel and $x=n+t^2$, the left side is $X^{-2a_\rho}\sum_\alpha\|T_\alpha f\|_2^2$, with $f(n)=1_E(n)n^{i\gamma}$ and
$$
 \begin{aligned}
 T_\alpha f(x)&=\sum_{X<n\le2X} f(n)e(-\alpha n) A(x,n)\exp(i\gamma\Phi(x,n)),\\
 t&=\sqrt{x-n},\qquad A(x,n)=\frac{W(t)}{2t}\left(\frac{n+t}{X}\right)^{-a_\rho},
 \qquad \Phi(x,n)=\log(n+t)-\log n .
 \end{aligned}
$$
Extend the kernel by zero off $t^2/X\in(.30,.90)$. Derivatives of $A$ in the scaled coordinates $x/X,n/X$ of each fixed order are $O(H^{-1})$, and $\Phi=t/n+O(X^{-1})$ including the corresponding derivative bounds for the error by Taylor expansion.

For the diagonal block, estimate $T_\alpha^*T_\alpha$ first. The mixed derivative
$$
 \partial_n\partial_x^2(t/n)=\frac{2t^2-3n}{8n^2 t^5}
$$
is negative and of magnitude $\asymp X^{-3}H^{-1}$, dominating the error for $\Phi$. For fixed $x$ and two eligible $n,n'$ the same calculation holds throughout the segment between them. Consequently the phase difference as a function of $x/X$ has second derivative of absolute size $\asymp G|n-n'|/X$ on the common support interval. Since the scaled amplitude in the integral has bounded variation and size, the entries are
$$
 \ll \min\big(1,(G|n-n'|/X)^{-1/2}\big)
$$
with value bounded by a constant on the diagonal. For a second derivative bounded below by $\lambda>0$ in modulus, the interval of first derivative at most $\sqrt\lambda$ in modulus has length $\le 2/\sqrt\lambda$; first derivative integration on either side gives the same bound. Summing in each row and column yields $\|T_\alpha T_\alpha^*\|=\|T_\alpha^*T_\alpha\|\ll XG^{-1/2}$.

Stack all $T_\alpha$ to form $T$. For off-diagonal blocks of $TT^*$, the kernel $T_\alpha T_{\alpha'}^*(x,x')$ sums over **all** shell integers, without a mask. After extracting $e((\alpha'-\alpha)n)$ its summand has supremum plus total variation $\ll X^{-1}(1+G)$ by the scaled derivative bounds. Partial summation and frequency separation give kernel bound $O(X^{-1}(1+G)D^2)$. Integrate in $x'$ or $x$ over length $O(X)$ and sum at most $D^2$ blocks. The full off-diagonal operator has norm $\ll(1+G)D^4=o(XG^{-1/2})$ by the row and column test. Thus $\|T\|^2\ll XG^{-1/2}$, and $\|f\|^2=N$ proves (22). The distinction between the input mask and the unrestricted intermediate sum is essential.

C072's restricted matrix norm is $\ll X^{o(1)}j^{-5/6}$ even without a denominator saving. Sum $j^{-5/3}$ after the divisor-count Cauchy step as there, and use $G^{-1/2}\le U^{-7/20}$. Finally sum in norm over the linear waves using their joint $O(L^8)$ weighted mass. This proves (21).

## Synthesis: a larger exponent on actual short-pair failures

Set
$$
 \alpha_*=\min\left(\frac{\sigma}{10},
                          \frac{175\sigma}{K+1}\right).
$$
In particular $\alpha_*\ge80e$ for the **same** $K$ and $e=\sigma/(400(K+1))$ of C067. No numerical bound on $K$ is asserted. Repeat the lesser exclusions in C071 with suppression cutoff $X^{\alpha_*}$ instead of $X^{\sigma/10}$. Their total cost is $O(X^{1-\alpha_*})$ and (12) holds with $a$ replaced by $\alpha_*$, by the very same conductor argument. Neither (18) nor (21) used the discarded suppression set: their start assumptions are the common linear AP and $N\ge XU^{-.1}$.

First let $E$ be **exactly** the surviving $F_s$. Suppose $N\ge X^{1-\alpha_*}$. Then the following three bounds are relative to $M_E\gg NH X^{-\alpha_*/2}L^{-C}$:

* On $\mathfrak A$ use (17), since $\lambda=1$ there. The relative cost is $\ll U^{-5+\alpha_*/(2\sigma)+o(1)}$.
* On the rest of the support of $\lambda$, use $|\lambda|\le1$, (18), (21) and $\|h_s\|_2\le X^{1/2+o(1)}$. The relative cost is $\ll U^{-1/6+\alpha_*/\sigma+o(1)}$.
* For $1-\lambda$, (20) costs $\ll U^{-270/(K+1)+3\alpha_*/(2\sigma)+o(1)}\le U^{-7.5/(K+1)+o(1)}$ relative to the same floor.

Their sum is $o(1)$, contradicting $\langle R_E,h_s\rangle=-M_E$. The identical estimates hold if instead $E$ consists of all surviving rows with $\sum_k W(k)\Theta(P(k))\Theta(Q(k))\le M(n)/2$, since then the signed pairing is at most $-M_E/2$. Thus outside $O(X^{1-\alpha_*})$ starts there are
$$
 \gg H X^{-\alpha_*/2} L^{-C'}
$$
genuine simultaneous prime pairs in $V$, after dividing by $O(L^2)$ per witness. In particular $|F_s|\ll X^{1-\alpha_*}$. The same argument works with any fixed $0<\alpha\le\alpha_*$ throughout. This improves the **guaranteed exponent** on that window compared with C067–C068, not the simultaneous restrictions in C070. It uses no Siegel lower bound. It does **not** guarantee the numerical target $\sigma/10$ independently of $K$, a proper saving on an arbitrary thin family, or a witness on an individual exceptional row.

**Mutual checks.** C2 checked the smoothed cutoff and old model tail, common-numerator character inversion, wave price, clipped inverse-theorem application and relative exponents. C1 checked the nonstationary range, mixed phase derivative and its sign, the unmasked intermediate sum in the operator bound, the conductor repetition weights and resulting energy. Both approve the stated dyadic scope.
