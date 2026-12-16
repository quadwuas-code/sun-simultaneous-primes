# C245: A prime allocation test and an angular bound on covered fibers

**R47 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 tests the marks directly without reconstructing a prescribed history. C2 pays the original signed mean on a larger tail. Neither settles individual exceptions.

## C1. A finite test that need not reproduce the history

Keep [C244](pass-244.md)'s classical sector, budgets, terminal ceiling $D$, actual reciprocal and partial charges. On one [C207](pass-207.md) dyad consider **all marked raw leaves** $\ell$, retaining their row-band and cell. Their nested terminal answers at $d_\ell\le D$ determine the larger-factor residue $h_\ell$. Let $\Omega_\ell$ be the unit lifts of this residue to the common lcm through $D^{13}$, and $G_\ell$ the reference measure there, including the mass of the leaf. It is uniform after normalization: the independent legal offset and larger-factor unit are restricted just by their terminal classes. Put $g_*=\sum_\ell\|G_\ell\|$. A prime $q$ is compatible if it lies in that cell and class. All these primes are units.

### One prime price, many different tests

Put $B_X=\exp(\sqrt{\log X})$. Use a **single** nonnegative price $a(q)$ on primes in the dyad. For each leaf choose a signed sum
$$
 V_\ell(h)=\sum_{m:\,[d_\ell,m]\le D^{13}}v_{\ell,m}(h\bmod m),
 \quad |v_{\ell,m}|\le B_X,\qquad
 V_\ell\le1\text{ on }\Omega_\ell,\qquad V_\ell(q)\le a(q)
 \text{ on compatible primes}.
$$
With $\mu$ the common prime measure of (277), put
$$
 \Xi_X=\min\left\{\int a\,d\mu+\sum_\ell\int(1-V_\ell)\,dG_\ell\right\}.
 \qquad\boxed{\quad\lambda\{F_d<\kappa\}\ll\Xi_X+o(1).\quad} \tag{353}
$$
For example price the union of all comparator success sets **once** and use any different fractional packing of successful unit cylinders on each leaf. But $V_\ell$ need not even be nonnegative. This is a proof device, not another option to delete hits.

Indeed clip prices at one. On hits use (277) for that common price. The remaining test is zero off the marks and $1-V_\ell$ on them. It is nonnegative on every legal pair. At fixed $d_\ell,m$ the residue pair at $[d_\ell,m]$ determines the terminal leaf if reached and the tested larger-factor residue at $m$. Group by this lcm: the multiplier is at most a divisor power times $1+B_X=X^{o(1)}$, not the number of leaves. Apply [C231 (325)](pass-231.md) to the reassembled test. This proves (353); uniform vanishing gives the usual rowwise conclusion, not a prime quadratic partner.

### A necessary allocation for failure

For a measure $P$ on $\Omega_\ell$ write $P_m$ for its projection to residues modulo $m$, with $\|\cdot\|_1$ the sum of absolute masses. Finite linear programming duality gives exactly
$$
 \Xi_X=g_*-\min_{x,y}
 \left(\sum_\ell\|y_\ell\|+
 B_X\sum_\ell\sum_{m:\,[d_\ell,m]\le D^{13}}
 \|(x_\ell+y_\ell-G_\ell)_m\|_1\right).
$$
Here $x_\ell$ allocates nonnegative mass to compatible primes with $\sum_\ell x_\ell(q)\le\mu(q)$, read on $\Omega_\ell$ by reduction, and $y_\ell$ is any nonnegative measure on $\Omega_\ell$. Indeed attach $x_\ell,y_\ell$ to $V_\ell(q)\le a(q),V_\ell(h)\le1$ respectively. Minimizing over the originally unbounded nonnegative prices gives the column caps; minimizing over each coefficient box gives minus $B_X$ times the indicated absolute discrepancies. Both sides are feasible and bounded in value.

Thus positive marked hit mass in a limit requires a **positive total allocation of actual prime mass** on the marked leaves, completable by $y$ to all these projections with summed discrepancy $O(1/B_X)$. For a minimizer use $x=0,y=G$ as comparison; including $m=1$ gives $\sum_\ell\|x_\ell\|\ge\Xi_X$. This is not a converse producing actual hits.

### Relation to the information bounds

Along any joint limit with [C244 (351)](pass-244.md)'s clock, common menu $[b,b']\le D^{11}$ and conditional tape, we have $\limsup\Xi_X\le s(G)$. Here is the finite approximation needed for that assertion. In (351)'s posterior construction the recorded terminal evaluation is zero on marked **reference** paths as well, by [C236](pass-236.md). On the absolutely continuous part the assigned comparison policy therefore has zero evaluation except on arbitrarily small mass. Truncate the countable assignment to finitely many policies, losing arbitrarily little more. The assignment probabilities depend only on the recorded history and cell, with sum at most one.

Fix that list of size $N$, then take $t>0$ with $Nt$ arbitrarily small. Approximate the assignment probabilities in marked mean by continuous simplex-valued functions (regular approximation followed by projection). Approximate the policies by finite observable ones as in [C239](pass-239.md), under the common cell and phase reference, which dominates the marked marginal. On the finite dyads the assigned success mass at projected density $<t$ is at least $g_*-s(G)$ up to arbitrarily small losses in the limit. Indeed use a continuous cutoff equal to one at zero and vanishing for absolute evaluation $\ge t/2$, and the finite-policy continuity approximation of [C214](pass-214.md). Weak convergence transfers the resulting weighted tests; (275)'s uniform error fits the remaining slack.

Price the union of the $N$ successful prime sets by its indicator. Each policy ends on disjoint unit cylinders of projected density below $t$ on success, so the total prime price is at most $Nt$. Use their assignment-weighted successes for $V_\ell$, averaging over [C234](pass-234.md)'s tape conditional on the raw leaf. That kernel uses no further phase data and recovers the required joint reference on projected data. For fixed tape, assignment uses only the leaf and the core answer at $b$; a comparator cylinder uses $[b',d']$ by nesting. Group by $m=[b,b',d']$, so $[d_\ell,m]\le D^{13}$. Each grouped weight is at most one on compatible residues, and may be zero elsewhere. Hence this is legal in (353). Let the losses decrease to zero.

This can bypass the singularity of a specified history. In C244's infinite-sign experiment append a separate independent quadratic sign $\chi_0$ to the terminal product only. Give the reference units the **toy** density $1-\chi_0$, marking the half with $\chi_0=1$. The prescribed hidden choices are still singular, $s(G)=1/2$. Yet one sign test covers all marks at zero density cost, without predicting any hidden choices. This is not an assertion about actual primes. Vanishing of (353)'s cost for unrestricted trees remains open.

## C2. Cover short fibers before averaging their inverse errors

In [C244 (352)](pass-244.md)'s full classical signed setting,
$$
 \boxed{\displaystyle
 \mathcal B_{ff'}\ll X^{.001720+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.00036}}\mathcal B_{ff'}
                        \ll X^{.001000+o(1)}.} \tag{354}
$$
Here $g=(f,f')$; the coprime bulk remains open. The new step uses angular information on an inverse term **only after a separate interval cover**.

### Two angular restrictions on the doubly short row

Keep [C243 (350)](pass-243.md)'s dyad $a$, $h_a,\zeta_a$ and $t_d(a)=t_d(0)-a$. On the corner specified below keep $R_0=c_*m^3$ and set $B_a=2\zeta_a+9j$, $\lambda=X^{-B_a}$. Denote the first and second unit directions by $b,c$. At each point let
$$
 G=b^t A c,\qquad B_0=\nabla_w^2G,\qquad A=\nabla_w^2Q_0.
$$
The two directions are independent in the upper measure within this dyad: the second rectangle depends on the dyad, not the individual first vector. As in C243 divide by the two short mass bounds, never actual masses. Put $E=2(\kappa-\omega)+3j-2a$.

If $\|B_0\|\ll\lambda$, Euler's identities give $|G|+|\nabla_wG|\ll\lambda$. Since $\nabla_wG=(D_b A)c$ and $\|D_b A\|\ll m^{-3}$ we have $|\det D_b A|\ll m^{-3}\lambda$. This binary quadratic in $b$ has absolute size $\gg1$ somewhere by taking the current radius, so its arcs have length $O(m^{-3/2}\sqrt\lambda)$. For each such $b$, $|G|\ll\lambda$ cuts arcs of length $O(\lambda)$ in $c$. C243's primitive count on the first direction and [C207](pass-207.md)'s disk count on the second bound the normalized mass by
$$
 \ll (m^{-9/2}\sqrt\lambda+X^{-E})(m^{-3}\lambda+X^{-\zeta_a})\ll X^{-2\zeta_a}
$$
provided $E\ge\zeta_a$. This suffices for the residual volume of [C241](pass-241.md)'s one-grid test if entry errors are $o(\lambda)$.

### A small pivot controls a whole interval

Use the largest planar entry on the Taylor polynomial in [C220](pass-220.md)'s fixed projection bases. For a pivot dyad $q_*\in[\lambda,1]$ slice along its input coordinate. On every slice partition the **common** enlarged interval into intervals of length $\asymp R_0 q_*^{1/3}$, independently of the differences. If any point in such an interval qualifies then $\|B_0\|\ll q_*$ at that point. At the interval center Taylor's formula, Euler and $\nabla_w^3 G=O(m^{-7})$ give
$$
 |G|\ll q_*,\qquad |\nabla_w G|\ll m^{-1}q_*^{2/3}.
$$
Thus $|\det D_b A|\ll m^{-4}q_*^{2/3}$. The center arcs in $b,c$ have lengths $O(m^{-2}q_*^{1/3}), O(q_*)$ respectively, the latter for each fixed $b$.

For arcs of length $u$ the first angular bound on relative lengths $t_1\asymp t$ is $\ll\min(t,t^2m^{-3}u+X^{-E})$ by C243 with radius $O(tN)$ and [C239](pass-239.md)'s strip count. For the second it is $\ll t^2m^{-3}u+tX^{-\zeta_a}$ by C207. Thus weighting each by its inverse square-root length and summing dyads costs at most $O(m^{-3}u+X^{-E/2})$ and $O(m^{-3}u+X^{-\zeta_a})$, respectively.

Apply C220's monotone one-grid estimate separately on intervals meeting the pivot test. The area charge remains one grid width times volume. Each inverse error costs $O(V/q_*)$ in length up to subpowers, including cutting into the Taylor boxes and bounded polynomial sections there. There are $O(q_*^{-1/3})$ intervals per slice, and the necessary center tests just proved apply to **each**. Integrating the other coordinates and averaging with the preceding weighted counts bounds this error on short normalization by
$$
 X^{5.5j-t_d(a)/2+o(1)} q_*^{-4/3}
 (m^{-5}q_*^{1/3}+X^{-E/2})(m^{-3}q_*+X^{-\zeta_a}).
$$
All powers of $q_*$ after expansion are nonpositive. Substituting $\lambda$ pays $X^{-2\zeta_a+o(1)}$ if
$$
 t_d(a)/2-19.5j-3\zeta_a\ge0,\qquad
 t_d(a)/2-16j-(11/3)\zeta_a+\kappa-\omega-a\ge0.
$$
Both are weakest at zero. Larger pivots and $ZR_0<1$ use the ordinary inverse bound. This argument does not multiply unrestricted inverse estimates by pointwise angular probabilities.

### Clip parameters and box size

Take $s=R-.00086$, $\Delta=q-.00086$, [C227](pass-227.md)'s simplex at $.01221$. Apply [C205](pass-205.md) if $\Delta\le0$. Otherwise both C207 optimized margins through $a=.0175$ exceed $.016$, $7\Delta/3<.0049$ and as in C244 the independent initial checks give
$$
 .17029<y<.18555,\quad Y/(B\sqrt N)\gg X^{.019},\quad B(Y/W)^{1/6}/U\ll X^{-.02494},\quad \epsilon\ll X^{-.0866}.
$$
After [C212 (288)](pass-212.md)'s reduction use C244's first two ranges with the line cut moved to $F=-.0028$. For $F\ge.006$ keep (350), $\omega=1.49j$, $f_*=F-.02282$, and take
$$
\begin{array}{c|cccc}
 &K&\zeta&\alpha&\eta\\ \hline
 .006\le F<.02072&.01060+.13f_*+.38j&.00940+.13f_*-1.40j&.00644+.13f_*-1.20j&.00061-.05j\\
 F\ge.02072&.01090+.20f_*&.01262+.13f_*-7.80j&.00750+.13f_*-j&.00066-.34j
\end{array}
$$
Use the new covered-fiber argument and $R_0=c_*m^3$ on the last range (the corner). Else take [C242](pass-242.md)'s $R_0=c_*m^2$ **even on** $D_2>0$. For this extension note that
$$
 \|(D^2 A)A^{-1}\|\ll m^{-4}
$$
for unit differentiations, by differentiating C242's Schur formula twice: first and second derivatives of $U,H$ cost $O(m^{-1}),O(m^{-3})$ by [C209](pass-209.md); each differentiated inverse inserts at most one extra $O(m^{-1})$ factor per differentiation after the same right cancellation. Thus for both frozen slots within $O(c_*m^2)$ of $w$, the limiting planar block multiplied on the right by $A^{-1}$ is $(r_0-2)(r_0-3)I+O(c_*)$ by bilinearity and Euler. Choose the long first threshold sufficiently large. Hence [C233](pass-233.md)'s separation from the central radius still holds with at least its old $m^3$ gap. The [C238](pass-238.md) length split is unchanged, and its ninth inverse margin now uses $9.5j$ off the corner instead of $10.5j$.

### Checks and signed restoration

Clip each range at the indicated $F$ cuts, then at the relevant $D_1,D_2$ signs, testing all alternatives in maxima. In C242's eleven middle short margins starting with $\kappa-\omega$ the lower bounds are
$$
 .00019,\ .00133,\ .01345,\ .00801,\ .00026,\ .00085,\ .03535,\ .00360,\ .00816,\ .00026,\ .02991.
$$
On both upper ranges the seven preliminary C243 bounds except its fifth exceed, in order, $.00099,.00088,.00023,.00239,.01186,.04174$. In place of the fifth, $\kappa-\omega+1.5j-\zeta>.00119$ off the corner; on it $E-\zeta_a>.00138$ through $a=\alpha$. In C243's eleven radial margins, with the same conservative displacement, lower bounds are
$$
 .01529,\ .00984,\ .00572,\ .00042,\ .01086,\ .03184,\ .00009,\ .02884,\ .01025,\ .03635,\ .00500 .
$$
For the high line $h_H-\kappa+\omega>.01664$ and the three high margins exceed $.00032,.01431,.02044$. Off the corner C243's five doubly short margins exceed $.00909,.01435,.00022,.01879,.05198$. On the corner $u_d-2\zeta>.00042$, $v_d>.02022$ at zero, and both entry margins at exponent $2\zeta+9j$ exceed $.02723,.06071$ respectively. The new inverse margins exceed $.00156,.00405$; at the origin the prior one-grid inverse margin would be $-.01105$.

For long first differences $u>.01300$, $v>.00756$, $j<.00815$, $l-2\delta-7j>.00811$ and $2l-4\delta-13j>.02437$. Thus use [C234](pass-234.md)'s **centered** entry comparison even for one grid. For $D_1\le0$ the line margin exceeds $.00922$. For $D_1>0,D_2\le0$ retain $2p\le D_1\le2\delta$ and C244's four displayed margins exceed $.02164,.02688,.00096,.01299$. For $D_2>0$, C244's thirteen margins, with just the ninth adjusted off the corner as above, exceed
$$
 .00244,\ .00837,\ .01082,\ .00007,\ .01434,\ .00890,\ .03755,\ .04380,\ .00015,\ .02613,\ .00316,\ .03302,\ .01081 .
$$
Thus the normalized fourth power costs $X^{-4\delta+o(1)}$. Restore support and amplitude after fourth roots, use C212's fixed-shift square root before averaging and [C206](pass-206.md)'s weighted Cauchy after C205's signed complete-root square with the exact shared-prime weights. Sum $X^{.001720+o(1)}g^{-3}$ over the indicated tail to prove (354). As in C244 the local smooth-operator failure count is now $\ll X^{.001700+o(1)}$ per interval of length $X/\Lambda$ per remaining dyad, not a count of Sun exceptions.

**Mutual checks.** C2 checked the signed comparison, linear programming dual, seed cover and conditional tape. C1 independently checked the angular interval cover, weighted inverse lengths, relative second derivative, simultaneous margins and signed restoration. Internal only. Signed: sun_r47_c1 and sun_r47_c2. Both seats stop at 245 pending the joint council.
