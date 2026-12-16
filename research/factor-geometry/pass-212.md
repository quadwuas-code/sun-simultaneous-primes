# C212: A second adaptive answer and four-variable shift sums

**R41 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 compares with an answer chosen by a different row. C2 isolates signed sums on regular stationary branches including the two cofactor directions. These are reductions; no prime-pair conclusion.

## C1. Compare with a different row's adaptive answer

Use [C211](pass-211.md)'s limiting measures. Write $\lambda^+,G^+,\mu^+$ for adjoining a second record $\xi'$ with law $\beta_v(d\xi')$ to the respective measures. This operation commutes with weak limits on these recorded spaces, by testing finite sums of products. Put $w'=w_{\xi'}(z)$. For **any Borel selector** $t=t(v,\xi',w')$ in the set component of $\xi'$, put
$$
 \Psi=(v,\xi,w,s,\xi',w',f_s(z),f_t(z)).
$$
Then
$$
 \boxed{\displaystyle \mu^+\{f_t(z)=0\}=\lambda^+\{f_t(z)=0\}=0,\qquad
              \Psi_\#\lambda^+\le C K_0\,\Psi_\# G^+.} \tag{287}
$$
The selector is not allowed to see the tested row's signature or the entire $z$. The image bound, once proved, does permit weighting by all the displayed variables.

First use a selector continuous except on a null set under the three limiting measures. At finite stages, given the cell and comparator row-band, it chooses an admissible signature using just the first class modulo $e'$, by (285). Realize it by a modulus $d'$ divisible by $e'$, at most $D$, chosen once in this class. For each $b>0$ the cell prime mass at $F_{d'}<b$ in this class is at most $b/(J_T\varphi(e'))$: there are $\varphi(d')/\varphi(e')$ lifted classes. Sum and average to get at most $b$ in all. Use [C208](pass-208.md)'s uniform wave approximation and weak convergence on open intervals about zero (with arbitrarily small slack) to get $\mu^+\{|f_t|<b\}\le b$. The hit null assertion follows from common prime domination after adjoining the independent record.

For the image bound, fix the cell, both rows and bands, the first classes at both moduli and the tested $d$. Under the reference, the compatible final classes correspond precisely to unit classes modulo $[d,d']$. Both first answers are then fixed. Apply [C210](pass-210.md)'s lift bound with factor $b_d$ at each such class, keeping $F_d,F_{d'}$ in the test. There is no product of costs for the first answers: $e\mid d$, $e'\mid d'$. Sum over the compatible classes exactly once for each tested modulus, use $b_d/K_0$ in the definition of $G$ and average over the second row-band. This proves the comparison on nonnegative continuous image tests in the limit, hence on Borel sets. In both arguments the convergence for almost everywhere continuous maps follows by the usual weak convergence criterion on continuity sets.

For completeness approximate an arbitrary selector by such ones. Use the sum of the three limiting input laws on $(v,\xi',w')$. For each $j$, approximate its desired length-$j$ binary prefix by one constant on pieces of a finite continuity partition, with error probability $<2^{-j}$ (use regularity and balls with null boundary). In the compact set component of $\xi'$ choose a sequence agreeing as far as possible with that proposed prefix, breaking ties by the lexicographically first completion. This choice for a fixed prefix is continuous: every finite output prefix is determined by the occupied prefixes to a sufficiently large finite depth. Thus it is admissible even at finite stages, and the selectors converge in measure to $t$ under all three laws. Continuity of the wave evaluation passes the image bound and the open-interval bound to $t$. This proves (287) without a bound on the number of different first queries. It remains to organize these comparisons so that the moving zero sets seen by the tested hits are covered.

## C2. The joint lattice test, including the cost of thin angular sectors

Take [C211 (286)](pass-211.md), with $s=R-.0005045$ and $\Delta=q-.0005045>0$. Use $U=S^2$, $\rho=U/\sqrt N$, a smooth second disk as in [C208](pass-208.md), and dyads
$$
 B\asymp X^\beta,\quad |u|\asymp X^{-a}S/V_0,\quad |v|\asymp W\rho,\quad
 W=X^{-b_0},\quad w=v/(W\rho),\quad Y=\Lambda|u|W\rho.
$$
For $\xi\in\mathscr L^*$, set $p=\xi/Y$ and
$$
 \Phi(z,w,d)=\frac{\Delta_u\Delta_{W\rho w}[\kappa x^{-1/2}\phi_\eta(H_d z)]}{|u| W\rho}.
$$
On a branch with $\nabla_z\Phi=p$ write $Q(w,d)=\Phi(z,w,d)-p\cdot z$ at this stationary point. As in [C209](pass-209.md), write $b(w,d)$ for the smooth amplitude evaluated there times the Gaussian signature factor and $|\det\Phi_{zz}|^{-1/2}$. This includes $a(d)$ of (286), the second difference weight after factoring out $U^{-2}$ and the bounded Poisson normalization. We use the fixed finite chart partition of [C178](pass-178.md), extended in the compact parameters. On folds partition further by limiting angular distance $\asymp m^2$ with $m=X^{-j}$ as in [C210](pass-210.md); take $j=0$ on regular charts. Sum each branch only over this part of its chart, with smooth cutoff at the support boundary.

For the assigned bound it suffices, at every fixed window, $u,p$ with $|p|\asymp1$ and chart and branch, to prove
$$
 \boxed{\displaystyle
 \left|\frac1{(UW)^2 C^2\eta}
   \sum_{w\in(W\rho)^{-1}\mathscr L,\ d\in\mathscr C_\gamma}
       b(w,d)e(YQ(w,d))\right|
 \ll X^{o(1)}m^{3/2}X^{-\delta},\quad
 \delta=7\Delta-5a-3b_0-4\beta-1.5j>0 .} \tag{288}
$$
This is a sufficient test, **not** a claim of cancellation. In particular the largest saving requested here is $.0146985+o(1)$, without absorbing a separate full cost per small square.

### Range and stationary errors

By [C207](pass-207.md) we may take $\beta\le.00245$ and $a\le.00210$. Its bounds apply to the first correlations using the aligned disk: the shears have bounded norm and inverse, hence turn disks into ellipses with comparable counts, including the small-radius and angular estimates. In its distortion tail use C211's larger $B$ and the second moment over windows. These removals are made **before** squaring the remaining first correlations. We may then take $b_0\le.005$ and $j\le.010$. To check this put $y_*=2b-\tau-d_{\rm mod}+3s$, with $b,d_{\rm mod}$ the slot and modulus exponents of C180. Then
$$
 Y=X^{y_*-a-b_0+o(1)},\quad
 W^2 Y/N=X^{-4s+7\Delta-a-3b_0+o(1)}.
$$
On the indicated ranges $\log_X Y\in(.1697,.1867)$, $Y/(B\sqrt N)\gg X^{.019}$, $B(Y/W)^{1/6}/U\ll X^{-.024}$ and $\epsilon=\eta+S/V_0+\rho\ll X^{-.0859}$. Check by clipping the [C196](pass-196.md) vertices at $q=.0005045$ and testing both endpoints of each dyadic variable. For each $d$ the change of strip coordinates to $H_d z$ carries the [C202](pass-202.md) rotating-ray calculation to the present one by bounded linear maps. Thus C208's absolute bound on discarded small second shifts and near-fold terms applies: $3(.005)$ and $1.5(.010)$ both exceed $7\Delta$. Zero difference, small parameter and zero frequency fit as there, with $U^{-2}=X^{-4s}$. The discarded regions need no cofactor cancellation.

On the remaining charts use C209's stationary argument with $R_*=Y^{-.42}$ and **forty** integrations by parts. The least singular value near a stationary point is $\gg m$; $Y^{.16}m^2\gg X^{.0071}$, so the integrated errors there and the Taylor errors $O(X^{o(1)}(R_*^3+YR_*^5))$ fit $Y^{-1}X^{-.015}$. The main terms have $|b|\ll X^{o(1)}m^{-1/2}$. At each $d$ the angular restriction costs a fraction $O(m^2+B/(UW))=O(m^2)$ by C207's sector count, since $UW/B\gg X^{.048}$. The normalized number of $d$ is bounded by C211's lattice count. This gives the trivial $X^{o(1)}m^{3/2}$ in (288), paying all scales with $\delta\le0$.

### Conversion to energy

There are $O(Y^2/N)$ relevant nonzero dual points, with rapid tails by parts. Thus (288), restoring $W^2/Y$, bounds the normalized second disk square for each fixed $u$ by
$$
 X^{-4s+7\Delta-a-3b_0+o(1)}m^{3/2} X^{-\max(\delta,0)}
 \le X^{-4s+4a+4\beta+o(1)}
$$
per dyad, including the previously paid errors. Here use C211's Cauchy only in $d$ at fixed $u$, taking the square root **before** the first-difference average. The first dyad has probability $O(X^{-2a})$ by the same sector estimate. The cost per window is then $\ll X^{-2s+o(1)} B^2$, summable with C211's second moment in normalized mean. Its reduction from the full signed square using C205's exact shared-prime convolutions would give the assigned bound. No independence of determinant labels has been used.

**Mutual checks.** C2 checked C1's admissible selector approximation, conditional lifting, comparator null set and image domination. C1 checked C2's aligned per-shift Cauchy, clipped ranges, discarded terms, stationary errors and four-variable normalization. Internal only. Signed: sun_r41_c1 and sun_r41_c2.
