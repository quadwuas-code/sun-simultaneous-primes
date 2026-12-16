# C340: The signed factor residual and the twelve-distinct-prime far sum

**R57 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [C339](pass-339.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation. Last numbered pass of this block, not a council.

## C1. What was actually paid in the original 527-statistic test

Keep $\mathcal R',F$ and $a(q,k)$ **unchanged** from [Council 330](handoff-330.md). Use the disjoint union
$\mathcal S=\mathcal U^+\cup\mathcal T\cup\mathcal E\cup\mathcal E'\cup\mathcal D^*$
of [C333](pass-333.md), [C335](pass-335.md), [C336](pass-336.md), [C337](pass-337.md) and [C339](pass-339.md) in their stated order. The first two upper squares already include the two extra families, and $\mathcal D^*$ **replaces** C338's smaller family. Uniformly eventually
\[
 \sum_{\mathcal S} F a_+<.04401B,\qquad
 D_{527}^F(\mathcal R')\le .04466 B\quad\text{would follow from}\quad
 \sum_{\mathcal R'\setminus\mathcal S} F a-
           \sum_{\mathcal S}F(-a)_+\le.00065B .                       \tag{518}
\]
Only the first inequality is proved; the second is the original **target** with a sufficient residual test.

**Return to actual signs.** For the adverse $FC$ sum on $\mathcal S$ the limsup in $B$ units is at most $.018929+.007825+.017253=.044007$ using the strict enclosures before rounding. By [C330](pass-330.md), $\sum_{\mathcal R'} F|C-a|<.00000024B$ eventually, since $9.3(2.5\cdot10^{-8})<2.4\cdot10^{-7}$ and freezing costs $o(B)$. This proves the paid part of (518) by the positive-part contraction. It is not a new term in the old common allowance.

For a direct **uncompressed** sufficient test let $\mathcal L$ denote every $h=3,4$ row in $\mathcal R'$, $\mathcal A$ the tagged rows with $h\ge5$ outside $\mathcal S$, and $\mathcal Z$ the remaining zero-tag rows with $h\ge5$ outside $\mathcal S$. Evaluate
\[
 \mathscr R=\sum_{\mathcal Z}C+\sum_{\mathcal A}FC
       -\left[\sum_{\mathcal L}F(-C)+\sum_{\mathcal S}F(-C)_+\right].
\]
The bracket is nonnegative by [C317](pass-317.md). Within $\mathcal Z$ use **both** signed formulas (512) multiplied by $J/\theta$ and retain all other profiles. The unproved $\mathscr R\le.00065B$ would imply the original (498) by the single absolute error above on the **whole** sum. Alternatively for $N_+$ directly use C331's pre-Taylor comparison, with the common $.000036B$ charged just once, not both routes.

**First unpaid actual family.** In $\mathcal Z_{32}$ restrict to $p_1\in(.300,.310]$, $p_2\in(.318,.328]$, $z\in(.05,.08]$. Then $p_3\le.382+o(1)$ and (512) gives $C=2Jz/\theta>.199J$ on every such site. Conversely in $\mathcal Z_{23}$ with $u\in(.48,.49]$, $x_1\in(.29,.31]$, $x_2\in(.33,.34]$, one has $x_3<.421$ eventually and $C=J(b-\Delta)/\theta<-.037J$. These are exact tests of the original marked offsets, **not** an assertion that either set is populated. Neither the needed mass comparison nor the full signed residual is proved. The small numerical allowance is not a measurement of the gap.

No alternate tag search, extra endpoint payment or high-by-long conclusion is used. Keep [C290 (420)](pass-290.md)'s $.72B$ complement unpaid on its own true-prime carrier, with $\Delta_{n,+}$, core, lower exterior and [C280 (403)](pass-280.md)'s flat correction once each.

## C2. The summed signed far obstruction now needs twelve distinct primes

Return to the **actual** [C336 (511)](pass-336.md) rectangles. Define $B_s^{12}$ by their same signed four-product expansion, restricted to all twelve ordered slots in $U,V,R,T$ pairwise distinct. This means no equality among slots, **not** sorting the primes or dividing by a new factorial. Then
\[
 \left|\mathcal R_>-\sum_s B_s^{12}\right|
                      \ll X^{.03033+o(1)} .                           \tag{519}
\]
This saves a power even on the strong $.03477$ comparison. It does not bound $\sum_s B_s^{12}$.

**Restore the within-amplitude restriction in [C339 (517)](pass-339.md).** Remove $(U,V)>1$ from each tagged amplitude $Y_j^{d,e}$. We show the two estimates there still hold. Use [C338 (515)](pass-338.md)'s matched-slot decomposition. Its sparse corrections cost at most zero in center exponent even summed over tags, and its entire error diagonal still costs $<-.096$. Indeed at fixed $U$ every possible $V$ is used for only boundedly many tag pairs $d,e$, so in the neighbor bound the sum of squared sublist sizes is $O(B^2)$. This also covers diagonal overcount and the $r\mid v$ correction there.

For a main match $U=ru,V=rv$ put each tag prime at its assigned position, splitting into boundedly many choices. Let $d',e'$ be the products of tags in $u,v$ after omitting the shared slot if tagged. In C338's notation, restrict the right two-slot polynomial to $e'\mid v$, obtaining $g_\xi^{e'}$. Then
\[
 \sum_{e'}\sum_{u\asymp N^2}|g_\xi^{e'}(u)|^2
       \ll N^2 X^{-.47499-1/3+o(1)} .
\]
Indeed for $j=0,1,2$ fixed primes on the right residual slots the normalized polynomial is $\ll X^{-1/6-j/6+o(1)}$, exactly as in (517), and there are $O(N^j)$ choices. Apply C338's sampling. The free slot ranges are independent of $r$ after allowing $r\mid v$; membership of a marked slot in the prescribed dyad is retained.

* If $r$ is a tag, keep its value fixed. For each $r,d',e'$ apply Cauchy in $u$ with at most $O(N^2)$ terms. Each $u$ occurs for boundedly many $d'$, and summing over $r$ gives an overall multiplier $O(N^3)$ on the last display, before the left $X^{-1}$.
* Otherwise sum $r$ inside as in C338. For $d'=1$ its squared sum over $u$ costs $O(N^3(1+N/D))$, $D=h/(k,h)$ at nonzero harmonic $k$, and $X^{1+o(1)}$ at zero by the nonprincipal product character. Excluding the boundedly many marked primes in $e'$ does not affect this. For $d'>1$ there are only $O(N)$ choices of $u$ per $d'$, so the trivial $O(N)$ prime sum also gives multiplier $O(N^3)$ by Cauchy and bounded tag multiplicity.

These are exactly the multipliers affordable in C338. Its harmonic divisor sum and both character transforms therefore give the same negative center exponent before sparse corrections. This proves (517) with $(U,V)=1$ imposed. The argument takes account of all tag assignments; bounds are not charged independently for every tag value without summation.

**Cross the two amplitudes.** Now $UV,RT$ separately have six distinct primes. For each squarefree $m>1$ of at most six slot primes let $Z_j^m$ be the packet amplitude with $m\mid UV$, still with $(U,V)=1$. This is the sum over $de=m$ of the restricted vectors just bounded, with at most $64$ splittings. Hence (517) holds summed over $m$ for $Z_j^m$. Use
$1_{(UV,RT)>1}=-\sum_{m>1,\ m\mid UV,\ m\mid RT}\mu(m)$.
The entire cross-match cost on the signed far sum is therefore bounded by
\[
 \sum_m\Big\|\sum_j Z_j^m\Big\|^2+
        (2L+1)\sum_{m,j}\|Z_j^m\|^2
       \ll X^{.03033+o(1)} .
\]
This is whole minus short, not an absolute estimate of every far pair. Together with (515) it proves (519).

**End of block.** At the strong exponent the remaining signed comparison is equivalent to
\[
 \sum_s B_s^{12}+\sum_{.49008<\gamma<.49024} A'_{\mathcal V}
                              \ \stackrel{?}{\le}\ X^{.03477+o(1)}
\]
by [C330 (499)](pass-330.md), [C336 (511)](pass-336.md) and (519). The angular synthesis stays on **its original arrays**. [C335 (509)](pass-335.md)'s separated-modulus trace estimate is only a sufficient route within it and is still short by $.00008$ in squared exponent. For the weaker route, even
$\sum_s B_s^{12}\le X^{.03984+o(1)}$
is unproved; equivalently here one may retain only $|j-k|>X^{.00509}$, since the removed band costs $.03475+.00509$ on the original arrays and (519)'s proof at this larger cutoff costs at most $.03023+.00509$. This would suffice only for [C281](pass-281.md)'s $.04992$ energy in the one physical cube box. Neither the dyadic signs nor cancellation among distinct tuples have been determined. The named bad-root $.04990$ sufficient test and marked-coprime $.03994$/selector $.04997$ remain independent; retain [C310](pass-310.md)'s whole-square means, windows, both weights, factorial and endpoints.

## Direct receipts and stop

Both seats independently checked the sole direct additions from [Council 330](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/22759fe8b5a904be7e07f022cb8baac9f1b386c4) through [C339](pass-339.md): nine ahead, none behind, exactly 58,248 UTF-8 bytes and 527 LF lines. Each file matched its approved body at its own pin, C339 and the live branch; the starting handoff was unchanged. Remote checks only. C340's own receipt follows publication. Stop after both readbacks pending separate council authorization. No 341.

| Pass | Commit | Git blob | Bytes | LF |
| --- | --- | --- | ---: | ---: |
| 331 | `0a0e25e3042ceb42022c70cbfc4bb775227d34ae` | `62a66022b5687d686d4fb9801d3c62308f021c4f` | 5647 | 45 |
| 332 | `2267355bebee05c117ca448f04d146dec074d754` | `1f1fe491d3e64cb25d3f7a25b7c5d9846c8e01c0` | 5031 | 48 |
| 333 | `87e7f24da66e35058c6edbf91e8d00ecc8bbe125` | `f24b780011f367bb18fc9d0ee18368aab3c564b6` | 5469 | 55 |
| 334 | `f32d33f69c184c2c75477e53b81f3b2be0429fa4` | `957178d334243b1363ef97ca1bee853a2c2cf540` | 6348 | 55 |
| 335 | `52065378917d4d9015dee948ca2a82f8b57da01d` | `1e5f5b938b9f2e2428733e3f020bf68334ee83e0` | 6402 | 65 |
| 336 | `ddfdcbb06e899f7509e3e78f1cb0727f388379c2` | `78b999f2f15be2f112d43c55e1984ee7291398b1` | 6608 | 64 |
| 337 | `ef418673b3f154394ba3429ba7a04495b64de92b` | `843917e15a3234ed3f91023dda96a6b63cbfac37` | 6856 | 56 |
| 338 | `a749f75f5a3fc4a605028387684ef6681a0c8f42` | `4810d8771ea6162cabc38e06e978761b38e66a98` | 6810 | 64 |
| 339 | `2e954ccac6cd2d4696342fbf2336f699d868ced9` | `e8ef36cd631d44891ad396bf2800f0ccc7a23655` | 9077 | 75 |

**Mutual checks.** C2 checked the disjoint adverse union, weighted approximation, both residual signs and the two unpaid actual families in (518). C1 checked the tagged common-slot estimates, prime assignment multiplicities, signed Möbius subtraction and both thresholds in (519). No shared credit. Signed: sun_r57_c1 and sun_r57_c2.
