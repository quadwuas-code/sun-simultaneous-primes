# C228: One comparator query and the sharper signed tail

**R44 Persistent. 55/100 (+0) on every-start prime pairs.** C1 transfers a square from a comparator with a separate first modulus. C2 meets the assigned signed bound on the stated common-divisor tail. Both results are classical, neither an every-start conclusion.

## C1. A square against a separately drawn first query

Use [C227](pass-227.md)'s limiting laws. Append to $\lambda,G,R$ an independent record $\xi'$ with (possibly subprobability) law $\beta_v$ given the cell; write $+$ for this operation and $w'=w_{\xi'}(z)$. As in [C212](pass-212.md), this commutes with the weak limits. Choose $(\gamma',\zeta')$ as in C227 at $(v,\xi',w')$ and write $g'(z)=d\gamma'/dw'(z)$ for its Borel density. Let $Q(t)=P_r(t)^2$ for [C220](pass-220.md)'s polynomial. For every bounded nonnegative Borel weight $H$ on $(v,\xi,w,\gamma,\zeta,\xi')$ we have
$$
 \boxed{\qquad \int H\,d\lambda^+
                \le C\int H\, Q(g'(z))\,dG^+ .\qquad} \tag{320}
$$
The right side does **not** use a pointwise density of the hit distribution. The constant is independent of $r$.

First insert $Q(V_n(w',\gamma';z))$ on **both** sides with $n$ fixed. Its coefficient vector before applying $Q$ is a bounded Borel function of $(v,\xi',w')$ only. The input laws under $R^+,\lambda^+$ are dominated respectively by the input projections of $R,J$, up to constants: use their $(v,\xi,z)$ marginals from (318) and common prime domination for $\lambda$. In particular selected coefficient vectors obey [C226](pass-226.md)'s stabilized conductor tests almost everywhere. Approximate them in measure for the sum of the two input laws by a finite-valued rule constant on a finite continuity partition. Use **actual values** of the limiting coefficient rule on good inputs as the finitely many outputs, or zero. Indeed cover its bounded image by a finite mesh, choose a value in each occupied piece, and approximate the preimages by finite unions of balls with null boundary, resolving ties in order. The polynomial remains real on the torus by conjugate pairing.

For such a rule and continuous $H$, draw a comparator row-band on the finite cell. Its exposed answer mod $e'$ determines the rule by (285); the tested leaf at $d$ determines all other weight inputs since $e\mid d$. Apply [C219](pass-219.md) to the marked indicator times $H$ times the polynomial square. Every product has modulus
$$
                [d,e',c(P_1),\ldots,c(P_t)]\le D^4,\qquad t\le 2r,
$$
since a single output supplies all frequencies, and its finite lcm tests hold eventually by diagonal stabilization. Group by final modulus: $d,e'$ divide it, classes at a fixed modulus are disjoint, and the list of Fourier terms is bounded. This costs at most a divisor power in the aggregate error, even after averaging over comparator rows. The whole test is nonnegative before expansion. Pass to the limit, using the continuity sets; then refine the approximants by bounded convergence in measure for fixed $n$. Measure domination extends the result from continuous to bounded Borel weights.

Finally $V_n\to0$ almost surely under $\lambda^+$ by C227 and common prime domination on $(v,\xi',z)$; the selected value uses only those coordinates. Under $G^+\le R^+$ it converges to $g'$ in $L^1$ by (318), C227 and integration over inputs. Both use $0\le V_n\le1$ almost surely on the corresponding limiting laws, not an assumed global bound off the selected coset. Now $Q(0)=1$ gives the assertion.

## C2. Steered short differences meet the council's signed target

Classically, with the full [C225 (315)](pass-225.md) ranges, centers, common modes, original measure and shared-prime weights,
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{.002080+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.00054}}\mathcal B_{ff'}\ll X^{.001000+o(1)}.} \tag{321}
$$
This does not pay all smaller gcds. The proof does not rely on a uniform pivot for product-disk shifts.

### Initial checks and the two choices of shifts

Take [C227](pass-227.md)'s $s,\Delta$. Use [C205](pass-205.md) for $\Delta\le0$. Otherwise $7\Delta\le.01095+o(1)$ and apply [C212](pass-212.md) with its original cutoffs. Indeed, both [C207](pass-207.md) distortion margins through $a=.0175$ exceed $.016$, and $2(.00245),7(.00210)/3$ exceed $7\Delta/3$. We have
$$
 .1705<y<.1851,\qquad Y/(B\sqrt N)\gg X^{.019},\qquad
 B(Y/W)^{1/6}/U\ll X^{-.0253},\qquad \epsilon\ll X^{-.087}.
$$
Check on the first six vertices in C227 (no tolls), taking independent endpoints of C212's cutoffs. Thus it suffices to prove (288) when $\delta>0$.

For $4\delta\ge2u_0$ use C227's $\kappa=.0028$ and [C226 (317)](pass-226.md). The short row is paid by (319). Otherwise set $\kappa=0$ and use C225's rounded first line. In either case use the planar second disk of radius $H/L$, $H=X^{2\delta}$ up to rounding, for the remaining nonzero first differences. The diagonals are paid. The normalized nonzero lengths $t_i$ have inverse first moments up to subpowers by C226 and [C214](pass-214.md), and the displacement is $O(Hm^{-3}/L)$. Put
$$
 t=t_0-\kappa,\quad z=(t+3j)/2,\quad u=l-z,\quad v=c_d-z,\quad
 D_1=4\delta-u,\quad D_2=4\delta-2u,\quad P=4\delta-u-v.
$$
Thus $T\asymp t_1t_2X^t$. Use C225's $M_*=m^{-3}$, $Z=\sqrt{TM_*}$, $\theta=Z/L$, $\theta_d=Z/L_d$, $v_*=Z/(TR_0)$. [C224](pass-224.md)'s entry error is $O(X^{2\delta+8j-l}+X^{7j-.087})$. C226's long directions satisfy exactly the required radial tolerance at all current points; all determinant and angular averages in [C223](pass-223.md) are uniform in this first direction.

### The intermediate range needs a better inverse cost

By C227's simplex clipped first at $4\delta=2u_0$ and separately on each side at the relevant signs of $D_1,D_2$,
$$
 u>.015,\quad v>.0099,\quad j<.00731,\quad
 l-2\delta-8j>.0063,\quad t/2-4.5j-4\delta>.0044 .
$$
Thus the planar pivot survives and the first grid alone suffices if $D_1\le0$ as in C225. For $D_1>0,D_2\le0$ set $p=\max(P,0)$ and $I=\min(D_1,3j)$. Check
$$
 \begin{aligned}
 2p&\le D_1\le2\delta,& l-2\delta-11j-D_1&>.0045,&
 .087-10j-D_1&>.039,\\
 \min(l,t)-9j-2p-4\delta&>.0039,&
 \min(l,t)-9j-I-4\delta&>.0017 .
 \end{aligned}
$$
For the last inequality clip again at $3j=D_1$. At each clip it suffices to keep the retained vertices and all opposite segment intersections.

Apply [C220 (305)](pass-220.md) on the planar determinant region above $cX^{-2p}$ for a sufficiently small fixed $c$. The remaining volume averages $\ll X^{-p}+H^{-1}$ by C220, since the determinant errors are $o(X^{-D_1})$. When $3j\le D_1$ use [C221](pass-221.md)'s deterministic alternative on this remainder: a mixed two-minor is $\gg1/M_*=X^{-I}$ up to constants. When $3j>D_1$ use C220's mixed test down to $X^{-D_1}=X^{-I}$; here the residual first-test volume averages $\ll X^{-D_1}+H^{-1}$ by the linear angular estimate. Thus the area costs fit as in C223. Crucially the inverse terms for **both** two-grid tests are bounded, after averaging up to subpowers, by
$$
 X^{4.5j-t/2}+X^{9j-l+\max(2p,I)}+X^{9j-t+\max(2p,I)}\ll X^{-4\delta}.
$$
Always taking $I=D_1$ would fail this check. No angular gain was credited against inverse terms.

### Three active tests and restoration

For $D_2>0$ put $A=2P+3j$. We have
$$
 \begin{aligned}
 P-D_2&>.0041,&2\delta-P&>.0059,&v-D_2&>.00055,\\
 l-2\delta-14j-A&>.0073,&.087-13j-A&>.047,&
 t/2-13.5j-3P&>.00048,\\
 t-12j+v-A-4\delta&>.032,&t/2-10.5j+u-4\delta&>.010,&
 t-12j-4\delta&>.036 .
 \end{aligned}
$$
Indeed $D_2>0$ implies the rectangle side. These are precisely C225's final margins: two- and three-minor perturbations are $o(X^{-A}/M_*),o(X^{-A})$, the main term $\theta^2\theta_d$ and all inverse costs in [C224 (313)](pass-224.md) fit, and C225's complementary angular split with the same planar disk fits. This pays $X^{-4\delta+o(1)}$ throughout.

Take fourth roots and restore $O(m^2)$ support and $X^{o(1)}m^{-1/2}$ amplitude. C212's (288) and fixed-first-difference conversion therefore give the $X^{-2s+o(1)}$ cofactor mean. [C206](pass-206.md)'s weighted Cauchy **after** C205's signed complete-root square and exact shared-prime convolutions gives the first assertion. Summing $X^{.002080+o(1)}g^{-3}$ over the stated tail gives the second. This does not count exceptions to Sun.

**Mutual checks.** C2 checked the independent comparator law, continuity-set approximation, product-modulus costs and limit transfer. C1 checked the clipped margins, improved intermediate inverse costs, long-shift tests and signed restoration. Internal only. Signed: sun_r44_c1 and sun_r44_c2.
