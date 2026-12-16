# C333: Three-prime fractional coverage and a sharp difference interval

**R57 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [C332](pass-332.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Use all three available quadratic marks without charging three copies

On the actual $\mathcal U^+$ of [C332 (502)](pass-332.md) we improve the upper to
\[
 \sum_{\mathcal U^+} C_+<.01893B,\qquad
 N_+\le (.206239+.000036+.01893)B+
             D_{527}^F(\mathcal R'\setminus\mathcal U^+).             \tag{504}
\]
The original signed weight $F$ is unchanged. This is an upper-square covering argument only on the indicated family.

**A fractional cover.** Keep C332's $l,r,d,a$. For $t=\log_X q$ put $D_t=d-t+\log(5)/L>0$. For each of the three actual $y$-prime logs take $z_j=(x_j-a)/D_t$. Since $Q\le5X^\kappa$ eventually, $\sum_j z_j\le1$, so
\[
                      \sum_{j=1}^3(2/3-z_j)_+\ge1 .
\]
Use the [C331](pass-331.md) adverse coefficient $.232$ times this majorant. For each term mark just its prime and $q$, dropping every other test except joint survival off these two. No triple of prime marks is required in a single square. The supported marks obey $a<x<a+2D_t/3$. Use $R=.0831645$: $r+a+2(d-r)/3+2R=.525009$. Indeed the count of prime pairs is at most a constant times $X^{a+2d/3}\sum_{q\le X^r}q^{-2/3}$, so the rounding fits.

The weighted inner limiting integral is at most
\[
 \frac{d-t}{a}\int_0^{2/3}(2/3-z)\,dz=\frac{2(d-t)}{9a}.
\]
Here again #384 applies to genuine quadratic root densities, with a continuous weight on the fixed exponent ranges up to null boundaries. This is two thirds of C332's inner upper. Multiply its chord bound by $2/3$ and use the **new** $R$ in $(1+10^{-1000})2\kappa(.232)/R^2$; the result is $<.018929$. This proves (504) with the same single restoration. The sufficient remaining $.02573B$ comparison and separate $.72B$ complement are open.

**Limit of the cover, not of the arithmetic.** For a nonnegative common function $f$ with $\sum f(z_j)\ge1$ whenever $z_j\ge0$, $\sum z_j=1$, one cannot beat $2/9$ in the unweighted integral over $[0,1]$. Substitute $(v,v+1/3,2/3-2v)$ and integrate $0\le v\le1/3$ to obtain $(3/2)\int_0^{2/3}f\ge1/3$. This only identifies the cost of this single-mark geometric relaxation, not actual prime densities or optimal signed cancellation.

## C2. Pay a sharp interval of actual differences almost to the full scale

On [Council 330](handoff-330.md)'s left trace put $Y_0=X^{\gamma+.00008}$ and $D=X/Y_0$. For any integer interval $I$ of length $\le D$ (any translate), restrict $K_\rho$ to $U-R\in I$. Then
\[
             \iint |K_I|^2\,d\nu\,d\nu
                \ll X^{.58493+\gamma+o(1)} .                          \tag{505}
\]
In particular this pays **all** $|U-R|\le X^{1-\gamma-.00008}$ in the true signed CRT kernel, by using a bounded number of intervals. Unlike [C331 (501)](pass-331.md), this does not allow arbitrary masks inside the interval.

**Exact multiplier.** For $|v|\le X/2$ let
\[
 m_I(v)=\frac VX\sum_{d\in I}\widehat\rho(Vd/X)e(vd/X).
\]
Then $|m_I(v)|\ll V/\max(Y_0,|v|)$ by length and Abel summation (bounded variation on the real line). With the actual $A_i$ of [C326](pass-326.md),
\[
 K_I(t,t')=\sum_i\int_{-X/2}^{X/2}m_I(v)
             \overline{A_i(v,t)}A_i(v,t')\,dv .
\]
Indeed the integral of the phase difference costs $X$ on equality and zero otherwise; the two normalizations of $A_i$ cancel this $X$. Nonprincipal character orthogonality on units keeps the original subtraction.

**Smoothing is not required.** Divide into $|v|\le Y_0$ and doubling shells at size $Y\ge Y_0$, clipped at $X/2$. Write $L_Y$ for [C327](pass-327.md)'s left map restricted to the piece, taking $Y=Y_0$ in the center. By C326's Fourier proof on $|v|\le 2Y$, $\|L_Y\|_{\rm HS}^2\ll S^2Y X^{o(1)}$ (the shifted prime input uses heights $O(X)$). For $Y\le X^{.93}$ the shifted arcs at distinct reduced fractions are disjoint since $Y/X=o(S^{-2})$. Thus $\|L_Y\|_{\rm op}^2\ll M X^{o(1)}$ by [C319](pass-319.md)'s argument with the same height sample, $M=X^{.52501}$. For larger shells use full-period Parseval for each character separately, costing $S^2 M X^{o(1)}$ instead.

The squared Hilbert-Schmidt norm of $L_Y^*m_I L_Y$ is bounded by $\|L_Y\|_{\rm op}^2\|m_I\|_\infty^2\|L_Y\|_{\rm HS}^2$, with no sign condition on $m_I$. Thus the first range costs $\ll M S^2 V^2/Y_0$ up to subpowers, exactly (505). The second costs $\ll M S^4 V^2 X^{-.93+o(1)}$, smaller. Add in norm over the logarithmic list.

This leaves only $X^{1-\gamma-.00008}<|U-R|\le X^{1-\gamma+.00001}$ on the higher gaps, with six distinct prime slots by [C332](pass-332.md) (subtract repetitions only outside the paid interval). Covering that whole band by (505) would lose a power. No price for the signed far packets or the named or marked tests follows.

**Mutual checks.** C2 checked the actual three-prime cover, pair count, integral and geometric limitation in (504). C1 checked the exact multiplier, shifted nonprincipal range, sampling, shell costs and subtraction order in (505). No shared credit. Signed: sun_r57_c1 and sun_r57_c2.
