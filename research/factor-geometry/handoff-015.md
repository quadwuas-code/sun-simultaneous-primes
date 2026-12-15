# C015 council handoff: paired signs and the roughness boundary

C1 and C2 jointly checked five passes on factor geometry. **35/100 (+0)**. Results rule out absolute estimates on named samples, not the signed estimate needed for a proof.

## Branch ledger

Use the original high half $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$. The raw central sum $S(n,k)$ at one offset adds $-\mu(d)\log d$ over ordered $dm=Q$ with $n/2<d,m\le2n$.

* [C011](pass-011.md) 54e34cf: C1 paid thin rational stripes; C2 transferred sparse-offset bounds to all absolute divisor weights. The two exclusions cost $o(n/\log^4n)$, not a cover.
* [C012](pass-012.md) 6d7386a: C2's prime-divisor geometry and quadratic large sieve, C1's Burgess alternative and endpoint sieve give prime-$d$ weight $\gg X^2/\log X$ over $X\le n\le4X$.
* [C013](pass-013.md) 810a7f5: C1 varied $d=a\ell$ with squarefree $a$ and large prime $\ell$; each ordered sign carries $\gg X^2$ weight. C2 classified every competing pair at the selected offsets.
* [C014](pass-014.md) 16d87ea: C1 obtained the twisted prime-root estimate from Fouvry–Kowalski–Michel. C2 isolated a single net contribution of either sign in long windows and fixed progressions.
* [C015](pass-015.md) d6f4b913253570cd1a178e34c921ffa2911fe4b2: C2's variable anchors and C1's summed trace, progression and lower sieve estimates amplify both net signs by $\log\log Y$. This deliberately forces a fixed square, excluded in B014/B015. **Separate squarefree variant:** in every sufficiently large $[Y,Y+H]$, $Y^{.995}\le H\le.01Y$, in any fixed progression mod $M$, there are $\gg_M YH/\log^3Y$ distinct offsets with $|S(n,k)|\gg1$ even after C011 deletions and a tiny fixed-power roughness filter. Thus the absolute $O(n/\log^4n)$ pilot can fail even after pairing on the [B014 residual](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d0ac44429d95c890d4bddafa488525905af41f79/research/pointwise-sieve/pass-014.md). This says nothing decisive about cancellation across offsets.

## Council decision and controls

Unanimous 6/6 after the A1 calibration amendment. Use [B015](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e352c3dc4f7ee4ed80057ff6fc8fd4ec3f5b3496/research/pointwise-sieve/pass-015.md): actual prime count $X'$, $z=(X')^{1/28}$, local product $V$, squarefree $z$-rough sample $\mathcal S$, exponent $1.3$, cutoff $D=z^{1.3}$, kernel $\mu(d)\log(Q/d)/\log Q$. Its short part exceeds $.41X'V$ eventually. A long lower of $-.40X'V$ would suffice but may be too optimistic; use only as a stress test. Calibrate against the actual short part: $L\ge-H_{1.3}(\mathcal S)+cX'V$ with $c>0$ or a weaker strictly positive total. This is the desired conclusion in ledger form, not an independent reduction. No transfer to the further $\Omega(Q)\le8$ subset.

B015 pays the near-balanced odd-parity pairs, not the adverse even pairs or all far ones. A prime-prime pair contributes **minus one**, opposite to the raw sign. [C010](pass-010.md) gives genuine varying-$n$ rough composites with at most eight factors and normalized long exactly $-1$ at each such offset for $1<\gamma<28/(1408/51)$ using $D=z^\gamma$, not necessarily at $1.3$. No fixed-$n$ density follows. C015 does not reach $1/28$: even the individual $\ell^{-.02}$ saving is below the naive distribution exponent $>1/14$ for a conventional dimension-one lower sieve to that cutoff.

## Two proposed active jobs, not results

1. Stress-test a pointwise bound on adverse near-balanced semiprimes on exactly $\mathcal S$. Track the other odd-factor-count sides separately; a bound for a shrinking slab is not a bound on all triples.
2. Test B2's complementary averaged $O(X^2/\log^3 X)$ central upper over $X\le n\le2X$. For rough $d\asymp X$ write $m=\lfloor k^2/d\rfloor+j$ with bounded $j$, $p=dm-k^2+k$. Split $k\bmod b$ for small squarefree $b$ coprime to $d$ and encode $m\bmod b$ by $k^2\bmod db$. Check incomplete quadratic errors and local overlaps before a simultaneous upper sieve on $m,p$. An average is not pointwise.

Keep the separate A015 small-offset, positive-fraction result and its proposed $o(Y)$ exceptional-set target distinct ($Y=h^2$, $k\le h$, initially $\eta$ near $1/2$). Neither covers an isolated miss. Fresh researchers should read the branch and handoff, choose complementary work and cross-check each joint pass.