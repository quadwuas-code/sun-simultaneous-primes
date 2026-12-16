# C223: Row-dependent covers and three-grid cancellation

**R43 Persistent. 55/100 (+0) on every-start prime pairs.** Both assigned tests from Council 220 are met classically. C1 permits an adaptive list of covering moduli without a depth cap other than the terminal ceiling. C2 improves the signed energy estimate for common-divisor tails. Neither proves that every start has a prime pair.

## C1. Classical row-specific covers at arbitrary finite depth

Keep [C215 (293)](pass-215.md)'s sector, terminal ceiling $D$, earlier budgets and **actual** reciprocal and partial-cell fees. Fix a sufficiently large integer $r$ and allow **all finite nested depths**. There are $c_0>0$ independent of $r$ and a fixed $K=K(r)$ such that the same conclusion holds under this condition:

* On each dyad let $W$ be the lcm of the first $K$ primitive conductors in [C208](pass-208.md)'s order, padding by ones.
* **After seeing each row, band, dyad and cell**, choose up to $J\le c_0r^2$ arbitrary integers $b_j\le D$. For each terminal modulus $d$ of that tree require
$$
 \boxed{\qquad u=(d,W),\qquad
                  u/(u,b_j)\le D^{1/r}\quad\text{for some }j.\qquad} \tag{310}
$$

In particular a single row-specific $b$ with $d/(d,b)\le D^{1/r}$ suffices, since $u/(u,b)$ divides $d/(d,b)$. This meets the C1 test from [Council 220](handoff-220.md) with $\alpha=1/r>0$. Unlike [C220 (303)](pass-220.md), no common list of $b_j$ is required, though the leading list defining $W$ can be much longer. There is **no** automatic classical bound here for arbitrary spreads. The conclusion is simultaneous in the permitted choices on each of a fixed positive fraction of starts, with $\gg B_n=S(n)M/L^2$ surviving offsets for each choice. They need not be the same offsets. Quadratic partners might all be semiprimes.

### Actual costs of the representatives

Assign each leaf to its first eligible group $j$. For each $j$ separately use [C222 (308)](pass-222.md) with $\eta=r^{-6}$ and [C220](pass-220.md)'s degree-$r$ polynomial $P$, applied to the indicator $A_{y,j}$ of the **marked** leaves in this group and its conditional reference mean $G_{y,j}$. The argument uses only nonnegativity, the upper one, and low-class support of each summand, so restricting to a group is valid. Empty groups can be included. Choose $K$ above all character indices required on the entire finite ladder before the choices; the approximation and covering constants used to specify it are uniform in the trees and the group. All uses of the ladder may choose different small jumps.

Write $U_{i,j}$ for the resulting comparators in a cell, $i=i(I,y,j)$ for the assigned index. At a marked hit of group $j$, split one into $P(U_{i,j}(q))^2$ and its complement, using the actual larger prime $q$. The latter costs at most
$$
       C r^2\sum_{j'}\sum_{i'} U_{i',j'}(q)
$$
by $1-P(t)^2\ll r^2t$ on $[0,1]$. This envelope depends only on the prime and its cell on the dyad, not the tested row, even though the lists were constructed from all rows. It is bounded by a fixed constant depending on $r$. Using [C207 (277)](pass-207.md) on its level sets and (308)'s first line gives total cost $O(r^2J\eta)+o(1)$ in dyad normalization. In particular we did not bound a row-dependent comparator separately by the common prime measure.

### The reference costs use only one comparator at a time

On each fixed row-band and cell the nonnegative test is
$$
             A_{y,j}(k,p)\,P(U_{i,j}(q))^2,
                \qquad q=(n+k^2)/p
$$
where the forced residue is used on legal pairs. Each nonzero Fourier term of $U_{i,j}$ has conductor $c$ dividing $W$ by (306); it also divides at least one terminal modulus $d'$ of its **representative row's** group $j$ since convolution preserves the individual residue domains. Thus with $b'_j$ from that representative, $c/(c,b'_j)\le D^{1/r}$. Each product in the test therefore has modulus
$$
        [d,c_1,\ldots,c_t]\le d b'_j\prod_{a=1}^t c_a/(c_a,b'_j)
           \le D^4,\qquad t\le2r .
$$
No factor from the tested row's own skeleton is needed beyond its leaf modulus $d$. The expansion has boundedly many Fourier products for fixed $r$, with bounded coefficients. The marked leaves grouped at any single $d$ contribute a zero-one function; grouping the expansion by the lcm thus costs at most a fixed multiple of the divisor count per modulus. This subpower factor affects only the aggregate power-saving error as in [C219 (301)](pass-219.md).

Apply [C218 (299)](pass-218.md) and its C219 extension to all dyads. In C207's normalization the main term is bounded by an absolute multiple of the reference in (308): the factor per cell and row-band is $L S(n)(M^2/T)/(|E| B_n R^2 L^3)=\pi(y)/J_T$. Hence the marked debit is
$$
        \ll J/(2r+1)^2 + J\eta + r^2J\eta +o(1)
$$
using $tP(t)^2\le(2r+1)^{-2}$. First choose $c_0$ small and $r$ large, then the finite ladders, then $\kappa$ small. As in [C213](pass-213.md), maximize the marked debit rowwise before averaging, sum the $O(L)$ dyads against C207's normalization, and apply Markov. Full unmarked leaves and partial leaves use the ordinary simultaneous geometric upper and (293) with sufficiently small fee budget. There is no per-level factor.

## C2. Three projected grids meet the assigned energy bound

Classically, keeping [C205](pass-205.md)'s signed square, shared-prime convolutions, original mean, centers and common modes, we obtain
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{.002500+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.00075}}\mathcal B_{ff'}\ll X^{.001000+o(1)}.} \tag{311}
$$
This leaves smaller gcds, including coprime pairs.

### Scales and margin checks

Use [C220](pass-220.md) with $s=R-.00125$, $\Delta=q-.00125$, original [C212](pass-212.md) cutoffs. For $\Delta\le0$ use C205. Otherwise $7\Delta\le.00948+o(1)$; C207's optimized distortion margins exceed $.016$ through $a=.0175$. In C212 $y=\log_XY\in(.1709,.1844)$, $Y/(B\sqrt N)\gg X^{.019}$, $B(Y/W)^{1/6}/U\ll X^{-.0258}$ and $\epsilon\ll X^{-.087}$. Thus C212 applies; we need (288) only for $\delta=7\Delta-5a-3b_0-4\beta-1.5j>0$.

Retain C220's $R_0=c_*m^3$, rounded radial first line and second disk with $H=\lfloor X^{2\delta}\rfloor$ throughout. Set
$$
 t=y+4\delta-2l+3j,\quad z=(t+3j)/2,\quad u=l-z,\quad v=c_d-z,
 \qquad D_1=4\delta-u,\quad D_2=4\delta-2u,\quad P=4\delta-u-v .
$$
In particular $t$ is unchanged but $z$ uses [C222](pass-222.md)'s $M_*=m^{-3}$. The following checks have fixed slack except the indicated weak inequalities. Use [C196](pass-196.md)'s vertices clipped at $q=.00125$. For the remaining affine checks over $\delta\ge0$ adjoin the simpler **simplex** vertices: all of $(a,b_0,\beta,j)$ zero, or one nonzero exhausting $7\Delta$ in the definition of $\delta$. These generate the enlarged region by scaling the simplex at each clipped vertex. Clip again at the relevant signs of $D_1,D_2$ by intersecting all opposite vertex segments.

* Throughout: $u>.0174$, $v>.0128$, $l-2\delta-10j>.0011$, $t/2-4.5j-4\delta>.0089$.
* For $D_1\ge0,D_2\le0$: $2P\le D_1\le2\delta$, $l-2\delta-15j-D_1>.0045$, $.087-12j-D_1>.046$, $\min(l,t)-9j-D_1-4\delta>.0074$.
* For $D_2\ge0$: put $A=2P+3j$. Then $P-D_2>.0044$, $2\delta-P>.0113$, $v-D_2>.0098$,
$$
 \begin{aligned}
 l-2\delta-16j-A&>.028,& .087-13j-A&>.069,\\
 t/2-10.5j-4\delta&>.0059,& c_d-12j-A-4\delta&>.0065,\\
 t/2-19.5j-2A-D_2&>.0135,& t-30j-3A-4\delta&>.0101.
 \end{aligned}
$$

As in C220 the diagonals in the normalized fourth power cost $X^{-4\delta+o(1)}$. For nonzero differences $T\asymp t_1t_2 X^t$; off zero the relative sizes $t_i$ have inverse first moments $X^{o(1)}$ by C214. The shift and parameter bounds allow C222's improved Hessian price. Use C220's Poisson argument with $Z=\sqrt{TM_*}$, so $\theta=Z/L\ll X^{-u}$, $\theta_d=Z/L_d\ll X^{-v}$, $v_*=Z/(TR_0)\ll (t_1t_2)^{-1/2}X^{4.5j-t/2}$. The case $R_0Z<1$ is paid by $v_*$. For $D_1\le0$ the first planar test alone costs $\ll\theta+v_*$ up to subpowers: the planar pivot remains $\gg1$ since $(H m^{-3}/L+\epsilon)m^{-7}=o(1)$.

### Two or three active tests

For $D_1>0,D_2\le0$ apply C220's area splitting with $p=\max(0,P)$. Its planar and mixed minor errors $O((H m^{-3}/L+\epsilon)m^{-12})$ are $o(X^{-D_1})$. Thus the area costs are bounded by constants times
$$
 X^{-2u}+X^{-u-v-p}+X^{-u-D_1}\ll X^{-4\delta},
$$
including $1/H$ angular errors by $2p\le D_1\le2\delta$. Use (305) with the smaller $M_*$: the three inverse costs average at most $X^{o(1)}$ times
$$
 X^{4.5j-t/2}+X^{9j-l+D_1}+X^{9j-t+D_1},
$$
which fit by the second group of checks.

Now suppose $D_2>0$. Take $\lambda=X^{-A}$ in [C222 (309)](pass-222.md), with planar pivot $\gg1$. The main exponent $-2u-v$ fits by $v>D_2$. After averaging over lengths, the four inverse exponents in order are at most
$$
 4.5j-t/2,\quad 12j-c_d+A,\quad 19.5j-t/2+2A-2u,\quad 30j-t+3A.
$$
They all fit; the last uses the inverse first moments, not an inverse second moment.

For the region left over, use [C220](pass-220.md)'s Euler block at each current point. In the two $w$ axes and radial cofactor direction the limiting three-minor is a nonzero constant times $\det B_0\, r^t A_0 h$, where $A_0=\nabla_w^2 Q_0$ (C220's $A$). This minor is a bounded linear combination of the coordinate three-minors in (309). All three-minors change by $O((H m^{-3}/L+\epsilon)m^{-13})=o(\lambda)$, using the Hessian bound $m^{-3}$ twice and the entry error $O((H m^{-3}/L+\epsilon)m^{-7})$. The two-minor errors are $o(\lambda/M_*)$. Since $|r^t A_0 h|\ll M_*$, failure of the tests defining (309)'s region thus implies
$$
                  |\det B_0|\,|r^t A_0h|\ll\lambda .
$$
On the part with planar determinant bounded below by a fixed small constant, the linear angular condition costs $O(\lambda+1/H)$ at each point. On the rest [C221](pass-221.md)'s radial alternative gives $|r^t A_0h|\gg1/M_*$ and a mixed two-minor $\gg1/M_*$ with a planar pivot $\gg1$. Thus here $|\det B_0|\ll\lambda M_*$, costing $O(\sqrt{\lambda M_*}+1/H)$ by C220's quadratic angular bound. Use the Taylor polynomial planar determinant for the split; its negligible perturbation allows constant slack. The regions and pivot choices are therefore of bounded polynomial complexity. Integrating the angular bounds on the enlarged boxes and using C221's first two tests on these respective regions gives the averaged cost up to subpowers
$$
 X^{-2u}(X^{-A}+H^{-1})+X^{-u-v}(X^{-P}+H^{-1})
                    + X^{10.5j-t/2} \ll X^{-4\delta} .
$$
The last term pays $v_* M_*^2$ globally. The angular estimates here concern the volume terms only, so no independence from the inverse sizes is needed.

Taking fourth roots and restoring the amplitude and volume gives C212 (288). Its conversion at fixed first difference gives the original cofactor mean $\ll X^{-2s+o(1)}$. Apply C206's weighted Cauchy after the exact shared-prime convolutions, giving the first part of (311). The second follows by summing $X^{.002500+o(1)}g^{-3}$ over the stated tail. No conclusion on every start follows.

**Mutual checks.** C2 checked the covered leaves, order of smoothing parameters, selected common prime envelope and single-comparator lcm budget. C1 independently clipped the simplex margins and checked the two-grid split, mixed determinant perturbations, inverse exponents and angular fallback. Internal only. Signed: sun_r43_c1 and sun_r43_c2.
