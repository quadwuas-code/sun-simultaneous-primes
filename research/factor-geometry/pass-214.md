# C214: Adaptive query paths and planar differencing on the shift lattice

**R41 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 compares entire paths of bounded depth. C2 lowers the full signed complete-root exponent and pays more of the original mean. Neither gives two primes on every row.

## C1. Several adaptive questions about the larger prime

Fix any integer $r_*\ge1$ independent of $X$. In [C213 (289)](pass-213.md) try the following replacement. On each row, band and cell begin at $e_0=1$ and ask $r_*$ questions, each time choosing $e_j$ divisible by $e_{j-1}$ and at most $D$, then observing $q\bmod e_j$. The choice may depend on **all** earlier answers; repeat the last modulus to pad shorter paths. In each terminal context allow C210's overlapping tests at $e_{r_*}\mid d\le D$. Sum the same actual fees over all tested triples. In (283) replace the inner average by the sum over terminal paths of $\varphi(e_{r_*})^{-1}\sum_d b_d$, using that path's modulus. Each path describes one unit cylinder and these partition the reference units. Thus C210's heavy-context argument and single assignment of marked hits still apply. We give the needed comparison; the covering step remains.

### Records of all allowed continuations

At depth $r_*$ record $\xi_j$ for $e_j$ as in [C211](pass-211.md), with visibility bits and the set of allowed terminal signatures. At each earlier depth $j$ record the visibility bits and the compact set of **all** possible next records for $e_{j+1}$ divisible by $e_j$ and at most $D$. These spaces are compact metric with binary encodings: a nonempty compact subset of a space encoded in binary is encoded by its occupied finite prefixes. These form a closed space by the consistency of prefixes and compactness. Put $w_j=w_{\xi_j}(z)$ by (285), and $H_j=(\xi_0,w_0,\ldots,\xi_j,w_j)$. The initial record is common and $w_0=\nu$.

For each cell record $v$ containing $H_0$, all laws $N_j$ of $(H_j,\xi_{j+1})$ for $j<r_*$ under $y\sim\pi$ and a uniform reference unit, and the law $A$ of $(H_{r_*},s)$ under this sampling with the remaining weights $b_d/K_0$ as in C211. Take the same weak limits with cell law $\sigma$, prime measure $\mu$ on $(v,z)$, assigned hit measure $\lambda$ on $(v,H_{r_*},s,z)$ and reference
$$
 G=\sigma(dv) A_v(dH_{r_*},ds) w_{r_*}(dz),\qquad
 G_{v,H_j,\xi_{j+1},z}\le \sigma(dv) N_{j,v}(dH_j,d\xi_{j+1}) w_j(dz).
$$
Indeed at every finite stage the next modulus is fixed by the current path, on which the reference wave law is $w_j$. For the inequality first bound the total subsequent weight per unit by one. These facts pass to limits as in C211. All actual transitions remain admissible and $w_j=w_{\xi_j}(z)$ by closedness. The hit marginal on $(v,z)$ is dominated by $C\mu$.

### Compare against an observable policy

Given $v$, choose each comparator next record as a Borel function of $v$ and its own history so far, from the admissible set in the last record. Obtain its next $w'$ by (285), and finally select an admissible signature $t$ by the same rule. With $\Psi=(v,H_{r_*},s,f_s(z),f_t(z))$,
$$
 \boxed{\displaystyle \lambda\{f_t(z)=0\}=0,\qquad
           \Psi_\#\lambda\le C K_0\Psi_\#G.} \tag{291}
$$

For policies continuous almost everywhere along their evaluation under $\mu,\lambda,G$, repeat [C212](pass-212.md). At finite stages each next record can be realized from the current modulus by the definition of its set, using only the current residue. Every allowed continuation lies in the domain of (285) even in the limit: approximate the parent and wave by realizable pairs, then choose convergent children by Hausdorff convergence, iterating finitely often. Prime mass at $F_{d'}<b$ costs at most $b/J_T$ per cell summed over disjoint comparator paths. For the image estimate, fix both paths. Their answers are all determined by the unit modulo $[d,d']$, the lcm of the **terminal** tests. Sum the compatible classes once as in (287). No modulus ceiling depends on the number of questions.

For general Borel policies take, for each choice, a compact set of its true inputs on which it is continuous, losing total mass $<\epsilon$ over the three measures and all levels. This follows also by taking compact subsets on each side of each output bit, with summable losses. Extend each bit off the set by proximity to its two disjoint compact parts, using constants when needed. Enforce admissibility by keeping the longest possible prefix and completing lexicographically, leaving an admissible output unchanged. This is continuous at each point of the compact set, by the continuity of finite prefix occupancy. Wherever all true inputs lie in their good sets the extended policy agrees exactly and its composition is continuous. For a bounded continuous image test the resulting weak-limit error is $O(\epsilon)$ times its supremum, by the upper and lower semicontinuous envelopes of the composition, which coincide at continuity points. For the prime-null assertion use a continuous cutoff equal to one at zero supported in $(-b,b)$, with arbitrarily small slack for the uniform approximation. Send $\epsilon$ to zero, then $b$ to zero. This proves (291).

## C2. A line first, then a disk

With all the conventions of [C210 (284)](pass-210.md), including the original mean and the signed character identity of [C205](pass-205.md), we obtain
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{.003540+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.00127}}\mathcal B_{ff'}
       \ll X^{.001000+o(1)}.} \tag{292}
$$
This pays another part of the assigned small-$g$ range, **not** the coprime bulk. We use [C213 (290)](pass-213.md) to take a full disk of second differences inside the $w$ sum, without yet using cancellation over $d$.

### Parameters

Use C205 if $q\le .00177$. Otherwise take [C212 (288)](pass-212.md) with $s=R-.00177$, $\Delta=q-.00177$, now retaining
$$
 0\le\beta\le.0011,\quad 0\le a\le.0009,\quad
 0\le b_0\le.0021,\quad 0\le j\le.004 .
$$
The same reduction works. Indeed $7\Delta\le.00584+o(1)$, so $2(.0011)$ and $7(.0009)/3$ exceed $7\Delta/3$ and $3(.0021),1.5(.004)$ exceed $7\Delta$. In [C207](pass-207.md) both optimized distortion margins $\log_X(Y/\sqrt N),\log_X(U/Y^{1/6})$ in its own notation exceed $.016$ through $a=.0175$, and the smaller shifts fit as in C210. In C212 notation $\log_XY\in(.1759,.1829)$, $Y/(B\sqrt N)\gg X^{.024}$, $B(Y/W)^{1/6}/U\ll X^{-.028}$, $\epsilon\ll X^{-.088}$, so the same stationary estimates apply.

Write $L_*=UW$, $l=\log_X(L_*/B)=2s-b_0-\beta+o(1)$, $y=\log_X Y$. We only need to treat $\delta=7\Delta-5a-3b_0-4\beta-1.5j>0$. The useful margins are
$$
 l-13j-2\delta>.004,\qquad
 4l-y-10j-12\delta>.00022,\qquad
 y/2-l-5.5j-2\delta>.0064.
$$
As in C212, clip [C196](pass-196.md)'s vertices at $q=.00177$ and test endpoints. For the middle margin the expression is $8s-y_*-84\Delta+61a+33b_0+44\beta+8j+o(1)$ with minimum $.00023+o(1)$.

### Two different shift sets

Fix $d$ and tile as in C213 by squares of side $D_0=c m^8$ with $c$ sufficiently small. Divide the amplitude by $X^{o(1)}m^{-1/2}$ so its supremum and line variations in each square are bounded, by C209. Use zero outside the square and retained angular sector. At fixed $d$ each line meets the sector in boundedly many intervals as in C210. Normalize each square sum by $D_0^2 L_*^2$.

Put $H=\lfloor X^{2\delta}\rfloor$ and $b_*=B/L_*$. The $w$ lattice has a fundamental cell of diameter $O(b_*)$ by C210. For the first translation choose $H$ successive multiples of a vector of length $\asymp b_*m^{-5}$ within the required angular tolerance of $r$ in (290). Indeed round a sufficiently large constant times $b_*m^{-5} r$ using the cell. For the second translation take all lattice points in the disk of radius $H b_*$. Both sets fit inside radius $o(D_0)$ by the first margin. The disk contains $\asymp H^2 B^2$ points by C179. Each nonzero difference of relative length at most $t$ (in units of the disk radius) has total probability, summed over that range, $O(t^2+t/H)$ by C207. The corresponding bound for the first differences relative to $H$ steps is $O(t)$.

Apply C179's two Cauchy translations to this normalized square sum. In its fourth power the two zero differences cost $O(H^{-2})$ together, since the enlarged support has $O(D_0^2L_*^2)$ sites. For nonzero differences of relative sizes $t_1,t_2$ choose C213's good terminal direction, rounded as in C210 to a lattice step of length $\asymp b_*$. On each resulting progression the second derivative of the twice-differenced phase $YQ$, in the progression index, has fixed sign and magnitude comparable to
$$
 t_1t_2\,Y H^2 b_*^4 m^{-5}K_h,\qquad 1\ll K_h\ll m^{-5}.
$$
Indeed the four corners lie in the square, hence so does the full parallelogram. Here $h$ is the actual second unit direction. The constant number of angular intervals and bounded line variations also hold for the translated products. C210's boundary count gives $O(D_0 B L_*)$ progressions of length $O(J_*)$, $J_*=D_0/b_*$.

Use the [C192](pass-192.md) second derivative bound and partial summation. The product of progression count and $J_*$ restores the square normalization. Both relative-size distributions have bounded inverse half moment off zero. Therefore the averaged nonzero cost in the normalized fourth power is
$$
 \ll X^{o(1)}\left[(Y H^2 b_*^4 m^{-10})^{1/2}
       +J_*^{-1}(Y H^2 b_*^4 m^{-5})^{-1/2}\right]
 \ll X^{-4\delta+o(1)}
$$
by the second and third margins, respectively. Taking fourth roots, restoring the amplitude, and summing $O(m^2/D_0^2)$ squares as in C210 gives (288) with these new parameters. Averaging over $d$ costs only a constant.

C212 now gives the normalized residue energy $X^{-2s+o(1)}$ in cofactor mean. Apply C206's weighted Cauchy to the whole signed character square, including the exact convolution $L_k$ before majorization, to get (292). Its mean tail sums $O(g^{-3})$ as in C205. The local smooth-operator failure count of C210 becomes $X^{.003520+o(1)}$ per $X/\Lambda$ interval per dyad by the same single-lift argument. This does **not** count exceptions to Sun.

**Mutual checks.** C2 checked C1's continuation records, conditional reference laws, terminal lcm comparisons, compact policy extension and continuity error. C1 checked C2's two shift sets, radial rounding, diagonal and inverse moments, clipped ranges, line estimates and restoration of the original mean. Internal only. Signed: sun_r41_c1 and sun_r41_c2.
