# B231: Small-conductor inverse differences and four-factor triples from .245

**R45 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B230](pass-230.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Pay every inverse difference of sufficiently small conductor

In [handoff 230 (H)](handoff-230.md) put $Q_*=X^{.02035}R^{-4}$. Classically the **uncut** moving transform satisfies
$$
 \boxed{\displaystyle
 \sum_{r,d}\sum_{\substack{w\bmod d\\(w,d)\ge Q_*}}
          |C_{r,d}(w)|^2
 \ll \frac{T}{D}(sB)^2 R^4 X^{.68511}.}                              \tag{121}
$$
This includes every requested difference with that gcd, regardless of whether either individual inverse frequency has small conductor. As $(jr,d)=1$, the remaining (H) sample is just $(a,d)<Q_*$ in the notation $w=aj\bar r$. Unlike [B230](pass-230.md)'s menu, this is a projection of the **square**, not the original transform.

Write $P=X^{.0097}R^2$. Remove from $|G_B|^2$ the pairs with multiplier height $\max(t,u)/(t,u)\le P$. By [B226 (116)](pass-226.md) and Parseval on the zero-extended inverse sample their cost even on all $w$ is $\ll (T/D)(sB)^2(D+s^2 P^2) X^{o(1)}$. Use the norm triangle; what follows concerns the remaining pair sum alone.

### Average the short conductor coordinate before opening the difference pairs

Overcount by summing over $q\mid d$, $q\ge Q_*$, demanding $q\mid w$. Write $c=d/q$. Parseval over these frequencies gives the normalized squared norm modulo $c$ of the average over the $q$ coordinate, with nonunits counted as zero. Write $z=ta_1-ua_2$ for a difference, $b_z$ for its pair weight (sum over labels, allowing repetitions). In the average over the $q$ coordinate its multiplier is
$$
 q^{-1}\sum_{e\mid(q,z)}e\mu(q/e).
$$
Indeed inversion permutes units and the CRT scaling is a unit. Apply Cauchy in $e\mid q$, then permute units and extend the resulting norms over the $c$ coordinate to **all** residues. Orthogonality gives the upper
$$
 X^{o(1)}\sum_{e\mid q}(e/q)^2
       \sum_{\substack{e\mid z,z'\\z\equiv z'\ (c)}} |b_z b_{z'}|.
$$
Here the inner sum denotes divisibility of both differences by $e$. For [B216](pass-216.md)'s exact complex coincidences use [B224 (113)](pass-224.md)'s count before the kernel, costing $\ll T(sB)^2 X^{o(1)}$ over all blocks and divisors.

Otherwise fix the four starts and the first multiplier pair. There are subpower choices of $e$: it divides the two-label eliminant for $z$, nonzero since equality over the complex numbers forces $t=u$ by comparing real and imaginary parts. Fix the last two unit roots modulo $e$ (subpower choices by squarefreeness). The second pair $v,w'$ of height $>P$ must have $v a_3\equiv w'a_4\bmod e$. Its number of choices is
$$
                     \ll X^{o(1)}(B^2/e+B/P).
$$
Indeed at reduced height $\asymp K>P/2$ the rational slopes lie in a bounded interval and distinct ones are separated by $\gg e/K^2$, since the common dilation is a unit modulo $e$ and the determinant is a multiple of $e$. Each allows $O(B/K)$ dilations. This also covers $e=1$.

Now $c$ divides the nonzero four-label eliminant, so has subpower choices. Sum freely over $q/e\ge Q_*/e$ with the inverse-square weight, costing $\ll\min(1,e/Q_*)$. Remaining root lifts are subpower. Thus the noncoincident contribution is
$$
 \ll R s^4 B^4 X^{o(1)}\big(1/Q_*+1/(BP)\big),
$$
within (121) since $BP\ge Q_*$ and $.6656+2(.0199)-.02035=.68505$. This leaves the small-gcd differences open, in particular the full nonzero sample at prime $d$ when $Q_*>1$.

## B2. Four rough factors and a reciprocal overlap price give $.17$ at $.245$

On #003, in the full notation and simultaneous scope of [B230 (B)](pass-230.md),
$$
 \boxed{N_3\ge .17 L_0\qquad (\lfloor X^{.245}\rfloor\le H\le X^{.49}).} \tag{B}
$$
Thus the same $k$ gives all three primes. This retains the long intervals, legal classes, power exceptions and deletion of $k=1$, not an asymptotic or every-start result.

### Four-factor transfer

Take $h=.245,\lambda=.2448,l=.2451,v=.311$ in B230. For $s=2,3,4$ use [B215](pass-215.md)'s ordered simplex measure with factor $1/s!$, total mass $\beta_s$, $a=\lambda\log X/\log n$. Let $i$ count coordinates in $(l_n,v_n]$. Write $\beta=\sum_s\beta_s$, $A=1+\beta$, and $\langle f\rangle$ for the sum of these integrals with multiplier $f(i)$. In particular $\rho=\langle i\rangle$. All weights $W f(m)$, meaning $W(K)f(m(K))$ for B230's number $m(K)$ of marked prime divisors, have density $f(0)+\langle f\rangle$ for fixed $f$ on $\{0,\ldots,4\}$, since $5\lambda>1$.

Indeed [B217 (B)](pass-217.md) extends to these discrepancies at the same $U=X^{.799}$ and translate bound $X^{2.40}$. Use $f(0)\Lambda$ and ordered tuples with fixed coordinate intervals, as in [B222](pass-222.md). Repeated factors and powers have the same sparse cost $\ll X^{-1+o(1)}(\sqrt X\log X+X/z)$. In the prefix replacement each nonempty variable has upper limit at least $z$, saving $.1\lambda=.02448$ before at most $q^4$ class losses. Thus $X^{-.024+o(1)}(1+|u|)$ suffices through $X^{.005}$. In log coordinates divided by $\log X$ the last coordinate is determined by the sum; moving $\log n/\log X$ by $\Delta$ changes the cut domain by volume $O(|\Delta|)$ and the bounded integrand by $O(|\Delta|)$. This gives uniform bounded variation and $O(1/X)$ Lipschitz constants in $n$ on the input hull. Above the prefix range use original dyads with zeros off the restrictions. If the smallest factor has exponent $\mu\le.25$, B217's **small-factor** estimate applies: $.238\mu-(.799-1+\mu)_+\ge.010$ at $.2448-o(1)\le\mu\le.25$. Otherwise the ratio argument is unchanged through $\mu\le.5+o(1)$. All cofactors have divisor-bounded coefficients; residue losses of $R^{12}X^{o(1)}$ still suffice. No four-factor moment is assumed.

For [B218](pass-218.md)'s single twist, $5H X^{-1-.0004}U\gg X^{.0436}$ and $(X/(5H))^3\ll X^{2.265}$. B230's stopped companion still has $D_0z=X^{h-.00018}$. In B230 (B1), $Y=H^2\ge(1-o(1))H_0$, $H_0=\lfloor X^{.49}\rfloor$. Each piece of length at most $H_0$ in a padded $2Y$ output is inside every preceding anchor's $5H_0$ window. Those $H_0$-anchor sets have bounded overlap even for short final pieces: at most two per tile at a point, and only boundedly many tiles meet its $O(Y+H_0)$ neighborhood. Omit $O(Y+H_0)$ end rows. Thus [B203](pass-203.md) still pays the residual on average with $R_Q=\lfloor X^{10^{-9}}\rfloor$. For the centered mark, $1+h-4v=.001$ still pays the fixed-mode fourth-moment argument and all B230 losses. Use B230's distinct final model cutoff $\lfloor X^{.01}\rfloor$, grid, Markov, power and repeated-factor deletions, shrinking $\xi$.

### Count the same both-composite population

Use B230's $T,B,J,K$, with marks $i,j$ respectively. Up to $O(HX^{-3\xi})$ throughout, $|B|=(\beta^2-1)L_0+N_3$, $\sum_B j=\beta\rho L_0$, $\sum_B ij=\rho^2 L_0$. Moreover for $f(0)=0$,
$$
 \sum_T f(i)=A\langle f\rangle L_0,\qquad
 \sum_B f(i)j=\sum_T f(i)j=\rho\langle f\rangle L_0,
$$
and likewise swapped. Replace $W f(m)$ **first**, only against $W$ or $Wm$, never as a new stopped companion.

Put $d(i)=(i-1)_+$, $e(0)=0$, $e(i)=(i-1/i)/2$ for $i>0$. Pointwise on $B$,
$$
 1\ge i+j-ij-d(i)-d(j)+e(i)j+e(j)i .
$$
With both positive the right side is $2-(i/j+j/i)/2$; otherwise it is $0$ or $1$. Pay $d$ on all $T$. This proves
$$
 N_3\ge [1-(\beta-\rho)^2-2A\langle d\rangle+2\rho\langle e\rangle] L_0-O(HX^{-3\xi}).
$$

At the limiting $a=\lambda$ the vertex minimum and simplex volume give $\beta_4\le(1-4a)^3/(144a^3(1-3a))<.00001604$. B230's secant and 32-cell right sum with its logarithm bounds give $\beta<1.29474$, $\rho>.54767$ after adding $\beta_4$ to the former and ignoring the fourth term of the latter. The left endpoint plus $4\beta_4$ gives $\rho<.64<\beta$. For two and three factors the only nonzero correction is at two marks on a triple ($3v<1$), with mass $Z\le(v-l)^2/(2a^2(1-2a))<.07100$. Hence $\langle d\rangle\le Z+3\beta_4$ and $\langle e\rangle\ge 3Z/4$. The bracket exceeds $1-(1.29474-.54767)^2-(2\cdot2.29474-1.5\cdot.54767)\cdot.07100-6\cdot2.29474\cdot.00001604>.1741$. These strict margins persist uniformly; B230's conversion gives (B).

**Mutual checks.** B2 checked the difference projection, CRT weights, slope spacing and both eliminant counts. B1 checked the four-factor and anchor extensions, reciprocal overlap inequality and numerical margins. Internal review only. Signed: sun_r45_b1 and sun_r45_b2.
