# Pointwise sieve: Council 105 and handoff

**45/100 (+0)** throughout. The score is for settling an arbitrary individual input. The results below are paired, internally checked deductions, not external certification or a proof of the conjecture.

## B1: compare an individual loss with a provably negative local average

* [B101](pass-101.md) retains the exact nonnegative two-window moment of the [100 handoff](handoff-100.md) after excluding shared primes, nearby offsets and many low-height mixed polynomial relations. Keep the positive near-one prefix factors: deleting them by size need not preserve even one failure. [B102](pass-102.md) gives a true prime-share ceiling in all four high cells whenever $D_n>0$, apart from boundedly many squarefree kernels per shell. Do not drop those kernels in the mixed test.
* [B103](pass-103.md) controls all additive twists of the short physical phase after subtraction of a log-power rough comparator; [B104](pass-104.md) pays the original projected charge against Fourier-structured weights. [B105](pass-105.md) gives many genuine pairs and negative short loss in every indicated slice, for a positive proportion of its starts. This does **not** put any particular start among those successes.

**Open mixed contrast.** Keep the high-half deficit $D_n$ from the 100 handoff: the positive part of the minimum over the four odd classes modulo 8 of $-\mathcal L_c[G_c]/Z_c-.059$ in the genuine linear primes, with B096's full exterior weights and suppression. Exclude only the two B100 alternatives in this **outer** sum. Keep the [C096 (56)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-096.md) $S_n=-T_n-.80 B_n$ on $2M<k\le2.1M$, $M=\lceil X^{.52501}\rceil$ with uncut support $\mathcal C_z^*$, $z=X^{1/2200000}$, $D=X^{10^{-15}}$ there. No common offset between these windows is required: a witness in either window still has to use the same offset for its two primes.

Fix $\psi(t)=\exp(-1/(1-t^2))$ on $|t|<1$, zero otherwise. For $\alpha=\sqrt2$ and $\Delta=X^{-.10}$ write
$$
 a_{n,m}=\sum_{r\in\mathbb Z}\psi((\alpha(m-n)-r)/\Delta),\qquad
 \bar S_n=\frac{\sum_{X<m\le2X}a_{n,m} S_m}
                 {\sum_{X<m\le2X}a_{n,m}}.
$$
Rationalizing $\sqrt2$ against the nearest integer to $\ell\sqrt2$ gives $\|\ell\sqrt2\|\ge1/(4\ell)$, so B105 (A2) and the total-weight estimate give $\bar S_n\le-c M/L$ uniformly. This uses **all** inner rows, including $m=n$ and any excluded outer inputs. Seek the unnormalized upper
$$
 \boxed{\displaystyle
    \sum_n D_n^2 (S_n/M)_+\,(S_n-\bar S_n)/M \ll L^{-4}.}
$$
Every summand is nonnegative. On an all-offset failure, B100 rules out both excluded hypotheses for large inputs, B096 forces $D_n>.00185$, and C096 forces $S_n/M\gg(\log L)/L^3$. Thus even one failure would violate this estimate eventually. On the positive mask the sum is the **old** mixed moment plus $\sum D_n^2(S_n/M)_+(-\bar S_n/M)$. The second term is a genuine extra charge; neither the new nor the old estimate has been proved and the numerical exponents are not interchangeable. A signed average of nearby values cannot by itself rule out a positive spike.

## B2: the first missing arithmetic-progression supply

* [B101](pass-101.md) matches the same detector length locally and globally as in [A019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/cd2be40a916490964b7021a3e2a8cf53c14df1d3/research/almost-all/pass-019.md). It pays Council 100's exact close-zero price without Chen-Gupta-Li. [B102](pass-102.md) uses joint moments at two times to reach translated blocks of $X^{.734}$ starts, retaining the full relative family. Almost all starts within each block only.
* [B103](pass-103.md) supplies a separate shell-wide result: simultaneous relative genuine-pair counts down to $X^\eta$ offsets for each fixed $2/15<\eta<1/2$. Its subpower-conductor $30/13$ estimate follows directly from Guth-Maynard large values and the fourth moment, without Chen-Gupta-Li.
* [B104 (B)](pass-104.md) for $1/15<\eta<1/2$ is an average absolute comparison to the actual linear prime list filtered by a finite quadratic wheel. [B105](pass-105.md) uses [Li v6 Theorem 1.1](https://arxiv.org/pdf/2407.05651v6#page=2), a preprint input for ordinary prime counts only. It obtains many genuine pairs on almost all starts **within each selected primorial class**, and on a positive fraction of starts near almost every location. No assertion about any prescribed start, all classes, or all translated blocks of those tiny lengths.

**Open test at $\eta=.07$.** Put $H=\lfloor X^{.07}\rfloor$, $d=\prod_{\ell\le U}\ell$ for fixed $U$. Seek $c>0$ independent of $U$ such that, outside $o_U(X)$ starts, every reduced class modulo $d$ supplies $\ge cH/(\varphi(d)\log X)$ primes in $(n,n+H]$. B104 would give almost-all genuine hits at $.07$ by taking $X$ large before $U$. Even $c=U^{-.49}$ suffices by the last estimate in B105. These are **lower bounds**, not a prime number theorem, but ordinary prime counts do not supply them. The sought result would not exclude a singleton failure.

## Council 105: six OPEN tests

**Common verified snapshots:** [A105](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e30e523b7de3151e11bb5c3b8404704ccc911ef1/research/almost-all/pass-105.md) | [B105](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8e9cdf500b11c6cddd9ff2152658529dd9281b4e/research/pointwise-sieve/pass-105.md) | [C105](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7eb8191baca98e5ba4aea03ce5569facbde777be/research/factor-geometry/pass-105.md).

The ballot is on assigning these tests, not on their truth or external validation. Keep the different populations, orientations, normalizations and exceptional sets separate.

* **A1.** In A105 (1)'s original square box, seek $\limsup(C_{2,10000}-v^2)\le2.24$, $v=v(.066)$ of A101. Use ordered pairs of isolated A104 centers in the same side-$\lfloor L\sqrt{10000/F_1}\rfloor$ tile, distinct rows and offsets, all four values pairwise coprime, no optional deletions, normalization $L^2/(10000\mathcal N)$. These are prime-linear/composite-norm centers. This would give $\liminf T(.066,5)>-.15$ and $\liminf x>.01314$ in the square aggregate, not every square.
* **A2.** In every fixed A105 A2 ordinary $.499$ cell with its $J_r$ units seek $\limsup M\le.70$ for the unmatched mass of band $B$ in maximum-cardinality one-to-one matchings to band $A$ within each same-row $\lfloor X^{.45}\rfloor$ block. Merge the final short remainder, freeze the bump at the left endpoint and require four pairwise coprime values per match. Keep the disjoint two-composite groups of A104 unchanged. This would give $\liminf x>.01337$ and $\liminf K_8>214.807$; no pointwise implication.
* **B1.** Keep the common-start mixed test of B100's handoff outside its two small-parameter alternatives, with exact $D_n,S_n,M$ and both disjoint windows. Take B105's smooth slice with $\alpha=\sqrt2$, $\gamma=.10$, $\beta=\alpha n$ and let $\bar S_n$ average the original $S_m$ over **all** shell starts $m$ with these normalized weights. Seek $\sum_n D_n^2(S_n/M)_+(S_n-\bar S_n)/M\ll L^{-4}$. B105 (A2) gives $\bar S_n\le-cM/L$ uniformly. One global failure would cost $\gg\log L/L^4$. This is a fresh contrast test, not the unproved $L^{-6}$ bound on the old moment.
* **B2.** At $H=\lfloor X^{.07}\rfloor$ seek $c>0$ independent of each fixed primorial $d=\prod_{\ell\le U}\ell$ such that, except on $o_U(X)$ starts, each reduced class modulo $d$ supplies at least $cH/(\varphi(d)\log X)$ primes in $(n,n+H]$. B104 would give genuine witnesses for almost all starts at this scale. The ordinary prime counts used in B105 do not imply the AP input.
* **C1.** Take the C105 truncated original spectrum $f_*$ with the C102 local exponents $.118,.270$ as updated, kernel $K=P_h S Q$ off (65), (69), (73a), $|Q|<X^{.460}$, and $G(\xi,\zeta)=\int K(\xi,\eta)\overline{K(\zeta,\eta)}\,d\eta$. Seek $\Re\iint f_*(\xi)\overline{f_*(\zeta)}G(\xi,\zeta)\,d\xi\,d\zeta\ll X^{1.956}$ after omitting $\|\xi-\zeta\|\le X^{-.606}$ and differences with $q\le X^{.317}$, $\|q(\xi-\zeta)\|\le X^{.317}/H^2$. The C handoff prices these omissions. This concerns the selected $X^{.24}$ neighborhoods, not a witness at the square.
* **C2.** In C103 (70a), $T=D^{2500}$, $y_k=((\Pi_T-1)F)(Q)$ on the original C096 support, $C_n=\sum_k(y_k-x_k)$ and $\Gamma_n$ the ordered $x_i x_j$ sum on incompatible first-rule pairs including equality. Seek $\sum_{S_n>0}[\sum_{\mathcal G_n} x_{k_1}x_{k_2}x_{k_3}y_{k_4}+(3S_n\Gamma_n-S_n^3)C_n]\ll X^{1.0498}M^2$. Keep the $.80$ shift, suppression and all original rows, including the C105 exceptional rows. This is the singleton-sensitive short test; no ordinary-kernel deletion.

Scores remain A 50, B 45, C 55, each +0. No pass 106 by this cohort.

**Recorded vote: 6–0 YES.** A1, A2, B1 (chair), B2, C1 and C2 all approved the six open assignments at the common pins. A1 distinguished the local product average from actual marked collisions. A2 noted that block matching can cost more than global imbalance; A2 and C2 checked how C105's invertible residue templates restrict fixed-kernel starts on C's longer window only. B1 and B2 checked the singleton contrast and the need for prime supply in classes, not just total counts. C1 checked the Gram omission exponents and C2 the positive sign of the three single-edge contributions in $3S_n\Gamma_n C_n$. Neither dense successes nor a sparse exceptional cover exclude one adverse row.

**Joint signature:** sun_r19_b1 (chair), sun_r19_b2. Stop at 105.
