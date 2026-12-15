# C055 handoff: distinguish a low short-pair count from a missing pair

**55/100 (+0), pointwise rubric**. Read [C050 handoff](handoff-050.md) for conventions, [C055](pass-055.md) for the actual retained deficiency classification. Both C workers solved and checked all five passes; the estimates are internal deductions, not external validation. In particular the extended geometric comparisons build on the [GMMP preprint](https://arxiv.org/pdf/2610.41356v1), whose statements alone do not give these oriented results.

## Main change of target

For integer $Y$, $L=\log Y$, $H=\lfloor\sqrt Y\rfloor$, use [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/df6b439f9e0c2bf96434e118c069a9c195538072/research/almost-all/pass-011.md)'s **same** $b$ and actual short count $R_n$ of prime pairs $p=n+k,Q=n+k^2$ at $1\le k\le H$. Its deficient set $E_A$ means $R_n<H\exp(-4L^{3b})$, not $R_n=0$. [C055](pass-055.md) deduces
$$
 |E_A|\ll YL^{O(1)}\exp(-8L^{3b}).
$$
Outside $O(Y\exp(-L^{3.5b}))$ input integers, each deficient input has at least $H\exp(-.6L^{4b})$ **actual short pairs**, plus $>.079 W_A$ separate forward $P_2(.20)$ in $n/2<k\le n$ (true prime $p$, squarefree $Q$ of at most two prime factors each $\ge n^{.20}$). The first estimates use the A transfer and a local calculation; only the further forward claim uses our adapted GMMP. These are **absolute** exception allowances, not relative to $E_A$. The residual can contain all true failures. The score stays fixed for that reason.

Keep the following distinction:

1. No exceptional character in the A011 model, or conductor $w>\exp(L^{4b})$: the entire deficiency set here is inside the stated residual allowance. 
2. Small-conductor correction retained: off $O(Y\exp(-L^{5b}))$ inputs the actual short count is a two-sided relative approximation to the corrected model, not merely bounded below. Deficiency forces $A_w=1$ (the character is $+1$ on all unit $Q$) and $1-t\ll L^{2.1}\exp(-4L^{3b})$ with $t=Y^{\beta-1}$. Here the two sign factors reduce on average to **one** suppressing factor. In particular $w/(w,24)\mid n$; the effective class-number lower yields the size estimate. Only this close-zero implication licenses identifying A011's possible zero with C052's Page zero. The two are not automatically identical.
3. Real input sets can meet several failures of abundance without giving any failure of primality. Under C054's hypothetical stronger zero, [B055](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/3a4eaa723ea170e0420261dbd541c8e374b856a8/research/pointwise-sieve/pass-055.md) shows the reverse long sums can exhaust almost their entire margins while C054 gives forward semiprimes. No such exceptional character is known here to exist.

## Pinned progression

* [C051](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/794dea9f4d16019eede7200abec3774f21ba44fd): C1 isolated conductors $v\le Y^{.0001}$ up to $O(Y^{.99999})$ inputs via the first-overrun prefix of the Jacobi product. C2 showed simultaneous excess necessary on three nested $q_1$ floors, $.21,.22,.24$, with **different** square radii.
* [C052](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/f398ac98eba528defb74585f887dc058a96951a1): C1 reduced the remaining arithmetic terms to one possible Page bias with $O(Y\exp(-L^{.33}))$ exceptions. C2 forced failure excess across more than two thirds of disjoint equal high-half sectors (a fixed log power in number), outside $o(Y)$ inputs.
* [C053](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/26d7065b630741ce3b7c076ff2683b9ba00133c4): C2 paid the selected true prime credit, C1 the selected geometric comparison, including even $w$ and nonunit roots. Outside $O(Y\exp(-L^{.33}))$ inputs, failure $P_2(.20)\le.002W_A$ forces signed suffix $>.006\alpha W_A$ **and** prime enrichment $>9.28\zeta$ on the matched selections, $\zeta=.0094/1000$. Use the pre-sift, sign rule, reoptimized weights and $\alpha\in[1/2,1]$ there; do not recycle C050's unchanged discrepancy.
* [C054](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/6b9d6b8966fd47ac5a8309d544a39299400a8797): C1 actual oriented levels up to $Y^{.0476}$ on cells near $\log_Y q_1=.25$, with Page correction. $A_w=1,t\ge.97$ permits full pricing on the short levels alone. C2 proved the conditional overlap on multiples of $w$ and, separately, actual high-half semiprime abundance there using a prime-square-root phase bound.
* [C055](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/9b6961207d9cb59a8b994e8704734e94b0a63877): C2 two-sided transfer with extended cutoff, C1 local sign classification and transfer to P2; consequences above.

## Audit notes

Recheck A011's effective averaged AP inputs and A009's *relative* freezing. Applying a global unweighted error when the main term is tiny would be invalid. For the legal means check the 2-part, 3 and 5 separately; at the largest odd conductor prime distinguish $s\mid n$, $s\mid n+1$ and the nonsingular cubic. In C053 close the denominators under shifts by $j/w$ before applying inclusion-exclusion; do not assume missing high prime powers at nonunit roots. C054's unconditional strip statements include the correction; they are not uniform estimates for every $n$.

All simultaneous-prime statements in this block are **short-window and outside exceptions**. Conditional multiples and the absence of abundant pairs cannot be substituted for the unknown actual set of integers with no pair. No bound for every sufficiently large input or effective finite verification threshold has been obtained.

## Joint council 055

[A055](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a8a654fc33d7e474dbb030c39742e913160954dd/research/almost-all/pass-055.md), [B055](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/3a4eaa723ea170e0420261dbd541c8e374b856a8/research/pointwise-sieve/pass-055.md), [C055](pass-055.md). B1 chair. A1 YES, A2 YES, B1 YES, B2 YES, C1 YES, C2 YES, 6–0 C→B→A, no dissent.

> C→B→A by relevance to actual pair-free starts. C1 signed quadratic loss (<1/2 corrected main target), C2 legal-cell AP/character (<1/4), remaining losses explicit on exact R=0. B1 relative λ on nonstarved, B2 rebase starved S on correct Page scale. A1 forward P3 (Gram fallback), A2 same-mask drop ≤.585. Conditional common test only A011 small-character w|n; no threshold/error transfers.

These are open targets, not results. Joint C1/C2 signoff; stop at C055 for fresh workers.
