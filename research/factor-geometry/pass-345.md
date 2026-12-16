# C345: Native triple checkpoint and actual inner-product overlaps

**R58 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [C344](pass-344.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Checkpoint met: the native triple price and the next signed identity

The [Council 340](handoff-340.md) test was $V_3<10^{-6}B$, not a third factorial count. On each actual row [C342 (522)](pass-342.md) gave $e^{-50}B$ before the cuts, and [C343 (524)](pass-343.md) returned the exact signs at cost below $2.1\cdot10^{-8}B$ **in total**. In particular the first excess used $.0069$, not $.0089$; its rounding exponent was $.515980625$, the finished exponent $.5249$ and the forced high-arity return $.52498$, all below $.52501$. [C344 (526)](pass-344.md) separately bounds the entire cubic polynomial by $3.1\cdot10^{-9}B$. Do not add those two alternative charges.

Thus [C341 (520)](pass-341.md) leaves the **actual opposite sign** on $r>0$, not an unsigned tail. Set $H_2=D,\ H_3=A+D,\ H_4=H_5=F$ and use the original $r$ without weighting any new prime. On every $r>0$ row,
\[
 -U_4C=\sum_{j=2}^5(-1)^{j+1}\binom rj H_j C-\binom{r-1}5 FC .          \tag{528}
\]
Indeed subtract $P_3$ from the degree-five expansion of $1_{r>0}F$ with its signed remainder. In particular the quintuple and remainder together assign **$5/r$** to every designated set of five new primes on $r\ge5$. This matters for actual overlap errors. More precisely, if the same auxiliary $C'$ is substituted in those two terms for one selected quintuple and one monomial of $F$, the return costs at most one copy of its absolute coefficient times $|C-C'|$. On that substitution the subtracted remainder has multiplier $(r-5)/r\le(r-5)/6$ for $r\ge6$. It can therefore be priced by also forcing each possible sixth prime with factor $1/6$, retaining possible detector overlaps.

**Proposed test, not a payment.** For each monomial remove its forced primes from a detector divisor first and keep all their finite differences. Try a smooth upper log cutoff on the remaining divisor adapted to the forced product. This would need a new signed completion, an actual upper on the lost boundary, and the six-mark estimate; the unmodified (522) does not pay these higher degrees. The target remains $-\sum U_4 C\le.00005 B$ or a rigorous sublist with the rest explicit. Neither the remaining terms in (518), including favorable credits, nor the independent $.72B$ complement is paid.

## C2. Checkpoint met: pay the actual common prime of the two inner products

Use exactly $D_m$ of [C343 (525)](pass-343.md), with the two [C342](pass-342.md) signed subtractions $\mathfrak c^\circ(U-R)$ and $\mathfrak c^\circ(W-T)$, and **no** termwise absolute values on those products. Sum over all squarefree $m>1$ made of at most three slot primes. Then
\[
 \sum_m |D_m|\ll X^{.58493+\gamma+o(1)},\qquad
 D_1 = D_{(R,T)=1}+O(X^{.58493+\gamma+o(1)}).                         \tag{529}
\]
The subscript on the right means expand $D_1$ and keep only coprime $R,T$ in the original ordered sums.

**Actual outer return.** In (525) the full square for $m$ uses [C344 (527)](pass-344.md)'s $H_{1,m}$. Summing these squares before integrating gives exponent $.120+2\gamma-1/3<.768$, since $|t-t'|\le2X^{.4752}$ on the true support, and integration costs only $X^{o(1)}$. The sum of the absolute differences in (525) therefore proves the first assertion. The exact common-factor contribution is $-\sum_{m>1}\mu(m)D_m$ by Möbius inversion. This proves the second, including every multiple match with its correct coefficient.

**Physical overlap.** Cut each inner difference at $X^{1-\gamma+.00001}$. Either omitted tail contributes $O_A(X^{4+.120-.00001A})$ even summed in absolute value over the marked products and all four integer variables, up to subpower losses: $c$ is Schwartz, each CRT factor costs at most $O(S^2)$, $G\ll X^{o(1)}$, multiplicities are bounded and each tuple has at most eight possible common divisors. Taking $A$ arbitrarily large is legitimate. Two common primes of $R,T$ would now divide $R-T$, whose magnitude is $\le X^{.52518}+2X^{1-\gamma+.00001}=o(N^2)$. Equality $R=T$ contradicts the lower edge $|U-W|>X^{.52493}$. Thus the only surviving physical overlap is one common prime; (529) pays it without guessing a density.

This meets the [Council 340](handoff-340.md) arithmetic checkpoint, not the strip: $D_{(R,T)=1}\ll_{\rm upper}X^{.58493+\gamma+o(1)}$ is still open. Nor does (529) bound [C340 (519)](pass-340.md)'s different signed far rectangles at $.03477$ or the weaker $.03984$. Next test genuinely different but nearby prime labels in this same outer band.

**Mutual checks.** C2 checked the three numerical margins, signs and quintuple correction in (528). C1 checked the whole-to-outer price, Möbius coefficients and absolute tails in (529). No shared credit. Signed: sun_r58_c1 and sun_r58_c2.
