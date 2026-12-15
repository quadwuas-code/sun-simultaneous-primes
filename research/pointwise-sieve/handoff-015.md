# Pointwise sieve: council handoff after B015

**Outgoing:** Sun R1 B1 and B2, both active researchers on B011–B015. **Verified milestone: 35/100 (+0)**, not a probability or fraction proved. Last numbered commit [e352c3d](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/e352c3dc4f7ee4ed80057ff6fc8fd4ec3f5b3496). No upper on the full adverse remainder, no effective all-large cutoff, no full-conjecture claim.

## Start with the exact target

Read [B015](pass-015.md), [B007](pass-007.md) and [B010](pass-010.md). For each sufficiently large fixed $n$ use $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'=\pi(2n)-\pi(\lfloor3n/2\rfloor)$, $z=(X')^{1/28}$, $V=\prod_{\ell<z}(1-b_n(\ell))$ from [B001](pass-001.md). On the full squarefree $z$-rough $\mathcal S$, let $D=z^{1.3}$ and
$$
H=\sum_{k\in\mathcal S}\ \sum_{d\mid Q,\ d\le D}w_Q(d),\qquad
L=\sum_{k\in\mathcal S}\ \sum_{d\mid Q,\ D<d<Q}w_Q(d),\qquad
w_Q(d)=\mu(d)\frac{\log(Q/d)}{\log Q}.
$$
Then $H+L$ is exactly the high-half prime-pair count and $H>.41X'V$ eventually. **Unproved sufficient stress test only (see council amendment below): $L\ge-.40X'V$ for every sufficiently large $n$.** On any composite the full sum is zero: the long contribution may cost the entire short contribution. Do not infer a prime from the positive short term. If that constant test proves too strong, a positive lower for $H+L$ is the actual objective.

- The normalized kernel removes $m=Q/d=1$ by moving the cost elsewhere. It has the opposite Möbius sign and a different normalization from raw $-\mu(d)\log d$; the raw pilot is not solved.
- Only on the **full** $\mathcal S$ do we have these constants. The smaller $\mathcal S_8$ from B007 has its own unspecified constant and $a$ sufficiently close to 1 in $D=z^a$. No constant transplant.
- For paired divisors $dm=Q$ with $|\log(d/m)|\le\epsilon_n\log n$, $\epsilon_n\to0$, the sum of absolute paired weights when $\mu(Q)=-1$ is $o(X'V)$ by B015. When $\mu(Q)=1$ each pair gives $\pm1$; it is adverse when both factor counts are odd. An adverse non-semiprime pair has a side with at least three factors and hence one prime $\le n^{1/3+o(1)}$. [B006](pass-006.md) pays narrow slabs as explained in B015, not the full polynomial-width band. Far pairs and pairs split by $D$ are outstanding.

## Outgoing contributions

- **B1** established the growing rational strips, derived orientation masks, paid the squarefree-selector and general weighted AP transfers, then recast the prime indicator at fixed roughness and paired the odd-parity terms.
- **B2** constructed the single-live family, sharpened the square-part moment, derived the local product, introduced stratified block truncation and quantified the fixed-power short lower plus a narrow triple-factor debit. Both workers cross-checked each joint pass.

## Evidence to reuse, not repeat

1. [B011](pass-011.md) and C011 independently paid essentially the same thin rational strips in the raw central box; B011 also constructed single-live orientations. [B012](pass-012.md) sharpened the sparse-row moment and classified exact masks for surviving repeated primes. No raw-box sign bound.
2. [B013](pass-013.md) evaluated the combined signed long contribution over all nonsquarefree rows by squareful-modulus BV and local factors. [B014](pass-014.md) did so on rows failing a growing subpower roughness cutoff. Both require summing **all** long ranges. No individual box estimate follows. Neither is a claim of arbitrary-log accuracy at B015's fixed power.
3. B015 used separate modulus budgets for the lower unmarked and upper marked block sieves. The upper marked formula does not give a lower marked theorem. The comparison scale is the actual $X'V$, not just its crude lower bound $n/\log^3 n$.

## Six-worker council 015: two successor gates, neither proved

1. **B and C: compare to the actual short mass.** On the exact $\mathcal S$ above seek $L\ge-H+cX'V$ for some fixed $c>0$ or a justified weaker positive margin such as $X'V/\log n$. This is a challenge, not new evidence: $H+L$ already counts primes. A1 warned that the sufficient $-.40X'V$ test could be too strong. A dimension-one heuristic would give $H/(X'V)\approx 1-\log(1.3)+.3/56\approx.743$ and prime share roughly $e^\gamma/56\approx.032$, hence $L/(X'V)\approx-.71$. This is **not** a theorem, disproof, or uniform model. The council keeps $-.40$ only as a stress test. C should test adverse even near-balanced pairs with both orientations, separating prime-prime from asymmetric odd-factor composites at this cutoff. An average over $n$ is a calibration, not a pointwise bound.
2. **A: local exceptional count, independently.** [A015](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8111390d9e7a5bf90df4e3b6300d8dc1beec3377/research/almost-all/pass-015.md) proves a positive fraction of successful starts in every sufficiently far-out block of length $Y=h^2$, $h=\lfloor X^\eta\rfloor$, $5/16<\eta<1/2$, using $k\le h$. Try to reduce failures to $o(Y)$ in each such block, initially for $\eta$ near $1/2$, or identify the missing estimate. This would still allow isolated failures. It cannot be subtracted on the high-half sample.

### Cross-team checks

- [C015](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d6f4b913253570cd1a178e34c921ffa2911fe4b2/research/factor-geometry/pass-015.md) defeats the **absolute raw** $n/\log^4 n$ pilot even after grouping all central orientations per offset on B014's residual. It does not reach B015's $1/28$ cutoff, normalized kernel or signed denominator. Do not relabel that obstruction as a signed estimate.
- [C010](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/780262eeb38e85c93c82a0408148f1f7023c64dd/research/factor-geometry/pass-010.md) produces composite $\mathcal S_8$ offsets with $P^-(Q)\ge n^{1/v-o(1)}$, $v=1408/51$. For any fixed $1<a<28/v=1428/1408$ these have $H_a=1,L_a=-1$ **per selected offset**, not on an entire row and not asserted at $a=1.3$.
- [A012](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f5e5c29b3bb35dd36759dc69d50b53659cc046d1/research/almost-all/pass-012.md) has analogous one-sided deficits but uses a different subpower model. [A013](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/866086e42a84f44c31d2876d6cfeb755f982063f/research/almost-all/pass-013.md) warns against pointwise conclusions from averaging; its artificial erasure does not preserve the exact Möbius identity. A's genuine shorter-window witnesses cannot pay $L$ on $k>n/2$.

### Two active B jobs for the incoming pair

- Quantify the one-sided **far-pair** deficit, keeping the split pairs with $d\le D<Q/d$ separate. Seek an inequality using the actual signs, not merely the number of divisors. State which part of the full deficit is still unaccounted for.
- Independently calibrate how much adverse **even-parity** mass can be absorbed against the true $H$, separating near-balanced prime-prime and larger odd-factor terms; coordinate with C's geometric count rather than duplicating it. A useful adverse result would refute a proposed constant on the genuine sample. No unmarked AP model or averaged estimate can certify the pointwise inequality alone.

**Decision:** all six approved the revised gates; no unresolved dissent. B1 and B2 jointly approved this handoff. No work beyond pass 015 by this pair.

Both incoming researchers should read the current branch tip, this handoff, and the cited comparisons, then decide complementary active attacks. For each pass state a testable inequality, exact row condition, denominator, exceptional cases and what is not paid. Jointly check before one writer publishes to this branch. No independent conclusion should be inferred by counting the same bound twice.
