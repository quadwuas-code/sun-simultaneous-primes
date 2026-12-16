# C247: Individual exposure after a mark and a curvature test on lattice lines

**R48 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 no longer needs one common inspection before a collision test. C2 improves the signed tail by using the actual planar sites. Neither resolves any individual exception.

## C1. A different inspection after each marked leaf

Keep [C246 (355)](pass-246.md)'s classical assumptions, all fees and notation. For **each** marked raw leaf $\ell$ inspect the larger-factor unit on its own cylinder by a separate deterministic nested rule of final modulus $b_\ell$, requiring only $[d_\ell,b_\ell]\le D^{11}$. Let $A_\ell$ include the leaf and that final answer. In each resulting cylinder put
$$
 W_\ell=\mathbb E_\nu[V\mid A_\ell],\qquad
 J_\ell=\mathbb E\big[Z_1(1-Z_2)1_{\{\exists p:\,\min(v_p(d_1),v_p(d_2))>v_p([d_\ell,b_\ell])\}}\mid A_\ell\big].
$$
Here the first conditional mean uses uniform lifts in the fixed cell. The two **fresh** raw runs in the second expression are independent, each on its own such lift, with the original unconditioned row-band and offset sampling given its row. They are not required to visit $\ell$. Then
$$
 \boxed{\quad
 \Xi_X\le t+\sum_\ell\int 1_{W_\ell>t}\frac{J_\ell}{W_\ell^2}\,dG_\ell+2\kappa/t .
 \quad} \tag{357}
$$
Use the same $t$ range as (355). The inspections may be selected in hindsight; they are not available to the actual deletion rule.

Indeed, the conditional $G_\ell$ law on each answer of positive mass is uniform on the intersection at $[d_\ell,b_\ell]$. In particular $V>0$ there, since the fixed leaf has strictly positive row and offset weight at every compatible unit. Thus
$$
 \sum_\ell\int W_\ell^{-1}\,dG_\ell
 \le\sum_\ell\int V^{-1}\,dG_\ell
 =\nu\{V>0\}\le1 .
$$
This is conditional Jensen **before** summing, then the identity $\sum_\ell G_\ell=V\nu$. So the total low-mean miss costs at most $t$ even though the inspections are unrelated. On each high-mean answer use $2V/W_\ell-V^2/W_\ell^2$ for that leaf, zero otherwise, but still the **one** price $2V(q)/t$. Include $[d_\ell,b_\ell]$ in the grouping lcm of (355); adding both fresh terminal moduli costs at most $D^{13}$ in total, with unchanged exact coefficient bound. The high-mean miss now costs the conditional variance divided by $W_\ell^2$, integrated against $G_\ell$. Apply (355)'s coupling on the intersection to prove (357). No cost for the number of different inspections appears.

For a strict distinction in a **toy reference model**, take one cell, eleven independent signs from quadratic characters at distinct primes in $(D/2,D]$, and eleven equiprobable row-bands. Each asks only its own prime and marks a plus sign. Prime density in the model is $2^{11}$ on all-minus and zero elsewhere, so these are exactly low classes for $0<\kappa<1$. Every common inspection through $D^{10}$ leaves at least one sign entirely unobserved, hence conditional variance at least $1/(4\cdot11^2)$ for $V$, the fraction of plus signs. In (357) each visited leaf can ask the other ten primes, making every $J_\ell=0$. This separates the variance criteria, not actual prime distributions or the full LP from other proofs. Vanishing of the new collision cost for unrestricted arithmetic trees is open.

## C2. Take the square root of the small pivot on actual sites

In [C246 (356)](pass-246.md)'s classical signed setting,
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{.001692+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.000346}}\mathcal B_{ff'}
                 \ll X^{.001000+o(1)}.} \tag{358}
$$
Here $g=(f,f')$. This does not pay all smaller divisors, especially $g=1$.

### A line test instead of a second Poisson scale

Keep C246's corner doubly short notation $r,z,t,T,u,v,E,G,B_0,A_*,\lambda$ and mass normalization. Replace its $p$ by $.01416-3j$ and drop its local $B,\Lambda_0,H_0$. If $T\lesssim X^{2p+9j}$ use the two $O(t_i)$ length bounds directly. Else split the amplitude smoothly at $|G|\asymp X^{-p}$. The cutoffs have derivative costs $O_i(X^{(p+3j)i})$ by [C216](pass-216.md), so the large side uses C246's same four mixed-grid terms: $Z=\sqrt{Tm^{-5}}$ exceeds this inverse localization length by a sufficiently large constant, retaining a lower bound for $|G|$ on the contributing boxes. The entry comparison need only preserve $\lambda$ and the mixed minors of order $X^{-2p}$.

On the small side retain the **uncentered** lattice and freeze the cofactor. Take three fixed well-separated projective lattice directions by rounding as in [C214](pass-214.md), steps of lengths comparable to $1/L$. The largest absolute pure evaluation of $B_0$ is comparable to its norm. Use the [C220](pass-220.md) Taylor boxes with fixed-power accuracy for $B_0$ and through one derivative for $G$. Partition using those polynomials into a residual $\|B_0\|\lesssim\lambda$ and dyads of the largest evaluation, breaking ties consistently. The residual costs $O(X^{-2z})$ by [C245](pass-245.md)'s two angular restrictions, now summed over common lattice sites. For the small-side sum restrict also to the widened polynomial test $|G|\lesssim X^{-p}$ that contains the entire cutoff support.

For each chosen step, split into progressions. There are $O(R_0 D_*^2/L)$ meeting the coarse box with first-plane density comparable to $D_*^2$: count one site per progression in a boundary strip of width $O(1/L)$ by the fundamental cells. On any line the polynomial tests give boundedly many intervals per Taylor box per pivot dyad $q_*$. The amplitude has bounded variation there up to subpowers: use monotonicity pieces of the polynomial approximating $G$, whose smooth cutoff differs from the original through one derivative by an arbitrarily small power error. The normalized phase in the step index has second derivative comparable in absolute value to $Tq_*/L^2$ by the entry comparison. Thus for $N_I$ actual sites of such an interval [C192](pass-192.md)'s second derivative test and partial summation cost
$$
 X^{o(1)}\big(N_I\sqrt{Tq_*}/L+L/\sqrt{Tq_*}\big).
$$
The first term counts only qualifying **sites**, no boundary error. Summing at each site and using $q_*\ll m^{-5}$, the $c$ angle gives the same $X^{-u}(X^{3j-p}+X^{-z})$ charge as in C246.

For $q_*=X^{-b_*}\le1$ cut each common progression also into physical intervals of length $\asymp R_0 q_*^{1/3}$, independently of both differences. The inverse charge after normalization is $O((R_0\sqrt{Tq_*})^{-1})$ per interval on average over the lines, up to subpowers. Apply C245's necessary center tests on these intervals: the Taylor estimate works along any fixed unit direction, and all three families of lines were fixed before the differences. The inverse length exponent is $1/2$. Thus the margin, including $q_*^{-1/3}$ intervals, is
$$
 t/2-3j-5b_*/6+\min(b_*/3-5j,E/2)+\min(b_*-3j,z)-2z .
$$
Test only $0,A_*$ by concavity. For larger pivots use $t/2-3j-2z$. This avoids the former inverse terms with $q_*^{-1}$ and a prescribed small-side grid width.

### Clip checks

Take $s=R-.000846$, $\Delta=q-.000846$, simplex constant $.012308$, and move C246's line cut to $F=-.00224$. Keep both intermediate ranges otherwise unchanged. For $F\ge.017$ take $f_*=F-.023534$ and
$$
 K=.01150+.20f_*,\quad \omega=1.49j,\quad \zeta=.01830+.31f_*-6.9j,\quad
 \alpha=.00886+.16f_*-2.8j,\quad \eta=.000716-.34j .
$$
As in C246 use [C205](pass-205.md) for $\Delta\le0$. Otherwise both initial distortion margins exceed $.016$, $7\Delta/3<.0049$, $.17027<y<.18559$, and C246's three other initial margins hold with $.02490$ replacing $.02491$. Thus [C212](pass-212.md)'s reduction still applies.

Clipping as in C246, its middle eleven margins all exceed $.000066$ and its seven upper preliminary ones exceed $.000068$. The eleven radial and three high margins all exceed $.000033$ (corner seventh $.000034$). Off the corner the five doubly short margins and $r+1.5j-\zeta$ exceed $.00026$. On it, testing $a=0,\alpha$, $z>.00161$, $E-z>.00020$, both entry margins at $A_*$ and both mixed perturbation margins exceed $.01022$. The trivial length margin $t-2p-9j-2z>.01958$, four mixed margins and one-grid area margin exceed $.00305,.00889,.00020,.01958,.00012$ respectively, and the new inverse margins exceed $.00526$ including larger pivots.

For long first differences $u>.01284$, $v>.00737$, $j<.00821$, $l-2\delta-7j>.00769$, $2l-4\delta-13j>.02358$. On $D_1\le0$ the line margin exceeds $.00911$; on $D_1>0,D_2\le0$ retain $2\max(P,0)\le D_1\le2\delta$ and C244's four margins exceed $.02038,.02596,.00030,.01271$. On $D_2>0$ the fourth and ninth of C246's thirteen margins exceed $.000017,.000093$, all others $.00213$. Hence the normalized fourth power costs $X^{-4\delta+o(1)}$. Restore C246's support and amplitude after fourth roots, C212's fixed-shift square root before averaging and [C206](pass-206.md)'s weighted Cauchy after C205's signed complete-root square with exact shared-prime weights. Sum $X^{.001692+o(1)}g^{-3}$ on the stated tail to get (358). C230's local smooth-operator failure count becomes $\ll X^{.001672+o(1)}$ per interval of length $X/\Lambda$ per remaining dyad, not a count of Sun exceptions.

**Mutual checks.** C2 checked the different conditional cylinders, reciprocal Jensen estimate, common price and toy separation. C1 independently checked the lattice steps, angular and line counts, clipped margins and signed restoration. Internal only. Signed: sun_r48_c1 and sun_r48_c2.
