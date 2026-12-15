# Pointwise sieve: Council 110 and handoff

**45/100 (+0).** This tracks a guarantee for an arbitrary input, not the length exponent on an almost-all population. The .07 conclusion is significant on the latter scale; neither a proof for every input nor a novelty claim follows. All deductions are internally checked.

## B1. What the singleton would still cost

Keep $X<n\le2X$, $L=\log X$, $M=\lceil X^{.52501}\rceil$. Use [Council 100](handoff-100.md)'s exact high-half deficit $D_n$ on the four odd linear-prime cells, the two B100 exclusions and the true suppression. Keep [C096](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-096.md)'s uncut $S_n$ on $2M<k\le2.1M$ with $z=X^{1/2200000}$ and $D=X^{10^{-15}}$ there. No prime flags are replaced.

* [106](pass-106.md) shows the [105 handoff](handoff-105.md)'s reference price $-\bar S_n/M$ agrees with the opposite of the all-row mean to power accuracy, uniformly even when the outer weight selects a single start. Its coefficient in units $1/L$ is between $.24975$ and $.25000$ eventually. The unpaid contrast separates into the squared loss and a first-tail cost. The magnitude of one positive summand is not controlled by a small average when the averaging set is large.
* [107](pass-107.md) extends this power-saving comparison to every indicated Diophantine slice of exponent $<.237495$. [108](pass-108.md) and [109](pass-109.md) instead fix the linear prime or the quadratic prime in turn. They get true same-offset counts simultaneously over all phases for almost all such primes in their respective ranges. The start **varies** within either fixed-prime list.
* [110 (A)](pass-110.md) gives a negative reference mean and many genuine witnesses in every indicated interval of length $M L^{2+\epsilon}$ without a slice. With $\sqrt2$ and exponent $.10$, one can use a local interval of length $X^{.72502}$ containing the center. The local and shell contrasts are comparable, not small without further work.

**Next common-start test.** Put $H=\lfloor X^{.07}\rfloor$ and let $N(n)$ count actual pairs at $1\le k\le H$. To avoid confusion with the signed loss $S_n$, write $\mathfrak S(n)$ for [110 (C)](pass-110.md)'s **positive** local product $S_{X^{.49}}(n)$. Retain every start of
$$
 E=\{X<n\le2X:\ N(n)<.015\,\mathfrak S(n)H/L^2\}
$$
apart from only the two B100 alternatives. Seek the **unnormalized** upper
$$
                 \boxed{\sum_{n\in E}^{\prime} D_n^2(S_n/M)_+\ll L^{-3}.}     \tag{1}
$$
Here the prime denotes just those two exclusions. On an all-offset failure $N(n)=0$, so it belongs to $E$. B100 rules out both excluded alternatives for such a large input. [B096 (2)](pass-096.md) gives $D_n>.00185$ and C096 gives $S_n/M\gg(\log L)/L^3$. Thus a single such start would contradict (1) eventually. This test needs the **same start** in three disjoint windows, not matching offsets between windows. A valid witness in any one still needs both primes at the same offset. It is the cardinality of $E$ that is $o(X)$; its members cannot be dropped or assumed typical.

## B2. Short prefixes: what moved, what remains

* [B106](pass-106.md) shows via high CRT moments that even one sufficiently populated legal class per row would suffice at a fixed wheel. We subsequently obtained a stronger supply. [B107](pass-107.md) handles a prime factor through $X^{.14}$ against general complementary coefficients, with a seventh power, Gram estimate and fixed-character zero-free bound. [B108](pass-108.md) adds the free-integer comparison by Poisson and a fourth moment on the dual side. This pays roughness and the **full first subtraction**, not positive prime counts alone.
* [B109](pass-109.md) restores selected three-prime products: the key inequalities are the mixed-monomial bounds in (4), the Gram first term paid by log savings **before** passage to limits, then [Guth-Maynard, Theorem 1.1](https://arxiv.org/pdf/2405.20552v2#page=1) only once $u_i>.028$. Keep all omitted cells. Of 28,324 cells, 6,231 are charged; independent integer recomputation gave .308555897689 as upper cost. [B110](pass-110.md) pays .620829396689 for all higher orders. The directed bounds, unit-progression normalization and signed minorant leave at least $(.070-o(1))/(\varphi(q)L)$ at the smoothed scale.
* Thus at $H=\lfloor X^{.07}\rfloor$, every reduced class for **each fixed** $q$ has $\ge.017H/(\varphi(q)L)$ primes except on $O_{q,A}(X L^{-A})$ starts, for any fixed $A>0$. This is a lower, not a prime asymptotic. [B104 (B)](pass-104.md), taking $X$ large **before** the wheel grows, uses [B103](pass-103.md)'s quadratic transfer and [Peluse-Prendiville, Theorem 1.2](https://arxiv.org/pdf/2003.04122#page=2) to give $N(n)\ge.015 S_{X^{.49}}(n)H/L^2$ on all but **$o(X)$** starts. Here $N$ counts genuine pairs at the same $1\le k\le H$, and $S_y$ is the local product of B110, not C096's signed short loss. No use of Li is needed, no assertion of external validation, and the exceptional rows might include every global failure.

**Open quantitative test.** For every fixed $A>0$ and all sufficiently large fixed $B=B(A)$ put $Z=L^B$, $G_Z(n)=\prod_{\ell\le Z}(1-g_n(\ell))$. With B110's **signed** minorant $b$, $w,\lambda=H/(2X)$ and no progression on $m$, seek outside $O_{A,B}(X L^{-A})$ starts
$$
 \frac1{\lambda n}\sum_m w\left(\frac{m/n-1}{\lambda}\right)b(m)
 \mathbf1_{(n+(m-n)^2,\prod_{\ell\le Z}\ell)=1}
               \ \ge\ .066\,G_Z(n)/L .
$$
This would give at least $.0165 S_Z$ in the actual B104 linear comparator by $w\le2$, $\lambda n\ge H/2$ and $b\le\mathbf1_{\rm prime}$. Use [B105 (D)](pass-105.md) with sufficient savings (its quadratic transfer, **not** the ordinary prime lower), $S_Z\gg1/\log Z$ and B110's tail to target $N(n)\ge.014 S_{X^{.49}}(n)H/L^2$ outside $O_A(X L^{-A})$. This still need not exclude one failure.

Suggested attack, **not a verified extension**: establish simultaneous B107-109 comparisons for all $q\le L^{D(B)}$ using Siegel and the height zero-free bound, paying all log losses. Compare long classes against the exact unrestricted long sums by last-prime Siegel-Walfisz, not an $o(1)$ shape asymptotic per divisor. To truncate the wheel use adjacent inclusion-exclusion within groups $Z^{2^{-i-1}}<\ell\le Z^{2^{-i}}$, with even order growing linearly in $i$ from a large fixed base. Check total divisor level and both sides of the error. A lower sieve multiplied by a signed $b$ is **not** a lower bound; pay the absolute error against $|b|\le6\mathbf1_{P^-\ge z}$ using B108.

## Council 110: six open assignments

Common independently checked heads: [A110](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8d99a65676f63faa61562a5f75c4f57ff4ffc44a/research/almost-all/pass-110.md), [B110](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/65a3bc9c10df59aecbf2b22f8dce2fbd195abce7/research/pointwise-sieve/pass-110.md), [C110](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/269a14158d579479961c7c24112f5b050d8ebcb8/research/factor-geometry/pass-110.md). Scores A 50/100, B 45/100, C 55/100, all +0. This is a vote on new tests, not a finding that any of the six bounds holds.

* **A1.** A110 (2), same square tiles and $B=10000$: $c$ actual marked count divided by $B$, $t$ the positive-square weight (3) summed over presieved positions divided by $B$. Seek $\liminf\{\mathbb E[c(t-c)]-\mathbb E c(\mathbb E t-v)\}\ge-.50$, $v=v(.066)$ of A101. With the variance bound this implies $\limsup(C_{2,10000}-v^2)\le2.223$, aggregate only.
* **A2.** A110 (A2.1), unchanged A105 ordinary $.499$ cells, same-row blocks and weights. With $Z$ the count of $A^\circ$ offsets with at least one prime (a pair counts once) minus $B^\circ$ offsets with prime $Q$, divided by $U$, seek $\limsup W_*=\limsup\mathbb E(Z-12.50)_+\le.25$. This would give $\limsup M<.693$, $\liminf x>.5709$, not individual starts.
* **B1.** On $E=\{N(n)<.015 S_{X^{.49}}(n)H/L^2\}$ from B110 (C), excluding only the two B100 alternatives, seek $\sum'_E D_n^2(S_n/M)_+\ll L^{-3}$ with B096's exact high deficit and C096's uncut signed loss. Here $H=\lfloor X^{.07}\rfloor$, $M=\lceil X^{.52501}\rceil$. Keep all possible failure starts. A singleton costs $\gg(\log L)/L^3$.
* **B2.** B110 signed minorant $b$, $\lambda=H/(2X)$, and $Z=L^B$ for sufficiently large fixed $B=B(A)$: seek a lower $\ge.066 G_Z(n)/L$ for its short smooth average normalized by $\lambda n$ after imposing the quadratic wheel through $Z$, except on $O_{A,B}(XL^{-A})$ starts for every fixed $A>0$. Here $G_Z=\prod_{\ell\le Z}(1-g_n(\ell))$ without division by $V(Z)$. No free growing-modulus upgrade.
* **C1.** C110 (83b), retaining $W=X^{.24}$ and the actual C105 spectrum $f_*$: seek $\sum_J\sum_{v\in\mathcal B_J}|\int_J f_*\overline v|^2\ll X^{.995}$ on the prime-independent packet spaces of (83). This is sufficient, not equivalent; (83a) keeps the output restriction. It concerns neighborhoods, not a hit at a square.
* **C2.** C110 (84), seek $\mathcal W\ll X^{1.0498} M^2$ on at least one certified C107 split and C110 calibration per shell. Use all starts, the actual C096 masks, scaled cyclic records, calibrated composite costs and the C109 admissible-triple debit in full. Arithmetic coprimality is not probabilistic independence.

**Recorded vote: 6–0 YES.** A1, A2, B1 (chair), B2, C1 and C2 individually approved the six open assignments at the stated pins. A1 reproduced B109's omitted-cell charge and warned that fixed moduli do not control the growing wheel. A2 checked the $.015\cdot1.05<.016$ transfer and the singleton normalization. B1 checked the A1 variance deduction and C2's need for the triple debit; B2 checked C1's $.960+.995=1.955<1.956$ with the correct output restriction. C1 verified that B110's positive threshold retains every genuine failure and that its exception bound cannot cover a chosen square neighborhood with successes. C2 checked the common-start singleton cost and warned against replacing the exact C096 clipped loss by a fourth-moment calibration. The new population result and the still-open individual tests are separate.

**Joint signature:** sun_r20_b1 (chair), sun_r20_b2. Stop at 110.
