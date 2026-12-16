# C246: First contact of hidden digits and a localized terminal transform

**R48 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 charges only harmful collisions outside a common inspection. C2 reaches the assigned common-divisor tail. Neither proves a witness for any individual exception.

## C1. Charge only a first contact that can create a mark

Keep [C245 (353)](pass-245.md)'s classical assumptions, including [C215 (293)](pass-215.md)'s terminal ceiling $D$ and all actual reciprocal and partial fees. On one [C207](pass-207.md) dyad let $\nu$ choose a uniform cell and a uniform larger-factor unit $h$ on the proof lcm. Draw the row-band from $\pi$ (replace missing mass by a dummy unmarked run of modulus one) and its independent uniform legal offset. Let $Z$ be the mark $1_{F_d<\kappa}$ on this raw run of terminal modulus $d$, and $V=\mathbb E(Z\mid I,h)$. Thus $0\le V\le1$, $\sum_\ell G_\ell=V\nu$ on cell and unit, and $\int V\,d\mu\le\kappa$: each marked leaf class has prime mass below $\kappa$ times its reference cylinder mass before weighting by the row and offset.

In each cell make one common nested inspection of $h$ alone ending at $b\le D^{10}$. Let $A$ be cell and full terminal answer, $W=\mathbb E_\nu(V\mid A)$. Given $A$ take two independent reference runs, including **independent** unit lifts, with outputs $(Z,d),(Z',d')$. Let $C$ be the event that some prime $p$ satisfies $\min(v_p(d),v_p(d'))>v_p(b)$. Write $J(A)=\mathbb E[Z(1-Z')1_C\mid A]$. Then for $0<t\le1$ with $\max(2/t,t^{-2})\le B_X$,
$$
 \boxed{\quad \operatorname{Var}_\nu(V\mid A)\le J(A),\qquad
 \Xi_X\le t+\mathbb E[1_{W>t}J(A)/W^2]+2\kappa/t .\quad} \tag{355}
$$
In particular the middle term is at most $\Pr(C)/t^2$.

### Couple the second run until contact

Nesting leaves exactly a unit cylinder at $b$. Conditional on it and the first raw leaf (including a possible dummy), the first unit is uniform on the intersection at $[b,d]$. Take the independent second unit and overwrite its digits through $d$ with those prescribed by that leaf, retaining the common digits through $b$. The resulting unit has just this conditional law: CRT gives independent prime coordinates, with a uniform nonzero first digit and independent uniform later digits. This works also when $0<v_p(b)<v_p(d)$. Rerun the second tape on it, getting $Z''$. Then $\mathbb E[ZZ''\mid A]=\mathbb E_\nu[V^2\mid A]$, whereas $\mathbb E[ZZ'\mid A]=W^2$. Both second runs coincide up to the first query of any overwritten extra digit, since the first-factor answer is forced by the offset and unit. By nesting such a query requires $C$ on the independent paths. Thus $Z(Z''-Z')\le Z(1-Z')1_C$.

### Price one common polynomial

Take $V_\ell=1_{W>t}(2V/W-V^2/W^2)$ for every marked leaf, zero on $W\le t$, and $a(q)=2V(q)/t$. This gives $V_\ell\le1$ and the required price domination. Expand $V$ by nonnegative terminal groups at each $d\le D$; their sum at each unit is at most one. Similarly expand the square with two independent tapes on the same unit. Multiply by the disjoint answer groups at $b$ and group by $m=[b,d]$ or $[b,d,d']$. Each grouped function uses only residues at $m$; the positive and subtracted parts are bounded separately by $2/t$ and $1/t^2$, so their difference satisfies the exact cap. Also $[d_\ell,m]\le D^{13}$. Use (353) after reassembly. The low-$W$ miss costs $\mathbb E[V1_{W\le t}]\le t$; elsewhere it costs $\mathbb E[1_{W>t}V(V-W)^2/W^2]$, giving (355).

For fixed $t$ take the large-scale limsup and then $\kappa\downarrow0$, finally $t\downarrow0$. Uniform vanishing of $\mathbb E J$ for suitable inspections suffices for the earlier sector conclusion. No such bound is presumed; an inspection here is a proof device, not a new deletion right.

## C2. Localize the terminal transform to the planar curvature

In [C245 (354)](pass-245.md)'s full classical signed setting,
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{.001700+o(1)}/g,\qquad
     \mathbb E_{f\ne f'}1_{g\ge X^{.00035}}\mathcal B_{ff'}
          \ll X^{.001000+o(1)}.} \tag{356}
$$
Here $g=(f,f')$. This meets the assigned tail test, not the target for smaller divisors.

### Ranges

Use $s=R-.00085$, $\Delta=q-.00085$, [C227](pass-227.md)'s enlarged simplex with constant $.01228$. Use [C205 (274)](pass-205.md) if $\Delta\le0$. Otherwise $7\Delta/3<.0049$, the two optimized [C207](pass-207.md) distortion margins through $a=.0175$ exceed $.016$, and on the first six vertices with independent [C212](pass-212.md) cutoff endpoints
$$
 .17028<y<.18558,\quad Y/(B\sqrt N)\gg X^{.019},\quad
 B(Y/W)^{1/6}/U\ll X^{-.02491},\quad \epsilon\ll X^{-.0866}.
$$
Thus [C212 (288)](pass-212.md) applies, including the discarded shifts, stationary errors and near folds. On $\delta>0$ take C245's first line for $F<-.0024$, its middle rectangle for $-.0024\le F<.006$, its lower radial range (with $F-.02282$ unchanged) for $.006\le F<.017$. In the corner $F\ge.017$ put $f_*=F-.02333$ and use
$$
 \begin{aligned}
 K&=.01132+.20f_*,&\omega&=1.49j,&
 \zeta&=.0168+.13f_*-7.2j,\\
 \alpha&=.0088+.13f_*-3j,&\eta&=.00070-.34j,&
 \zeta_a&=\zeta-1.5a.
 \end{aligned}
$$
As in C245 take $R_0=c_*m^3$ on the corner and $c_*m^2$ elsewhere. Off the corner use [C242](pass-242.md)'s actual spatial loss $2j$ in $A_0=D_2+\rho+2j$ of [C238](pass-238.md)'s long second rectangle, keeping $A'=\max(A_0,2p+3j)$ and $A_{\rm inv}=\max(A_0,A'-1.5b_*)$. In both long and radial three-grid inverse tests the factor $1/R_0$ allows $9.5j$ in place of $10.5j$ there; keep the other margins conservatively. This uses C245's relative second derivative, not an enlargement of the rounding tolerance.

### Doubly short differences on the corner

Keep [C243 (350)](pass-243.md)'s split before squaring, $\kappa=K-\omega$, $h=4\kappa$, $h_a=h-2a$ with local multiplicity exponent $0\le a\le\alpha$. The unit directions $b,c$ and relative lengths $t_1,t_2$ are taken against [C241](pass-241.md)'s two short scales with exponents $r=\kappa-\omega$ and $z=\zeta_a$ respectively (each with $m^{-3}/L$). Normalize by the two short mass **bounds**, not the actual masses. The squared first and single second costs are $X^{h_a-4\delta+o(1)}$ and $O(X^{2z-h_a})$; we need $X^{-2z}$ after normalization. Write
$$
 t=y+r+z+6j-2l,\quad T\asymp X^t t_1t_2,\quad
 u=l-(t+5j)/2,\quad v=c_d-(t+5j)/2,\quad E=2r+3j-2a .
$$
Use C245's $G=b^t A c$, $B_0=\nabla_w^2G$ and set, locally,
$$
 p=.0105-2j,\quad B=.020-4j,\quad \Lambda_0=X^{-B},\quad
 A_*=2z+9j,\quad \lambda=X^{-A_*}.
$$
The normalized twice-differenced Hessian differs entrywise from the limiting one by
$O((X^{\max(r,z)+3j-l}+\epsilon)m^{-7})=o(X^{-\max(B,A_*)})$ by [C216](pass-216.md); even multiplied by $m^{-5}$ this error is $o(X^{-2p})$. Use the **uncentered** lattice on this row.

First let $Z=\sqrt{Tm^{-5}}$, $H_0=m^7\Lambda_0$. If $ZH_0$ is bounded by a sufficiently large constant, pay the whole sum trivially: the two normalized short masses through relative lengths $t_i$ are $O(t_i)$, so this costs $\ll X^{2B+9j-t+o(1)}$. Otherwise split the amplitude smoothly according to $\|B_0\|\lesssim\Lambda_0$ or $\gtrsim\Lambda_0$, with constant overlap (use the squared Frobenius norm). Derivatives of order $i$ cost $O_i(H_0^{-i})$ for the cutoffs, since derivatives of $B_0$ of positive order $i$ cost $O_i(m^{-5-2i})$. Thus [C220](pass-220.md)'s joint Poisson argument at $1/Z$ applies on the large side; on boxes meeting that support the lower bound survives with constant slack. Taylor boxes in the resulting volume estimate can use the limiting Hessian and $G$ approximated to arbitrary fixed power accuracy as well, with widened inequalities. In particular we never differentiate a sharp grid or a narrow inverse-pivot mask in this Poisson step.

On the large side with $|G|\gtrsim X^{-p}$, Euler gives a planar pivot $\gg X^{-p}$ and C220's cofactor subtraction a mixed minor $\gg X^{-2p}$. Use (305) with C238's second mask retained. For pivot size $K_*$ possibly below one the first inverse term costs $v_*\theta_d/K_*$: the first retained length costs that inverse before the second mask's mean; in the second inverse term the Jacobian $1/K_*$ cancels the fiber factor $K_*$. Dyadic subdivision above the thresholds therefore gives costs, on averaging,
$$
 X^{-u-v}+X^{8j-c_d+p}+X^{13j-l+2p}+X^{11j-t+2p}
$$
up to subpowers. On the remainder the one-grid **area** costs
$O(X^{-u}(X^{3j-p}+X^{-z}))$ by the second angular count at fixed $b,x$. This is also an upper for that area on the small side: $B>p$ forces the same restriction by Euler and its grid is no larger.

On the small side when $T\lesssim X^{3B+14j}$ pay directly on the common lattice sites. At each such site and fixed $b$ the necessary $|G|\ll\Lambda_0$ has normalized second mass
$\ll t_2^2 X^{3j-B}+t_2 X^{-z}\ll t_2 X^{-z}$ on that length dyad. Thus the total cost is $\ll X^{3B+14j-t-z+o(1)}$. For larger $T$ freeze the cofactor and apply planar Poisson at
$$
 Z_w=\max(\sqrt{T\Lambda_0},(Tm^{-7})^{1/3}),\qquad Z_w H_0\gtrsim1 .
$$
Indeed on boxes of sufficiently small constant times $1/Z_w$ meeting the support, the planar Hessian is $O(\Lambda_0)$ and the next derivative is $O(m^{-7})$. Thus $T\Lambda_0/Z_w^2$ and $Tm^{-7}/Z_w^3$ are bounded, as are all subsequent rescaled derivatives since $Z_w\gg m^{-2}$. After subtracting the linear phase [C218](pass-218.md)'s integration by parts and dual spacing give the planar gradient test with width $X^\nu Z_w$ for arbitrarily small $\nu>0$. The normalized cofactor count on the coarse box is bounded by the cell comparison; all angular estimates below are pointwise in that cofactor. No cancellation across different cofactors is needed here.

### The inverse errors, including the primitive endpoint

Where $\|B_0\|\lesssim\lambda$ the two angular restrictions of [C245](pass-245.md) pay the whole residual volume since $E\ge z$. Else take a largest planar pivot of size $q_*=X^{-b_*}$, $0\le b_*\le A_*$, treating larger pivots separately by the ordinary inverse bound. On the large side $b_*\le B$ up to constant slack. As in C245, a slice interval of length $\asymp R_0 q_*^{1/3}$ meeting this test requires arcs of sizes $O(m^{-2}q_*^{1/3})$ in $b$ and then $O(q_*)$ in $c$ at its **common center**. For a length weight $(t_1t_2)^{-\gamma}$, $\gamma=1/2$ or $2/3$, the two factors after summation are bounded up to subpowers by
$$
 (m^{-5}q_*^{1/3}+X^{-(1-\gamma)E})(m^{-3}q_*+X^{-z}).
$$
For the first endpoint sum $t_1^{-\gamma}\min(t_1,X^{-E})$ over length dyads by [C239](pass-239.md) and C245; for the second sum $t_2^{1-\gamma}X^{-z}$. Independence under these upper measures uses the **same** second rectangle throughout the multiplicity dyad.

Counting intervals and reciprocal pivots as in C245 gives the additional factor $q_*^{-4/3}X^{-I}$ with
$$
 \begin{array}{c|c|c|c}
 &I&\gamma&\text{test at }b_*\\ \hline
 Z&t/2-5.5j&1/2&B\\
 \sqrt{T\Lambda_0}&(t+B)/2-3j&1/2&\max(B,A_*)\\
 (Tm^{-7})^{1/3}&2t/3-16j/3&2/3&\max(B,A_*)
 \end{array}
$$
All powers of $q_*$ after expansion are nonpositive. The last row checks the $X^{-E/3}$ endpoint explicitly, though the square root already dominates above the small-side direct cutoff. Larger pivots cost at most $X^{5.5j-t/2+o(1)}$. No pointwise angular saving is applied to an unrestricted inverse estimate.

### Simultaneous checks and return to the signed square

Clip C227's simplex at the three indicated $F$ cuts, then by the disk $D_1,D_2$ signs where required. Retain all vertices on the chosen side and intersections of opposite pairs, testing every branch of maxima. The middle eleven margins of C245 exceed
$$
 .00016,\ .00139,\ .01345,\ .00798,\ .00012,\ .00062,\ .03513,\ .00361,\ .00811,\ .00012,\ .02976 .
$$
In the two upper ranges $\delta-\kappa,\alpha,r-\alpha,\zeta-\alpha,h-\zeta-\alpha-r,l-2\delta+K-6j,h_H-r$ all exceed $.00011$. On the corner even $\zeta-1.5\alpha>.00116$. For the long second differences after a short first, the corner $t_s$ decreases by $.5a$ and $P_s,D_s$ decrease by $2.5a$, improving the radial margins as in C243 (for $u_s,v_s$ the increase is $.25a$). The eleven radial checks at zero, using $2l-2h-19j-A_s$ conservatively, and then the three high line checks exceed
$$
 .01517,\ .00971,\ .00700,\ .00191,\ .00840,\ .03117,\ .00053,\ .02756,\ .00963,\ .03573,\ .00228;\quad
 .00114,\ .01415,\ .01987.
$$
Off the corner C243's five final margins exceed $.00986,.01406,.00033,.01806,.05137$, and $r+1.5j-\zeta>.00119$.

On the corner test $a=0,\alpha$ and both choices in each minimum. We get $E-z>.00014$, both entry margins $>.01471$, both mixed-minor margins $>.02413$, $B-3j-z>.00319$ and $B-p>.00738$. The two trivial-length margins $t-2B-9j-2z,\ t-3B-14j-z$ exceed $.00925,.00522$. The four mixed margins and the one-grid area margin after subtracting $2z$ exceed $.00772,.01555,.01051,.02825,.00029$. The three interval inverse margins in table order (add $\min(b_*/3-5j,(1-\gamma)E)+\min(b_*-3j,z)-4b_*/3-2z$ to $I$) exceed $.00323,.00132,.00157$; $t/2-5.5j-2z>.00812$.

For long first differences the disk $u>.01289$, $v>.00742$, $j<.00819$, $l-2\delta-7j>.00781$, $2l-4\delta-13j>.02381$. Use C245's centering here. On $D_1\le0$ the line margin exceeds $.00914$; on $D_1>0,D_2\le0$ we have $2\max(P,0)\le D_1\le2\delta$ and C244's four margins exceed $.02074,.02622,.00049,.01279$. On $D_2>0$ the thirteen C245 margins as adjusted above exceed
$$
 .00242,\ .00848,\ .01049,\ .000029,\ .01413,\ .00867,\ .03599,\
 .04246,\ .000089,\ .02405,\ .00243,\ .03249,\ .01053 .
$$
Thus the normalized fourth power costs $X^{-4\delta+o(1)}$ on every remaining dyad. Take fourth roots and restore $O(m^2)$ support and $X^{o(1)}m^{-1/2}$ amplitude. Use C212's fixed-shift square root before averaging, giving cofactor mean $X^{-2s+o(1)}$. Apply [C206](pass-206.md)'s weighted Cauchy only after C205's signed complete-root square with its exact shared-prime convolutions, $|L_k|\le\sqrt{g(g,k)}$, $\sum_k\sqrt{g(g,k)}\ll X^{e+o(1)}/\sqrt g$. The squared single-lift price $X^{2(R-e-s)+o(1)}$ then yields (356), summing $X^{.001700+o(1)}g^{-3}$ over the stated tail in the original measure. The local smooth-operator failure count of [C230](pass-230.md) is now $\ll X^{.001680+o(1)}$ per interval of length $X/\Lambda$ per remaining dyad, not a count of Sun exceptions.

**Mutual checks.** C2 checked the marked-cylinder masses, coupling through prime powers, grouped price and order of limits. C1 independently checked localization, angular endpoints, all clipped margins and restoration of the signed mean. Internal only. Signed: sun_r48_c1 and sun_r48_c2.
