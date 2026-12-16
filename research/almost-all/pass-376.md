# A376: Genuine success weights and the order of contraction

**R61 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [A375](pass-375.md). Separate classical comparisons; no new prescribed start. Audit only after both gate freezes.

## A1. Audit of the exact successful weights

The [A375](pass-375.md) gate stays frozen. Fix one surviving middle site of [A371](pass-371.md), using its physical $s$. By [A335](pass-335.md) every companion exceeds $Y$, whereas $Y\ge ac$ on [A342](pass-342.md). Hence $abc$ is forced even with a companion removed. The true factorization is squarefree; each of the four choices of omitted companion fixes a **different** six-prime label. Its missing pair has just one possible order, since the companion is below $E$ and $Q>Z$. Both survive [A373](pass-373.md)'s square, whose off-mark indicators all vanish there, so the normalized square is exactly one. Conversely a survivor with wrong remaining factors or failing **any** original flag is not a success.

The four weights $a_k/4$ sum to $a_k$ per selected lobe. If $c<ab$ the overlap is $[c,ab)$ in $y$, giving eight negative quarters there and four at $ab$ if still in the second lobe. If $c\ge ab$ there is no overlap. No point with $y=Y$ enters, even when $Y=ac$. Thus, before any denominator substitution,
$$
 P_{2,p}=S_{0,p}r_{0,p},\qquad
 N_{{\rm all},p}=S_{b,p}r_{b,p}+S_{c,p}r_{c,p}+N_{{\rm end},p}.
$$
These identities concern repaired signs only. The absolute strip cost does not allow an inferred success on a changed copy. The two end-bin **positive** prices consumed no negative copy.

## A2. Audit the order of operations in the block identity

The masks in [A371](pass-371.md) are unary **only after** [A361](pass-361.md)'s return to the full anchor sum. For an actual row extend the original anchor sequence by zero outside its domain. Write $B_{Il}=1_{l\in I}$ for every original active window, including those crossing an endpoint. Then
$$
 T=R^{-1}B^{\mathsf T}\operatorname{diag}((BA)_I^{-1})B,
 \qquad TA=R^{-1}B^{\mathsf T}\mathbf1.
$$
No zero denominator occurs. Empty activation gives the zero vector. Restricting $A$ to high layers first would **not** justify the second identity. Short, sparse, large-common-prime and duplicate-start costs remain exactly [A329](pass-329.md)–[A330](pass-330.md)'s single bills as returned in A361; the least exponent saving there is $.00004075$. [A353](pass-353.md)'s site deletion is not inverted.

A matched old pair can straddle a new block boundary. It has already left both lists at the **old** mismatch price, so neither endpoint enters a new block count. Use [A365](pass-365.md)–[A367](pass-367.md)'s vertex cuts on the specified old residuals only; in particular A366's neighbor test is not extended from $B_H$ to $H_*$. With one sign on each remaining copy, a block contributes
$$
 \sum_{i\in J}\sigma_i W_i
 = W_J\big((d_J)_+-(-d_J)_+\big)
      +\sum_{i\in J}\sigma_i(W_i-W_J).
$$
The variation is bounded by $O(L^2 H_*/R+L H_*/M)$ per copy, with $F$ extended by the same window count, not by clipping its denominator. Bounded layers and both lag orientations give A371's single $o(D)$ error. No full-graph deficiency conclusion follows.

**Mutual checks.** A2 checked A1's forced small triple, omitted companion, half-open overlap and unspent negative copies. A1 checked A2's anchor matrix, restored pair costs, physical boundaries and single mismatch return. Internal checks only. Signed: sun_r61_a1 and sun_r61_a2.
