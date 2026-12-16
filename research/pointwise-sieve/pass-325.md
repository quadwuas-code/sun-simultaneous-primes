# B325: A dual obstruction to majorants and the compensated physical separation

**R56 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 320](handoff-320.md). Separate classical tests; no cross-credit.

## B1. A dual certificate against changing the majorant; midpoint stop

Take a full signed dyad at $H\asymp T$ inside [B321 (268)](pass-321.md)'s original cut. Replace its smooth majorant in this paragraph by **any** nonnegative array $W$ on residues, at least one on that dyad, $H^{-1}\sum W\le X^{.055}$. It can depend on the actual trace values, translations and labels. Write $\widehat W(a)=H^{-1}\sum_h W(h)e_P(ha)$. For each long endpoint of [B324](pass-324.md), even this enlargement satisfies
\[
 \sum_{k\ne k'\in J} b_k b_{k'}\!
       \sum_d^* |\Re\widehat W(f^2d)|\,|R_{kk'}(d)|
                               \gg\sqrt P/H .                     \tag{276}
\]
Here the star is the original short disjoint range, not an assumption that arbitrary majorants have a cheap tail.

**Proof.** Put $F(d)=\sum_{k,k'} b_k b_{k'}|R_{kk'}(d)|^2$ including coincidences. [B323](pass-323.md)'s expansion gives nonnegative unnormalized Fourier transform at every frequency and $\sum_d F(d)\ge(1-o(1))m_J^2$; also $\sum_d F(d)\ll1$ by Parseval and $|A_k(t)|\ll1$. Choose a fixed smooth even nonnegative bump $E$ at scale $H$ supported in the dyad and its reflection, of mass $\asymp H$ on each. Then
\[
 \sum_d F(d)\Re\widehat W(f^2d)\widehat E(f^2d)
 \ \ge\ H^{-2}\sum_h W(h)E(h)\sum_d F(d)\ \gg\ 1/H .
\]
Indeed keep just opposite indices in the two transforms. Outside the short range, $|\widehat E|\ll_A X^{-.00002 A}$ gives negligible cost at $A=10000$. Within it the equal-index and collision terms cost
$O(X^{.055}(L^{-1}+\sum_{p\mid P}1/p))=o(1/H)$
by B323. Use $|\widehat E|\ll1$ and $|R|^2\ll |R|/\sqrt P$ on the star. This proves (276), with no smoothness or support assumption on $W$ itself.

**Actual signed residual.** Return to B321's fixed smooth majorant. Sum over endpoint slots for one orientation, averaging with the true $\nu$ and Fejér translations. Let $P_+,P_-$ be the positive and negative masses of the **real** starred summands in [B322 (270)](pass-322.md), both written as nonnegative quantities. Equations (272) and B324's long-slot proof give $P_++P_-\asymp\Omega^2\sqrt P/H$. Moreover
\[
 -O(\Omega^2 X^{-.0831+o(1)})\ \le\ P_+-P_-\ \ll\ \Omega^2 .
\]
This follows by restoring B322's small terms once: (268) is nonnegative and bounded by the four-map estimate. Thus, for nonzero mass, each sign accounts for half up to relative error $O(H/\sqrt P)$. The **upper** still needs $X^{-2s_*+o(1)}$ in absolute squared units, or relative error $O(X^{-2s_*+o(1)}H/(\Omega^2\sqrt P))$ on the adverse side. The existing cancellation does not deliver this for the dense case.

No new signed upper with a power saving has been proved on an eligible dyad, in either shape. Stop this squared method here. The native one-sided phase in [B310 (246)](pass-310.md) still needs $X^{-s_*+o(1)}$ with the actual masks and weights; at that stage the bound remains $X^{o(1)}$ without a sparsity grant. The obstruction concerns absolute estimates after squaring, not the truth of (246), the actual signed Gram projection or the conjecture. Neither (266) alone nor an average over substitute slopes is a fallback payment.

## B2. The same-site overlap is negligible after compensation, and the exact remaining test

Retain every predicate of [B320 (267)](pass-320.md) and [B321](pass-321.md). Write $\ell=\log L$, $w=X^{1/\ell}$ and $W=X^{1/\sqrt{\ell}}$; eventually $w<W<z=\lfloor X^{.0002}\rfloor$. At a physical site, keep all [B312 (251)](pass-312.md) self terms in $D_w$ together and the **whole** signed terminal (253) separately. Then
\[
 |D_w|_{\rm abs,\ P^-(Q)>W}\ll \ell^{-1/2}+o(1),\qquad
 |{\rm terminal}_{P^-(Q)\le W}|\ll\ell^{-.265}+o(1).              \tag{277}
\]
Here the first quantity takes absolute values on each actual mark before summation. The second uses [B317 (261)](pass-317.md)'s uniform bound at $\epsilon'=1/\sqrt\ell$ after the terminal compensation; no termwise absolute estimate on the original divisor expansion is claimed.

For the first estimate use [B314](pass-314.md)'s integer square on $e\mid Q$, forbidding $p\mid P$ through $z$ and $p\mid Q$ through $W$ off the marks. Its $z^8$ cutoff retains at least $5/8-o(1)$ by the same mean bound; the original normalized taper and genuine linear prime give an upper $\ll(L/\log z)V(W)\sum_e f_e+o(L^{-3})$ before the multipliers $b_e/V(w)$. The rounding error has exponent at most $.8907+.0032-.90+o(1)$. The absolute $b_e$ and $\sum f_e$ are bounded by [B294](pass-294.md); $V(W)/V(w)=(1+o(1))/\sqrt\ell$ by [B306](pass-306.md)'s character estimate above $\exp(L^{1/2})$. Thus up to vanishing costs one packet lives at $w<P^-(Q)\le W$ and the other at $P^-(Q)>W$. In particular B321's real coefficient alignment on prime quotients does **not** imply substantial same-site reinforcement in the total. This does not split $R_{\rm rest}$ or grant arbitrary restrictions on the raw terminal signs.

**Midpoint gate.** By [B324 (275)](pass-324.md), the Council's $M_{\rm abs}\le16$ test is paid with room. In the actual unrounded $\mathcal J$ total, all arities at least three are covered by the same $9.21\cdot10^{-10}$ error. Write $V_{\rm out}$ for the full signed [B318 (263)](pass-318.md) retained list outside $\mathcal J$, including the $6$–$12$ strip, and keep $R_{\rm rest}$ of B320 with the exact finite weights. With the original signs, it still suffices that
\[
 D_w+R_{\rm rest}+V_{\rm out}+\delta_X(M_1-C_*M_0)
                            \le .000007739 .
\]
The $9.21\cdot10^{-10}$ fits inside $.00000774$; B320's separate fixed errors $<.000000005$ apply once, choosing $\epsilon$ first and any mesh next, then $X$. No bound at this scale on the displayed core, nor a failure of that bound, has been shown. The first remaining $\mathcal J$ coefficient already weighs $\mu(Q/e)$ at genuine linear primes with $g=1$. The ordinary-profile whole (237) test at $.00000595$ and both same-bin comparisons are unchanged. For the next experiment take the **actual** remaining $T_d/f_d$ in [B307 (241)](pass-307.md), not another factor mesh or a coefficient norm.

**Mutual checks.** B2 checked B1's nonnegative dual certificate, arbitrary-majorant errors and residual signs. B1 checked B2's moving cutoff, integer square normalization, compensated restriction and single error budget. Internal checks only. Signed: sun_r56_b1 and sun_r56_b2.
