# C344: Actual three-marker coefficients and sampled outer traces

**R58 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [C343](pass-343.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Charge the actual polynomial rather than all available tags

On [C341 (520)](pass-341.md)'s precise signed list, put
$P_3=r-\binom r2+rA+\binom r3-\binom r2 A+rD$.
Keeping the same weights, we get the stronger estimate
\[
 \left|\sum_{\mathcal I}P_3C\right|<3.1\cdot10^{-9} B .                \tag{526}
\]
This does not upper-bound the original once-counted sum without its repeated-marker correction.

**Price by marked density.** For $j=1,2,3$ take the variation of the signed sums in degree $j$, each weighted by the absolute coefficient of its unordered monomial. The total complete harmonic masses of the prescribed labels, before Fourier factors, are eventually at most
\[
 H_1=.004,\qquad H_2=.01153,\qquad H_3=.00832 .
\]
Indeed the new mass is below $b=.004$ and the old **weighted** mass below $w=1.44$ by [C330](pass-330.md). The singleton absolute coefficient in $-A$ is at most twice the weight. An unordered pair in $D$ costs at most $w^2$ after summation, since the two side labels are disjoint at each prime and repeated primes are not used. Thus $b^2/2+2bw$ suffices for degree two and $b^3/6+b^2w+bw^2$ for degree three. This does not change $F$.

For each degree the [C342 (522)](pass-342.md) proof with the **same** $.0069$ stopping exponent still fits: every prescribed product has log $\le.006$, split uniquely from the small part, and $2^j H_j<1$. The [C343 (524)](pass-343.md) high-arity proof now uses $m=h-j$ disjoint from those labels, with the same radius and all rounding no larger. Its limsup in $B$ units is at most
\[
 2.1\cdot10^9\,2^jH_j\,e^{g(400-j)}/(1-e^{-.39}).
\]
The three $g$ values are below $-40.706,-40.312,-39.919$, respectively. Thus the costs are below $.110,.933,1.994$ in billionths. Every degree requires at least one new prime, so arity two once squarefree (both factors prime) and the high least-prime endpoint contribute nothing. The other exceptional returns remain $o(B)$, proving (526) after the three crossing costs. This **replaces** use of $V_1+V_2+V_3$ on this polynomial; neither $-\sum U_4C$ nor the independent $.72B$ comparison follows.

## C2. A saving on the full signed traces tagged on either product

In [C343 (525)](pass-343.md) impose also $d\mid U$ and write
\[
 H_{d,m}(z)=\frac VX\sum_{d\mid U} a_0(U)b_m^\circ(U)U^{iz}.
\]
For squarefree $d,m$ made of respectively $i,j$ slot primes, $0\le i,j\le3$, $i+j>0$, and $|z|\le 2X^{.4752}$, we get
\[
 \sum_{d,m}|H_{d,m}(z)|^2
 \ll S^4V^2N^{-1}X^{o(1)}
 = X^{.120+2\gamma-1/3+o(1)} .                                      \tag{527}
\]
No coprimality across $U,R$ is imposed. The case $d=1$ controls the [Council 340](handoff-340.md) marked full traces.

**Exact character return.** For every $p$ each product is a unit. Consequently the expression is
\[
 \sum_{p,\chi\bmod p}\lambda_{p,\chi}
    \int \rho(v/V) A_{\chi,d}(v,z)\overline{A_{\chi,m}(v,0)}\,dv ,
 \quad\lambda_{p,\chi}=\begin{cases}1&\chi\ne1,\\1/p&\chi=1.\end{cases}
\]
Indeed $(p-1)(1_{p\mid U-R}-1/p)=\sum_{\chi\ne1}\chi(U)\overline{\chi(R)}+1/p$ and $\rho$ is even. Both angular normalizations are as in [C342 (523)](pass-342.md). Sum the $O(S^2)$ terms in norm.

**One term.** Choose a marked side, conjugating the integral if necessary to place it first. Let $a\ge1,b\ge0$ be its and the other side's mark counts. The first side has shift $w$ either $z$ or zero. At fixed second-side marks let $F(v)$ be the conjugated second factor times $\rho(v/V)$, so $\int |F|^2\ll V N^{-b}X^{o(1)}$ by (523). For $x=\log(P/X)$ on the first product range, take a compact smooth cutoff $\eta$ equal to one there. Write
\[
 \eta(x)\int F(v)e(v\exp x)\,dv=\int g(s)\exp(isx)\,ds .
\]
Two Plancherel steps with bounded Jacobian give $\int |g|^2\ll V N^{-b}X^{o(1)}$. For $|s|$ outside a fixed annulus $|s|\asymp V$, integrate first in $x$ as in (523); the tails beat polynomial masses by $\|F\|_1\ll V X^{o(1)}$.

Fix $a-1$ of the first marks. Assign the other prime $r$ to its actual dyad slot. On inversion the factor $r^{i(s+w)}\chi(r)$ separates if we allow the free slots to equal $r$ temporarily. Keep them mutually distinct and distinct from the other fixed marks. Their normalized sum including the fixed phases costs $\ll N^{-a/2}X^{o(1)}$ by (523)'s prime bounds at $|s+w|\asymp V$. Applying [C339](pass-339.md)'s sampling inequality over $r\asymp N$ thus costs in square
\[
 (N+V)N^{-a} V N^{-b}X^{o(1)}
 \ll V^2 N^{-a-b}X^{o(1)} .
\]
The correction fixing one extra slot at $r$ costs $O(V N^{-(a+b+1)/2}X^{o(1)})$ for each $r$ by Cauchy and the same high-frequency estimate; its squared sum fits too. Use the boundedly many slot assignments, keeping the mark distinctness conditions. Summing over $O(N^{a+b-1})$ remaining choices proves (527).

This is a bound on the original signed products before imposing the outer band. The return through (525), actual intersections and tails are next; there is no estimate here for $i=j=0$ or the far obstruction.

**Mutual checks.** C2 checked the side-weight envelopes, all three tail constants and exceptional restoration in (526). C1 checked the principal coefficient, Mellin support, sampled mark and extra equality correction in (527). No shared credit. Signed: sun_r58_c1 and sun_r58_c2.
