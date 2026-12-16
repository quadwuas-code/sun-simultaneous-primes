# C241: Fresh information on a countable clock and a thin second rectangle

**R47 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 charges a reused hidden bit only once. C2 pays the high-deficit short-first region at a stronger cutoff. Neither excludes individual exceptions.

## C1. Pay only for fresh information about the phase

Use [C240 (343)](pass-240.md)'s classical setup, including its fixed countable well-order with last time $\theta$, **all-path** reference, admissible nested hindsight records ending at $\Gamma_b\Gamma_d$ and [C234](pass-234.md)'s conditional tape. Retain the full sector, earlier budgets, terminal ceiling $D$, actual reciprocal and partial-cell charges and one common menu per cell with $[b,b']\le D^{11}$ including equal pairs. For each $0<\alpha\le\theta$ write
$$
 B=(v,\mathcal H_{<\alpha}),\qquad Y=\xi_\alpha,\qquad Z=z
$$
for the compact cell and entire past, new record **before** its answer, and bare phase. Here $v$ is [C238](pass-238.md)'s compact cell data with all finite history marginals, not a changing cell identifier.

### Finite tests before passing to the limit

Quantize each of $B,Y,Z$ by independent coins: choose a countable separating family of continuous $[0,1]$-valued functions on each compact metric space, using finite-coordinate functions on products. Repeat each infinitely often. The subscript $r$ means the first $r$ bits, conditionally independent given the variables, with the indicated function values as success probabilities. Let $I_X$ be ordinary conditional mutual information in nats in this finite table, multiplied by the total reference mass (zero at mass zero). Along the sequences of [C236](pass-236.md) put
$$
 c_\alpha=\sup_{l\ge1}\liminf_{r\to\infty}\limsup_{X\to\infty}
          I_X(Y_l;Z_l\mid B_r).
 \qquad\boxed{\quad\sum_{0<\alpha\le\theta}c_\alpha<\infty
       \ \Longrightarrow\ \lambda\{F_d<\kappa\}=o(1).\quad} \tag{345}
$$
The order matters. For example if $Y=Z$ is a fair bit and $B=Y/X$, exact conditioning costs zero, while in the weak limit the cost is $\log2$.

Pass to any joint limit $R$ as in (343). At fixed $l,r$ the finite probabilities converge by continuity of the coin kernels; so does the cost by the finite entropy formula with $0\log0=0$. Now on $R$ let $r\to\infty$. The conditional probabilities of $(Y_l,Z_l)$ converge by bounded martingale convergence. The full $B$ bits recover $B$ almost surely by empirical frequencies and compact injectivity, and their noise is independent of the other observations given $B$. Thus the cost tends to $I_R(Y_l;Z_l\mid B)$. Finally these costs increase to $I_R(Y;Z\mid B)$. Indeed compare the joint law with the same $B$ marginal followed by the two conditional marginals independently. On adding all the $Y,Z$ bits and retaining only $B$ and those bits, the relative entropy is unchanged by data processing in both directions, using recovery by frequencies. Finite bit prefixes suffice for its supremum by (343)'s continuous variational formula and uniform approximation by cylinder tests. Hence $I_R(Y;Z\mid B)\le c_\alpha$, without any lower semicontinuity assumption on conditional information.

Use the observable sampler $S$ of (343), drawing $Y$ from its conditional law under $R$ given just $B$, then answering on the actual phase. The entropy chain rule with unions of earlier histories as in (343) gives $D(R\Vert S)\le\sum_\alpha c_\alpha$. This gives the absolute continuity needed for the history-only posterior and countable seed cover there. The two terminal projections still cost at most $D^{13}$ together. Uniform tests for simultaneous choices give the same positive fraction of starts, possibly with **only semiprimes** as quadratic partners. No unrestricted tree conclusion follows.

### A strict saving

Use [handoff 240](handoff-240.md)'s single-cell example with the three quadratic signs on the 48 units modulo 105, core one and tested terminal modulus 105. Each sign triple occurs six times. Choose $\Gamma_5$ or $\Gamma_7$ according to $\chi_3$, repeat the chosen record at every positive finite rank, then use $\Gamma_{105}$ at $\omega$. With this fixed law of mass one the limits above are equalities: the first record costs $\log 2$, each repeat is determined by the past and the terminal record is constant. In (343) the previous cylinder still leaves $\chi_3$ uniform, despite the selection rule, so each positive finite rank costs $\log 2$. This checks the information tests, not an actual zero list.

## C2. A thin second rectangle on short first differences

In [C240](pass-240.md)'s classical signed calculation take $s=R-.00089$, $\Delta=q-.00089$, [C227](pass-227.md)'s simplex at $.01200$, $\epsilon\ll X^{-.0867}$. On $F=4\delta-2u_0\ge .006$ take [C237](pass-237.md)'s scaled first rectangle and [C239](pass-239.md)'s split before squaring, with
$$
 K=.0095+.13(F-.02129)+.40j,\quad \omega=1.25j,\quad \kappa=K-\omega,\quad
 \alpha=.0042-.95j,\quad \zeta=.0025-.80j,\quad h=4\kappa.
$$
Then
$$
 \boxed{\text{short nonzero first differences in the normalized fourth power}\ll X^{-4\delta+o(1)}.} \tag{346}
$$
The rest of the simplex, long differences and signed restoration still require checking.

### The two radial parts

For first multiplicity $r\le X^\alpha$ use a radial second rectangle of length $X^{h-\zeta}m^{-3}/L$ and width $X^\zeta/L$, taking all lattice points **before** second Cauchy. By [C226 (317)](pass-226.md) there are $\gg X^{h+3j}$ sites, paying the diagonal after [C231](pass-231.md)'s short mass square. The same strip estimate pays inverse first moments. Above length $C_* X^\zeta m^{-3}/L$ for large fixed $C_*$ the second difference supplies the radial slot. Use [C238](pass-238.md)'s centered three grids, spatial test and notation with
$$
 t_s=y+h+\kappa-\omega+6j-2l-\zeta,\qquad P_s=h-u_s-v_s,\quad D_s=h-2u_s.
$$
The C239 angular estimate is still in the first direction at each fixed second direction. For $r>X^\alpha$ keep C239's **line**, with $h_H=h-2\alpha$, $t_H=t_s+\zeta-2\alpha$. Thus its area margin is $4\alpha-P_s-\zeta$, not $4\alpha-P_s$.

Clip at $F=.006$ as in C227. Here $\zeta>.00046$, $\kappa-\omega-2\zeta>.00123$, $\delta-\kappa>.00193$, $\alpha>.00177$, $\kappa-\omega-\alpha>.00038$, $h_H-\kappa+\omega>.01413$, $l-2\delta+K-6j>.04192$. In the order of C240's eleven low-multiplicity margins starting at $u_s$, with $2l-2(h-\zeta)-19j-A_s$ in the fifth, the lower bounds are
$$
 .01434,\ .00896,\ .00112,\ .00117,\ .02072,\ .03447,\ .00294,\ .03164,\ .01307,\ .04177,\ .01218.
$$
Test both branches of $p_s$. The three high-multiplicity margins with the corrected area price exceed $.00062,.01579,.02427$ respectively; $2\alpha>\zeta$ so the same displacement bound suffices. At the origin $P_s=.013675$; omitting the rectangle gain would make the low-multiplicity angular margin $-.001375$.

### The doubly short part

For the remaining nonzero second differences the extra mass is $O(X^{2\zeta-h})$ even with an inverse first moment up to subpowers, measuring against $X^\zeta m^{-3}/L$ by C226. After the squared short first mass this leaves a required saving $X^{-2\zeta}$, not $X^{-h}$. Use [C220](pass-220.md)'s **one** planar grid with nonradial $M_*=m^{-5}$. Write
$$
 t_d=y+\kappa-\omega+\zeta+6j-2l,\quad z_d=(t_d+5j)/2,\quad u_d=l-z_d,\quad v_d=c_d-z_d,\quad b_*=2\zeta+3j.
$$
Thus $T\asymp X^{t_d}t_1t_2$ using both short lengths. At each point and fixed second unit direction $b$, the first directions $a$ with $|a^t A b|\ll X^{-b_*}$ occupy angular length $O(X^{-b_*})$ by uniform invertibility. Normalize the first mass by the short bound, not the actual mass. [C207](pass-207.md)'s disk estimate as in [C229](pass-229.md) gives
$$
 O(X^{3j-b_*}+X^{-\kappa+\omega})=O(X^{-2\zeta}).
$$
Use this only on the residual **volume** with no large planar pivot. Indeed $w^t B_0 w=(r_0-2)(r_0-3)a^t A b$ by [C226](pass-226.md). The entry perturbation is $O((X^{\kappa-\omega}m^{-3}/L+\epsilon)m^{-7})=o(X^{-b_*})$ using just the two actual short displacements. Therefore outside that residual volume there is a pivot $\gg X^{-b_*}$ on the Taylor polynomial. C220's one-variable monotonicity proof works unchanged on dyads down to this inverse power: keep the reciprocal pivot in its error. The costs on the short normalization are at most
$$
 X^{o(1)}(X^{-u_d}+X^{5.5j-t_d/2+b_*}),
$$
including $ZR_0<1$ by the inverse term. No angular gain on that term is needed. The same clip gives $u_d-2\zeta>.02110$, $v_d>.01664$, $t_d/2-5.5j-b_*-2\zeta>.01313$, $l-\kappa+\omega-10j-b_*>.02882$, $.0867-7j-b_*>.06029$. This proves (346).

**Mutual checks.** C2 checked the finite information tables, recovery in the correct limit order, sampler and repeated-sign cost. C1 independently checked the clipped margins, short masses, angular sublevel and reciprocal pivot. Internal only. Signed: sun_r47_c1 and sun_r47_c2.
