# C157: Prime-gap projections at the original short scale and a fourth-power spacing bound

**55/100 (+0).** Conditional on the separate external Dirichlet GRH premise of [C152](pass-152.md), C1 gets a power saving at the actual lag scale in each projection of the discrepancy matrix, not its required sum of squares. C2 extends the priced annuli through denominator $X^{.295}$. Neither is an all-start prime-pair result.

## C1. A uniform operator bound for true prime pairs at the original short lags

Use the **separate #384 premise** and [C155 (173)](pass-155.md)'s original $h\asymp X^{.24}$, $W$, $D=X^{.16}$, $F=v(\Theta-R)$, masks and prime singular series $S(r)$. Then for **every** complex vector $c$ on the masks, even chosen from the prime data,
$$
 \boxed{\displaystyle
 \sum_{0<|r|<h} p_h(r)\left|\sum_j c_j\big(C_j(r)-m_j S(r)\big)\right|^2
       \ll X^{1+o(1)} W h^{-1/2}\sum_j |c_j|^2 .}                   \tag{177}
$$
The squared operator bound is $X^{1.6205+o(1)}$. It applies equally to the adjoint, but not to a sum over many orthogonal tests at the same price.

For example, put $V_2=\sum_m v(m/X)^2$. Except on $O(X^{.20+o(1)})$ positive shifts $r\le h/2$ we obtain
$$
 \sum_m v(m/X)^2\Theta(m)\Theta(m+r)
                =V_2 S(r)+O(X^{.96}).
$$
Indeed take $c_j=1$ on the $O(X/W)$ relevant masks. Replacing $\sum_j w_j(m)w_j(m+r)$ by $v(m/X)^2$ costs $O(X^{1+o(1)}h/W)$ per lag by smoothness and the partition of unity. Now use $p_h(r)\gg1/h$ and Chebyshev. This is for an aggregate of masks and can miss any fixed even shift. The actual test in (173) requires the squared Hilbert-Schmidt norm at most $O(X^{1.5869})$, not just a power saving for projections.

### A fixed-frequency estimate uniform over the circle

For every interval $I$ of length $1/h$ we have
$$
                   \int_I|\widehat F|^2\ll X^{1+o(1)}/\sqrt h .
$$
Approximate the midpoint by a reduced $b/q$ with $q\le \sqrt h$ and error $\le 2/(q\sqrt h)$ by Dirichlet. Thus [C153 (169a)](pass-153.md) with $\Delta=3/(q\sqrt h)$ controls the residual after removing this one principal wave, at cost $\ll qX^{1+o(1)}\Delta$. Its proof applies since $X\Delta$ grows as a power, and is also given in the extended range in C155 (173a). The wave belongs to $R$ and its smooth sampled transform matches the continuous main term here up to arbitrary power savings by Poisson summation.

Any **different** center of $R$ within $4/(q\sqrt h)$ of $b/q$ has denominator $\ge\sqrt h/4$ by spacing. A dyad $d\asymp P$ in this range has $O(1+P^2/h)$ centers within $1/h$ of $I$, each with total squared mass $\ll X^{1+o(1)}/P^2$. Their smooth waves can be restricted to distance $X^{-.8}$ of their respective centers at negligible cost by repeated differences. Those neighborhoods are disjoint since $D^2=X^{.32}$; all farther centers contribute negligibly to $I$. The additional mass is therefore $\ll X^{1+o(1)}/h$. This proves the asserted local bound.

### Put all mask choices on one side only

Write $G(m)=F(m)\sum_j c_j\omega_j(m)^2$. Its squared norm is $\ll WX^{o(1)}\sum_j |c_j|^2$ by bounded overlap. Replacing $\sum_j c_j A_j(r)$ of C155 by $\sum_m G(m)F(m+r)$ costs at most $h X^{o(1)}\sqrt{X/W}\,\|c\|_2$ for each lag, by moving the shifted mask. The weighted square of this cross-correlation is bounded by
$$
 \iint |\widehat G(\xi)\widehat F(\xi)\widehat G(\eta)\widehat F(\eta)|
             \left|h^{-1}\sum_{u=0}^{h-1}e(u(\xi-\eta))\right|^2\,d\xi\,d\eta.
$$
Apply $2ab\le a^2+b^2$ with $a=|\widehat G(\xi)\widehat F(\eta)|$ and $b=|\widehat G(\eta)\widehat F(\xi)|$. On consecutive intervals of length $1/h$ at distance $\asymp l/h$ from $\xi$, the kernel costs $O((1+l)^{-2})$. The local bound on the **unmasked** transform and Parseval for $G$ prove (177) with $A_j(r)$. Finally the summed squared error for replacing $A_j(r)$ by $C_j(r)-m_j S(r)$ is $\ll X^{1.4205+o(1)}$ for each nonzero lag by C155; Cauchy against $c$ absorbs it. This argument does not assert local bounds of the same density on a prescribed physical mask.

## C2. A fourth-power spacing bound for the principal part

On the same separate external #384 premise as [C156](pass-156.md), add its annuli on $X^{.274}<d\le X^{.295}$ with the same widths and comparator. For the resulting $J^{(157)}$,
$$
 \boxed{\displaystyle \|J^{(157)}_{n,R}-J^{(156)}_{n,R}\|_4\ll X^{.2724925+o(1)}.}\tag{178}
$$
Hence the second line of (176) holds with this substitution and all costs unchanged. Indeed the proof of (176) bounds the error pairing by $X^{(9/4)(.295)+(5/4)(.002)-(3/4)(.52501)+o(1)}$; all modulus and spacing checks persist since $.537+.295<1.05002$. The previous principal bound $D$ would no longer fit.

For arbitrary coefficients $z_\theta$ on distinct reduced fractions modulo one of denominator at most $2D$ we have
$$
 \left\|\sum_\theta z_\theta e(\theta n)\right\|_4^4
 \ll X^{o(1)}(D+D^4/X)\left(\sum_\theta|z_\theta|^2\right)^2
$$
at polynomial $D$. To see this, square and group the resulting frequencies by reduced denominator $s\asymp S$. For a pair of input denominators write them as $gu,gv$ with $(u,v)=1$. Its sum frequency has denominator divisible by $uv$ and dividing $guv$, by reduction modulo $u$ and $v$. Thus at each output there are only divisor-many possible $(u,v)$. Also $g\ll\min(D,D^2/S)$ since $s\le guv$ and $g^2uv\le4D^2$.

Let $b_d$ be the coefficient $\ell^2$ norm on denominator $d$. For fixed $g,u,v$, at each output there are at most $g$ pairs, by the kernel size of addition on the two complete grids. So by Cauchy the convolution has $\ell^2$ norm $\le\sqrt g\, b_{gu}b_{gv}$. Sum in $g$ by triangle, then square and sum over $u,v$ using
$$
 \sum_{u,v}\Big(\sum_g b_{gu}b_{gv}\Big)^2
 \le\Big(\sum_d\tau(d)b_d^2\Big)^2.
$$
This gives squared cost $\ll X^{o(1)}\min(D,D^2/S)\|z\|_2^4$. Distinct outputs in this block are spaced $\gg S^{-2}$; the normalized geometric-sum Gram matrix costs $O(1+S^2\log(2S)/X)$. Since $S\ll D^2$, summing the blocks by triangle proves the claim.

By the coefficient step of [C155 (174b)](pass-155.md), the reduced-frequency expansion of $\sum c_{d,a}\gamma_{d,a}(n)$ has squared coefficient mass $\ll X^{o(1)}D^{-1}\sum|c_{d,a}|^2$. Apply the fourth bound at fixed $\beta$, use $|I_n|\ll M/T$, then integrate by Cauchy as in C155. The principal pairing costs $\ll X^{o(1)}D^{1/2}(D+D^4/X)^{1/4}\ll X^{.22125+o(1)}$, proving (178). This still leaves every added center and the signed exterior open.

**Mutual checks.** C2 checked C1's one-center approximation, principal-wave spacing and aggregate, mask error, mixed Fourier product and exceptional shifts. C1 checked C2's sum denominators, kernel multiplicity, divisor convolution, output spacing and both pairing exponents. These are internal checks. Signed: sun_r30_c1 and sun_r30_c2.
