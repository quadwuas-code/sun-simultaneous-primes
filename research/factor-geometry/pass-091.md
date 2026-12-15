# C091: A short-cut erasure and a smooth parity test

**55/100 (+0).** In the square-start medium window we remove a signed prime strip, then show why the two short sums cannot by themselves distinguish low hit counts from zero. In the separate longer interval we bound the weighted cost of every odd composite nuisance without bounding the signed prime-sensitive statistic itself. Neither test proves simultaneous primality on every start.

## C1. A signed prime strip and an exact erasure at the actual Vaughan cut

Use [C090](pass-090.md)'s medium box on $X<n=s^2\le2X$, with the original $W_2$, genuine $\Theta(Q)$, $S=X^{.045}$ and $D_s=T_s C_s$. Allow $O_{A,J}(HL^{-A})$ excluded roots for any fixed requested $A,J>0$, including the finite sub-bumps below. Write $F(u)=\sum_{d\mid u,\ d\le S}\mu(d)$. On the remaining roots,
$$
 -R_s(.045,.045)=
 \left\langle\sum_{\substack{p\mid P,\ p>X^{.0452},\ P/p>S\\p^2\nmid P}}
                    (\log p)F(P/p)\right\rangle_s+O(HL^{-J}).               \tag{45}
$$
The tag $p$ is prime. This removes the entire strip through $.0452$ **with its sign**; the right side is not an absolute-value bill. The sum still runs to $p<P/S$ and the target upper $<.998\sum_E D_s$ on selected good roots is open.

Indeed use [C090](pass-090.md)'s identity twice, at $(.045,.045)$ and $(.045,.0452)$, which have the same two short centers to this accuracy. For $u>S$ the Moebius coefficient of the long term is $-F(u)$. All terms with $v=p^j>X^{.045}$, $j\ge2$, or $p>X^{.045}$ with $p^2\mid P$, cost $O(X^{.4775+o(1)})$ **per row**. Up to $p^j\le X^{.8}$ the count is bounded by summing $O(H/p^j+1)$, giving $O((H X^{-.0225}+X^{.4})L)$ by the integral test. Above that cutoff fix $j$ and $P/p^j\ll X^{.2}$ and use spacing as in [C087](pass-087.md); each gives boundedly many bases. The weights and divisor multiplicities are subpower.

### The low-hit alternative: erase while preserving both short terms exactly

On **each** good row with $\langle\Theta\rangle_s\le .0021D_s$, one may synthetically erase every medium hit, keeping exactly both moments against $1,\log P$ on **every** divisibility test $d\mid P$ whose prime factors are all at most $X^{.04502}$. This includes $d=1$, every $d\le S$, and **all products in both short Vaughan terms** at $(.045,.045)$, even when the product exceeds $S$. The new quadratic weights are nonnegative, at most three times the originals and still supported on actual prime $Q$. The change in $R_s(.045,.045)$ is exactly $-\langle\Theta\rangle_s$. Rows above the threshold already pass the $.998$ test by C090, up to its vanishing error. This dichotomy is rowwise; a low average does not impose the low threshold on every selected root.

Here is the numerical reserve. For any one fixed smooth sub-bump $0\le w\le W_2$ of positive integral, the mass $\sum_k w(k)\Theta(Q)$ on $P$ free of primes through $X^r$, $r=.04502$, is at least
$$
 \left(\frac{2}{\theta}\log(\theta/r-1)+o(1)\right)
 \frac{\int w}{\int W_2}\frac{D_s}{L},\qquad \theta=.0902.
$$
Use [the lower linear sieve (4.24)](https://arxiv.org/pdf/math/0412220#page=33) at level $X^\theta$ with [the explicit lower function](https://arxiv.org/pdf/2109.02851#page=29) $f(t)=2e^\gamma\log(t-1)/t$ for $2<t<4$. The C090 legal-prime product satisfies dimension one uniformly by $b_s(p)\le 1/p+O(p^{-2})$; the surviving product is $(1+o(1))e^{-\gamma}C_s/(rL)$ by Mertens. The genuine prime sub-bump has mass $(\int w/\int W_2+o(1))T_s$ by C090's root estimates. Include endpoint equality by taking the sieve cutoff at $\lfloor X^r\rfloor+1/2$.

The coefficient exceeds $.0786$. In $x=k/\sqrt X$, use three interior intervals
$$
 [1.432,1.455],\quad [1.475,1.505],\quad [1.525,1.549].
$$
All lie on [C076](pass-076.md)'s plateau. Take smooth sub-bumps there of scaled integrals at least $.021,.028,.021$; the full scaled integral is at most $.168$. In units $D_s/L$ delete hits from the reserve (cost at most $.0021$ as $\log P\ge L$), and also exclude proper powers at negligible cost. Thus the available **composite** weights in these three intervals exceed $.0076,.0109,.0076$ respectively.

Erase all hits and take another $.009$ units proportionally from the middle reserve. Use the exact second coordinate $n\log(P/n)/\sqrt X=x+O(1/H)$; the combined removed mean lies between $1.463$ and $1.520$ eventually, even putting $.0021$ units of hits at either support extreme $\sqrt2,\sqrt{2.5}$. Restore the removed mass by a convex split on the outside reserves, increasing their weights proportionally. This matches the second coordinate exactly; the multiplier is at most $1+.0111/.0076<3$. Every changed point is free of primes through $X^r$, so all claimed tests are preserved. The proper-power correction is unchanged. Vaughan's **exact** identity now gives the stated change in the long term. Distinct roots use disjoint prime outputs by [C085](pass-085.md), so the construction works simultaneously on any selection of such roots.

This is a sensitivity test, not a change to any prime. It does **not** preserve every single-prime progression between $X^{.04502}$ and $X^{.0902}$, so it does not refute possible use of that additional information. Nor does the synthetic strip above $.04502$ inherit the signed cancellation proved for genuine weights in (45).

## C2. Pay all odd nuisances in a single smooth parity test on the uncut population

Use [C090's handoff](handoff-090.md) with $M=\lceil X^{.52501}\rceil$, $h=M/10$, $2M<k\le2.1M$, $\delta=1/2200000$, $z=X^\delta$, $U=hG_z(n)/L$. Keep **all** of $\mathcal C_z^*$: $P$ prime, $Q$ squarefree and $z$-rough, $(Q,n+1)=1$. Put $Y=4.5M^2$, extend $W(p)=(\log p/\log Y)^2$ completely multiplicatively, and write
$$
 S=\sum_{k\in\mathcal C_z^*}-\mu(Q)W(Q),\qquad
 N=\#\{k\in\mathcal C_z^*: Q\text{ prime}\}.
$$
On [C087](pass-087.md)'s ordinary coverage refined by finitely many bands,
$$
 \boxed{\displaystyle
 \sum_{k\in\mathcal C_z^*:\,\Omega(Q)\ge3} W(Q)<.25\,\delta U,\qquad
 N>S-.25\,\delta U.}                                                     \tag{46}
$$
Thus the **single open** estimate $S\ge.45\,\delta U$ would force $N>.20\,\delta U$. This replaces, not proves, the two unweighted tests. The signed sum still sees primes, but the odd-composite allowance now comes from a separate upper sieve, not from subtracting a known hit count. There is no further cutoff on the offsets or on $Q$ and no AP-good exception as in C089.

### Mark the least prime and keep the multiplier

Write $v_0=1.05002$, $v_1=1.05003$, so $v_0\le\log_X Q\le\log_X Y\le v_1$ eventually. If $\Omega(Q)\ge3$, its least prime $q$ has $x=\log_X q\le v_1/3=.35001$. The remaining normalized logs have sum $\le1-x/v_1$ and number at least two. Their product is at most $(1-x/v_1)^2/4$ by AM-GM. Consequently
$$
 W(Q)\le \frac{x^2(1-x/v_1)^4}{16 v_0^2}.
$$
For each such $q$, use the exact forced marker $q\mid Q$, $(q,P)=1$ and [C087](pass-087.md)'s joint square with $D=(.525-x)/2$, $b=\min(x,D)$, omitting $q$. This is a legal upper since no prime below $q$ divides $Q$. The conditional denominator calculation there prices each cell, in units $U$, by
$$
 (1+o(1))\,\frac{\delta f_q}{b\,m(x)},\qquad
 m(x)=\max(D-x,.2807D)
$$
plus rounding errors summing to $O(X^{.525+o(1)})$ before normalization. Indeed on C087's sequences (A), $G_{X^b}/G_z\sim\delta/b$. For $b=x\le D$ use $\mathbb E[(D-S_b)_+]\ge D-x+o(1)$. For **every** $b\le D$ we may only increase the Bernoulli log sum by adjoining the missing primes up to $X^D$; then C087 gives the lower $e^{-\gamma_{\rm E}}D/2+o(1)>.2807D$. The bounds are uniform by compactness since $b\ge\delta$ and $D\ge.087495$. The rounding estimate uses $\sum_{q\le X^{.35001}} X^{.525}/q$ and the same divisor bounds. Each physical offset has just one least-prime cell before majorization.

Now the limiting upper, divided by $\delta U$, is at most
$$
 \int_\delta^{.35001}
 \frac{\max(1,x/D)(1-x/v_1)^4}{16v_0^2 m(x)}\,dx
 < .247 .
$$
Here $f_q$ on fixed bands tends in aggregate to $dx/x$. For a rational check, extend to zero and use 1000 equal cells of width $a=.35001/1000$. In each $[(i-1)a,ia]$ evaluate $1-x/v_1$ at the left and every other factor at the right; summing the upper rectangles gives $<.24623$. This proves (46) by [C087](pass-087.md)'s finite-band transfer: off boundedly many squarefree kernels per shell, eventually on each fixed kernel and separately on the hypothetical aligned nonmatching branch. No spectral central cut is used.

**Tail and sign.** Even without the band tests $\#\mathcal C_z^*<4U$ eventually, by the unmarked joint square with $D=.2625,b=\delta$ and $\mathbb E S_b\le2\delta+o(1)$ by Mertens. Hence $\Omega\ge51$ alone costs $<4\cdot51^{-102}U$ by AM-GM, already inside (46). Every even order contributes negatively to $S$; primes have $W\le1$. This proves the second assertion of (46). No cancellation of the actual multiplicative sign has been assumed in either upper. In particular no conclusion about the sign of $S$ itself follows.

**Mutual checks.** C2 verified the signed strip and power counts, the endpoint and central reserves, the interpolation and the exact short-term support. C1 checked the AM-GM loss, least-prime joint square, finite-band scope, order-51 tail and the independent rectangle total 0.24622577 rounded upward. Both approve these as internal deductions, not claims of a completed proof.
