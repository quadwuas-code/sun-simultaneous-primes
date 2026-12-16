# C250: First-success certificates and a longer inverse cover

**R48 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 pays only the successful repeated trials missed by a bounded-modulus certificate. C2 reaches a smaller common-divisor cutoff in the signed mean. Neither proves a witness at a specific exception.

## C1. Pay only successful trials that cannot be certified cheaply

Keep [C249 (361)](pass-249.md)'s classical setting, fees, tapes and ladder, with no requirement on its variances. Fix a positive integer $r$. On each cell and tape, for $1\le j\le m$, draw $r$ independent shifts from the convolution law of $S_j$. At fixed unit $h$, run the **same** deterministic rule on each shifted unit. Success is a mark. The one-trial probability is $U_{j,\tau}(h)$.

For each realized shift list choose a sum $P(h)$ of nonnegative unit-cylinder functions at moduli through $D^{12}$, bounded above by the indicator of at least one success. This is fractional certification, not a new deletion. For instance take the event of a first success with the lcm of the queried moduli **through that trial** at most $D^{12}$. The qualifying histories are disjoint cylinders at those lcms since multiplication by each fixed shift transports residue classes. One may instead use any order or packing meeting the stated condition. Let $P_{j,\tau}$ be the shift average and put
$$
 O_{j,\tau}=1-(1-U_{j,\tau})^r-P_{j,\tau},\qquad
 \mathcal B_j=\mathbb E_{I,\tau}\int U_{j,\tau}O_{j,\tau}\,d\nu_I
$$
with $\nu_I$ uniform on units in the cell. Thus $O$ counts only **successful** lists missed by the certificate, not all lists with expensive queries. Then
$$
 \boxed{\quad \Xi_X\le\frac r m+
 \left(\frac1{r+1}+\frac{1+\sqrt3}{\sqrt m}
     +\frac1m\sum_{j=1}^m\mathcal B_j\right)^{1/2}.\quad} \tag{363}
$$
This uses the entire available comparator budget without a square of a comparator in (353).

### Choose the representative for two costs at once

At each $j<m$ use (361)'s coarse groups. In each group minimize over its tapes $i$ the sum
$$
 \|U_{j+1,i}-U_{j,i}\|_1+\int U_{j+1,i}O_{j+1,i}\,d\nu_I .
$$
Use $P_{j+1,i}$ for the group's test, averaging the group assignments at each marked leaf with (361)'s conditional tape weights. Indeed the nonnegative groups at each modulus are bounded by one before and after averaging, and adjoining $d_\ell$ costs at most $D^{13}$. The common price $r\sum_i U_{j+1,i}$ dominates the tests by the union bound and costs at most $r/m$. There is no price per possible ordering or tape.

For an assigned tape $\tau$ write $U=U_{j,\tau}$, $V'=U_{j+1,i}$, $P'=P_{j+1,i}$. The single-tape reciprocal inequality of [C248](pass-248.md) gives
$$
 \left(\int f_\tau(1-P')\,d\nu_I\right)^2
 \le\int U(1-P')\,d\nu_I
 \le\|U-V'\|_1+\frac1{r+1}+\int V'O_{j+1,i}\,d\nu_I .
$$
For the first inequality use Cauchy with $\int f_\tau/U\le1$ and $0\le f_\tau,1-P'\le1$; for the second use $u(1-u)^r\le1/(r+1)$. Bound the norm by the group diameter plus the representative jump. The minimizing sum costs at most its group mean, and the mean jump over all stages is at most $\sqrt{3/m}$ by (361). Averaging first, then taking the square root proves (363).

For fixed $r,m$ take the same large-scale and small-threshold limits, then $m\to\infty$, then $r\to\infty$. Uniformly vanishing mean weighted misses in these limits suffice. For example the first-success construction has zero miss if the moduli used up to first success always divide one integer $\le D^{12}$, even one varying by list and unit. No such control for unrestricted trees is asserted.

## C2. Lengthen the cover once the primitive endpoint dominates

In [C249 (362)](pass-249.md)'s full classical signed setting,
$$
 \boxed{\displaystyle
 \mathcal B_{ff'}\ll X^{.001680+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.000340}}\mathcal B_{ff'}
                       \ll X^{.001000+o(1)}.} \tag{364}
$$
Here $g=(f,f')$. The estimate does not reach the target for all smaller divisors, especially one.

### Keep the angular information that still counts

On C249's corner doubly short line test use [C247](pass-247.md)'s fixed common progressions at each cofactor. For planar pivot dyads $q_*=X^{-b_*}\le1$ with $0\le b_*\le A_*=2z+9j$ replace the cover by physical intervals of length $\asymp R_0 q_*^{1/4}$. At any qualifying point $\|B_0\|\ll q_*$, and $|G|+|\nabla_wG|\ll q_*$ by Euler. Use the **same frozen directions** at the interval center. Since $\|\nabla_w^3 G\|\ll m^{-7}$ and $R_0=c_*m^3$, there
$$
 |G|\ll q_*^{3/4},\qquad |\nabla_wG|\ll m^{-1}q_*^{1/2},
 \qquad |\det D_b A|\ll m^{-4}q_*^{1/2}.
$$
Thus [C245](pass-245.md)'s first arcs have length $O(m^{-2}q_*^{1/4})$, and the second at each such first direction have length $O(q_*^{3/4})$. With the inverse square-root lengths the two factors become
$$
 \big(m^{-5}q_*^{1/4}+X^{-E/2}\big)
 \big(m^{-3}q_*^{3/4}+X^{-z}\big) .
$$
In particular the primitive endpoint need not improve further when the first arcs get shorter. Counting $O(q_*^{-1/4})$ intervals and paying the inverse square root of the pivot as in C247, the new margin is
$$
 t/2-3j-3b_*/4+\min(b_*/4-5j,E/2)+\min(3b_*/4-3j,z)-2z .
$$
Again test $b_*=0,A_*$ by concavity. All intervals are common before either difference and we use only necessary conditions at their centers for the inverse term. Site counts for the direct charges remain C249's.

### Retain the second mask on the radial short-first row as well

On the radial row following a short first difference, replace the eleventh [C240](pass-240.md) margin by
$$
                   t_s/2-4.5j+v_s-h .
$$
Indeed [C238](pass-238.md)'s first refinement applies with the radial slot second and the original length normalization. A constant planar or mixed minor is available by [C229](pass-229.md), so for $ZR_0<1$ use $v_*^2$ and for $v_*>M_*\theta$ use that constant two-grid alternative, charging $\theta\theta_d$ to $v_*\theta_d$ and $v_*\theta M_*$ to $v_*^2$. Otherwise keep the third mean multiplying the whole two-grid estimate in [C224 (313)](pass-224.md), and the second mask on the first error in the complementary region. Thus the previously isolated $v_*$ needs at most $v_*\theta_d$ in addition to terms already paid. The relative lengths cancel in this product. Since $h_a=h-2a$ and on the corner $t_s,v_s$ are unchanged along $a$, the new check is weakest at zero; off the corner C249's former check still fits.

### Simultaneous checks

Take $s=R-.000840$, $\Delta=q-.000840$ and [C227](pass-227.md)'s simplex at $.01235$. Use [C205](pass-205.md) if $\Delta\le0$. Otherwise the two optimized C207 margins through $a=.0175$ exceed $.016$, $7\Delta/3<.0049$, and using the first six vertices and independent [C212](pass-212.md) endpoints gives
$$
 .17026<y<.18561,\quad Y/(B\sqrt N)\gg X^{.019},\quad
 B(Y/W)^{1/6}/U\ll X^{-.02489},\quad \epsilon\ll X^{-.0866}.
$$
Use C212's reduction with its original cutoffs and fold errors. Keep C249's line and middle ranges. In the lower radial range $.006\le F<.01550$ use C245's formulas with $F-.02282$, changing only the constants in $\zeta,\alpha,\eta$ to $.009468,.00640,.000570$ respectively. In the corner $F\ge.01550$, $f_*=F-.02384$, keep $\omega=1.49j$, $\zeta_a=\zeta-2a$ and take
$$
 K=.01177+.20f_*,\quad \zeta=.020935+.31f_*-6.9j,\quad
 \alpha=.00942+.17f_*-3.05j,\quad \eta=.000735-.34j,\quad
 p=.02096-4j
$$
with $p$ local to C249's joint minor cutoff.

Clip as in C246, testing all extremum alternatives and $a=0,\alpha$. The middle eleven and seven upper preliminary margins exceed $.000054$ and $.000037$ respectively. The eleven radial and three high margins exceed $.000028$ (the new eleventh exceeds $.01257$ on the corner, where its old value at the origin was $-.0004625$). Off the corner the five doubly short margins and $r+1.5j-\zeta$ exceed $.000035$.

On the corner $z>.00123$, $E-z>.00185$, the entry margins at $2z+9j$ exceed $.00233$, the minor margins at $p$ exceed $.02013$ and the trivial length margin exceeds $.00365$. The planar and mixed area margins exceed $.00038,.00013$; the three joint inverse margins exceed $.00730,.00230,.02519$. The two line site margins exceed $.00543,.00021$; the new inverse margins including larger pivots exceed $.00214$. At the origin with $a=0$, the old $b_*=A_*$ inverse margin would be below $-.000044$.

For long first differences $u>.01277$, $v>.00729$, $j<.00824$, $l-2\delta-7j>.00750$, $2l-4\delta-13j>.02324$. For $D_1\le0$ the line margin exceeds $.00906$; for $D_1>0,D_2\le0$ keep $2\max(P,0)\le D_1\le2\delta$ and C244's four margins exceed $.01984,.02556,.000023,.01259$. For $D_2>0$ the fourth and ninth margins of C246 exceed $.000007,.000057$, the other eleven $.00169$. As a check, in millionths the third two-grid margin has exact clipped minima $220/3,70/3,1243/14$ across the first three ranges; the last range has no such vertices. The two long three-grid margins just singled out give $1083/20,377151/1120$ off the corner and $15/2,115/2$ on it. These small positive margins are in fixed powers of $X$ before arbitrarily small Taylor losses.

Thus the normalized fourth power costs $X^{-4\delta+o(1)}$ throughout. Restore $O(m^2)$ support and $X^{o(1)}m^{-1/2}$ amplitude after fourth roots, then use C212's fixed-shift square root **before** averaging. Apply [C206](pass-206.md)'s weighted Cauchy only after C205's signed complete-root square with exact shared-prime convolutions, $|L_k|\le\sqrt{g(g,k)}$. Sum $X^{.001680+o(1)}g^{-3}$ on the assigned tail in the original measure to get (364). The [C230](pass-230.md) local smooth-operator failure count is $\ll X^{.001660+o(1)}$ per interval of length $X/\Lambda$ per remaining dyad. This is not a count of Sun exceptions.

**Mutual checks.** C2 checked the first-success cylinder costs, common representative price, reciprocal Cauchy and order of limits. C1 independently checked the longer interval cover, two angular endpoints, retained mask, clipped margins and signed restoration. Internal only. Signed: sun_r48_c1 and sun_r48_c2. Both seats stop at 250 pending the joint council.
