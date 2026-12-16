# C242: A joint fresh-information budget and a larger radial box

**R47 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 consolidates fresh information across ranks and dyads. C2 pays the assigned signed common-divisor tail. Neither forces witnesses at individual exceptions.

## C1. A sharp joint budget, without a sum of separate worst cases

Retain [C241 (345)](pass-241.md)'s sector, fees, menu, ceiling, clock and all-path tables. For finite $E\subset(0,\theta]$ and positive integers $l,r$ put $J_X(E,l,r)=\sum_{\alpha\in E} I_X(Y_l;Z_l\mid B_r)$, using that rank's variables. The following classical test also suffices for vanishing marked debit:
$$
 \boxed{\quad C_* =\sup_{E,l,m}\ \inf_{n\ge m}\ \limsup_{X\to\infty}
            \min_{m\le r\le n} J_X(E,l,r)<\infty.\quad} \tag{347}
$$
Use positive integer $m,n$. The finite list of resolutions is fixed **before** the dyad limit, but one can choose the best common resolution on that list for each dyad. No limiting conditional law appears in the test.

Indeed $C_*$ equals the supremum over joint weak cluster laws $R$ of the **total** fresh information $\sum_\alpha I_R(Y;Z\mid B)$. At fixed $E,l,m,n$ the limsup is the maximum over the compact cluster set of the continuous finite minimum by (345). As $n$ grows these continuous functions decrease. The infimum of the maxima equals the maximum of the pointwise infima: for each level below the former the closed upper level sets are nested and nonempty. Now take the supremum over $m$ and $R$ in either order. At fixed $R,E,l$ one gets the ordinary limit as $r\to\infty$ by (345). Taking the supremum over $l$ and finite $E$ gives the claimed identity. Apply (343)'s entropy chain and posterior argument on any violating subsequence. In particular (347) includes both (345) and [C240 (343)](pass-240.md), since each bounds the total on every cluster law. Uniform bounds over simultaneous choices give the same rowwise conclusion, not a prime quadratic partner.

For a strict example use the fixed sign experiment of C241, but let the first hidden-bit choice occur at positive finite rank $N=N(X)$, using trivial records before it. Arrange that each positive integer recurs infinitely often as $N$. At every rank $\alpha<\omega$, $\alpha>0$, the subsequence $N=\alpha$ forces $c_\alpha\ge\log2$ in (345). Yet on any converging subsequence we may further take $N$ constant or tending to infinity. In the first case only one choice has positive cost; in the second all finite choices are trivial and the terminal record is fixed. Hence $C_*=\log2$. This is a reference experiment only.

## C2. A relative matrix derivative pays the line transition

In [C240 (344)](pass-240.md)'s full classical signed setting,
$$
 \boxed{\displaystyle
 \mathcal B_{ff'}\ll X^{.001780+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.00039}}\mathcal B_{ff'}
                       \ll X^{.001000+o(1)}.} \tag{348}
$$
Here $g=(f,f')$. This meets the assigned tail test, not the full mean for smaller divisors.

### Use the actual size of the vector being differentiated

Write $A=\nabla_w^2 Q_0=-U^t H^{-1}U$ on the limiting stationary branch as in [C213](pass-213.md), renaming its mixed matrix $U$. For every unit input direction $e$ in the full box,
$$
                  \|(D_e A)A^{-1}\|\ll m^{-2}.
$$
Indeed $U^{\pm1},H$ are bounded, $H^{-1}=O(m^{-1})$, and the implicit stationary point has speed $O(m^{-1})$, so $D_e U,D_e H=O(m^{-1})$. Differentiate the formula and cancel the last inverse factors against $A^{-1}$. For example differentiating $H^{-1}$ leaves $-U^t H^{-1}(D_e H) U^{-t}$ in the relative derivative. Thus for every fixed unit $b$, $A(x)b$ varies by $O(c_*)|A(x_0)b|$ within a fixed enlargement of a box of side $R_0=c_*m^2$, by integration of the differential inequality.

On such boxes let $r$ be a frozen direction rescaled to be within $O(c_*m^2)$ of the current $w$. Then
$$
 D_r A=(r_0-2)A+D_{r-w}A,\qquad
 B_0 w=(r_0-3)(D_r A)b,\qquad r_0=2/5
$$
for [C220](pass-220.md)'s limiting planar block. Consequently $|B_0 w|\gg |A b|\gg1$ and [C229](pass-229.md)'s constant alternative holds. [C235](pass-235.md)'s spatial slope $(D_r A)b$ also stays within $O(c_*)|A(x_0)b|$ of $(r_0-2)A(x_0)b$, so the same spatial estimate holds, even with $2j$ replacing $3j$ in its volume loss. [C226](pass-226.md)'s nonradial steering persists by the same relative variation of $A b$ using the first unit direction for $b$.

[C222](pass-222.md)'s radial derivative estimates still hold: the remainder $O(m^2)m^{-1-2i}$ fits $O(m^{1-2i})$. Thus [C234](pass-234.md)'s centered comparisons persist at the original displacements. [C216](pass-216.md) gives the required branch enlargement and total $O(m^2)$ volume. Taylor approximation on boxes of side $R_0X^{-\nu}$ and C220's tests are unchanged except that $v_*=Z/(TR_0)$ saves $m$. Use this enlargement **only for** $D_2\le0$ below; for $D_2>0$ keep C240's boxes.

### The full clip

Use [C241 (346)](pass-241.md)'s cutoff. Apply [C205](pass-205.md) if $\Delta\le0$. Otherwise $7\Delta\le .01200+o(1)$ and $7\Delta/3<.0049$. On [C227](pass-227.md)'s first six vertices and independent cutoff endpoints, both optimized [C207](pass-207.md) distortion margins exceed $.016$ through $a=.0175$, and on [C212](pass-212.md)'s initial ranges
$$
 .17034<y<.18546,\qquad Y/(B\sqrt N)\gg X^{.019},\qquad
 B(Y/W)^{1/6}/U\ll X^{-.0250},\qquad \epsilon\ll X^{-.0867}.
$$
Use (288), then on $\delta>0$ take C240's line for $F<-.003$, its scaled first rectangle with $K=.00658,\omega=.80j$ for $-.003\le F<.006$, and (346)'s first rectangle for $F\ge.006$. Keep the original shift lengths, in particular the $m^{-3}$ rounding cost. Use [C228](pass-228.md)'s disk tests with $t=t_0-K$, $K=0$ on the line, to determine $D_1,D_2$ **before** choosing the box size.

On the last range (346) applies unchanged: the radial and spatial tests were checked above; larger $R_0$ only helps the inverse bounds. On the middle range use [C237](pass-237.md)'s nonradial short calculation, $h=4\kappa,\ \kappa=K-\omega$. Compare entries with the limiting phase using the actual first short displacement $O(X^{\kappa-\omega}m^{-3}/L)$ rather than the full first rectangle. Clipping at the indicated $F$ levels gives $\kappa-\omega>.00010$, $\delta-\kappa>.00137$ and
$$
 \begin{aligned}
 u_b&>.01442,&v_b&>.00904,& l-h-12j&>.00309,\\
 l-\kappa+\omega-15j&>.00421,&.0867-12j&>.03811,&u_b+v_b-h&>.00403,\\
 t_b/2-4.5j-h&>.00890,& t_b/2-9.5j+u_b-h&>.00309,&t_b-9j-h&>.03118 .
 \end{aligned}
$$
These pay both perturbations, the mixed area and all inverse terms.

Throughout $u>.01335$, $v>.00796$, $j\le.008$, $l-2\delta-8j>.00103$. Clip separately on each range by the signs of $D_1,D_2$ as needed. For $D_1\le0$ we are on the line and $t/2-3.5j-4\delta>.00945$. For $D_1>0,D_2\le0$ put $p=\max(P,0)$. Then $2p\le D_1\le2\delta$ and
$$
 \begin{aligned}
 2l-4\delta-16j-2p&>.02433,&.0867-10j-2p&>.02895,\\
 \min(l,t)-8j-2p-4\delta&>.00207,&t/2-3.5j+v-4\delta&>.01375 .
 \end{aligned}
$$
These pay C234's two-grid test, keeping [C238](pass-238.md)'s second mask on the first error. At the untolled $j$-axis transition $D_1=0$ the former $9j$ inverse margin would be $-.0002825$.

For $D_2>0$ we are in the last range. Use C238's length split with $\eta=.00056$ and the original $R_0=c_*m^3$. In its thirteen-margin order, testing all alternatives in the maxima, lower bounds are
$$
 .00257,\ .00794,\ .01085,\ .000089,\ .01427,\ .00889,\ .03998,\
 .04572,\ .000169,\ .02787,\ .00445,\ .03463,\ .01165 .
$$
This pays the normalized fourth power at $X^{-4\delta+o(1)}$ throughout.

### Restore the signed measure

Take fourth roots, restore $O(m^2)$ support and $X^{o(1)}m^{-1/2}$ amplitude, then take C212's fixed-shift square root **before** averaging. Use [C206](pass-206.md)'s weighted Cauchy only after C205's signed complete-root square with its exact shared-prime convolutions. Their weights obey $|L_k|\le\sqrt{g(g,k)}$, summing to at most $X^{e+o(1)}/\sqrt g$. This gives the first bound in (348), then sum $X^{.001780+o(1)}g^{-3}$ on the stated tail in the original measure. The single-lift estimate before the shared-prime gain gives [C230](pass-230.md)'s local smooth-operator failure count $\ll X^{.001760+o(1)}$ per interval of length $X/\Lambda$ per remaining dyad. This is not a count of Sun exceptions.

**Mutual checks.** C2 checked the compact extrema, common resolution and moving-rank example. C1 independently checked the relative derivative, box enlargement, clipped margins and signed restoration. Internal only. Signed: sun_r47_c1 and sun_r47_c2.
