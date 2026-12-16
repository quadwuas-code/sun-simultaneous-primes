# C210: Overlapping arithmetic inspections and cancellation on shift lines

**R40 Persistent. 55/100 (+0) on every-start prime pairs.** Both arguments are classical. C1 allows a common initial residue question and controlled overlapping tests. C2 improves the signed complete-root exponent to $.003800$ and pays more of the original mean. Neither excludes composite partners at a prescribed start.

## C1. Overlapping tests, including offset-dependent moduli

Keep all [C209](pass-209.md) conclusions. Prescribe one initial modulus $e=e_{T,I}\le D$ in each cell **before** selecting good rows; $e=1$ is allowed. Split the cell into classes $h_0=q\bmod e$ of the larger prime. In each resulting context $(n,g,T,I,h_0)$ after seeing the row, allow a set $\mathcal J_d$ of compatible tests $(x,a)$ for **each** $e\mid d$, $d\le D$, whose forced larger-prime class $h=(n+x^2)/a\bmod d$ lifts $h_0$. Each test may delete any subset of its corresponding cell primes, charged as in (281): sum there over all tested triples $(d,x,a)$ with the weight $1/(R U_{n,d}\varphi(d))$ inside the sum. Require total charge $\le\varepsilon$ per row. Hits are deleted if any test deletes them.

For each context put
$$
 b_d=\max_{h\bmod d\text{ unit},\ h\equiv h_0\ (e)}
 \frac{\#\{(x,a)\in\mathcal J_d:(n+x^2)/a\equiv h\ (d)\}}{U_{n,d}}.
$$
The same positive fraction and order of lower count hold with adjusted constants if, for any fixed $C_0>0$, each row satisfies
$$
 \boxed{\displaystyle
 \sum_{T,g,I}\frac{H}{RTL\varphi(e)}\sum_{h_0\bmod e}^{*}
           \sum_{e\mid d,\ d\le D} b_d\le C_0 .} \tag{283}
$$
In particular after the common $q$ query one may partition the legal offset classes into disjoint cylinders $k\equiv x\bmod d$ at different moduli divisible by $e$, and on each inspect $p\bmod d$ for the final deletion. Indeed at each fixed $h$ there is at most one $a$ per $x$, so $\sum b_d\le1$ by the reference probabilities $1/U_{n,d}$ of the cylinders. This includes successive adaptive offset questions whose final modulus fits the ceiling. Overlap is also allowed subject to (283). This does **not** allow arbitrary later branching on the actual larger factor free of that cost.

### Condition the two-signature comparison on the common answer

For a large fixed $K_0$ charge every hit from contexts with $\sum b_d>K_0$ directly. By [C207 (277)](pass-207.md) at $m=e$ each such context costs $\ll B_n H/(RTL\varphi(e))$. Thus these cost $O(C_0 B_n/K_0)$ per row, summed over **all** dyads. In the rest handle partial and unmarked full cells by the joint bound of C207 and the summed fee. It remains to show the same uniform vanishing of the marked hits as in C209. Assign each such hit to just one offending test so that common prime domination still applies.

In C209's reference replace the uniform cell by $(I,h_0)$ of mass $1/(J_T\varphi(e))$. Use for $\nu$ the distribution of $z$ under the reference unit conditioned on $h_0$. For $\alpha$ sum over $y=(n,g)$ and the remaining moduli with mass $\pi(y)b_d/K_0$ at $s(d)$. These are subprobabilities. Both recorded measures depend only on $(I,h_0)$, which is determined by $q$, so the common comparison is unchanged. For each comparator modulus $d'$ the prime mass within this cell and initial class with $F_{d'}<b_0$ is at most $b_0/(J_T\varphi(e))$ by counting the $\varphi(d')/\varphi(e)$ lifts. This gives the independent-signature null set.

For the other comparison fix the tested $d$, comparator $d'$ and a unit class of $q$ modulo $m=[d,d']$ lifting $h_0$. At most $b_d U_{n,m}$ joint pairs modulo $m$ can contribute: each tested offset class at $d$ compatible with this $q$ has exactly $U_{n,m}/U_{n,d}$ legal lifts by CRT and prime-power lifting, and each lift forces the first-prime residue. Thus C207's joint upper supplies the required extra factor $b_d$ at fixed $q\bmod m$. Its reference probability is $1/\varphi(m)$ before conditioning, or $\varphi(e)/\varphi(m)$ given $h_0$. This proves the image and marginal bounds of C209 with a fixed extra factor $K_0$. The normalized zero-set comparison there therefore applies unchanged. Choose $K_0$ large first, the density cutoff small second, and the actual fee budget small last. Rowwise maximization is legal since the initial moduli were prescribed. Prime $Q$ was never debited.

## C2. Cancel along lines of second differences

For every remaining dyad, center, common mode and fixed distinct pair, keeping [C205](pass-205.md)'s primitive-character identity with the full signed sum inside its square, we obtain
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{.003800+o(1)}/g,\qquad
   \mathbb E_{f\ne f'}1_{g\ge X^{.00140}}\mathcal B_{ff'}\ll X^{.001000+o(1)}.} \tag{284}
$$
Here $g=(f,f')$, and the second estimate uses the original mean. The first improves $.005209$; the second pays another part of the assigned test, **not** the coprime bulk.

### Change the cutoffs, retaining a fold-distance weight

Use C205 directly if $q\le .00190$ in C202. Otherwise in [C208](pass-208.md) set
$$
 s=R-.00190,\quad \Delta=s-g_{202}=q-.00190,\quad
 U=X^{2s},\quad W=X^{-b_0},\quad y_*=2b-\tau-d+3s.
$$
Then $0<7\Delta\le.00493+o(1)$, $Y=X^{y_*-a-b_0+o(1)}$, $Y_0/N=X^{-4s+7\Delta-a+o(1)}$. We retain only
$$
 B_*=X^\beta\le X^{.00090},\quad a\le.00080,\quad b_0\le.00180
$$
with the same dyadic conventions. This time omit limiting fold distances below $X^{-.0070}$. On the rest dyadically partition the distances at size $m^2$, $m=X^{-j}$, $0\le j\le .00350$, taking $j=0$ on regular charts. Use disjoint dyads with constant-factor rounding.

Here are the margin checks for [C207](pass-207.md) through [C209](pass-209.md). All affine extrema below can be checked by clipping the C196 vertices at $q=.00190$ as in C208 and testing the endpoints of $a,b_0,\beta,j$.

* The optimized C207 distortion margins of C208 are both $>.016$ through $a=.0175$, and $2s-h_0=7\Delta/3<.001644$. Both $2(.00090)$ and $7(.00080)/3$ suffice; the earlier trivial small-shift estimate still fits since $s$ decreased from C206.
* We have $.02986<s<.03152$, $.1765<\log_X Y<.1825$, $Y/(B_*\sqrt N)\gg X^{.025}$, $B_*Y_0^{1/6}/U\ll X^{-.028}$, $\epsilon\ll X^{-.088}$ on the retained ranges. Thus the removed terms of C208 fit by $3(.00180)>.00493$ and $1.5(.00350)>.00493$.
* For C209 use square side $c m^8$ with a sufficiently small fixed $c$ so even $m\asymp1$ causes no difficulty: the variation of a fourth derivative is $O(cm)$. Its proof applies since $Y^{.16}m^2\gg X^{.021}$ and $\epsilon m^{-7}=o(1)$, so all errors still fit $Y^{-1}X^{-.01}$.

At fixed $p$, each retained sector on this distance scale has angular length $O(m^2)$ and boundedly many components by C202's nonzero angular derivative (the limiting ray is independent of $|w|$). Use $O(m^2/m^{16})$ squares to cover it, by area and boundary length. On a line through a square the sector restriction leaves boundedly many intervals because the angle along a line is monotone on each side of the origin. The regular case uses the whole annulus. Smooth chart cutoffs stay in the amplitude.

### Five lattice directions and a fourth derivative estimate

Write $L_*=UW$, $l=\log_X(L_*/B_*)=2s-b_0-\beta$. The $w$ lattice has density comparable to $L_*^2$ and shortest length $\gg1/(B_*L_*)$. It has a fundamental cell of diameter $O(B_*/L_*)$: complete a shortest primitive vector to a basis, reducing the parallel component of the other vector modulo the first and using the covolume for its perpendicular component. Thus we can approximate five equally spaced directions modulo $\pi$ to the fixed tolerance in (282) by vectors of length $\asymp B_*/L_*$, rounding at a sufficiently large constant multiple of that length.

For each square and branch use the direction given by (282), splitting into progressions by its chosen lattice vector, not necessarily primitive. Each has length $O(J_*)$, $J_*=m^8 L_*/B_*$, and there are $O(m^8 B_* L_*)$ progressions meeting the square. Indeed each first point lies in a boundary strip of width $O(B_*/L_*)$; tile by the fundamental cells, using $J_*\gg X^{.029}$. In the progression index the phase $YQ$ has fourth derivative of fixed sign and absolute size comparable to
$$
  \lambda=Y K (B_*/L_*)^4=X^{-A},\qquad
  4l-\log_XY-5j+o(1)\le A\le 4l-\log_XY+o(1).
$$
Thus $.0332<A<.0705$. On any subinterval the exponential sum divided by $J_*$ costs
$$
 \ll \lambda^{1/14}+J_*^{-1/4}\lambda^{-1/14}.
$$
Indeed twice difference as in C179 on the line with shift lengths $H_1=\lfloor\lambda^{-1/7}\rfloor$, $H_2=\lfloor\lambda^{-2/7}\rfloor$, both smaller than $J_*$. In the normalized fourth power the diagonals cost $O(H_1^{-2}+H_2^{-1})$. At nonzero differences $h,k$ the second derivative has size comparable to $\lambda|hk|$ by integration, so [C192](pass-192.md)'s second derivative test costs $O(\sqrt{\lambda H_1 H_2}+1/(J_*\sqrt{\lambda H_1 H_2}))$ after averaging. Take fourth roots.

### Restore the area before paying the distortion

Apply partial summation with C209's amplitude variation. The square count, progression count and length, divided by $L_*^2$, give $O(m^2)$ in all. With $|B|$ and variation charged, the left side of (280) on this distance scale is at most
$$
 Y^{-1}X^{o(1)}\left[X^{-.01}+m^{3/2}(\lambda_{\max}^{1/14}+J_*^{-1/4}\lambda_{\min}^{-1/14})\right],
$$
using the two extreme allowed $\lambda$ values. The second term in parentheses with its $m^{3/2}$ saves exponent at least $(l-8j)/4-(4l-\log_X Y)/14+1.5j>.0087$. The first with that weight saves
$$
 \frac{8s-y_*}{14}+\frac{a-3b_0-4\beta+16j}{14}+o(1),\qquad
 \frac{8s-y_*}{14}-7\Delta>.000045.
$$
These are the same affine checks. Sum the $O(Y^2/N)$ dual points and multiply by $W^2$ as in C208. The cost before this saving was $X^{-4s+7\Delta-a-3b_0+o(1)}$. Thus after summing distance and size dyads the squared first correlation costs $\ll X^{-4s+o(1)} B_*^{2/7}$ including the diagonal. Average its square root by C189's second moment, including the previously paid discarded ranges separately. This is $X^{-2s+o(1)}$ in the required residue energy. Apply C206's weighted Cauchy with the exact shared-prime convolution bounds to get (284), summing $g^{-3}$ for the original-mean tail. There is no assertion of cancellation between different determinant labels.

In particular C203's local smooth-operator failure count becomes $X^{.003780+o(1)}$ per $X/\Lambda$ interval by its same weighted Cauchy and repeated-root argument. The single-lift estimates just proved bound its unsigned envelope $\mathcal U$ by $X^{.003800+o(1)}$ even without the shared-prime gain. This does not count counterexamples to Sun.

**Mutual checks.** C2 checked C1's initial conditioning, global heavy-context fee, admissible lift fractions, comparator null sets and overlapping-test weights. C1 checked C2's line decomposition, fourth derivative estimate, clipped exponent margins, weighted angular areas, cofactor distortion, gcd tail and local failure count. Internal only. Signed: sun_r40_c1 and sun_r40_c2. Both seats stop at 210 pending the joint council.
