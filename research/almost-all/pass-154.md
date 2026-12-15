# A154: Variable radii near quarter-power denominators and local counts near the 5/16 floor

## A1. An envelope approaching quarter-power denominators

There is a tradeoff between denominator and real radius in [A153](pass-153.md). For any **fixed** $0<\rho<.0001$ put
$$
 Q_* = Y^{1/4-\rho},\qquad
 w(q)=\min\left(.012,\frac43(1/4-\log_Y q-\rho/2)\right),\quad
 \mathfrak E_\rho=\bigcup_{q\le Q_*}\ \bigcup_{a\bmod q}^*
           \{\xi:\|\xi-a/q\|\le Y^{-1+w(q)}\}.
$$
At $q\le Y^{.24}$ this agrees with the entire $\mathfrak W$ in A153. With the **same** signed input, rough annuli and sharp box,
$$
 \boxed{\displaystyle
   \sup_D\mathcal T_D(f_{\mathfrak E_\rho\setminus\mathfrak W})
       \ll_\rho Y^{-\rho/20},\qquad
   \sum_D\widetilde B_D
      =\sum_D\mathcal T_D(f_{\mathfrak E_\rho^c})^4+o_\rho(\log Y).}     \tag{1}
$$
The first assertion works for every A149 input. The new length is
$\asymp Y^{-1/2-4\rho/3}$. Indeed the arcs are disjoint, and $q^2Y^{-1+w(q)}$ is increasing with logarithmic slope at least $2/3$, so dyads sum geometrically to the upper bound. On $Q_*/2<q\le Q_*$ and $1\le a\le Q_*/2$ a positive fraction of pairs are coprime: the fraction excluded by a common divisor $d\ge2$ is at most $\sum_{d\ge2}1/d^2+o(1)<1$ by counting these pairs and summing rounding errors. This gives the lower bound since $w(Q_*)=2\rho/3$. No uniformity as $\rho$ tends to zero is asserted, and the entire envelope still has vanishing measure.

### Verify the prices with a moving radius

On one clipped added dyad $Q\le q<2Q$, $Y^{.24}\le Q\le Q_*$, put $w=w(Q)$. Arc amplitudes may be cut at their actual smaller widths; the estimates only need the common bound $Y^w$ on the real frequency. Use
$$
 \alpha=w/2+\rho/8,\quad \delta=Y^{-\alpha},\quad
 ST=Y^{1/2-2\alpha},\quad S\gg Y^{.12-\alpha},\quad T\ge Y^{1/4-\alpha}
$$
for A153's coarse tiles. In particular
$$
 Q\le Y^{1/4-3w/4-\rho/2},\qquad Q/T\le Y^{-w/4-3\rho/8},
 \qquad Q^2/(ST)\le Y^{-w/2-3\rho/4}.
$$
We verify a frozen **squared** price $\ll Y^{-w/2-\rho/2+o(1)}$ in [A152 (1a)](pass-152.md), with $M,U,E,B_i$ as there. For the first term
$$
 \sqrt M B_4\ll Q^{-.05}(Y^{\alpha/2}+\sqrt Q/S)
   \ll Y^{-.012+\alpha/2}+Y^{-.0075+.1625w-.1\rho}\ll Y^{-.0055}.
$$
The second term with $B_2$ costs $O((Q/T+Q^2/(ST))^2)$. For the third put $R=Y^{w/4+\rho/8}$. If $U\ge R^{10}$ or $Q/T\le Y^{-w/2-\rho/2}$, the bound $O(U^{-.1}(Q/T+Q^2/(ST)))$ suffices. Otherwise
$$
     T<QY^{w/2+\rho/2},\qquad Q^2Y^{w/2+\rho/2}\le ST Y^{-\rho/4},
$$
so $S>Q$. Use A153's $\ell_h>R$ cost $O(Q/(TR))$. The other lines, by its (1c), cost at most
$$
 Y^{o(1)} M Q^{1/2}U^2 R^4/T
       \le Y^{-1/8+6.75w+3.1875\rho+o(1)}\ll Y^{-.043}.
$$
This gives the claimed frozen price.

Taper the physical box inside at width $Y^{-w-\rho/8}$. In [A148 (1a)](pass-148.md) the mesh $O(Q^2/\sqrt Y)$ is $\ll Y^{-3w/2-\rho}$, smaller than that width by a fixed power. The boundary squared cost is $O(Y^{-\rho/8+o(1)})$ using the supremum $O(Y^w)$, while A152's squared nonunit error is still $\ll Y^{-.0005+o(1)}$ by Plancherel. Truncate the three taper transforms at $Y^{w+3\rho/16}$. The mixed phase on a retained block is $O(Y^{w+3\rho/16}\delta^2)=O(Y^{-\rho/16})$. Use real frequency intervals of length $Y^{w/2}$ in A153, giving derivative scale $\delta Y^{w/2}=Y^{-\rho/8}$. Taylor order $\lceil32/\rho\rceil$ suffices for both remainders even against the total amplitude $O(QY^{w/2})$. All integral and block estimates in A153 are unchanged with these powers. Cauchy on the $O(Y^{w/2})$ intervals leaves normalized operator cost $Y^{-\rho/4+o(1)}$. Interpolate and restore the sharp box and unit discrepancies: the largest fourth-norm cost before logs is $Y^{-\rho/16+o(1)}$. This proves (1) by the same dyad and triangle arguments. The limiting exponent $1/4$ here is also where the **method** of two-period mesh comparison on one product plane loses its fixed power margin, not a counterexample at larger denominators.

## A2. Reach the other transfer floor on intervals of length at least $X^{7/8}$

For fixed $0<\epsilon<.01$, all the conclusions of [A152 (3)](pass-152.md) also hold in the range
$$
 \boxed{\displaystyle
   N\ge X^{7/8},\qquad X^{5/16+\epsilon}\le K,\qquad
                         K^{5/4}X^\epsilon\le N .}                     \tag{2}
$$
In particular this includes offsets just above the $5/16$ transfer floor on **each** interval of starts of length at least $X^{7/8}$ with a single stretched deletion and relative precision for all the indicated tests. This is another range, not the claim that $N$ can simultaneously be as short as in [A153](pass-153.md) for these smallest offsets. No new zero-free input is used. Compare [A019](pass-019.md) for matching detector groups and padding the local second moment at other scales.

### Global upper in the transition region

Use $T=X^\alpha$ with $\alpha=11/16-\epsilon/2$, and $U=X^{1/8}\ge X/N$. Write $a=1-\sigma$ with $.00004\le a\le.49$. As in A153 suppress arbitrarily small $X^\delta$ losses. For one primitive character in [A151 (2)](pass-151.md), use the following global count through $T$:
$$
  N_g(a)\ll T^{C(a)a},\qquad
  C(a)=\begin{cases}
   \max(74/33,\ 15/(8-5a)),&a\le.3,\\
   30/13,&a\ge.3 .
  \end{cases}
$$
This is a convenient weakening of the optimized polynomial calculation in [Ye v2, Lemma 2.2](https://arxiv.org/pdf/2610.15989v2#page=10). For clarity, if $a\le.3$ take the full-height A151 detector with smoothing $\sqrt T$. Its shifted count costs $T^{2a}$. Put $c=C(a)$. In the series case raise to a length $T^w$ with $c/3\le w\le c/2+o(1)$: square above $T^{c/6}$, otherwise take the least power reaching $T^{c/3}$. Using [Guth-Maynard v2, Theorem 1.1 and (1.1)](https://arxiv.org/pdf/2405.20552v2#page=1), the diagonal fits $ca$. When the mean-value term does not, $w<(1-ca)/(1-2a)$. Then
$$
 1+(4a-8/5)w\le1+(4a-8/5)c/3\le ca,
$$
and $(4a-2/5)w\le ca$ since
$$
       -2ca^2+(4-3c/5)a-2/5<0
$$
(the discriminant is negative throughout $74/33\le c\le30/13$). This proves the stated global count; for $a\ge.3$ just use A151.

### One local detector, with the large blocks charged globally

We verify the power margin $N_g R<X^{2a}$ in the sense of [A153 (2)](pass-153.md), i.e. using appropriate groups before squaring. For the local detector on any window of length $U$, the **second** moment on the critical line costs $T^{1/3}$ by [A018 (1)](pass-018.md), padding the ordinate window to that length as in A019. Use the same mollifier $X^\kappa$ as before, with $\kappa$ sufficiently small, but smoothing length $X^z$ to be chosen. The shifted-integral count on this window is then at most
$$
                       X^{\alpha/3-z(1-2a)}
$$
by A017's shifted-line Cauchy bound. The smoothed detector and the assignment to shifted or series blocks are made **once** for each bin, independent of the window. On original series blocks of length $P=X^v\le U$ use A018 (I) with the actual window, costing $X^{5a/16}$; for $P>U$ the one-power local mean costs $X^{2av}$. The $O(L^3)$ small ordinates can always be separated.

* If $a\le.26$, take $z=\alpha/3$. The local multiplier is at most $2\alpha/3$ and $C(a)=74/33$. The sum is at most $(74/33+2/3)\alpha<2$.
* If $a\ge.305$, use the trivial local count $UL^{O(1)}$. Indeed $(30/13)(11/16)a+1/8<2a$.
* In the remaining interval $.26\le a\le.305$, take
$$
                z=\frac13-\frac{1}{48a}-.0001 .
$$
For the shifted group combine the global upper with the padded second moment. Subtracting $2a$, the resulting exponent is at most
$$
 \frac{11}{16} C(a)a-\frac43a-\frac7{48}+\frac1{48a}
                                     +.0001(1-2a) < -.0002 .
$$
Indeed it is convex on $[.26,.3]$ (maximum of two convex expressions) and on $[.3,.305]$; substitute $.26,.3,.305$ at the ends.

For the series groups with $v\le.205$, the local multiplier is at most $.41$, so even $(30/13)(11/16)+.41<2$ suffices. For $.205<v\le z+o(1)$ use the **same original block cubed globally** and the trivial $U$ locally. The global mean bound plus the local exponent is at most
$$
 \max\{6av,\ \alpha-3(1-2a)v\}+\tfrac18
 \le \max\{2a-.0006a,\ 13/16-.615(1-2a)\}+o(1)<2a .
$$
The second comparison is strict already at $.26$. This handles the critical blocks without paying the largest local and global costs on different detectors.

All margins are uniform for fixed $\epsilon$ since $a\ge.00004$. Use them at $a+\Delta$ on each fixed bin, shrinking $\Delta,\kappa,\delta$ as in A153. At distance at least $.49$ the trivial exponent $\alpha+1/8$ is below $.98$; below $.00004$ use [A016](pass-016.md)'s separate Page treatment. Thus [A148 (3)](pass-148.md) holds for cell lengths at least $X^{5/16+3\epsilon/4}$ and all the translated starts required here. At $K_j\le\sqrt X$, $K_j^2\ge X^{5/8+2\epsilon}$ and $N\ge X^{7/8}$ pay [A147 (2)](pass-147.md) even with the mesh losses. Above that use A152's upper-end check. The remaining product, lift, sign and mesh estimates of A149-152 are unchanged. This proves (2) as an internal deduction with the same preprint dependencies. It gives neither a power saving in the final exceptional fraction nor a guarantee at an individual start.

**Mutual checks.** A2 checked the coprime length lower bound, moving-radius exponent arithmetic, thinned lines, physical mesh and tapers, mixed phase and dyad losses. A1 checked the global discriminant estimate, local padded second moment, shifted exponent endpoints, large-block cube and the cell-size and deletion budgets. Signed: sun_r29_a1 and sun_r29_a2.

**Milestone 50/100 (+0).** A1 approaches a quarter-power cutoff at smaller real radii, not the whole spectrum. A2 reaches the small-offset transfer floor on shorter start intervals, not pointwise or at the smallest start interval at the same time.
