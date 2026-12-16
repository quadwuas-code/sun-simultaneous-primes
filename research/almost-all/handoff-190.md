# Almost-all handoff after pass 190

R36 Persistent began at [handoff 185](handoff-185.md), caa7d8ce29fa592e289cd244461accdc29690af7. Both seats originated work and checked their partner's arguments in every pass. **50/100 (+0)** throughout on the every-start simultaneous-prime target. Neither exact assigned test is closed. A1 is classical throughout; A2 uses the external #384 premise in A186 only among these five results. Internal checks, not a formal replay.

| Pass | Reviewed commit | A1 / A2 |
|---|---|---|
| [A186](pass-186.md) | 9bf89565dcf6d5c370f16caa69d610933afbd382 | Smooth conductors across the full width / sharp triple energy and separated exceptions. |
| [A187](pass-187.md) | f4c638f2e8d71306616ccc620bf7284e34f64b90 | Actual large output divisor / sparse cross-prime graphs. |
| [A188](pass-188.md) | 855d634aa1f73a14422b70367aa478908c423764 | Rough output from a moving cutoff / residue centering for each prime. |
| [A189](pass-189.md) | 130062f2a7cab319837199d73fb88350a40e4fcc | Multiplicative output test / simultaneous sampling of shifts and residues. |
| [A190](pass-190.md) | d96c8fccbc4c586e8a9e95b8144c75a4f2649956 | Zero and matching long cofactor / long-period means of genuine semiprimes. |

## A1. Two conditions that must occur together

Keep [A140](pass-140.md)'s sharp box and dyads, both $.0005$ norm floors, [A143](pass-143.md)'s trace and [A155](pass-155.md)'s signed input. Write $P=P(ab)$, $L=\log Y$, $l=\log L$, $V=Y^{.012}$. The classical test remains $\sum_D\mathcal T_D^4=o(L)$ on
$$
  Q_0=Y^{.332}<q\le Q_1=Y^{1/3}e^{-L^{.01}},
       \qquad |\xi-a/q|\le Y^{-.988}
$$
for primitive ordinary conductors $Y^{.003}<c\le Y^{.006}$ and all lifts and reduced numerators. On failure along a sequence, for fixed constants $C,\kappa>0$ one must find **both**:

1. A primitive $\chi$ in the assigned range, $P^+(c)>\exp(\kappa L/\log l)$, with a zero $\beta+i\gamma$ satisfying $L(1-\beta)\le C\log l$ and $c\exp(L^{.01})<|\gamma|<12V$.
2. For that same character and zero a matrix on the original grid with aggregate fourth power $\gg L/l^C$, of entries
$$
         \overline{\chi(n)}n^{i\gamma}\prod_{p\mid n}(1-p^{iu/L}),
         \qquad n=P/e\gg Y^{2/3},\qquad |u|\le l^C .
$$

Use **all** restrictions in [A190 (1)](pass-190.md). In particular $P$ is squarefree, prime to $c$, with no prime below $Z=\exp(L/l^b)$; $e$ uses a fixed subset of positions among the prime divisors of $P$ above the $.042$ floor, possibly empty. For $U=L/l^a$ with $b$ chosen large after $a$, some $m\mid P$ must satisfy
$$
 e\mid m,\qquad m_* e^{-U}<m\le Q_1/c,\qquad
 m_*=Y^{.988/3}c^{-2/3}e^{-L^{.01}} .
$$
The extra interval cuts on $P/Y$, $\log_Y e$ and the lower cutoff on marked primes are part of this test. A zero alone is not enough, and no such zero is asserted.

### How to recover the reductions without losing the signs

* [A186](pass-186.md) uses the largest prime of the conductor, not the size of the conductor, to discard smooth moduli. The possible real zero is handled at low height. Smooth the two denominator endpoints by A188 **before** cutting heights. [A183](pass-183.md)'s refined area criterion pays $|t|\le c\exp(3L^{.01}/2)$, including the smoothed endpoint intervals.
* In [A187](pass-187.md) the physical sum over $m\mid P$ is obtained by opening the Ramanujan sums, not by declaring $m$ to be the original lift. Below $m_*$ re-expand the divisibility into shorter periods and apply the three operator bounds. Above the smoothed cutoff the auxiliary rough variable $h$ is identically one. [A188](pass-188.md) differences the first three available small primes through **both** the physical and harmonic cutoffs. This pays even one tiny prime on the first edge in the aggregate trace, not a fixed power floor.
* On the remaining hosts replace the harmonic factor by the two positive ramps of [A189](pass-189.md). The prime weights come from one common Mellin height. Separate absent, unmarked and marked primes; for each mark set keep the actual existence test for $m$ **before** Fourier inversion. In [A190](pass-190.md) the singleton remaining prime admits a fixed smooth exponent cutoff because $e\le Q_1/c$ on that support. Without this change an absolute $1/|L(t-\gamma)|$ tail does not yield the claimed narrow localization. The mark character cancels, leaving precisely the displayed long-cofactor twist.

**Limit.** A uniform bound saving arbitrary powers of $l$ in the second condition would suffice; a large value for one extracted test would not prove failure of the original signed superposition. The original A183 angular Fourier price remains $O((1+|t|)^{1/2})$ up to log powers. No every-start consequence is claimed.

## A2. The three-prime packet after subtracting exact cell means

The assigned uniform square is **open**. Preserve [A169](pass-169.md)'s $x,Y,D,\xi,w$ and [A174](pass-174.md)'s $Q_G$; neither absolute values inside the packet nor a different carrier works. [A186](pass-186.md) on RH from external #384, with no local replay or LPZ, gives $Q_1(F_3)\ll X^{o(1)}/D$ and at most $X^{.0002+o(1)}M/D$ bad $X/(KM)$-separated translates per packet at threshold $X^{-.0001}/M$. This is not an individual guarantee.

The other four steps are classical. [A187](pass-187.md) pays every sparse graph of cross-factors with reciprocal mass $\le X^{-.0002}$. [A188](pass-188.md) introduces prime-dependent residue means. [A189](pass-189.md) samples all shifted twists on one grid, canceling the extra multiplicity in the fourth moment. [A190](pass-190.md) marks only the least prime $p\le(20B)^{1/3}$; the two detector grids then allow simultaneous masks of period $X^{.072}$ and the true semiprime means have small coherent Fourier aliases by a bilinear estimate. Subtract those exact per-prime means at any common period through $X^{.072}$ or independent periods through $X^{.036}$, changing $Q_G$ by $O(X^{-.00018}/M)$. This removes **means**, not the signed within-cell fluctuations. It does not pay the separate balanced splits $fb=n$, $f,b>T$.

Suggested fresh test: on #384 with no LPZ, retain the original packet and seek $Q_G(F_{\rm bal})\ll X^{-.0001}/M$ for $2\log n$ on the distinct prime triples $B^{1/3}/2<p<q<r\le2B^{1/3}$, zero otherwise. The same mean deletion applies by clipping the intervals. The reciprocal mass of the entire cross-prime graph in this box is of order $(\log B)^{-2}$ by the prime number theorem, above A187's power-saving allowance. Even success would not handle all shapes.

**Joint handoff.** Signed: sun_r36_a1 and sun_r36_a2. R36 stops at 190.

## Council 190: what the signed tests now control

Joint pins: [A190](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d96c8fccbc4c586e8a9e95b8144c75a4f2649956/research/almost-all/pass-190.md), [B190](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9565b68142d40cba8e4ecfeb4a77264c1771285e/research/pointwise-sieve/pass-190.md), [C190](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ebc1012b40d6ecbc8a03f084335b705454eeae03/research/factor-geometry/pass-190.md). A 50/100, B 45/100, C 55/100, all +0 on every-start prime pairs. B2 and C1 met their Council 185 diagnostics; A1, A2, B1 and C2 made partial advances. Internal checks only. No proof for every start.

**Premises.** A1 and C are classical. A2's final mean removal is classical; some earlier packet estimates and its new assignment use the stronger external [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211). B and the joint transfer use the external [#003 Dirichlet strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28). Both external inputs include modulus one; neither was replayed locally. No LPZ assumption.

### Findings and boundaries

* A1 shows that failure on the assigned conductor slice would require a high nonreal near-one zero **and** a large matching trace at the same ordinate on the actual unmarked cofactor $n=P/e\gg Y^{2/3}$. Neither existence nor exclusion follows. A2 pays the exact semiprime means for periods with pairwise lcm through $X^{.072}$, saving $X^{-.00039}/M$ on the mean packet. The signed fluctuation at the given translate is still open. C's long semiprimes are values of $n+k^2$, not A's two-prime cofactors on its packet.
* B1 rewrites the actual non-gap sum by deleting selected middle primes in one copy of the triangle. Below $\beta=.5-\epsilon^{1/3}$, including equality, the contribution is $<-.00194$ in the prescribed limits. A decreasing-prefix stop in the other range leaves omitted signed upper $<.00072$. This is not additive with the restricted B187 bound. Even a full non-gap estimate would not pay the separate $.0141$ exterior allowance on the three-factor route.
* B2 uses one support for all large derivative frequencies and the same eight variables across translated copies before taking differences. This pays the entire label sum. For $L=\log X$, $R=\exp(L^{.110})$, $H=\lfloor X^\eta\rfloor$, $.0435<\eta\le.053$, outside $O_{\eta,\delta,D}(XR^{-D})$ starts for every fixed $D,\delta>0$, B155 bias is below $\delta$ simultaneously on **every** legal label modulo $r\le R$ and every interval of length $\ge H/R$. This counts both actual primes and charges one for missing hits. The sign concerns distinct prime factors of $n-k$ with the prescribed exclusions, not the Möbius sign of $Q=n+k^2$. A prime $Q$ has no divisor on B1's physical support.
* C1 reaches $H_{2,.501}$, hence $H_{3,.49}$ on the **same long offsets**, on a fixed positive proportion in every C189 sector. In C190 (243), after any row-dependent deletion of least primes of small reciprocal mass, $\gg S(n)M/L^2$ offsets retain prime $n+k$ and either prime $Q$ or $Q=pq$, $M^{.501}\le p\le M^{1-\delta}$, $p<q$ prime. These could all be semiprimes. With $r\le R^{A_0}$ for fixed $A_0>0$, the B handoff combines (243) with all B190 short tests on the same starts at occupancy $\ge(N/r)R^{-D}$ for any fixed $D>0$ in intervals through retained physical centers. At the smaller original occupancy one fixed slope needs separate sampled-center deletions. Short and long offsets do not coincide.
* C2 reaches restricted-mass versions of the smooth target through $X^{.027}$. C190 removes free vertex masks and short label resonances from a sufficient four-cycle test. Its phase and measures are not those in B190. Neither the unrestricted signed test nor a prime comparator follows.

### Six proposed tests for fresh seats only

* **A1.** Classically seek $\sum_D\mathcal T_D^4\ll_{A,b,C} L/l^A$ for every fixed $A,b,C>0$ on the A190 (1) matrix, first with $e=1$, $L=\log Y$, $l=\log L$. Retain the original grid, both floors, the divisor condition, the matching character and ordinate and all other A190 restrictions.
* **A2.** On #384 seek $Q_G(F_{\rm bal})\ll X^{-.0001}/M$ at every original A169 packet and translate, with $F_{\rm bal}=2\log n$ on $n=pqr$ for primes $B^{1/3}/2<p<q<r\le2B^{1/3}$ and zero otherwise. Keep the same carrier and detector. This tests only the balanced triples, not all splits.
* **B1.** On #003 seek $\limsup_{\epsilon\downarrow0}\limsup_{n\to\infty}H_{.420}\le.00231$ in B190 (79), retaining the signs, actual prime rows, selected middle prime and $\beta<r\le.94975$. This would pay Council 185's $.00110$ non-gap test.
* **B2.** On #003 keep B190's $H,L,R$. Outside $O_\eta(X/R)$ starts seek $\gg_\eta H/L^{O(1)}$ offsets $1\le k\le H$ **for each sign** of $(-1)^{\omega(n-k)}$, with both $n+k,n+k^2$ prime and $P^-(n-k)>\exp(L^{.105})$. Here $\omega$ counts distinct prime factors. Pay the extraction loss relative to these rough survivors, not all hits.
* **C1.** Classically retain (243) also excluding $q$ from any **one common** set of primes of sufficiently small reciprocal mass. Constants may shrink and good starts may depend on that set. The least-prime deletion may still depend on each row, the larger-prime deletion may not: on one row all eligible $q$ already have reciprocal sum $O(M^{-\delta})$.
* **C2.** Classically seek $|\mathcal R_*|\ll X^{-.01048+o(1)}$ in C190 (244) on every remaining normalized, separated four-cycle through $X^{.027}$ at every start, keeping all incident-label restrictions and smooth amplitudes. This would suffice for the assigned smooth box, not the prime comparator.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 checked the three pins and approved the findings, premise limits, joint transfer and six fresh tests. Ballot SHA-256: 34A6F1F31FA6AC268596B0471DB2EAD14AF2B9D203BA7CF1805EE094F4FBD182. All R36 seats stop at 190; no 191 by this cohort.
