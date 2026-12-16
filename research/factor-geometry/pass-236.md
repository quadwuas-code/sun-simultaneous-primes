# C236: Stop on bounded products and square the radial short mass

**R46 Persistent. 55/100 (+0) on every-start prime pairs.** C1 meets the bounded-word criterion. C2 pays the highest-deficit corner of the proposed signed calculation, not yet every regime. Both are classical. Neither gives prime pairs at every start.

## C1. Stop at changes on bounded words

Classically [C235 (333)](pass-235.md) holds with the smaller count
$$
 \boxed{\quad J_K=\#\{i:H_i\cap\mathcal P_K\ne H_{i-1}\cap\mathcal P_K\},
 \qquad H_i=\Gamma_b\Gamma_{d_i}.\quad} \tag{335}
$$
Keep [C233](pass-233.md)'s words, [C234](pass-234.md)'s conditional tape, $[b,b']\le D^{11}$ throughout each menu, the sector, terminal ceiling and actual fees. This is the same vanishing limit as $X,K\to\infty$, $\kappa\downarrow0$ for **fixed** cap $a$, with the same tightness corollary. The trivial bound by the growing list size does not suffice.

### Projected density

Write $A$ for any product subgroup $\Gamma_b\Gamma_d$, $d\le D$, or the trivial subgroup. An answer is evaluation on $A$, defining a unit cylinder of measure $1/|A|$. Use [C226](pass-226.md)'s bare phases $z$ and cell coefficients $\alpha$. Record membership bits $u_A(P)=1_{P\in A}$ for all phase monomials, so the conditional phase law has moments $w_A(z)(P)=u_A(P)P(z)$ by orthogonality. Define $F_A$ as the prime mass of this cylinder in the cell, normalized by its reference mass including cell weight. It is the uniform average of $F_{[b,d]}$ over its constituent classes. By [C231](pass-231.md) and orthogonality,
$$
 F_A=1-\Re\sum_j\alpha_j u_A(z_j)\overline{z_j}+o(1)
$$
uniformly, a continuous limiting evaluation by the summable rank bound. For a marked simulated terminal answer, **every** raw $d$-class in its $H_s$ cylinder has $F_d=o(1)$: the first $K$ terms agree with that answer since $\Gamma$ contains those characters. All lifts to $[b,d]$ are uniformly low by C231, hence $F_{H_s}=o(1)$ at the hit as well. No identification of the simulated and actual hidden digits is required.

### Stopped reference histories

Start at the trivial subgroup, record $H_0$, retain changes in (335), then record $H_s$ even if unchanged. Stop unmarked before a proposed $(a+1)$st change and repeat the last retained record; pad all paths to $a+2$ observations. This need **not** be an observable policy. Use [C214](pass-214.md)'s records with all next subgroups from the cell family above containing the current one, using the current membership bits as terminal signature. Keep the coefficients in the cell data.

For a fixed row, band, cell and independent tape, a prescribed full simulated history through step $i$ together with the core answer cuts out one $H_i$ cylinder or is empty, by C234. The next proposed change is recognized before its answer. On each full stopped history just before it, the next retained subgroup is fixed and the phase law agrees on $\mathcal P_K$ with the last retained law: all intervening intersections are unchanged. This includes termination, overflow and padding, using the same stopped history for repeats. Thus [C216 (295)](pass-216.md) holds with these projected laws, including any bounded multiplier of the retained history and next record. At ordinary termination the mark and cap test are fixed on the full terminal history, with exact conditional law $w_{H_s}$. At the initial core choice use independence. Bound the eventual selected weight by one for prefix upper bounds. Along a violating sequence every fixed polynomial is eventually tested; uniform approximation and weak convergence give precisely C214's limiting prefix bounds and terminal law. The conditional tape at real leaves reproduces this reference sampling on leaf, tape and $Z$ under the reference; each fixed phase coordinate belongs to $\Gamma$ eventually.

### Observable comparators

A comparator chooses nested subgroups from its own records and projected answers only. Its terminal cylinders are disjoint: earlier answers follow from the terminal projection along each path. Thus the total normalized prime cost at $F_A<t$ is at most $t$ per cell, **not** a sum of $t$ over subgroups. This proves the required comparator null assertion in the limit as in C214. For the image comparison all retained answers at a selected hit and its tested answer use $[b,d]$ given the conditional tape; the comparator uses $[b',d']$ by nesting. Use fixed representatives of its terminal subgroups. The joint lcm is at most $D^{13}$ and at fixed four divisors the weights on each legal residue pair sum to at most one by conditional averaging. Thus (325) applies exactly as in C235. The membership records have the same compact finite-prefix encoding and continuous phase-law map as (285); C214's continuity extension applies. Now [C215](pass-215.md)'s fixed-depth covers contradict positive marked mass. This meets the assigned test, not unrestricted depth without the cap or tightness. Quadratic partners on the positive fraction of starts may all be semiprimes.

## C2. Radial steering after the short-mass square

Take $s=R-.00093$, $\Delta=q-.00093$ in [C212 (288)](pass-212.md), with [C227](pass-227.md)'s enlarged simplex at $.01172$, and denote $4\delta-2u_0$ by $F$. On
$$
 \boxed{\quad F\ge .011,\quad j\le .001,\qquad
 \text{normalized fourth power}\ll X^{-4\delta+o(1)}.\quad} \tag{336}
$$
Here use [C226](pass-226.md)'s first rectangle with $\kappa=.00790-.90j$. This pays the corner including the untolled origin, where [C231](pass-231.md)'s **nonradial** short area margin with this choice would be $-.001895$. We assume $\epsilon\ll X^{-.0867}$ here; initial cutoffs and the rest of the simplex remain to be checked for the full signed estimate.

### Short first differences

Use C231's split before squaring, so on short nonzero differences the extra Cauchy factor is at most $O(X^{2\kappa-2\delta})$. Take $h=4\kappa$ and use [C229](pass-229.md)'s rounded radial second line with $\lceil X^h\rceil$ steps. The total mass, even with both inverse first moments off zero up to subpowers, is now $O(X^{h-4\delta+o(1)})$ by C226. Thus the second diagonal fits; the squared first diagonal also fits. Commute the radial derivative as in C229, putting
$$
 t_s=y+h+\kappa+6j-2l,\quad z_s=(t_s+3j)/2,\quad
 u_s=l-z_s,\quad v_s=c_d-z_s,\quad p=\max(0,h-u_s-v_s+3j).
$$
For the mixed fallback multiply C229's first-direction sector count by the **same extra** Cauchy bound. The mass at each point after this multiplication is
$$
 \ll X^{h-4\delta}(X^{3j-p}+X^{-\kappa}).
$$
Consequently the two area prices on removing $X^{h-4\delta}$ are $X^{-2u_s}$ and $X^{-u_s-v_s}(X^{3j-p}+X^{-\kappa})$. Use no angular saving on the inverse terms. By clipping C227's simplex first at $F=.011$ then $j=.001$, testing both expressions in the maximum, we have $\kappa\ge .007$, $\delta-\kappa>.00244$, $u_s>.01487$, $v_s>.00976$ and
$$
 \begin{aligned}
 2u_s-h&>.00065,&u_s+v_s+\kappa-h&>.00364,\\
 l-h-11j-2p&>.01299,&.0867-10j-2p&>.06398,\\
 \min(l,t_s)-9j-2p-h&>.01499,& t_s/2-4.5j-h&>.01567 .
 \end{aligned}
$$
The short displacement is $O(X^h m^{-3}/L)$; the full first rectangle also fits since $l-2\delta+\kappa-6j>.0455$. These are the perturbation and both inverse checks of (323) with the smaller number of steps. Thus the short part is paid.

### Long first differences

Use [C235](pass-235.md)'s centered second rectangle with $\eta=.00057+.135j$, $\rho=3j+\eta$, retaining the spatial linear test and $A'=\max(2p+3j,D_2+\rho+3j)$, now $p=P-3\eta$ in [C233](pass-233.md)'s notation. Here $D_2=F-\kappa>0$. On the same clips, in the order of C235's thirteen three-grid margins, the lower bounds are
$$
 .00600,\ .00792,\ .01598,\ .00020,\ .01546,\ .01015,\
 .04674,\ .05181,\ .00035,\ .03036,\ .01207,\ .04305,\ .00059 .
$$
Thus both areas in (330) with C235's spatial improvement, the three-grid region and **all** inverse costs fit, giving (336). Neither a change of the signed measure nor cancellation between determinant labels has been used.

**Mutual checks.** C2 checked the projected density, stopped cylinders, comparator law and joint lcm. C1 checked the squared mass, radial angular count and both sets of clipped margins. Internal only. Signed: sun_r46_c1 and sun_r46_c2.
