# C341: Actual linear-marker support and the frozen angular kernel

**R58 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [C340](pass-340.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. The low-degree signed transfer acts on exactly the unpaid sites

Keep [C340 (518)](pass-340.md)'s $\mathcal R_0=\mathcal R'\setminus\mathcal S$, $C=-JT_\psi$, $F=1+A+D$ with $A=\sum_i(w_i^2-2w_i)$ and $D=2\sum_{i<j}w_iw_j$ on [C329](pass-329.md)'s old tags of nonzero weight. On [C320](pass-320.md)'s $\mathcal I$ count by $r$ the **additional linear** prime divisors of $P$ with $\beta<\log_X\ell\le.002$, $\beta=.0019921875$. These primes are not given weights in $F$. For each $q$ let $V_3$ count the absolute signed $C$ sums on $\mathcal I$ with a specified unordered triple of distinct old/new tags present, at least one new; sum over triples and $q$ as in [C326 (490)](pass-326.md). Then
\[
 \left|\sum_{\mathcal R_0:r>0} FC+\sum_{\mathcal R_0:r>0,\ h\ge7}U_4 C\right|
 \le V_1+V_2+V_3,\qquad
 U_4=\binom{r-1}{3}-\binom{r-1}{2}A+(r-1)D\ge0 .                    \tag{520}
\]

**Support.** A nonzero $C$ with $r>0$ on $\mathcal I$ cannot lie in $\mathcal W,\mathcal H$ by [C327](pass-327.md)'s two linear logs $>.489$ or in [C328](pass-328.md)'s $\mathcal M$ by its gap. Nor does it lie in $\mathcal S$: every linear log exceeds respectively $.345,.3331,.09022,.0831645,.09449625$ in $\mathcal U^+,\mathcal T,\mathcal E,\mathcal E',\mathcal D^*$ by [C332](pass-332.md), [C334](pass-334.md), [C336](pass-336.md), [C337](pass-337.md), [C339](pass-339.md). Thus signed tests containing a new mark return intact. No support statement for old tags alone is used.

On $r>0$, $F+U_4=r-\binom r2+rA+\binom r3-\binom r2 A+rD$; the right side vanishes for $r=0$. Each monomial pattern uses disjoint tag types at its degree, with coefficients independent of the offset and of modulus at most one since $w_i<1/2$. All degree-two products fit $.004$. On $U_4>0$ there are at least two new tags and at least four tags in total. For $h\le6$ both $P,y$ must have an untagged prime by size, so exactly four tags and two further primes occur. Each further prime log exceeds $.99$. In the midpoint only tag subsets enter and their logs sum to at most $.008$; the alternating fourth difference of the affine part is zero. This proves (520).

Only $V_1+V_2<.000010B$ is used so far. Neither $V_3$ nor the **negative** correction $-\sum U_4C$ is paid by this identity. Keep both favorable returns, the single weighted approximation allowance and [C290 (420)](pass-290.md)'s separate $.72B$ test.

## C2. Freeze the true product phase in the left majorant

Use [Council 330](handoff-330.md)'s $K_\rho$, $d\nu=E^0dt$, $V=X^\gamma$ with $.49008<\gamma<.49024$, $S=X^{.030}$, $c(d)=\widehat\rho(Vd/X)$ and $\mathfrak c(d)=\sum_{S/2<p\le S}[(p-1)1_{p\mid d}-1]$. Let $K_0$ be this kernel with the actual ordered squarefree multiplicities $a_0$ in both slots. The passage to $K_0$ is paid in squared norm by [C331](pass-331.md) and [C332](pass-332.md): charge the repeated diagonal separately, leaving all squarefree matches, including equality, in $K_0$. Put $b(U)=\sum_R a_0(R)c(U-R)\mathfrak c(U-R)$. On the full two-height measure,
\[
 \left\|K_0-\frac VX\sum_U a_0(U)b(U)U^{i(t-t')}\right\|_2^2
 \ll X^{.58501+\gamma-2(\gamma-.4752)+o(1)} .                         \tag{521}
\]

**Proof.** Keep $U^{it}R^{-it'}$ and expand its multiplier $1-\exp(-it'\log(U/R))$ through degree 255. For $|d|=|U-R|\le X^{1-\gamma+.00001}$ its argument is $O(X^{-.01487})$. The absolute coefficient mass before this multiplier is $O(X^{1+\gamma+.060})$; the Taylor remainder thus costs $o(1)$ even pointwise. Outside that cut restore each full sum: the original smooth transform and each fixed derivative have arbitrary-power decay against all polynomial losses.

Write $\log(U/R)^j=(d/X)^j b_j(U/X,R/X)$ with smooth divided difference, extended across equality. A compact smooth extension in the two log variables on a larger periodic box yields separable log phases with absolutely summable coefficients; modes above $X$ cost arbitrary powers. Transfer $(d/X)^j$ to the transform of $\rho^{(j)}$ at cost $O_j(V^{-j})$. Each mode gives a cross product $L_1^*D L_2$ of the [C327](pass-327.md) angular maps on the support of $\rho$, with the two fixed log phases on the samples, bounded derivative multiplier $D$, and an additional input multiplier $(t')^j$ of norm $O_j(X^{.4752j})$.

Here $\|L_1\|_{\rm op}^2\ll X^{.52501+o(1)}$ by [C319](pass-319.md)'s disjoint arcs and sampling, since fixed phases preserve sample moduli. Also $\|L_2\|_{\rm HS}^2\ll X^{.060+\gamma+o(1)}$ by [C326](pass-326.md) at shifted polynomial heights: for nonprincipal characters the squarefree three-slot polynomial remains $O(X^{o(1)})$ after normalization. A tied pair costs at most $O(X^{1/3})$ by counting, times $O(X^{1/6+o(1)})$ for the free slot by #384; triple ties cost $O(X^{1/3})$. Apply the operator times Hilbert-Schmidt bound, sum modes and $j\ge1$ in norm and square to get (521).

This costs strictly less than $.58493+\gamma$ in squared exponent. It does not assert positivity of the frozen kernel or alter [C329 (497)](pass-329.md)'s actual right synthesis. The frozen square still needs a bound, independently of [C340 (519)](pass-340.md)'s signed far comparison.

**Mutual checks.** C2 checked the exact family exclusions, binomial coefficients and affine vanishing in (520). C1 checked the Taylor sign, smooth derivative transfer and shifted norm costs in (521). No shared credit. Signed: sun_r58_c1 and sun_r58_c2.
