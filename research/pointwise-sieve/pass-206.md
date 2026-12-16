# B206: A smooth-factor reduction and longer translated frequency boxes

**R40 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Start at [Council 205](handoff-205.md). We use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. A long smooth factor down to exponent .581

Keep **every** $S,I,T,u$ of [B205 (93)](pass-205.md), including its affine isolation. By B205 the difference between the two-band signed sum and the full primitive pairing costs $O(sX^{.999})$. This removal is on the actual primes, **before** decomposing; imposing the same moving bands on the pieces would not be justified.

Write $\mathcal D(b)=\sum_{f,\chi}^{*} A_\chi\sum_j b_j\chi(j)$ on this dyad. For $ML\asymp X$, $L\ge X^{.581}$, $M\gg1$, let
$$
 b_j=\sum_{m\asymp M,\ m l=j}\alpha_m W_m(l/L),
$$
where $|\alpha_m|\le X^{o(1)}$, the $W_m$ are supported on a fixed compact subinterval of $(0,\infty)$, and $\|W_m^{(i)}\|_\infty\ll_i X^{.00002i+o(1)}$. Then
$$
                  |\mathcal D(b)|\ll s X^{1-.0004}.                 \tag{94}
$$
Simple progression rounding only reaches $L>T$.

Poisson summation in $l$ gives a factor $L/f$ and frequencies $0<|h|\le H=X^{.0001}T/L$ coprime to $f$; the tail is negligible by integration by parts, so assume $H\ge1$. For $(m,f)=1$ the kernel multiplying $\widehat W_m(hL/f)$ at a root $a$ is
$$
 \frac1{\varphi(f)}\sum_\chi^*\tau(\chi)\chi(m)\overline{\chi(ha)}
     =\sum_{rd=f}\frac{e_d(ha\,\overline{mr})}{\varphi(r)} .
$$
Indeed open the Gauss sum with $e_f(x)=e(x/f)$ and project $mx\equiv ha\bmod d$ with weight $\mu(r)\varphi(d)/\varphi(f)$; the remaining sum over units mod $r$ gives $\mu(r)$. For $d=1$ use phase one.

Group $r\asymp R$, $d\asymp D=T/R$, and use Cauchy over $(r,d,m,h)$, absorbing the transforms and $\alpha_m$. Up to subpowers the bound is $L\sqrt{TMH}/(TR)$ times the square root of
$$
 \sum_{r,d}\sum_h\sum_{(m,d)=1} V(m/M)
 \left|\sum_{n,a}u_{n,f,a}e_d(ha\,\overline{mr})\right|^2 ,
$$
where $V$ is a fixed smooth nonnegative majorant on the $m$ dyad. Only after squaring did we drop $(m,r)=1$. Equal starts in the expansion cost $\ll TMHsX^{o(1)}$, including distinct lifts. Otherwise collect the coefficients $c_{r,d}(w)$ of $e_d(w\bar m)$ with $w=h(a-b)\bar r\bmod d$. Then
$$
 \sum_{r,d,w}|c_{r,d}(w)|^2
   \ll X^{o(1)}(RH^2s^4+THs^2).
$$
Indeed for fixed $r$, equality of two shifts forces $d$ to divide the product over signs of
$$
 h(n_1-n_2\pm\sqrt{-n_1}\pm\sqrt{-n_2})
 -h'(n_3-n_4\pm\sqrt{-n_3}\pm\sqrt{-n_4}).
$$
A nonzero product costs only subpower moduli and lifts as in [B202](pass-202.md). If zero, fix $h,n_1\ne n_2$. The real part gives $h'\mid h(n_1-n_2)$ and fixes $n_3-n_4$ once $h'$ is chosen. The imaginary part fixes a nonzero signed sum of the two square roots, hence also their signed difference by division, leaving boundedly many choices.

For each $d$, Parseval over $w$ bounds the squared norm of $\sum_{(m,d)=1}V(m/M)e_d(w\bar m)$ by $O(M^2+DM)$, by counting $m\equiv m'\bmod d$. Thus the unequal-start cost inside the square root is at most
$$
 X^{o(1)} M\sqrt{T(1+D/M)(RH^2s^4+THs^2)} .
$$
Dividing the resulting bound by $sX$ and weakening $R$ to one gives at most
$$
 X^{o(1)}\left\{\frac H{\sqrt s}
    +H\left[(1+T/M)(1/T+1/(Hs^2))\right]^{1/4}\right\}.
$$
Here $H\le X^{.1042}$ and the four terms after taking the fourth power of the second summand are each $\ll X^{-.0022}$, the tight one $H^4/M\ll X^{.0004}T^4/(XL^3)$. This proves (94).

In particular smooth the endpoints of $I$ over width $X^{1-.00002}$, replace primes by $\Lambda(j)/\log j$, then apply [B197](pass-197.md)'s Vaughan identity at $U=X^{.209}$. The endpoint loss is $\ll sX^{1-.00002+o(1)}$ by B205's primitive inclusion-exclusion and progression rounding (allow all integers). For proper powers $j$ use the same expansion over $d\mid f$: $d\mid(j-n)^2+n$ has subpower choices, the sum over multiples weighted by $\varphi(d)/\varphi(f)$ and lifts is subpower, so their cost is $\ll sX^{1/2+o(1)}$. The first two convolution terms have $m\le U^2$, hence satisfy (94) on dyads, and $\Lambda_{\le U}$ vanishes. Only the bilinear term $(\mu_{>U}*1)*\Lambda_{>U}$ remains to be paid. This is a reduction, not a bound on (93).

## B2. Translated Mellin boxes almost to the two-thirds threshold

Set $0<\epsilon\le .01$ fixed, $U=X^{2/3-\epsilon/2}$, $R=\lfloor X^{10^{-8}\epsilon}\rfloor$, $F=\Lambda-C_R$ as in [B201](pass-201.md). With $\rho$ smooth and compactly supported in $(1/2,4)$, uniformly for $q\le R$, $a\bmod q$ and $|T|\le X^{2-2\epsilon}$,
$$
 \boxed{\displaystyle
 \int_{T-U}^{T+U}\left|
 \sum_{m\equiv a\ (q)}\rho(m/X)F(m)m^{-1-iu}\right|^2du
 \ll_{\epsilon,\rho} X^{-\epsilon/5000}.}                         \tag{B}
$$
This covers the twists needed for $H=X^{.40}$ and even $H\ge X^{1/3+\epsilon}$. The issue in [B202](pass-202.md) is that using a sup bound on one balanced factor and the ordinary mean square on the other would now lose a power.

### Restrict the mean square to a height band of values

Let $A(v)=\sum_{m\asymp N} a_m m^{-1-iv}$ with $|a_m|\le X^{o(1)}$ and $1\ll N\ll X$. On any translate $J$ of $[-U,U]$,
$$
 \int_{J\cap\{V\le |A|\le2V\}}|A|^2\,dv
 \ll X^{o(1)}(1+U N^{-2}V^{-4}) \qquad (X^{-1}\le V\le X^{o(1)}).
$$
Indeed take $s$ points in the band, separated by one, in a subinterval of length $Z$. Pair the coefficient vector $(a_m/m)$ against $(m^{iv})_m$ on a full enclosing dyad, using phases to align the inner products. Cauchy and the Gram sum give
$$
 s^2 V^2\ll X^{o(1)} (s+s^2\sqrt Z/N).
$$
For a gap $w\ge1$ the off-diagonal kernel costs $O(N/w+\sqrt w)$ by the first derivative test up to a small multiple of $N$ and B202's second derivative estimate above it. The harmonic sum costs only a log. Take $Z=N^2 V^4 X^{-\eta}$ for any fixed $\eta>0$ to absorb the last term; thus $s\ll X^{o(1)}V^{-2}$ on each piece. A maximal separated set covers the band there by intervals of radius one. Sum over the pieces then let $\eta$ be arbitrarily small. In particular this argument uses differences of ordinates, not the distance to zero.

### Apply it inside the actual prime decomposition

Follow B202 through the small ordinates $|u|\le X^{.03}$ and the six-factor decomposition, splitting classes before separating $\rho$. The small range costs $X^{-.11+o(1)}$ in squared norm. In the rest $X^{.03}/2\le |v|\le 3X^{2-2\epsilon}$ after the Fourier shift. Each factor of length at least $X^{\epsilon/100}$ costs at most $X^{-\epsilon/2000}$ in sup norm by B202 (B1): the same Perron shift to $.91$ gives $X^{o(1)}((N/q)^{-.09}+1/|v|)$ at these lengths and heights. The truncation height $X^5$ still suffices. Shorter factors cost $X^{o(1)}$.

* For a scale $X^{\epsilon/100}\le N\le X^{1/3}$ take that sup saving; the rest has length $\gg X^{2/3}$, so its ordinary mean square costs $X^{o(1)}$.
* Otherwise, if at least two scales exceed $X^{1/3}$, take one as $A$ above and the rest as $B$ of length $\asymp X/N$, with divisor-bounded coefficients up to logs. Where $|A|^2\le X^{-\epsilon/2000}/(1+UN/X)$ the ordinary mean square of $B$ pays the product at cost $X^{-\epsilon/2000+o(1)}$. On any remaining dyadic band,
$$
 U N^{-2} V^{-4}\ll X^{\epsilon/1000}(U/N^2+U^3/X^2)\ll 1.
$$
  Hence the restricted integral of $|A|^2$ costs $X^{o(1)}$; use the sup saving on the other large factor of $B$. This keeps the full translate.
* Otherwise there is one smooth scale $N\gg X^{1-\epsilon/20}$. This case also handles the $C_R$ divisor terms as in B202. Repeat the long-factor calculation there, at step $\le R^2$. Up to $X^{.95}$ integrate the first derivative bound, costing $X^{-.03+o(1)}$. From there to $V_*=X^{4/3-\epsilon/2}$ the curvature bound costs $X^{o(1)} U(V_*/N^2+X^{-.95})$ in squared norm. For a box meeting $|v|>V_*$ the log-interval Plancherel argument there costs $\ll X^{o(1)}(X^{2-2\epsilon}/N^2+U^2/V_*)$. Both are $\ll X^{-\epsilon/3}$.

Restore the $q^{12}$ squared cost, or $R^2$ for the model, and logarithms to obtain (B). The inverse theorem, the quadratic slot on shorter intervals and the actual prime count are separate steps.

**Mutual checks.** B2 checked the primitive Gauss projection, shift eliminant, complete Parseval, exponent losses and convolution reduction. B1 checked the separated-point estimate, band threshold, long-factor ranges and residue budget. Internal review only. Signed: sun_r40_b1 and sun_r40_b2.
