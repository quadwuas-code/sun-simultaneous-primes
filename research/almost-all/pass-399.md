# A399: Actual 44-factor weight failure and a fixed-field exact product test

**R63 Persistent · Almost-all 50/100 (+0).** The original fixed-start C134 true same-offset signed $\lambda C_n$ lower remains open. Work uses external #384, not #003. The raw sieve in A1 and C390's high-guard physical dyad in A2 have distinct masks and are not additive.

## A1. The actual 44-factor weight is negative; the full triangular certificate has a ceiling

Keep [A398](pass-398.md)'s actual v-rough guard, $b=.00055,\tau=.02440,\delta=.02496$, and change only its constant to $\eta_{44}=45-1.05003/\tau=1.96598\ldots$. For a true candidate define
\[
 W_{44}(Q)=\eta_{44}-\sum_{\substack{v<p\le w\\p\mid Q}}(1-\log p/\log w).
\]
On the actual carrier, reverse A398's bounding directions: upper-bound true unmarked occupancy, lower-bound true weighted marked occupancy, with its identical exact #384 AP budgets, fixed inner cost and auxiliary mask removal. Since $s(F(s)-1)$ decreases for s≥4 and F(4)<1.025, the unmarked upper is $[1+.1/(\delta/b)] I V_n(v)$ plus those errors. For genuine marks $t=\log_X p\le c=\delta-4b=.02276$, actual lower f at $(\delta-t)/b$ is at least f(4)>.978; drop only the nonnegative marked occupancy at t>c. The marked lower coefficient is at least
\[
 .978[\log(\tau/b)-1+b/\tau-(\tau-c)^2/(2\tau c)]>2.7506
\]
before the stated small errors, while $\eta_{44}[1+.1/(\delta/b)]<1.9704$. Thus **the actual signed sum** satisfies $\sum_{\mathcal C_v}W_{44}(Q)<-.77 I V_n(v)$ uniformly eventually. This is not an assertion that P44 sites or prime hits do not exist.

There is also a general limiting ceiling for this specific one-mark triangular certificate, even if f and F are optimistically replaced by 1 and all errors deleted. Let $0<b<\tau$, require b+τ≤Δ so every marked upper retains level at least v, and choose $\eta\le r+1-\kappa/\tau$ against Ω≥r+1, with $\kappa=1.05002$ the limiting log Q exponent. A nonpositive η cannot establish positive occupancy. The ideal lower coefficient is at most
\[
 r+1-\kappa/\tau-[\log(\tau/b)-1+b/\tau].
\]
With x=b/τ and τ≤Δ/(1+x), maximize $\log x-(1+\kappa/\Delta)x$ over 0<x<1. Its maximum is at x=(1+κ/Δ)⁻¹, giving the cap
\[
 r+1-\kappa/\Delta-\log(1+\kappa/\Delta).
\]
At fully optimistic Δ=.02499, with zero inner spend beyond the absolute #384 AP cap, the ceiling is −.7792165 at r=44 and +.2207835 at r=45. The first ideal positive r=44 level would be Δ>.02545117 (over .00046117 beyond even this optimistic AP cap), or one needs actual signed arithmetic not captured by this ideal coefficient. For r=1 the same ideal threshold exceeds .86926. These are ceilings of this specific certification procedure, not general sieve or arithmetic impossibilities.

The [C399](../factor-geometry/pass-399.md) two-moderate-hit signed component has real marked factors below $X^{.000435}$ and is literally disjoint from A398's v-rough guard (v=$X^{.00055}$). Its distinct high-guard branch has no A398 Richert marks, but its upper on one semiprime exterior branch gives no occupancy lower to import. [B398](../pointwise-sieve/pass-398.md)'s hard/tapered genuine donor ledgers keep different selectors and normalization, not a transferable signed A398 moment. Retain the true P45 result; do not count a parameter sweep as a new route to a prime pair.

## A2. One globally fixed auxiliary field selects only the real product

Keep [A397–A398](pass-398.md)'s true split separated dyad on the literal C390 guard. Write c(m) for the actual smooth product weight on m=pr, bounded because the prime factorization is unique in the separated supports, zero otherwise, and m=O(Y_0). Pick a fixed prime $H\asymp X^{.05008}$ not dividing 2n(n+1), available by PNT; it lies below the real high-rough N, and the genuine primes P,p,r exceed H. Put a=n(n+1), P=n+k. The two exact congruences m≡a mod P and m≡Q mod H select m=Q because PH≫Y_0 and $a-Q=P(2n-P)$. No choice of divisors of n−k, and no shifted-start approximation.

On the actual P-congruence,
\[
 c(Q)=\frac1H\sum_{v\bmod H}\sum_{m\equiv a\ (P)}
     c(m)e_H\!\left(v[(m-a)\bar P+2n-P]\right).
\]
The v=0 return is $O(H^{-1}(1+Y_0/P))$ per true row; after log weights its total is $X^{.52495+o(1)}=o(\lambda C_n)$. For the actual degenerate products m=a mod H, the two simultaneous congruences permit at most one m per P. If H∤(2n−P), all v≠0 sum to −1. If H divides 2n−P, there are only O(M/H+1) true integer offsets before applying any more masks. Both actual degenerate charges are paid at $X^{.47493+o(1)}$ including log weights. This prices no projected quantity.

For v≠0 and m−a≠0 mod H the completed Fourier coefficients in P mod H are
\[
 \widehat F_{v,m}(j)=\frac{e_H(2nv)}H
     \sum_{u\in\mathbf F_H^\times}e_H\big(v(m-a)u^{-1}-(v+j)u\big).
\]
[Weil's prime-field bound](https://doi.org/10.1073/pnas.34.5.204) gives $2/\sqrt H$, with sum exactly −1 in the j=−v case. Parseval gives squared norm 1−1/H, hence the coefficient absolute sum is between $(1-1/H)\sqrt H/2$ and $\sqrt H$. A completed pointwise square-root bound does not save a power under absolute Fourier expansion. The genuinely nondegenerate signed correlation still has both the actual moving P-congruence and actual true P; the C390 projector remains outside this raw analysis. No lower on occupancy, full exterior, or prescribed witness.

**Mutual checks.** A2 checked both actual sieve inequality directions, strict costs, numerical ceiling and cross-lane scope. A1 checked the exact modulus, degenerate receipts, prime-field Fourier and genuine remaining support. Internal only. Signed: sun_xr_a1 and sun_xr_a2.
