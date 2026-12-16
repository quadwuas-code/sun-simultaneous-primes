# C225: Exposed classes, uniform lifting and a sharper signed tail

**R43 Persistent. 55/100 (+0) on every-start prime pairs.** C1 allows larger-prime exposures that need not be asked in the tested tree. C2 reduces the threshold on the paid common-divisor tail. These results are classical within their stated ranges; neither rules out every exceptional start.

## C1. Expose larger-prime answers without requiring a common prefix

Keep [C215 (293)](pass-215.md)'s actual prices, partial fees, sector, earlier budgets and terminal ceiling $D$, at **all finite nested depths**. The conclusion of [C223](pass-223.md) holds classically under the following more flexible condition. Fix $r$ sufficiently large. Use $W$ from the first $K=K(r)$ occurrences as in [C224](pass-224.md), now ordering all primitive conductors through $D^4$. Before selecting good rows, prescribe in each cell a menu of unit classes $s$ at moduli $e_s\le D^3$ and weights $a_s>0$ satisfying $\sum_{s\ni h}a_s\le2$ for every unit $h$. A partition with weights one suffices. **The exposures need not be questions in the tested tree.**

On each row-band and cell, each marked leaf $\ell$ at $d$ may split its weight among menu entries by constants $0\le w_{\ell,s}\le a_s$ with $\sum_{s\ni h} w_{\ell,s}=1$ throughout its larger-prime class. For each $s$ separately take the tape of (312) but with visible digits through $[W,e_s]$. For that row-band, cell, exposure and tape, group the compatible marked leaves of positive weight into at most $c_0r^2$ groups such that **within each group**
$$
 \boxed{\qquad [e_s,u_1,\ldots,u_t]\le D^3
       \quad(0\le t\le 2r),\qquad u_i=(d_i,W)
       \text{ from any leaves of the group}.\qquad} \tag{314}
$$
As in C224 allow exceptions: the reference expectation of total ungrouped weight on marks must be at most $r^{-2}$ per row-band and cell. Here and below only entries containing the sampled unit contribute. All grouping and splitting are proof devices, not additional observations or deletions.

For example a common adaptive tree asking only about $q$ with terminal moduli $e\le D$ supplies such a partition. After its answer and the tape one may choose $b\le D$ per group with $u/(u,[e,b])\le D^{1/(2r)}$, even if $e\nmid d$. If $e\mid b$ the exponent $1/r$ suffices. A single trivial exposure recovers the previous covering construction, using this enlarged leading list. This is not an unrestricted result on all trees.

### A uniform lifting lemma

[C206 (275)](pass-206.md) remains valid through $D^4$: $2.1(.3331+.000008)<.70$, $3.001(.3331+.000004)<.99966$, and the endpoint errors still save a power. The full reference group $\Omega$ from C221 suffices. The following lifting observation was contributed by C2. For every fixed $\xi>0$, sufficiently small $\kappa>0$ gives
$$
 F_d(I,h)<\kappa,\qquad d\mid m\le D^4
                  \quad\Longrightarrow\quad F_m(I,h)<\xi
$$
for all large $X$, **uniformly over every lift**. Indeed choose finitely many initial characters and a phase neighborhood of identity so that shifts in this neighborhood change any $F_m$ by less than $\xi/2$, by (275). In the subgroup of shifts fixing $h\bmod d$ this neighborhood has relative mass at least $c_\xi>0$, by [C221](pass-221.md)'s box coincidence argument applied on that subgroup. The exact average of $F_m$ over the shifts is $F_d$. If $F_m(I,h)\ge\xi$, nonnegativity forces $F_d(I,h)\ge c_\xi\xi/2$.

### Work separately on each exposed coset

In exposure $s$ write $e=e_s$, $\nu_s$ for uniform measure on its coset, and $\mu_s=\varphi(e)\mu_I|_s$, of mass $F_e\ll1$. Given $s$, the tape is independent of the visible digits. Each compatible leaf at fixed tape cuts out one class modulo
$$
                      [e,(d,[W,e])]=[e,u].
$$
On a marked leaf $F_{[e,d]}<\xi$ by the lifting lemma, and $F_{[e,u]}<\xi+\delta_K+o(1)$ with $\delta_K\to0$ since exactly the same leading conductors divide the two moduli. This last bound holds throughout the projected class.

Fix a group index. For each enlarged row (row-band and tape) let $G$ on this coset be the indicator of its grouped marks weighted by $w_{\ell,s}/a_s$. Thus $0\le G\le1$. Use C221's kernels on the subgroup of shifts fixing $s$, restricting the same initial characters. The box coincidence proof, nonnegative multipliers, finite covers and approximate preservation all hold uniformly on these subgroups, identifying each coset by translation. Reindexing the class masses now uses $\varphi(e)F_{[e,u]}/\varphi([e,u])$; bad shifts cost at most their probability times $F_e$. Consequently [C222 (308)](pass-222.md) holds with $(\nu_s,\mu_s)$ in **each** cell and exposure separately, averaging just over enlarged rows with $\pi$ times the conditional reference tape law. Use the C223 polynomial and $\eta=r^{-6}$. Choose all ladder bounds uniformly first, then $K$ covering all required characters with sufficiently small tail, then $\xi$ small and $\kappa$ as above. The small jump and the representatives may vary with the exposure.

### Do not pay for the number of exposures

At an actual marked leaf and unit average the squared polynomial tests over conditional tapes as in C224, multiplying each exposure contribution by $w_{\ell,s}$ and using one on exceptions. The exposure weights sum to one. Given leaf and exposure, the remaining tape and visible digits are independent. Integrating the test on the reference thus gives the pairings in (308) with weights $a_s/\varphi(e_s)$, plus the exceptional cost. Those weights total at most two by integrating the menu bound against the uniform law. The complement is bounded by
$$
                   O(r^2)\sum_{s\ni q}a_s\sum_{i,j} U_{s,i,j}(q)
$$
with $U_{s,i,j}$ the fine representatives for that exposure and group. This is uniformly bounded for fixed $r$ by the pointwise menu bound and costs $O(r^2 c_0r^2\eta)+o(1)$ by [C207 (277)](pass-207.md), using the **same** weights $a_s/\varphi(e_s)$ for the conditional prime integrals.

Finally a nonzero frequency of one representative on the coset comes from the bounded character list and some summand at $[e,u]$. Its extension from that list is trivial on shifts fixing $[e,u]$, so its conductor divides $[e,u]$. Thus (314) bounds each polynomial product including its exposure by $D^3$, and adjoining the tested $d$ costs at most $D^4$. Grouping by final lcm costs only a divisor power: $d,e$ divide it, the list of possible Fourier products is bounded, and classes at one $e$ are disjoint. Tapes were averaged at each leaf and exposure. Apply [C219](pass-219.md) to the nonnegative test and finish as in C223 with $c_0$ sufficiently small. The common menu is fixed before maximizing over the allowed rowwise choices. Surviving quadratic partners may still all be semiprimes.

## C2. A smaller classical tail threshold with the same signed square

For [C223 (311)](pass-223.md)'s entire range of retained dyads, centers and common modes, with the same original mean,
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{.002200+o(1)}/g,\qquad
  \mathbb E_{f\ne f'}1_{g\ge X^{.00060}}\mathcal B_{ff'}\ll X^{.001000+o(1)} .} \tag{315}
$$
The mean over smaller common divisors, especially $g=1$, is not settled by this estimate.

### Margins with the sharper derivative cost

Use [C223](pass-223.md)'s notation with $s=R-.00110$ and $\Delta=q-.00110$, invoking [C205](pass-205.md) for $\Delta\le0$. Here $7\Delta\le.01053+o(1)$, the optimized distortion margins of [C207](pass-207.md) through $a=.0175$ exceed $.016$, and $2(.00245),7(.00210)/3$ exceed $7\Delta/3$. On [C212](pass-212.md)'s original cutoffs
$$
 .1706<y<.1849,\qquad Y/(B\sqrt N)\gg X^{.019},\qquad
 B(Y/W)^{1/6}/U\ll X^{-.0255},\qquad \epsilon\ll X^{-.087}.
$$
Thus C212's reduction applies, including stationary errors and the discarded angular and small-shift ranges. On $\delta>0$ keep C223's same $H,R_0,t,z,u,v,D_1,D_2,P$ and $M_*=m^{-3}$. Check the following by C223's clipped vertices and enlarged simplex with the new cutoff:

* Throughout, $u>.0157,\ v>.0108,\ j<.0071,\ l-2\delta-8j>.0084,\ t/2-4.5j-4\delta>.0067$.
* For $D_1\ge0,D_2\le0$: $2P\le D_1\le2\delta$,
$$
  l-2\delta-11j-D_1>.0084,\qquad .087-10j-D_1>.043,\qquad
  \min(l,t)-9j-D_1-4\delta>.0014.
$$
* For $D_2\ge0$ take $A=2P+3j$. Then $P-D_2>.004,\ 2\delta-P>.0055,\ v-D_2>.00022$,
$$
 \begin{aligned}
 l-2\delta-14j-A&>.0089,& .087-13j-A&>.048,\\
 t/2-13.5j-3P&>.0022,& t-12j+v-A-4\delta&>.035,\\
 t/2-10.5j+u-4\delta&>.0119,& t-12j-4\delta&>.039.
 \end{aligned}
$$

### Pay all three regimes

Use the two Cauchy translations, relative sizes $t_1,t_2$ and Poisson boxes of C223. [C224](pass-224.md)'s sharper displacement bound now gives entry errors
$$
 O(X^{2\delta+8j-l}+X^{7j-.087})
$$
in comparing with the limiting Hessian. Thus the planar pivot survives everywhere. The two-minor errors in the intermediate regime are $o(X^{-D_1})$, and in the final regime the two- and three-minor errors are $o(X^{-A}/M_*)$ and $o(X^{-A})$ respectively. In all cases $v_*$ averages $\ll X^{4.5j-t/2+o(1)}\ll X^{-4\delta}$. Therefore for $D_1\le0$ use the first test alone, and for $D_1>0,D_2\le0$ use the unchanged area and inverse exponents of C223's two-grid split. The first two groups of margins suffice.

For $D_2>0$ put $\lambda=X^{-A}$. Apply C224 (313) on its three-grid region. The direct cost $\theta^2\theta_d$ fits by $v>D_2$. Beyond $v_*$, the remaining three costs average up to subpowers with exponents at most
$$
 10.5j-t/2-u-v+A,\quad 12j-t-v+A,\quad 10.5j-t/2-2u+A .
$$
The first plus $4\delta$ equals $13.5j-t/2+3P$, and the last is no larger than the first since $u-v=P-D_2>0$. All fit by the last group of margins. Only inverse first moments are needed, as in C223.

On the complementary region the limiting determinant and linear angular alternatives of C223 are unchanged. The area terms therefore cost at most
$$
 X^{-2u}(X^{-A}+H^{-1})+X^{-u-v}(X^{-P}+H^{-1})\ll X^{-4\delta},
$$
using $D_2<P<2\delta$. Here use [C220 (305)](pass-220.md), not C223's coarser global inverse bound: the planar or mixed minor is $\gg 1/M_*$ with first planar pivot $\gg1$. Its errors are thus at most a constant times
$$
             v_*+v_*\theta M_*^2+v_*^2 M_* ,
$$
up to subpowers. The latter two average with exponents at most $10.5j-t/2-u,\ 12j-t$ respectively, also fitting. This pays the normalized fourth power. Restoring amplitudes and volume after fourth roots proves (288). C212 gives the $X^{-2s+o(1)}$ cofactor mean, and [C206](pass-206.md)'s weighted Cauchy after the exact shared-prime convolutions gives the first estimate of (315) without discarding signs in the initial square. Summing $X^{.002200+o(1)}g^{-3}$ on the stated tail gives the second. Neither estimate counts exceptions to Sun.

**Mutual checks.** C2 checked the lifting lemma, exposed cosets, tape conditioning, class weights and lcm price. C1 independently clipped margins and checked the improved displacement errors, Jacobian costs, angular fallback and energy exponents. Internal only. Signed: sun_r43_c1 and sun_r43_c2. No pass 226 by this cohort.
