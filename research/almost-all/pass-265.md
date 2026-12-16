# A265: Actual Page sectors and a matching-zero obstruction to the native screen

**R50 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A264](pass-264.md). A1 extends the necessary undamped sign to specified active-real-wave sectors. A2 shows that passing the native screen already forces a real zero for the start's own quadratic character. The latter inputs are **not** in A264's kernel strip. This midpoint is a paired check, not a council.

## A1. Price the actual paired active term before drawing a sign conclusion

Take [A263 (263.1)](pass-263.md) on a primitive-short-good row with the [A264](pass-264.md) kernel strip, and now allow its active primitive real $\psi$ of conductor $w\le R$, zero $\beta$, $\eta=1-X^{\beta-1}$. Write $w_o$ for the odd part and $h=w_o/(w_o,n)$. With $E$ the joint legal mean modulo $w$, write
$$
 A=E\psi(P),\qquad B=E\psi(Q),\qquad C=E\psi(PQ).
$$
Thus $G_w=1-uA-vB+uvC$ with $u=(n+t)^{\beta-1}$ and $v=(n+t^2)^{\beta-1}$, both in $(0,1)$. We use the following uniform bounds:
$$
 |A|+|C|\ll w^{-1/2+o(1)},\qquad |B|\ll h^{-1+o(1)},\qquad
             B=1\quad\text{or}\quad B\le1/2.
$$
Indeed $w_o$ is squarefree and the 2-part at most 8. At an odd $p\mid w_o$ removing up to two roots from the linear unit average costs $O(1/p)$ for $A$. At $p\mid n$, $Q\equiv P^2$, so the $B$ component equals one and the two others vanish. At $p\nmid n$ the full quadratic character sum of $k^2+n$ is $-1$ by counting differences of squares. Deleting the linear nonunit leaves a sum of magnitude $\le2$. For $C$ use the [C067](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4524ec239ff1c8d74f5083b4b7b3b2d07b4b62a0/research/factor-geometry/pass-067.md) multiplicative Weil bound for the cubic $P Q$, not a square even with a shared root; it vanishes on forbidden offsets, with $p-O(1)$ legal. This gives the two absolute estimates by CRT. For $B$, any nonconstant odd local sign has absolute mean at most $1/2$, using the sum bound for at least four offsets and direct sign counts otherwise. The even component has two or four legal offsets if present, with the same alternative. An active conductor tends to infinity since any finite list has real zeros bounded away from one.

* **Inside $w\le\sqrt R$.** Both the actual $F_R$ and $D_w F_{R/w}^{(w)}$ are $\mathfrak S(n)+O(e^{-c\sqrt T})$ by A264, losing at most a log factor from $D_w$. Hence the projection is $\mathfrak S(n)\int W G_w+O_J(H_sL^{-J})$ for every fixed $J$. If $B\ne1$, $G_w\ge1/2-o(1)$, regardless of $\eta$. If $B=1$, combine the terms exactly: $G_w=(1-v)(1-uA)\ge(1-o(1))\eta$. In this last case require $\eta\ge L^{-J_0}$ for a fixed $J_0$ before using the absolute error, choosing $J>J_0+2$.
* **Near the boundary $\sqrt R<w\le R$ with $h>L^6$.** Now use only $|D_w F_{R/w}^{(w)}|\ll L^2$ by the local bounds of A263 and Mertens. The signed correction divided by $I$ is $O(L^2(h^{-1+o(1)}+w^{-1/2+o(1)}))=o(1/T)$. Thus the projection is $(1+o(1))I\mathfrak S(n)$ even without harmonic headroom in that correction. The cases $h\le L^6$ can only be among $O(XL^{12}/w+L^6)$ rows: for each such divisor $h$ one needs $w_o/h\mid n$. This is a scope count, not payment of any one omitted row.

Consequently on an actual A011 deficiency in those cases the same true undamped exterior is at most $-.3 I\mathfrak S(n)$, with the additional factor $\eta$ in the $B=1$ inner case. We have not used the A258 weighted reserve to control an unweighted Page correction. Relative errors for severe, completely suppressed interior rows and the remaining boundary sector are not yet settled.

**Intersection check with A2 below.** A zero with $(1-\beta)L<.00053$ of the kernel character itself lies strictly inside the A264 forbidden region. For $q_m\le R$ this would be the A263 active wave with $B=1$: indeed $Q=k^2+mr^2$ is a norm, so every inert prime in this integer has even valuation (at odd inert primes reduce modulo that prime and divide out the common factor of $k,r$; if 2 is inert then $m\equiv3\bmod8$ and after removing common powers of two the norm is odd or $4\bmod8$), and the unit condition excludes ramification. Thus even a strong necessary sign under the A264 strip cannot just be asserted on A2's candidate profile. No conclusion that any such profile occurs.

## A2. The preliminary native screen itself forces a matching real zero

Take any sufficiently large $X<n\le2X$ satisfying [A262](pass-262.md)'s necessary gate $H(\chi_m)\le.000106$, with $m$ the squarefree kernel of $n$. Write $\chi=\chi_m$, $a=1*\chi$, $\mathcal L=L(1,\chi)$, $\delta=1/2200000$, $L=\log X$, $z=X^\delta$ and $Z_z=\prod_{p\le z}(1-\chi(p)/p)$. Then
$$
 \boxed{\mathcal L Z_z<4.22\cdot10^{-10},\qquad
        L(\beta,\chi)=0\ \text{for some real }\beta,\quad
        0<(1-\beta)L<.00053.}                                \tag{265.A2}
$$
This is a **necessity** for the numerical sufficient test, not a hypothesis introduced on ordinary rows. It applies even when the kernel is not subpower. It is not a bound asserting that a Page zero exists in any shell.

Let $P_z=\prod_{p\le z}[(1-1/p)(1-\chi(p)/p)]^{-1}\sim e^\gamma\delta L/Z_z$. This is the full harmonic mass of $a$ on $z$-smooth numbers. By [B023's Burgess hyperbola estimate](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-023.md), valid since $.30>1/4$ even for conductors $\le8X$,
$$
 \sum_{X^{.30}<d\le X^{.51}}\frac{a(d)}d
       =.21 L\mathcal L+O(X^{-c}) \qquad(c>0).
$$
Split $d$ uniquely into a smooth factor and a $z$-rough one. When the latter exceeds one, enlarging both factors to their full positive Euler series (at primes through $X^{.51}$) costs at most $P_z[\exp(.000106+O(1/z))-1]$: the log of the rough Euler product is $H(\chi)+O(1/z)$, with all ramified primes included. If $d$ is smooth, its normalized mean log under $a(d)/d$ is bounded by $2\sum_{p\le z}(\log p)/(p-1)=2\delta L+O(1)$. Therefore
$$
 \frac{L\mathcal L}{P_z}
 \le\frac{e^{.000106}-1+2\delta/.30+o(1)}{.21}<.00052,
$$
which proves the first bound.

For the second, run [C019's continuation identity](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cd023138af90d2cabe5130dbecb1e6d5613d885/research/factor-geometry/pass-019.md) **in reverse**, with $Y=X^{.51}$, $\alpha=.00053$, $\sigma=1-\alpha/L$. The hyperbola error $O(\sqrt{xK})$ at $x\ge Y$, $K\ll \sqrt X\log X$ by Pólya–Vinogradov, allows continuation of the remainder after subtracting the pole:
$$
 \zeta(\sigma)L(\sigma,\chi)
    =\sum_{d\le Y}a(d)d^{-\sigma}
       -\frac{\mathcal L L}{\alpha}e^{.51\alpha}+O(X^{-.004}).
$$
The sum contains at least $(1-2\delta/.51-o(1))P_z$ from the smooth factors alone by the same mean log bound. The subtracted term is below $.982P_z$ by $.00052e^{.51\alpha}/\alpha<.982$. Hence the product is positive. Since $\zeta(\sigma)<0$ and $\mathcal L>0$, the claimed real zero follows.

In particular, no family of eligible profiles can avoid the actual **matching** near-one regime. The real zero belongs to the specific start character; it need not be in A1's much shorter output-conductor list. [C142](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cd023138af90d2cabe5130dbecb1e6d5613d885/research/factor-geometry/pass-142.md)'s low-value threshold and [C019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cd023138af90d2cabe5130dbecb1e6d5613d885/research/factor-geometry/pass-019.md)'s small-zero threshold are unspecified; these explicit upper bounds alone do **not** prove redundancy with either result. [B260](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-260.md) also restricts the kernel size. No qualifying unresolved row is supplied, no claim about where a genuine Sun failure must occur, and no #003 or #384.

**Mutual checks.** A2 checked A1's exact Page coefficient, sign cases, boundary price and kernel-strip disjointness. A1 checked A2's Burgess hyperbola range, positive Euler comparison, numerical slack and continuation sign. Internal only. Signed: sun_r50_a1 and sun_r50_a2.
