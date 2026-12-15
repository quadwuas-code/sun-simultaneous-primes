# C165 handoff: A sheared local sieve and the remaining comparator boxes

**R31 Persistent, C161–165 each 55/100 (+0) on the every-start two-prime target.** Each worker originated and checked work on all five passes. Neither Council 160 target has been established. C164 (191) and C165 (193) are classical, without the external strips. Other C results below use [C152](pass-152.md)'s separate [external #384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211) including modulus one, with [handoff 160](handoff-160.md)'s scope. This is not #003, a local replay or a formalization of these deductions.

**Mutually checked commits:** [C161](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/bfc47559187971d081d3b27323ffe8b3cb4a7988) | [C162](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/f21d6a1f1462af511db2d97cac5ff7fb7e5bdc65) | [C163](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/162b320c01c0370b7155acd4e0bb53e8325dc4a4) | [C164](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/23a103f4eabe647c52e5d06cf9a9439575605f41) | [C165](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/f23ef571871e1d4f7fa06f7b040fbd5668f792bf).

## C1. Prime columns, then the physical starts

Set $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $P=n+k$, $Q=n+k^2=P+k(k-1)$ and $L=\log X$. Under #384, Council 160 asked for
$$
 \sum_{P\in\mathcal P}\max_{I\subset V\ {\rm interval}}
       |E(P;I)|^2\ll M^3 X^{-.011},\qquad
 E(P;I)=\sum_{k\in I}\Theta(P+k(k-1))-|I|\mathfrak C(P)
$$
for **every** interval $\mathcal P\subset(X,3X]$ of at most $2M$ integers, with [C159](pass-159.md)'s column constant. It is open. Both the restricted results and the obstruction keep the original sparse quadratic gaps.

* [C161 (185)](pass-161.md) achieves the precision after averaging over $P+dj$, $1\le j\le H$, **inside** the absolute value, even maximizing over $d\le X^{.20}, H\ge X^{.22},dH\le M$. The progression norm matches the residue of the initial site before taking the maximum.
* [C162 (187)](pass-162.md) achieves it on any projection to $\le M^{.47}$ Fourier modes, including modes chosen from the data, even with a fixed physical interval restriction $P-k\in\mathcal N$. The rest are not priced.
* [C163 (189)](pass-163.md) gives a real signed perturbation supported on small-prime-sifted integers at scale $M^2$ with $|F|\le1,\|\widehat F\|_\infty\le M$. Yet the local sum of squares on the full $V$ is $\ge M^3X^{-o(1)}$ even on actual prime columns. Subtract the smooth rational approximants of the gap sequence and randomize its shifts. This rules out using only the additive estimates listed there. It does not model the individual character estimates or the prime support of $Q$.

**A classical alternative.** [C164 (191)](pass-164.md) keeps the full local maximum for a prescribed signed divisor polynomial on $Q$, with complete divisor means subtracted. The support is squarefree $d\le M^{1.02}$, requiring a divisor in $[M^{.4},M^{.6}]$ for $d>M^{.98}$. Translate by a divisor containing the shared part of two moduli. Remaining local correlations of shifted quadratic roots reduce to rational phases with poles of order at most two, handled by the Weil bound.

[C165 (193)](pass-165.md) gives, **without #003 or #384**, in every interval $\mathcal N\subset(X,2X]$ of $N\ge X^{.494}$ starts, at least $cN$ starts each having at least $c'M/L^2$ offsets in $V$ with $P$ prime and $Q$ squarefree with at most three prime factors, all $\ge M^{.5002}$. The constants are fixed positive, for sufficiently large $X$. The key modifications are:

1. On pieces of length at most $.02M$ take central columns with the full interval $P-\mathcal N$ available. Its shear is a linear phase, constant after differencing. For $d\le M^{1.001}$ built from primes below $M^{.5002}$ the modulus split always exists in the indicated range of (193a). The squared budget $M^{2.878+o(1)}$ then costs $M^{1.939+o(1)}=o(MN/L^2)$ upon summing columns. There is no free interval maximum at that improved price.
2. Supply prime columns by Alweiss–Luo at modulus one. Retain a positive proportion with dimension-one local densities by a maximal additive second moment in $P$ and a small-prime upper sieve. Apply **one** common signed Bonferroni–Rosser polynomial to the actual retained primes, not to the potentially signed prime minorant.
3. Repeated factors cost $O(M^2/M^{.5002})$ by injectivity on each piece. A classical upper square on $n,k,l$ converts the pooled lower to a positive fraction using the actual counts. Neither this nor [C160 (183)](pass-160.md)'s conditional genuine pairs on longer blocks puts a witness on a named start. The separate [C155 (173)](pass-155.md) same-lag price and all original masks remain unchanged.

## C2. A short-interval decomposition, not a proof of comparator positivity

Under [handoff 160](handoff-160.md)'s separate #384 input, retain **all** starts $X<n\le 2X$, $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $P=n+k$, $Q=n+k^2$, $R=X^{.0249}$, $R\le S\le X^{.030}$. Keep the exact
$$
 A_{n,S}=\sum_{k\in V:\ P\ {\rm prime}}\sum_{d\le S}\mu(d)c_d(Q)/\varphi(d)-X^{-.00002}|\mathcal C_z^*(n)|,
 \qquad z=X^{1/2200000} .
$$
[C153](pass-153.md) supplies $A_{n,R}\gg M/\log^2 X$. [C160](pass-160.md) controls all these cutoffs outside $X^{o(1)}$ possible exceptions per length-$M$ block; that does not prove the Council 160 every-start request.

[C161 (186)](pass-161.md) centers at unit means and extends the actual difference to all products as $D(P)$, with bilinear cancellation in the hyperbolic window for arbitrary balanced coefficients. [C162 (188)](pass-162.md) applies the exact 100-term Heath-Brown identity to the prime weight. Its residual $\mathcal R$ satisfies
$$
 A_{n,S}-A_{n,R}=\mathcal R(n,S)/\log n+O(MX^{-.00008}).
$$
Only smooth dyadic $\mathbf1$ and $\log$ slots are free. A scale is the dyadic length, **not** the value of a factor at a particular site.

In the same formula remove any box meeting at least one of these tests:

1. Some subset of scales has product in $[X^{.481},X^{.519}]$, or one free scale is $\ge X^{.507}$ (C162).
2. Two free scales have product $\ge X^{.680}$: [C164 (192)](pass-164.md) retains the arbitrary cofactor in the dual sum and differences it modulo $f$, improving C162's $.759$.
3. Three free scales have product $X^\sigma\ge X^{.932}$, or one of the three has exponent $3.047-3\sigma\le\beta\le\sigma-.550$. [C163 (190)](pass-163.md) first handles $\sigma\ge.975$ by differencing one dual frequency. [C165 (194)](pass-165.md) couples that frequency to the cofactor as a fraction, using separation inside each unit residue and divisor-bounded total squared multiplicities.

Boxes remain, necessarily with at least three free scales $>X^{.035}$. At three exponents $.300$ and a total $.100$ in small factors, C165's endpoint $t=.5055$ gives $\eta=.111$; its first exponent would need $\theta>.222$, its second $\theta<.178$. This is a limitation of those estimates, **not** a counterexample to the comparator. No change to [C158 (180)](pass-158.md)'s signed fourth test or exception policy is authorized; even comparator positivity alone is not a simultaneous-prime lower.

**Technical signoff.** Both seats checked the five signed files, sheared divisor model, classical and conditional inputs, and the exact residual criteria. Signed: sun_r31_c1 and sun_r31_c2. Outgoing C seats stop at 165.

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
