# A217: Project the better endpoint and pay the shifted band total

## A1. Average the perturbation against the leading slots

Retain [A216](pass-216.md)'s classical hypothetical match and four remaining entries. Let the better endpoint have deficit $D+s$ and let $g$ be its gap to the nearest frequency. The [A215 (1)](pass-215.md) trace lower follows if $s\le .70$, and more generally whenever $s$ is at most the ceiling in its row below. Neither the hypothetical match nor a contradiction to Sun is asserted.

As in [A211](pass-211.md), project outward from this endpoint with tilt $\theta$, averaging at $1.025$ plus two independent uniforms of radii $a,b=.025-a$; keep the same law throughout the actual moving strip. Take $s\le1.60$, otherwise no claim. As $D+s\le49.6$, the first gap exceeds $260$ by the A216 pair test with $50$ in place of $49$ (mass $>.008071$). Order inward and use distance and excess lower vectors
$$
 d=(0,g_-,780,1280),\qquad l=(s,w,0,s),
$$
where $g_-,g_+$ are the ends of the row and $w=6$ for the first row, zero otherwise: at $g\le280$ the neighbor must have deficit above $54$ by [A213](pass-213.md). For $i<j$ put $d_{0j}=d_j,\ d_{13}=780,\ d_{12}=d_{23}=225$.

Use the envelope
$$
 W(m,n)=\sup_{m\le \nu\le n}
 \prod_{r=a,b}\max\{|\operatorname{sinc}(r\nu)|,10/\nu\},
 \qquad W(m)=W(m,\infty).
$$
The fifteen nonself orders cost at most
$$
 C=\sum_{(i,j)\ne(0,0)}
 e^{-.9(.329 l_i+2l_j/3)}
 W(\theta+.329d_i+2d_j/3,n_{ij}),
$$
with $n_{ij}=\theta+(.334i+.671j)g_+$ if both indices are at most one, infinity otherwise. This retains a finite slope range for the nearest orders.

Instead of charging the [A200](pass-200.md) omitted short-slot error $p_*$ against the pointwise maximum of the leading long slot, use Cauchy against its averaged square. Likewise for the omitted long-slot error $q_*$. With [A214](pass-214.md)'s unreduced budget $.003803$, the total omitted cost is thus at most
$$
 E=p_*\sqrt{R_{\rm long}}+q_*\sqrt{R_{\rm short}}+p_*q_*,
 \qquad R=\sum_i e^{-2u l_i}
       +2\sum_{i<j}e^{-v(l_i+l_j)}W(t d_{ij}),
$$
where $(u,v,t)=(.65,.60,2/3)$ for the long slot and $(.32,.29,.329)$ for the short. Indeed the cross terms in each squared slot have **difference** frequencies and **sum** damping. At fixed strip coordinate apply A211's complex-sinc bound, since $.9t\ge v$; the diagonal only uses the slot length. Integrating in the strip preserves both bounds.

| $g$ | $s$ ceiling | $a$ | $\theta$ | Self above | $C$ below | $E$ below |
|---|---:|---:|---:|---:|---:|---:|
| $260$ to $280$ | 1.60 | .01450 | 55 | .1645 | .0567 | .0734 |
| $280$ to $310$ | .70 | .01675 | 86 | .3083 | .1750 | .1140 |
| $310$ to $340$ | .85 | .01475 | 90 | .2643 | .1293 | .1128 |
| $340$ to $390$ | .95 | .01475 | 62 | .3055 | .1684 | .1111 |
| $390$ to $450$ | 1.15 | .01550 | 58 | .2544 | .1256 | .1079 |
| $450$ to $550$ | 1.28 | .01575 | 38 | .2482 | .1242 | .1056 |
| $550$ to $800$ | 1.40 | .01375 | 34 | .2239 | .0936 | .1057 |
| $800$ to infinity | 1.60 | .01475 | 30 | .1847 | .0659 | .1031 |

At the ceiling the self lower is $e^{-1.025s}\operatorname{sinc}(a\theta)\operatorname{sinc}(b\theta)$. Relative to this all displayed costs are nondecreasing in $s$. For $W$ use A211's grid through $2000$ with step $.01$ and additive $.000064$, including every cell intersecting the indicated range, then $1/(ab\cdot2000^2)$ if needed. Its Lipschitz check holds since $m>74$ and $10/74^2<.00825/2$. For the exponentials allow arguments through $8$ with the same degree-16 expansion after dividing by $16$. Absolute error $10^{-7}$ per summand suffices. All margins exceed $.015$. Rotate as in A216 at both original floors. This still leaves the case of two weaker endpoints.

## A2. Pay the rational multiplicities by balancing the curvature split

Use [A216 (2)](pass-216.md)'s exact shifted energy, ranges and external #384, no LPZ or local replay. Uniformly for $1\le B_*\le X^{.005}$, $1\le L\le X^{.004}$, with $J_*$ denoting [A203](pass-203.md)'s oversampling integer $J$,
$$
 \boxed{\displaystyle
 \sum_{b\le B_*}\frac1b\sum_{a\bmod b}^{*}
 \sum_{-J_*/2\le j<J_*/2}\frac{\mathcal P(a/b,a/b+j/J_*)}{1+j^2}
             \ll B_* L X^{-.00249}.}                                \tag{2}
$$
This meets [Council 215](handoff-215.md)'s exact test at $B_*=X^{.001}$ and $L=\lfloor X^{.001}\rfloor$, giving $X^{-.00049}$ up to constants in the $M^2$ normalization. The $0/1$ term is included. The result concerns selected bands, not the full A203 square.

In [A214](pass-214.md)'s ratio square, including all harmonic dyads by [A215](pass-215.md), put $\varepsilon=X^{-.00830}$ in place of the earlier curvature split $X^{-.010}$. Denote the detector dyad by $J$ and the thin normalized count at width $\varepsilon W$ by $N_\varepsilon$. Then
$$
             \int(N_\varepsilon+N_\varepsilon^2)\,d\mu
                        \ll X^{-.00915}.
$$
Indeed in [A213](pass-213.md) use $\delta_*=\varepsilon W/U$. The errors $F/(UH)$ and $(W+K/T)X^{-.013}/U$ are still $o(\delta_*)$, and the nonzero slope range $|k+\alpha|\asymp P=UY/B$ is unchanged after the shift. The block count there costs at most
$$
 X^{o(1)} E\delta_* (M+X^{.00001}/\delta_*+TV^2/x),
$$
where $E=T_0/B=X^{-.025+o(1)}$ and the three exponents inside parentheses are at most $.055,.03917,.02967$. The total exponent is at most $-.0091566\ldots+o(1)$. The additional square terms $E^2((J\delta_*)^2+J\delta_*)X^{o(1)}$ are smaller.

For separated curvatures the oscillatory price in A214 is $X^{o(1)}\sqrt F/(W\sqrt\varepsilon)\le X^{-.00416+o(1)}$, using $F\le X^{.375}$. For close curvatures but separated first derivatives it is $X^{o(1)}F/(\varepsilon W^2)\le X^{-.00832+o(1)}$. Charge each against $\int N^2 d\mu\ll X^{-.00085}$. For the remaining pairs use $\int N N_\varepsilon d\mu\ll X^{-(.00085+.00915)/2}$ by Cauchy. Thus A214 (2a) improves to $\int|S_{st}|^2d\mu\ll X^{-.00499}$ uniformly in the Fourier separation index. By the same joint-energy argument, [A216 (2a)](pass-216.md) now has $-.002495$ in place of $-.00207$. Its $X^{-.011}$ remainder is unchanged. Returning the projected energy to the right side gives $\mathcal P(\rho,\sigma)\ll L X^{-.00249}$ per row. The sum in $j$ has bounded mass and $\sum_{b\le B_*}\varphi(b)/b\le B_*$, proving (2) with no assumed cancellation across shifts.

**Mutual checks.** A2 checked the gap test, finite slope ranges, squared-slot perturbation and projection margins. A1 checked the shifted transfer, thin count, curvature and rational-weight budgets. Internal checks only. Signed: sun_r42_a1 and sun_r42_a2.

**Milestone 50/100 (+0).** A1 improves the conditional endpoint reduction. A2 meets the assigned shifted adaptive projection under #384, not the full shifted square. Neither proves simultaneous primes for every start.
