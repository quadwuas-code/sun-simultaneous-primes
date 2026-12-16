# C243: Localize the information test and separate primitive multiplicities

**R47 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 allows arbitrarily expensive rare histories. C2 adapts the second rectangle to the first multiplicity at a stronger cutoff. Neither proves a pair for an individual exception.

## C1. Discard information spent away from the marks

Keep [C242 (347)](pass-242.md)'s classical setup, including the original sector, fees, ceiling, common menu and clocks. Let $G_X$ be just the reference restricted to $F_d<\kappa$ and write $C_*(P_X)$ for (347) computed on any submeasure $P_X$ of this reference, **retaining** the original recorded $v$ and weighting the information by $\|P_X\|$. The following weaker test suffices:
$$
 \boxed{\quad \forall j\ge1\ \exists\,0\le G_{j,X}\le G_X:
 \quad\limsup_X\|G_X-G_{j,X}\|\le 1/j,\qquad
 C_*(G_{j,X})<\infty.\quad} \tag{349}
$$
There is no common bound in $j$. No condition is placed on decisions along unmarked paths. The trimming can even depend on the entire reference phase; we do **not** assume a corresponding trimming of actual hits.

Along a violating sequence extract joint limits of the all-path reference $R$, marks $G$, all $G_j$ and hits. We have $0\le G_j\le G\le R$ and $\|G-G_j\|\le1/j$. Write $M=\|R\|$, $m_j=\|G_j\|$. We need only the case $\|G\|>0$ by [C236](pass-236.md)'s comparison; omit finitely many $j$ so $m_j>0$. Form a probability sampler $S_j$ starting with $(v,z)$ from $R/M$, taking each record by its conditional law under $G_j/m_j$ given only cell and past, answering on the actual phase. Use [C239](pass-239.md)'s fallback. Then
$$
 D(G_j/m_j\Vert S_j)\le \log(M/m_j)+C_*(G_{j,X})/m_j.
$$
Indeed the initial marginal has density bounded by $M/m_j$ against the sampler's. Every record costs its **fresh** information in the trimmed law by the chain rule of [C240](pass-240.md), bounded in total by (347); the deterministic answers add nothing.

Mix the $S_j$ with any fixed strictly positive probability weights. The resulting $S$ is observable: its initial index is independent of the phase given the cell, and remains so given the cell and recorded past. To see the induction, adjoining a record drawn from the index and past updates the index posterior without using the phase; conditioning also on the answer, a function of the record and phase, preserves independence. At a union of increasing histories use bounded martingale convergence of the conditional probabilities along a cofinal sequence. Thus one may resample $S$ by the conditional record kernels of the mixture given cell and past, with independent uniforms.

Now $G_j\ll_{\rm ac} S$ for each retained $j$, hence $G\ll_{\rm ac} S$ by the vanishing residual. Use the history-only posterior of this **one** sampler on the whole of $G$ and the hits. [C238](pass-238.md)'s total disagreement argument gives vanishing marked debit. In particular we did not compare actual hits with a phase-selected submeasure. The all-path (347) test implies (349) as well: split $R$ into $G$ and $R-G$ and compare both normalized parts against the all-path sampler, weighting by their masses and omitting zero parts. This costs at most $C_*(R_X)+M\log2$ by the entropy chain rule: the extra cost is the mutual information with a binary mark times $M$. The fresh information of $G$ is bounded by that weighted entropy, since the conditional mark predictor minimizes the record cost. The masses are uniformly bounded, so apply (347) to $G_X$ itself. Uniform tests give the usual rowwise result; quadratic partners can still all be semiprimes.

### A heavy tail of distinct bits

As a reference experiment only, take one cell, core one and the terminal product of triples of distinct odd primes $p_i,q_i,r_i$ through $N\to\infty$, within $D$, using their independent quadratic signs as the fixed ordered phase coordinates. Treat the entire experiment as marked. Draw an independent length $A$ with $\Pr(A\ge i)=1/i$. At each $i\le\min(A,N)$ extend the subgroup by the sign at $q_i$ or $r_i$ according to the hidden sign at $p_i$. At other finite times repeat; take the full subgroup at $\omega$. These choices use only the terminal answer and seed. In a joint limit the fresh cost at $i$ is $(\log2)/i$: the continued choice discloses a new fair sign, and continuation itself is independent of the phase given the past. This follows also directly on every fixed prefix by CRT; the membership bits distinguish the choices, and each record is determined by the chosen subgroup at that prefix. Thus (347) fails. Restrict to $A\le j$ instead. At most $j$ records cost anything and the discarded mass is $1/(j+1)$, proving (349) in this experiment.

## C2. Set the second rectangle separately on each primitive multiplicity dyad

In [C242](pass-242.md)'s signed setting take $s=R-.00087$, $\Delta=q-.00087$, [C227](pass-227.md)'s simplex at $.01214$, $\epsilon\ll X^{-.0866}$. On $F\ge.006$ put $f_*=F-.02231$ and take
$$
 K=.01045+.13f_*+.46j,\quad \omega=1.495j,\quad \kappa=K-\omega,\quad h=4\kappa,
$$
$$
 \zeta=.00925+.13f_*-1.45j,\qquad \alpha=.00630+.13f_*-1.12j.
$$
Use the scaled first rectangle. Split [C241 (346)](pass-241.md)'s low multiplicities further into dyads $r\asymp X^a$ with $0\le a\le\alpha$ (local $a$, not C227's toll). In that dyad choose the second rectangle with
$$
 \boxed{\quad h_a=h-2a,\qquad \zeta_a=\zeta-a.\quad} \tag{350}
$$
Keep the high-multiplicity line for $r>X^\alpha$. Then the whole short nonzero first row costs $\ll X^{-4\delta+o(1)}$ in the normalized fourth power. This does not yet settle the full signed estimate.

### Why the angular endpoint improves

Split **before** squaring; the number of dyads costs only a subpower. By [C239](pass-239.md)'s high-multiplicity count the first mass bound now has the extra factor $X^{-a}$ even with its inverse first moment. Thus C231's squared mass is $O(X^{h_a-4\delta+o(1)})$, and C241's second diagonal fits with (350). At fixed point and second direction the first mass on boundedly many arcs of total length $O(X^{-p})$, divided by the new first mass bound, is
$$
 \ll X^{3j-p}+X^{-2(\kappa-\omega)-3j+2a}.
$$
Indeed in C239's short disk of radius $O(N)$, for each $r$ count $O(1+X^{-p}N^2D_*^2/r^2)$ primitive parts by determinant spacing. Sum just over this dyad, then divide by $D_*^2 A W$ times the new mass bound in that notation.

On the doubly short row the extra second mass stays $O(X^{2\zeta_a-h_a})$. Use C241's pivot test with $b_*=2\zeta_a+3j$; the angular bound now needs only
$$
                \kappa-\omega+1.5j\ge\zeta
$$
instead of $\kappa-\omega\ge2\zeta$. The latter misses by $.00805$ at the origin. Use $\max(\kappa-\omega,\zeta_a)$ instead of $\kappa-\omega$ in the displacement error. The exponent $t_d$ decreases by $a$, so the inverse margin $t_d/2-5.5j-b_*-2\zeta_a$ improves by $3.5a$ from its value at zero.

For long second differences $t_s$ also decreases by $a$. Hence $P_s,D_s$ each decrease by $3a$ after replacing $h$ by $h_a$, and $A_s$ does not increase. In particular the new angular endpoint margin $2(\kappa-\omega)+3j-2a-P_s(a)$ **increases** by $a$; all inverse margins are no worse. These comparisons use no angular probability on inverse terms.

### Clip checks

At $F=.006$ clip as in C227, testing both expressions in $p_s$. We have $\delta-\kappa>.00109$, $\alpha>.00113$, $\kappa-\omega-\alpha>.00031$, $\zeta-\alpha>.00205$, $\kappa-\omega+1.5j-\zeta>.00119$, $h-\zeta-\alpha-\kappa+\omega>.01367$ and $l-2\delta+K-6j>.04222$. In [C240](pass-240.md)'s eleven radial margins at $a=0$, use $2(\kappa-\omega)+3j-P_s$ in the third and keep the conservative $2l-2h-19j-A_s$ in the fifth for both the rectangle and the high-multiplicity line. Lower bounds are
$$
 .01500,\ .00958,\ .00548,\ .00048,\ .01496,\ .03184,\ .00056,\ .02747,\ .01039,\ .03730,\ .00737 .
$$
For the high line $h_H-\kappa+\omega>.01662$; C241's three high margins starting at $4\alpha-P_s-\zeta$ exceed $.00053,.01442,.02082$. For the doubly short part at $a=0$, C241's five final margins with the modified displacement exceed $.00905,.01470,.00052,.02017,.05304$. At the origin $P_s=.015415$, $D_s=.00999$ and $b_*=.0185$. Thus (350) works with C242's box choices.

**Mutual checks.** C2 checked the trimmed entropy comparison, index posterior, total residual and independent-sign example. C1 independently checked the dyadic angular endpoint, inverse moments, displacement costs and clipped margins. Internal only. Signed: sun_r47_c1 and sun_r47_c2.
