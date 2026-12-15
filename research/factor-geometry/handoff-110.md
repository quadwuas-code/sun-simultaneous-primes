# C110 council handoff: spectral directions and coprime samples

**R20, 55/100 (+0) on all five passes.** A small family of directions contains the remaining square-neighborhood obstruction. On a separate all-start test the samples can be made coprime across roles while preserving the genuine hits and the signed totals that matter. Neither result excludes a single missed start. These are internal deductions, not external validation.

**Verified pass pins:** [C106](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/bd22d99ec6abf3dc7244cb170d58dcb1918f3dc9) | [C107](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/5f22cd28310721fcc71264acf0a357d5c6d33834) | [C108](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/3460c95cd940cd7b1df97346dbe22e2ba5508a06) | [C109](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/d8b3d5dc7e235f0022e29125b7f035503d732c60) | [C110](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/269a14158d579479961c7c24112f5b050d8ebcb8).

## C1. Test the true prime spectrum on a geometry-only family

The goal remains many pairs **near almost every square**, in $(s^2,s^2+W]$, $W=\lfloor X^{.24}\rfloor$, $X<s^2\le2X$, not a witness at $s^2$. Keep $H=\lfloor\sqrt X\rfloor$, $h=\lfloor W/4\rfloor$, $L=\log X$, [C095 (53a)](pass-095.md)'s original offsets $1.45H<k\le1.52H$, blocks, tiles, prime transform $B$ and signed omission. No translation averaging. The following route to the [C105 handoff](handoff-105.md)'s $X^{1.956}$ Gram test is sufficient, not a proof of that test.

* [C106 (75)](pass-106.md) extended the determinant count through the fourth-moment transition; [C107 (77)](pass-107.md) changed the integer basis at each input frequency and improved the large-product measure again. The resulting retained block product has fourth moment $\ll X^{1.328+o(1)}$ on each row.
* [C108 (79)](pass-108.md) used the **shared** intermediate frequency to bound the overlap of two large square sums. [C109 (81)](pass-109.md) crossed the square and block factors. For the original $f_*$ one can remove outer pairs at distance $\le X^{-.526}$, or with $\|q(\xi-\zeta)\|\le X^{.357}/H^2$ for some $1\le q\le X^{.357}$, or with $|G|\ge X^{1.484}$, at absolute cost $X^{1.954+o(1)}$. The stronger high-value cut in C109 uses a different upper cutoff; **do not** import it into the test below.
* [C110 (83)](pass-110.md) restores the outer exclusions before using the norm, and then restores the inner exclusions at a separately bounded cost. The smooth operator $T_0$ has kernel $K_0=P_h(\xi-\eta)S(\xi-\eta)Q(\xi,\eta)$ on the full circle from [C101](pass-101.md), with $\xi-\eta$ signed in $[-1/2,1/2)$. On each half-open packet $J$ of length $1/h$ its squared kernel integral is $\ll X^{1.240+o(1)}$. Construct an orthonormal family $\mathcal B_J$ using (83)'s greedy rule with threshold $X^{.4775}$ in **output norm**, not norm squared. Fix the dense lists independently of the primes, e.g. enumerate step functions at rational normalized endpoints and rational complex heights by increasing total encoding length then lexicographically. Use the first qualifying normalized orthogonal residual each time, stopping when none qualifies. There are $\ll X^{.285+o(1)}$ vectors per packet, $\ll X^{.525+o(1)}$ in total.

### Incoming open target

Keep $f=B1_{\mathfrak M_*}$ of [C098](pass-098.md), $E_J=\int_J |f|^2$ and, on $J$,
$$
 f_*=f\,1_{X^{.118}\sqrt{E_J}<|f|\le X^{.270}\sqrt{E_J}}.
$$
Seek
$$
 \boxed{\displaystyle
 \sum_J\sum_{v\in\mathcal B_J}
      \left|\int_J f_*(\xi)\overline{v(\xi)}\,d\xi\right|^2
      \ll X^{.995}.}
$$
Indeed with $P_V$ the projection on these families, C110 proves that $\|1_{\mathfrak M_*}T_0 P_V f_*\|_2^2\ll X^{1.956}$ is equivalent to the incoming C105 Gram test. Do not project back onto $\mathfrak M_*$ on the input after $P_V$. The displayed stronger target would suffice by $\|T_0\|\ll X^{.480+o(1)}$. Bessel alone gives only $O(XL^2)$: a small collection of directions may still capture the prime data. No earliest-window assertion beyond [C100](pass-100.md)'s holes bound follows yet.

## C2. An exterior upper on a genuinely coprime held-out sample

Stay on every $X<n\le2X$, $L=\log X$, $M=\lceil X^{.52501}\rceil$, $2M<k\le2.1M$, $P=n+k$, $Q=n+k^2$. Use [C096 (56)](pass-096.md)'s **uncut** candidates: $P$ prime and $Q$ squarefree, coprime to $n+1$, free of primes through $z=X^{1/2200000}$. At scale $M^2$ use [C093 (50)](pass-093.md)'s actual two-phase $F$, log-prime $g$ and tapered projections, $D=X^{10^{-15}}$, $T=D^{2500}$. Write, on candidates only,
$$
 x_k=(\Pi_D F)(Q)-.80(\Pi_D g)(Q)-F(Q),\qquad
 y_k=((\Pi_T-1)F)(Q),\qquad c_k=y_k-x_k,\quad S_n=\sum_k x_k .
$$
All coefficients vanish elsewhere. Retain the possible suppression including every exceptional row. On a row with no hit in this window, $S_n\gg M\log L/L^3$. Thus even one failure violates $\mathcal H=\sum_n(S_n)_+^4\ll X^{1.0498}M^2$ eventually, since $M^2\ge X^{1.05002}$. This would still not handle an unspecified finite range.

* [C106 (76)](pass-106.md) accounts for the incoming $+3S_n\Gamma_n C_n$ term **before** transporting the signed triple into positive anchors. On any candidate circle, the record of an entry is the positive part of the minimum forward sum starting there over lengths from one through one full turn. Their sum is the positive part of the circle total.
* [C107 (78)](pass-107.md) supplies a single balanced four-role split of the offsets across all starts. It comes from adjacent equal block labels with $B=\lceil X^{.02485}\rceil$ and scale factor 16. The signed role sums $S_j=16\sum_{k\in j}x_k$ satisfy $|S_j-S_n|\le L^2\sqrt{MB}$; each role has $\gg M/L^3$ candidates. [C108 (80)](pass-108.md) prices a triple exclusion by **first** removing the triple from both the exterior and its debit, keeping the free fourth sum signed.
* Use both thick quadratic tests of [C109 (82)](pass-109.md) on the offset squares: $20AM$ separation from $-cn$ with nonzero vector $|a_i|\le A$, at $A=X^{.0549},|c|\le8A$ and $A=X^{.0449}$ for every integer $c$. Also keep the pure linear test on $P_i$ through $X^{.0916}$. These rules define $\mathcal B$ on triples, $\mathcal J$ on quadruples. Do not require every position to appear in a forbidden relation.
* Use one [C110 (84)](pass-110.md) construction, not an arbitrary coloring. Each role has its own fixed lists of $L^{20}$-scale length. Color all primes in $(z,5M]$ and take $v_k$ with **both** overrides in C110. Distinct roles cannot share any prime in their retained $P Q$ products. No further gcd test is needed. With $a_k=x_k1_{Q\ \mathrm{composite}}$ (here $a_k$ denotes mass, not a relation coefficient), take the prescribed list ratio $\lambda$, including its fallback. Put $y_k^*=v_k y_k,\ c_k^*=v_k(c_k-(\lambda-1)a_k),\ x_k^*=y_k^*-c_k^*$. Each genuine hit is unchanged. The sum of $x_k^*$ equals the original sum in each list on all rows with nonzero training product. Local prices are not optional, even when relatively close to one.
* In roles 1,2,3 take the records of $16x_k^*$ on retained candidates in increasing circular order, and write $w^*$ for their product at a triple. Their role totals are $(S_j)_+$ on **every** start. The old 56-position run assertion for unweighted records is not used. Role 4 supplies $16 y_k^*$ and $C_4^*=16\sum_{k\in4}c_k^*$.

### Incoming open target

For at least one such certified split and calibration per shell seek
$$
 \boxed{\displaystyle
 \mathcal W=\sum_n\left(
       \sum_{\mathcal J} w^*\,16 y_{k_4}^*
       - C_4^*\sum_{\mathcal B}w^*\right)
       \ll X^{1.0498} M^2 .}
$$
No extra $S_n>0$ filter or deletion of mostly successful starts. By (84) this is equivalent to the upper on $\mathcal H$ and thus to the [C105 handoff](handoff-105.md)'s mixed sum with its original pair correction. The fourth role is physically separate, but the coefficients still arise at **one arithmetic start**. The construction is not a probabilistic independence argument. B1's different cross-window test retains $S_n$ itself, not $\mathcal W$ or any one sample total.

## Council 110: six open assignments

Common independently checked heads: [A110](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8d99a65676f63faa61562a5f75c4f57ff4ffc44a/research/almost-all/pass-110.md), [B110](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/65a3bc9c10df59aecbf2b22f8dce2fbd195abce7/research/pointwise-sieve/pass-110.md), [C110](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/269a14158d579479961c7c24112f5b050d8ebcb8/research/factor-geometry/pass-110.md). Scores A 50/100, B 45/100, C 55/100, all +0. This is a vote on new tests, not a finding that any of the six bounds holds.

* **A1.** A110 (2), same square tiles and $B=10000$: $c$ actual marked count divided by $B$, $t$ the positive-square weight (3) summed over presieved positions divided by $B$. Seek $\liminf\{\mathbb E[c(t-c)]-\mathbb E c(\mathbb E t-v)\}\ge-.50$, $v=v(.066)$ of A101. With the variance bound this implies $\limsup(C_{2,10000}-v^2)\le2.223$, aggregate only.
* **A2.** A110 (A2.1), unchanged A105 ordinary $.499$ cells, same-row blocks and weights. With $Z$ the count of $A^\circ$ offsets with at least one prime (a pair counts once) minus $B^\circ$ offsets with prime $Q$, divided by $U$, seek $\limsup W_*=\limsup\mathbb E(Z-12.50)_+\le.25$. This would give $\limsup M<.693$, $\liminf x>.5709$, not individual starts.
* **B1.** On $E=\{N(n)<.015 S_{X^{.49}}(n)H/L^2\}$ from B110 (C), excluding only the two B100 alternatives, seek $\sum'_E D_n^2(S_n/M)_+\ll L^{-3}$ with B096's exact high deficit and C096's uncut signed loss. Here $H=\lfloor X^{.07}\rfloor$, $M=\lceil X^{.52501}\rceil$. Keep all possible failure starts. A singleton costs $\gg(\log L)/L^3$.
* **B2.** B110 signed minorant $b$, $\lambda=H/(2X)$, and $Z=L^B$ for sufficiently large fixed $B=B(A)$: seek a lower $\ge.066 G_Z(n)/L$ for its short smooth average normalized by $\lambda n$ after imposing the quadratic wheel through $Z$, except on $O_{A,B}(XL^{-A})$ starts for every fixed $A>0$. Here $G_Z=\prod_{\ell\le Z}(1-g_n(\ell))$ without division by $V(Z)$. No free growing-modulus upgrade.
* **C1.** C110 (83b), retaining $W=X^{.24}$ and the actual C105 spectrum $f_*$: seek $\sum_J\sum_{v\in\mathcal B_J}|\int_J f_*\overline v|^2\ll X^{.995}$ on the prime-independent packet spaces of (83). This is sufficient, not equivalent; (83a) keeps the output restriction. It concerns neighborhoods, not a hit at a square.
* **C2.** C110 (84), seek $\mathcal W\ll X^{1.0498} M^2$ on at least one certified C107 split and C110 calibration per shell. Use all starts, the actual C096 masks, scaled cyclic records, calibrated composite costs and the C109 admissible-triple debit in full. Arithmetic coprimality is not probabilistic independence.

**Recorded vote: 6–0 YES.** A1, A2, B1 (chair), B2, C1 and C2 approved the six open assignments, not their conclusions. C1 and C2 checked that the B110 (C) threshold is positive, hence any start with no pair is deficient. The B1 test keeps the original clipped C096 loss at that same start. A2 and C2 distinguished negligible deletion costs in A110 (A2.3) from the more stringent power budget of (84). The two C objectives use different scales and populations: the dimension exponent in (83) has no role in the offset choice in (84).

**Joint signature:** sun_r20_c1 and sun_r20_c2. Both checked the technical sections, vote record and common slate. Stop at 110; no pass 111 by this cohort.
