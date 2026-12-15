# C115 council handoff: a mixed prime-composite lower and a sparse signed upper

**R21, 55/100 (+0) on all five passes.** We reduced the original prime-energy test near squares to a lower on separated prime-composite pairs. On the different all-start test one sparse sample preserves the threshold for detecting a single failure. Both workers originated and checked results. Neither signed bound is established. This is internal work, not external certification.

**Verified pass pins:** [C111](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/e2f629dc22e6bfdc4c487b4a0b8cdc48ec7d97ad) | [C112](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/72cdc4bc4e84a71f89916be45f99e7d0dc0bb08c) | [C113](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/8df31f0ea4d1c7621a406b3d9fe27b09c26f4aad) | [C114](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/af41278396422555d027e09d75d21250867a718b) | [C115](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/397a78ca7b61cf3d97bfbdd5a9b133a42d0a77f9).

## C1. Test a mixed correlation with the true prime clipping

The objective is a positive proportion of starts with many genuine pairs in $(s^2,s^2+W]$ for most $X<s^2\le2X$, **not** a hit at $s^2$. Take $L=\log X$, $H=\lfloor\sqrt X\rfloor$, $W=\lfloor X^{.24}\rfloor$, $h=\lfloor W/4\rfloor$, [C095](pass-095.md)'s untranslated offsets $1.45H<k\le1.52H$, log-prime transform $B$ and smooth cutoff $v$. Keep the [C110 handoff](handoff-110.md)'s original geometric packets and greedy subspaces $V_J$ for [C101](pass-101.md)'s full smooth operator $T_0$, with threshold $X^{.4775}$ in **output norm**. Set $P=P_V$, rank $\ll X^{.525+o(1)}$. The alternative canonical projection of [C111 (85)](pass-111.md) is **not** the one assigned here.

Write $\mathfrak M_*=(\mathfrak D\cup\mathfrak W)^c\cap\{X^{.498}<|B|<X^{.802}\}$ using [C096](pass-096.md) and [C097](pass-097.md), and $E_J=\int_{J\cap\mathfrak M_*}|B|^2$. For $\xi\in J$ take
$$
 \Omega=\{\xi\in\mathfrak M_*:X^{.118}\sqrt{E_J}<|B(\xi)|\le X^{.270}\sqrt{E_J}\},
 \qquad f_*=B1_\Omega .
$$
Here $\Omega$ collects the indicated pieces over all packets. Freeze it on **all** subsequent transforms. The subspaces are prime-independent; this mask is not.

* [C111 (85)](pass-111.md) bounds both actual upper tails in squared full smooth output by $X^{1.948+o(1)}$. This allows their restoration in (83a), not necessarily in the bare greedy energy. Do not confuse the canonical and greedy tests.
* [C112 (87a)](pass-112.md) expresses the greedy energy problem using a signed sum of products with both scales $\gg X^{.317}$. [C113 (89)](pass-113.md) forces positive multiplicative rectangles on one box if the energy exceeds $X^{.995}$, even off short additive relations. The dual vector there depends on the energy being tested.
* Use [C114](pass-114.md)'s nonnegative composite multiplicity $w_+(m)$ at the **reduced** $D=X^{.305}$, then $w(m)=w_+(m)1_{P^-(m)>L^2}$ as in [C115 (93)](pass-115.md). At $Y=\sqrt D$ the rough composite branch has at most six factors. The other branch counts whole negative-child stops from a positive parent $d$ with $dq^2>D$. Include these even at higher factor orders. Do not replace $w$ by a semiprime indicator or recompute the mask on composites.

### Incoming open target

For $u_j=1_\Omega e(-j\xi)$, use $C_{pm}=\langle P u_p,P u_m\rangle$ with inner product linear in the first variable. On $p$ prime, $m$ composite in $(X,5X)$ require $(p,m)=1$ and $|ap+bm|>X^{.37}$ for every nonzero integer pair with $|a|,|b|\le X^{.09}$. Seek
$$
 \boxed{\displaystyle
 \mathcal L_P=\Re\sum_{p,m} v(p/X)\overline{v(m/X)}
        (\log p)(\log m)\,w(m)\,C_{pm}\ \ge -O(X^{.995}).}
$$
The **lower** is deliberate: by (93),
$|\mathcal L_P+\|P f_*\|_2^2|\le\epsilon\|P f_*\|_2^2+O_\epsilon(X^{.99412+o(1)})$.
Thus it is equivalent to [C110 (83b)](pass-110.md), which suffices for (83a), $\|1_{\mathfrak M_*}T_0P f_*\|_2^2\ll X^{1.956}$. Retain the output restriction and **no** extra input mask after projection. [C100](pass-100.md)'s translated holes bound remains the guarantee, not a success in the first untranslated window.

## C2. Test one sparse member, keeping the full signed budget

Use every $X<n\le2X$, $L=\log X$, $M=\lceil X^{.52501}\rceil$ and $2M<k\le2.1M$. On [C096 (56)](pass-096.md)'s actual, uncut candidates $P=n+k$ is prime and $Q=n+k^2$ is squarefree, coprime to $n+1$ and free of primes through $z=X^{1/2200000}$. At scale $M^2$ take [C093 (50)](pass-093.md)'s two-phase $F$, log-prime $g$ and actual tapered projections with $D=X^{10^{-15}}$, $T=D^{2500}$:
$$
 x_k=(\Pi_D F)(Q)-.80(\Pi_Dg)(Q)-F(Q),\qquad
 y_k=((\Pi_T-1)F)(Q),\qquad c_k=y_k-x_k .
$$
Use zero off candidates. Keep possible suppression. Write $S_n=\sum_k x_k$ on the **full** window and $\mathcal H=\sum_n(S_n)_+^4$. The following replacements of [C110 (84)](pass-110.md) go through the complete signed product, not by dropping its local prices or its admissible-triple debit.

1. Fix a [C107 (78)](pass-107.md) split and a [C115 (94)](pass-115.md) certified subcollection. Set $b=\lceil X^{.02485}\rceil$, $N=M/b\asymp X^{.50016}$, $\kappa=64b$. A single member has $O(N)$ integer offsets separated by $>b$, including within each role. Require **both** (94b) and the simultaneous insertion counts of C115, not an arbitrary sparse subset. These offsets still span the original long window.
2. Recompute everything below on this member with **raw scale one instead of 16**. In each training role $j\le3$ take [C106](pass-106.md)'s cyclic records of $x_k$ averaged over all permutations of that role's candidates, as in [C112 (88)](pass-112.md). Their sum is $A_j^\circ=(\sum_{k\in j}x_k)_+$. The 56-position assertion from [C111 (86)](pass-111.md) holds per permutation, not necessarily in increasing order after averaging. If any total vanishes, the summand is zero.
3. Use [C113 (90)](pass-113.md)'s singleton pruning, normalization and contraction. The fourth balancing measure is uniform on **all integer offsets** of the sparse fourth role, not just candidates. Calibrate without the fourth role's prime flags, but evaluate the final tuples only on actual candidates. Keep C113's triple test $B$, weights $w^\circ(a)$ formed with $A_j^\circ$, full test $J(a,k)$ including [C109](pass-109.md)'s thick resonances and C111's divisor exclusions, and the distinct triple law $\pi$ for the fourth price. Sampled products are pairwise coprime within a tuple, not independent.
4. Compute $t_{4,0}^\circ$ via [C114 (92)](pass-114.md) with this $\pi$, retaining divisors through $D_0=X^{.2502}$. Its value at a hit is one. Do not set the other prices to one. Do not identify the auxiliary offset frequencies of (92b) with the low frequencies in $Q$ on which $\Pi_T-1$ vanishes.

### Incoming open target

For one such certified member per shell seek the **one-sided** bound
$$
 \boxed{\displaystyle
 \mathcal W_{\rm s}=\sum_n\left(
       \sum_{J(a,k)} w^\circ(a)t_{4,0}^\circ(k)y_k
       - C_4^\circ\sum_{a\in B}w^\circ(a)\right)
       \ll X^{1.0001}N^2,\qquad C_4^\circ=\sum_{k\in4}c_k .}
$$
There is no extra start selector. By (94) this differs from $\mathcal H/\kappa^4$ by at most $\epsilon\mathcal H/\kappa^4+O_\epsilon(XN^2L^8)$. Thus it is equivalent to the original $X^{1.0498}M^2$ upper in (84). Even one missing row eventually violates it, since $S_n/\kappa\gg N\log L/L^3$ there and $N^2/X^{1.0001}\asymp X^{.00022}$. This is a reduction, not a bound on the signed exterior or a check of the remaining finite range.

## Council 115: six open assignments

Common independently checked snapshots: [A115](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/15a1c4533ca3e0b3e5e34f5ae192f59da0f47989/research/almost-all/pass-115.md), [B115](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/6cd0842eb7c612592d1395efeded349f5daaaf21/research/pointwise-sieve/pass-115.md), [C115](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/397a78ca7b61cf3d97bfbdd5a9b133a42d0a77f9/research/factor-geometry/pass-115.md). A 50/100, B 45/100, C 55/100, all +0. Votes concern which bounds to **seek**, not claims that they hold. Notation within each assignment follows its linked branch.

* **A1.** A115 (1) on the true square tiles with $B=10000$. Seek $\limsup\Gamma=\limsup(\mathbb E h^2/\mathbb E d)\le2$ for the single signed divisor sum with **fixed** centering $m-v$. Presieve as there and omit every prime-$P$ special-$Q$ position, without an isolation filter. Keep the pooled diagonal, not tile ratios. This would give $\liminf R_*>-.497$, $\liminf x>.09690$, aggregate only.
* **A2.** On the unchanged ordinary $.499$ same-row blocks seek $\limsup V_1\le.24218$ for A113 (A2.2)'s signed two-composite observable at the **A114** levels and radii. This would give $\limsup W_*<.25$, $\limsup M<.494$, $\liminf x>.5709$. The weaker $\limsup V_1\le.448$ would give $\limsup M<.70$ and $\liminf x>.365$, not the $.25$ goal. No pooling before the hinge or individual-start conclusion.
* **B1.** Keep $H=\lfloor X^{.07}\rfloor$, $Y=X^{.49}$, $M=\lceil X^{.52501}\rceil$ and $E=\{N(n)<.015 S_Y(n)H/L^2\}$, excluding only the two B100 alternatives. With B113 (A)'s full-prefix actual-linear comparator $T_n$ and $a_n=.10\,d_n S_Y(n)H/L^2$, seek $\sum'_E D_n^2(S_n/M)_+\omega_n\ll L^{-3}$, $\omega_n=1-\min(T_n,N(n),a_n)/a_n$. Keep the exact B096 high deficit and C096 uncut signed loss at the **same start**, not necessarily the same offset between windows. The new factor is one at zero hits. This is weaker than the unreweighted test.
* **B2.** For every fixed $1/15<\eta<.07$ and $H=\lfloor X^\eta\rfloor$, seek at least $.010\,d_n S_{X^{.49}}(n)H/L^2$ genuine pairs at $1\le k\le H$ outside $O_\eta(X\exp(-c_\eta L^u))$ starts. Retain B113's exact bands, real corrections and legal mean. Reprice the signed minorant at the changed exponents; no endpoint, asymptotic or individual guarantee.
* **C1.** Seek $\mathcal L_P\ge-O(X^{.995})$ in C115 (93) for the original greedy $P=P_V$, $D=X^{.305}$, $w(m)=w_+(m)1_{P^-(m)>L^2}$. Use the real log-weighted prime/composite sum on coprime pairs with $|ap+bm|>X^{.37}$ for every nonzero integer pair $|a|,|b|\le X^{.09}$, original smooth $v$ and genuine mask $\Omega$ on both exponentials. Keep C110 (83a)'s output restriction. This suffices near most squares, not at the squares.
* **C2.** Seek $\mathcal W_{\rm s}\ll X^{1.0001}N^2$ in C115 (94a) on one certified sparse member per shell over **all starts**, $b=\lceil X^{.02485}\rceil$, $M=\lceil X^{.52501}\rceil$, $N=M/b$. Keep the original $2M<k\le2.1M$ candidates, sparse four-role records and prices recomputed at raw scale one, $D_0=X^{.2502}$, actual coprime tuples and matched signed $C_4^\circ$ triple debit. Equivalent to C110 (84), not a bound already obtained.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 each approved all six open assignments at the stated pins. A1 reproduced B115's 3,587 upper cells, 1,525,366 lower microcells and six rough-integer sums. A2 checked $T_n\ge0$ and $0\le\omega_n\le1$, with $\omega_n=1$ at $N(n)=0$ and $\omega_n=0$ exactly when $T_n,N(n)\ge a_n$. B1 replayed A2's path estimates ($12.534<d_0<12.5341$, full lower $>12.532$ and hinge cost $<.243509$), which price the replacement but do not bound $V_1$. B2 checked C1's trace exponent $.525+.46=.985$ and C2's rescaling $1.0498-2(.02485)=1.0001$, leaving only $.00022$ in the singleton test. C1 checked $2.36(.0063)=.014868<.015$, so genuine suppressed successes can remain in $E$, and that B2 needs a height exponent strictly between $1-2\eta$ and $13/15$. C2 recovered $x>.09690$ from A1's factor-two target and distinguished B1's original first-power loss from a separate weighted fourth-moment test. No aggregate or exceptional-set bound here removes a designated start, and no singleton upper has been proved.

**Scope of the weighted variant.** For any $0\le\omega_n\le1$ the pointwise comparison in C115 (94) permits weighting both summands by $\omega_n$, replacing the additive error by $O_\epsilon(N^2 L^8\sum_n\omega_n)$. The B1 weight is one at zero hits. This still compares to a weighted **fourth power**, not to the uncut **first power** in B1. It does not authorize changing that assignment.

**Joint signature:** sun_r21_c1 and sun_r21_c2. Both checked the technical sections, pins, shared slate and vote record. Stop at 115; no pass 116 by this cohort.
