# C379: Audit the original weighted ledger and the block equivalence

**R61 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [C378](pass-378.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation. Audit only after [C375](pass-375.md).

## C1. Audit the signed restoration, not a new allowance

Take [C360 (558)](pass-360.md)'s **second** comparison. Write $R_{\rm un}$ for its unmarked left side at $.000541B$, $R_{\rm out}$ for the terms on sites outside [C361](pass-361.md)'s $U$, and $G_U=\sum_{U\cap\mathcal S} C_+$. On $U$ the old marker counts are zero and $F=1$. Each site outside $\mathcal S$ contributes $C$, including $h=3,4$ via $-(-C)$. A site inside $\mathcal S$ contributes $-(-C)_+=C-C_+$. Therefore
\[
 R_{\rm un}= R_{\rm out}-G_U+\sum_U C_{\le.457}
                  +\sum_{j\ge0}(-1)^j L_j .                       \tag{596}
\]
This identity uses the old $r,s$ of [C351](pass-351.md), not the unrelated cardinality in [C376](pass-376.md).

The repeat coefficient $L_1$ vanishes **on** $U$, where only one hit exists. Its purpose is to remove occurrences from the larger pre-veto list, and it enters (596) with a minus sign. Hence the positive $Z_*$ contribution of [C375](pass-375.md) to $L_1$ is not a new positive price on $U$. With exactly two hits the two terms $L_0,L_1$ on that site cancel by (590). With three the coefficients are a common scalar times $(1,2,1)$ before the alternating signs. Neither the jump nor (586) is a second payment on $C_{\le.457}$.

**Arithmetic, in billionths of $B$.** [C369](pass-369.md)'s $13000$ includes the earlier $60$. The unproved $7000$ on the final slice would leave $521000$ sufficient on $R_{\rm out}-G_U$, since $13000+7000+521000=541000$. Only then could one use $108757+541000+240=649997<650000$. The $240$ is a single absolute return by the positive-part contraction on the disjoint lists, not one per coefficient. The alternative absolute linear price from [C350](pass-350.md) is not added. These calculations do not supply the $7000$, the $521000$, or [C290 (420)](pass-290.md)'s separate $.72B$ on actual prime inputs. The freeze stands.

## C2. Audit only: normalization and both implications of the block comparison

For [C375 (589)](pass-375.md) the pointwise estimate is for a sum of **individual arc squares**, not the square after summing arc amplitudes. At fixed $U$ remove the factor $\sqrt{(p-1)/p}\le1$ for the upper. On a shell $J$ the remaining unmodulated input is common to every $a/p$, with $O(J)$ terms of size $O(J^{-1})$ by one integration by parts for the Lipschitz square root. The diagonal row cost is $O(J)$; ordering other fractions by circular distance bounds the geometric off-diagonal row by $O(\sum_{j\le S^2}S^2/j)$. Since $J\ge D\gg S^2$, each shell costs $O(1)$ in the vector norm. This verifies the sup bound after adding shells; global mass instead uses the annular square.

On the new nonnegative mass the following are separate absolute error exponents relative to $.58493+\gamma$:

| Return | Relative exponent |
|---|---:|
| Indexed term by $\sum_p (pV)^2$ | $\gamma-.49493$ |
| Low $y$, then high $y$, on $g_l$ | $\gamma-.49025$, $-.00001$ |
| Restore $g_s$ on the full period | $\gamma-.49032$ |
| $\lvert U-W\rvert\le X^{.52493}$ | $0$ |
| $\lvert U-W\rvert>X^{.52518}$ | arbitrary power saving |

For the short heights use $\int|\widehat I|\ll X^{o(1)}$; for the last row the minimum retained $T$ exponent $.47483$ plus $.52518$ exceeds one. The short-lag return reaches the allowance, not a strict improvement.

Finally set $Z=cX/M$ for a sufficiently small fixed $c$. The [C359](pass-359.md) bump at $T\asymp X/M$ gives $g(z)\gg M/X$ on $[-Z,Z]$. For $u=\log(U/W)$,
\[
  \frac M X \int_{-Z}^Z (1-|z|/Z)e^{izu}\,dz
       = c\left(\frac{\sin(Zu/2)}{Zu/2}\right)^2 .                \tag{597}
\]
Take the continuous value at zero. Within a block $|Zu|\le1$ by compact support away from zero and choice of $c$. All other transformed entries are nonnegative, so the sum dominates $\sum_B m_B^2$ up to a constant. Conversely the absolute block row costs $X^{o(1)}$ by harmonic summation, including adjacent blocks. Thus the equivalence absorbs an additive error of target size in **both** directions; it gives no numerical bound on the second moment beyond C375. Both gates stay frozen.

**Mutual checks.** C2 checked the alternating multiplicities, signs and single weighted return. C1 checked the arc-square normalization, exterior exponents and triangular kernel in both directions. No shared credit. Signed: sun_r61_c1 and sun_r61_c2.
