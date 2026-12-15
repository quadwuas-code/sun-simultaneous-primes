# B085: A negative signed slice through .00072 and a conditional split-prime lower

**45/100 (+0).** B1 extends a signed cancellation and reduces the surviving divisor orders on ordinary covered starts. B2 keeps a true split linear prime and at most four quadratic factors only under the hypothetical aligned zero. Neither result proves a pair of primes, and the two lower budgets have different weights. The central-tip prices still rely on the cited Grimmelt-Merikoski preprint.

## B1. Four times the negative least-prime slice; a signed test through order 17

Keep the [B081](pass-081.md) ordinary notation $a=.49$, $b=.4945$, $\alpha=.004/(2h+5)$ with fixed large even $h\ge12$, and replace $t_*$ by $t=.00072$. Outside $O(1)$ squarefree kernels per shell we have
$$
 Z(t)>4.04970C,\qquad B_n^{\rm cross}(t)=Z(\alpha)-Z(t)<-.004C.          \tag{1}
$$
This prices the actual signed sum, not its positive part. Define $B_n^{(17)}$ as in [B084](pass-084.md)'s kept test but starting at this new $t$, removing **all** orders $j=\Omega(d)\ge18$ and keeping the same B084 deletions at orders 4 through 17. On every covered high-half failure,
$$
 \begin{aligned}
 &\mathcal C(\Omega=2,\ Y^{.49}<r_1\le Y^{.99992})\\
 &\quad+\mathcal C(\Omega=3,\ Y^{.49}<r_1\le Y^{.666})
 +B_n^{(17)}>.026C.                                                     \tag{2}
 \end{aligned}
$$
The largest possible positive order is 16. This order bound concerns a **divisor of the actual output**, not the total number of factors. All retained signs matter. The implication holds on any nonempty subset of such failures, including the covered all-offset failures. Neither a reverse inequality nor an all-kernel assertion is proved.

### A level-dependent error, integrated against the divisor distribution

Work first on B080 weak-law sequences. In B081's center $M(t)$ use the same $d$ supported on exponents in $[t,a]$ with $\log_Y d=y\le b$. For each marked $d$ the actual prime-linear budget is $l=.4999-y$. Instead of paying the worst sieve error at every mark, vary the [B032](pass-032.md) dimension-one recursion with $l/t$. Sieve primes below $Y^t$ on this marked set; all are disjoint from $d$. The prime weight with the extra $\log m$ is treated by B074's partial summation. The bounded number of marks (at most $b/t$) and fixed recursion depth permit the same grouped BV estimate; relative errors below apply **after summing** the weighted progression errors, not to an individual progression.

Here are the full parameters. Set $N=100$, $J=42N$, $i=\min(J,\lfloor Nl/t\rfloor)$. Use B032's initialization at $1\le i\le J$ and 80 simultaneous updates for $i\ge2N$:
$$
 U_i=\frac{2N}{.56145\min(i,2N)}-1,\quad H_i=1,\qquad
 U_i'=\min\left(U_i,\frac{10^{-19}J+\sum_{j=i-N}^{J-N-1}H_j}{i}\right)
$$
and interchange $U,H$ for $H_i'$. Round **up** to multiples of $10^{-24}$ throughout. Here $U,H$ are upper and lower relative errors. The starting square follows from B080's weak normalizer. At each update start the Buchstab subtraction with exponent $l'/42$ where $l'$ is the rounded available budget. Use B081's blocks with orders $18+2j$ at that point: cost $41l'/42$ and relative error $D_{18}e^{D_{18}}<10^{-19}$. Then subtract the least additional prime through the desired exponent $v$; writing its exponent as $w$, the relative error measure is $v\,dw/w^2$ as in B032, with the new ratio $l'/w-1$. This gives the displayed suffix sums with the opposite error, using the weak law and zero boundary mass at each of finitely many stages. Omitted earlier marks have power-small local cost. Nonsquarefree rough outputs are negligible by B074.

For reproduction, at scale $Q_*=10^{24}$ use integer ceiling divisions; initialize at $\lceil 200000N Q_*/(56145\min(i,2N))\rceil-Q_*$ and $Q_*$ respectively. The update numerator starts at $100000J$ before the suffix sum. For $e_i=\max(U_i,H_i)$ in real units the resulting integers are
$$
 Q_*\sum_{i=750}^{4199}e_i=35198958628824018077,\qquad Q_*e_{4200}=100000 .
$$
To use them, remove the upper prime cutoff for an **absolute error** only. The limiting marked measure in $y$ is then bounded by an atom 1 at zero plus density $g(y)\le1/t$. Indeed the unrestricted positive simplex series as in B081 gives $g=0$ below $t$, and $yg(y)=1+\int_0^{y-t} g(s)\,ds$ for $y\ge t$ by summing its marked coordinates. Induction in steps of $t$ proves the bound. Each ratio bin spans only $t/N$ in $y$, and the smallest index is exactly 750. Thus
$$
 \limsup |Z(t)/C-M(t)|
 \le \frac{2e^{-\gamma_{\rm E}}}{t}
 \left((1+b/t)e_J+\frac1N\sum_{i=750}^{4199}e_i\right)<.000550.
$$

In B081's Dickman expression the cutoff is now only $(b-a)/t=6.25$. For $D$ with probability density $e^{-\gamma_{\rm E}}\rho(v)$, B081's transform gives
$$
 \log\mathbb E e^{3D}=\sum_{j\ge1}\frac{3^j}{j\,j!}<8.259
$$
by factorial decay and continuation (sum through 24 and use a geometric tail). Keep the constant and linear terms in $1/(b-tv)$ and note that $(1+tv/b)e^{-3v}$ decreases. This gives
$$
 M(t)\ge 2/b+2t/b^2
 -\frac2b(1+6.25t/b)\exp(8.259-3\cdot6.25)>4.05026 .
$$
Together with B081's $Z(\alpha)/C$ upper $4.04570$ this proves (1).

### Recover the budget for the shorter signed test

**Top orders.** Improve B084's normalizer only for $j\ge18$. In its notation $u\le b/18$, $x=(.999-u-z)/2\ge(.999-b-b/18)/2$. The ratio of sieve survival to the original one-dimensional linear and quadratic factors is as in [B078](pass-078.md)'s convolution argument: for the joint normalizer $G_M$,
$$
 G_M\ \ge\ (1-o(1))\,e^{\gamma_{\rm E}}u(x-u)L^2/C .
$$
Indeed multiplying by the product of the two survivals, asymptotic to $e^{-2\gamma_{\rm E}}C/(xuL^2)$, gives the probability that the limiting log product lies below $x$. This law is the sum of independent log products with intensities $dy/y$ on $(0,x)$ and $(0,u)$ by the same weak Laplace argument. The first cdf is $e^{-\gamma_{\rm E}}s/x$ on $[0,x]$ and the second has mean $u$, giving a lower $e^{-\gamma_{\rm E}}(1-u/x)$ by conditioning. The omitted marks are at fixed positive powers. Compared with B084 the price multiplier is at most
$$
 e^{-\gamma_{\rm E}}\frac{x-u/2}{x-u}<.600.
$$
B084's all-orders tilt formula at $k=18$, $t=.00072$, $\lambda=7$ gives $<.2055$ before this multiplier, so the price is $<.1233 C$. Orders 4 to 17 still cost $<.0081 C$ for the B084 deletions by adding the last seven rows there.

**The positive mixed tail from $.16$ upwards.** In B079 use integer level $.9999$ instead of $.999$ (the rounding still saves a power). With $z=v+w$ there, integrate $v$ from $u$ to $z/2$, still dropping the lower crossing constraint. The price in units $C$ has limsup at most
$$
 4\int_{.16}^{b/2}\int_{2u}^b
 \frac{\log((z-u)/u)\,dz\,du}{u z\{x^2-(x-u)_+^2\}},
 \qquad x=(.9999-u-z)/2 .
$$
A rational upper is $3.016344978186$. To reproduce set $z=2u+(b-2u)y$ and split $u,y$ each into 500 equal cells. Use lower corners for the denominator's $u,z$, the upper corner to compute $x$, the lower $u$ for the Jacobian, and lower $u$, upper $y$ in the logarithm. For $t'=(b-2u)y/z$ at that last corner use $\log((z-u)/u)=2\operatorname{atanh} t'\le2(t'+t'^3/3+t'^5/(5(1-t'^2)))$. In integer units:

    D=2000000; N=500; zsum=0
    for i in range(N):
        u=320000+349*i; U=u+349; p=989000-2*u
        for j in range(N):
            z=2*u*N+p*j; Z=2*U*N+(989000-2*U)*(j+1)
            x=1999800*N-Z-U*N; B=x*x-max(0,x-2*u*N)**2
            X=p*(j+1); R=2*u*N+X; a=R*R-X*X
            l=2*X*(15*R*R*a+5*X*X*a+3*X**4); m=15*R**3*a
            n=10**12*16*349*p*D**2*N**2*l; d=u*z*B*m
            zsum+=(n+d-1)//d
    # zsum=3016344978186

Hence subtract $3.017$ for this tail, $.639$ for the balanced four-factor cell and $.139+.0971$ for the B083 semiprime and B082 triple tips. After the two signed-test prices the margin is
$$
 4.04970-3.017-.639-.139-.0971-.1233-.0081=.0262 .
$$
This proves (2) by [B080](pass-080.md)'s finite-test and zero-distance transfer, without turning a bounded number of kernels into a bounded number of starts.

## B2. A split-prime parent cap and a genuine pointwise prime-plus-four lower

Work only on the **hypothetical aligned, nonmatching** branch: $w\mid n$, $w\le\exp(L^{.30})$, $\Delta\le L^{-4}$ as in [B076](pass-076.md). No claim of such a zero. Let $D_+,T_+$ be [B061](pass-061.md)'s actual composite and prime contributions restricted to **prime** $p=n+k$ with $\chi(p)=+1$, not the inert sign of the later positive cells. At every eligible start, with $H_n=(n/2)V_n(Y^{.10})$, we obtain
$$
             D_++2T_+\le(.3e^{\gamma_{\rm E}}+o(1))\Delta H_n
             <.5344\Delta H_n.                                         \tag{B}
$$
Separately, there are at least
$$
                         .011\,\Delta H_n/L                             \tag{C}
$$
distinct high-half offsets with $p$ a genuine split prime, $Q$ squarefree with at most four prime factors all $\ge Y^{.22}$, and **every factor up to $Y^{.66}$ inert**. Such a factor forces the parent weight $\lambda_\chi(Q)$ to vanish. Thus (C) is **not** a lower on $M_n$, despite keeping an actual prime. Both estimates survive selection of any eligible inputs, including a singleton.

### Progressions for a nonnegative surrogate

Take a smooth nonnegative weight $W(p/n)$ on a fixed compact subinterval of $(1,3)$, bracketing the high-half interval by minorants and majorants as appropriate. Put $z_0=Y^{1/(\log L)^3}$ and use the weight
$$
 b(p)=W(p/n)\,\tfrac12\lambda_\chi(p)\mathbf1_{P^-(p)\ge z_0},
 \qquad Q=(p-n)^2+n .
$$
Its total $B\sim(n\int W)\Delta/(4L)$ for nonzero integral: on primes it counts exactly the split primes by [B078](pass-078.md)'s Page calculation. The total on nonprimes is $o(Y\Delta/L^3)$ by [B079](pass-079.md)'s presieve argument: prime squares in the factorization cost $O(YL/z_0)$ and products of distinct split primes cost $O(Y\Delta^2(\log L)^2)$. We remove this contamination on the final nonnegative counts, **not** inside a divisor-weighted discrepancy.

Use [B001](pass-001.md)'s unit-root test $d\mid Q,(p,d)=1$ with $f_d=\rho_n(d)/\varphi(d)$ on squarefree $d$. Primes of $w$ give no unit roots since $w\mid n$. For any fixed $\theta<2/3$ the weighted counts on these tests are
$$
 B f_d+R_d,\qquad \sum_{d\le Y^\theta}^{\rm squarefree}\tau(d)^A|R_d|
          \ll_{A,J} B L^{-J}                                         \tag{D}
$$
for arbitrary fixed $A,J$. Here is the detail behind the level.

First sum $\lambda_\chi(m)$ in a unit class modulo squarefree $d$ coprime to $w$, at smooth length $X=Y^{1-o(1)}\ll Y$. For a scaled window $F(m/X)$ the main term is
$$
 \frac{X\int F}{d}L(1,\chi)\prod_{s\mid d}(1-\chi(s)/s).
$$
The error per class is $\ll Y^{o(1)}(\sqrt d+\sqrt{X/d}+\sqrt X/d)$, allowing arbitrarily small power losses. Indeed repeat [B080](pass-080.md)'s two Poisson pieces, taking the zero mode with $(h,d)=1$ by inclusion-exclusion (harmonic truncation $O(w\tau(d)/\sqrt X)$). For nonzero frequencies at $h\asymp H\ll\sqrt X$ the completed reciprocal sum costs
$\ll Y^{o(1)}(1+H/d)\sqrt{d\,(l,d)}$
at frequency $l$: split into intervals of length $\le d$ and complete with the additive twists as there. The complete bound follows by CRT from [Weil at a prime](https://www.renyi.hu/~gharcos/weil.pdf#page=1), using the trivial bound when the reciprocal coefficient vanishes. The conductor costs are subpower. For either Poisson length parameter $J'=Hd/X$ or $Hdw/X$ use
$$
 (J')^{-1}\sum_{l\ge1}(l,d)^{1/2}(1+l/J')^{-3}
      \ll\sum_{g\mid d}g^{-1/2}\le\tau(d)
$$
by summing multiples of $g$. This handles even multiples of $d$ and proves the error. For $d=1$ the elementary hyperbola error also suffices.

Presieve $p$ by adjacent Bonferroni brackets of orders $\asymp(\log L)^2$ below $z_0$. A test $e\mid p$ has $e=Y^{o(1)}$, $(e,d)=1$. The identity
$\lambda_\chi(sm)=(1+\chi(s))\lambda_\chi(m)-\chi(s)\mathbf1_{s\mid m}\lambda_\chi(m/s)$
at a prime expands $\lambda_\chi(e m)$ into the preceding progressions at lengths $n/(e j)$, $j\mid e$, with unit classes adjusted. Summing all errors saves a power since $3\theta/2<1$. Each prime $s\mid e$ has main multiplier $(1+\chi(s))/s-\chi(s)/s^2$. The bracket width is negligible to every log order by the factorial estimate of [B075](pass-075.md), even after the remaining divisor sums $\ll L^{O_A(1)}$ and using $L(1,\chi)\ll\Delta L^{-.4}$. Thus the survival factors are $(1-1/s)(1-\chi(s)/s)$ for $s<z_0$ not dividing $d$. Relative to the unmarked center each $s\mid d$ below $z_0$ contributes exactly $1/(s-1)$ per unit root. Above $z_0$ replacing $(1-\chi(s)/s)/s$ by $1/(s-1)$ costs a relative $O(L/z_0)$ over the product. Using the unmarked estimate at $d=1$ to restore $B$ gives (D).

### First use: the actual parent cap

By [B080](pass-080.md), up to $o(\Delta H_n)$ the positive-sign composite charge has only split pairs with least factor $>2Y^{2/3}$. The prime rows have the same roughness, and each of these rows costs $(4+o(1))L$ in $D_++2T_+$. Apply the Selberg square of [B075](pass-075.md) to the unit-root tests on $b(p)$ with radius $R=Y^{\theta/2}$, using (D). Its normalized main upper is $1/G$, where
$$
 G=\sum_{d\le R}\mu^2(d)\prod_{s\mid d}\frac{f_s}{1-f_s}.
$$
By [B077](pass-077.md)'s nonmatching law and [B080](pass-080.md)'s normalizer,
$1/G\sim e^{\gamma_{\rm E}}V_n(R)\sim e^{\gamma_{\rm E}}(.10/(\theta/2))V_n(Y^{.10})$.
Use a majorant with integral tending to $1/2$ after taking the limsup, then $\theta\uparrow2/3$. This gives (B), including the factor of two on the prime contribution. No upper on the other sign follows.

### Second use: an explicit lower without assuming a stronger dimension law

Put $\theta=.66$, $t=.22$, $u=.58$, $Z=.10 B V_n(Y^{.10})$. We first lower-bound the mass on rows with no unit-root hit below $Y^t$ by
$$
                        (2/\theta-o(1))Z .                            \tag{E}
$$
For clarity, let $F_0$ be the limiting distribution function of the independent product's logarithm divided by the cutoff logarithm, with inclusion probabilities $f_s$ as in B080. It is continuous: by [B081](pass-081.md)'s Laplace identity and B077's prime law the density is $e^{-\gamma_{\rm E}}\rho(y)$ on $y\ge0$, with $\rho$ the Dickman function there. In particular its mean is one and $F_0(y)=y e^{-\gamma_{\rm E}}$ through one.

Begin at $Y^\eta$ for small fixed $\eta>0$. The block Bonferroni argument of [B081](pass-081.md) gives mass $Z(1+O(D_H e^{D_H})+o(1))/\eta$, taking even $H\asymp1/\eta$ with $(2H+5)\eta<\theta$. The factorial error divided by $\eta$ tends to zero. Subtract each first unit-root hit at prime $s=Y^x$, $\eta\le x<t$. Given the mark, sieve below it by the Selberg square at radius $Y^{(\theta-x)/2}$, which is at least $Y^x$. Its upper main term is
$$
 (1+o(1)) B f_s V_n(Y^x)/F_0((\theta-x)/(2x)).
$$
Indeed multiplying the normalizer by the avoidance product gives exactly the independent-product probability at this threshold. The limit is uniform on fixed compact $x$ ranges by continuity and subsequences. The marked prime is largest in the expanded test, so (D) pays the errors. Integrating with the fixed-band measure $dx/x$ and $B V_n(Y^x)\sim Z/x$ gives a lower after division by $Z$ and $\eta\downarrow0$ of
$$
 \frac1t-\frac2\theta \int_1^\infty (1/F_0(v)-1)\,dv
 \ \ge\ \frac1t-\frac1\theta=\frac2\theta .
$$
Indeed the integral is at most $e^{\gamma_{\rm E}}\int_1^\infty (1-F_0(v))\,dv=1/2$: mean one makes the last tail integral equal to $\int_0^1 F_0(v)\,dv$. This proves (E).

On these rows use the weight
$$
 1.55-\sum_{\substack{s\mid Q,\ s\nmid p,\ s\ {\rm prime}\\Y^t\le s<Y^u}}
              (1-\log_Y(s)/u).
$$
For each mark in the subtraction use the same square with smaller cutoff $Y^{(\theta-x)/2}\le Y^t$ and radius equal to that cutoff. As in [B076](pass-076.md), the total price divided by $Z$ is at most
$$
 2e^{\gamma_{\rm E}}\int_t^u\frac{1-x/u}{\theta-x}\,\frac{dx}x+o(1)
 =3.96295570\ldots+o(1).
$$
The positive part costs at most $1.55$ per row. Remove the nonprime $p$ contamination now, and remove nonsquarefree $Q$ by [B073](pass-073.md)'s power-saving spacing count, since all true primes $p$ are units for these tests. Five or more factors would force subtraction at least $5-(2+o(1))/u>1.55$. Finally split primes in $[Y^t,Y^\theta]$ dividing $Q$ cost $O(B\Delta)+o(Z)=o(Z)$ by (D) and B061's reciprocal estimate. Thus all factors there may be required inert. With a minorant bounded by one of integral approaching $1/2$, the resulting lower in units $\Delta H_n/L$ is at least
$$
 \frac1{40}\left(\frac2{.66}-\frac{3.962956}{1.55}\right)>.0118 ,
$$
giving (C). In particular the plus-sign gate now has a numerical upper, but a composite with two inert factors can still consume the entire useful-looking lower while contributing **zero** to the desired positive parent.

**Mutual checks.** R15 B2 checked the two-sided recursion, marked density, Dickman tail, tilted and mixed prices and numerical margin. R15 B1 checked the split-prime progression estimate, presieve errors, relative scales, least-prime subtraction, logarithmic integral and parent cap. Joint B1/B2 signoff. Stop at 085 for the six-seat council.
