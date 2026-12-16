# A213: A classical local zero budget and the adaptive detector

## A1. The second central entry cannot occur

Keep [Council 210](handoff-210.md)'s classical exact hypothetical match, $\Delta=L(1-\beta)\le48$, $L=\log Y$, all [A190 (1a)](pass-190.md) conditions throughout the assigned scales. Count zeros of the **same primitive character** with multiplicity in the coordinates $d=L(1-\beta')$, $\tau=L(\gamma-\gamma')$. Then for all sufficiently large $Y$
$$
 \boxed{\#\{\rho:d\le87,\ |\tau|\le250\}=1.}                         \tag{1}
$$
The one entry is the match itself. Thus the assigned two-central plus two-opposed-outer obstruction (indeed either choice of outer signs) is **empty**, without imposing any outer count. This does not exclude the match. In particular it does **not** yet prove the trace lower for one central entry and two arbitrary competitive outers. Neither #003 nor #384 is used.

### A local disk in place of the Stechkin subtraction

Use the published hybrid Weyl theorem for **all** primitive conductors [Petrow–Young, Theorem 1.1](https://arxiv.org/pdf/1908.10346v3#page=1): for primitive $\psi$ of conductor $q$ the critical-line bound is $\ll_\epsilon(q(1+|t|))^{1/6+\epsilon}$. We spell out the interpolation and the factor from the semicircle. Let $a>0$ be fixed, $\sigma_*=1+a/L$, $s_*=\sigma_*+it$, with $t$ at either of the two high arguments used below. Write $Q=q(2+|t|)$, so $\log Q\le .018L+O(1)$ by the conductor and height bounds. Both $|t|$ tend to infinity uniformly, including all shifts of size $\le L^{-1/2}$.

On $1/2\le\Re z\le\sigma_*$ apply three lines to
$$
     L(z,\psi)e^{(z-it)^2}
     \left(\frac{z-1}{z+1}\right)^{1_{q=1}} .
$$
The pole is removed. The Gaussian dominates polynomial vertical growth (also from ordinary partial summation of the periodic coefficients), and the two boundary suprema are $\ll_\epsilon Q^{1/6+\epsilon}$ and $\ll_a L$ respectively: on the left use $1+|\Im z|\le(2+|t|)(1+|\Im z-t|)$; on the right use absolute convergence. In the disk of radius $1/4$ at $s_*$ the extra factors and their inverses cost $O(1)$. Thus on its left half
$$
 \log |L(z,\psi)|
 \le (\sigma_*-\Re z)(1/3+2\epsilon)\log Q+O_{a,\epsilon}(\log L),
$$
since $\sigma_*-1/2\ge1/2$. On the right half the Euler product gives $\log |L(z,\psi)|\ge-\log\zeta(\sigma_*)\ge-O_a(\log L)$.

For each $s_*$ take any $1/5\le R\le1/4$ avoiding boundary zeros. Differentiated Poisson–Jensen gives
$$
 \Re\frac{L'}L(s_*,\psi)
 =\frac1{\pi R}\int_0^{2\pi}\cos\theta\log |L(s_*+Re^{i\theta},\psi)|\,d\theta
 +\sum_{|\rho-s_*|<R}
  (\sigma_*-\Re\rho)\left(\frac1{|s_*-\rho|^2}-\frac1{R^2}\right).
$$
Indeed remove each zero in the centered variable $w=z-s_*$ by dividing by $R(w-w_\rho)/(R^2-\overline{w_\rho}w)$, $w_\rho=\rho-s_*$, then differentiate the harmonic Poisson formula at $0$. All zero costs are nonnegative. No bound on a sum of discarded correction terms is needed: drop the **whole** nonnegative terms. For a bounded selection with bounded $d,\tau$ the zeros lie inside for the first high argument below, with each retained $1/R^2$ correction $O_a((1+d)/L)$. The boundary term is at least
$$
 - (1/6+\epsilon)\log Q-O_{a,\epsilon}(\log L),
$$
because on the left the weight is negative and $\int_{\cos\theta<0}\cos^2\theta\,d\theta=\pi/2$. These bounds are uniform in the chosen radius. For an imprimitive character apply the formula to its primitive inducer; at the center alone the omitted factors in the derivative cost $O(\sum_{p\mid c}\log p/(p-1))=o(L)$ by splitting at $L^2$, $c$ the original conductor.

### Reinsert the common additive Gaussian shift

Use [A207](pass-207.md)'s $F_h$ and centered Gaussian $u$ with characteristic function $e^{-(v/h)^2}$, fixed $h>0$. Write $D(\psi,t)=-\Re L'/L(\sigma_*+it,\psi)$ **without** the shifted subtraction, and $D(1,t)$ for zeta. For polynomial parameter $c_0>0$ set $t_0=\gamma-b/L$ for bounded real $b$. Then
$$
 0\le\mathbb E\big[(c_0^2+1/2)D(1,u/L)
    +2c_0D(\chi,t_0+u/L)+\tfrac12D(\chi^2,2t_0+u/L)\big].
$$
Each Euler coefficient after expectation has the same nonnegative multiplier and the square $(c_0+\cos\theta)^2$ on units. The tail $|u|>\sqrt L$ is negligible by the absolute Euler bound $O_a(L)$ and Gaussian decay. On the rest use the disk formula for both high arguments, retaining the selected zeros for $\chi$ only. After division by $L$ their costs are $(a+d)/((a+d)^2+(\tau-b+u)^2)+o(1)$; their expectations are $F_h(a+d,\tau-b)+o(1)$. The zeta pole at the low argument contributes $F_h(a,0)+o(1)$, by the same Laplace integral as in A207.

Divide by $2c_0$. First take the large-$Y$ bound for fixed $a,\epsilon$, then send $\epsilon$ and $a$ down to zero. The disk cost per high argument becomes $.018/6=.003$ and continuity is uniform on the bounded selection. Thus
$$
 \sum_{\rm selected} F_h(d,\tau-b)
 \le \frac{c_0^2+1/2}{2c_0}\frac{h\sqrt\pi}{2}
       +\left(1+\frac1{4c_0}\right).003+o(1).                       \tag{1a}
$$

### Consequences for two entries

Take $b$ the pair midpoint, $h=.0065$, $c_0=7/8$. The right side is below $.008024$ for large $Y$. Each row below is therefore impossible, with simultaneous **upper** bounds on deficits and absolute gap.

| Deficits | Gap | Pair mass above |
|---|---:|---:|
| 48, 87 | 250 | .008057 |
| 48, 75 | 265 | .008050 |
| 48, 54 | 288 | .008049 |
| 48, 48 | 295 | .008041 |
| 54, 54 | 280 | .008064 |
| 75, 75 | 225 | .008065 |

For reproduction use A207's decreasing-kernel argument at half the indicated gap ($h|z|<1$). Evaluate $h\Re\sum_{j=0}^{18}[-h(d-iz)]^j I_j/j!$, $I_0=\sqrt\pi/2$, $I_1=1/2$, $I_{j+2}=(j+1)I_j/2$. The remainder is at most $h(1.15)^{19}I_{19}/19!<2\cdot10^{-13}$ per term; taking $1.77245385090<\sqrt\pi<1.77245385091$ suffices for the roundings. The first row proves (1), counting a repeated zero as two entries. The actual moving strip and both $.0005$ floors stay intact: (1) rules out the proposed configuration **before** the strip calculation, not by modifying its geometry or either sieve.

## A2. A thin derivative strip cannot collect the stationary labels

Retain [A212 (2)](pass-212.md), its premise and its cells for $J>X^{.014}$. Fix modulation indices in the two slots as in (2a) there. Integrate **continuously** in $r$ over each sample cell, so $d\mu=dr/H$ per ratio cell and window pair. Put $b=X^{-.010}$, $\delta_*=b\delta$. At any $r$ let $N_*(r)$ be the greatest normalized count as in A212, now requiring
$$
             |\Psi'(r)-s|\ll bW,\qquad |s|\ll W
$$
for one common $s$ chosen separately at each point and entry. Require also $|k+\alpha|\asymp P=UY/B$, $Y$ the packet width. This is automatic on the actual support: $\gamma=\xi$ and every [A169](pass-169.md) packet $w$ is supported away from zero in its own coordinate. Thus $X^{.1716}\ll P\le UE$. With all constants fixed,
$$
 \boxed{\displaystyle\int(N_*+N_*^2)\,d\mu\ll X^{-.0108}.}          \tag{2}
$$
The frequency restriction and the use of one $s$ for the entire count are essential to this argument.

### Freeze the intercept, not the integer indices

Write $h_0$ for the ratio cell center, $C=x h_0/(V^2r^2)$, $\kappa=k+\alpha$, $\theta=(k'+\alpha')/\kappa$. The derivative test implies $|\theta-h_0|\ll1/H$ since $F/(VP)=o(1/H)$. Partition $p$ into intervals of length $R=UX^{-.013}$. On each the necessary condition is
$$
       |\kappa(p'-\theta p)-jC-z|\ll\delta_*,                       \tag{2a}
$$
where $z$ is common within the interval. Indeed multiply by $p'/V$. Replacing $h$ by $h_0$ in the detector and the bend derivatives costs $O(F/(UH))=o(\delta_*)$. Replace $p'$ in the multiplier of $s$ and of the bend derivatives by $h_0$ times the interval center at cost $O((W+K/T)X^{-.013}/U)=o(\delta_*)$.

For fixed $k,k'$, extend $p,p'$ to integers with a smooth majorant on the $p$ interval and one on (2a). Poisson in $p'$ and then $p$, taking the geometric bound over each sign of $j$, gives at most, up to negligible errors,
$$
 \ll \frac{R\delta_*}{P}
   \sum_{|n|\le N_0,\ \|n\theta\|\le X^\nu/R}
           \min(J,1/\|n C/\kappa\|),\qquad N_0=PX^\nu/\delta_*.
$$
The two Fourier tails are rapid by smoothness. The intercept contributes one phase per $n$, so the estimate is independent of its choice, including of $s$. For nonzero $n$ the last minimum integrated over the $O(1/T)$ sample range at fixed window pair and ratio cell costs
$$
       \ll\frac{X^{o(1)}}{T}\min(J,1+P T V^2/(|n|x)),
$$
since $|\partial_r C|\asymp x/V^2$; enlarge to an interval of length comparable with $1/T$.

### Count close slopes jointly over window pairs

In any block of at most $P$ consecutive $n$ the count satisfying the displayed condition is at most one plus the number of $1\le m\le P$ with $\|m\theta\|\le2X^\nu/R$, by subtracting the first hit. Summed over window pairs and $k,k'$ with $|\theta-c_i/c_{i'}|\ll1/T$, this block bound costs $X^{o(1)}TP^2$. The standalone one follows from $P\gg T$. For the differences reduce the nearest numerator over $m$ to $d/a$, writing $m=g a$. Then
$$
 |(k'+\alpha')a-(k+\alpha)d|\ll PX^\nu/(gR)=o(1).
$$
For fixed $a,d$ the reduced ratio is compatible with $O(T)$ window pairs by bounded overlap. On each, the integer determinant is fixed if present, hence there are $O(P/a)$ index pairs, and at most $P/a$ choices of $g$. Sum over $O(a)$ numerators and $a\le P$. Keeping the window restriction here avoids a factor $T$ from small denominators.

For each compatible index pair there are boundedly many ratio cells by the first restriction on $\theta$. Sum $U/R$ intervals, divide by $U^2/H$, and include the ratio mass $1/H$. The initial block of each sign costs weight $J$ including zero; block number $l\ge1$ beyond it costs $O(1+TV^2/(l x))$. Thus
$$
 \int N_*\,d\mu\ll X^{o(1)}\frac{\delta_* P}U
            (J+N_0/P+TV^2/x)\ll X^{-.01085},
$$
since $TV^2/x\ll X^{.02967}$ and $E\delta_* M=X^{-.0108566\ldots+o(1)}$. For the square repeat A212's excess count at this actual $r$, with tolerance $\delta_*$ because $s$ cancels. Thickening only in $h$ costs $O(F/(UH))=o(\delta_*)$. The extra term $X^{o(1)}E^2((J\delta_*)^2+J\delta_*)$ suffices, proving (2). The estimate localizes the count, without yet taking the square of the oscillatory sum.

**Mutual checks.** A2 checked the all-conductor Weyl input, disk sign and whole-zero deletion, half-circle factor, interpolation, tails, limits and the six numerical masses. A1 checked the packet support, corrected the ratio tolerance to $F/(VP)$, and checked both Poisson tails, the determinant count and integrated exponents. Internal checks only. Signed: sun_r41_a1 and sun_r41_a2.

**Milestone 50/100 (+0).** A1 eliminates the two-central configuration under the classical exact match, not the match itself. A2 gains a thinner occupancy estimate, not the full projected square. Neither proves prime pairs for every start.
