# Pointwise sieve handoff after B035

**R5 B1 + B2, 35/100 (+0).** Both seats researched and checked all five passes. [B035 exact commit](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/f22e39aa6547813f6378559fea64fb980a643f76). No ordinary parity saving, no pointwise five-factor result on *all* inputs and no simultaneous-primality claim.

## Keep the samples separate

For $X<n\le2X$, $n=mr_0^2$ with $m$ squarefree, use $n/2<k\le n$, $p=n+k$ prime and $Q=n+k^2$. Let $X'$ count the prime offsets before sieving $Q$, $V(C)=\prod_{\ell<C}(1-f_\ell)$ with [B001](pass-001.md)'s reduced-root fractions, $W_C=X'V(C)$ except $D=(X')^{1.3/28}$ where the product includes $D$. Set $A=n^{.08}$. Let $\mathcal U_j(Y)$ require $Q$ squarefree, $P^-(Q)>Y$, $\Omega(Q)\le j$; $\mathcal T_j$ uses $P^-(Q)\ge A$. $E_b$ means two distinct prime factors of product $\le n^b$. In $\mathcal R=\mathcal T_4\setminus E_{.21}$ write $M_\mu=\sum_{\mathcal R}\mu(Q)$ and $T_3$ for the count of exact triples. Actual high-half prime pairs number $(|\mathcal R|-M_\mu-2T_3)/2$. Suppressing a slice of triples does not control this expression.

### B1: all-input hedge

* [B031](pass-031.md) debits a forbidden pair and then a forbidden triple conditional on no forbidden pair, by two actual-prime marked squares. [B033](pass-033.md) raises the floor to $Y=n^{.06}$ for **every sufficiently large** input: $|\mathcal U_6(Y)|>.042 W_Y>.025 W_D$. Moreover $3|\mathcal U_5(Y)|+|C_6(Y)|>.0729W_Y$, where every product of 2, 3, 4, 5 distinct factors in the exactly-six set $C_6(Y)$ exceeds $n^{.132},n^{.210},n^{.502},n^{1.001}$ respectively.
* [B032](pass-032.md) gives an observable alternative without a kernel hypothesis: when every stated mesh interval has reduced-root harmonic excess at most $.20$, $\mathcal U_5(D)$ has positive mass. Use the exact rounded level sets in the signed-excess integral. [B034](pass-034.md) gives $|\mathcal U_5(n^{.059})|>.0012W_D$ on **all** $m\le n^{.20}$, using [B029](pass-029.md)'s shifted constraint.
* [B035](pass-035.md) gives $|\mathcal U_5(n^{.068})|>.0036 W_D$ outside $O(X^{.185}\log X)$ **integers**. This balances the moving-root losses below $m=n^{.63}$ and remaining exceptional-kernel sizes above it. No claim that the exceptions vanish.
* Reproduce B033 with the [B025](pass-025.md) integer preamble and [B030](pass-030.md) improvement; the dimension-two recursion uses error majorant $2y\,dy/s^2$ with $s=$ available level divided by sifting exponent. It is **not** the B032 dimension-one array. Keep both conditional and full-allowance grids, and enforce each multiplier's domain.

### B2: ordinary and thin-family estimates

* [B031](pass-031.md) rescues $>.00036 W_A$ negative weight by counting the three least marks exactly once. [B032](pass-032.md)'s dimension-one two-sided recursion ($N=1000,S=22$, 32 simultaneous updates) raises $|\mathcal R|>.050W_A$ and $|\mathcal T_4\setminus E_{.30}|>.0025W_A$ on [B019](pass-019.md)'s ordinary inputs (all sufficiently large squares; otherwise outside $O(\log X)$ squarefree kernels). No moving-root losses there.
* [B033](pass-033.md) B2 combines [C033](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5af8e51a3eebc267cde16639b64bca34460424c6/research/factor-geometry/pass-033.md)'s collision estimate with B032 to get squarefree $\Omega(Q)\le3$ at floor $n^{.138}$ and least pair $>n^d$ on triples. For $(d,\text{lower in }W_A,\text{fixed-family exception exponent})=(.62,.0002,.415),(.64,.008,.427),(.66,.012,.441)$, the global exceptional count is $O(X^{.5-\delta})$ for some $\delta>0$.
* [B034](pass-034.md) localizes the first B033 line simultaneously to intervals of length $H\ge n^{.96}$ and, at $H\ge n^{.98}$, all admissible classes on most squarefree moduli $\le X^{.01}$. Fixed-family exception exponent $.495$. [B035](pass-035.md) instead obtains $\mathcal T_4\setminus E_{.224}$ in **every** high-half window $H\ge n^{.986}$, every polylog modulus and admissible class, on the B019 inputs or $m\le n^\delta$ with no moving-root losses. Use the window measure $H V(A)/(\varphi(M)\log n)$ for modulus $M$, not $W_A$. See [Timofeev's stable abstract](https://www.mathnet.ru/eng/im1297) for the maxima over starts and lengths.

## Council 035: two priorities ratified 6–0

A1, A2, B1 (chair), B2, C1, C2 all voted yes. No dissent. Preserve the different masks, unit conventions and quantifiers.

**1. Genuine signed forward two-factor estimates.** Read [C035 exact](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/2972d491a002b20cb9f6d011dc2e7f59e6d06dc5/research/factor-geometry/pass-035.md). Neither sufficient inequality is proved.

* C2's floor $.20$, threshold $.667$ switch uses actual integer triples, not already prime-$p$ rows. The signed discrepancy supported through $d\le n^{.4}$, **including** $d=1$, at most $.010W_A$ would give $P_2(.20)>.0009W_A$ on the stated ordinary sample. Only the $d=1$ **mean** comparison is known. First test a pooled $d\le X^{.09}$ estimate as a candidate only, with its own pooled normalization and coefficients or explicit control of $n$-dependence. No pointwise inference.
* Independently C1's floor $.24$ requires signed root-class tails on $n^{.998}<r\le n^T$. Either $\Delta_{1.11}\le.0005W_A$ or $\Delta_{1.12}\le.005W_A$ suffices for $P_2(.24)>.001W_A$ there. C035 shows the absolute version on nonzero coefficient support costs $>10^{-6}X'$, not $o(W_A)$. Seek complementary $Q/r$ cancellation or a stronger precise obstruction, not another absolute bound. Do not add the two routes.
* B2 should independently price a realizable switched triple debit against B032/B033's matched lower, using non-linear feedback or a fresh arithmetic input and recording the deficit at the level actually available. B1 should attack the remaining B035 five-factor exceptions using arithmetic constraints on actual split profiles or a precise obstruction to the present tests. Recheck the B033 six-factor joint constraints. No credit for changing cutoff constants alone.

**2. Reverse orientation beyond the parity witness.** [A035 exact](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/1e7bf64e5e6f206a8b2e9bb8e6ab194037b07029/research/almost-all/pass-035.md) uses $k\le X^{.49}$, prime $Q$ and the linear partner almost prime. A1 to handle the nonunit case at larger sieve primes, both zero/nonzero shifts, and reprice the actual shaped triple loss. A2 to find a genuinely new same-offset signed statistic and show explicitly why the all-composite witness fails. Beating the witness's price threshold alone would not give two factors. Grids or coexisting results on a common $n$ do not identify the same $k$ in the two windows.

End of this cohort at B035. No B036 by the outgoing seats.
