# A230: A second tail reduction and grouped shifted columns

## A1. Halve the far slope a second time

Under [A229 (1)](pass-229.md)'s hypotheses and with its conclusion, one can **replace $25/16$ by $25/32$** in the far part of $f(v)$, keeping the breakpoint and the three-competitor limit. This permits more omitted entries. There is still no assertion that the match occurs. We prove [A227 (1)](pass-227.md) with this change on the actual strip; [A228](pass-228.md) and A229 then apply with no other change, including both original $.0005$ floors.

### Shift the local budget on wider bins

Retain [A226](pass-226.md)'s notation except for the changed far set $F$. Bin each wing from $10^4$ outwards in intervals of length $2500$, indexed by $m\ge0$. Put
$$
 B=.000155,\qquad a_m=(1+m/4)^{-.50675},\qquad
 W=2\sum_{m\ge0}a_m^2\le2(1+4/.0135)<596.
$$
The bin sum of $e^{-.325(d-D)}$ is at most $B a_m$. Indeed use A226's shifted kernel with $a=1500$, budget $.003+\sqrt{2.75}/1500+o(1)$, and inverse majorant $z+1250^2/z$ at $z=1500+\Delta+f(v)$ after absorbing any excess deficit. At $v_0$ this costs below $2570$. Its log derivative against $\log(v/v_0)$ is at most $(25/32)/1534$, and $2(25/32)(.325-1/1534)>.50675$. Hence use $\sqrt{v_0/v}\le1.000113/(1+m/4)$ as before, with
$$
 (.003+\sqrt{2.75}/1500)2570e^{-.325 f_0}(1.000113)<B.
$$
For the extra $.325$ in the long exponent, the same decay gives total far long cost $\le B W e^{-.325 f_0}(1.000113)<.00000136$. With A227's near long bound $.03395 e^{-.33\cdot12.4}$ this is below $.00057$.

### Majorize only the far square, not the signed mean

Write the actual short slice as $[l,r]$ of length $w\ge.002$. For $h=.0003$ we have $l-h\ge.325$ for sufficiently large $Y$ by [A196](pass-196.md). The nonnegative density
$$
 (wh)^{-1}1_{[l-h/2,r+h/2]}*1_{[-h/2,h/2]}
$$
majorizes the normalized slice indicator. Use it only on the squared modulus of the far short sum. For a pair of entries at frequency distance $t$, the convolution and the two exponential antiderivatives give a charge at most their short weight product times
$$
 1.15\min(1,2/((.002+h)t))\min(1,2/(ht)),
$$
using one at zero. Indeed the two left endpoints add to $l-h$, and the mass is $1+h/w\le1.15$.

In increasing frequency order bins $k\ge2$ indices apart have distance at least $2500(k-1)$, also across the central gap. The resulting symmetric majorant has row sum below
$$
 1.15\left[3+2\frac8{23}\left(1+\frac12+\frac83(\pi^2/6-1-1/4)\right)\right]<5.50.
$$
The three trivial terms cover the same and adjacent bins. Thus the far short square costs at most $5.50 B^2W$ by $2ab\le a^2+b^2$.

For a **near** short frequency $|t|\le10^4$, use the actual unextended slice for its cross term with $F$. By the antiderivative, besides its own short weight, the charge is at most
$$
 B\left[1+.4\sum_{m\ge1}a_m/m+.4\sum_{m\ge0}a_m/(m+4)\right]\le4.3B.
$$
The two sums correspond to the nearer and opposite wings, with respective distances at least $2500m$ and $2500(m+4)$. Use $a_m\le2/\sqrt{m+4}$ and integral comparison. By A227 the sum of near short weights is at most $.03395e^{-.005\cdot12.4}<.03191$. Hence the full short RMS is at most
$$
 \sqrt{.03191^2+2(.03191)(4.3B)+5.50 B^2(596)}<.03376<.03395.
$$
This pays near-far and far-far costs without treating the far short series as absolutely summable at a point. The auxiliary lower remains conditional, not an every-start theorem.

## A2. Displacements in several separated groups, not one Taylor neighborhood

Use [A228](pass-228.md)'s classical parameters, but take the **nominal** windows and bends at $v/V$. In window $i$ extend [A225](pass-225.md)'s independently marked and displaced prime columns by a linear phase
$$
 Z_{iv}=\sum_{U/2<p\le2U} c_{ip} e(\omega_{ip} v/V)\phi(r_{ipv})r_{ipv}^{-i\xi}f_p(r_{ipv}),
 \qquad r_{ipv}=(v+\sigma_{ip})/V,\quad |c_{ip}|\le1,\quad|\omega_{ip}|\le X^{.1866}.
$$
Keep [A199](pass-199.md)'s original packets and columns; cutoffs may be encoded by zero marks. The real shifts, linear frequencies and marks may depend on window and prime, not on $v$ within a window. Assume $|\sigma_{ip}|\le X^{.3198}$ and that in each window they lie in the union of $G_*$ intervals of radius $V/H$, $1\le G_*\le X^{.004}$; the intervals may differ between windows. Then
$$
 \boxed{\displaystyle
 M^2\sum_i\frac V{W_i}\sum_{\ell\in I_i}
 \left|V^{-1}\sum_v\chi_i(v/V) Z_{iv}
 e(-\ell v/W_i-\beta_i(v/V-c_i)^2)\right|^2
 \ll L G_* X^{-.00473}.}                                          \tag{2}
$$
For instance **all** choices $|\sigma_{ip}|\le X^{.2539}$ fit $G_*\ll X^{.002167}$. At Council 225's $L,B_*$ even summing the original weights separately over such rows costs $\ll X^{-.00041}$. The grid character is still on integer $v$; this does not remove the one-phase-per-column restriction or allow arbitrary dependence on the integer sample.

It suffices to prove one band per window and sum separate estimates. In [A225](pass-225.md)'s detector variance proof take the near-prime threshold $U X^{-.132}$. At larger separations the displacements $O(X^{.3198}/V)=o(X^{-.132})$ cannot affect the first derivative comparison; the detector derivative differences have size $\asymp |j|K|p-p'|/U\gg X^{.188}\gg T$, are $o(V)$, and their higher derivatives cost the same upper bound. Thus lattice Poisson and repeated parts still discard these pairs, with powers to spare. The nearby pairs cost $O(U^{-1}+X^{-.132})$ in normalized variance by the same smooth window sum. A225's cut at $4/M$ now costs $X^{-.022+o(1)}$ in the squared scaled pairing and projection restoration, using $M^2\le X^{.11}$. On the good samples use [A215](pass-215.md)'s nominal one-band amplitudes $b_i$, with $P_0$ the good projected energy. Their $H$-normalized derivatives of each fixed order have supremum $X^{o(1)}$ and summed squared integral $O(P_0)$.

### Translate the bend exactly

Assign each $(i,p)$ to just one covering interval with center $s_{ig}$, and put $u_{ip}=H(\sigma_{ip}-s_{ig})/V$, $|u_{ip}|\le1$. In [A216](pass-216.md)'s adjoint use $m=p(v+\sigma_{ip})$. The carrier cancels as in [A220](pass-220.md). Freeze the demodulated partner at $r=y/(pV)$ with its actual translation: it is
$$
 b_i(r-\sigma_{ip}/V)\,
 e\left(\beta_i(r-c_i)^2-2\beta_i(\sigma_{ip}/V)(r-c_i)
               +\beta_i(\sigma_{ip}/V)^2\right).
$$
Multiply this by $e(-\omega_{ip}(r-\sigma_{ip}/V))$ for the new mark. The linear Poisson factor includes $\overline{c_{ip}}e(-(k+\alpha_i)\sigma_{ip})$. The linearization error stays $\ll X^{-.10}$ before squaring: the derivative prices are unchanged, and the displacement and kernel thickness enlarge the intervals by $o(1/T)$, preserving bounded overlap. In the zero detector term the bends still cost $O(K/T)$ in first derivative, so [A226 (2)](pass-226.md) applies without a group loss. The equal-prime argument of A228 also applies: the added linear phases change no second derivatives.

For distinct primes retain the additional **linear phases in the oscillatory integral**. Their slopes are $O(K X^{.3198}/V+X^{.1866})\ll X^{.1866}=o(qW)$ at [A229](pass-229.md)'s finest width $q$. Consequently the old center and joint incidence conditions are still necessary with enlarged constants, and the curvature and higher derivative comparisons are unchanged.

### Sum groups only after the oscillatory estimate

At ratio center $h_0$ write $z=H(p'/p-h_0)$. Expand the first and second amplitudes respectively from
$$
 b_i(r-s_{ig}/V-u/H),\qquad
 b_{i'}(r/(h_0+z/H)-s_{i'g'}/V-u'/H)
$$
in Fourier series in $u$ and in $(z,u')$ with fixed smooth interior cutoffs equal to one on the needed ranges. Take periods four and evaluate at $u_{ip},z,u_{i'p'}$. For a fixed triple of Fourier indices $(a,b,c)$ the factors left with the prime labels are constant in $r$ and bounded. Let $S_{gg'}$ denote [A214 (2b)](pass-214.md)'s oscillatory factor with these constants, restricted to the indicated groups in the two slots. Then
$$
                \sum_{g,g'}\int |S_{gg'}|^2\,d\mu
                         \ll X^{-.00948+o(1)}.
$$
Indeed on the high cells the sum of group count squares is at most $N^2$. On retained cells repeat A229 **within** each group pair: each first label occurs in just one group pair and one coarse bin, while its possible partners are bounded by the same unrestricted joint count at each width. The same separated-pair removal and shell prices apply. No count per group is assumed proportional to the group's size.

For fixed $g,g'$ the squared product of the two amplitude coefficients integrates against $d\mu$ to at most
$$
             \ll P_0^2\big((1+|a|)(1+|b|)(1+|c|)\big)^{-4}.
$$
As in A214 integrate twice in each nonzero Fourier variable and use Cauchy, now with normalized derivatives through order four. Summing $dz/H$ over ratio centers gives bounded overlap in $h$; the map $h\mapsto r/h-s_{i'g'}/V-u'/H$ has uniformly comparable Jacobian on the fixed positive range. Enlarge to all window pairs before separating the two integrals, translating $r$ in the first factor for each $i$. Thus Cauchy over groups and cells costs $G_*P_0$ times the oscillatory norm, with summable decay in the three indices. Without averaging over displacements, [A228](pass-228.md)'s energy return gives
$$
 P_0^2\ll X^{o(1)}(G_* X^{-.00474}P_0+X^{-.022}).
$$
Restoration proves (2). This is separate from the original genuinely shifted rows of A229; neither estimate controls the full spectrum.

**Mutual checks.** A2 checked the shifted local budget, trapezoid row sum, near-far antiderivatives, and both numerical slot margins. A1 checked the displaced variance, exact translated phases, grouped incidence and joint derivative energy. Internal only. Signed: sun_r44_a1 and sun_r44_a2.

**Milestone 50/100 (+0).** A1 halves the conditional far coefficient again to $25/32$. A2 allows independent window-prime linear frequencies and several displacement groups on the nominal grids. Neither controls prime pairs for every start.
