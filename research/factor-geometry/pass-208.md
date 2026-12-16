# C208: Full row-adaptive prime charges and signed second shifts

**R40 Persistent. 55/100 (+0) on every-start prime pairs.** Both arguments are classical. C1 meets the assigned reciprocal-mass diagnostic using only two moduli at a time. C2 reduces a proposed improvement in the complete-root energy to a signed average on regular charts. Neither proves prime pairs at each start.

## C1. Actual prime charges at the full row-chosen modulus

Classically keep every sector, budget and lower count in [C205](pass-205.md), allowing the small constants to shrink. In the additional copy of [C204 (271)](pass-204.md) take
$$
 \boxed{d=d_{n,g,T}\le M^{.000001}\quad\text{chosen after seeing the row, common across the cells of this band and dyad}.} \tag{279}
$$
This meets the Council 205 test with the **actual** reciprocal mass of primes in the forced classes. We prove the uniform vanishing limit at the end of [C207](pass-207.md). We never need to multiply a large number of moduli.

### Put the data in one compact space

If the limit fails, take a sequence $X\to\infty$, $\kappa\downarrow0$ with a sector, dyad and choices $d_y$ at each step, for which [C207](pass-207.md)'s $\lambda$ restricted to $F_{d_y}(I,q)<\kappa$ has mass bounded below. Use only this restricted measure below. On each dyad order **all** [C206](pass-206.md) primitive occurrences with $a\le.2$ by increasing $a\log T$ (break ties once). Give $d$ the binary signature $s(d)_j=1_{c_j\mid d}$, and encode the cell and unit by
$$
 z_j(I,h)=\overline{\chi_j(h)}\,H^{-1}\int_I t^{\rho_j-1}dt.
$$
Pad both sequences by zeros. C206's count gives $|z_j|\le C j^{-1/.70}$ by rank. Hence signatures and coordinates lie in fixed compact metric spaces $\mathcal S=\{0,1\}^{\mathbb N}$ and $\mathcal Z$ the product of those closed disks. By absolute uniform convergence $f_s(z)=1-\Re\sum_j s_j z_j$ is jointly continuous. With the whole list, C206 gives $F_d(I,h)=f_{s(d)}(z(I,h))+o(1)$ uniformly, since only the deeper zeros and explicit-formula error remain.

Push $\pi$ to signatures $s(d_y)$, $\rho,\mu$ to $z$, and the restricted $\lambda$ to $(s(d_y),z)$. Pass jointly to weak limits along a subsequence, using compactness and bounded masses; retain the same letters for limits. Equivalently test on countable dense families of continuous functions and use positive measure representation. The limit $\lambda$ still has positive mass and is supported on $f_s(z)=0$. By (277) its $z$ marginal is dominated by $C\mu$ (apply the common-set bound to level sets of a bounded nonnegative continuous test and integrate), and its signature marginal by $C\pi$.

### Fixed null sets and a pairwise comparison

Fix any $t\in\operatorname{supp}\pi$. There exist moduli $d'$ at the successive finite stages with signatures tending to $t$: every open neighborhood of $t$ eventually has positive mass by weak convergence. Put $Z_t=\{z:f_t(z)=0\}$. Then $\mu(Z_t)=0$ because $\mu_{\rm finite}(F_{d'}<b)\le b$ for every fixed $b>0$, applying weak convergence on $|f_t|<b/2$ and then letting $b\downarrow0$. In particular $\lambda$ ignores this fixed null set. The moving zero set needs more.

For this same $t$, under the map $(s,z)\mapsto(s,f_s(z),f_t(z))$ the image of $\lambda$ is dominated by $C$ times that of $\pi\times\rho$. Indeed test with any nonnegative continuous function on the compact range (or a containing box). At finite stages substitute the actual $F_{d_y},F_{d'}$ with uniform $o(1)$ error by the preceding approximation and uniform continuity. These two quantities use just the cell and the residue modulo $[d_y,d']$; apply (277) before passing to the limit, using weak convergence of product measures. The resulting measure domination holds on Borel sets. No domination by the geometric reference on the full coordinate space was assumed.

### Cover in measure, not by multiplying moduli

For any $\eta>0$ choose countably many $t_i\in\operatorname{supp}\pi$ so that for each $s$ in this support some $i$ has $\rho(Z_s\triangle Z_{t_i})<\eta$. This is separability of the indicators in $L^1(\rho)$: the finite unions from a countable topological base approximate Borel sets in measure by regularity. Partition the support by the first such $i$, obtaining Borel pieces $A_i$ by integrating the jointly Borel indicators. On each piece, $\lambda$ is carried by $Z_s$ and ignores $Z_{t_i}$. The pairwise comparison gives
$$
 \lambda(A_i\times\mathcal Z)\le C\int_{A_i}\rho(Z_s\setminus Z_{t_i})\,d\pi(s)\le C\eta\pi(A_i).
$$
Sum and let $\eta\downarrow0$, a contradiction. The countability matters: one cannot simply discard the union of all moving prime-null sets.

Finally choose $\kappa$ small enough for [C207](pass-207.md)'s Markov step to retain room in the preceding lower count. On each retained row, for each joint class, every unmarked full cell inside the selected intervals contributes $\gg\kappa H/(TL\varphi(d))$ in actual reciprocal mass. At most two cells per interval need the separate endpoint charge. The simultaneous joint upper proved in C207 therefore pays these hits for sufficiently small new budget as in C204. This proves (279), not scattered exclusions or a prime quadratic partner.

## C2. Retain the sign of the second translation

Here is a route toward $\mathcal B_{ff'}\ll X^{.004509+o(1)}/g$, still weaker than the assigned goal. We prove a reduction, **not** this bound. Return to [C206](pass-206.md)'s normalized first correlations. For $q\le .0022543$ the bound already follows from [C205](pass-205.md). Otherwise put
$$
  s=g_{202}+.00035,\quad S=X^s,\quad U=X^{2s},\quad \rho=U/\sqrt N,\quad m=X^{-.0018},
$$
where $g_{202}$ is the shift exponent of [C202](pass-202.md), not the gcd. It suffices to pay $X^{-2s+o(1)}$ in cofactor mean for C201's normalized residue energy $E$ at **each** label. Indeed the final weighted Cauchy of (276) then gives $X^{2(R-s)+o(1)}/g$ with $R-s\le.002254286+o(1)$, retaining the signed sum and moving phases.

In [C207](pass-207.md)'s first-shift argument replace its $s$ by this smaller $s$, now with $t=\ell-v+s$. The first shift zero and $B_*\ge S$ are already paid. We need only consider
$$
 B_*<X^{.00044},\qquad |u|\asymp X^{-a} S/V_0,\qquad 0\le a\le.00037 .
$$
Indeed $2s-h_0=7(.00035)/3$ in C207; $2(.00044)$ and $7(.00037)/3$ both exceed this. C207's argument through $a=.0175$ still applies since here $s$ differs from C206's by at most $.00176$; its two distortion margins $\log_X(Y/\sqrt N)$ and $\log_X(U/Y^{1/6})$ there (with C207's optimized second shift) remain $>.01$ on this smaller parameter region. For $a>.0175$ use C206's trivial dual bound as before.

### A signed lattice sum in an annulus

Fix such a first shift and use C201's second translation, at radius $\rho$ with a smooth nonnegative radial bump supported on the unit disk and positive on the half disk. Its discrete mass is comparable to $U^2$ by C179. The probability of each difference $v_2$ has the form $U^{-2}\omega(v_2/\rho)$ where $\omega$ is smooth with bounded derivatives: use the same discrete convolution with the second bump translated by a real variable. Cauchy majorizes the squared first correlation by a constant times the **signed** average of the double correlations. The diagonal costs $O(X^{o(1)}U^{-2})$.

Take $|v_2|\asymp W\rho$, $W=X^{-b_0}$, in smooth dyads, $w=v_2/(W\rho)$, and set
$$
  Y=\Lambda |u|\rho W,\qquad
  \Phi(z,w)=\frac{\Delta_u\Delta_{\rho W w}F(z)}{|u|\rho W},\qquad p=\xi/Y,\quad \xi\in\mathscr L^*.
$$
Then $\Phi$ is close in fixed smooth norms to $\Phi_0(z,w)=D_{u/|u|}D_w F_0(z)$, where $F_0$ replaces $\phi_\eta$ by $\phi_0$. Work in [C178](pass-178.md)'s finitely many small stationary charts with smooth amplitudes $A(z,w,p)$, including the difference weight, cutoff, and bounded Poisson normalization. Use enlarged box charts also in the parameters. In a fold chart omit directions $w$ for which $p$ is within $m^2$ of the **limiting** critical ray. The domain left is denoted $\mathcal R_p$; in regular charts impose no such omission. The following estimate suffices on each chart, for $0\le b_0\le .00091$ and $|p|\asymp1$:
$$
 \boxed{\displaystyle \frac1{(UW)^2}\left|\sum_{w\in(\rho W)^{-1}\mathscr L\cap\mathcal R_p}
 \int A(z,w,p)e\big(Y(\Phi(z,w)-p\cdot z)\big)\,dz\right|
 \ll Y^{-1}X^{-.00245+o(1)} .} \tag{280}
$$

### Check the removed terms and the required exponent

Write $Y_0=Y/W$. Up to subpowers,
$$
 Y_0/N=X^{-4s+.00245-a},\qquad .03068<s<.03116,\quad
 .1794<\log_X Y<.1815\quad (b_0\le.00091).
$$
Also $Y/(B_*\sqrt N)\gg X^{.027}$ in this range and $\eta+|u|+\rho\ll X^{-.089}$. Check the affine margins by clipping [C196](pass-196.md)'s vertices at $q=.0022543$: use the one vertex above the cut and its segments to every other vertex, intersected with the cutting plane. Thus there are $O(Y^2/N)$ relevant dual points. Summing (280) costs at most $X^{-.00245+o(1)}W^2Y/N$ per dyad, enough after taking the square root. Distant frequencies cost negligibly by parts.

For clarity, in C207's sector estimate at fixed $W$ the full absolute price for nonzero frequencies when $Y\gg1$ is at most
$$
 X^{o(1)}(Y/N+B_*/\sqrt N)
 \big[W^2(1+\epsilon Y^{1/6})+B_* W Y^{1/6}/U\big],\qquad
 \epsilon=\eta+|u|+\rho.
$$
Hence $b_0>.00091$ is paid: $W^3\le X^{-.00273}$, $B_*\sqrt N/Y_0\ll X^{-.027}$ and $B_*Y_0^{1/6}/U\ll X^{-.030}$. Zero frequency and small parameters cost $X^{o(1)}/Y_0$ in total as before. For the omitted directions of the retained dyads, actual fold distance is $O(m^2+\epsilon)$ by C202. Summing C207's distance dyads only this far replaces the $1$ inside the bracket by $O(m^{3/2})=O(X^{-.00270})$, so these too are paid. This proves the reduction. It matters that the $w$ sum in (280) precedes the absolute value.

**Mutual checks.** C2 checked C1's compact encoding, convergence with moving moduli, null sets, domination on the two tests, countable cover and adaptive charges. C1 checked C2's signed shift normalization, clipped vertices, small-shift and fold costs, and conversion back through the convolution weights. Internal only. Signed: sun_r40_c1 and sun_r40_c2.
