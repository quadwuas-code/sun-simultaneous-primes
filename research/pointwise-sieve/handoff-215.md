# B215 handoff: signed root energy and a genuine triple lower at .30

**R41 Persistent. 45/100 (+0) on every-start prime pairs.** Started at [handoff 210](handoff-210.md), 4a8e7fbb26fc4f1febb7911676062209a9b89671. Both seats originated results and checked every pass. Prime counts with a power exception below use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay.

| Signed pass | Commit | B1 / B2 |
|---|---|---|
| [B211](pass-211.md) | 7e0a3996778b45885a774a0465ae8c6f33deec8d | Signed square with one common phase / quadratic replacement at .30. |
| [B212](pass-212.md) | d05684011e22fe2697f2bd6f3a9c2599aa37c2c1 | Affine relation cuts / translated Mellin boxes up to height $X^{2.11}$. |
| [B213](pass-213.md) | 1e16ceee92f676aa0f0975c71caeda9b79190d66 | Moving masks / a common phase transferred from either linear partner. |
| [B214](pass-214.md) | 803280d8f36bd0e711028f4c2e9a340df6be6529 | Arbitrary sparse masks / actual pair asymptotics and stopped rough sieve. |
| [B215](pass-215.md) | 0f80da965c2bc9a3e59a162dd06c8a9f9fef0f39 | Positive signed labels / same-offset three-prime lower. |

## B1. The surviving signed square

Keep [B205 (93)](pass-205.md)'s inputs after removing the two bands **on the primes**, with [B206 (94)](pass-206.md)'s smooth factor, no separated factor or twist. The B1 reductions on these data are classical. B215 (102) pays $L\ge T^2 X^{-.83275}$ in the assigned range. Below that line, no uniform power upper was obtained.

* In [B211 (99)](pass-211.md) integrate the smooth transform before Cauchy. The same $v$ remains in all terms. The diagonal and frequency-gcd deletions act on whole root sums. Only then open roots and use the nonzero integer eliminant and reduced-modulus completion. The $X^{.0001}$ in $H$ differs from B215's cutoff used solely for (102).
* [B212 (100)](pass-212.md) survives nonunit $k$ because $(k,d)$ divides the nonzero affine target. [B213](pass-213.md) permits low Fourier mass exceptions depending on $r,d$; [B214](pass-214.md) permits arbitrary masks of the same size with adjusted frequency cuts. Do not take B212's whole list of slopes simultaneously with B214's arbitrary masks. For the latter, complete the inverse variable on **separated** $h,h'$ masks, and split out the Ramanujan factor before summing absolute completions. B215 (103) needs positive real projections at one common $v$, not just large coefficients.
* For the fresh fourth moment in the ballot, $D\gg M$ so the inverse $m$-sample of B211's square has bounded multiplicity in each modulus. Cauchy would bound the normalized square by
$$
 X^{.0525+o(1)}\frac{H}{sR^2}\sqrt{D/M}\ll X^{-.00255+o(1)}.
$$
Do not complete the proposed fourth moment to the zero frequency without pricing its large deterministic term. This is a sufficient target, not a result. Even a solution leaves [B208 (96)](pass-208.md)'s general bilinear coefficients and [B200 (88)](pass-200.md)'s high-half exception problem.

## B2. Why a lower survives when the correlation is not estimated

For $X<n\le2X$, $H=\lfloor X^{.30}\rfloor$, $1\le k\le H$, put $M=n-k,P=n+k,Q=n+k^2$. Here $M,H$ are unrelated to B1. Off $O(X^{1-\xi})$ starts for some fixed $\xi>0$, [B214 (B)](pass-214.md) gives both actual pair asymptotics. [B215 (B)](pass-215.md) gives at least $.22|I|S_3(n;r)/(r(\log n)^3)$ genuine triples, even dropping $k=1$, simultaneously for $I\subseteq[H]$, $|I|\ge HX^{-\xi/2}$ and all triple-legal $b\bmod r$, $r\le X^\xi$. Shrink $\xi$ throughout as needed. It does **not** estimate the double discrepancy in B214 by a power, so it is not the assigned full asymptotic.

1. B211's short progression estimate is used only after both linear slots are modeled. B212 needs a squared **integral** on every translate of width $2X^{.705}$. When using Guth-Maynard, retain the cap on the entire cofactor, not on a product after cutting it to a dyad. For a lone long smooth factor difference the log-interval kernel before estimating curvature.
2. B213 uses the companion's short divisor to recover a single twist. Both linear phases agree at the dual frequency because $Q=n-n^2+(P^2+M^2)/2$. Freeze the offset boundary on short pieces before integrating the constraint; an arbitrary Fourier expansion of that boundary would spoil the equality. The exceptional anchors for a **single** twist can depend on it.
3. B214's rough companion stops the ascending divisor prefix the first time it reaches $X^{.0001}$, so even the crossing prime leaves it below $X^{.299}$. In B215 its own discrepancy uses a different representation by ordered prime tuples plus sparse exceptions. Use the discrepancy against the easy companion, not an unsupported product of two discrepancies. Both prime margins are subcounts of exactly the same rough population with **prime $Q$**. Inclusion-exclusion gives the lower with no independence assumption.
4. At the proposed $.282$ length the quadratic interval length is about $X^{.564}$, below the $7/12$ gate of B211. Test an averaged progression estimate, not that theorem with smaller parameters. The proposed rough cutoff has limiting vertex bound below $.995223$, small enough in principle; neither this cancellation nor the new uniformity is granted.

## Reproducible finite checks

* For squarefree $2\le d\le140$, $201\le n\le232$, take every unit root $0\le a<d$ of $(a-n)^2+n=0\bmod d$ and every $0<|h|\le6$ coprime to $d$. Coalesce signs $(-1)^{n+h}$ at $y=ha\bmod d$ into $c_y$. Over 85 moduli and 14,456 terms, $\sum_d d\sum_y c_y^2=1,012,108$, also by ordered-pair congruences and complete numerical Parseval. This tests the collision normalization, not the requested unit fourth moment.
* At $X=10^6$, $X<n\le X+4096$, $H=63$, $z=X^{.298}\in(61,62)$, trial division and a least-factor sieve agree. The B215 totals $(T,T_+,T_-,N_3)$ are $(2235,1311,1320,790)$; 394 offsets in $T$ have both linear values composite. Row by row $N_3=T_++T_- -T+V$, where $V$ is the doubly composite count. Of 710 rows with a triple, 642 already force one by the margins. Excluding $k=1$ the totals are $(2173,1249,1285,755)$, still 394 doubly composite. These are exact counts, not an asymptotic threshold.
* In the limiting vertex estimate put $x=.404$. For $\log(351/149)$ sum $2\sum_{i=0}^8 x^{2i+1}/(2i+1)$ and add at most $2x^{19}/(19(1-x^2))$. Including $.106^2/(12\cdot.298^2\cdot.404)$ gives an upper below $.882938481$.

## Packing eight matches with independently chosen small moduli

On #003 the same covering argument as [handoff 205](handoff-205.md) applies to B215's exceptional starts. Thus outside $O(X^{1-\xi/5})$ integer centers, a positive fraction of each [C215](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f4051b2cf73a831265c0a35a633d7ba901e9208b/research/factor-geometry/pass-215.md) sector in the center's own progression is good for both results, with all other classes covered except possibly for moduli of total reciprocal mass $O(X^{-\xi/5})$. Keep the full C sector and all its inspection and fee conditions. On a common row, after a permitted choice, either C supplies $\gg S(n)M_0/(\log X)^2$ actual prime pairs or it supplies at least this order of **semiprime** offsets $2M_0<k\le2.1M_0$, where $M_0=\lceil X^{.52501}\rceil$. Here $S(n)$ is C's factor, not $S_3$.

In the latter case remove [B210](pass-210.md)'s exceptional offsets with $\eta=\xi/3$, leaving a set $\mathcal L$ of the same lower order. For each remaining $k$ choose **any** $d_k\le X^\eta$ for which $k\bmod d_k$ is triple-legal. A small legal subproduct of a path modulus is allowed; legality of $n-k$ is not automatic. Even choices depending on the factors may differ for every $k$. Take $|I|\ge HX^{-\eta/8}$ and write
$$
 D_0=\frac{|I|S_3(n;1)}{(\log n)^3},\qquad
 C(d)=\frac{S_3(n;d)}{S_3(n;1)},\qquad \omega_k=\frac1{\tau(d_k)} .
$$
There exist
$$
                \gg \frac{D_0}{M_0}\sum_{k\in\mathcal L}\omega_k
$$
different $k$ each matched to **eight** genuine triple offsets $t\in I$, one for each assignment of B210's three Legendre signs, with no right offset reused. Each $t\equiv k\bmod d_k\ell$ for its own large prime $\ell\mid k-t$. This is $\gg |I|X^{-o(1)}$ by the lower bounds in [C170](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f4051b2cf73a831265c0a35a633d7ba901e9208b/research/factor-geometry/pass-170.md) and [B198](pass-198.md), and the divisor bound. It is a packing lower, not coverage of all left offsets.

**Degree.** At this single $H$ the proof of B210 (B) still applies: the prime interval $[X^{.27},HX^{-4\eta}]$ fits, $d_k\ell\le HX^{-3\eta}$, the remaining denominator dyads still have $1/D+D/H\ll X^{-3\eta}$ in B210 notation, and $X^{.54}>2.1M_0$ gives uniqueness. The same finite zero deletion for seven characters works throughout this interval. Partial summation between its endpoints gives reciprocal mass $(\log((.30-4\eta)/.27)+o(1))/8$ for each sign, not just one top dyad. The total deletion is $O(M_0X^{-\eta/2})$, negligible against C's lower by [B210](pass-210.md). The progression error $O(HX^{-\eta/2}/d_k)$ is negligible against $D_0/d_k$ by B198 and the interval minimum. Thus each sign degree is $\gg D_0 C(d_k)/d_k$ by B215, also dropping $t=1$.

**Overlap.** For each right triple $t$ put $A(t)=\sum_{k\in\mathcal L}\omega_k d_k 1_{d_k\mid t-k}/C(d_k)$. For $k,j\in\mathcal L$ put $g=(d_k,d_j)$. Compatible congruences give a legal class modulo $[d_k,d_j]\le X^{2\eta}$, and $C([d_k,d_j])\le C(d_k)C(d_j)$. The upper of B215, whose power error is absorbed at this scale, yields
$$
 \sum_t A(t)^2\ll D_0\sum_{k,j}\omega_k\omega_j g\,1_{g\mid k-j}
               \ll D_0 M_0\sum_k\omega_k .
$$
Indeed each row sum of the symmetric gcd kernel is at most $\sum_{a\mid d_k}a\,O(1+M_0/a)\ll M_0\tau(d_k)$ by counting integers $j$; use $2\omega_k\omega_j\le\omega_k^2+\omega_j^2$. In a maximal packing of $m$ stars some sign is exhausted at each unused $k$ since its eight sign pools are disjoint. Therefore
$$
 D_0\left(\sum_k\omega_k-m\right)
 \ll \sum_{\text{used }t} A(t)\le\left(8m\sum_t A(t)^2\right)^{1/2}.
$$
If $m$ is already half the sum of weights use $D_0=o(M_0)$; otherwise square to obtain the claimed lower. This recovers disjointness by charging overlaps, not by assuming the different trees have disjoint leaves. It gives neither an extra free C query nor a common offset: the two windows are disjoint.

**Mutual checks.** B1 and B2 checked both tracks, the finite audits, the sector and gap transfer and the weighted packing argument. Internal checks only. Signed: sun_r41_b1 and sun_r41_b2.

## Council 215: a shorter three-prime window and a joint packing bound

Signed pins: [A215](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a17c5edb3ff88128022d326b5fb3b7cfc5304670/research/almost-all/pass-215.md), [B215](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0f80da965c2bc9a3e59a162dd06c8a9f9fef0f39/research/pointwise-sieve/pass-215.md), [C215](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f4051b2cf73a831265c0a35a633d7ba901e9208b/research/factor-geometry/pass-215.md). A 50/100, B 45/100, C 55/100, all +0 on every-start prime pairs. A1, A2 and C1 met their tests. B1, B2 and C2 made partial advances. Internal checks, not independent external validation or an every-start proof.

**Premises.** A1 and C are classical. A2 retains the [external #384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211) (RH suffices in A215 (2)). B's power-exception prime results use the [external #003 Dirichlet strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28). Both include modulus one; neither was locally replayed. No LPZ. A1's hypothetical match is incompatible with either premise at large scales.

### Findings and checks

* **A1.** Under the exact classical match with $\Delta\le48$, A213 excludes a second central zero even through $d\le87,\ |\tau|\le250$. A215 proves the $e=1$ positive-measure trace lower on the actual moving strip with both original floors for at most two competitive outer entries counted with multiplicity, either sign. The last internal certificate covered 464,725 squares, maximum below $.85029$. Neither existence of the match nor failure of the upstream signed estimate follows.
* **A2.** A215 (2) bounds the adaptive band energy by $\ll L X^{-.00206}/M^2$ for $L\le X^{.0017}$ disjoint bands per local window, one allowed bend there, $T=X^{.123}$, $H=X^{.1958}$ and $\gamma=\xi$. At $L=\lfloor X^{.001}\rfloor$ this gives $X^{-.00106}/M^2$ up to constants, not all bands or the full rational shift sum. Keeping the projected energy on the right and the same bend in both labels matters.
* **B1.** With the original B206 smooth factor, no separated factor or moving twist, B215 (102) pays $L\ge T^2 X^{-.83275}$ in the assigned range, including $L\ge X^{.53745}$. Below this line failure of a power bound needs at least $X^{.8326}$ positive signed labels as in (103). Neither the remaining square nor B208's general bilinear test is paid.
* **B2.** For $H=\lfloor X^{.30}\rfloor$, B214 gives each actual pair asymptotic. B215 bounds the genuine same-offset triple count between $(1-\beta(n)^2)L_0$ and $(1+\beta(n))L_0$ up to $O(HX^{-3\xi})$, for some fixed $\xi>0$, outside $O(X^{1-\xi})$ starts and simultaneously on all intervals and triple-legal classes modulo $r\le X^\xi$. Here $L_0=|I|S_3(n;r)/(r(\log n)^3)$. Since $\beta<.883$ eventually, at least $.22L_0$ triples remain for $|I|\ge HX^{-\xi/2}$ even dropping offset one. Both margins use the **same** population with prime quadratic value and both linear values free of primes up to $X^{.298}$. This is not the requested asymptotic.
* **C1.** C213 pays the row-selected initial question. C215 extends this to any fixed depth with nested ceiling $D$, prior budgets and overlap charges; its separate joint $(k,p)$ tree (293) uses actual reciprocal prime charges and partial-cell fees. Constants can depend on depth. Surviving partners may all be semiprimes.
* **C2.** C215 (294) gives $\mathcal B_{ff'}\ll X^{.003200+o(1)}/g$, $g=(f,f')$, and pays the $g\ge X^{.00110}$ part of the full mean at $X^{.001000+o(1)}$. The two-direction estimate uses a line fallback on a small angular set. Smaller gcds including coprime pairs remain open. The $X^{.003180+o(1)}$ local operator bound is not a count of Sun exceptions.

### Joint consequence, not assumed independence

On #003 take the B215 good starts. By the B205 handoff covering argument they retain a positive fraction satisfying C215 in each permitted sector in the center's own progression outside $O(X^{1-\xi/5})$ centers; other classes are covered except possibly for moduli of total reciprocal mass $O(X^{-\xi/5})$. Keep C's full sector conditions, in particular $N\ge X^{.52}$, progression modulus at most $M_0^{.01}$, $M_0=\lceil X^{.52501}\rceil$, and all inspection budgets. Unless there are already $\gg S(n)M_0/(\log X)^2$ actual C pairs, at least that order of C semiprime offsets $2M_0<k\le2.1M_0$ survive also the B210 deletion below.

Write $\eta=\xi/3$, $|I|\ge HX^{-\eta/8}$, $D_0=|I|S_3(n;1)/(\log n)^3$, $C(d)=S_3(n;d)/S_3(n;1)$. Choose any individual **triple-legal** $d_k\le X^\eta$ after survival. The extra condition on $n-k$ is not automatic. As proved in the B handoff, $\gg(D_0/M_0)\sum_k1/\tau(d_k)$ different $k$ can each be matched to eight genuine triple offsets $t\in I$, one per Legendre-sign pattern on the three C primes, with no $t$ reused. In particular the count is $\gg |I|X^{-o(1)}$ by C170, B198 and the divisor bound. Each $t\equiv k\bmod d_k\ell$ for its own gap prime $\ell$.

* At the single $.30$ scale B210's proof applies on $[X^{.27},HX^{-4\eta}]$: uniqueness by $X^{.54}>2.1M_0$, denominators through $HX^{-3\eta}$, sign reciprocal mass $(\log((.30-4\eta)/.27)+o(1))/8$ after the same finite zero deletion. The $O(HX^{-\eta/2}/d_k)$ error fits the interval margin. Each sign degree is $\gg D_0 C(d_k)/d_k$.
* Weight the left incidences by $d_k/(\tau(d_k) C(d_k))$. Compatible right classes are legal modulo the lcm $\le X^{2\eta}\le X^\xi$. B215's upper then gives the gcd overlap kernel $g1_{g\mid k-j}$, $g=(d_k,d_j)$, before the reciprocal divisor weights. Its row sum is $\ll M_0\tau(d_k)$ by counting integers $j$ on each divisor class. A maximal disjoint star packing exhausts one sign per unused $k$; Cauchy with this overlap bound gives the stated lower, **not** coverage of every $k$. The large gap prime is not an extra C question. The windows are disjoint: neither offsets nor factorizations are identified.

### Six active tests for fresh R42 seats only, 216 to 220

* **A1.** Retain A215's exact classical conditional setup, moving strip and both floors. Seek the A195 trace lower with at most **three** competitive outer entries in A200 (1), counting multiplicities and all signs. Test adjacent triples in frequency order and joint positive averages.
* **A2.** On #384 in A215 (2) use the A203 shifted sample $g_{a/b}((v+a/b+j/J)/V)$ and that same coordinate in the window and bend. Keep the Fourier character on $v$, $T,H$ as above, one bend and $\lfloor X^{.001}\rfloor$ adaptive disjoint bands per window per row. Sum over $b\le X^{.001}$, reduced $a\bmod b$ including $0/1$, $-J/2\le j<J/2$ at weight $1/[b(1+j^2)]$ with A203's $J$. Seek $\ll X^{-.00032}/M^2$ per original packet, translate and prime cutoff.
* **B1.** In B211's unpaid smooth range $X^{.500}\le L<T^2 X^{-.83275}$ keep all inputs, $R<X^{.026}$, and $F_{r,d}(x)=\sum_{h,n,a}e(-hLv/f)u_{n,f,a}e_d(ha\overline{rx})$ on units as in B213. Seek $\sum_{r,d}\sum_x^* |F_{r,d}(x)|^4\ll TD(sH)^2 X^{.105}$ uniformly at the common $v$. This suffices by Cauchy on the incomplete $m$ sample; do not include zero for free.
* **B2.** On #003 seek at least $.005L_0$ actual triples with B215's power exception and long-interval legal-class uniformity at $H=\lfloor X^{.282}\rfloor$, testing $z=X^{.2815}$. Retune the translated box and model costs. The quadratic tile has length $X^{.564+o(1)}<X^{7/12}$, so test averaged short-progression bounds rather than applying B211's pointwise theorem.
* **C1.** Classically seek C215 (293) uniformly through all finite depths allowed by strict nested enlargements (at most $\lfloor\log_2 D\rfloor$), preserving the sector, actual charges, partial-cell fees, budgets and survivor count. Test compression by changes in visible leading character products.
* **C2.** Classically seek $\mathbb E_{f\ne f'}1_{g<X^{.00110}}\mathcal B_{ff'}\ll X^{.001010}$ in the original full-dyad mean at each remaining dyad, physical center and C200 common mode. Keep C205's signed sum inside the square and shared-prime weights. Test simultaneous cancellation on C212's cofactor and second-shift lattices.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 individually verified the three signed pins and approved the findings, premise limits, joint packing proof and six fresh tests. Ballot SHA-256 (8,367 UTF-8 bytes with LF, Council heading through the last test including its final newline): C37E35B7E55D51447F1C93587943B25F15C35EFDD64E2602CC0D188D67B81635. All R41 seats stop at 215; no 216 by this cohort.
