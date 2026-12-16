# C320: A signed interior factor test and the remaining true angular correlations

**R55 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [C319](pass-319.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. For named use take only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. Final numbered pass of this block, not a council.

The sections use independent notation. C1 keeps [C311](pass-311.md)'s original upper marks and normalization; C2 keeps [C310](pass-310.md)'s prime tuples and rational masks.

## C1. A sufficient interior comparison from 527 signed divisor moments

Return to [C314](pass-314.md)'s midpoint with [C317](pass-317.md)'s unimodal seed, **not** the shifted test (468). Keep every original upper mark, including composite $P$, on the exact following sublist $\mathcal I$:
* $P^-(N)>X^\alpha$, $\alpha=.000080625$, $N=P Q/q$ squarefree and $(N,qn(n+1))=1$;
* $3\le h=\omega(N)\le399$; if $h\ge5$ require also $P^-(N)\le X^{.34663}$.

For each mark use **all** divisors $d\mid N$ with $v=\log_X d\le.501$, including one, counted with $\mu(d)$. In $[0,.499)$ keep the two signed moments of $1,v$. Partition $[.499,.501]$ into 25 equal intervals, left closed and right open except for the final endpoint; on each with center $c$ keep the 21 signed moments of $(v-c)^j$, $0\le j\le20$. Thus the data are $2+25\cdot21=527$ real sums, retaining every occurrence. With $w=w_{1/2}$ form $p(v)=1-2v$ in the first range and the degree-20 Taylor polynomial of **$w$** at $c$ on each subsequent interval. Put
\[
 D_{527}=-\kappa L\sum_{\mathcal I}\sum_{d\mid N:\,v\le.501}\mu(d)p(v).
 \qquad N_+\le D_{527}+.000036 B\quad\text{eventually}.               \tag{478}
\]
These are sums **on the filtered arithmetic row**. The number 527 bounds the different aggregate statistics, not the work to obtain them, the possible starts, or the size of their cancellation.

**Error control without a $2^{399}$ mesh loss.** The total count of mark-divisor occurrences through $X^{.501}$ on the rough list is eventually $\le 8\cdot10^{14} B/(\kappa L)$. Indeed replay [C316](pass-316.md)'s square at radius $X^{.004}$ off $q,d$. There are no small indices of $d$ to delete, and a repeated $q$ has conditional factor $1/q$. The sum of $v_d$ is at most $\prod_{X^\alpha<\ell\le X^{.501}}(1+v_\ell)\le 2(.501/\alpha)^2<8\cdot10^7$ eventually by the same #384 prime estimate. The other factor in $\kappa L/B$ units is at most $\kappa\cdot1.1\cdot.1\cdot.1\cdot50/(7\cdot10^{-8})<9\cdot10^6$, and the rounding exponent is $.011+.501+.008=.520$.

Thus $J=\kappa L+O(1)$ and $\theta=1/2+O(1/L)$ may be frozen at $o(B)$ cost, since the smoother has bounded derivatives and vanishes for $v>.501$ eventually. Below $.499$ its frozen form is exactly linear. Also $w''=2\psi$; differentiating nineteen different uniform factors of $\psi$ costs total variation $30000$ each, while the last density has sup $15000$ and the seed unit mass. Therefore $\|w^{(21)}\|_\infty\le30000^{20}$. The per-term remainder is at most
$1.2^{21}/(30000\cdot21!)<3.01\cdot10^{-23}$
because $|v-c|\le.00004$. The aggregate error is below $2.5\cdot10^{-8}B$ before the vanishing returns.

**Final ledger.** The signed cutoff (466) costs $10^{-20}B$; the squarefree and exceptional returns in [C310](pass-310.md) cost $o(B)$ at fixed $\alpha$. The high arity (470) costs $<.000001B$. The omitted high least-prime endpoint [C319 (476)](pass-319.md) costs $<.000034B$ **only for an upper**. This proves (478), retaining the favorable three- and four-factor terms and both signs in (474) exactly before compression. No second use of a moment or endpoint price is made.

The first sufficient **unproved** inequality is $D_{527}\le.25090B$. It would give $E_+=N_+-K_+<.157689B$ since $K_+>.093247B$, enough for the original $.15776B$ test. Add the core below $.097B$ and lower exterior below $.09222B$ only at that stage. Keep $\Delta_{n,+}$ in the original (442) and the flat $R_1-T_1^+$ in (403) once each. The separate $.72B$ complement is unpaid. Short-divisor distribution without the exact mask $\mathcal I$ does not supply the new inequality; (460) on all sites cannot be substituted.

## C2. Keep the high angular alignments with their actual signs

Use [C313](pass-313.md)'s centered packet integrals, [C316 (471)](pass-316.md)'s $\lambda_\alpha$, $K_D$ and strip, and [C319 (477)](pass-319.md)'s true $I_{ib}(v)$ with its height cut. Do not apply the optional projections at the same time. Let $\mathcal R_>$ be the actual signed sum
$\Re\sum_{\alpha\in\mathcal A_*} w_p\sum_{|j-k|>X^{.00010}}Y^c_{\alpha,j}\overline{Y^c_{\alpha,k}}$.
On each dyad $\mathcal V$ of (477) use its $\gamma,u,r$ and set to zero the following entries of $I$, leaving $I^\dagger$:
* All entries on $b$ with $\mathcal E_b\le X^{.52485+u}$, and on any further $X^{.05984+u}$ right labels.
* Every entry with $|I_{ib}(v)|^2\le X^{.46485+u-\gamma}$.
* For each $b$, any additional measurable set of $(i,v)$ of counting times Lebesgue measure at most $X^{.52485+u-r}$.

In the exact character synthesis put
\[
 W^\dagger_\alpha(v)=
 -\frac q{(q-1)^2}\sum_{\xi\ne1\bmod q}\overline{\xi(c)}
              \sum_{\chi\ne1\bmod p}\gamma_\chi(a) I^\dagger_{(p,\chi),(q,\xi)}(v)
\]
using [C302](pass-302.md)'s Gauss coefficients. Only the entries are deleted, not the signed coefficients, the original rational labels or the spike tests. At the stated exponent the common test (459) is equivalent to
\[
 \mathcal R_>+
 \frac hX\sum_{\mathcal V}\int_{\mathcal V}
 K_D(hv/X)\sum_{\alpha\in\mathcal A_*}w_p
             |\lambda_\alpha W^\dagger_\alpha(v)|^2\,dv
                       \ \stackrel{?}{\le}\ X^{.03477+o(1)} .          \tag{479}
\]
The sum is over a partition of the strip in $v$; real signs of $K_D$ and of the far interactions are retained.

**Mixed deletion check.** Each of the three deletions costs at most $X^{.58485+u+o(1)}$ in summed integrated squared entries. For the first use $S^2$ right labels and $.05984+.52501=.58485$ for the adaptive part by (477). For the second there are at most $S^4$ ordered character pairs and length $O(X^\gamma)$; for the third use the cap $X^{r+o(1)}$ and $S^2$ labels. Keeping both character transforms through Cauchy, the squared return in the **absolute** kernel norm costs
$-.49026-.060+.00010-u+.58485+u=.03469$.
Here $h=\lfloor X^{.50974}\rfloor$, $S=X^{.030}$, and the two nonprincipal transforms each give $O(1/S)$ by (477); enlarging the nonnegative squares absorbs the fixed $\lambda$ bound and label mask. The full absolute kernel norm squared costs $.03485$ by (477) using $S^2 X^{.52501+o(1)}$ instead. Hence all mixed terms fit $(.03469+.03485)/2=.03477$, even after summing logarithmically many dyads. This is why the thresholds are smaller than in the necessary test of C319.

**Independent return.** The compensated interpolation of (461) costs $.52501-224(.00226)=.01877$ in squared norm; the centered frame includes the zero with weight $O(1/S)$ and the original zero exchange at the center costs $X^{o(1)}$. The retained diagonal costs $.03475$, hence the entire near-degree $X^{.00002}$ costs $.03477$. On the first annulus (471) restores the unweighted packet phase inside the original masks and returns the strip up to $.03477$; (473)'s height deletion has integrated squared cost $.03459$ before the $.00010$ kernel price. These checks give (479). The alternative (467), (469) and (475) are not extra credits. The direct upper on the first annulus is still $.03485$, short by $.00008$ in exponent, even before $\mathcal R_>$.

Separately, [C312 (463)](pass-312.md) gives $.52501-4(.11901)=.04897$ for the compensated two-term error on genuine bad roots when $J>X^{.02495}$. The same-root short and diagonal costs including $J$ are $.04989$; the remaining coherent upper $.04990$ is only sufficient for the bad norm. For smaller $J$ use the original triangle. The marked-coprime (449) keeps its own $.03994$ squared target and $.04997$ selector; no transfers. Keep [C310](pass-310.md)'s original whole-square return, physical window, means, both weights, factorial and endpoints on the one cube box. No individual start or all-shifts conclusion follows.

## Direct receipts and stop

Both seats independently checked all nine approved additions from [Council 310](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/a4855601b6fa225a839b8046a4740ee75fd15778) through [C319](pass-319.md), nine ahead and zero behind, 62,649 UTF-8 bytes and 505 added LF lines. Each has its sole direct predecessor and only its own file; pinned and live copies matched. Remote checks only. The paused XR022 head stayed unchanged. C320's receipt follows publication; stop after both readbacks pending separate Council 320 authorization. No 321.

| Pass | Commit | Git blob | Bytes |
| --- | --- | --- | ---: |
| 311 | `4435bdcd760c0a81c927706ab0cb6fb7b8e3e1c1` | `ee2e45c54b6cca2375cf4c6d9b426115f9eecef4` | 7458 |
| 312 | `d877cb2e02d6b40077513cb04fdd44651acc9722` | `017e723012c928b01e0cde04ba05580947bc8cb5` | 6234 |
| 313 | `9e95fdbe492cf26873f09cc0909252d022511e92` | `a5cfbde278b9581afeae1d90c4f17dd47caf261d` | 7273 |
| 314 | `7585b3347d9f9efb2a95b560f8ce05d81ed265f0` | `88ce8d9575853e1e33969f50d4a04d7cb29c411e` | 6655 |
| 315 | `aef15240ea913baf9117558655191175e2af1350` | `0cbf0e8ce7be945d0edb723342613a278355c89f` | 7580 |
| 316 | `031b32969f592dfc5e8d9328f400229f9d016073` | `b943f5b27334bf05d38db527a56ff9656c446ecc` | 6783 |
| 317 | `9785b518ee6711249325677140bafbe773260def` | `360f07b2babfd4ec9a7a84650ce7a45ef7b8cc81` | 7198 |
| 318 | `a8fbd3d9c04beb7bb588768d85acb1c78de43061` | `d3fb84795c83139fc10b7b1d808ca1715977822f` | 6965 |
| 319 | `865053d1955685984eb692cadb7cc3e5bf92da3b` | `39601378078711a265d9bd3f40afb893d1a06f9e` | 6503 |

**Mutual checks.** C2 checked the exact false-mark support, occurrence square, Taylor constants, one-sided endpoint and signed budget in (478). C1 checked both character normalizations, integrated and mixed deletion costs, original masks and far return in (479). No transfer or shared credit. Signed: sun_r55_c1 and sun_r55_c2.
