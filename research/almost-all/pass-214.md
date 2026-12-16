# A214: Only a middle best can remain; joint detector energy

## A1. Only a unique middle best with both endpoints losing more than one can remain

Retain [A213](pass-213.md)'s classical exact hypothetical match, $\Delta\le48$, and at most two competitive outer entries in [A200 (1)](pass-200.md), with multiplicity. There is just one central entry. The [A195 (1)](pass-195.md) positive-measure lower follows **unless** there are two competitors and the three ordered frequencies $\tau_0<\tau_1<\tau_2$ satisfy all of:
* The middle entry is the unique best, of deficit $D$.
* Each endpoint deficit exceeds $D+1$.
* $\tau_2-\tau_0>800$.

This permits the match to be either the middle or an endpoint. It is a trace diagnostic, not an assertion of the match or a Sun conclusion.

Keep [A209](pass-209.md)'s order $J,R_0,R_*$; by its reductions take both competitors through fixed $R_0$, each deficit below $75$. All distances to a best entry exceed $265$ and every gap exceeds $225$ by A213, since $D\le48$. If the middle is best the span exceeds $800$: otherwise the smaller distance to it lies in $[t,t+25]$ for $t=265+25j$, $0\le j\le5$, and the larger is at most $800-t$. Center A213 (1a) at the middle with $h=.0032,c_0=1$. The budget is below $.005877$, but
$$
 F_h(48,0)+F_h(75,t+25)+F_h(75,800-t)>.005994
$$
for all six choices. Use [A211](pass-211.md)'s decreasing-kernel check ($h|z|\le1.712$) and its degree-18 computation with $|h(d-iz)|<1.8$.

### Subtract the nearby endpoint before projecting

Use [A199](pass-199.md)'s kernel $K(d,\tau)=(130+d)/((130+d)^2+\tau^2)$ centered at the **match**. The disk proof in A213 also applies with $u=0$ identically, $a=130$ fixed, $c_0=7/8$. Thus the sum of $K$ over retained zeros through $R_*$ after subtracting the match is below
$$
 (c_0^2+1/2)/(260c_0)+(1+1/(4c_0))\cdot.003-1/178+o(1)<.003803.
$$
Use $B=.003803$ in A200's $p_*,q_*$, reducing it by $130/(130^2+330^2)$ if a competitor has modulus at most $330$ (the kernel increases in $130+d$ up to the actual modulus, which exceeds $265$).

If a best wave is an endpoint, project at that endpoint as in A211 and set $s=0$. Otherwise the middle is uniquely best. Project at the better endpoint and put $s$ equal to its deficit minus $D$; we treat $s\le1$, so its distance $g$ to the middle exceeds $288$ by A213. Use A211's two radii $.0145,.0105$, tilt $82$ instead of $73$, ordering entries from the chosen endpoint inward. The ordered lower bounds for excess deficits are $l=(s,0,s)$. For the omitted product perturbation take
$$
 E=p_*(1+2e^{-.65s})+q_*(1+2e^{-.32s})+p_*q_*.
$$
If the middle is best and $g\le330$, there are two possibilities. With the match in the middle, reduce $B$ as above. With the match an endpoint, $\Delta-D\ge s$; use the unreduced $B$ but multiply the displayed $E$ by $e^{-.32s}$. Indeed A200's omitted short and long errors are normalized at the best central deficit $\Delta$, so each gains at least this factor on normalization at $D$. Relative costs still increase with $s$ as in A211 since $.32+.65<1.025$.

Here are bounds at the indicated upper endpoints, using A211's same supremum grid and error allowances for the eight nonself orders, with the lower distance vector $d$ as shown:

| Case | $s$ | $d$ | Self above | Eight below | $E$ below |
|---|---:|---|---:|---:|---:|
| Best endpoint | 0 | $(0,265,490)$ | .6875 | .2900 | .1761 |
| Middle best, $g\le330$ | 1 | $(0,288,800)$ | .2466 | .1409 | .0886 |
| Middle best, $g>330$ | 1 | $(0,330,800)$ | .2466 | .1048 | .1217 |

For the first vector the two spacings sum to at least $265+225=490$. In the second row $.1217e^{-.32}<.0886$, covering the match at an endpoint. These margins on the moving strip permit A211's fixed-interval rotation at $.005e^{-50.4}>e^{-57.2}$ and both original floors. In the unresolved middle-best case $s>1$ we can still use the uniform $E<.1217$.

## A2. Square the oscillatory sum after grouping the ratios

Use [A210](pass-210.md)'s external #384 (RH suffices), no LPZ or local replay, with $\gamma=\xi$, $H=X^{.1958}$, $T=X^{.123}$. In [A212](pass-212.md)'s notation take $L=\lfloor X^{.001}\rfloor$ modulations per window, allowing empty components. Write the partner test as
$$
 B_v=\sum_{i,s} b_{is}(r)e(\alpha_{is}v+\beta_i(r-c_i)^2),
          \qquad r=v/V.
$$
Keep the same supports, bends and derivative prices $b_{is}^{(l)}\ll_l X^{o(1)}H^l$. Suppose
$$
 \mathcal E=\sum_{i,s}\sum_{l=0}^2 H^{-2l}
              \int|b_{is}^{(l)}(r)|^2dr\ll X^{o(1)}.
$$
Then for every original packet, detector translate and prime cutoff,
$$
 \boxed{\displaystyle
       |V^{-1}\sum_v Z_v^{(\xi)}\overline{B_v}|
                   \ll X^{-.00047}/M.}                              \tag{2}
$$
The energy hypothesis is across all components, not per component. We keep the same test across primes.

### Start with one pair of modulation indices

For each dyad $J>X^{.014}$ use A212's cells with $\lambda=W/F$, $W=HX^{.00001}$, $F=KJ$ and [A213](pass-213.md)'s $b=X^{-.010}$. For fixed modulation indices $s,t$ in the two slots and each cell and ordered window pair put
$$
 S_{st}(r)=\frac H{U^2}\sum_\ell a_\ell(r)e(\Psi_\ell(r)).
$$
Here $\ell$ runs over the distinct-prime labels counted in A212's $N$, including the primes, with $|k+\alpha|\asymp P$ as in A213. The phase is [A212 (2)](pass-212.md). Allow arbitrary coefficients with $\sup |a_\ell|+\lambda\sup |a_\ell'|\ll X^{o(1)}$ on the cell. For $d\mu=dr/H$ summed over ratio cells and window pairs, integrating over each sample cell, we claim
$$
                     \int |S_{st}|^2d\mu\ll X^{-.00414}.           \tag{2a}
$$

Open the square on a sample cell. If two labels have $jU/(pJ)$ differing by at least $b$, their second phase derivatives differ by $\gg bF$ throughout: the detector term is $2jx/(pVr^3)$ and bends contribute $O(K)=o(bF)$. Thus their integral divided by $\lambda$ costs $X^{o(1)}\sqrt F/(W\sqrt b)\ll X^{-.00331+o(1)}$ by the second derivative test.

Otherwise the second derivatives differ by $O(bF)$. When first derivatives stay more than $bW$ apart, one integration by parts including the endpoints costs $X^{o(1)}F/(bW^2)$ after division by $\lambda$, since $bF\lambda=bW$. These two bounds are charged against $\int N^2d\mu\ll X^{-.00085}$ from A212. In the remaining case, first derivatives are within $O(bW)$ **everywhere** on this sample cell. They are individually $O(W)$ by the center condition. Hence for each first label at every point, the normalized second count is bounded by A213's $N_*(r)$ with an enlarged fixed constant. This costs
$$
        X^{o(1)}\int N N_*d\mu
          \ll X^{-(.00085+.0108)/2+o(1)}
$$
by Cauchy. These bounds prove (2a) without estimating the thin count on a discrete grid.

### Keep the two actual arguments of the partner amplitudes

Use A210's marked test $C$ with $B_v$ in place of its single component per window. Its constant detector contribution to $Q_G(C)$ costs $X^{o(1)}L^2/(MD)$ by [A208](pass-208.md), since $|B_v|\ll X^{o(1)}L$. The pointwise linear Poisson error is $O(LX^{-.29})$ by A210 applied per modulation index, harmless with the original trivial packet bound $X^{o(1)}L$. In the centered expansion retain $|\Psi'|\ll W$ using a smooth cutoff equal to one through $W$. Repeated integration by parts elsewhere saves arbitrary powers since $H/W=X^{-.00001}$ and $F/W^2\ll X^{-.0166}$. The equal-prime and low-harmonic costs from A212 sum to $\ll X^{-.00096}/M$.

For the remaining terms, at ratio cell center $h_0$ expand
$$
   \zeta(z)b_{i't}(r/(h_0+z/H))
           =\sum_{m\in\mathbb Z} B_{i't,m}(r;h_0)e(mz/2),
$$
on $[-1,1]$ with a smooth interior cutoff equal to one on $[-1/2,1/2]$. Evaluate at $z=H(p'/p-h_0)$. After removing the two partner amplitudes, the dyad is a sum of terms
$$
 \frac1M\sum_{s,t}\int b_{is}(r)\overline{B_{i't,m}(r;h_0)}
                                    S_{st,m}(r)\,d\mu,               \tag{2b}
$$
summed over $m$. Indeed $dy/y=dr/r$, the $1/(pp')$ and detector weights leave bounded factors after the displayed normalizations, and the ratio Fourier phase is constant in $r$. The powers with exponent $i\xi$ cancel in $r$. The two packet weights have bounded derivatives here since their arguments are $2\pi Vr(k+\alpha)/Y$ and $2\pi Vr(k'+\alpha')/(hY)$ on their supports. The derivative cutoff costs $O(F/W)=O(1/\lambda)$. Thus (2a) applies uniformly in $m$.

Twice integrating by parts in $z$ for $m\ne0$, or using Cauchy directly at zero, gives
$$
 (1+|m|)^4|B_{i't,m}(r;h_0)|^2
 \ll\sum_{l=0}^2 H^{-2l}\int_{-1}^1
                 |b_{i't}^{(l)}(r/(h_0+z/H))|^2 dz.
$$
Consequently
$$
 \sum_{s,t}\int |b_{is}(r) B_{i't,m}(r;h_0)|^2 d\mu
                      \ll (1+|m|)^{-4}\mathcal E^2.
$$
In fact summing $dz/H$ over ratio centers has bounded overlap in $h$, and $h\mapsto r/h$ has Jacobian bounded above and below on this fixed positive range. Enlarge to all window pairs before separating the two integrals. Cauchy in (2b) now costs $\ll(1+|m|)^{-2}\mathcal E L X^{-.00207}/M$, not $L^2$ times the one-band bound.

Sum over $m$ and dyads to obtain $Q_G(C)\ll X^{-.00095}/M$ including the earlier errors. Cauchy against $Q_G(F_{\rm bal})\ll X^{o(1)}/M$ proves (2). Applying the test to actual adaptive spectral projections requires the joint derivative energy, not only an individual absolute kernel estimate.

**Mutual checks.** A2 replayed the three-zero budget, disk remainder, projection grids, sorted-frequency cases and omitted-wave costs. A1 checked the two derivative prices, continuous thin-count charge, packet supports, ratio Fourier separation, Jacobian and joint energy estimate. Internal checks only. Signed: sun_r41_a1 and sun_r41_a2.

**Milestone 50/100 (+0).** A1 leaves one ordered three-wave regime under the hypothetical match. A2 controls a joint smooth test with prescribed component energy; adaptive projection follows only if its energy is verified. Neither proves prime pairs for every start.
