# C135: Separated high moments and exact-price polarization

**55/100 (+0).** Near squares, distinct shifted products give a family of sufficient correlation bounds with a diagonal obstruction to taking the moment indefinitely high. On the long window, compatible distinct offsets suffice even at the original price, provided their signed polynomial average can be bounded. Neither arithmetic estimate has been obtained.

## C1. High moments with distinct, separated offsets and a diagonal limit

Here is a family of sufficient tests for the **original** [C130 (123)](pass-130.md) signed median. It interpolates between [C134](pass-134.md)'s short-lag criterion and a bound on individual averaged correlations. Taking high moments can tolerate rare large values. There is a limit to how far one can take this argument, even if all the shift tuples are required to be in general position.

Keep $W=\lceil X^{.7405}\rceil$, $h=\lfloor\lfloor X^{.24}\rfloor/4\rfloor$ and a real $f=v\Theta-V$ as in C134, where $v\Theta$ means the sequence $v(i/X)\Theta(i)$. For a fixed **even** $m$, use ordered $\mathbf t=(t_1,\ldots,t_m)\in\{0,\ldots,h-1\}^m$ and set
$$
 \mathcal T_m(\mathcal A)
   =\frac1{2W h^m}\sum_{\mathbf t\in\mathcal A}\sum_{x\in\mathbb Z}
      \left|\sum_{x<i\le x+2W}\prod_{\nu=1}^m f_{i+t_\nu}\right|^2.
$$
The family $\mathcal A_*$ requires both:

* $|t_\nu-t_\lambda|>X^{.2238}$ for any distinct positions;
* on every sublist of at most 20 positions, for all integer coefficient pairs $|a_\nu|,|b_\nu|\le X^{.001}$ not all zero on it,
$$
                 \left|\sum_\nu (a_\nu t_\nu^2+b_\nu t_\nu)\right|>X^{.03}.
$$

We obtain the following **open sufficient estimate**, with no need to price the omitted tuples:
$$
 \boxed{\displaystyle
      \mathcal T_{92}(\mathcal A_*)\ll X^{1.001}
                \quad\Longrightarrow\quad \text{C130 (123)} .}             \tag{133}
$$
This is not a claim that 92-point prime correlations are easier than the two-point test. In particular the repeated-factor counts below are deterministic, not an independence assumption on prime flags.

### Interpolation on the actual translated score

Write $\mathcal T_m$ without a family for the full sum. Put
$$
       A_{ij}=\frac1h\sum_{t=0}^{h-1}f_{i+t}f_{j+t},\qquad
       w_{ij}=(1-|i-j|/(2W))_+ .
$$
Here $A$ is a moving Gram matrix, **not** the original ordered-pair coefficients of C134. Expanding the square and counting the possible $x$ gives the exact identity
$$
                   \mathcal T_m=\sum_{i,j} w_{ij}|A_{ij}|^m.
$$
The weight is at least $1/2$ throughout the bandwidth of [C134 (131)](pass-134.md)'s inverse matrix $J$. On the relevant $O(X)$ sites its absolute entry sum is $\ll X^{1+o(1)}$ by [C133 (129)](pass-133.md) and the summable coefficients of C134. Indeed the proof there is uniform on translates of any interval of length $O(X)$, using a global Hilbert-Schmidt norm for the correction and a uniform row sum for the positive walk. Its squared Hilbert-Schmidt norm is $\ll X^{.400+o(1)}$. Applying the matrix identity to the physical $f$ gives, by Hölder,
$$
 \|Rf\|^2
    =\sum_{i,j}J_{ij}A_{ij}
    \ll \left(\sum |J_{ij}|\right)^{1-2/m}
       \left(\sum |J_{ij}|^2\right)^{1/m}(2\mathcal T_m)^{1/m}
    \ll X^{1-1.600/m+o(1)} \mathcal T_m^{1/m}.
$$
Both entry sums here are on those sites. Thus for any fixed even $m\ge2$, $\mathcal T_m\ll X^{1.600-.0065m-\epsilon}$ for any fixed $\epsilon>0$ suffices by C134's model estimate. At $m=92$, exponent $1.001$ gives $1-.599/92<.9935$.

### Deleting collisions without an absolute-value expansion of all factors

A forbidden condition involving just $d$ slots, of density at most $\rho$ on those slots, contributes at most
$$
      X^{o(1)}\rho\,(XW)^{d/m}\mathcal T_m^{1-d/m} .
$$
Indeed expand its nonnegative square sum, average the other $m-d$ shifts **before** majorizing the designated slots by $\|f\|_\infty^{2d}$, and apply weighted Hölder. The total mass of $w_{ij}$ on the relevant sites is $O(XW)$. The restriction on the designated shifts must not depend on $i,j$.

For spacing take $d=2$, $\rho\ll X^{-.0162}$. For a given sublist of $d\le20$ positions, failure of the second condition costs $\rho\ll_m X^{-.17}$. There are $\ll_m X^{.002d}$ coefficient choices; at fixed other shifts a participating coordinate lies in $O(1+X^{.03})$ possible integer positions. This follows by an interval count for a nonconstant linear polynomial or by completing the square for a quadratic. The count is uniform in the other shifts.

Since each tuple contributes nonnegatively in the original square sum, a union bound over the fixed lists of positions is legal. If the exclusions cost more than half of $\mathcal T_m$, one of the displayed bounds forces $\mathcal T_m\ll X^{o(1)}XW\,\rho^{m/d}$. At $m=92$ the two exponents are at most
$$
        1.7405-.0162(46)=.9953,\qquad
        1.7405-.17(92/20)=.9585 .
$$
Thus $\mathcal T_{92}\le2\mathcal T_{92}(\mathcal A_*)+O(X^{.9953+o(1)})$, proving (133).

### Why 94 is not a free improvement

Take C134's displayed Ramanujan model. At a prime $i\in[3X,4X]$ the model equals $\sum_{q\le X^{.23}}\mu^2(q)/\varphi(q)$. This is at most
$$
 (1+.23\log X)\prod_p(1+1/(p(p-1)))\le e(1+.23\log X)
$$
by $q/\varphi(q)=\sum_{d\mid q}\mu^2(d)/\varphi(d)$ and $\sum_{n\ge2}1/(n(n-1))=1$. Since $v=1$ here, the prime number theorem gives $\sum_i f_i^2\gg X\log X$. The diagonal $i=j$ in $\mathcal T_m$ therefore contributes $\gg_m X(\log X)^m$ by Jensen on $O(X)$ sites. The same half-loss argument remains valid for every fixed even $m\ge92$, so the restricted sum is at least half as large. At $m=94$ the above sufficient exponent would have to be below $.989$, impossible for this model. This is a limit of the **moment argument**, not a disproof of the underlying median or of Sun's conjecture.

## C2. Exact-price polarization on compatible distinct offsets

Return to the exact [C120](pass-120.md) fourth target, **not** the strict-margin substitutes in [C133](pass-133.md) and [C134](pass-134.md). The base bill keeps $\lambda=X^{-.00002}$, $g=v_2\Theta$ including under the original projection at $T=X^{2.5\cdot10^{-12}}$, the [C115](pass-115.md) certificate including $x'$, uniform positive-role composite training, [C113](pass-113.md)'s prices, [C114](pass-114.md)'s $D_0=X^{.2502}$ and the full matched debit. The following **equivalent** test has no repeated locations even in its ordered tuples. The signs in the new polynomial are essential.

Use the fourth role of one certified member. On **each** start take its candidate set, removing only [C111](pass-111.md)'s integer-divisor failures and [C109](pass-109.md)'s one-position quadratic or linear failures in this auxiliary test. Write $q$ for its remaining size. This costs $\ll X^{.24995+o(1)}$ positions per start by C115, so $q\gg N/L^3$ and the change in signed role total is $\ll X^{.24995+o(1)}=o(\sqrt N)$, absorbed by [C131](pass-131.md)'s deterministic comparison. Write
$$
 B=2L,\quad r=\lambda/B,\quad s_i=g(Q_i)/B,\quad p=q^{-1}\sum_i s_i,\quad
 d=\lceil X^{.250045} L\rceil,\quad D=5d .
$$
Here $0\le s_i\le .6$ for all large $X$. Let $P$ be C131's polynomial $P(\sin^2(\theta/2))=(K_d*f)(\theta)$ of degree at most $D$. Its **polar form** $P^\#$ replaces each monomial $t^j$ by the mean of $\prod_{\ell\in J}t_\ell$ over $j$-subsets $J$ of the $D$ slots, including the constant for $j=0$.

Sample $D$ independent uniform candidates $i_1,\dots,i_D$ from the remaining set. Let $\mathcal G$ require, on **every pair**,
$$
 |k_{i_u}-k_{i_v}|>X^{.02488},\qquad
 (P_{i_u}Q_{i_u},P_{i_v}Q_{i_v})\le X^{.50014}
$$
where $P_i=n+k_i$ denotes the linear output, not the polynomial. In particular each tuple evaluated has distinct offsets. Put
$$
 \boxed{\displaystyle
  \mathcal W'_{\rm s}\ll X^{1.0001}N^2
   \quad\Longleftrightarrow\quad
  \sum_{X<n\le2X}(Bq)^4
       \mathbb E\big[1_{\mathcal G}\,P^\#(s_{i_1},\ldots,s_{i_D})\big]
       \ll X^{1.0001}N^2 .}                                                \tag{134}
$$
Expectation here is **not** conditional. Although the forbidden-pair probability is small, a union bound on the tuples cannot justify (134): individual polar values need not be bounded. We control the signed change by a generating function.

### A disk for the centered compatibility polynomial

Count an offset itself as a conflict. The maximum conflict degree is $\Delta\ll X^{.00003+o(1)}$. Indeed the spacing $>b$ gives this bound for proximity. Distinct linear primes cannot collide after the integer-divisor test. For any fixed $Q$, a forbidden gcd with another $Q'$ requires a squarefree divisor $e\mid Q$, $e>X^{.50014}$ with $e\mid Q'$. C115 gives $\ll X^{o(1)}(1+N/e)$ choices per divisor. Therefore
$$
                \omega=D^2\Delta/q\ll X^{-.00004+o(1)}.
$$
Put $v=\sqrt p+1/d$, $\xi_i=s_i-p$ and
$$
      Z(z)=\mathbb E\,1_{\mathcal G}\prod_{\ell=1}^D(1+z\xi_{i_\ell}).
$$
For any fixed $A>0$,
$$
               \sup_{|z|\le A/v}|Z(z)-1|\ll_A\omega .                  \tag{134a}
$$
To prove this expand the compatibility indicator as the product over pairs of one minus the conflict indicator. Group the resulting graphs by connected components. Singleton components give exactly one by centering. On a component of size $t\ge2$, for fixed labels the absolute alternating sum of connected spanning subgraphs of the conflict graph is at most its number of spanning trees: fix an edge order, group by the tree produced by adding edges in order whenever they connect different pieces, and sum the signs over optional edges. For each tree precisely the edges later than every tree edge on their corresponding path are optional; any other extra edge changes the chosen tree.

For one tree the conflict probability is at most $(\Delta/q)^{t-1}$ by exposing vertices away from the root. In bounding the product of the $1+z\xi$ factors, expand it and for any nonconstant term root the tree at one marked vertex. There $\mathbb E|\xi|\le2p$; all other marked vertices have $|\xi|\le1$. Thus the component bound, including at most $t^{t-1}$ rooted parent lists with a fixed root for counting trees, is
$$
             t^{t-1}(\Delta/q)^{t-1}\big(1+2p(1+|z|)^t\big).
$$
Summing this over $t\ge2$ and $\binom Dt$ choices of labels costs $O_A(\omega)$: use $\binom Dt t^{t-1}\le(eD)^t$, $p(1+|z|)^2\ll_A1$ and $D(\Delta/q)(1+|z|)\ll_A\omega$. Components on disjoint label sets factor by independence. Summing unordered collections by the exponential series proves (134a).

### A matching complex bound for the smoothed polynomial

Write $F(p)=(r-p)_+^4$ and $\varepsilon_d=r^2d^{-4}+d^{-8}$. Uniformly for $1\le j\le D$,
$$
       \frac{|P^{(j)}(p)|}{j!}
          \le \left(\frac{C d}{jv}\right)^j(F(p)+\varepsilon_d).           \tag{134b}
$$
Use the disk $|z-p|\le c j v/d$ with a sufficiently small absolute $c$; it lies in $|z|\le .7$. There is a complex $\theta_z=2\arcsin\sqrt z$ with $|\theta_z-\theta_p|\ll j/d$, choosing a square root with nonnegative real part. Indeed if $\sqrt p\ge1/d$ divide $|z-p|$ by at least $\sqrt p$; otherwise both roots have magnitude $O(j/d)$. The derivative of arcsine is bounded on the resulting disk of root values. No analytic square-root choice across zero is required.

By polynomial continuation use C131's convolution at $\theta_z$. The kernel on complex arguments is the trigonometric polynomial
$c_d(\sin(dw/2)/\sin(w/2))^{10}$ with removable singularities, $c_d\asymp d^{-9}$. For $|\Im w|\ll j/d$ it is bounded by
$$
        O\big(d\,e^{O(j)}(1+d\,{\rm dist}(\Re w,2\pi\mathbb Z))^{-10}\big)
$$
by the geometric sum near zero and the sine quotient elsewhere. For real $u$ at circular distance $a$ from $\theta_p$, [C131](pass-131.md)'s squared-sine inequality gives $f(u)\ll F(p)+r^2 a^4+a^8$. Integrating with the displayed kernel at $w=\theta_z-u$ shifts the center by $O(j/d)$; the fourth and eighth moments give $|P(z)|\le e^{O(j)}(F(p)+\varepsilon_d)$. Cauchy's estimate for the **polynomial** on this disk proves (134b).

### Restore the unshifted fee

By symmetry and multilinearity the polar expansion about $p$ gives exactly
$$
 \mathbb E[1_{\mathcal G}P^\#]
     =\sum_{j=0}^D
        \frac{P^{(j)}(p)}{j!\binom Dj}\,[z^j]Z(z).
$$
Indeed setting all deviations equal recovers the ordinary Taylor coefficients. The constant term is $P(p)(1+O(\omega))$. For $j\ge1$ use (134a) on the circle of radius $A/v$, (134b) and $\binom Dj\ge(D/j)^j$. Choosing $A$ sufficiently large, the geometric series bounds the difference from $P(p)$ by $O_A(\omega)(F(p)+\varepsilon_d)$. Thus C131's two-sided comparison survives, with $XN^4 B^4\varepsilon_d=o(X^{1.0001}N^2)$ by the chosen $d$. This proves (134). It is an all-start reduction, **not** a bound on the signed polar average. No cancellation of the actual prime coefficients or witness for an individual unresolved start is established.

**Mutual checks.** C2 checked the transpose weight, interpolation, forbidden-shift costs and Ramanujan diagonal. C1 checked the candidate deletions, conflict degree, spanning-tree grouping, marked-root estimate, complex derivative bound and signed polarization error. These checks are internal.
