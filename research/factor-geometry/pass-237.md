# C237: Hindsight with bounded information and shorter first displacements

**R46 Persistent. 55/100 (+0) on every-start prime pairs.** C1 replaces a jump count by a reference information test. C2 pays the assigned signed tail in its original measure. Both are classical; neither proves a pair for every start.

## C1. What can be chosen in hindsight?

Use [C236](pass-236.md)'s setup, menus, projected densities, terminal ceiling, sector and actual fees. Allow a fixed number $a\ge1$ of nested subgroup records
$$
              A_0=1\subseteq A_1\subseteq\cdots\subseteq A_a
                =\Gamma_b\Gamma_d
$$
from its cell family. Given a row-band, cell, tested terminal answer at $d$ and [C234](pass-234.md)'s conditional tape, choose the core and the entire chain **even in hindsight**. They must be fixed by these data; independent extra randomization is allowed. As before, mark $F_d<\kappa$. We give a classical sufficient condition for vanishing marked debit with no cap on (335). It is not automatic.

### Test only the information available before each answer

Use the reference sampling of row-band, cell, tape and simulated leaf. Let $H_j$ be the history of records and their phase laws through $A_j$ as in C214, and $\xi_{j+1}$ the next record (not its answer). Write $B_j=(I,H_j,\xi_{j+1})$. Take **all paths**, not only marks. For each $j<a$ compare two finite measures on $(B_j,\widetilde z)$:
* $P_j$: the true reference joint law, smoothing the first $K$ bare phases independently by multiplicative noise of density
$$
              (K+1)^{-1}|1+u+\cdots+u^K|^2
$$
against uniform circle measure and padding with ones afterwards;
* $Q_j$: the same marginal on $B_j$, but draw phases afresh from $w_{A_j}$ and smooth them in the same way.

The predicted law has positive density almost everywhere on the first $K$ circles, even for an atomic phase law. Put $L_j=dP_j/dQ_j$. Along any sequence $X,K\to\infty$, $\kappa\downarrow0$,
$$
 \boxed{\quad \lim_{T\to\infty}\limsup P_j\{L_j>T\}=0
 \quad\text{for every }j<a\quad\Longrightarrow\quad
                     \lambda\{F_d<\kappa\}=o(1).\quad} \tag{337}
$$
For example, a bounded integral of $L_j\log L_j$ against $Q_j$ suffices by $x\log x\ge-1/e$. In C236's stopped construction including overflow padding the two smoothed laws agree by the exact bounded-word identity: the noise kernels use only those words. There use the conclusion on the selected paths as in C236, not on overflow paths lacking the required final subgroup. A different example is a single hindsight choice of final subgroup, if its record has bounded conditional entropy given the cell. Indeed a record of conditional probability $p>0$ costs likelihood ratio at most $1/p$ under the independent phase law, so the log cost averages at most the entropy, even after smoothing.

### Why no last conditional law is needed

Use [C214](pass-214.md)'s compact cell data $v$, including the unmarked prefix measures (meaning all paths) and the cell coefficients. Take joint weak limits along a violating sequence, with the selected reference law $G$ obtained by restricting to marks. In the information test replace $I$ by $v$ after sampling. Each fixed coordinate's noise tends to one in probability by its first moment. Hence the limiting $P_j$ is the true all-path law of $(v,H_j,\xi_{j+1},z)$ and the limiting $Q_j$ uses the same history and next-record marginal followed by $w_{A_j}$. For every continuous test in $[0,1]$, the first integral is bounded by $T$ times the second plus the limsup tail in (337). By regularity this holds for event probabilities too. Consequently
$$
             G_{v,H_j,\xi_{j+1},z}\ll_{\rm ac} Q_j
$$
in the limit, where the notation means absolute continuity, **not** a bounded density.

The common prime domination, terminal zero support and observable comparator comparison of C236 hold as before. Indeed a selected chain's answers are determined by the final projection given the chain, and the choices still cost only the tested answer and the conditional tape. The reference main term is recovered on leaf, tape and projected phases by C234. No predictability of the tested chain is used in these comparisons. In particular the hit history marginal is dominated by a constant times the corresponding marginal of $G$.

Start [C215](pass-215.md)'s bottom-up covers at $j=a-1$: the terminal evaluation is already fixed by the last record and phase, so there is **no separate terminal rule**. For each fixed suffix of indices choose the tolerance in its $L^1(w_{A_j})$ cover small enough that a disagreement of this $Q_j$-mass or less has $G$-mass below $\epsilon 2^{-\sum i_{\rm suffix}}$, using the absolute continuity just proved. This is legitimate before assigning the current index: drop the suffix-assignment restriction as in C215 and choose the first successful index from the history and next record. The union of these disjoint current choices costs at most the tolerance under $Q_j$. Summing over suffixes, then over levels, costs at most $a\epsilon$ under $G$. Each complete comparator has prime-null zero set; its image comparison on the assigned piece now bounds the hit mass by $O(a\epsilon)$. Send $\epsilon$ to zero. The usual rowwise conclusion requires uniform tails for the allowed simultaneous choices. The surviving quadratic partners could all be semiprimes.

## C2. Spend surplus lattice sites on shorter displacements

In [C235 (334)](pass-235.md)'s full classical signed setting,
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{.001860+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.00043}}\mathcal B_{ff'}\ll X^{.001000+o(1)}.} \tag{338}
$$
This meets the council test but leaves smaller common divisors, including $g=1$, unpaid at the target. By [C230](pass-230.md) the local smooth-operator failure count becomes $\ll X^{.001840+o(1)}$ per interval of length $X/\Lambda$ per remaining dyad, not a count of Sun exceptions.

### The new first split

Use [C236](pass-236.md)'s $s,\Delta,F$ and simplex. Use [C205](pass-205.md) if $\Delta\le0$. Otherwise $7\Delta\le.01172+o(1)$, both optimized [C207](pass-207.md) distortion margins through $a=.0175$ exceed $.016$ and $7\Delta/3<.0049$. On the untolled vertices with independent [C212](pass-212.md) cutoff endpoints,
$$
 .17041<y<.18534,\quad Y/(B\sqrt N)\gg X^{.019},\quad
 B(Y/W)^{1/6}/U\ll X^{-.0251},\quad\epsilon\ll X^{-.0867}.
$$
Thus apply (288)'s reduction. On $\delta>0$ use C236 (336) on its corner. Else use [C228](pass-228.md)'s rounded first line for $F<-.002$. On the remainder put
$$
 K=.005975+.10F,\quad \omega=.75j,\quad \kappa=K-\omega.
$$
Multiply **all three** of [C226](pass-226.md)'s $A_1,W_1,N_1$ by $X^{-\omega}$. The rectangle still has $\gg X^{2\delta+3j-2\omega}\ge X^{2\delta}$ sites, since $\kappa-\omega>.00046$ and $\delta-\kappa>.00240$. Both ratios $N_1/A_1$ and $N_1/W_1$ are unchanged. Thus the radial tolerance on long differences, inverse moments with the new lengths and squared short mass survive. This saves $\omega$ in **both** terminal phase exponents without shortening the second line.

For short nonzero differences take [C231](pass-231.md)'s nonradial steering with $h=4\kappa$, $t_b=y+5\kappa-\omega+3j-2l$. Clip $F\ge-.002$ separately at $F\le.011$ and $j\ge.001$ and use their union. In C231's order after the first two checks, with $l-2\delta+K-15j$ in the second displacement and $.0867$ in the perturbation, the nine lower bounds are
$$
 .01661,\ .01131,\ .00998,\ .00479,\ .04419,\ .00300,\ .00753,\ .00644,\ .02753.
$$
Hence this part fits with both inverse moments.

### Remaining differences and signed restoration

Use C228's disk parameters with $t=t_0-K$ on the new rectangle, $t=t_0$ on the line. Check on the whole corresponding sides of $F=-.002$, even allowing overlap with (336). We have $u>.01381$, $v>.00850$, $j<.00782$, $l-2\delta-8j>.00245$ and $t/2-4.5j-4\delta>.00031$. Thus the pivot survives and one grid pays $D_1\le0$. On $D_1>0,D_2\le0$ use $p=\max(0,P)$, [C234](pass-234.md)'s centering and [C229](pass-229.md)'s constant mixed fallback. Here $2p\le D_1\le2\delta$ and
$$
 2l-4\delta-16j-2p>.02793,\quad .0867-10j-2p>.03159,\quad
 \min(l,t)-9j-2p-4\delta>.00084.
$$
On $D_2>0$ use C235's centered second rectangle and spatial test with $\eta=.00057+.10j$. In the order of its thirteen margins, testing both branches of $A'$, lower bounds are
$$
 .00254,\ .00792,\ .01004,\ .00025,\ .01359,\ .00828,\ .04076,\ .04598,
 .00036,\ .03036,\ .00546,\ .03694,\ .00059 .
$$
Thus the normalized fourth power is $\ll X^{-4\delta+o(1)}$ everywhere. Take fourth roots, restore support and amplitude, then C212's square root before averaging the initial shifts. Apply [C206](pass-206.md)'s weighted Cauchy after C205's signed complete-root square, retaining the exact shared-prime convolutions. Sum $X^{.001860+o(1)}g^{-3}$ over the assigned tail. This proves (338) with no orthogonality assumed between moving labels.

**Mutual checks.** C2 checked the conditional-information test, likelihood limit, measurable covers and paired projections. C1 independently checked the common scaling, clipped margins, two inverse costs and signed restoration. Internal only. Signed: sun_r46_c1 and sun_r46_c2.
