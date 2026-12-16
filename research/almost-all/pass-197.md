# A197: Two nearby zeros and sparse products on the packet spectrum

## A1. Allow a second zero anywhere in the shrinking window

Keep [A196](pass-196.md)'s hypotheses except that the window $d\le J$, $|\tau|\le R_*$ may now contain **up to two zeros counting multiplicities**, one of them the matching zero with $\Delta\le48$. This includes a double zero. Then for sufficiently large fixed $J,R_*$ the same classical conclusion holds:
$$
 \boxed{\displaystyle\sup_{\text{allowed interval},\ |u|\le(\log\log Y')^C}
        \sum_D\mathcal T_D^4\gg\log Y'
        \quad\text{on a set of }y\text{ of measure }\gg1.}           \tag{1}
$$
No new matrix or divisor cut is used. The two zeros need not satisfy an extra spacing or horizontal-order condition.

### A little more room in the same sieve

In [A195](pass-195.md) take level $(Y')^{.00984}$ since $.24005+.00984<.2499$. At ratio $s=19.68$ the same Dickman-transform estimate at $t=4.4$ gives
$$
   F(s)-f(s)\le\frac4{s(s-1)}\exp(25-4.4(s-2))<e^{-57.3}.
$$
Indeed $\sum_{n\ge1}4.4^n/(n\,n!)<24$ by summing through 16 and bounding the rest geometrically, so $Z(4.4)<e^{25}$ in A195's notation. Consequently even $|m_A|\ge e^{-57.2}m_1$ suffices: the transfer error to the exact norm sieve is absolute and $c^+\ge1$. Choose the small-prime cutoff $W$ sufficiently large first.

### Two terms in each prime slot

Choose $J$ large so that the $d>J$ contribution in A196 is below $e^{-64}m_1$ uniformly for large $Y$. Then choose a fixed $R_0$ large enough to apply A196 if the matched zero is alone up to $R_0$. We need only consider a companion at $|\tau|\le R_0$; choose $R_*$ much larger later. Take both terms in each slot in A196's formula. The $s$-integral there can use its untwisted value at cost $o_{J,R_0}(1)$ for both terms. Divide by $m_1$ and factor out the wave $e^{(-d_0+i\tau_0)y}$ of the zero with smaller $d_0$, breaking a tie arbitrarily. The remaining expression, up to $o_{J,R_0}(1)$, is
$$
 C(y)=\operatorname{avg}_{x\in\mathcal D_y}
        (1+e^{wx})(1+e^{w(y-x)}),\qquad
 w=-\lambda+iT,\quad \lambda\ge0,\quad |T|\le R_0,
$$
where the average is continuous, $\lambda$ the difference of deficits and $T$ the signed frequency difference. By conjugation take $T\ge0$ when bounding $|C|$. We claim
$$
                         \max_{1\le y\le1.05}|C(y)|>.0013.            \tag{1a}
$$

Write the slice as center $b=b(y)$ and half-width $h$. For large $Y$, $.001\le h\le.0017$, $.330<b'<.332$, $.32<x<.35$ and $.65<y-x<.72$. Replacing the integrand by its midpoint value costs at most
$$
  h^2(\lambda^2+T^2)e^{-.32\lambda}/3
                 \le 10^{-6}(T^2+6)
$$
by the second derivative, as the product term $e^{wy}$ is constant in $x$. A factor $|1+ae^{i\theta}|$, $0\le a\le1$, is at least $\sin(\min(\pi/2,\operatorname{dist}(\theta,\pi+2\pi\mathbb Z)))$.

* For $0\le T<4$ both midpoint angles are at most $2.88$, sufficient immediately.
* For $4\le T\le126$ choose $y$ making **both** midpoint angles $Tb,T(y-b)$ at distance at least $.004T$ from the odd multiples of $\pi$. For each angle at most one bad interval meets the range, since $(.05\cdot.670+.008)126<2\pi$. Their total length is at most $.008/.330+.008/.668<.05$. Each factor is then at least $.95\cdot.004T$. For $T\le8$ the first is at least $.33$ since $Tb\le2.8$; for $8\le T\le10$ the second is at least $.33$ since $5.2\le T(y-b)\le7.2$. For $T\ge10$ already $(.95\cdot.004T)^2-10^{-6}(T^2+6)>.0013$.
* For $T>126$ take $Ty\in2\pi\mathbb Z$ in the interval. With $a=e^{-\lambda x}$ and $a'=e^{-\lambda(y-x)}$ the real part of the integrand is
$$
             (1-a)(1-a')+(a+a')(1+\cos(Tx)).
$$
For $\lambda\ge1$ the first term suffices. Otherwise $a+a'\ge2/e$, and the average of $1+\cos(Tx)$ is at least $1-|\sin(Th)/(Th)|>.0025$ since $Th>.126$ (use monotonicity up to $\pi$ and $1/\pi$ thereafter). This proves (1a).

### Retain scale cancellation for distant pairs

The two-zero contribution divided by $m_1$ therefore has leading expression of modulus $>.0013e^{-50.4}>e^{-57.1}$ somewhere. This expression has derivative $O_{J,R_0}(1)$ by parametrizing the moving interval by $x=b+ht$, $-1\le t\le1$. On a subinterval of length $\gg_{J,R_0}1$ a **single** unit rotation gives real part above $e^{-57.11}$. Integrate the rotated $m_A$ there. Any other retained ordered pair has gradient of size $\ge R_*/2$ and costs $O_J(1/R_*)$ by A196 even on this subinterval. Choose $R_*$ after $J,R_0$ to make their aggregate smaller than $e^{-64}$ times the subinterval integral of $m_1$. This gives positive measure above the needed $e^{-57.2}$ threshold as before. No existence or exclusion of a zero, and no estimate for the upstream signed superposition, follows.

## A2. Even adaptive sparse cross terms are paid at every detector translate

Use [A196 (2)](pass-196.md)'s notation and just RH from the external [#384 premise](handoff-195.md), no LPZ or local replay. Write
$$
 A(\omega)=\int\psi(x/(Ky))G(x/y)P_F(y)(y/B)^{-i\omega}\,dy/y.
$$
Split the support of $w((\omega-\xi)/Y)$ by a grid of step $V$ into bands $J_j$. For $m>0$ define
$$
 L_j(m)=\sqrt{B/m}\int_{J_j}w((\omega-\xi)/Y)A(\omega)(m/B)^{i\omega}\,d\omega/(2\pi).
$$
Thus $L_F(m)=\sum_jL_j(m)$ on the packet range by [A174](pass-174.md)'s kernel with the conjugate on the column. For $m=pv$ outside truncation in the stated ranges the **sum** is negligible to every power by decay in $Y\log(y/m)$, since $B/3\le y\le4B$. Do not truncate the individual bands there. Define $T_{j,t}$ with $L_j$ in place of $L_F$ and let $Z_{j,t}(v)=T_{j,t}(v)-\operatorname{avg}_{v'\in I(v)}T_{j,t}(v')$.

At every $x$ and on every packet,
$$
 \boxed{\displaystyle \sum_j V^{-1}\sum_v\sup_t|Z_{j,t}(v)|^2
                 \ll X^{o(1)}Q/U.}                                  \tag{2}
$$
Consequently in the square of the sum over $j$, all ordered pairs from **any** graph with both degrees at most $r=\lfloor(U/M)X^{-.0003}\rfloor$ cost $\ll X^{-.00029}/M^2$ together, even absolutely. The graph may change with $v,t$ before taking the supremum and averaging. Indeed use $2|ab|\le|a|^2+|b|^2$ and $Q\ll X^{o(1)}/M$. This pays all pairs within $(r-1)/2$ band indices and also the square on any $r$ adaptively selected bands. The widely separated cross terms of the full sum are not paid.

### Keep the prime threshold inside the squared average

In $T_{j,t}$ write $\log(pv)=\log v+\log p$. In $s=\log(p/U)$ replace $1_{p<t}$ on the prime range by a smooth compact step about $\log((\lceil t\rceil-1/2)/U)$ with transition $1/(100U)$ and fixed lower cutoff. As in [A186](pass-186.md) its Fourier transform is bounded **independently of $t$** by $C_N(1+|h|)^{-1}(1+|h|/U)^{-N}$. The tail $|h|>X^{.4}$ is negligible even after summing over bands. For each remaining $h$ and $a=0,1$ we have
$$
  D_a(\omega,h)=\frac1U\sum_{U/2<p\le2U,\ p\ {\rm prime}}
       (p/U)^{-1/2+i(\omega+h)}(\log p)^a\ll X^{o(1)}U^{-1/2}.
$$
This is A186's sharp prime estimate since $\omega\gg Y\gg X^{.6}$ on the nonzero packet spectrum.

At fixed $h$ the remaining integral has Fourier data $1_{J_j}w((\omega-\xi)/Y)A(\omega)D_a(\omega,h)$ in the variable $\log(v/V)$, apart from exterior factors of size $O(\log X)$. Its normalized sampled square is bounded by a constant times the squared integral norm of these data: demodulate by the band center, use disjoint intervals of length $c/V$ around the samples, integrate the derivative of the squared modulus there and use Plancherel with bandwidth $V$. Take the supremum inside the sample norm by using the common Fourier majorant of the step first, then Minkowski over $h$, losing only logarithms. Centering as in A196 costs at most a factor two in norm. Finally sum the disjoint band integrals and apply $\int|A|^2\ll Q$ by Plancherel and $\psi G\ll1$. This proves (2) with the actual primes and common block averages.

**Mutual checks.** A2 checked the tightened norm sieve, midpoint and phase bounds, and rotation before averaging. A1 checked the Mellin sign and support, sharp threshold, band sampling, and graph degree cost. Internal checks only. Signed: sun_r38_a1 and sun_r38_a2.

**Milestone 50/100 (+0).** A1 admits one neighboring zero in a hypothetical diagnostic. A2 pays sparse spectral products at every translate, not the full sum. Neither proves a prime pair for every start.
