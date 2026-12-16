# A203: Isolating bounded outer frequencies and removing the large moduli

## A1. Only an outer wave below 5000 can still matter

Use [A201](pass-201.md)'s classical setup, one competitive outer zero allowed. If its scaled frequency has modulus $T\ge5000$, the same positive-measure trace lower holds, **including** a competitive central companion. No #003 or #384, no existence or exclusion of the matching zero.

By [A202](pass-202.md) we need only treat $|d_c-\Delta|<6$ and $d_o>d_0-6$, where $d_o$ is the outer deficit. Use A201's fixed $R_0$ reduction and conjugate if necessary so the frequencies are $0,t,T$ with $|t|\le144$ and $5000\le T\le R_0$. Normalize by removing $e^{-Dy}$ for $D=\min(d_0,d_o)$. The omitted waves through $R_*$ perturb the three-wave product by at most $E=3.01(p_*+q_*)$ from [A200](pass-200.md), as $p_*q_*\le.01(p_*+q_*)$. Here $E<.14$, using
$$
 B_1\le .01199-1/178-\min_{u=130,184}\frac u{u^2+t^2}.             \tag{1}
$$

### Six small shifts of the actual strip

Parametrize $x=b(y)+u h(y)$ for $-1\le u\le1$ as in [A197](pass-197.md). By [A196](pass-196.md), uniformly in $u$, $x$ is affine in $y$ up to $o(1)$ with slope $a=.331333\ldots+.002u$ (the constant term may depend on the conductor and $u$). After rotation by $e^{-iry}$ each ordered product at fixed $u$ therefore has exponent in $y$
$$
 -\lambda+i\omega=-a(d_i-D)-(1-a)(d_j-D)
                  +i(a\tau_i+(1-a)\tau_j-r),
$$
up to negligible errors for bounded frequencies. Choose $1.00425\le y_0\le1.04575$. Average over $y=y_0+S$ where $S$ is the sum of six independent symmetric shifts: three of size $h_1/2$, three of size $h_2/2$, with $h_1=1.5\pi/T,\ h_2=3\pi/T$. Then $|S|\le.00425$, $\mathbb E S^2<84/T^2$, and each term at $y_0$ is multiplied by
$$
      \cos^3((\omega+i\lambda)h_1/2)\cos^3((\omega+i\lambda)h_2/2).
$$
One cosine vanishes at $\lambda=0$, $\omega/T=k/3$ for each $k=\pm1,\pm2,\pm3$.

* If $D=d_o$, use $r=T$. The outer self term is one. The other eight have $\lambda\le12$ and $\omega/T$ within $.033$ of one of $-1,-2/3,-1/3$. Hence one cosine is bounded by $\sqrt{\sin^2(1.5\pi\cdot.033)+\sinh^2(1.5\pi\cdot12/5000)}<.157$ and the other by $1.001$. The total of those eight terms costs less than $.04$, enough.
* Otherwise use $r=t/2$. For the five terms involving the outer zero, $\lambda\le8+(25/8)\log(1+(T/150)^2)\le.006T$ by the competitive ceiling (compare values and derivatives at and above 5000). Now $\omega/T$ is within $.004+72/5000=.0184$ of $1/3,2/3$ or $1$. The two cosine bounds become $.092,1.001$, so the five terms together cost less than $.004$.

### Preserve the central signal under the shifts

In the latter case the four central terms have sum of squared frequencies at most $.56t^2$, since $|a-1/2|<.171$. The sum of their squared damping rates is at most $72$. By Taylor's formula and symmetry, averaging them instead of taking their value at $y_0$ costs at most $84(.56t^2+72)/(2T^2)$, as each normalized exponential has modulus at most one. Add A197's midpoint cost $10^{-6}(t^2+6)$ and call the sum $H(t)$.

Put $v=|t|$. We may choose $y_0$ so both midpoint distances to odd multiples of $\pi$ are at least $.0045v$: the bad lengths sum to at most $.009/.330+.009/.668<.0415$, with at most one interval for each by $(.0415\cdot.670+.009)144<2\pi$. One distance is also at least $(\pi-.022v)/3$ by A200. On $l\le v\le h$ this gives the following lower bound after midpoint and averaging costs:
$$
   \sin(.0045l)\sin\!\left(\max\{.0045l,(\pi-.022h)/3\}\right)-H(h).
$$
For the nine successive intervals with endpoints $20,28,50,70,80,90,100,112,130,144$, subtract $E$ via (1) at $h$ and take $T=5000$. Rounding down, the remainders exceed respectively $.016,.013,.028,.041,.025,.034,.053,.072,.125$.

For $v\le20$, $E<.047$. If $|d_c-\Delta|\ge1$ use the midpoint lower $(1-e^{-.32})(1-e^{-.65})$. Otherwise use [A199 (1a)](pass-199.md) at $a=76,b=0$ on the same retained list. Its unused mass is at most
$$
 \frac{.75}{76}+\frac54(1-1/\sqrt5)\cdot.009-\frac1{124}
                      -\frac{125}{125^2+v^2}+o(1).
$$
For the other waves above the curve the inverse kernel is at most $272w+s$ in A200's proof with $w=1+(\tau/150)^2$, $s=d-d_0-8-(25/8)\log w$, since $22500/84+25/8<272$. Thus in $p_*,q_*$ replace $186B_1$ by $272$ times this unused mass. This gives $E<.0066$ for $v\le12$ and $E<.0152$ for $v\le20$. For $v\le4$ use the midpoint lower $\sin^2(2.88)$; on $[4,12],[12,20]$ the displayed sine bound after $H$ exceeds $.0143,.0413$ respectively.

In every case some shifted scale has normalized three-wave modulus greater than $E+.003$ by the triangle inequality. Thus A197's rotation on a fixed subinterval still leaves margin $.002e^{-50.4}>e^{-57.2}$ after perturbation. Choose $R_*$ after $J,R_0$ and pay the distant pairs as in A201. This is a conditional obstruction to the auxiliary test alone.

## A2. A discrete test with no large modulus and no oscillating kernel

Retain [A202](pass-202.md)'s setup and external #384, no LPZ or local replay. For any sufficiently large **fixed even** integer $H_*$, put $J=H_*N$, $r_{v,j,\alpha}=(v+\alpha+j/J)/V$ and $g_\alpha(r)=\phi(r)r^{-i\xi}F(r,\alpha)$, extended by zero off the positive axis. The exact signed [Council 200](handoff-200.md) estimate for every original packet, $x,t$ is equivalent to
$$
 \boxed{\displaystyle
 \sum_{b<A}\frac1b\sum_{a\bmod b}^*\frac1V\sum_{v\in\mathbb Z}
      \sum_{-J/2\le j<J/2}\frac{|g_{a/b}(r_{v,j,a/b})|^2}{1+j^2}
                 =o(X^{-.00032}/M^2).}                              \tag{2}
$$
In particular the unshifted $0/1,j=0$ term cannot be dropped. This is still an open bound, not an application of independence between prime phases and rational points.

### A local control of the zeros of the geometric sum

Write $W_\alpha(r)=(1+N\|Vr-\alpha\|)^{-2}$. For every $q$ in A202 and every $\alpha$, up to negligible additive errors,
$$
 \int |D_{N_q}(Vr-\alpha)g_\alpha(r)|^2dr
       \asymp \int W_\alpha(r)|g_\alpha(r)|^2dr .                    \tag{2a}
$$
Indeed after demodulation $g_\alpha$ has negligible Fourier tails off $[-cY,cY]$ for a sufficiently large fixed $c$, as in [A198](pass-198.md): on the fixed support every phase derivative of positive fixed order is $O(Y)$, with polynomial coefficient mass. We may smoothly cut the transform there (doubling $c$), incurring arbitrary power savings in supremum and squared integral norm. These errors hold with arbitrary polynomial spatial decay, by the same tail bound for fixed derivatives of the transform, obtained by inserting powers of $r$.

For this cutoff function, reproducing it with a smooth enlarged Fourier multiplier and using Cauchy gives
$$
 W_\alpha(r)|g_\alpha(r)|^2\ll
 \int Y(1+Y|r-s|)^{-2} W_\alpha(s)|g_\alpha(s)|^2ds .
$$
Here the original kernel decays to fourth order and $W_\alpha(r)/W_\alpha(s)\le(1+Y|r-s|)^2$. On $\|N_q(Vr-\alpha)\|<\delta$ the integral of the displayed kernel in $r$ is $O(\delta)$ uniformly in $s$, since the bad set occupies intervals of length $O(\delta/Y)$ at spacing $\asymp1/Y$. Choose $\delta$ sufficiently small. At least half the weighted mass remains, and there the geometric formula gives $|D_{N_q}|^2\gg_\delta W_\alpha$. The opposite bound is immediate. This proves (2a) without averaging the positions of the zeros.

### Sample at a fixed oversampling factor

In A202's $\mathcal L$ first restore the full integrals at total cost $\ll X^{o(1)}A^3 I_0/N$ by its last tail estimate. Apply (2a); the normalized count of $q$ divisible by $b$ is $\asymp1/b$. For each $\alpha$ the weighted integral on the right in (2a) is comparable to its Riemann sum at the displayed $r_{v,j,\alpha}$ with step $h=1/(JV)$, again up to negligible error. One direction follows by summing the displayed local bound times $h$. Conversely choose $H_*$ large so $h^{-1}>10 cY$. For the cutoff function the Fourier transform of its $h$-weighted sampled measure consists of translates of its transform at spacing $h^{-1}$, with unimodular phases, by Poisson. A smooth multiplier supported in $[-4cY,4cY]$ and one on $[-2cY,2cY]$ recovers the original. The same weighted Cauchy estimate with $h$ times the discrete sum instead of $ds$ proves the reverse inequality after integration. At the samples $W_\alpha\asymp_{H_*}(1+j^2)^{-1}$. Multiplying by $J\asymp\sigma$ and using A202 now proves the equivalence.

**Mutual checks.** A2 checked the moving slopes, shift multipliers, angular bins and unused mass. A1 checked the demodulation, weighted localization, zero removal and sampling normalization. Internal checks only. Signed: sun_r39_a1 and sun_r39_a2.

**Milestone 50/100 (+0).** A1 leaves a bounded three-wave regime in a conditional diagnostic. A2 obtains a discrete equivalence under #384, not the bound at the integer samples. Neither establishes prime pairs for every start.
