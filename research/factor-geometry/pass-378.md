# C378: Independent sieve rounding and square-root multiplier audits

**R61 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [C377](pass-377.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Exact rational replay of both sieve prices

Audit [C372 (582)](pass-372.md) and [C374 (586)](pass-374.md) separately. In the normalization of [C364](pass-364.md) the first ordered incidence costs at most $1.1(.1)^2(.0063)/(7\cdot10^{-8})=990$ before survival and the ramp. The extra mark costs $.0063$, not $.0063/2$. With $\xi=.00006$ and $\eta=.002$ keep [C368](pass-368.md)'s $72$ for $e^{-\gamma_{\rm E}}\delta/\xi^2$ and $1120$ for $(\eta/\xi)^2$. Hence $K=990(.0163)(72)(1120)(.0063)=8198.112384$. Integrating $2v/\eta^2$ on the two support envelopes gives $1834.4475$ and $4476.29$, respectively.

**Outward rounding.** For $t>0$ put $E(t)=(\sum_{j=0}^{160}t^j/j!)^{-1}>e^{-t}$. For $W(t)=2\sum_{j\ge1}t^j/(j\,j!)$ take the first 24 terms and add the 24th times $t/(25-t)$. Integer fraction arithmetic gives uppers $19.253872365$ at $3.2$ and $24.190750724$ at $3.5$. The relative low sandwich is therefore below
\[
 2E(54.346)\big(1+24/(1-8E(73.6))\big)<1.25\cdot10^{-22},
\]
by bounding consecutive dyadic ratios as in C368. Retain the original weaker $10^{-21}$. Recomputing both bounds with these rational operations gives
\[
 \begin{aligned}
 K(1835\cdot10^{-21}+2(.457)E(38.774)/(3.5\eta))
     &<1.552\cdot10^{-11},\\
 4500K(10^{-21}+E(38.809))&<5.16\cdot10^{-10}.                    \tag{594}
 \end{aligned}
\]
The two arguments are $3.5u-24.191$ with $u=17.99,18$. Only the jump used the moving-level integrated gain.

The $1020^2$ ordered arity multiplier in C372 gives less than $1.721\cdot10^{-35}$ per restoration. Completed endpoint errors use uncorrected joint density on the jump and linear density at fixed $c$ on the shoulder, not the band-veto density. These factorial tails and vanishing returns still fit the published prices. No new payment is assigned to the frozen residual.

## C2. Audit only: square roots, cutoff leakage and the mixed error

Replay [C375 (589)](pass-375.md) without assuming $\sqrt\rho$ smooth. With positive Fourier sign, [C342](pass-342.md)'s center at $-a/p$ may be relabeled $a\mapsto p-a$ **only in the full residue sum**. For $b_p$ of [C374](pass-374.md), $D^{-1}$ cancels the periodization factor $D$ and the remaining multiplier on the arc is $(p-1)\rho/p$, not its square. Choose the outer filter $\sigma$ real and even. The summed filter then preserves reality, and it is identically one on the inner supports. Hence, with the first slot conjugated,
\[
 \langle f_p,W T_p^2 f_p\rangle-\langle T_p f,W T_p f\rangle
           =\langle f_p,(WT_p-T_pW)T_p f_p\rangle .                \tag{595}
\]
The complex height and modulation stay in $W$, not in a conjugated weight.

**Band norm.** For every fixed $j$ the $j$th discrete differences of $W$ have absolute sum $\ll_j X(X^{-.5248})^j$. For frequency distance $>\Delta=X^{-.52479}$ from zero this bounds the transform by $O_j(X^{1-.00001j})$, so the cut tail has arbitrarily small operator norm by choosing $j$ sufficiently large. The width $\Delta$ is $o(1/D)$ and $o(1/p)$. Consequently it bridges neither the gap to the omitted part of $f$ nor two distinct $a/p$ arcs.

Let $P_i$ be the projections onto the consecutive arcs of width in $[\Delta,2\Delta]$, counting cyclic neighbors. For the cut convolution $A$ on frequency space, $\|A\|=O(1)$ by the original bounded $W$ and the tail estimate. Replace $T_p$ by its midpoint values $\tau_i$, paying $O(D\Delta)$ in norm by the Lipschitz bound. The $(i,j)$ commutator block is $(\tau_j-\tau_i)P_i A P_j$; only neighbors survive, with differences $O(D\Delta)$. For a fixed cyclic offset the blocks have orthogonal inputs and outputs. Summing the two offsets costs no factor counting arcs.

**Error ledger.** By the actual annular square, $\sum_p\|f_p\|_2^2\ll S^2 V X^{o(1)}$. Thus (595) costs exponent $.47521-\gamma+.060+\gamma=.53521$ in summed amplitude. Its squared integral uses only subpower positive measure. The worst mixed exponent, also valid with an indexed contraction, is bounded by $(1.07042+.58501+.49024)/2=1.072835$, below $1.07501$. Cauchy applies to these error terms, **not** to discard the sign of the main contraction. Gate unchanged.

**Mutual checks.** C2 replayed the two exponents, sandwich and prices with exact rational arithmetic. C1 checked annular support, commutator blocks and both mixed estimates. Frozen audit only. No shared credit. Signed: sun_r61_c1 and sun_r61_c2.
