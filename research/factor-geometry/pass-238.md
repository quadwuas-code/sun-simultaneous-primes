# C238: Countably many observations and length-sensitive inverse costs

**R46 Persistent. 55/100 (+0) on every-start prime pairs.** C1 keeps all observed changes when the relevant density is captured in the limit. C2 lowers the signed threshold by spending inverse costs only on short second differences where needed. Both are classical; neither proves a prime pair for every start.

## C1. A countable sequence of changes, not a bounded number

Keep [C236](pass-236.md)'s classical setting, $[b,b']\le D^{11}$, sector, ceiling and actual fees. On each path record the core subgroup, **all** (335) changes in order, then the terminal subgroup $H_s$, repeating it forever. Write $A_m$ for the $m$th observation, $A_0=1$. Let $G$ be the marked reference submeasure (all paths sampled, restricted to $F_d<\kappa$). Along sequences as in C236 a sufficient condition for vanishing marked hit mass is
$$
 \boxed{\quad\lim_{m\to\infty}\limsup\int
        |F_{A_m}-F_{H_s}|\,dG=0.\quad} \tag{339}
$$
For instance it suffices that each fixed character visible at termination already be visible by a tight rank on marks, by the summable coefficient tail. No tightness of the **total** number of changes is required. Products still count in deciding changes, and (339) is not asserted for unrestricted histories.

### A single limit for all horizons

Encode each subgroup by its membership bits and all finite-depth continuation records from [C214](pass-214.md). Formally start at the bits and recursively append the compact set of possible next records of the preceding depth, allowing all containing subgroups in the cell family. The full next set is determined by its consistent finite projections: any finite prefix is decided at some finite depth. Thus the same compact binary encoding, continuity of the next-set map in Hausdorff distance and approximation of admissible children hold by diagonal extraction. Record all finite prefix laws and coefficients in the cell data $v$; take joint weak limits including all histories $\mathcal H$ and separately the terminal record and answer.

Write $f_m$ for C236's continuous limiting evaluation at $A_m$. Membership bits increase, so $f_m\to f_\infty$ pointwise. On marked hits $f_{H_s}=0$. By C236's image comparison the hit marginal on $(v,\mathcal H,\text{terminal record and answer})$ is dominated by a constant times the corresponding marginal of $G$: first use finitely many records, all answers fixed by the terminal projection, then extend to Borel sets. The evaluations are measurable on these data by the recorded phase laws. Thus (339) gives $f_\infty=0$ on hits. We now omit the separate terminal record.

For any deterministic Borel policy using $v$ and its own projected history, let $K(v,z)$ indicate that its limiting evaluation is zero. At each finite horizon the comparator null estimate before sending the threshold to zero gives prime mass $\le t$ at absolute evaluation below $t$, by C236 and C214's continuity extension. Monotone membership gives convergence of evaluations here too. Fatou and then $t\downarrow0$ make $K$ prime-null and hence hit-null. C236's comparison on $(v,\mathcal H)$ together with this comparator's limiting evaluation holds by first testing continuous functions at finite horizons and then taking bounded limits and extending to Borel events. Only two terminal projections are needed at any finite comparison, regardless of the two horizon lengths.

### Realize the tested law by deterministic policies with independent seeds

Let $R$ be the limit of the **all-path** reference, so $G\le R$. Given $v$, history through $m$ and the next record (before its answer), the phase law in $R$ is $w_{A_m}$ by C236's stopped identity at each fixed horizon. It is therefore unchanged on learning that next record. Generate the law by drawing $z$ from the cell reference $\nu_v$, then sampling each next record from its conditional distribution given just $v$ and history, and evaluating its answer from $z$. This works by induction on finite prefixes. Use one independent uniform per step and [C213](pass-213.md)'s Borel binary sampling, with admissible fallback. Every fixed seed sequence $u$ thus defines a deterministic policy, with event $K_u$ as above.

The posterior on seeds given $(v,\mathcal H,z)$ uses only $(v,\mathcal H)$: take the product, step by step, of the uniform seed laws conditioned on the sampler's input and chosen output. Indeed for every finite prefix this is the conditional law by successive sampling; later choices use fresh seeds and the recorded inputs only. Testing finite seed cylinders against arbitrary finite history cylinders proves the assertion at infinite depth. Append this same kernel to $G$ and the hits. It preserves the image comparison since it uses only recorded history and cell. The sampled choices match the recorded ones almost surely also on hits by history domination; answers there are still the recorded functions of $z$. Thus $K_u=1$ on augmented hits. The augmented $G$ on $(v,z,u)$ is dominated by $\sigma(dv)\nu_v(dz)\,du$ with $\sigma$ the cell law, and the hit seed marginal is dominated by a constant times $du$.

Finally choose countably many fixed seeds $u_i$ whose events approximate $K_u$ to $\epsilon$ in $L^1(\sigma\nu)$ for almost every $u$, by separability. Assign the first such index, a Borel partition of seeds up to null sets. On each piece the hits ignore $K_{u_i}$; by image comparison their mass is at most a constant times the augmented $G$-mass of disagreement with $K_{u_i}$ there, since $K_u=1$ is an event of the recorded history on the augmented laws. Sum and use the independent product bound to obtain $O(\epsilon)$, proving (339)'s implication. Uniformity over the permitted choices gives the same rowwise conclusion as C236, not prime quadratic partners at every start.

## C2. Use three grids on the short row and split the long inverse by length

Keep [C237 (338)](pass-237.md)'s full classical signed setting. Then
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{.001820+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.00041}}\mathcal B_{ff'}\ll X^{.001000+o(1)}.} \tag{340}
$$
Here and below $F$ denotes [C236](pass-236.md)'s first split expression, not a subgroup density.

### Two inverse refinements

First, in [C220 (305)](pass-220.md) keep $\theta_2 v_*$ in place of $v_*$: the retained length in the second test multiplies the **whole** first bound by $\theta_2$. Use this also on the complement of [C224 (313)](pass-224.md)'s three-grid region, with [C229](pass-229.md)'s constant planar or mixed minor. For $ZR_0<1$ the trivial bound is paid by $v_*^2$ since $v_*=M_* /(ZR_0)$. For $v_*>M_*\theta$ use the same constant two-minor alternative everywhere; $\theta\theta_d\le v_*\theta_d$ and $v_*\theta M_*\le v_*^2$. Otherwise keep C224's proof with its **unexpanded** factor $\theta_d$ on the two-grid mean. Thus the stand-alone inverse $v_*$ in (313) and in the complementary estimate can everywhere be charged as $v_*\theta_d$ plus the already budgeted terms, since $\theta\le\theta_d$. No angular estimate enters this improvement.

Second, on [C235](pass-235.md)'s second rectangle put
$$
 b_*=2\rho-3j,\qquad A_0=D_2+\rho+3j,\qquad
 A'=\max(A_0,2p+3j),\qquad A_{\rm inv}=\max(A_0,A'-1.5b_*).
$$
Use threshold $\lambda=X^{-A_0}$ for relative second lengths $t_2>C X^{-b_*}$ with large fixed $C$, and $X^{-A'}$ otherwise. Indeed by [C233](pass-233.md)'s radial separation the planar determinant is bounded away from zero throughout the enlarged box in the former case. Only the spatial linear area estimate is needed there, and $A_0$ suffices. Else keep the old two area costs with C235's spatial improvement. Perturbations still use $A'$.

In the inverse terms $v_* M_*^2\theta\theta_d/\lambda$ and $v_* M_*^2\theta^2/\lambda$ the actual relative size factor is $(t_1t_2)^{1/2}$. The second rectangle has mass $O(X^{-b_*})$ on the shorter differences by [C226](pass-226.md)'s strip bound, so the average uses $X^{A_{\rm inv}}$ instead of $X^{A'}$. All other inverse terms can keep the old threshold with their original moments. This uses only **length**, not any pointwise small-determinant angular gain, on inverse terms.

### Shift checks

Take $s=R-.000910$, $\Delta=q-.000910$ and [C227](pass-227.md)'s simplex with $.01186$. As in C237 use C205 if $\Delta\le0$; otherwise both optimized margins exceed $.016$, $7\Delta/3<.0049$, $.17038<y<.18540$, $Y/(B\sqrt N)\gg X^{.019}$, $B(Y/W)^{1/6}/U\ll X^{-.0250}$ and $\epsilon\ll X^{-.0867}$ on the initial ranges. On $\delta>0$ take the first line for $F<-.00270$, else C237's scaled first rectangle with
$$
 K=.00612+.32j+.12F,\quad\omega=.87j,\quad\kappa=K-\omega.
$$
Then $\kappa-\omega>.00035$, $\delta-\kappa>.00223$. On the rectangle with $F<.008$ use C237's nonradial short calculation: in its nine-margin order the lower bounds are
$$
 .01443,\ .00908,\ .00429,\ .00236,\ .04075,\ .00108,\ .00518,\ .00046,\ .02512 .
$$

For $F\ge .008$ take C236's radial short line with $h=4\kappa$, $t_s=y+5\kappa-\omega+6j-2l$. Use its $u_s,v_s$ and put $P_s=h-u_s-v_s$, $D_s=h-2u_s$, $p_s=\max(0,P_s+3j)$, $A_s=2p_s+3j$. Apply **three grids** at $\lambda=X^{-A_s}$ with the radial slot second. The first complementary area is paid by C235's spatial test since $A_s\ge D_s+3j$. The second is
$$
 \ll X^{-u_s-v_s}\big(X^{3j-p_s}+X^{-\kappa+\omega}\big)
$$
after removing $X^{h-4\delta}$ by C236's sector count with scaled width. Keep C234's centering with displacement $O(X^{h+3j}/L)$ and charge all inverse terms without angular savings. Clipping at $F=.008$ and testing both alternatives for $p_s$ gives
$$
 \begin{aligned}
 u_s&>.01410,&v_s&>.00875,&\kappa-\omega-P_s&>.00084,&v_s-D_s&>.00821,\\
 2l-2h-19j-A_s&>.02318,&.0867-13j-A_s&>.03979,\\
 t_s/2-10.5j-P_s-A_s&>.00507,&t_s-12j+v_s-A_s-h&>.03573,\\
 t_s/2-10.5j+u_s-h&>.01663,&t_s-12j-h&>.04729,&t_s/2-4.5j-h&>.01480 .
 \end{aligned}
$$
The full first rectangle fits by $l-2\delta+K-6j>.04287$ here. These margins pay the direct cost and C225's inverse tests on this row. At the origin the old short two-grid margin $2u_s-h$ would be $-.0023616$.

### Long differences

Use C237's remaining split, clipping the simplex on both sides of $F=-.00270$ and then by the relevant signs of $D_1,D_2$. For $D_2\le0$ the five general bounds in C237's order are $u>.01358$, $v>.00823$, $j<.00791$, $l-2\delta-8j>.00174$, $t/2-4.5j-4\delta>.00011$. For $D_1>0$ here $2p\le D_1\le2\delta$ with $p=\max(0,P)$, and the next three lower bounds are $.02613,.03027,.00059$. Hence one or two grids suffice.

For $D_2>0$ use $\eta=.00050$. Keep C235's thirteen margins except that the ninth and last now read
$$
 t'/2-10.5j-P'-A_{\rm inv}>0,\qquad t'/2-4.5j+v'-4\delta>0.
$$
Testing all branches of the maxima, the lower bounds in order are
$$
 .00273,\ .00765,\ .01066,\ .000048,\ .01405,\ .00870,\ .04039,\
 .04553,\ .00020,\ .02847,\ .00500,\ .03561,\ .01221 .
$$
For example at the origin the ninth margin goes from $-.001299$ to $.000201$. This pays the normalized fourth power everywhere. Restore support and amplitude after fourth roots, [C212](pass-212.md)'s square root before averaging and [C206](pass-206.md)'s weighted Cauchy after the signed root square with [C205](pass-205.md)'s exact shared-prime weights. Summing $X^{.001820+o(1)}g^{-3}$ on the stated tail proves (340). The smaller divisors are open. C230's local smooth-operator count becomes $\ll X^{.001800+o(1)}$ per indicated interval and remaining dyad, not a count of Sun exceptions.

**Mutual checks.** C2 checked the infinite record limit, posterior seed construction, comparison and measurable cover. C1 checked both inverse refinements, the radial three-grid row and the clipped margins. Internal only. Signed: sun_r46_c1 and sun_r46_c2.
