# A161: Physical comparison beyond one third and a localized Fourier test

## A1. Preserve the sharp box and both unit cuts on the entire new band

With **neither #003 nor #384**, [A148 (1)](pass-148.md) and the version of [A156](pass-156.md) with both unit restrictions hold for **any subset** of denominators $q\le Y^{.35}$ at radius $Y^{-.988}$. This includes the whole [Council 160](handoff-160.md) test band. The input can be arbitrary arc data of total squared integral at most $Y$. In particular, in the normalized Hilbert-Schmidt norm of A148 we have
$$
 \boxed{\displaystyle
 \|F\|_* \ll Y^{o(1)},\qquad
 \|1_{\partial_\delta}F\|_*+\|F-F^\times\|_*
          \ll Y^{-.00025+o(1)},\qquad \delta=Y^{-.0125}.}             \tag{1}
$$
This pays the physical comparison, not the interior operator.

### Charge near collisions only to the denominators divisible by the mask

Keep [A148 (1a)](pass-148.md)'s single product plane, smooth upper $W$ and squarefree $d$. Write $c=a/q$ for a reduced center with $d\mid q$ and put
$$
 b_c=Y^{-1}\!\int_{|v|\le Y^{.012}}\!\!|\widehat f(c+v/Y)|\,dv,
 \qquad B_d=\sum_{c:\ d\mid q}b_c^2 .
$$
The arcs are disjoint, so by Cauchy and the divisor bound
$\sum_{d\le Y^{.35}} B_d\ll Y^{.012+o(1)}$.
We claim that the error in the upper (1a) may be taken to be
$$
                O(Y^{-.0165+o(1)}B_d+Y^{-10}).                       \tag{1a}
$$
Expand the norm mask $1_{d\mid k^2+r^2}$ into characters $e((jk+lr)/d)$. Its Fourier $\ell^1$ cost is $Y^{o(1)}$ by [A152](pass-152.md)'s point-or-lines argument. After pairing two centers set $\alpha=c-c'+j/d\bmod1$ with $|\alpha|\le1/2$. As in A156 the phase is
$$
 \alpha k+\alpha r^2+(lr-jr^2)/d,
$$
apart from the smooth weight with derivatives of order $i$ in scaled coordinates costing $O_i(Y^{.0125i})$. At $\alpha=0$ Poisson summation modulo $d$ costs arbitrary negative powers in the error since $dY^{.0125}/\sqrt Y\le Y^{-.1375}$. This recovers the entire complete-period mean: nonzero $\alpha$ terms have zero mean in $k$. The quartic argument of A148 thus gives its same integral upper. For $|\alpha|>Y^{-.486}$ use summation by parts in $k$ to arbitrary order, saving $Y^{-.0015}$ per difference.

On $0<|\alpha|\asymp\rho\le Y^{-.486}$ we have $|\alpha|\ge dY^{-.70}$ since the least common multiple of $q,q'$ is at most $Y^{.70}/d$. In particular $d\le Y^{.214}$ here. For fixed $j$ the number of neighbors in this range is $O(\rho Y^{.70}/d)$ **in either direction**, using the very same spacing for distinct centers divisible in denominator by $d$.

For each fixed $k$ split $r$ by its residue modulo $d$. On a progression the quadratic coefficient is $\beta=\alpha d^2$ with $0<|\beta|\le Y^{-.058}$. The unweighted sum over any subinterval of length at most $N\ll\sqrt Y/d$ costs
$$
                 O(N\sqrt{|\beta|}+1/\sqrt{|\beta|}).
$$
Indeed the successive phase differences move in steps $2|\beta|$, crossing $O(1+N|\beta|)$ unit intervals. In each, terms within $\sqrt{|\beta|}$ of an integer cost $O(1/\sqrt{|\beta|})$ by counting. The remaining consecutive terms have the same bound by telescoping with $(e(t)-1)^{-1}$, whose supremum and total variation there are $O(1/\sqrt{|\beta|})$.

By partial summation and trivial summation in $k$, dividing the plane sum by $Y$, the cost per pair is
$\ll Y^{.0125}(d\sqrt\rho+Y^{-1/2}/\sqrt\rho)$.
After integrating the absolute amplitudes use $2b_cb_{c'}\le b_c^2+b_{c'}^2$ and the neighbor count. The contribution in this dyad is
$$
 \ll Y^{.0125} B_d\big(Y^{.70}\rho^{3/2}
                        +Y^{.20}\sqrt\rho/d\big)
 \ll Y^{-.0165}B_d.
$$
Summing the dyads and the Fourier weights gives (1a).

### Restore the norm floors

For the two squarefree divisors of the vertex norms in A156, retain $d_1\mid q,d_2^2\mid q$, or even allow $d_1\mid q,d_2\mid q$ in this estimate. Their lcm $d$ divides the product norm, and at most $3^{\omega(d)}$ choices share it. Apply (1a) on the indicated subset of centers, bounded in cost by the full $B_d$. Summing the errors therefore costs at most $Y^{-.0045+o(1)}$ including the Gaussian divisor loss. The integral main terms and boundary use precisely A148's product argument: at either actual norm floor every nontrivial $d$ is at least $Y^{.0005}$, while the boundary cost in square is $\delta Y^{.012}=Y^{-.0005}$. This proves (1). No regularity of the numerator vector, subtraction of an exceptional list or smoothing of the original signed input is required for this comparison.

## A2. Uniform Fourier tests on the actual short-average reduction

Assume the separate #384 premise of [A160](pass-160.md), including RH at modulus one. Keep Council 160's exact $K,H,I,m,c,\mathcal N,N,A,h$, and put $G(y)=h^{-1}\sum_{y<j\le y+h}\Lambda(j)-1$. Write $D(n)$ for the inner sum in its A2 test divided by $H$. Set
$$
 M(n)=\frac1m\sum_{K\le a\le 2K,\ (a,m)=1}\frac{A(a)}aG(n/a).
$$
Then
$$
 \boxed{\displaystyle \mathbb E_{n\in\mathcal N}|D(n)-M(n)|^2\ll X^{-.012+o(1)},\qquad
 \sup_{|\alpha|\le 1/(5K)}\left|\mathbb E_{n\in\mathcal N}M(n)e(\alpha n)\right|\ll X^{-.125+o(1)}.} \tag{2}
$$
The second estimate even allows arbitrary fixed $|A(a)|\le X^{o(1)}$. These are **individual Fourier tests** on the reduced target, not its full squared norm.

To check the [handoff](handoff-160.md) reduction, tile $\mathcal N$ by blocks of lengths comparable to $Z=KX^{.012}$. Freeze every $G$ at the left endpoint divided by $a$. Moving its two endpoints by $O(Z/K+1)$ costs $O(X^{-.013}L)$ each time after division by $h$, absorbed by the divisor bound in $D$ and the harmonic sum in $M$. With frozen coefficients the small-denominator argument of [A158 (2)](pass-158.md) on each block gives normalized square $\ll X^{o(1)}(1+K^2/Z)/H\ll X^{-.012+o(1)}$ about exactly the frozen $M$. This step needs no external premise.

### Localize the product in Mellin frequency

Partition $\mathcal N$ into intervals $(x,x+J]$ of length $J\asymp X^{.625}$ with integer endpoints, $x\asymp X$. On one such interval put $n=a(j-r)+s$, $0\le s<a$, $1\le r\le h$. Replace the resulting range for $aj$ by $(x,x+J]$, at total cost $O(X^{o(1)}Kh)$ before division by $J$: only $O(h)$ positions move per $a,r,s$. Thus the sum to bound is
$$
 \sum_a w_a\sum_{x<aj\le x+J}(\Lambda(j)-1)e(\alpha aj),\qquad
 w_a=\frac{A(a)}{mah}\sum_{s=0}^{a-1}\sum_{r=1}^h e(\alpha(s-ar)),
$$
with the same restriction on $a$, so $|w_a|\le X^{o(1)}$. The constant part at each $a$ differs from $a^{-1}\int_x^{x+J} e(\alpha u)\,du$ by $O(1)$ by the geometric formula since $|a\alpha|\le 2/5$.

For the prime part take $t=2\pi\alpha x$. After removing $u^{it}$ from $e(\alpha u)$ the remaining weight has variation $O(|\alpha|J^2/X)=O(1)$. It suffices by partial summation to evaluate each prefix ending at an integer $z\le x+J$ with weight $u^{it}$. Before inserting this twist the series is
$$
 P(s)(-\zeta'/\zeta)(s),\qquad P(s)=\sum_a w_a a^{-s}.
$$
Use truncated Perron at $1+1/L$ to height $X^6$ with the twist (replace $s$ by $s-it$), using endpoints $x+1/2,z+1/2$ at $O(X^{o(1)})$ cost in the integral main term. Perron truncation costs $o(1)$ by the divisor bound near the endpoints and absolute convergence elsewhere.

Shift to $\sigma=1/2+1/L$; the pole contributes $P(1)\int_x^z u^{it}\,du$ up to the noted endpoint adjustment. On the new vertical and two horizontal edges $\zeta'/\zeta$ is $O(L^2)$ by RH and the unit-height partial fraction estimate (equivalently, subtract the logarithmic derivative at $2+i\tau$ via the completed zeta product: zeros within one cost $O(L^2)$, the rest $O(L)$ by inverse-square summation and the unit-height count). The horizontal edges are negligible by the trivial bound for $P$. On the vertical edge the difference kernel costs $O(\sqrt X\min(J/X,1/|\Im s|))$. On every height block of length $T\ge X/J$, even translated by $-t$,
$$
 \int_{\text{block}}|P(\sigma+i\tau)|^2d\tau\ll X^{o(1)}(T+K)\ll X^{o(1)}T
$$
by the geometric integral row bound using log spacing $\gg 1/K$ and $\sum |w_a|^2/a\ll X^{o(1)}$. Cauchy on the central block and subsequent dyads therefore gives $O(X^{1/2+o(1)})$ in total. Restoring the original weight leaves exactly the integral needed above. Divide by $J$ for (2).

The same calculation on $X^{1/2+\rho}\le J\le X^{.625}$ gives $O(X^{1/2+o(1)}/J)$ per test. It does not supply the simultaneous mean square: even $X^{.28}$ modes each costing $X^{-.25+o(1)}$ in square could exhaust this budget.

**Mutual checks.** A2 checked the denominator spacing, residue splitting, quadratic dyads, total divisor cost and sharp boundary. A1 checked the frozen divisor spacing, shifted range, twist variation, Perron endpoints, pole and vertical mean value. Signed: sun_r31_a1 and sun_r31_a2.

**Milestone 50/100 (+0).** The full-band frozen operator and the short-average mean square both remain open. No all-start claim.
