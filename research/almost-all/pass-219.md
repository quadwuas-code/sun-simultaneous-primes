# A219: A bounded opposed resonance and a curvature-shell estimate

## A1. An interior obstruction must contain an opposed resonance

Retain [A218](pass-218.md)'s classical conditional test with at most three competitive outer entries, actual strip and both floors. Order the four remaining entries after subtracting a best frequency, reflecting if necessary, as
$$
                 (-V,0,U,W),\qquad (r,0,s,t)
$$
with excess deficits in the second tuple. Thus $r,t>1$, $s\ge0$; by [A213](pass-213.md) and [A216](pass-216.md) we have $U,V>265$, $W>780$, $W-U>225$, $V+W>1280$, and by [A214](pass-214.md), $U+V>800$. The [A215 (1)](pass-215.md) lower holds **unless**
$$
 \boxed{\begin{gathered}
 U,V<9000,\qquad W<10^9,\\
 \min_{P\in\{U,W\},\ |A-497/1500|\le.002}
        \min(|AP-(1-A)V|,\ |(1-A)P-AV|)<180 .
 \end{gathered}}                                                     \tag{1}
$$
This is a bounded region, not an exhaustion of the resonance.

### A smaller omitted budget

Apply [A213](pass-213.md)'s disk argument without smoothing as in [A214](pass-214.md), centered at the match with $a=230,c_0=\sqrt{.845}$. For $K=(230+d)/((230+d)^2+\tau^2)$ subtract the match to get budget
$$
              B=.003+c_0/230-1/278+o(1)<.00339957 .
$$
Here $\tau$ is still relative to the **match**, not necessarily the best wave. For omitted entries with $|\tau|\ge265$, write $v=1+(\tau/150)^2$, $v_0=1+(265/150)^2$, $d=\Delta+8+3.125\log v+h$, $h\ge0$, and $z=230+d-h$. Then
$$
 K^{-1}\le z+22500(v-1)/z+h\le129.15v+h.
$$
Indeed the first two terms divided by $v$ decrease since $3.125-z+22500/z<0$, and at $v_0$ the convex expression in $\Delta$ is below $129.15$ at $0,48$. Thus $K^{-1}e^{-.32(d-\Delta)}\le129.15e^{-2.56}$. For $|\tau|<265$ we have $d\ge75$ and the analogous cost is at most $(305+265^2/305)e^{-8.64}<.10$. As $d-\Delta>12.4$ throughout, the omitted short and long factors cost at most $p=.03395,\ q=.00057$. The product perturbation is at most
$$
          p(2+2e^{-.65})+q(2+2e^{-.32})+pq<.106.                  \tag{1a}
$$

### The four mixed slopes cannot all stay away

Suppose the minimum in (1) is at least $180$. Use [A217](pass-217.md)'s symmetric uniforms of radii $a,b=.025-a$ at $1.025$, **adding** $\theta$ to the phase slopes after subtracting the best frequency. Use its $W(m,\infty)$ envelope, written $H(m)$ here. Index from zero. For lower bounds $d=(V_-,0,U_-,W_-)$ on absolute frequencies and $l=(1,0,s_-,1)$ on excesses, sum over the fifteen nonself orders
$$
       C=\sum_{(i,j)\ne(1,1)}
           e^{-.9(.329l_i+2l_j/3)}H(m_{ij}).
$$
For the eleven orders other than $02,20,03,30$, take $m_{ij}=.329d_i+2d_j/3$ plus $\theta$ if neither index is zero, minus $\theta$ otherwise. For the four exceptions use $180-|\theta|$, adding $.332(V_-+U_-)$ for the single index pair indicated in the table.

Write $B'=1-A$. The unshifted slopes $B'U-AV$ and $AU-B'V$ differ by $(B'-A)(U+V)$. They cannot change sign across the strip. If both are negative, $V\ge1.99U+2.99\cdot180$; use the first row when $U\le288$ (so $s>6$ by A213), the second otherwise. If they straddle zero, solving $B'U-AV,B'V-AU\ge180$ gives $U,V\ge180/(B'-A)>525$. If both are positive then $U\ge1.99V+2.99\cdot180$. This proves the table's distance and stronger-slope choices.

| $V_-,U_-,W_-$ | $s_-$ | $a,\theta$ | Stronger | Self above | $C$ below |
|---|---:|---|---|---:|---:|
| $1065,265,780$ | 6 | $.010,0$ | 20 | .999 | .256 |
| $1111,288,780$ | 0 | $.006,40$ | 20 | .897 | .747 |
| $525,525,780$ | 0 | $.009,0$ | none | .999 | .439 |
| $265,1065,780$ | 0 | $.009,0$ | 02 | .999 | .746 |

Use A217's grid and $.000064$ allowance, extending through $3000$ before its elementary tail. All lower slopes exceed $74$, so $10/74^2<.006/2$. For the real sinc factors the A205 sine routine has arguments below $60$. The self is $\operatorname{sinc}(a\theta)\operatorname{sinc}(b\theta)$. Subtract (1a) to conclude as in A216.

### Truncate the two nearer frequencies, then the last one

If $V\ge9000$ or $U\ge9000$, use $a=.0145$ and respectively $(V_-,U_-,W_-,\theta)=(9000,265,780,82)$ or $(265,9000,9000,-82)$ with $s_-=0$. For the eleven ordinary orders the same grid gives $<.246$ or $<.137$ against a self $>.6875$. For the four others integrate in the actual short slot **first**. Each has frequency difference above $9000$ and half-width at least $.001+o(1)$, so the exact exponential antiderivative gives cost in total at most
$$
          (e^{-.32}+e^{-.65}+2e^{-.97})/9+o(1)<.224 .
$$
There is no assumption of slope separation here.

Finally take $U,V<9000$ and $W\ge10^9$. Each of the six mixed orders involving $W$ costs $<.000002$ by the same antiderivative. For the remaining triple:

* If $s\le1$, project at $U$ with [A214](pass-214.md)'s tilt $82$. Its gap to the middle exceeds $288$. The eight other orders cost $<.1409$ against a self $>.2466$ at $s=1$. The omitted allowance including interactions with $W$ is at most $p(1+3e^{-.65s})+q(1+3e^{-.32s})+pq$, below $.089$ at $s=1$. Relative costs are nondecreasing as before. The $W$ self costs $<.000001$ by the two uniforms.
* If $s>1$, use A215's centered test on this triple, including either ordering of $U,V$. Its continuous cases cost $<.682$ against one, with the $W$ self $<.000001$. For the nine-mask compact case only, spread each selected scale uniformly on a length $10^{-6}$ interval inside $[1,1.05]$ touching that scale. The nine retained orders change by at most $9(2000+75)10^{-6}$ by their normalized derivatives. The $W$ self now costs $\le 2\cdot10^6/W$ by integration. These errors fit beside the original $.851$ and (1a).

In all cases keep [A216](pass-216.md)'s final rotation and distant-pair cutoff order; the margins allow $.005 e^{-50.4}$. This proves only the necessary condition (1), not existence of the match or an every-start theorem.

## A2. Sum curvature shells at their own derivative width

Use [A218 (2b)](pass-218.md)'s assumptions, external #384, no LPZ or local replay. The weighted price of [A217 (2)](pass-217.md) further improves to
$$
               \boxed{B_* L X^{-.00457}}.                              \tag{2}
$$
Thus at $L=\lfloor X^{.001}\rfloor$ even $B_*=X^{.0032}$ fits the assigned power saving. The claim is for these adaptive projections only.

Put $u=X^{-.00831}$ so $\sqrt F/W\le u$ for every dyad. In [A214 (2a)](pass-214.md)'s square classify two labels by the difference
$$
             \Delta=|j_1U/(p_1 J)-j_2 U/(p_2 J)|.
$$
Within each cell and window pair their second derivative difference is $O(F(\Delta+1/H))$ by [A215](pass-215.md), and has size comparable to $F\Delta$ for $\Delta\ge u$. Take the core $\Delta<u$ at price parameter $q=u$ and dyadic shells $\Delta\asymp q$ outside, $u\le q\le1$, enlarging the top shell by a fixed constant.

If the first derivatives are never within $qW$ on the sample cell, integration by parts once costs $X^{o(1)}F/(qW^2)\le X^{o(1)}u^2/q$ relative to its length. Here the difference of the second derivatives is $O(qF)$ throughout, and the scaled amplitude variation is subpower. Against the full second moment of $N$ this costs $\ll X^{o(1)}u X^{-.00085}$ even after summing shells.

Otherwise the first derivatives are within $O(qW)$ **throughout** the cell. For each first label the second count at every point is therefore bounded by $N_q$ of A218 with enlarged constants, so these pairs have normalized cell mass in aggregate $\ll q X^{-.00085}$ by (2b) there. The core already meets the desired bound. On each other shell the second derivative test costs $X^{o(1)}\sqrt F/(W\sqrt q)\le X^{o(1)}u/\sqrt q$. It multiplies the restricted pair mass, since the closeness criterion selected whole cells, not a cutoff depending on the integration variable. Summation in $q$ gives
$$
           \int |S_{st}|^2\,d\mu\ll X^{-.00916+o(1)}.
$$
Use [A216 (2a)](pass-216.md)'s ratio separation and projection return with $-.00458+o(1)$ in place of $-.00207+o(1)$. The $X^{-.011}$ remainder still fits after taking the square root. Sum the rational and oversampling weights as before. No phase cancellation between different shifts has been counted.

**Mutual checks.** A2 checked the updated local budget, projected slopes, envelope grids and tail reductions. A1 checked the curvature shell selection, absolute derivative costs, restricted cell mass and energy return. Internal checks only. Signed: sun_r42_a1 and sun_r42_a2.

**Milestone 50/100 (+0).** A1 bounds the remaining opposed-frequency obstruction conditionally. A2 strengthens the selected shifted bands, not the full spectrum. Neither proves prime pairs for every start.
