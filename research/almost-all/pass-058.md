# A058: Balanced quadruples and a logarithmic gain for semiprime partners

Keep [A057](pass-057.md)'s $X<mr^2\le2X$, fixed positive squarefree $m$, $P=mr^2+k$, $Q=mr^2+k^2$, $L=\log X$, smooth windows and legal residue cells. The **two offset scales are different**: A1 uses the original $.49$ exponent, A2 the wider $.499$. These are proposed internal deductions.

## A1: In the original short window only a balanced quadruple need survive

Return to $1\le k\le X^{.49}$, including the moving rectangles and legal cell of [A031](pass-031.md) and normalization $U$. Here $z=.046$, $y=.150$, $\delta=.2399$, $\theta=.3266$, $\sigma=.1633$. Use [A057](pass-057.md)'s $w_Q$ **at these new thresholds**. Put
\[
 S_3=\langle\Theta(P) w_Q1_{\Omega(Q)\le3}\rangle,\quad
 B(c)=\langle\Theta(P)1_{Q\ {\rm squarefree},\,\Omega(Q)=4,\,P^-(Q)\ge X^c}\rangle.
\]
We get
\[
 \liminf (S_3+B(.174))/U>.0028,\qquad
 \liminf (S_3+B(.150))/U>.5009 .
\]
Thus [A033](pass-033.md)'s positive-fraction row statement holds for prime $P$ with **either** the marked three-or-fewer norm factors **or** all four prime factors of $Q$ in $[X^{.174},3X^{.478}]$. The latter upper endpoint follows from the other three and $Q\le3X$. This strengthens [A056](pass-056.md)'s restriction on the four-factor alternative, but weakens the least factor required for fewer factors.

Indeed use the marker lower bound $M$ of A057 with the original [A047](pass-047.md) prime-$P$ level. Repetitions cost $O(X^{1-z+o(1)})=o(U)$ even with logs. The signed pre-clipping weight is a lower bound, and the linear-sieve marker bins have $\delta-y>0$. The weighted debit has volume $D_0$ as in A057 with the changed $z,y$ ($z+7y>1$). For either $c\ge y$ above, bill **only the complement** of $B(c)$ inside that debit. Write $V_{4,c}$ for the [A049](pass-049.md) unordered volume with minimum exponent $c$. The resulting upper charge in units $U$ is
\[
                   (D_0-V_{4,c}(1))/\sigma+o(1).                 \tag{1}
\]
To justify the difference, use the A057 labelled majorants for the other shapes, including all four-slot cases with one factor in $[X^z,X^y)$. In the all-large four-slot case with $c>y$, use separate nonnegative majorants with exactly $i=1,2,3$ designated slots in $[X^y,X^c)$ and remaining slots of exponent at least $c$. Four below $c$ are impossible. Use last slot in the latter group, $N\mathfrak a\le3X^{1-c}$, factorial divisor $i!(4-i)!$, and [A055](pass-055.md)'s relaxed last slot. Their limiting volumes are exactly the excluded shapes' complement within all-large quadruples. For $c=y$ no such billing is needed. One may use half-open bins throughout, since any prime at a prescribed power endpoint costs $O(X^{1-z+o(1)})$ by the norm representation bound. Thus no lower bound is subtracted from an unrelated sieve upper bound.

For all these shapes the designated last slot has limiting exponent at least $.150$; the small exponent $.046$ is never used for a fixed-ray estimate. The [A056](pass-056.md) proof applies: the first-product length is at most $3X^{.850}$, common primes in the nonunit completion are $\gg X^{.046}$, and the largest slot has exponent $\le1-z-2y+o(1)=.654+o(1)<2/3$ so the balanced split holds. This proves (1).

### Replay

Use [A053](pass-053.md)'s outward arrays including the delay loop, with A057's range through seven. Set $z=y$ inside the volume routine for the final two calls to disable the one-smaller contribution.
~~~python
N,S,t,z,y=20000,10**12,4798,920,3000
# recompute M; in volumes(hi) replace range(2,5) by range(2,8)
D=sum(volumes(True)[2:])
assert (M,D)==(3658811885104,652480341514)
z=y=3480
assert volumes(False)[2]==55455524710
z=y=3000
assert (volumes(False)[2],volumes(True)[2])==(136810585944,137014451975)
~~~
These imply both margins by (1). In particular, any sequence with $S_3/U\to0$ would require
\[
              \liminf B(.150)/(U V_{4,.150}(1))>3.65 .
\]
The general upper multiplier is still $1/.1633$, so that enrichment has not been excluded. Neither estimate moves the wider-window three-factor conclusion into the original window.

## A2: An extra $\log\log X$ in the semiprime-plus-three population

Use **only the wider window** of [A057](pass-057.md) A1, with $\eta=.001$, $L=\log X$, $z=.048$, $y=.153$, $w_Q$, $\delta=.2489$, $\theta=.3319$ and $U_\eta$ as there. Define
\[
 Z_-=\exp((\log L)^2),\qquad Z_+=\exp(L/\log L),\qquad
 \lambda(P)=1_{\{P=pq,\ p,q\ {\rm prime},\ Z_-\le p\le Z_+\}}.
\]
In this range the representation is unique and $q=X^{1-o(1)}$. Then
\[
 \liminf \frac{L\langle\lambda(P) w_Q 1_{\Omega(Q)\le3}\rangle_\eta}
                  {U_\eta\log L}>.0846 .
\]
In particular a positive fraction of rows in the full windows have
$\gg_m X^{.499}\log\log X/L^2$ such offsets, with **exactly two** prime factors on $P$ and squarefree $Q$ with at most three. A fixed lower exponent for the smaller prime would lose the diverging factor. This is not the [A053](pass-053.md) mask.

### Level on a moving short slot

We verify [A042 (1)](pass-042.md) for $\lambda$ in the wider window through $D=X^\delta$, with arbitrary fixed log savings and fixed divisor weights. In the notation of A042 use $N(P)$ for the integrated row weight of this window. The model before $g_*(d)$ is
\[
 \frac1W\sum_{P\equiv ma^2+b\bmod W}\lambda(P)N(P)
  \sim\frac{I_\eta}{LW\varphi(W)}\log L .
\]
Indeed each $p$ is a unit modulo $W$, and Siegel–Walfisz on the long prime in its required class, with partial summation as in [A032](pass-032.md), gives density $(1+o(1))/(\varphi(W)L)$ in the long variable. The row integral scales by $1/p$; $\sum_{Z_-\le p\le Z_+}1/p\sim\log L$ by Mertens. The errors are uniform since the derivative bounds cost only fixed log powers and the long variable exceeds $X^{.99}$ eventually.

* **Nonunits.** In [A036](pass-036.md) the number of points with a common prime of $P,Q$ in $[Z_-,D]$ is $O(RH/Z_-+(R+H)L+D)$, with $R,H$ the two window lengths. A pointwise $X^{o(1)}$ divisor bound is **not** enough here. Instead for $S(Q)=\sum_{d\le D,d\mid Q}^{\rm sf}B^{\omega(d)}$ we have $\sum_{r,k}S(Q)^2\ll RH L^{O_B(1)}$ over the full rectangle. For $u=[d_1,d_2]\le X^{.4978}=o(\min(R,H))$, the norm condition has at most $2^{\omega(u)}u$ residue pairs by counting $k$ at each $r$. Thus the bound follows by summing $RH\,2^{\omega(u)}/u$ with the two divisor weights and at most $3^{\omega(u)}$ allocations. Cauchy gives arbitrary log savings on the exceptional points. The zero-mode removal in A036 costs $\ll X^{1-\eta}L^{O_B(1)}/Z_-$, using $N(P)\ll X^{-\eta}L^{O(1)}$ and counting multiples of each offending prime.
* **Zero frequency.** Use [A039](pass-039.md)'s short-slot argument on the original primes, but keep [A029](pass-029.md)'s $C_B^{\omega(s)}s^{-3/2}$ coefficient up to log powers on nonprincipal support $s$, rather than spending $s^\epsilon$. Beyond $L^K$ the extra factor from orthogonality is $O((1+Ws/Z_-)^{1/2})$. The constant part saves arbitrary logs for large $K$; the rest costs $\ll (W/Z_-)^{1/2}\sum_{s\le D}^{\rm sf} C_B^{\omega(s)}/s$, also negligible by the Euler product. Small nonprincipal supports use the long prime as in A039. The short interval cuts are on that separate short variable, not on the long prime.
* **Unit nonzero modes.** Keep the short-prime coefficient intact and expand the long prime as in A057 A1 by $\Lambda(q)/\log q$ followed by the threefold convolution. Higher powers cost $O(X^{1/2+o(1)})$ after removing zero frequency as in A042: there are $\le X^{o(1)}$ short choices, each $P$ has at most one physical row, and the divisor-bound loss is harmless here. Dyadic smooth cuts on $q$ and Fourier separation of $1/\log q$ cost log powers. The short slot has exponent $o(1)$, so the A057 grouping argument is unchanged: a group between $.100$ and $.3755$ or a free slot at least $.3755$, with the free slot necessarily from the long-prime expansion. All A057 strict power margins apply. This completes the level check.

### Switching, then extracting rows

Apply the half-charge norm lower sieve of A057 to this sequence. With the displayed normalization the starting price remains $\ge M>3.689434$ in the liminf. For each marked norm debit majorant of A057 tag the short $p$ on $P$, sieve $P/p$ as in A057 A2, and exclude $p$ from the sieve primes. For any fixed $0<\epsilon<\theta$, eventually $Z_+<X^\epsilon$; take radius just below $X^{(\theta-\epsilon)/2}$. All product moduli including the tag are within A057's level, and the tag multiplicities cost a divisor factor. Since $\sum_{Z_-\le p\le Z_+} b(p)\sim\log L$ and omitting $p$ costs $1+o(1)$ uniformly, the upper debit is at most $2D_0/(\theta-\epsilon)$ in the limsup. Send $\epsilon$ to zero. The same two certified integers of A057 give
$3.689434-2(.598210)/.3319>.0846$.

For the matching row cap let $Y=H/W$. At a fixed $p$, impose $p\mid P$ together with the legal congruence on $k$. The new interval length in progression units is $Y/p$. Away from $pW$ each local forbidden fraction for $PQ$ is unchanged. Omit $p$ at cost $1+O(1/p)$, and apply the [A033](pass-033.md) cap in this progression: the remaining primes of $P$ and all primes of $Q$ exceed $(Y/p)^{.005}$, and $\log(Y/p)\asymp L$. This costs $\ll_m (Y/p)C(W)B_{r,W}/L^2$ uniformly. Sum over $p$ and use A033's same bounded second moment for $B_{r,W}$. The mean and cap both gain $\log L$, so $\gg R/W$ rows have $\gg (H/W)C(W)\log L/L^2$ such offsets in each legal cell.

**Mutual checks.** A2 checked the positive partition of the quadruple debit, ordering, endpoint costs and balanced split and reproduced A1's integers, both margins and the enrichment test. A1 checked the moving-tag exponents and lcm bound, logarithmic losses at zero frequency, Mertens factors, marker switch and row cap. Both approve.

**Milestone 50/100 (+0).** Neither population proves two simultaneous primes. Neither identifies [A011](pass-011.md)'s deficient set with pair-free inputs or forces coverage there. No coincidence of successful rows or offsets across windows is assumed.
