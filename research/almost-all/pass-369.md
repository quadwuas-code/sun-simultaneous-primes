# A369: Reconstruction of the exact signs and the surviving disjoint counts

**R60 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [A368](pass-368.md). Separate classical comparisons; no new prescribed start.

## A1. Audit the signed inverse reconstruction, including negative representatives

Fix a surviving site on [A361](pass-361.md)'s physical square aperture. Take either normalized representation $Q=u^2+v^2$, $u>|v|>0$. Direct division gives
$$
 c_0=\frac{uk+v a_0}{Q},\qquad d_0=\frac{u a_0-vk}{Q}.
$$
The first numerator vanishes modulo $Q$ exactly when $k\equiv-v a_0/u\bmod Q$; the second then vanishes too since $u$ is a unit and $Q=u^2+v^2$. The roots for $v$ and $-v$ are opposite, distinct because $Q\nmid 2v a_0$, and only one can lie in $(H_s/2,H_s]$. For that orientation $c_0$ is the **signed** representative of $a_0/v\bmod u$ of absolute value $<u/2$ by [A362](pass-362.md). Replacing it by the least nonnegative residue without recentering can change $k$ by $Q$. Conversely, a nonzero centered candidate still has to recover the selected offset and $c_0^2+d_0^2=mfp$ with all genuine flags. The extra congruence modulo $Q$ above is an identity after reconstruction, not another saving.

For the three bins $E_1=\{A\le.0001\}$, $E_2=\{.0001<A<.02\}$, $E_3=\{A\ge.02\}$ let $P_i,N_i$ use [A361](pass-361.md)'s positive and two negative intervals in $Q$ on $g<G_*$, with weights $a_k$ and negative overlap counted twice. The original signed sum equals
$$
 (P_2-N_2)+(P_1+P_3)-(N_1+N_3)+o(M_n).
$$
The error is the single union of A361's endpoint changes and [A363](pass-363.md)'s gcd tail, bounded absolutely. Thus [A365](pass-365.md)'s rounded ledger uses $.00970+.000077+.000022=.009799$ only **if** the middle test holds. The end bins might even be empty; the cutoffs are not progress fractions or observed weights. No additional credit for A364 and no relaxation of the failed gate.

## A2. Remove short shifts and near ratios in the actual collision certificate

Only in [A368 (368.A2)](pass-368.md), replace $J_t$ by the following subcount $J_t^\circ$ at cost $o(D)$. Put $K_*=X^{.00329}$. Require $|u_i-u_j|>bt K_*$ and, in either order, **exclude** the existence of
$$
 P\mid D_i,\quad Q\mid D_j,\quad 1<Q<P,\quad 1\le d<Q,\quad d,e\in\mathbb Z,
 \qquad d\,|dP-eQ|\le K_* .
$$
This does not delete any vertex from [A367](pass-367.md)'s original signed remainder.

For the shift cut there are at most two classes modulo $bt$ in the fixed base cell at that $t$, hence $O(1+K_*)$ neighbors per copy. For the second cut fix the larger-divisor copy and $P$. The integer $r=dP-eQ$ is nonzero by coprimality. Thus $d\le K_*$ and $0<|r|\le K_*/d$ give $K_*X^{o(1)}$ possibilities; each $Q$ divides $dP-r\ne0$ of polynomial size since $|r|<Q<P$. It has $X^{o(1)}$ choices by the divisor bound.

Each such $Q$ exceeds $X^{.090}$ and is squarefree and coprime to $bt$ by [A367](pass-367.md). The second offset must satisfy $\Psi(u_j)\equiv0\bmod Q$ in addition to its actual classes modulo $bt$. CRT gives at most $2\cdot6^{\omega(Q)}(1+B_H/(btQ))=O(1)$ candidates since $btQ\gg X^{.374804}$. This bounds partners only when the larger divisor is fixed. Both orientations and bounded divisor choices therefore lose at most $U K_*X^{o(1)}$ ordered pairs per base cell in total.

After A368's normalization this costs at most $X^{.104+.00329+o(1)}$ per cell. Across cells the exponent beyond $\#E\,H$ is below $.524961$, hence the claim by [A271](pass-271.md). The longer separated pairs, the off-profile adverse list and the signed return remain open.

**Mutual checks.** A2 checked A1's signed representative, conjugate and disjoint price ledger. A1 checked A2's shift scale, mixed divisor orientation, CRT multiplicity and normalization. Internal checks only. Signed: sun_r60_a1 and sun_r60_a2.
