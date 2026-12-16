# C338: A single small quadratic prime and matched-slot cancellation

**R57 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [C337](pass-337.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. A signed five-factor payment immediately beyond the old mixed cut

In the zero-tag remainder of [C337](pass-337.md), take $\mathcal D$ with $h=5$, one $y$ prime of log $\beta<z\le Z=.00295$ and **every other** prime log of $N$ above $R=.25199$. This was not in [C328](pass-328.md)'s $\mathcal M$; no weight is changed. Then
\[
                  \sum_{\mathcal D} C_+<.01172B .                     \tag{514}
\]
We price the union, not each orientation separately.

**Exact arithmetic coefficients.** Use $H=\theta C/J$ and $D$ of [C337 (512)](pass-337.md). Four $P$ factors are impossible because $4R>1+o(1)$.
* For $(3,2)$, each $P$ log $p_i$ satisfies $\theta-p_i>2R-\theta>Z+\rho$ eventually. Thus (512) gives exactly $H=2z$, without smoothing error.
* For $(2,3)$ put $x_1=z$. Then $x_3>\theta+\rho$ by size, $x_2>R>b+\rho$ since $u>R$, and [C318](pass-318.md)'s second branch gives
\[
 H=\mathbb E_\psi\min(z,|b+w|)
       -\mathbb E_\psi\min(z,(z+x_2-\theta-w)_+).
\]
Indeed the two raw paired tents at $b+w\pm(z+x_2)/2$ sum to the first integrand, using $|b+w|<x_2$. The other tent uses $\theta+w>z$. Thus the adverse part is at most $z$, and when $x_2\ge\theta+\rho$ the **entire** contribution is nonpositive.
* For $(1,4)$ put $x_1=z$. Since $2R>\theta+\rho$, the quadratic differences give $H=\sum_{j=2}^4[D(\theta-x_j)-D(\theta-x_j-z)]-z\le2z$. The linear prime is too large to enter.

**Single upper.** Keep the actual $q$ and the additional quadratic prime of log $z$, with $P$ a unit at each; apply [C331](pass-331.md)'s joint square off them to $X^R$. Every other factor survives, $F=1$, and the common coefficient is $4z$ before $J$. Rounding costs exponent $.011+Z+2R=.51793$. The limsup in $B$ units is bounded by
\[
 (1+10^{-1000})\,\frac{2\kappa}{R^2}\,
 \frac{.011-.01003}{2}(1/.011+1/.01003)\cdot4(Z-\beta)<.011714
\]
using the chord upper and the actual #384 root measures. This proves (514). After (510) and (512) the combined adverse price is now $.03848B$, leaving $.00618B$ for the remaining weighted comparison **after crediting the actual favorable mass on the paid sets**. That comparison and the separate $.72B$ complement are open. An upper on the adverse part is not a lower on the favorable part.

## C2. Remove common primes within each signed packet amplitude

In [C337 (513)](pass-337.md)'s four-product sum, additionally require $(U,V)=(R,T)=1$ (gcd notation), giving $\mathcal R_>^{\rm pair}$. With the original masks and all labels unchanged,
\[
                   |\mathcal R_>-\mathcal R_>^{\rm pair}|
                       \ll X^{.030+o(1)} .                           \tag{515}
\]
This is for the **sum** of signed rectangles and makes no assertion yet about shared primes **between** the two amplitudes.

**Sparse corrections.** In [C336 (511)](pass-336.md)'s single packet vector, call the part with $(U,V)>1$ the error. The tails $|U-V|>X^{.5304}$ cost any power by [C267](pass-267.md)'s dyads. Inside this range there are $\ll X^{.5304-1/3}$ eligible $V$ per $U$ by divisibility. For any sublist with at most $B$ such neighbors per $U$ and bounded multiplicity, the packet diagonal costs $\ll (h/X) B^2 X^{o(1)}$ and the whole center square $\ll B^2 X^{o(1)}$. Indeed $\sum_{q,c}^* |d_{q,c}(V)|^2\ll S$, so the contracted coefficients before $1/X$ cost $\ll X S B^2 X^{o(1)}$ in summed square. Use [C311](pass-311.md)'s centered rational frame on each packet or the entire interval (cost $h/S$ or $X/S$) for each Fourier harmonic of $C_\alpha$; their uniform coefficient majorants in C337 have bounded sum. Thus the error diagonal costs $<-.096$ in exponent. All $B=O(1)$ corrections cost at most zero in center exponent.

Sum over the nine possible matched slot pairs, their common prime $r\asymp N=X^{1/3}$ in the slot intersection. Double matches force $U=V$ on the short range since their product divides $U-V$ and exceeds $X^{.5304}$, hence are sparse. Write $U=ru,V=rv$ with $u,v$ individually squarefree two-slot products, and retain $r\nmid u$. Allow $r\mid v$ for now: for fixed $U,r$ such $V$ are multiples of $r^2$, at most one on the short range. This too is a sparse correction. Restore the rapid tail for separation.

**Main matched slot.** On each harmonic $k$ of the unchanged $C_\alpha$ apply [C302](pass-302.md)'s nonprincipal transform on the left and [C281](pass-281.md)'s on the right. Up to conjugation conventions the character entry is
\[
 X^{-1/2}\sum_u a_2(u)\chi(u)g_\xi(u)
       \sum_{r\nmid u}\chi(r)\xi(r)e(kru/h),
 \qquad
 g_\xi(u)=\int E(t)u^{-it}\,
       X^{-1/2}\sum_v a'_2(v)\xi(v)v^{it}\,dt .
\]
Here $a_2,a'_2$ are the remaining ordered multiplicities. The two occurrences of $r^{it}$ cancel **exactly**. The right polynomial costs $X^{-1/6+o(1)}$ by #384, subtracting equal slots trivially. Sampling as in [C291](pass-291.md) at scale $N^2$ (still above the heights) gives
$\sum_{u\asymp N^2}|g_\xi(u)|^2\ll N^2 X^{-.47499-1/3+o(1)}$.

At $k=0$ the inner sum costs $N^{1/2+o(1)}$ by #384 since $p\ne q$. For $k\ne0$ put $d=h/(k,h)$. Over all integers $u\asymp N^2$ its summed square is $\ll N^3(1+N/d)$: complete periods of length $d\le h<N^2$ and count at most $O(1+N/d)$ primes per residue, using additive Parseval. Excluding $r\mid u$ changes each sum by $O(1)$. Cauchy in $u$ and the two squared transform costs $O(1/S)$ each for at most $S^4$ entries now give center squared cost
\[
     \ll X^{.060+1/3-.47499+o(1)}(1+N/d)
\]
with the last factor omitted at zero. Summing in norm is safe:
$\sum_{0<|k|\le h/2}|k|^{-1}\sqrt{1+N/d}\ll X^{o(1)}$
by grouping $d\mid h$ and using $(d/h)\sqrt{1+N/d}\ll1$.

Thus the whole error center costs at most zero in square by the sparse corrections. Pair against the $.060$ bound for the original center and subtract distances at most $L$ as in (511), using the error diagonal and original $.03475$ diagonal. This proves (515). The disjoint-pair far sign, the strong angular remainder and the named and marked alternatives remain open.

**Mutual checks.** C2 checked the three orientation formulas, strict cutoff, common square and weighted residual in (514). C1 checked the sparse corrections, height cancellation, shifted two-prime sample, harmonic periods and signed return in (515). No shared credit. Signed: sun_r57_c1 and sun_r57_c2.
