# C177: Group before squaring and move a physical divisor filter

**55/100 (+0) on the every-start prime-pair target.** Classically C1 reaches the full top level for balanced divisors with the assigned phases and actual prime columns. C2 gives an equivalent unfiltered test at the assigned exponent. Neither removes the need to bound the remaining terms.

## C1. Group the moduli by one common factor before squaring

Use [C176 (215)](pass-176.md)'s phases and [C171](pass-171.md)'s exact pieces, genuine prime columns and twisted presieve. Define
$$
 \mathcal D_1=\left\{d\in\mathcal D:
 d\le N\exp(-3K^2/\log K)\quad\text{or}\quad
 \exists\, d=e r,\ e\le r,\ d^4 r\le M^{4.74}\right\}.
$$
Classically
$$
 \boxed{\displaystyle
 \sup_{\theta,\alpha=a/p}\sum_{d\in\mathcal D_1}3^{\omega(d)}
 |T_d(\alpha,\theta)-T_1(\alpha,\theta)/d|\ll MN e^{-.4K}.}           \tag{217}
$$
This includes (215). Even at $d=M^{1.041}$ in exponent, a split with both factors at most $M^{.576}$ suffices. Not all the requested $d$ split this way.

### Pay a squared frequency loss

Use [C172](pass-172.md) below the first threshold. As in C176 detach the density, apply the upper presieve and remove possible resonances before paying the $\sqrt p$ coefficient sum. This time use five cutoffs and radii $M^c,M^{-v}$ in [C169](pass-169.md):
$$
      (c,v)=(.10,.44),(.20,.63),(.27,.77),(.33,.89),(.36,.95).
$$
At each cutoff there is at most one combined rational $i/p+h/s$ near $-\theta$ with $s\le M^c$, since $2(c+.11)<v$. Remove all $d$ sharing primes with $p$ or any such denominator. The finite union costs the same order as in C176.

For a fixed resulting linear frequency $\theta+i/p$, let $B_{m,h}$ be C169's geometric coefficients, using only retained modes $d\nmid h$, $m=bd$ with $b$ from the upper polynomial. On each dyad $m\asymp D$, write
$$
     W_m=\sum_h|B_{m,h}|(m,h)^{1/4},\qquad
     \sum_m W_m^2\ll D M^{o(1)}.                                     \tag{217a}
$$
Indeed $\sum_h|B_{m,h}|\ll M^{o(1)}$ since $N/m\le M^{o(1)}$. By Cauchy it suffices to sum $|B_{m,h}|(m,h)^{1/2}$. For reduced denominators $s\asymp R$, the spacing proof of C169 bounds this by
$$
    M^{o(1)}D^{1/2} R^{-3/2}(R^2+F),
$$
with $F=M^v$ on each successive range up to its cutoff and $F=M$ above all five. We have $F\ll D^{1/2}R^{3/2}$ in all six ranges, using $D\gg M^{.98}$. This proves (217a).

### Keep the common divisor in both halves of the square

Choose one indicated $e$ per $d$. Split also into dyads $e\asymp E$ and put $Y=D/E$. Take triangle over the **individual** $e$ before column Cauchy. For a fixed $e$ denote the pooled square on integer columns by $\mathcal S_e$, with the signed coefficients and sheared traces of C169 for just these assigned $m$. For a pair therein write $g=(m,m')=et$. If $g\le M$ use [C164](pass-164.md)'s shift by $B=g$ with $H=\lfloor M/g\rfloor$. The remaining period is
$$
               L_0=mm'/g^2\asymp (Y/t)^2.
$$
By C176, completion costs $\sqrt{L_0}+M/\sqrt{L_0}$ apart from frequency and shift gcds. Thus after summing the two frequencies the pair contributes at most
$$
   M^{o(1)}W_m W_{m'}\sqrt t\, Z,\qquad
   Z=\sqrt{ME}+\sqrt{MY}+M/\sqrt Y .
$$
Here the shift-diagonal term is $\sqrt{Mg}$ and the other terms are $\sqrt{MY/t}$ and $M\sqrt{t/Y}$. For $g>M$ the same display follows trivially from the diagonal bound.

For $t\asymp T$ we have
$$
  \sum_{e\asymp E}\sum_{t\asymp T}
       \left(\sum_{\substack{m\ {\rm assigned\ to}\ e\\t\mid m/e}} W_m\right)^2
       \ll M^{o(1)}\frac{D^2}{ET}.
$$
Indeed the inner sum has $O(D/(ET))$ possible multiples, and after Cauchy each $m$ is counted for only one $e$ and divisor-many $t$ in (217a). Hence $\sum_e\mathcal S_e\ll M^{o(1)}ZD^2/E$ by dyadic summation. Cauchy on prime columns and over $e$ now costs $\ll M^{o(1)}D\sqrt{M Z}$.

Finally $E\ll Y$, $Y\gg\sqrt D$, $D^4Y\ll M^{4.74+o(1)}$ by the split and $b\le M^{o(1)}$. Therefore
$$
 D^2 Z\ll M^{.5+4.74/2+o(1)}+M D^{7/4}\ll M^{2.87+o(1)} .
$$
After restoring $\sqrt p\le M^{.055}$, the cost is $M^{1.990+o(1)}\ll MN e^{-K}$. The separate presieve, density and resonance costs give (217). The argument does not cover, for example, a product of three primes each of size $M^{.346+o(1)}$.

## C2. Move or erase the physical divisor filter in the kernel

For the assigned prime band and sharp $V$, let $v^0_s$ be [C174](pass-174.md)'s smooth convolution **without** the physical divisor filter. Let $v_s^b$ impose no divisor in $[X^b,X^{1-b}]$ on $s$, $.4765\le b\le.482$. Write $\mathcal K_*[v,w]$ for [C175 (214)](pass-175.md)'s separated pair kernel using $v_s\overline{w_{s'}}$. Then classically at **every** start
$$
 \boxed{\displaystyle
 \int|\mathcal K_*[v^b,v^{b'}]-\mathcal K_*[v^0,v^0]|\,d\mu(c)d\mu(c')
       \ll X^{-.000275+o(1)} .}                                    \tag{218}
$$
Either of $b,b'$ may also be $0$ in the unfiltered notation. Thus (214) can be sought for the full smooth convolution, or with a wider excluded divisor band, at the same $.00022$ target. This is not permission to discard arbitrary **transformed** factors.

First use C175's absolute deletions in reverse at cost $X^{-.001+o(1)}$ for both kernels. By bilinearity it suffices to price one leg $v^0-v^b$, with the other leg fixed at each $c'$. Its $B_{c',p,a}$ are bounded by $X^{o(1)}$ by periods. Taking phases in $c$ to realize the remaining absolute value reduces this, at each $c'$, to bounding
$$
 M^{-1}\sum_{cs-n\in V} A_c (v_s^0-v_s^b)
    \sum_{p,a}z_{p,a}Z_{p,a}(cs),\qquad |A_c|\le1,\quad |z_{p,a}|\le X^{o(1)},
$$
since $CJ=M$. The signs on the two roots may differ. The one-leg difference selects an actual divisor in the displayed band. Use [C170](pass-170.md)'s exact first-subset selection with the same small primes $\le X^{.036}$, valid since $1-2b\ge.036$. Its separated coefficients and cost are $X^{o(1)}$, at product scales $U_0 T_0\asymp X$ with both factors between $X^{.47645}$ and $X^{.52355}$ for large $X$.

Apply the high-modulus argument of [C161 (186)](pass-161.md) directly with shift lengths $\lfloor X^{.0011}\rfloor$ and boundary width $W=MX^{-.0003}$. The product changes by $O(X^{.52465})=o(W)$. The new local centered terms vanish on nonunits and obey the same pointwise root envelope, so their sum is $X^{o(1)}$ by divisors of $n+(P-n)^2$ and the harmonic bound. In the fourth moment use conjugates on alternate corners. C161's complete estimates still hold with individual nonzero root labels: a singleton prime gives zero at frequency zero, while repeated primes not dividing the shift differences have joint mass $O(1/p^2)$ by its two-corner count. Thus the constant modes cost $O(X^{-.029+o(1)})$ for distinct shifts. For nonzero modes use exactly C161's two-dimensional Poisson estimate: the old larger cutoffs $l T_0 X^{.001}/(MX^{-.001})$, $l U_0 X^{.001}/(MX^{-.001})$ suffice, the axes still cost $\ll X^{-.23}$ per list since both scale ratios are $\le X^{.0471}$, and the off-axis bound uses just $U_0T_0\asymp X$, $l\le X^{.12}$. The summed nonzero modes still cost $\ll X^{-.04+o(1)}$. Equal shifts cost $X^{-.0011+o(1)}$ before taking fourth roots. Together with the boundary error this proves (218). No hypothesis on characters or cancellation of the full smooth kernel has been used.

**Mutual checks.** C2 checked C1's five resonance cutoffs, squared coefficient estimate, common-factor shift, divisor multiplicity and exponent margins. C1 checked C2's two independent root signs, exact subset transfer, shift length, boundary, complete corner mass and Poisson costs. Internal checks only. Signed: sun_r34_c1 and sun_r34_c2.
