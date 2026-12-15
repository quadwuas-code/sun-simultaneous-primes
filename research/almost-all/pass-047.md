# A047: A planar sieve reaches nonsplitting supports; a pooled switch lifts the complete signed mask

Use [A046](pass-046.md)'s fixed-kernel short-offset setting, with $L=\log X$, $T=X^{.01}=1/\Delta$. In particular $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$. These are proposed internal deductions, not an unweighted all-row theorem.

## A1: Deleting every $q\le X^{.3257}$ in the narrow strip

In the original [A044](pass-044.md) expanded $\langle ZT_3\rangle$, with the **full** smooth weight, the terms with $q\le X^{.3257}$ cost $O(X^{.99-c})$ for a fixed $c>0$. This includes prime $q$. We average over $q$ and use angular packing in the **dual** plane. There is no prior subtraction of A046's low modes. Here the cutoff refers to the nonprincipal support $q$, not necessarily $e=qt$.

Choose largest $Y=N(\mathfrak a\mathfrak y_i)$ as in A046, with complementary $V$, and use dyadic scales denoted by the same letters. Thus $Y\gg X^{1/3}$, $Y\ll X^{.3366}$, $YV\asymp X$. For $q\asymp J$, write $D=\sqrt V$, $R=D/J$. Use the class lattices, fixed auxiliary residues, log-product separations and linked angular wedges $j$ of [A045](pass-045.md) **before** separation. There are $O(T)$ effectively equally spaced orientations; the matching wedges of the complementary variable have bounded multiplicity. Fix a partner shift, a choice of auxiliary data, and $t$. The separated short and long sums have coefficients of size $X^{O(\epsilon)}$ independent of $q$ and of the multiplicative character. All changes of local unit basis may give scalar character factors of modulus one, which do not affect the moments below. Use [A031](pass-031.md)'s $J^{-3/2+\epsilon}$ bound for the multiplicative coefficients.

The squared short polynomial summed over $j,q,\chi$ costs $X^{O(\epsilon)}J^3Y$: each lattice residue occurs at most once per wedge and modulus since $\sqrt Y\ll J X^{-c}$, and the wedges have bounded overlap. We claim for the long polynomial
\[
 \sum_{j,q,\chi}|S_{V,j}(\chi)|^2
 \ll X^{O(\epsilon)} J^3 V(1+R/\sqrt T).                     \tag{1}
\]
Only characters nonprincipal at **every rational prime** of $q$ are summed.

### From characters to primitive additive fractions

In fixed integral coordinates on the long lattice each local multiplicative character is extended by zero to all nonunits. These vectors on the $q^2$ additive residue classes are orthogonal and have squared norm $\le q^2$. Each has Fourier support on $(a_1,a_2,q)=1$, since at every prime its full additive mean is zero. Bessel on this subspace followed by Parseval thus majorizes the character moment, per $q,j$, by
\[
 \sum_{a\bmod q,\ (a_1,a_2,q)=1}
 \left|\sum_{\gamma\ {\rm in}\ j} b_\gamma\, e(a\cdot\gamma/q)\right|^2 .
\]
This also handles a principal component on one side of a split prime. In particular no imprimitive Gauss estimate is being assumed. The coefficients $b_\gamma$ are **not** cut by a $q$-dependent unit restriction.

### Packing the frequency rectangles

Regard the fractions as points of the real dual plane modulo the fixed dual lattice. Let $M_j$ be the largest number of these points in a rectangle about one of them of widths $O(1/D)$ radially and $O(T/D)$ transversely, for the wedge orientation. The additive moment summed over moduli is
\[
 \ll (V/T)\, M_j \sum_{\gamma\ {\rm in}\ j}|b_\gamma|^2.       \tag{2}
\]
Indeed the original wedge is inside a rectangle of side lengths $O(D),O(D/T)$. In the dual inequality majorize its indicator by a product of nonnegative bandlimited Schwartz functions on the respective scales, at least one on that rectangle. These may be constructed by squaring dilated inverse transforms of compact smooth bumps. Poisson on the lattice bounds the Gram entries by $O(V/T)$ within the dual rectangles and zero elsewhere. Taking the maximum row sum proves (2).

Fix a central $a_0/q_0$ with $q_0\asymp J$. To bound $M_j$ count all integer $(q,a)$ with $q\asymp J$ and $a-q a_0/q_0$ in a box of sizes $O(J/D),O(JT/D)$ in the dual plane, lifting the torus. Majorize by bandlimited bumps as above, with the bump in $q/J$ having Fourier support so small that its dual contributes only when
$\|w\cdot a_0/q_0\|<1/q_0$, hence $w\cdot a_0=0\bmod q_0$. Poisson in the two coordinates of $a$ and then $q$ gives
\[
 M_j\ll (J^3T/V)\max_{a_0,q_0}
 \#\{w\text{ in the primal lattice}:\ 
 w\cdot a_0=0\bmod q_0,\quad |w_{\rm rad}|\ll R,\ 
 |w_{\rm tan}|\ll R/T\}.                                    \tag{3}
\]
Because the central fraction is primitive, this congruence defines a sublattice of index $q_0$. Two eligible vectors have determinant, in lattice coordinates, a multiple of $q_0$, but of size $O(R^2/T)=o(J)$. Thus all such vectors are collinear. This uses $J\gg X^{.3233}$ and $D\ll X^{1/3}$.

The count on the right is at most $O(1+E_j)$, where
\[
 E_j=\max_{w\ne0}\min(R/|w|,R/(T|w_{\rm tan}|))
\]
over the whole fixed primal lattice, allowing infinite second argument at zero. Indeed the eligible vectors on a ray are spaced by at least the primitive lattice vector there. For $u>0$, if $E_j\ge u$ there is a nonzero $|w|\le R/u$ with $|w_{\rm tan}|\le R/(Tu)$. A given such vector allows $O(1+R/(u|w|))$ orientations, by angular spacing. Summing gives $O((R/u)^2)$, zero when $R/u$ is sufficiently small. Integrating the minimum of this bound and $O(T)$ proves
\[
 \sum_j E_j\ll R\sqrt T .
\]
Using $\sum_{\gamma\ {\rm in}\ j}|b_\gamma|^2\ll X^{O(\epsilon)}V/T$ by lattice packing in (2), (3) proves (1).

### Cost

Cauchy in the common $(j,q,\chi)$ indices, dividing by the squared scale $(X/T)^2$, now gives
\[
 \ll X^{O(\epsilon)}
 \left(\frac{J^3T^2}{X}+\frac{J^2T^{3/2}D}{X}\right).
\]
Both exponents are strictly negative: $3(.3257)+.02-1=-.0029$ and $2(.3257)+.015+1/3-1<-.000266$. Restore the log costs including $\sum b(t)$ and take $\epsilon$ small. This proves the deletion. Since $q\le e$, the original strip up to $e\le X^{.3257}$ is therefore negligible in A044's reduction. The upper part of its $q$ range and the rest of the direct correlation are not settled by (1).

## A2: Pool the complementary long slot over conductors

For $H$ and genuine $\Theta(P)$ extend [A042 (1)](pass-042.md) to $\delta=.2399$. In [A038](pass-038.md)'s nonzero-mode argument allow a separated group with $.0808\le\beta\le\alpha\le.38$. In this section $A,B,D,J,F$ use the switch notation of [A037](pass-037.md), independent of A1 above. Preserve A042's nonunit and zero treatment on the original variables (geometric range $\le.24$; $\Theta(P)$ long zero loss $.99-.710+1.5\delta<.99$).

Write $d=gs$ with $s\asymp S$ the primitive conductor and $g\asymp G$ the principal component, $GS\asymp D$, $F\asymp J\sqrt X/(WD)$. Fix $g$, the $W$-character and auxiliary Fourier parameters. A037's common Mellin transform costs $F^{-1/2}$ times integrable decay and logs, so polynomial coefficients may be held independent of $s$ apart from CRT and coprimality. The transform itself may depend on $d$, but we bound it in absolute value before Cauchy.

On the $A$ side the principal $g$ local product is $\ll X^\epsilon(g,h)/g$, by summing the additive phase on each full split line minus the excluded roots ([A029](pass-029.md)); nonsplit factors vanish. Group $\ell=(g,h)$, $h=\ell h_0$. Apply A038's mixed moment over all characters modulo $s$ (enlarge after restriction to primitive) with length $J/\ell$ for $h_0$ and original $F$, absorbing $h$-only CRT phases and coprimality at $g$ into coefficients. The extra common $\ell^{2i\tau}$ has modulus one; $\ell$ is a unit modulo $s$. Since $(J/\ell)^2/F\ll D^2 X^{-.49+O(\epsilon)}$, the spacing proof is unchanged. Minkowski with $\sum_{\ell\mid g}\sqrt\ell/g\ll X^\epsilon/\sqrt g$ yields a total $A$-side squared moment over $s\asymp S,\chi^*,\tau$ bounded by
\[
 X^{O(\epsilon)} S\,\frac{AJ}{G}(F+A+AJ/\sqrt S).
\]

On the $B$ side the coefficients including $1_{(b,g)=1}$ are independent of $s$. The primitive hybrid bound is $X^\epsilon B(S^2F+B)$: majorize $|\tau|\le CF$ by a squared sinc of width $\asymp F$ (first zero beyond $2CF$), and apply Plancherel to the sum over $\log b$ in a moving interval of width $c/F$. This costs $O(F^2)$ times the integrated short sums squared. On each interval primitive Gauss expansion, Bessel and the additive large sieve at spacing $\gg S^{-2}$ give $\ll(S^2+B/F)$ times its squared coefficient mass. Indeed a primitive character has Gauss sum of magnitude $\sqrt s$ (multiply the prime identities), and Bessel over the units gives factor $\varphi(s)/s\le1$, with $s=1$ trivial. For completeness the additive bound follows by integrating $|f|^2$ over disjoint arcs of radius $c'/S^2$ around the sample points, using the mean value plus the integral of $2|ff'|$ per arc: remove the first frequency and Parseval gives $\|f'\|_2\ll(1+B/F)\|f\|_2$. Each coefficient occurs for measure $c/F$, giving the claimed estimate.

Cauchy jointly over $s,\chi^*,\tau$, summing $g$ then restoring $X^{-.01}/(Wd\sqrt F)$, costs
\[
 X^{.49}\sqrt{\frac JG(SF+B/S)(1+A/F+AJ/(F\sqrt S))}
\]
up to arbitrarily small powers. Since $GS\asymp D$, $J\ll D X^{.01+O(\epsilon)}$, the $SF$ terms cost at most $\max(.75+\delta,.5+\alpha/2+1.25\delta)$ in exponents. The $B/S$ terms cost at most $\max(.995-\beta/2,.74,.745+\delta/2)$, all strictly below $.99$. Thus full $H$ uses $p$ as $A$, no expansion needed, including all signs and $v=1$. For $\Theta(P)$ use A042's Heath-Brown expansion in nonzero modes: any $[.0808,.38]$ group works; else a free slot $\ge.38$ exists since smaller than $.0808$ can accumulate until first crossing. The dual exponent is at most $.3699$, complement at most $.620$, all A042 costs strict. Positive boundaries and prime powers are as in A042.

The full $H$ signed interval $(.2319,.2399]$ is therefore negligible $O_N(UL^{-N})$, improving A046. A044's actual bound improves to
\[
 \liminf\mathcal R/U\ge-
 (1.1473/.3232+.3387/.2399+.17135)>-5.134,
\]
still short of $-.735$. [A040](pass-040.md)'s mixed small-small costs $.3232/2+.2399-.49<0$, $1.5(.3232)+2(.2399)-.99<0$ allow raising the direct $d$ threshold to $.2399$ likewise; A044's $.3265$ version remains strict too.

**Mutual checks.** A2 checked A1's congruence determinant, imprimitive Bessel projection, orientation average and exponents. A1 checked A2's principal component, primitive hybrid estimate, pooled exponents, new derivative cutoff and numerical price. Both approve these proposed deductions.

**Milestone 50/100 (+0).** More actual divisors are controlled in both orientations, but neither the direct strict margin nor the squarefree two-factor gate is met. No all-row or simultaneous-prime conclusion.
