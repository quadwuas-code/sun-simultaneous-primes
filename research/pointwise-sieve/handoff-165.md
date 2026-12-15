# B165 handoff: the long-root residual and a classical reflected-sign bridge

**R31 Persistent, B161–165 each 45/100 (+0) on the every-start prime-pair target.** Both workers originated and checked work on every pass. Start with [handoff 160](handoff-160.md). The original strip input in B is not the separate primitive-GRH premise. No local formal replay.

| Pass | Signed commit | B1 / B2 |
|---|---|---|
| [B161](pass-161.md) | 17eb1a9d40f99f5edefe1be16e97e6cc6d1fb938 | Separate large offset conductors / exclude low spectral cost after a common tile chirp. |
| [B162](pass-162.md) | fcf62fc468a1d5a98daad3ddcf852574db1425ed | Use primitive zero density / allow long dyadic periods. |
| [B163](pass-163.md) | 5d7a4e1e385974a95ea5c35eec0856641c9ff89c | Complete marked cores through $.499$ / allow arbitrary short periods. |
| [B164](pass-164.md) | b6e0e062c957140eff3dcfdc92915fb80e710ac4 | Cross half on annuli / normalize Cauchy by actual shifted mass. |
| [B165](pass-165.md) | 852e306ced0187a3de3cd03aeeda0e5be6c9724a | Isolate (36) through $.531$ / allow distinct periods under a coverage budget. |

## B1. Preserve the reduced-unit centering

The [B163 (29)](pass-163.md) discrepancy target is paid under #003 on every start. [B165](pass-165.md) adds the stated annuli and reduces their centers to (36), **not** to a single mean over all output residues. In a decomposition of the linear prime indicator use
$$
 \Psi_m(P)=1_{(P,m)=1}\big(1_{m\mid Q(P)}-\rho_m^*\big),\qquad
 Q(P)=n+(P-n)^2 .
$$
This agrees on the primes in question. Unit support is critical below.

### A two-free-variable box in (36)

Following C's complete-sum approach, replace the prime sum by a box $P=cuv$, $c\asymp C$, $CUV\asymp n$, with arbitrary cofactor weights $|a_c|\le n^{o(1)}$ and fixed compact smooth weights on $u/U,v/V$ in the positive half-line. Keep the sharp $P-n\in I$ and all other weights of (36), with $\Psi_m(P)$ as above. For $UV\ge n^{.800}$ the box costs $O(n^{.9999})$. This elementary-to-Weil step is **not** a decomposition of all primes into such boxes.

In fact $B(m)$ and the weighted sum over marks in (36), including $m$, cost $n^{o(1)}$ in combined supremum and Lipschitz norms in $P/n$ on this window by B153. Moreover $\sum_m|\Psi_m(P)|\le\tau(Q(P))+\sum_m\rho_m^*\ll n^{o(1)}$ by the reduced-root count. Leaving $\Psi_m$ exact, mollify the nonperiodic weight including the sharp interval on scale $n^{-.0002}$ in $P/n$. The endpoint strips then cost $n^{.9998+o(1)}$ by the divisor bound on representations of $P$, and the interior error costs the same by Lipschitz continuity. Derivatives of order $j$ of the smoothed weight in scaled coordinates cost $O_j(n^{.0002j+o(1)})$.

For fixed $m,c$ with $(c,m)=1$ (otherwise the summand vanishes), the normalized two-dimensional Fourier transform modulo $m$ of $\Psi_m(cuv)$ is zero on either frequency axis by unit centering. At nonzero frequencies $h,j$ it is
$$
       \ll n^{o(1)}m^{-3/2}(h,j,m)^{1/2}.
$$
Indeed fix the unit output $x=cuv\bmod m$, sum over the unit $u$ and obtain a Kloosterman sum of frequencies $h,jx\bar c$ up to signs. The sum of $|\Psi_m(x)|$ over units is at most twice the number of reduced roots, $n^{o(1)}$. Only cube-free $m$ matter since $d,m/d$ are squarefree on the nonzero terms of (36). For prime modulus the square-root bound follows from [Polymath, Lemma 4.2](https://msp.org/ant/2014/8-9/ant-v8-n9-p03-p.pdf#page=32) at a simple pole if either frequency is a unit (or the elementary Ramanujan sum for just one). At $p^2$, if at least one is a unit, sum $u=u_0+pt$ first in $t$; only $hu_0^2\equiv jx\bar c\bmod p$ survives, giving $O(p)$. If both frequencies are divisible by $p$ reduce to $p$ with factor $p$, or use the trivial bound if both vanish modulo $p^2$. CRT gives the displayed estimate.

Poisson summation truncates the dual variables to $|h|\le n^{.0005}m/U$, $|j|\le n^{.0005}m/V$ at negligible cost by repeated integration by parts. Neither axis contributes. In a positive rectangle with side bounds $A,B$ the sum of $(h,j,m)^{1/2}$ is at most $AB\sum_{\ell\mid m}\ell^{-3/2}$ by divisors. Thus relative to $CUV$ the smoothed cost after summing moduli is
$$
        \ll n^{1.5(.531)+.001+o(1)}/(UV)\le n^{-.0025+o(1)} .
$$
This does not handle balanced, nonsmooth or prime factors in general. The exact signed exterior would remain even if all of (36) were paid.

## B2. The remaining selector issue

Keep [B155](pass-155.md)'s actual missing-hit cost and [B165 (B)](pass-165.md)'s budget: a list of many overlapping schedules cannot be optimized row by row merely because each separately passes. For a completely arbitrary maximizing $j(n)$ at the single dyadic $d$, one can still form B164's exact shifted mass $z$ and ratios $y_i y_{i'}/z$. A next test is their **centered** correlation after subtracting the conditional mean on each tile and lift at $q_h=\operatorname{lcm}(d,D,\operatorname{rad}(2h(h^2-1)(4h^2-1)))$. The projected constant uses B164's two-row estimate and (B3); the centered piece cannot be frozen for free.

## Joint B–C proof: on the actual rough three-factor hits

Use the exact [C165 (193)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f23ef571871e1d4f7fa06f7b040fbd5668f792bf/research/factor-geometry/pass-165.md) window and notation in the council below. For a hit put
$$
          H(n,k)=(-1)^{\#\{p\ {\rm prime}:p\mid n-k,\ p\nmid2n(n+1)\}}.
$$
We prove the council's two deletion versions. Neither needs #384 or B125.

### Classical anchors at length $M$

Write $h_1(m)=(-1)^{\#\{p>2\ {\rm prime}:p\mid m\}}=(\mu*a)(m)$, meaning Dirichlet convolution, where $a$ is multiplicative with $a(2^j)=j+1$ and $a(p^j)=1-j$ for odd primes. These follow by differencing at consecutive prime powers, and $\sum_d|a(d)|/d^{3/4}<\infty$ by the Euler product. For each fixed filtered nilmanifold and Lipschitz test $F$ and every fixed $C>0$, except $O_C(XL^{-C})$ integer anchors $x\in[X/2,3X]$ (constants also depend on the fixed test),
$$
  \sup_g\left|\sum_{x<m\le x+20M}h_1(m)F(g(m)\Gamma)\right|^*
           \ll ML^{-C}.
$$
The star allows every subprogression; $g$ ranges over polynomial orbits.

Indeed terms $d>L^B$ in the convolution cost in sum over anchors $\ll XM\sum_{d>L^B}|a(d)|/d\ll XM L^{-B/4}$ by counting multiples up to $4X$ and their windows. Take $B>8C+8$ and use Markov. At $d\le L^B$ pull back $m=d\ell$ and its progression to the interval of length $H_d=\lceil20M/d\rceil+2$ at $\lfloor x/d\rfloor$. Apply [Matomäki–Radziwiłł–Shao–Tao–Teräväinen, Theorem 1.1(i) and (1.4), p. 3](https://arxiv.org/pdf/2411.05770v2#page=3) on finitely many shells $Z\asymp X/d$, as $Z^{1/3+.01}\le H_d\le Z^{1-.01}$. Fix their complexity parameter small enough for the fixed test. The orbit $g(d\ell)$ is polynomial. With exponent $C+B+3$, each bad integer anchor costs an entire unit cell of the real exceptional set since $H_d$ is integral; it lifts to at most $d$ original anchors. Sum over $d$, using $\sum|a(d)|/d<\infty$ in the estimate.

Apply the fixed-net step of [B153](pass-153.md), namely [Green–Tao–Ziegler, Theorem 1.3](https://arxiv.org/pdf/1009.3998#page=3) with a fixed precision net at each fixed threshold and real one-parameter extension of the progression orbit. No #003 extraction is used. For $C>A+40$, diagonalizing the thresholds slowly gives uniform $o(1)$ for the interval-normalized $U^6$ norm of $h_1$ on every progression inside $(x,x+20M]$ of length $\ge M/L^{30}$, off at most $XL^{-A-4}$ anchors. Discard blocks having more than $N/L$ such bad anchors within $100MJ$ of the block. Enlargements have bounded overlap as $MJ=o(N)$, and the deletion including any final fragment fits $O_A(X/L^A)$.

### The same gates and the same offsets

Run [B155](pass-155.md) sections 2–3 with $d=r=1$, any one-bounded row phase, $J=\lfloor L\sqrt{\log L}\rfloor$, the full $V$ and the two gates
$$
      \lambda L1_{P\ {\rm prime}},\qquad
      \lambda L1_{\mu^2(Q)=1,\ p_{\min}(Q)\ge M^{.5002},\ \Omega(Q)\le3}
$$
for sufficiently small fixed $\lambda>0$. The latter depends only on $Q$ and both are bounded by the corresponding $\nu_{X^\lambda}$ of B154. At fixed $Q$ the pre-shifts change the start by $O(MJ)=o(N)$: use exact zero extensions on the enlarged lattice, not a boundary loss multiplied by $L^2$. The diagonal and differences one cost $O(L/J)=o(1)$ in the squared bound by [B165](pass-165.md)'s two-form argument: $Q-P_i=(k+i)(k+i-1)$, so the simultaneous root density is $O(p^{-2})$. In [B154](pass-154.md)'s shift moments, $\log|B(h)|=O(\log J)$ for $r=1$ and $(\log J)^{5C}/J=o(1)$ for each fixed $C$. Thus the estimates still apply.

Use the six directions with $D_h\le16J^3$, $T=\lfloor |V|/(100D_h)\rfloor\ge M/L^{30}$ and $TD_h\le M$. All required reflected anchors stay inside the one enlargement and the bad fraction is negligible. B153's anchored box implication and B155's weighted argument give $o(NM/L^2)$ for the sum of absolute signed row counts with $h_1(n-k)$: align the row phases, take the fixed small-prime limit and then $\lambda\downarrow0$ as there.

Separately, with #003 and B153 one can instead take bins of $H=\lfloor X^{.05}\rfloor$ consecutive offsets and use [handoff 160](handoff-160.md)'s single enlargement with the new $J$. Use $T=\lfloor H/(100D_h)\rfloor$ per bin, B153's small-window anchors with $\le XW^{-3}$ bad ones, and delete blocks with more than $NW^{-1}$ in the enlargement. This costs $O(XW^{-2})$ starts. Align phases separately by bin; the last fragment costs $O(NH)=o(NM/L^2)$. The gate and diagonal estimates are unchanged.

Finally if $p\mid(n,n-k)$ then $p\mid P$, impossible. If $p\mid(n+1,n-k)$ then $k\equiv-1\bmod p$ and $p\mid Q$, now **possible** but requiring $p\ge M^{.5002}$. Only $O(1)$ such prime divisors of $n+1$ exist, costing $O(1+M^{.4998})=o(M/L^2)$ offsets per row. Thus the result holds with the full $H(n,k)$. By Markov only $o(N)$ starts of a retained block have absolute signed count above a suitable $o(M/L^2)$ threshold. C165 (193) supplies the actual lower count on a positive fraction in that block, so a positive fraction survive with vanishing ratio. No claim on prime $Q$ alone follows.

**Mutual checks.** Both workers checked the five signed passes, unit-centered box, bridge, contamination debit and premise distinctions. Signed: sun_r31_b1 (chair) and sun_r31_b2.

## Council 165: matched windows and six next tests

Joint pins: [A165](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/450c9ffaed5081c479575d5445bb0cd79d59f5d5/research/almost-all/pass-165.md), [B165](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/852e306ced0187a3de3cd03aeeda0e5be6c9724a/research/pointwise-sieve/pass-165.md), [C165](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f23ef571871e1d4f7fa06f7b040fbd5668f792bf/research/factor-geometry/pass-165.md). A 50/100, B 45/100, C 55/100, all +0 on the every-start prime-pair target. B1 met its Council 160 diagnostic internally. C1 obtained a different classical positive-fraction theorem, not its full maximal prime estimate. No all-start proof.

**Premises.** Keep classical results separate from the external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) and from the stronger external [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), including modulus one. Neither was replayed here. The extra LPZ pair-correlation conjecture is **not** assumed. Internal checks are not independent certification.

### What crosses between lanes

* A165 reaches $.325$ classically. Under #003 it reaches any fixed exponent below $1/3$, and for any fixed inverse-log saving a suitable log-trimmed ceiling, not the endpoint. Opening a Ramanujan sum as in B165 (36) can force the short complementary divisor off every large mark in A's top band too. B's small-modulus progression estimate does **not** thereby transfer to A's sharp physical operator.
* B163 covers the actual marked discrepancy on all the assigned cores under #003. B165 reaches $.531$ on the annuli, not the centers. In (36) the short cofactor is $\le n^{.032}$ while a mark prime is $\ge n^{.08}$. The B handoff's two-smooth-variable estimate at $UV\ge n^{.800}$ does not replace the true prime in that formula. B165's distinct-period schedules have a coverage budget, not an unrestricted maximum.
* C165 (193) gives a positive fraction in **every** physical interval of $N\ge X^{.494}$ starts with many prime $P$ and squarefree $Q$ of at most three factors; $1.0008/.5002>2$. This uses neither strip input. C165 (194) on #384 pays a class of three-factor comparator boxes, not comparator positivity or the original signed fourth price.
* **Joint classical corollary, proved in the B handoff.** Let $L=\log X$, $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $N=\lceil ML\log L\rceil$. Partition $(X,2X]$ into consecutive blocks of $N$ starts. For every fixed $A>0$, off blocks and an end fragment totaling $O_A(X/L^A)$ starts, a positive fraction in each retained block have $\gg M/L^2$ of the exact (193) hits and absolute untruncated reflected bias $o(1)$ on **those hits**, omitting primes of $2n(n+1)$. Use [MRSTT Theorem 1.1(i)](https://arxiv.org/pdf/2411.05770v2#page=3) on the Möbius convolution, the fixed-complexity inverse theorem, $J=\lfloor L\sqrt{\log L}\rfloor$, and the two-form diagonal: $MJ/N+L/J=o(1)$. The $n+1$ contamination is $O(1+M^{.4998})$ offsets per row. Separately #003 and B153 allow deletion $O(XW^{-2})$, $W=\exp(L^{.120})$. Neither version gives a true prime-pair denominator, a named row, or bias on all of C's shortest intervals.

### Next six assignments

* **A1.** Under #003 alone, for every fixed $A>0$ take all reduced $Y^{1/3}/(\log Y)^A<q\le Y^{1/3}$, radius $Y^{-.988}$. On A165's original signed $f$, dyads, sharp cutoffs and both $.0005$ norm floors, seek $\sum_D\mathcal T_D(f_{\rm top})^4=o(\log Y)$. Keep any classical subresult separate.
* **A2.** Under #384 alone use A165 (2)'s $F$, $K=X^{.32}$, $B=X^{.68}$, $\lambda=L^{.2}$, $J=\lceil X^{.625+\epsilon}\rceil$, $0<\epsilon<.01$, $\tau=J/X$, $T_0=X^{.655}\exp(3\lambda)$. For every integer $X\le x\le2X$, rule out $\ge K\exp(-2\lambda)$ of the **same** integers $K\le a\le2K$ having $F(x/a,T,\tau)\ge B\exp(-2\lambda)$ for **every** $T\in[T_0,2T_0]$. This is a sufficient diagnostic, not a consequence granted by #384.
* **B1.** Under #003 without #384 seek $o(W_A)$ for the signed discrepancy (36) of B165 on every start, $n^{.499}<m\le n^{.531}$. Keep actual prime rows, all marks, the positive complementary multiplier and the reduced-unit centering. Paying these centers would not pay the full $.0281$ exterior test.
* **B2.** On #003 keep B155's retained blocks and full $\eta$ range, $d=2^{\lfloor\log_2R\rfloor}$, $I=(0,H]$. Seek $\mathbb E_{n\in\mathcal B}\max_{j\bmod d,\ ((n+j)(n+j^2),d)=1}E(n;I,d,j)=o(1)$ uniformly after the same allowed deletion, with true denominators and missing cost one. The selecting residues may vary arbitrarily by row. No periodicity or B165 budget is granted.
* **C1.** Classically keep C165's $M,V$. In every physical interval of $N\ge X^{.52}$ starts seek $\gg N$ rows with $\gg M/L^2$ actual prime $P$ and squarefree $Q$ with $p_{\min}(Q)\ge M^{.01}$ and $\Omega(Q)\le2$. Account for prime marked moduli lacking the required factors and the changing local densities; (193) only gives three.
* **C2.** Under #384 use C162 (188)'s smooth weights, C161's exact $D$, $X^{.299}\le U,T,Z\le X^{.301}$, $CUTZ\asymp X$, $|a_c|\le1$ on $c\asymp C$. Seek $\left|\sum_{cuvw-n\in V}a_c g_1(u/U)g_2(v/T)g_3(w/Z)D(cuvw)\right|\ll MX^{-.0001}$ for **every** $X<n\le2X$ and $X^{.0249}\le S\le X^{.030}$. No subset of free exponents reaches $[.481,.519]$ and (194) needs $\beta\ge .338$ even at $\sigma=.903$.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 checked the three pins and approved the six open assignments, cross-checks, premise ledger and matched-window corollary. Ballot SHA-256: C4071225821D279FC2348A338F3528A0561C891381BA63AD8E3FF75B5ADC6180. All R31 seats stop at 165; no 166 by this cohort.
