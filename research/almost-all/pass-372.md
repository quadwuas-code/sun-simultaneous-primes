# A372: Same-prime translated lists and occupied labels on excess blocks

**R61 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [A371](pass-371.md). Separate classical comparisons; no new prescribed start.

## A1. Six marks and two translated prime lists at the same actual $p$

Keep [A371](pass-371.md)'s repaired $s$ lists. Take each six-mark label $j=abcq_iq_lq_r$ allowed by [A365](pass-365.md) in the **middle** bin, with $q_i<q_l<q_r$ any three companions. Use just the small-prime restrictions before completion, including $0<d=v_*+\sum\Delta_i\le B$. For each band prime $p$ form $S_{j,p,0},S_{j,p,b},S_{j,p,c}$ by summing
$$
 \tfrac14 a_k\,1_{jpf\mid x}\,\mathcal U_j(k)
$$
over the original short window and **all primes** $f$ with $Z/(pf)$ in the respective complete intervals of [A342](pass-342.md). Here $\mathcal U_j$ is A365's nonnegative square of radius $e^{dU/8}$ through $e^{dU/16}$ excluding the six marks; $p,f$ exceed this cutoff. The larger lists do not require an occupied $(m,f)$, a rim test or a true completion.

For $i=b,c$,
$$
 \sum_{j,p}|S_{j,p,i}-S_{j,p,0}|=o(M_n). \tag{372.A1}
$$
Indeed $jpf\le R e^{-dU/4}$. [A368](pass-368.md)'s divisor-power count pays the grouped errors even with arbitrary signs per $(j,p)$ by [A280](pass-280.md). The complete mean of the square is independent of $f$ and at most one. At fixed $j,p$ the log-$f$ interval has width $\log a$ and moves by at most $U/4$ at $\log f\ge .008L$. By [A278](pass-278.md) the change in $\sum_f g_f$ is $O(U^2/L^2)$ including endpoint errors. The $j,p$ density sum is bounded by Mertens since all six scaled logs exceed $.0001$, and $G(X^{.24995})\gg L^{-1.90}$ suffices. This is stronger than pooling over $p$ in [A344](pass-344.md).

True successes must pass **every** original test and reconstruct $x/(jpf)=q_{\rm missing}Q$ with the specified primes. They have square one and precisely four representations per lobe before division. Thus (372.A1) survives adaptive choice of deficit primes **on the larger lists**, not removal of failed completions. No negative capacity has been credited.

## A2. The genuine excess must occupy many distinct three-prime labels

Use only [A371 (371.A2)](pass-371.md)'s one partition and its actual injection. On retained blocks put $d_J=A_J-P_J$ and $K_0=\lfloor X^{.31691}\rfloor$. Dropping the blocks with $0<d_J\le K_0$ costs $o(D)$: the sum of their unmatched adverse weights is at most
$$
 O(\#E\,H L^2(M/H_*+1)K_0),\qquad
 .52501-.316959+.31691=.524961<.52497.
$$
The $+1$ covers clipping. Alternatively remove only the first $\min(K_0,(d_J)_+)$ surplus copies on **every** block at that same price, not both prices. In the former convention the retained weighted positive excess is
$$
 \mathscr P=\sum_{J:d_J>K_0} W_J d_J .
$$
Thus $A_*-P^{\rm rem}=\mathscr P-\sum_J W_J(-d_J)_++o(D)$, all sums here on the high-activation blocks. This keeps favorable surplus, not a new adverse-only model.

For each $d_J>K_0$ take just the $d_J$ unmatched adverse copies. Every label $m=q'r't'$ has $Yz<m\le q'Y\le Yz^2$ by [A298](pass-298.md), [A300](pass-300.md). Its ordered primes are forced by factorization. The congruence $n+u^2\equiv0\pmod m$ has at most eight roots including ramification, and at most four high layers can survive at each $u$. Therefore the **occupied** distinct label set $\mathcal M_J$ satisfies
$$
 d_J\le32\sum_{m\in\mathcal M_J}(1+|J|/m),\qquad
 |\mathcal M_J|\gg X^{.103951+1/2200000}.
$$
Here $Y=X^{.104}$, $z=X^{1/2200000}$ and $|J|\le H_*$. This bound requires no terminal profile. The adverse interval still allows $O(Yz^2)$ labels by size alone, a gap of $.000049+1/2200000$ in exponent. Neither many bare labels nor this necessary count estimates $\mathscr P$.

**Mutual checks.** A2 checked A1's six marked primes, adaptive sign pooling, translations and failure mask. A1 checked A2's clipped block exponent, signed surplus, genuine root count and distinct-label gap. Internal checks only. Signed: sun_r61_a1 and sun_r61_a2.
