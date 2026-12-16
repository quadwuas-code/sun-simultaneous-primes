# C353: The joint signed union and the true separated side pairs

**R59 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [C352](pass-352.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Restore all overlap and cutoff terms on the combined marker union

Keep [C351 (540)](pass-351.md)'s full $\mathcal I$ and the true $t=r+s$. Uniformly eventually
\[
 |\Sigma_t|<.00003691 B,\qquad
 \left|\sum_{\mathcal I:r=0,s>0}FC\right|<.00005061 B.              \tag{544}
\]
The first sum includes both sides; the second subtracts the **original unconditioned** $\Sigma_r$, not a recomputed linear estimate with $s$ forbidden. These are bounds on signed sums, not on unsigned site masses.

**Restore the sixth and higher occurrences.** In [C352](pass-352.md)'s $S_t^0$ the exact adjustment on a specified quintuple has magnitude $(t-5)/t\le(t-5)/6$ for $t\ge6$. Force each possible sixth prime, dividing by six. Before detector overlaps the six choices of the last mark recover the unordered six-prime majorant on the joint bands. For $j=4,5,6$, write $K'_j$ for [C347](pass-347.md)'s divisor density bound with the actual new harmonic mass. Here use **(540)**, not (542)'s looser crossing envelope: $.004891<1.25(.003914)$, so $K'_j\le1.25^j K_j$ in the limiting upper. All new primes exceed $X^\beta$, occupy one side and have logs $\le.002$. With the two placements relative to the divisor, the old monomial cost $5.96$, integral bound $.000256$ and [C350](pass-350.md)'s radius $.000395$ dual multiplier, the adjustment therefore costs at most
\[
 1.25^6(.00066)(1.08)(2)(5.96)(.000256)<.000008298
\]
in relative limsup. The divisor remains in $[.48,.501]$ after splitting; rounding costs exponent at most $.52220+.002+.00079=.52499$.

**Return to $C$.** Use [C348 (534)](pass-348.md) on the full list with $t$ in place of $r$. For each fixed old monomial and quadruple both placements of the designated fifth prime still use the same side event. At $v\ge b_{E_4}$ the signed multiplier is $-4/t$; below this edge keep the restriction until after rounding. The two square exponents are at most $.011+.008+2\beta+.501+.001$ and $.52499$ as before. The [C349](pass-349.md) rational upper uses only $\beta<x_p\le.002$ on the **new** primes, with the old weights, centered bump and $q$ measure unchanged. Replaying the ceiling sum gave the same two integers:

```
7365867169372167795159275750927210274551
1496449131368646111900149936791267076409073
```
For reproducibility, form $z$ in units $10^{-11}$ (bin width $1953125$ units, $\beta=199218750$ units), and round the minimum of the three rational bounds only after taking that minimum. Thus in relative limsup the boundary costs at most
\[
 1.02(1285)1.25^4(7.366\cdot10^{-9})
 +1.08(1.01)1.25^5(1.497\cdot10^{-6})<.000028555 .
\]
Adding (542)'s $.000000047$ and the sixth-prime adjustment proves the first part of (544); [C350 (538)](pass-350.md) proves the second. The actual favorable $\mathcal H$ export still has to be priced, and $\Sigma_t$ is not an additional credit on top of $\Sigma_r$.

## C2. Count genuine pairs in each CRT dyad class aggregate

Use the same fixed $\mathcal P$ as in [C350 (539)](pass-350.md), $D_0$ from [C352 (543)](pass-352.md), $L=\log X$, $N=X^{1/3}$. Call a pair $(U,R)$ admissible on one side if it obeys the **entire within-side** part of $\mathcal D$, including the original [C349](pass-349.md) distances. For each prime $S/2<p\le S$ the number of such ordered product pairs with
\[
        0<|U-R|\le D_0,\qquad p\mid U-R
       \quad\text{is}\quad \gg X D_0/(pL^6).                         \tag{545}
\]
This does not require uniformity of the products in individual classes.

Indeed each full fixed positive-length slot dyad has $\gg N/L$ primes by the prime number theorem. The forbidden prime degree **inside one triple** is $O(X^{.075+o(1)})$, including ties and common $\mathcal P$-neighbors (the latter have degree at most $X^{.0375+o(1)}$ by two steps). Thus at most $O(N^2 X^{.075+o(1)})$ triples are removed, leaving $\gg X/L^3$ different products since multiplicity is bounded. Partition the products into intervals of length $D_0$, each split into classes modulo $p$. The sum of squared populations over the $O(Xp/D_0)$ bins gives the lower in (545) by Cauchy before the remaining cuts. Equality costs $O(X)$, negligible since $D_0/p\gg X^{.47976}$.

For each fixed $U$ a remaining forbidden prime $b\mid R$ has $O(X^{.040+o(1)})$ possible values in total by the cross-triple degree within one side. Since $b\asymp N$ differs from $p$, the actual congruences $R\equiv U\bmod p$, $R\equiv0\bmod b$ cost $O(1+D_0/(pb))$ integers for each $b$. This removes $o(D_0/(p L^6))$ per $U$. The counts use the original products without assigning a density to the remaining slots. The second pair, the outer cuts and cross-side separations are still needed.

**Mutual checks.** C2 checked C1's exact sixth-prime adjustment, two divisor placements, exponent margins and signed union. C1 checked C2's genuine dyad mass, all within-side exclusions and uniform CRT count. No shared credit. Signed: sun_r59_c1 and sun_r59_c2.
