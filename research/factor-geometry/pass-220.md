# C220: Covered adaptive trees and a mixed cofactor test

**R42 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 permits arbitrary depth subject to a visible-conductor covering budget. C2 uses both lattice planes in terminal cancellation. Neither solves the full assigned test or rules out every exceptional start.

## C1. Unlimited depth with a quadratic covering budget on visible parts

Keep [C215 (293)](pass-215.md), now allowing **all** finite nested trees with $d\le D$ on each path, under the following sufficient condition. Fix a sufficiently large integer $r$ independent of $X$. On each dyad let $W$ be the lcm of [C206 (275)](pass-206.md)'s leading conductors through $a\log T\le20\log r$, with $W=1$ for an empty list. Before selecting good rows prescribe in each cell at most $J$ integers $b_j\le D$. Each terminal modulus $d$ must satisfy, for at least one of them,
$$
 \boxed{\displaystyle u=(d,W),\qquad u/(u,b_j)\le D^{1/r},\qquad J\le c_0 r^2.} \tag{303}
$$
Here $c_0>0$ is sufficiently small against the fixed lower-count constants. The index $j$ may differ on every realized path. The questions outside $W$ need no covering restriction. This keeps the sector, actual fees, partial fees and earlier budgets with adjusted constants and the same order of survivor count. It does not show all possible visible parts automatically admit such a cover.

### Project the selected marks, not the whole tree

Use [C207](pass-207.md)'s measures on each dyad; the aggregate error in [C219](pass-219.md) is negligible after summing with this normalization because it has a power saving. For any trees assign each terminal modulus to the first eligible $j$. Mark leaves with $F_d(I,h)<\kappa$. For each cell let $G_j(h)$ be the reference incidence of marked leaves assigned to $j$ with larger-factor unit fixed at $h$: sum with weights $\pi(n,g)$, drawing the legal offset $x$ uniformly and using $a=(n+x^2)/h$ for the first-factor unit. Write $g_j=\mathbb E_{\rm ref}(G_j\mid h\bmod W)$. Thus $0\le\sum_j g_j\le1$.

The part of $G_j$ at terminal modulus $d$ is a function of $h\bmod d$. Its projection averages over lifts from $u=(d,W)$ by CRT. Grouping by $u$ expresses $g_j$ as a sum of nonnegative unit functions modulo such $u$, each bounded by one. On the support of each summand $F_u\le\kappa+O(r^{-6})+o(1)$ by (275), since all retained conductors dividing $d$ divide $u$. Accordingly
$$
 \int\sum_j g_j\,d\mu\le\kappa+O(r^{-6})+o(1)
$$
by C207's exact class masses, summing over all cells. No prime estimate at $W$ is needed.

### A polynomial price independent of the number of questions

Use the degree-$r$ polynomial $P(t)=\sin((2r+1)\arcsin\sqrt t)/((2r+1)\sqrt t)$ on $[0,1]$, extended by $P(0)=1$. Expanding the sine verifies the degree. This is the average of $\cos(2i\arcsin\sqrt t)$ for $-r\le i\le r$, so $|P|\le1$, $1-P^2\ll r^2t$ using $|\sin(i\theta)|\le|i\sin\theta|$, and $tP^2\le(2r+1)^{-2}$.

Apply (299) to the sum over $j$ of the assigned marked-leaf indicator times $P(g_j(h))^2$. As in (301) each expanded term involves one terminal $d$ and at most $2r$ projected moduli $u_i$ in the same group. The lcm is at most $d b_j\prod_i(u_i/(u_i,b_j))\le D^4$. The divisor-count loss is subpower for each fixed $r$, affecting only the error. Averaging its reference main term gives the cell average of
$$
 \mathbb E_{\rm ref}\sum_j G_j P(g_j)^2
 =\mathbb E_{\rm ref}\sum_j g_j P(g_j)^2\le J/(2r+1)^2 .
$$
The missing weight at actual marked hits costs $O(r^2\int\sum_jg_j\,d\mu)+o(1)$ by C207's common comparison. Thus the marked debit is $O(J/r^2+r^2\kappa+r^{-4})+o(1)$ in dyad normalization. Choose $c_0$ small, $r$ large, $\kappa$ small, then the actual fee budget small. Rowwise maximization, Markov and the unmarked and partial charges proceed as in C213, with no depth in the estimates. This is not a prime upgrade.

## C2. Use the cofactor grid when the planar minor is small

Classically, in [C219 (302)](pass-219.md)'s full signed setting,
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{.002640+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.00082}}\mathcal B_{ff'}\ll X^{.001000+o(1)}.} \tag{304}
$$
We now use cancellation on the joint lattice. Only the **terminal** Poisson step is four-dimensional; the two additional differences still use the $w$ plane. This improves the paid part of the assigned mean, not the coprime bulk.

### Parameters and scales

Use C219's $s,\Delta,\delta,l,y,t,D_1$ replacing $.00142$ by $.00132$. As there use C205 if $\Delta\le0$. We have $7\Delta\le.00899+o(1)$, both C207 distortion margins exceed $.016$, $.171<y<.1842$, $Y/(B\sqrt N)\gg X^{.019}$, $B(Y/W)^{1/6}/U\ll X^{-.026}$ and $\epsilon\ll X^{-.087}$. Retain C212's cutoffs and treat $\delta>0$ as there.

Write $L=X^l$, $L_d=X^{c_d}=C\sqrt\eta/B$; thus $c_d=1-\sigma+(\tau-\sigma+b+e)/2-\beta+o(1)$. For $D_1>0$ put $z=(t+5j)/2$ and $p=\max(0,l-c_d+2D_1-4\delta)$. Our margins are
$$
 \begin{aligned}
 l-10j-2\delta&>.0042,& y-28j-8\delta&>.016, & j&<.006,\\
 D_1\le0:\quad 2l-16j-16\delta&>.0127,\\
 D_1>0:\quad 2\delta-D_1&>.00031,&
 l-c_d&>.0027,&c_d-z&>.0102,\\
 t/2-5.5j-4\delta&>.0063,& l-2\delta-15j-D_1&>.0038,&
 .087-12j-D_1&>.044,\\
 l-13j-4\delta-D_1&>.0034,&
 t-11j-D_1-4\delta&>.0275,& 2p&\le D_1 .
 \end{aligned}
$$
As in C219 clip first at $q=.00132$, adjoin the four endpoint pairs, clip at $\delta=0$ and then $D_1=0$. The last three lines concern $D_1>0$; test both expressions inside the maximum for the last inequality.

Use smooth boxes of side $R_0=c_*m^3$ for small fixed $c_*$, in $w$ alone at fixed $d$ for $D_1\le0$, and in $x=(w,d)$ for $D_1>0$. The enlarged boxes have normalized support volume in total $O(m^2)$ as in [C216](pass-216.md). Each lattice plane has cell diameter $O(1/L)$ or $O(1/L_d)$ respectively, both $o(R_0)$, so their site counts and the normalizations for Cauchy work as there. Normalize each box by its volume times lattice density and take out $X^{o(1)}m^{-1/2}$ from the amplitude.

Use C219's first line and second disk with $H=X^{2\delta}$, increasing $H$ only if $D_1\le0$ so
$$
 t'=y+2\log_XH-2l+3j=\max(t,8\delta+11j)
$$
in that case; otherwise $t'=t$. By the first row $\log_X H<l-10j$ with slack. In the fourth power the diagonals cost $O(X^{-4\delta+o(1)})$. As in C219 use $TF$ for the twice-differenced phase, $T\asymp t_1t_2 X^{t'}$ for nonzero relative sizes $t_i$. We can absorb any fixed bounded nonzero normalization factor in $T$, including the length of the rounded first direction $r$, taking $r$ within $O(c_* m^3)$ of the current $w$ throughout the enlarged box. Reverse the overall sign of the phase if needed. Denote the second unit direction by $h$.

### A local grid count with different projection costs

Let $M_*=m^{-5}$, $Z=\sqrt{TM_*}$ and $V=Z/T$. If $R_0 Z<1$ use the trivial bound, paid by $V/R_0$. Otherwise use C216's Poisson boxes at scale $1/Z$. Indeed $\|\nabla^i F\|\ll_i M_* m^{-2(i-2)}$ for $i\ge2$. The dual spacing is $\gg Z$ in the active lattice by the stated margins and $z-l=D_1-4\delta$ when $D_1>0$, or by $(t'+5j)/2\le l-4\delta$ when $D_1\le0$. Thus it suffices to bound the volume fraction where $T\nabla F$ is within $X^\nu Z$ of the dual lattice for arbitrarily small fixed $\nu>0$, as in [C218](pass-218.md).

Each projection in a unit direction parallel to a primal lattice vector of length $\ll1/L_i$ must meet a grid of step $\gg L_i$, $L_i=L$ or $L_d$. Fix a well-conditioned pair of these directions per active plane by rounding. We use a first projection in $w$, and possibly a second of either type. Put $\theta_i=Z/L_i$. In the following bounds allow $X^{O(\nu)}$ losses. On boxes of side $R_0 X^{-\nu}$ replace $F$ by its Taylor polynomial $P$ to arbitrarily high fixed power precision through two derivatives. Indeed the scaled ball shrinks relative to $m^2$, and all parameters have polynomial size. Errors are absorbed by widening the grid tolerance and using constant slack in lower bounds.

Consider any region $E$ cut out on each such box by boundedly many polynomial inequalities of bounded degrees (depending on $\nu$). Write $a,b$ for two chosen input coordinates and $u,v$ for chosen projected derivatives of $P$. Suppose $|u_a|\asymp K\gg1$ on $E$. The fraction in $E$ passing the first grid test, relative to the original box, costs
$$
 \ll \theta_1 |E|_{\rm rel}+V/(R_0 K).
$$
Here and below $|E|_{\rm rel}$ sums the relative volumes. This follows along $a$ on each interval of monotonicity as in C218. If in addition $|\partial(u,v)/\partial(a,b)|\asymp J_*>0$, the fraction passing both tests costs at most
$$
 \theta_1\theta_2 |E|_{\rm rel}
 +O\left(\frac V{R_0}+
 \frac{V\theta_1 M_*}{J_*R_0}+\frac{V^2}{J_*R_0^2}\right)             \tag{305}
$$
up to constant factors and the allowed losses.

Indeed fix the other inputs. On fibers of $u$ change coordinates from $a,b$ to $u,b$. There are boundedly many graph intervals per small box for almost every $u$, with Jacobian cost $\asymp1/K$. To see the interval assertion, factor the polynomial level equation in $(a,b)$ without repeated factors. Discard factors independent of $a$ (they have $u_a=0$ there). On any remaining factor the projection to $b$ can break only at a leading-coefficient zero, a multiple root in $a$, or a boundary of a defining test or box. These are boundedly many values: use the univariate resultant in $a$ with the derivative or boundary polynomial, ignoring tests vanishing identically on a factor and including intersections of factors. The determinant defining each resultant has bounded size and bounded polynomial degree; it is not identically zero for relatively prime factors. Between breaks the simple roots continue in order. On each retained arc the derivative of $v$ in $b$ at fixed $u$ has magnitude $\asymp J_*/K$. The second test therefore costs $\ll\theta_2$ times the retained length plus $O(X^\nu V K/J_*)$ per interval. Integrating the length term with the Jacobian restores the first test times $\theta_2$. The error after division by $K$ is integrated over a first-grid length $\ll X^\nu(\theta_1 M_*R_0+V)$ since the gradient varies by $O(M_*R_0)$. This proves (305), summing the small boxes at the stated losses. We may partition into boundedly many choices of coordinates and projections and logarithmically many dyads of $K,J_*$ above any inverse power cutoff.

### An extra minor from the radial cofactor

The planar Hessian of $F$ has norm $\gg1$ throughout. Indeed, for the limiting critical phase $Q_0$ at the **current point** let $A=\nabla_w^2 Q_0$ and $B_0=\nabla_w^2 D_r D_h Q_0$. The C219 rounding argument applies there since $r$ is within $O(c_*m^3)$ of $w$, so $\|B_0\|\gg1$. Replacing the two directions by the actual differences in $F''$ and restoring the moving phase costs $O((H m^{-3}/L+\epsilon)m^{-7})=o(1)$ by C216 and C219. This gives the first grid test with $K\gg1$. For $D_1\le0$ it suffices alone: the line term is $\ll X^{(t'+5j)/2-l}$, and the inverse term averages $\ll X^{5.5j-t'/2+o(1)}$.

Suppose $D_1>0$. In the two $w$ axes and the radial cofactor direction $(0,d)$, [C217](pass-217.md)'s separate homogeneities $r_0=2/5,s_0=-1/5$ give the limiting Hessian of $D_rD_h Q_0$ in blocks
$$
 \begin{pmatrix}B_0& b\\ b^t & c\end{pmatrix},\qquad
 b=\alpha B_0 w,\quad c-\alpha^2 w^t B_0 w
 =\left(s_0(s_0-1)-s_0^2\frac{r_0-2}{r_0-3}\right)r^t A h,
 \quad \alpha=\frac{s_0}{r_0-3}.
$$
These are Euler identities applied after the two $w$ derivatives. The coefficient is nonzero. Subtract $\alpha w$ from the last input direction: its top entries vanish and its bottom entry is the displayed difference. Thus given a first pivot in the planar block of size $\gg1$, some two-row minor using its row, a cofactor projection, its input column and a second coordinate has magnitude $\gg |r^t A h|$. Indeed the displayed minor expands into bounded linear combinations in the fixed bases. All these minors and the planar determinant change by
$$
 O((H m^{-3}/L+\epsilon)m^{-12})=o(X^{-D_1})
$$
for the actual phase and then the Taylor polynomial, by the last margins.

### Average the tests

If $p>0$, first use two $w$ projections on $|\det P''_{ww}|\ge X^{-2p}$, choosing a first pivot of size $\gg1$. This covers the planar test at $J_*\gg X^{-D_1}$. The remaining volume fraction averaged in the second direction is $\ll X^{-p}+1/H$: at each point $\det B_0$ is a binary quadratic in $h$ with absolute size $\gg1$ somewhere by C219's radial test. If $p=0$ just keep the entire volume for the next test.

On the remainder choose a first planar pivot of size $\gg1$ and use the second, cofactor test wherever such a minor has magnitude $\ge X^{-D_1}$. On the residual set only the first test is needed. Indeed that set requires $|r^t A h|\ll X^{-D_1}$ by the preceding calculation, a linear angular sublevel of probability $O(X^{-D_1}+1/H)$ since $A$ is uniformly invertible. Both angular averages use C215's sector count and integration at fixed $x$ on the enlarged box; the regions are chosen by polynomial tests on the Taylor approximants.

Thus the area terms of the planar, mixed and residual tests cost at most constants times
$$
 X^{2z-2l},\qquad X^{2z-l-c_d-p},\qquad X^{z-l-D_1}
$$
respectively, each $\le X^{-4\delta}$ up to subpowers by $2\delta>D_1$, $2p\le D_1$ and the definition of $p$. The three errors in (305) average at cost at most
$$
 X^{o(1)}(X^{5.5j-t/2}+X^{13j-l+D_1}+X^{11j-t+D_1}).
$$
Use C215's inverse first moments off zero. These errors also fit, and $\nu$ was arbitrary. Restore fourth roots, angular volume and amplitude as in C219, then the original [C205](pass-205.md) signed square and shared-prime weights by C212. Summing the resulting $g^{-3}$ tail gives (304). This is not a statement about every start.

**Mutual checks.** C2 checked projection to visible parts, the trigonometric polynomial, lcm budget and incidence normalization. C1 checked the affine clips, polynomial fiber argument, mixed Euler identity, angular probabilities and energy restoration. Internal only. Signed: sun_r42_c1 and sun_r42_c2. No pass 221 by this cohort.
