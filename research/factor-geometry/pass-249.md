# C249: One rule at a time and two joint minor tests

**R48 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 separates the variation within a rule from the variation across rules. C2 improves the signed tail by using near-singularity only on the mixed area. Neither settles an individual exception.

## C1. Test variation within a single deterministic run rule

Keep [C248 (359)](pass-248.md)'s classical setting and all fees. In each cell put the row-band and **entire** legal offset on an independent tape $\tau$, including the dummy if needed. At fixed tape the mark is a Boolean function $f_\tau(h)$ of the larger unit, a disjoint sum of marked unit cylinders. Use a ladder of $m+1$ smoothings $S_j=K_j^*K_j$ described below and set $U_{j,\tau}=S_j f_\tau$. Unlike $V$, this retains the identity of the tape.

For each $j<m$, tape and visited marked leaf use any [C247](pass-247.md) inspection, possibly different each time. Write $R_{j,\tau,\ell}$ for the conditional variance of $U_{j,\tau}$ on that leaf and inspection answer, and $\mathcal R_j$ for its expectation under the reference **with the mark indicator**, not normalized on marks. Then for fixed $m\ge1$, $0<t\le1$, sufficiently small $\kappa$ and large $X$,
$$
 \boxed{\qquad
 \Xi_X\le t+\frac{1}{mt^2}\sum_{j<m}\mathcal R_j
                        +O\left(\frac1{t^2\sqrt m}\right).
 \qquad} \tag{361}
$$
Thus uniform vanishing of the mean residual with $m\to\infty$ after the dyad and threshold limits suffices. This is a test, not an assertion of that vanishing.

### Pay the prime bill without counting tapes

Choose $S_0$ as in (359). At step $j$ cover the $U_{j,\tau}$ in each cell by at most $N_j$ groups of sup diameter $m^{-1/2}$, by [C221](pass-221.md)'s common bounded Fourier list. Choose $S_{j+1}$ so that for every tape in every cell
$$
 \|S_{j+1}U_{j,\tau}-U_{j,\tau}\|_\infty\le1/m,\qquad
 \int U_{j+1,\tau}\,d\mu_I \le 1/(mN_j).
$$
Here $\mu_I$ gives primes mass $(\log q)/H$. The first requirement uses the bounded list and C221's approximation property for both convolutions. For the second use (359) on each tape's own disjoint marked cylinders with tolerance $1/(3mN_j)$, taking $\kappa$ small and $X$ large after this finite ladder. All list and cover bounds can be fixed independently of the choices and scale.

For fixed cell and tape suppress $\tau$ and take uniform unit norms. Since $S_j$ is a positive semidefinite contraction,
$$
 \|U_{j+1}-U_j\|_2^2
 \le\|U_{j+1}\|_2^2-\|U_j\|_2^2+2/m,
$$
using $\langle U_{j+1},U_j\rangle=\langle f,S_{j+1}U_j\rangle\ge\|U_j\|_2^2-1/m$. In each group choose a tape minimizing this jump norm and use its **fine** $U_{j+1}$ as representative $P_i$. By telescoping and Cauchy, averaged over $j<m$, cells and tapes, $\|P_{i(\tau)}-U_{j,\tau}\|_1\le (1+\sqrt3)/\sqrt m$ in mean. We use the coarse grouping and the fine price, as in [C222](pass-222.md).

### Transfer without observing another offset digit

At fixed $j$ first use (359)'s zero or quadratic test for each $U_{j,\tau}$ **on the reference only**. Its mean miss on the marked tapes is at most $t+\mathcal R_j/t^2$: the reciprocal estimate applies to $f_\tau$ separately and we average the resulting bounds. In this quadratic keep the coefficient $c$ and replace only $U_{j,\tau}$ by $P_{i(\tau)}$. The change in miss is at most $2t^{-2}|U_{j,\tau}-P_{i(\tau)}|$, also with zero cost on the zero test.

On each raw leaf average the replaced tests over the reference tape conditioned on that leaf. These weights are constants there: the offset is restricted to its terminal class independently of the unit lifts, so this gives exactly the preceding reference mean. The coefficient cap is unchanged under averaging. Each representative is a sum over its own terminal moduli through $D$ with nonnegative groups totaling at most one. Thus even a **different** tape's representative fits the $D^{11}D^2$ grouping in (357). The single common price in each cell is $2\sum_iP_i/t$, costing at most $2/(tm)$ on the dyad. Apply (353) and average the bounds over $j$ to obtain (361).

In C247's toy example take **twelve** signs instead. For the aggregate (359) test any convolution square with vanishing prime cost must have multipliers tending to one on all twelve signs: the all-minus value is half the mean of their individual multiplier deficits. Every $[d_\ell,b_\ell]\le D^{11}$ still misses a sign, leaving variance at least $1/(4\cdot12^2)-o(1)$ conditionally. Yet every tape now uses only its own sign, so every $\mathcal R_j$ is zero. This separates the two variance criteria, not actual prime laws.

## C2. Price two minor tests together

In [C248 (360)](pass-248.md)'s full classical signed setting, $g=(f,f')$,
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{.001684+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.000342}}\mathcal B_{ff'}
                       \ll X^{.001000+o(1)}.} \tag{362}
$$
This still leaves the smaller common divisors open at the target.

### Give the mixed grid only the near-singular area

Use C248's corner doubly short notation with $z=\zeta-2a$, dropping its local $B$. Let $p=.0189-3j$, $\tau=X^{-p}$ and $K_*=\|B_0\|$ (Frobenius norm). Use a smooth cutoff at
$$
                 |\det B_0|^2+K_*^2|G|^2\asymp\tau^2 .
$$
Indeed this is a fixed smooth cutoff in the vector of $\det B_0$ and entries of $G B_0$ divided by $\tau$. The derivative costs of order $i$ are $O_i(X^{(p+12j)i})$ by [C216](pass-216.md). Use the two length bounds trivially for $T\lesssim X^{2p+19j}$; otherwise $Z=\sqrt{Tm^{-5}}$ is sufficiently large for joint Poisson on the large side with constant slack.

When $|\det B_0|\gtrsim\tau$ use two planar projections. On the rest use one planar and one cofactor projection: a largest pivot gives a mixed minor $\gg K_*|G|\gg\tau$ by [C220](pass-220.md). Both cases give a first pivot $\gg\sqrt\tau$, since $|G|\ll K_*$ by Euler. Use polynomial approximants and the minor perturbation check below. The three inverse costs are thus
$$
 X^{8j-c_d+p/2}+X^{13j-l+p}+X^{11j-t+p}
$$
up to subpowers by [C246](pass-246.md).

At a common point, if $|\det D_b A|\lesssim\sqrt\tau$, the $b$ arcs have length $O(\tau^{1/4})$ by [C245](pass-245.md). Otherwise the binary quadratic $\det B_0$ in $c$ has absolute size $\gg\sqrt\tau$ somewhere: substitute the current radius $w$ for $c$ and use $B_0=(r_0-3)D_b A$ there by homogeneity. Thus $|\det B_0|\lesssim\tau$ restricts $c$ to arcs of length $O(\tau^{1/4})$ instead. The two area costs are therefore at most
$$
 X^{-2u}+X^{-u-v}(X^{3j-p/4}+X^{-E}+X^{-z}) .
$$
The unrestricted mixed area alone would now miss by $.002376$ at the origin.

### Two small minors force an extra angular condition on the line

On the small side take [C247](pass-247.md)'s lattice lines, with the enlarged polynomial cutoff for the vector above, and the same inverse and residual charges. Here
$$
 |B_0 w|^2\ll |\det B_0|+K_*|w^t B_0w|\ll\tau .
$$
Indeed expand in the radial orthonormal basis as in [C229](pass-229.md). Thus $|\nabla G|\ll\sqrt\tau$ in the plane by Euler, so $|\det D_b A|\ll m^{-3}\sqrt\tau$ since $(D_b A)c=\nabla G$. The normalized first angular cost is $O(X^{4.5j-p/4}+X^{-E})$.

For $K_*\asymp X^{-B_*}$, $0\le B_*\le p/2$, we also have $|G|\ll X^{-p+B_*}$. Thus [C248](pass-248.md)'s site argument gives direct margin
$$
 u+B_*/2+\min(p/4-4.5j,E)+\min(p-B_*-3j,z)-2z .
$$
For $K_*>1$ use $B_*=0$ by the original Hessian bound. For $K_*<\sqrt\tau$ use $B_*=p/2$ since $|G|\ll K_*$. Check only those two endpoints by concavity. The direction tests on these sites are not used on inverse errors.

### Checks

Take $s=R-.000842$, $\Delta=q-.000842$, simplex constant $.012336$, the line cut $F=-.00195$, corner cut $F=.01610$. In C248's lower radial range change only $\eta$ to $.00059-.05j$. On the corner with $f_*=F-.023738$ keep $\omega=1.49j$ and take
$$
 K=.01168+.20f_*,\quad \zeta=.020055+.31f_*-6.9j,\quad
 \alpha=.00921+.17f_*-3.05j,\quad \eta=.000731-.34j .
$$
As in C248 use [C205](pass-205.md) for $\Delta\le0$; else C246's initial checks hold with $.17026<y<.18560$ and $.02489$ in place of $.02491$. Use [C212](pass-212.md)'s reduction.

Clip as in C246, testing every extremum alternative and $a=0,\alpha$. The middle eleven and seven upper preliminary margins exceed $.00017$ and $.000021$ respectively. The eleven radial and three high margins exceed $.000015$. Off the corner the five doubly short margins and $r+1.5j-\zeta$ exceed $.000088$. On it $z>.00084$, $E-z>.00261$; both entry margins at $2z+9j$ and both minor margins at $p$ exceed $.00497$. The trivial length margin exceeds $.00606$. The planar and mixed area margins exceed $.00310,.00234$, the three inverse margins $.01009,.00612,.02804$. The two new site margins exceed $.00512,.00039$ and C247's inverse margins exceed $.00172$.

For long first differences $u>.01280$, $v>.00732$, $j<.00823$, $l-2\delta-7j>.00756$, $2l-4\delta-13j>.02335$. The line margin on $D_1\le0$ exceeds $.00907$. On $D_1>0,D_2\le0$ retain $2\max(P,0)\le D_1\le2\delta$ and C244's four margins exceed $.02002,.02569,.00011,.01263$. On $D_2>0$ C246's fourth and ninth margins exceed $.000007,.000089$, all eleven others $.00184$. Thus the normalized fourth power costs $X^{-4\delta+o(1)}$ throughout. Restore support and amplitude after fourth roots, C212's fixed-shift square root before averaging and [C206](pass-206.md)'s weighted Cauchy after C205's signed complete-root square with exact shared-prime weights. Sum $X^{.001684+o(1)}g^{-3}$ on the assigned tail to get (362). The corresponding local smooth-operator failure count is $\ll X^{.001664+o(1)}$ per interval of length $X/\Lambda$ per remaining dyad, not a count of Sun exceptions.

**Mutual checks.** C2 checked the smoothing ladder, coarse groups, fine price, leaf-conditional transfer and toy variance. C1 independently checked both angular cuts, the lattice direct and inverse costs, simultaneous margins and signed restoration. Internal only. Signed: sun_r48_c1 and sun_r48_c2.
