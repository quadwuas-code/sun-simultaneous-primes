# C352: Joint marked completion and a positive original subcap

**R59 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [C351](pass-351.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Joint linear and quadratic completion through the arity return

On **all** $\mathcal I$ replace $r$ by [C351](pass-351.md)'s $t$ in [C344](pass-344.md)'s $P_3$ and [C345 (528)](pass-345.md). Keep the original old-tag polynomials $A,D,F$. Let $S_t^0$ use the sum over $j=2,3,4,5$ of (528) with [C346](pass-346.md)'s $C'_E$ in every monomial but **before** changing the quintuple coefficient from one to $5/t$. Then uniformly eventually
\[
 |\sum_{\mathcal I}P_3(t) C|<4\cdot10^{-9}B,\qquad
 |S_t^0|<4.3\cdot10^{-8} B.                                        \tag{542}
\]
Neither term is the whole $\Sigma_t$. In particular the $\mathcal R_0$ support shortcut for linear markers is not used.

**Cubic.** Put $b_0=.004893$, $w=1.44$. By (540) the limiting prescribed masses in degrees one to three are at most $b_0,b_0^2/2+2b_0w,b_0^3/6+b_0^2w+b_0w^2$. Use ceilings $.004893,.014104,.010181$ in [C344 (526)](pass-344.md). Each multiplied by $2^j$ stays below one. The exponent $.006$ for prescribed products, $.0069$ first-excess test and $.52498$ high-arity rounding are unchanged. In its displayed tail formula the respective upper prices in billionths are $.134,1.141,2.440$; the other crossing terms are $<3e^{-50}$ in total and the remaining returns negligible.

**Two stages.** At $j=2,3$ and $j=4,5$ the respective masses now fit
\[
 b_0^2 w^2/2+b_0^3(2w+w^2)/6<.000025,\qquad
 (b_0^4/24+b_0^5/120)(1+w)^2<1.424\cdot10^{-10}.
\]
A choice of side at a selected prime is exclusive even in the enlarged pre-cut sum, and the omitted forced Euler factors and finite differences still use that same prime. Thus the two finished exponents are still $\le.52497$, with support $[.484,.501]$ since $\sigma\le.014$. In (530) the first crossing costs at most $.000025e^{66.3-72.8}+1.424\cdot10^{-10}e^{66.3-64.44}<3.86\cdot10^{-8}$ in relative limsup. The tiny crossing still fits $e^{-80}$ since the prescribed mass is below one with at most seven Fourier factors. In [C347](pass-347.md)'s arity return use $.0000251$ instead of $.0000171$, giving $<3.56\cdot10^{-9}$ with the same $.525$ rounding. All monomials have a new prime, excluding the two-prime and high least-prime endpoints. The bounded-arity exceptional returns cost $o(B)$. This proves (542); the sixth prime, boundaries and favorable export are next.

## C2. A fixed subcap of the original height kernel is positive

Use exactly [C351 (541)](pass-351.md)'s full left slot dyads and [C343](pass-343.md)'s $G$. There are fixed $c_0,c'_0>0$ and constants bounded away from zero such that
\[
 c(d)\gg 1\quad (|d|\le D_0=c_0 X/V),\qquad
 G(U,W)\gg1\quad (|U-W|\le H_0=c'_0 M).                            \tag{543}
\]
In the first assertion $c$ is real: [Council 330](handoff-330.md)'s fixed nonnegative even smooth majorant $\rho$ has positive integral. Apply continuity of $\widehat\rho$ at zero. This uses the same $V=X^\gamma$ as in (539).

For the second, write $v=\log(U/W)$ and $g(y)=\int\psi(s)\exp(iys)\,ds$, with [C267](pass-267.md)'s fixed height bump. The unsquared kernel is
\[
 \sum_{X^{.47483}<T<X^{.47515}}\min(MT/X,1)\,g(Tv)
\]
over the retained dyads of [C317](pass-317.md). Pick $\eta>0$ so $g(y)\ge g(0)/2>0$ on $|y|\le\eta$. The entire possible negative tail $T|v|>\eta$ costs $O_\eta(1)$ by Schwartz decay and geometric spacing, uniformly even as $v$ tends to zero. Fix $K$ so large that $K g(0)/2$ exceeds this bound by one. The first $K$ dyads starting at or just above $X/M$ are all retained eventually since $X/M=X^{.47499+o(1)}$. On $|U-W|\le c'_0M$ we have $|v|\ll c'_0M/X$, so choose $c'_0$ small enough for those $K$ dyads to have $|Tv|\le\eta$. Each has full multiplier one, proving (543) after squaring. No height measure has been changed.

The strict lower lag $|U-W|>X^{.52493}$ is still required in (539). There is room since $H_0/X^{.52493}\to\infty$, but a genuine separated product count is still needed.

**Mutual checks.** C2 checked C1's joint degree masses, arity and crossing constants and full-list scope. C1 checked C2's original dyad range, fixed positive subcap and uniform tail bound. No shared credit. Signed: sun_r59_c1 and sun_r59_c2.
