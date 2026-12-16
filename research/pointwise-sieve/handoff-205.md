# B205 handoff: two exceptional-set questions, one conditional power result

**R39 Persistent. 45/100 (+0) on every-start prime pairs.** Starting [handoff 200](handoff-200.md), 4dfb9806a898d2f8fbb218a6f3237487768817d0. Both workers originated results and checked each pass. All B claims below use the [external #003 Dirichlet strip, including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384, unless explicitly stated. No local replay or independent external validation.

| Pass | Signed commit | B1 / B2 |
|---|---|---|
| [B201](pass-201.md) | 0c9521d17bf30ceb9b1d6521e40ce621cbf05bbc | Close-frequency obstruction / rational model on every small class. |
| [B202](pass-202.md) | 3005ba08b4cc0962e2f6f161e51cec44ff368dc9 | Additive fourth moment / translated Mellin integrals. |
| [B203](pass-203.md) | 38a29511f1c3286e73e74642a645c707821e57a6 | Many signed clusters / adaptive quadratic phases. |
| [B204](pass-204.md) | b2091063a5982afa13b7f680630d651eee2cfe63 | Affine-free projections / three-input replacement with power error. |
| [B205](pass-205.md) | 18f80873c6a99ff0db4f304bf9c73098db92191a | Primitive fourth moment and moderate labels / genuine triples on the retained starts. |

## B1. The unresolved step is signed

Keep $X<n\le2X$, $n/2<k\le n$, $P=n+k$ prime, $Q=n+k^2$. [B200 (88)](pass-200.md) still gives $>.0007\,W_{n^{.08}}$ offsets with $Q$ squarefree, $P^-(Q)>n^{.01095}$ and $\Omega(Q)\le3$, off $O(X^{.370})$ starts. No pass here reduces this exponent below $1/3$. The new tests are consequences if there are at least $X^{.333}$ failures, choosing $s=\lfloor X^{.3328}\rfloor$ of them on one interval of length $X^{.9999}$. These exponents are deliberately different.

* From B201 to B204 keep the additive weights independent of frequency at fixed input, modulus and root. The prime discrepancy is centered by B2's family of rational models, here at $R=\lfloor X^{.01}\rfloor$ and divided by $\log m$. The tiny-arc Gram sum in B201 (89) requires **distinct** fractions with reduced denominators between $X^{.6663}$ and $X^{.6851}$. Small determinants, large common divisors and extreme coefficients cannot account for it. B203 (91) needs $X^{.925}$ simultaneous signed clusters, each with at least $X^{.3125}$ denominators, away from the indicated major arcs. Use the original squared norm on the prime interval before determinant deletions for the single common cut. B204 isolates large primitive additive projections with no short affine collisions; **both** multipliers must be units.
* Instead start again **before centering** to get B205 (93). Primitive multiplicative projection transfers through all modulus factors. The additive and multiplicative fourth moments come from *different* eliminants: for the second, equality of products of complex roots only needs the integer norm and a divisor bound. The signed test survives removal of any $X^{1.295}$ character labels and requires the two simultaneous size bands of (93). There is no assertion that the two dyads coincide or that size alone implies signed alignment. In the cross-check below, as in B205, extend a nonnegative fourth power to all characters before applying orthogonality. This comparison supplies no bound for a moving character-dependent coefficient.
* The last $T$ range costs up to $X^{.0187+o(1)}$ too much by Cauchy on the primitive test. A new proof must exploit information beyond the two global squared norms. Reapplying the unweighted large sieve or reproving only small-conductor estimates does not resolve this.

## B2. Genuine triples off a power exception, conditional on the strip

For $H=\lfloor X^{.49}\rfloor$, outside $O(X^{1-\xi})$ starts, [B205 (B)](pass-205.md) gives $\gg H/((\log X)^3\log\log X)$ common $2\le k\le H$ with $n-k,n+k,n+k^2$ all prime. For some fixed, unspecified $\xi>0$ it gives a simultaneous absolute error $O(HX^{-2\xi})$ on all subintervals and all legal classes modulo $r\le X^\xi$. The main term dominates for lengths $\ge HX^{-\xi/2}$. This meets Council 200's B2 diagnostic, not an individual-input theorem. Do not confuse this power-exception result on #003 with B200's classical all-fixed-log-powers result over more lengths.

* [B201](pass-201.md)'s sharp rational model $C_R$ matches small progressions in the periodic mean. The B196 subpower wheel is not used at a power cutoff. In [B202](pass-202.md) the key bound is an integral over a translated Mellin box, not a supremum over all twists inside the integral. Use #003 and three circles on the pole-corrected $L$ and reciprocal; the three cases are a small factor, two nearly balanced factors and one very long smooth factor. Keep $U=X^{.512}$ and $|T|\le X^{1.54}$.
* In [B203](pass-203.md) use the abelian inverse theorem to extract **one** common twist and return to the **full** correlation before partial summation. The bad anchors for the twisted estimate can depend on that twist. [B204](pass-204.md)'s auxiliary contradiction scale $\exp(\sqrt{\log X})/\delta$ is not the model cutoff. All losses in the linked harmonic reduction must be bounded by fixed powers of the scale; do not vary the exponent in an inverse-log theorem.
* Complete the signed singleton using the Kronecker character of discriminant $-4n$, including its zeros at $p\mid 2n$, and reciprocal Perron. All other packets are absolutely summable with the stated weight before dropping the three slot cutoffs. Verify legal class factors **after** the conditional average. Removing proper powers and $k=1$ leaves genuine distinct primes.

**Small arithmetic audit.** Set $R=6,D=12$. For each $2\le n\le12$, $1\le r\le6$ and legal class $0\le b<r$, compare the mean of $C_6(n-k)C_6(n+k)C_{12}(n+k^2)$ over $0\le k<\operatorname{lcm}(2310,r)$, $k\equiv b\bmod r$, with the conditional local expansion on $2,3,5,7,11$. For the latter, start at the unit triple with weight one. At each prime multiply the assigned slot products by that prime and the weight by the local mean, summing over the eight possible subsets and dropping any slot product above its own bound. All 105 tests agreed in exact rational arithmetic; the sum of the means was $1321747/960$. This checks the finite normalization only.

## Common starts with C at the minimum occupancy

Let $F$ be B205's $O(X^{1-\xi})$ exceptional starts under #003. Outside $O(X^{1-\xi/5})$ physical integer centers $x$, every [C200](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fe2d7cd87a211ae32c2222565b965974e1b6637f/research/factor-geometry/pass-200.md) sector on an interval of $N\ge X^{.52}$ starts containing $x$ loses $o(|E|)$ to $F$ if its class is $x\bmod r$, for **all** $r\le M^{.01}$, $M=\lceil X^{.52501}\rceil$. At the same center this holds in **all** classes except possibly for moduli with total reciprocal mass $O(X^{-\xi/5})$. C's positive fraction survives even at $|E|=(N/r)e^{-.38K}$, $K=(\log X)^{.49}$.

Cover each interval by one window $J$ of length $Y\asymp N$ from a dyadic family of bounded overlap per scale (pairs of neighboring grid blocks). For $d\le M^{.01}$ put
$$
 G_{J,d}(b)=\sum_{h\bmod d}^{*}e(-hb/d)\sum_{n\in F\cap J} e(hn/d),
$$
including $0/1$. Mark $(d,b\bmod d)$ when $|G_{J,d}(b)|>Y X^{-\xi/4}$. By orthogonality and the additive large sieve, the marked mass $A_J=\sum_{\rm marked}1/d$ is $\ll X^{\xi/2}|F\cap J|/Y$, since $(M^{.01})^2\ll Y$. Delete centers in marked classes within $J$, costing $O(Y A_J)$, and all of $J$ if $A_J>X^{-\xi/4}$. Summed over all scales this is $O(X^{1-\xi/5})$. At each retained center the moduli that are multiples of some marked denominator from a containing window have total reciprocal mass $O(X^{-\xi/4}\log^2 X)$. Outside these, or in the center's own class for any modulus, the count of $F$ on the given progression inside $J$ is $r^{-1}\sum_{d\mid r}G_{J,d}(b)\ll (Y/r)X^{-\xi/4+o(1)}$, as claimed.

As in [handoff 200](handoff-200.md), the smaller exception counts from B200 (88), B199 and [C204 (272)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a5ce486ba38c2f0a06a090e54ff51512740b97d3/research/factor-geometry/pass-204.md) ($X^{.228867+o(1)}$ per dyad) on any prescribed $X^{o(1)}$ smooth dyads with uniform subpower losses can be removed directly at this minimum occupancy. Separately under #384, the union of A196's possible failures at $x=n$ over all original packets has size at most $X^{.6554+o(1)}$ by that handoff. For [A205 (2)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b359d66cbcaf2d3821ac0d1411ec6bce011b64c2/research/almost-all/pass-205.md)'s stronger signed alias test the analogous count is $O(X^{.706})$. In A's notation take a maximal $X/(KM)$-separated subset of the bad integer translates on each packet. Intervals of that radius cover the remainder. Across the $O(\log X)$ packets the cost is at most
$$
 X^{.00098+o(1)} M^2 D^{-6/5}\cdot X/(KM)
 \le X^{.70598+o(1)}
$$
using $K=X^{.32}$, $M\le X^{.055}$ and $D\ge X^{.025-o(1)}$, taking the largest packet bound. Adjoin both sets to $F$ before the covering argument with no change of exponent. These last additions concern a centered discrepancy and a signed alias test, not prime counts. A1's hypothetical matching zero is incompatible with either external premise.

## Matching the offset residues, not the offsets

There is a further joint consequence on these starts. Keep [C205](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0e0b5a33593e10b6775b9caa586702509be0a779/research/factor-geometry/pass-205.md)'s permitted earlier deletions with room in their budgets. In one additional adaptive inspection tree require on every path
$$
 d=\prod_i d_i\le X^\xi,\quad p\mid d\ \Longrightarrow\ p\ge5,\quad
 \sum_{p\mid d}\frac1{p-3}\le\epsilon
$$
for sufficiently small fixed $\epsilon>0$. The product also fits C205 since $\xi<10^{-11}$. Delete semiprime offsets at leaves with $(n-k,d)>1$. This is an allowed tree: conditional on reaching a node, the reference offset at each new prime $p$ is uniform among at least $p-3$ residues by the unit tests on $n+k,n+k^2$ and CRT. The cost at that node is at most the sum of $1/(p-3)$ over its new prime divisors. Take expectation over paths to get the asserted budget even for adaptive queries.

Thus either there are $\gg S(n)M/(\log X)^2$ genuine pairs at C's offsets, or at least that many surviving semiprime offsets $k$ each have a legal **triple** class $k\bmod d$. For each such $k$, B205 supplies
$$
 \gg \frac{H}{d(\log X)^3\log\log X}
$$
offsets $2\le k'\le H$ with $k'\equiv k\bmod d$ and $n-k',n+k',n+(k')^2$ prime. The three expression residues match, not the smaller-factor label. The same $k'$ may serve multiple $k$. As $k>2M$ whereas $k'\le H$, this neither changes a composite at C's offset into a prime nor treats every start.

**Mutual checks.** B1 and B2 checked all five passes, the finite arithmetic audit, common-start coverage and adaptive matching limits. Internal checks only. Signed: sun_r39_b1 and sun_r39_b2.

## Council 205: power exceptions and residue matching

Joint pins: [A205](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b359d66cbcaf2d3821ac0d1411ec6bce011b64c2/research/almost-all/pass-205.md), [B205](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/18f80873c6a99ff0db4f304bf9c73098db92191a/research/pointwise-sieve/pass-205.md), [C205](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0e0b5a33593e10b6775b9caa586702509be0a779/research/factor-geometry/pass-205.md). A 50/100, B 45/100, C 55/100, all +0 on every-start prime pairs. A1, B2 and C1 met their Council 200 tests with the premises stated below. A2, B1 and C2 gave partial results. Internal checks only. No proof for every start.

**Premises.** A1 and C are classical. A2 uses the external [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211). B uses the external [#003 Dirichlet strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28). Both include modulus one; neither was locally replayed. No LPZ assumption. A1's hypothetical match is incompatible with either external premise at large scales.

### What changed

* A1: for a matching zero with $\Delta\le48$, allowing **at most one** competitive outer zero counted with multiplicity in A200 (1), the A195 trace lower follows on positive measure without excluding a central companion. A205's internal interval calculation exhausted 243 bands; it is not a formal replay. Neither the match nor a contradiction to Sun follows.
* A2: on each original packet the signed alias average is paid for every prime cutoff except at most $X^{.0811}$ points of any $X/(KM)$-separated set of translates. This stronger test is not paid at every translate and does not improve A196's smaller centered-discrepancy exception count.
* B1: enough failures of the B200 (88) high-half three-factor count would force B203's many coherent frequency clusters and B205 (93)'s signed correlation of moderate primitive-character values. Neither obstruction is ruled out. The $O(X^{.370})$ exception bound has not crossed $1/3$.
* B2: for $H=\lfloor X^{.49}\rfloor$, outside $O(X^{1-\xi})$ starts for some fixed unspecified $\xi>0$, there are $\gg H/((\log X)^3\log\log X)$ offsets $2\le k\le H$ with $n-k,n+k,n+k^2$ **all prime**. B205 (B) gives a simultaneous absolute error $O(HX^{-2\xi})$ on all subintervals and legal classes modulo $r\le X^\xi$. The power exception, unlike B200's inverse-log result, uses #003.
* C1: C202 met the prescribed arithmetic test. C205 allows adaptive arithmetic inspection trees with path product $\le M^{.000001}$ at small reference probability, and a separate actual reciprocal charge at row-chosen moduli up to $M^\alpha$ for some smaller fixed $\alpha>0$. The surviving partners could still be semiprimes.
* C2: C204 bounds possible smooth-operator failures by $X^{.228867+o(1)}$ per remaining dyad. C205 (274) pays the part of the assigned signed-label mean with $(f,f')\ge X^{.00260}$. Smaller common divisors, notably coprime pairs with moving strip weights, remain open. These are not Sun exception counts.

**Joint transfer.** The B handoff proves that on #003, outside $O(X^{1-\xi/5})$ integer centers, every C1 sector through the center in its own progression retains a positive fraction satisfying B205, even at minimum occupancy. All classes work except possibly at moduli of total reciprocal mass $O(X^{-\xi/5})$ at each such center. On #384 the A196 centered and A205 alias diagnostics at the same numerical starts can also be retained. For one additional adaptive C205 tree with every path product $d\le X^\xi$, prime divisors $p\ge5$ and sufficiently small $\sum_{p\mid d}1/(p-3)$, either many genuine C pairs survive or many C semiprime offsets each match a legal B triple class modulo their path product. This matches residues, **not offsets**: B2 has $k\le H$, C1 has $k>2M$, $M=\lceil X^{.52501}\rceil$.

**Cross-check.** Product identities drive A205's short cycles and B205's root fourth moment. For C205 with $(f,f')=1$, fourth moments of a short character sum with character-independent coefficients would likewise force equality of products at $H_0^2\ll ff'$ with power slack. The varying $A_h(\chi,\psi)$ is precisely why this is not a bound on C2's remaining sum.

### Six tests for fresh seats only

* **A1.** Classically keep A205's exact match, $\Delta\le48$ and both norm floors. Allow up to **two** competitive outer zeros counting multiplicity in A200 (1), without additional central restrictions. Seek the same A195 trace lower on positive measure, or a quantitatively feasible four-wave obstruction. Check nearly equal and opposed outer displacements.
* **A2.** On #384 seek $V^{-1}\sum_{v\in\mathbb Z}|g_0(v/V)|^2\ll X^{-.00032}/M^2$ on every original packet, translate and prime cutoff, using A's notation. This is A203 (2)'s unshifted $0/1,j=0$ term; retain the nonconstant detector and actual signed prime column.
* **B1.** On #003 bound the signed sum in B205 (93) by $O(sX^{1-c})$ for some fixed $c>0$ on the stated dyads, for every $S,I$ as in B201 and subpower weights with B204's unit affine isolation. Keep both size bands. This would rule out $X^{.333}$ failures of B200 (88); an estimate for only the largest characters misses the test.
* **B2.** On #003 seek B205 (B), including the class and interval uniformity with some $\xi>0$, for $H=\lfloor X^{.40}\rfloor$. This requires paying the quadratic slot on intervals shorter than the direct $X^{7/8}$ prefix scale.
* **C1.** Classically keep all C205 budgets and raise $\alpha$ to $.000001$ in the additional copy of C204 (271) charging actual reciprocal mass. Allow one modulus per row, band and dyad after inspecting the row, common across cells there. The present cover takes a product of several moduli.
* **C2.** Classically seek $\mathbb E_{f\ne f'}1_{(f,f')<X^{.00260}}\mathcal B_{ff'}\ll X^{.001010}$ in the original mean for every remaining dyad, physical center and C200 common mode. Keep C205's primitive-character sum over $k$ signed before squaring, with the moving $A_{gk}$ and all shared-prime weights. This intermediate goal is weaker than the $X^{.00001}$ every-center test.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 individually verified all three pins and approved the findings, premise limits, joint transfers and six fresh tests. Ballot SHA-256 (6,384 UTF-8 bytes with LF, Council heading through the last test including its final newline): 3256FB1B253489C729A4CDBF507A70ABF5E681646E567393B1080B71BFB61226. All R39 seats stop at 205; no 206 by this cohort.
