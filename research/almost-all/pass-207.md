# A207: Repulsion of close waves and independent prime modulations

## A1. An averaged zero kernel excludes nearly equal competitors

Keep [A206](pass-206.md)'s classical setting: a hypothetical exact match, $\Delta\le48$, and up to two competitive outer zeros with multiplicities in [A200 (1)](pass-200.md). The [A195 (1)](pass-195.md) trace lower on positive measure holds if the outer frequencies differ by at most $58$, **including multiplicity**, or if both outer deficits exceed $58$. No central restriction, #003 or #384 is used. The match itself is not asserted.

### Smooth the Euler series with the same additive shift, not the same multiple

For any fixed $h,c>0$ put
$$
 F_h(d,z)=\int_0^\infty e^{-(v/h)^2-dv}\cos(zv)\,dv.
$$
For any bounded selection of bounded zeros in [A199 (1a)](pass-199.md)'s scaled coordinates and any bounded real $b$, we get
$$
 \boxed{\displaystyle
 \sum F_h(d,\tau-b)\le
   \frac{c^2+1/2}{2c}\frac{h\sqrt\pi}{2}
    +\left(1+\frac1{4c}\right).009(1-1/\sqrt5)+o(1).}              \tag{1}
$$
Here $c$ is only a polynomial parameter, not the conductor. Indeed fix $a>0$, retain A199's $\sigma,\sigma_1,\kappa,t=\gamma-b/L$ and its difference $D$. Let $u$ be centered Gaussian with characteristic function $e^{-(v/h)^2}$. Then
$$
 \mathbb E\left[(c^2+1/2)D(1,u/L)+2cD(\chi,t+u/L)
                 +\tfrac12D(\chi^2,2t+u/L)\right]\ge0.
$$
The common real Fourier multiplier on the Euler coefficients is positive, so the polynomial is $(c+\cos\theta)^2$ on units; at excluded primes only the zeta term remains. The expectation is essential.

Truncate to $|u|\le\sqrt L$ with negligible loss by the absolute Euler bounds $O_a(L)$. The zeta term divided by $L$ then contributes the expectation of $a/(a^2+u^2)$ up to $o(1)$, namely $F_h(a,0)$ by the Laplace transform. For the two high arguments apply the completed logarithmic derivative and Stechkin pairing exactly as in A199, whose gamma and conductor costs are uniform on these shifts. The selected zeros of $\chi$ now cost, after division by $L$,
$$
 \mathbb E\,\frac{a+d}{(a+d)^2+(\tau-b+u)^2}
                  =F_h(a+d,\tau-b)
$$
up to $o(1)$; the reflected and $\sigma_1$ terms there are bounded before division. Divide by $2c$ in the combined inequality. Taking $a\downarrow0$ after the large-$L$ estimate gives (1) by uniform continuity, also for moving bounded selections.

### Numerical inequalities with slack

Take $b$ the midpoint of a pair of ordinates. Each row rules out the indicated simultaneous upper bounds on deficits and gap by (1).

| $h,c$ | Deficit ceilings | Gap ceiling | Pair mass greater than | Budget below |
|---|---|---:|---:|---:|
| $.012,.85$ | $48,48$ | $132$ | $.01410$ | $.014086$ |
| $.012,.85$ | $48,54$ | $123$ | $.01410$ | $.014086$ |
| $.012,.85$ | $54,54$ | $113$ | $.01410$ | $.014086$ |
| $.014,.84$ | $58,75$ | $58$ | $.01537$ | $.01536$ |

Use $z$ equal to half the gap ceiling. The kernel decreases in $|z|$ since the convolution of the even decreasing Gaussian and Cauchy kernels is even decreasing (layer into centered intervals), also by continuity at $d=0$. It decreases in $d$ here: after $v=hr$, use $\cos(hzr)\ge1-(hzr)^2/2$, $h|z|\le.8$ and the mean of $r^2$ under $r e^{-r^2-hdr}\,dr$ at most its value one at $d=0$ by decreasing reweighting. For a direct check evaluate
$$
 h\Re\sum_{j=0}^{14}\frac{[-h(d-iz)]^j}{j!}I_j,\qquad
 I_0=\sqrt\pi/2,\ I_1=1/2,\ I_{j+2}=(j+1)I_j/2.
$$
Taylor's integral remainder has size at most $h(1.4)^{15}I_{15}/15!<5\cdot10^{-9}$, since the exponential has modulus at most one and $I_{15}=2520$.

### Apply the extra horizontal cost

Take $J$ as in [A197](pass-197.md), then $R_0$ sufficiently large for [A205](pass-205.md) if at most one competitor lies through it. Otherwise retain both through $R_0$ and use $R_*$ much larger later. Normalize by removing $e^{-d_0 y}$, $d_0$ the best central deficit.

* Suppose both outer deficits exceed $58$. Besides A200's perturbation $<.098$ for two central zeros or $<.20$ for one, the two extra waves cost at most
$$
        2.1\cdot2(e^{-3.2}+e^{-6.5})+4e^{-9.7}<.179
$$
as both central slots including the above-curve errors have modulus $<2.1$. The central product has modulus one with only the match, and exceeds $.83$ if $|d_c-\Delta|\ge6$ by the triangle inequality after removing the best wave. Otherwise $d_c\le54$, so the gap exceeds $123$. By A200's bad-interval argument both midpoint distances to odd multiples of $\pi$ can simultaneously be taken at least $.615$. The central average then has modulus at least $\sin^2(.615)-.020742>.312$.

* Otherwise a gap at most $58$ forces one outer deficit above $75$ by the last row. Retain the other outer wave; if necessary normalize by the smaller of its deficit and $d_0$. Use [A201](pass-201.md) through A205's **bounded leading** calculations: keep their above-curve error bounds unchanged, not charging the omitted outer zero yet. The margin before this omission exceeds $.002$ up to $o(1)$, including the [A203](pass-203.md) large-frequency case and the internal A205 interval certificate. The omitted zero costs at most
$$
        3.1(e^{-8.64}+e^{-17.55})+e^{-26.19}<.00055
$$
including its self term, as both other slots including above-curve errors have modulus $<3.1$.

In either case choose a single rotation on an interval of length $\gg_{J,R_0}1$ from the bounded leading terms as in A197, keeping normalized margin $.00195$ before the last omission. Even $.0014e^{-50.4}>e^{-57.2}$ with room for A197's tails, taking $R_*$ after this choice. Both actual norm floors and the moving divisor cut remain unchanged. This is not a conclusion against Sun or the original signed sum.

## A2. The additive wave can be chosen independently at each prime

Retain [A206](pass-206.md)'s samples and notation, now using external #384 including modulus one, no LPZ or local replay. With the actual signed $f_p$ of [A199](pass-199.md),
$$
 \boxed{\displaystyle\sum_p\sup_{\alpha\in\mathbb T}
  \left|V^{-1}\sum_v\phi(v/V)f_p(v/V)e(-\alpha v)\right|
     \ll X^{-.0034}/M.}                                             \tag{2}
$$
Thus even optimizing a different additive test per prime is paid. This is not an estimate of the full integer square.

Choose $\alpha_p$ and phases $c_p$ in A206's $C$. Its linear Poisson formula uses $\lambda=(k+\alpha_p)/p$. Importantly its absolute bound $X^{-.0641}$ on the centered detector after taking the oscillatory integrals holds for **any deletion of frequencies** $(p,k)$. Only the constant square and coherent frequencies need new treatment.

### Heavy bins on the actual triple

Put $H=1+|\xi|/Y$, $W=HX^{.0005}$, and partition the frequencies into bins of width $W/B$. A prime occurs at most once in each bin and two distinct primes share at most one bin: subtract two coincidences and use $2W/B=o(U^{-2})$ and $|k|\ll UE=o(U)$. Call bins with $m\ge UX^{-.007}$ primes heavy. Thus $\sum_{\rm heavy}m/U\ll X^{.007}$ by counting pairs.

Pair each heavy term directly against $P_F$ with detector $\psi G$, omitting its $1/p$. This costs $\ll X^{-.025+o(1)}/M$. Indeed for the smooth factor $a(y/B)$ of that term, conjugated, [A174](pass-174.md)'s linearization gives
$$
 B^{-1}\sum_n F(n)\sqrt{B/n}\,\psi(x/(Kn))G(x/n)a(n/B)
     w((2\pi n\lambda-\xi)/Y)e(-\lambda n)+O(X^{-.24+o(1)}).
$$
Set $z=Y\log(y/n)$, freeze all smooth factors at $n$ and linearize $e(-\lambda y)$ with argument error $O(T_0 z^2/Y^2)$ on $|z|\le X^{.001}$; use rapid decay elsewhere. Take a reduced $a_0/q$ with $q\le Q_*=\lfloor X^{.18}\rfloor$, $|\lambda-a_0/q|\le1/(qQ_*)$. Since $1/Q_*=o(Y/B)$ and $Y/B\ll\lambda\ll E$, $a_0\ne0$, $q\gg1/E$ and all triple factors exceed $q$. The principal coefficient on units costs $X^{o(1)}/q$ times $X^{o(1)}/M$ by the Ramanujan sum and [A169](pass-169.md). For nonprincipal characters use [A192](pass-192.md)'s sharp triple bound. The remaining Mellin mass is $\ll X^{o(1)}\sqrt{(R+B/(qQ_*))/M}$ by Cauchy and Plancherel on the amplitude and its first derivative: $H\ll R$, and differentiating $G$ costs $O(R/\sqrt M)$ in square norm. Tails past $X^2$ are negligible by parts. Including character coefficient mass $\le\sqrt q$, this costs $X^{o(1)}\sqrt{qK/B+1/(MQ_*)}$, sufficient.

### Light bins: count triangles with three different incidences

Localize $y/B$ by a smooth partition on intervals of length $\asymp1/H$, with derivatives of order $j$ costing $O_j(H^j)$. At each interval retain just frequencies whose packet weight meets it. For each prime their $k$ lie in an interval of length $O(UY/B)=O(UE/H)$ by the affine frequency cut. In the constant square pairs with $B|\lambda-\lambda'|>W$ are negligible by parts. The rest cost at most
$$
       \frac{X^{o(1)}}{HU^2}\sum_{\rm light}m^2
$$
using neighboring bins and $2ab\le a^2+b^2$, where $m$ now counts the retained incidences. Bins with $m<X^{.01}$ contribute $\ll X^{.01}U^2 E$ to the numerator sum.

Fix a larger dyad $m\asymp L$ and write $S=\sum m^2$. Join two primes if in the same such bin. This is a union of edge-disjoint cliques. The number of ordered triangles whose three edges have distinct bins is $\ll U^3 E X^{.0005}$. Indeed around the triangle the $\alpha_p$ cancel, giving
$$
  z=\sum_{i=1}^3 \delta k_i\prod_{j\ne i}p_j,\qquad |z|\le 24W,
$$
where $\delta k_i$ is the difference of the two labels at vertex $i$, nonzero of modulus $O(UE/H)$. Thus $z\ne0$ by reduction modulo $p_1$. For fixed $p_1,p_2,z,\delta k_1$, that congruence leaves $O(1)$ choices of $p_3$; the bin per edge is unique.

Conversely $S\ll UL+U^2/L+U^2(E X^{.0005})^{1/3}$. To see this assume $S$ exceeds sufficiently large multiples of both first terms. For each bin $J$ and outside prime $q$, let $d_J(q)$ count its neighbors inside $J$. With vertex degrees $d_p$,
$$
 \sum_{J,q}d_J(q)\gg L^{-1}\sum_p d_p^2-O(S)\gg S^2/(UL)
$$
since each vertex belongs to $\gg d_p/L$ cliques and their internal edges cost $O(S)$. There are $O(US/L^2)$ slots, so the mean exceeds two and Cauchy gives $\sum d_J(q)(d_J(q)-1)\gg S^3/U^3$. These are just distinct-bin triangles by edge uniqueness. Comparison proves the bound.

As $X^{.01}\ll L\le UX^{-.007}$, summing dyads and the $O(H)$ intervals bounds the light constant square by $X^{-.007+o(1)}$. Multiply by $1/M$, add A206's centered estimate and apply Cauchy against $Q_G(F)\ll X^{o(1)}/M$. The heavy terms cost $X^{-.018+o(1)}/M$ directly. This proves (2).

**Mutual checks.** A2 checked the common additive smoothing, the four pair masses and both perturbation costs. A1 checked the heavy approximation, Mellin prices and two counts of distinct-bin triangles. Internal checks only. Signed: sun_r40_a1 and sun_r40_a2.

**Milestone 50/100 (+0).** A1 handles near-coincident outer zeros conditionally, not every four-wave configuration. A2 allows an independent additive test per prime, not arbitrary sample data. Neither establishes a prime pair for every start.
