# C240: Total information on a countable clock and a smaller signed threshold

**R46 Persistent. 55/100 (+0) on every-start prime pairs.** C1 gives a classical sufficient information budget allowing hindsight. C2 uses primitive-ray separation to pay a larger part of the original signed mean. Neither settles individual exceptions.

## C1. A total information budget across countably many choices

Use [C239](pass-239.md)'s fixed countable well-ordered clock, core menu with $[b,b']\le D^{11}$, sector, ceiling and actual fees. As in [C237](pass-237.md), **all** nested record choices after the trivial subgroup may now use hindsight given the tested terminal answer and conditional tape, ending at $\Gamma_b\Gamma_d$. No stopping cuts are required. Here is a classical sufficient test using only reference laws. Write $D(P\Vert Q)=\int\log(dP/dQ)\,dP$ for equal-mass relative entropy, infinite without absolute continuity.

### The test

For $0<\alpha\le\theta$, take $\gamma$ its immediate predecessor, or let $\gamma$ tend up to $\alpha$ at a limit. Set $B=(I,\mathcal H_{\le\gamma},\xi_\alpha)$: all recorded history through $\gamma$ and the chosen next record at $\alpha$ **without** its answer. Compare the all-path reference law of $(B,z)$ to the same marginal on $B$ followed by $w_{A_\gamma}$, after smoothing both phase outputs as in C237 with order $l\le K$. Mix the smoothing with probability $1/l$ of fresh uniform values on the first $l$ circles. Denote the resulting measures by $P_{\alpha,\gamma,l},Q_{\alpha,\gamma,l}$. Along a sequence as in C236, put
$$
 e_\alpha=\liminf_{l\to\infty}\liminf_{\gamma\uparrow\alpha}
 \limsup_{X\to\infty} D(P_{\alpha,\gamma,l}\Vert Q_{\alpha,\gamma,l}).
 \qquad\boxed{\quad\sum_{0<\alpha\le\theta}e_\alpha<\infty
           \ \Longrightarrow\ \lambda\{F_d<\kappa\}=o(1).\quad} \tag{343}
$$
Omit the middle limit for successors. For C239's stopping tests each cost is zero: at fixed $l$ only finitely many words occur, so agreement of their bits gives the same smoothed output on each stopped history. The exceptional mass tends to zero in the indicated order. Both conditional densities are between $1/l$ and $1+(l+1)^l$, so vanishing total variation suffices at this fixed resolution. The budget also permits nonzero costs. For instance one may make a single finite-entropy hindsight choice as in C237. It is not asserted that arbitrary trees meet (343).

### Replace the reference by an observable sampler

Pass to [C238](pass-238.md)'s compact limits, recording the all-path laws on finite subsets of the clock. In the limiting all-path reference $R$, the conditional mutual information of $z$ and $\xi_\alpha$ given the cell data $v$ and the full past is at most $e_\alpha$. Indeed replace $I$ by $v$, which can only reduce relative entropy, and take weak limits at fixed $l,\gamma$. Then let $\gamma$ increase to a limit time, padding omitted history coordinates by constants. The predicted phase law tends to the past-measurable law $w^-$ with moments equal to the eventual earlier moments, by monotone membership; at successors use the previous answer. Finally send $l$ to infinity. Relative entropy is lower semicontinuous at each step: it is the supremum over continuous real $f$ of $\int f\,dP-\int(e^f-1)\,dQ$, by pointwise optimization, truncation and regular approximation, also on a singular part. Hence $e_\alpha$ bounds the entropy against the same history and choice marginal followed by $w^-$. Conditioning first on the past splits this cost into the indicated mutual information plus the nonnegative cost of predicting the phase from the past by $w^-$. This follows by factoring the density ratio through the true conditional phase law.

Construct a law $S$ from the same cell and phase marginal as $R$. Given the past, sample the next record by its conditional law in $R$ given cell and past **only**, independently of any additional phase information. Evaluate the answer on the actual phase. Use C239's admissible fallback. Then
$$
                          D(R\Vert S)\le\sum_\alpha e_\alpha
$$
on cell, phase and entire recorded history. Indeed each added record costs exactly the conditional mutual information above by the density chain rule; the deterministic answer adds nothing. At unions of earlier histories take the supremum of the earlier entropy bounds: every continuous test is uniformly approximated by finite-coordinate tests. This proves the bound by induction and gives $G\le R\ll S$ in the sense of absolute continuity for the marked reference $G$.

Use C239's independent uniforms and history-only posterior for **$S$**. The tested hit history marginal is dominated by a constant times the corresponding marginal of $G$, since C236's projection comparison needs no predictability on the tested side. Thus the appended seeds still reproduce the choices on hits. The augmented $G$ on cell, phase and seed is now absolutely continuous with respect to $\sigma(dv)\nu_v(dz)\,du$, rather than necessarily bounded by it. This suffices: the single **total** disagreement set in C238's countable seed cover has product mass at most $\epsilon$, hence augmented $G$-mass tending to zero. The hit seed marginal is absolutely continuous as well. C239's comparator approximation and image comparison therefore give (343). Uniform budgets for all allowed sequences give the same rowwise result. The positive fraction of starts could still have only semiprime quadratic partners among survivors.

## C2. Pay the primitive split on every remaining dyad

In [C238 (340)](pass-238.md)'s full classical signed setting,
$$
 \boxed{\displaystyle
 \mathcal B_{ff'}\ll X^{.001800+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.00040}}\mathcal B_{ff'}
 \ll X^{.001000+o(1)}.} \tag{344}
$$
This is still a tail estimate at the target exponent. The small-$g$ part, notably $g=1$, remains open.

### Three first-shift ranges

Set $s=R-.00090$, $\Delta=q-.00090$. Use [C205](pass-205.md) if $\Delta\le0$. Otherwise $7\Delta\le.01193+o(1)$, both [C207](pass-207.md) optimized distortion margins through $a=.0175$ exceed $.016$, and $7\Delta/3<.0049$. Testing the first six [C227](pass-227.md) vertices at $.01193$ and independent [C212](pass-212.md) cutoff endpoints gives
$$
 .17036<y<.18543,\qquad Y/(B\sqrt N)\gg X^{.019},\qquad
 B(Y/W)^{1/6}/U\ll X^{-.0250},\qquad \epsilon\ll X^{-.0867}.
$$
Thus use (288)'s reduction. For $\delta>0$ clip the enlarged simplex by [C236](pass-236.md)'s $F=4\delta-2u_0$ and use
$$
\begin{array}{c|c|c|c}
 F & K & \omega &\text{short row}\\ \hline
 F<-.003 & 0 & 0 &\text{none: first line}\\
 -.003\le F<.006 & .00658 & .82j &\text{nonradial}\\
 F\ge .006 & .0065064+.32j+.12F & 1.12j &\text{radial with multiplicity split}.
\end{array}
$$
On the last two ranges take [C237](pass-237.md)'s scaled rectangle with $\kappa=K-\omega$. Throughout these rectangles $\kappa-\omega>.000080$ and $\delta-\kappa>.00138$. In the middle range the nonradial short calculation has C237's nine lower bounds replaced by
$$
 .01477,\ .00941,\ .00413,\ .00017,\ .03913,\ .00412,\ .00521,\ .00017,\ .02375 .
$$
This includes the inverse checks.

### Radial short differences

On the last range take $\alpha=.0032-.40j$ in [C239 (342)](pass-239.md). In C238's radial notation,
$$
 \alpha>.00221,\quad \kappa-\omega-\alpha>.00028,\quad
 h_H-\kappa+\omega>.01409,\quad l-2\delta+K-6j>.04178 .
$$
For $r\le X^\alpha$ keep C238's centered three-grid argument and replace just the angular endpoint. By the same vertex test, including both expressions for $p_s$, we have
$$
 \begin{aligned}
 u_s&>.01448,&v_s&>.00912,&
 2(\kappa-\omega)+3j-\alpha-P_s&>.00309,&v_s-D_s&>.00312,\\
 2l-2h-19j-A_s&>.02418,&.0867-13j-A_s&>.03767,\\
 t_s/2-10.5j-P_s-A_s&>.00655,&t_s-12j+v_s-A_s-h&>.03521,\\
 t_s/2-10.5j+u_s-h&>.01443,&t_s-12j-h&>.04309,&t_s/2-4.5j-h&>.01418 .
 \end{aligned}
$$
For $r>X^\alpha$ apply [C229](pass-229.md)'s constant planar or mixed alternative with $t_H=t_s-2\alpha$. The displacement only decreases since $h_H>\kappa-\omega$. Thus the same minor perturbations suffice. The area and inverse margins are
$$
 4\alpha-P_s>.00109,\qquad
 t_H/2-4.5j-h_H>.01694,\qquad
 \min(l,t_H)-9j-h_H>.02625 .
$$
By (342) these pay the shortened line on its own squared mass. Neither this row nor any inverse cost uses an angular probability saving.

### Long differences and the original measure

Use [C228](pass-228.md)'s disk parameters with $t=t_0-K$. Throughout $u>.01346$, $v>.00810$, $j<.00796$, $l-2\delta-8j>.00139$. On $D_1\le0$ we are on the line, with $t/2-4.5j-4\delta>.00382$. On $D_1>0,D_2\le0$ put $p=\max(0,P)$. Then $2p\le D_1\le2\delta$ and
$$
 \begin{aligned}
 2l-4\delta-16j-2p&>.02523,&.0867-10j-2p&>.02961,\\
 \min(l,t)-9j-2p-4\delta&>.00017,&t/2-4.5j+v-4\delta&>.01193 .
 \end{aligned}
$$
In the last bound retain C238's second mask on the first error in (305). This pays [C234](pass-234.md)'s centered two-grid test.

For $D_2>0$ we are in the last first-shift range. Use C238's length split with $\eta=.00052$. In the order of its thirteen long three-grid margins, clipping each range separately by $D_1,D_2$ as needed and testing all branches of the maxima, lower bounds are
$$
 .00268,\ .00775,\ .01071,\ .000044,\ .01413,\ .00876,\ .04001,\
 .04543,\ .000034,\ .02807,\ .00467,\ .03511,\ .01193 .
$$
For example the untolled origin gives $P=.017145$, $p=.015585$, $A'=.031170$ and $A_{\rm inv}=.029610$; the fourth and ninth margins are $.000045,.000035$. Thus every part of the normalized fourth power costs $X^{-4\delta+o(1)}$.

Take fourth roots and restore $O(m^2)$ support and $X^{o(1)}m^{-1/2}$ amplitude. Average after C212's fixed-first-shift square root. Apply [C206](pass-206.md)'s weighted Cauchy **after** the signed complete-root square with C205's exact shared-prime convolutions. Summing $X^{.001800+o(1)}g^{-3}$ on the indicated tail proves (344). Before the shared-prime gain the single-lift calculation and [C230](pass-230.md)'s repeated-root factor give a local smooth-operator failure count $\ll X^{.001780+o(1)}$ per interval of length $X/\Lambda$ per remaining dyad. These are not Sun exceptions.

**Mutual checks.** C2 checked smoothing, the limiting information inequality, countable chain rule and posterior comparison. C1 independently checked the multiplicity split, centered shifts, all clipped margins and signed restoration. Internal only. Signed: sun_r46_c1 and sun_r46_c2. No pass 241 by this cohort.
