# A357: True endpoint annuli and the separated signed prefix square

**R59 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [A356](pass-356.md). Separate classical tests; no new prescribed start.

## A1. Localize the remaining signed transform to true endpoint annuli

Use only [A356](pass-356.md)'s $4/U<t\le T'_n$ in [A355 (355.1)](pass-355.md). Keep three separate copies per actual site with $\beta=0,b_*,c_*$ and its original $\sigma_\beta$. Write
$$
 x=s-\beta,\qquad d=\min(|x|,|x-a_*|),\qquad
 \mathcal I_{k,\beta}=(4/U,T'_n]\cap[1/(J^2a_*),J^2/d].
$$
In this integral retain **only**
$$
 (J^2\Xi_n)^{-1}<d\le J^2a_*,\qquad t\in\mathcal I_{k,\beta}.        \tag{357.1}
$$
The cost is $O(M_n/J)$, summing the absolute errors of the individual signed pair integrals with their true weights. If the original interval is empty there is nothing to do.

Indeed each sine integral with the original bump is bounded by an absolute constant as in A356. The near-endpoint sites cost $O(M_n/J)$ by (353.1), summed over the six translations; cap the radius at $U$ if needed. For the far ones, on any interval within the retained heights the difference of the two sine integrals is bounded by $O(a_*/d)$. To see this differentiate with respect to the phase position $z$ between $x-a_*$ and $x$: the integral of $\cos(tz)$ against the monotone bump multiplier is $O(1/|z|)$ by partial integration. This path avoids zero since $d>J^2a_*$. Finally the deleted low heights cost $O(J^{-2})$ per pair by the Lipschitz bound $ta_*$ on the sine difference; the deleted upper heights have the same cost by A356 at both endpoints. The true $O(JM_n)$ mass in (353.1) gives the claim. In particular no paid endpoint deletion assumes any sign on an unmarked site. The joint sum on (357.1) is open.

## A2. Price all close or contacting pairs in the retained signed prefixes

Index each [A355](pass-355.md) retained jump by $\iota=(n,h,l,\varepsilon,v)$, $\omega_\iota=A_l w_h L_l\delta_v$. Thus $\Omega_0=\sum\omega_\iota\ll\#E\,H M L^2/R$. On this same prefix let $S_\iota$ be the true units left by [A356](pass-356.md), with $\sigma=1$ for adverse and $-1$ for favorable, and $m_\iota=\sum_{i\in S_\iota}\sigma_i$. Since A356 changes each $d_v$ by at most $R X^{-.000050+o(1)}=o(b_{nh})$, $m_\iota$ retains its sign and $|m_\iota|\ge b_{nh}/2$.

In the ordered square of $S_\iota$ discard pairs at offset distance at most $R X^{-.00010}$ or having any [A356](pass-356.md) contact across their two ten-prime lists with $\eta=X^{-.00010}$. Write $P_\iota$ for the sum of $\sigma_i\sigma_j$ over the remaining ordered pairs. This is **within the same anchor, side and jump**, with no changes to the mask or flag tests. We obtain
$$
 \mathscr U=\sum_\iota \omega_\iota P_\iota/m_\iota+o(D). \tag{357.A2}
$$
Indeed each unit has only $O(R X^{-.00010+o(1)})$ discarded partners by the uniform fixed-prime estimate and bounded multiplicity. This includes all diagonals. Hence $|P_\iota-m_\iota^2|\ll R^2 X^{-.00010+o(1)}$ even with both orders. Dividing by the **actual signed** $m_\iota$ costs at most $O(R X^{-.00006+o(1)})$ in the difference from $m_\iota$. Multiply by $\Omega_0$ and use [A271](pass-271.md). No independence is gained by deleting these pairs: the denominator still knows every genuine sign. The separated signed test remains open.

**Mutual checks.** A2 checked A1's translated annuli, differenced sine integral and sitewise height cuts. A1 checked A2's unchanged jump mask, pair degrees, signed denominator and aggregate error. Internal checks only. Signed: sun_r59_a1 and sun_r59_a2.
