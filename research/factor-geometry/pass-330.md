# C330: Weighted divisor moments and a sparse signed far-packet certificate

**R56 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [C329](pass-329.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation. Last numbered pass of the block, not a council.

## C1. Replay the signed comparison with only 527 weighted statistics left

Keep [C329 (496)](pass-329.md)'s **specific** size-dependent $F$ and $\mathcal R'$. Define $D_{527}^F$ by [C320 (478)](pass-320.md)'s same 527 sums, multiplying **each** marked divisor occurrence by the site's $F$, including the divisor one. Then uniformly eventually
\[
 N_+\le D_{527}^F(\mathcal R')+(.206239+.000036)B .
 \qquad D_{527}^F(\mathcal R')\ \stackrel{?}{\le}\ .04466 B .          \tag{498}
\]
This is one new sufficient test, not $527$ upper bounds or a count of independent samples.

**Weighted occurrence check.** A worst-case bound for $F$ loses the old tolerance. Instead in the positive occurrence majorant drop the nonpositive singleton coefficients; keep $1+2\sum_{p<p'}w_p w_{p'}1_{pp'\mid N}$ with primes in the actual tag range, since the two side weights agree. In C320's upper square through $X^\alpha$ at radius $X^{.004}$ off $q,d$, force the additional pair before completion. It is above the small cutoff. Its two indices cost rounding exponent at most
$.011+.501+2\beta+.008=.523984375<.52501$.
For each fixed pair, split $d=e d'$ with $e\mid pp'$ and $(d',pp')=1$. Thus the sum of the densities $v_{[d,pp']}$ is bounded by $4v_pv_{p'}$ times the old divisor-density upper: only four choices of $e$, and dropping the smaller upper limit on $d'$ is safe. As before $d$ is squarefree and rough; the original $q$ stays separate. No density is paid twice for a shared prime.

Put $\delta=.010/512$. By #384 as in [C324](pass-324.md),
\[
 \sum_p v_p w_p\le\frac2{270}
  [30\log(\beta/\alpha)+(\beta-\alpha)/\delta]+o(1)<1.44 .
\]
Hence the $8\cdot10^{14} B/(\kappa L)$ occurrence bound of (478) increases by a factor at most $1+4(1.44)^2<9.3$. Its Taylor error now costs $<9.3(2.5\cdot10^{-8})B$, and the same $J,\theta$ freezing costs $o(B)$. This **replaces** the unweighted Taylor return. The signed cutoff, arity, exceptional and high least-prime payments still occur **before** (490)'s reweighting and are not multiplied by $F$. They still fit $.000036B$ including the new Taylor error.

**End of block.** The price $.206239B$ includes (496)'s transfer once. The proposed bound in (498) would give $N_+\le.250935B$ and $E_+<.157688B$ using $K_+>.093247B$. It has not been proved. The original [C321](pass-321.md) wedge at $.0395B$ is paid but the separate unweighted residual at $.21140B$ is not. No profile prices from the alternative transfers can be added. Keep the original core, lower exterior, $\Delta_{n,+}$ and flat correction in their own places, and the separate $.72B$ complement open. In particular on the zero-tag sites $F=1$; no bound there follows merely from the tag identities.

## C2. A sparse signed certificate for the untouched far term

Keep [C320 (479)](pass-320.md)'s true far sum on $|j-k|>X^{.00010}$. Put $y_j=(\sqrt{w_p}Y^c_{\alpha,j})_{\alpha\in\mathcal A_*}$ and $D=\sum_j\|y_j\|^2\ll X^{.03475+o(1)}$ by [C313](pass-313.md). Use one common coloring of the packet indices for all labels. For $Q$ the largest power of two not exceeding $X^{.00004}$, give each packet one of $Q$ colors with four-wise independent uniform colors. Concretely, inject the indices into a binary field of size at least their number and $Q$, evaluate every polynomial of degree at most three with uniform coefficients, then take $\log_2 Q$ fixed basis bits of each value. Independence follows by Vandermonde interpolation. Count colorings with the multiplicity of their coefficient choices.

Let $\mathcal E$ be the unordered far packet pairs and $\mathcal E_c$ those of equal color. Retain colorings with $|\mathcal E_c|\le8|\mathcal E|/Q$, a test independent of all prime data. Define
\[
 R_*=\operatorname{median}_{c\ {\rm retained}}\,
       2Q\sum_{\{j,k\}\in\mathcal E_c}\Re\langle y_j,y_k\rangle .
\]
Then $|R_*-\mathcal R_>|\ll X^{.03477+o(1)}$. Indeed the unrestricted estimator has mean $\mathcal R_>$ and variance at most
\[
 4Q\sum_{\{j,k\}\in\mathcal E}|\langle y_j,y_k\rangle|^2
 \le 2QD^2 .
\]
Distinct pair indicators have zero covariance, also for one shared endpoint. Markov excludes at most $1/8$ of the colorings by size; Chebyshev loses at most $1/8$ outside error $4\sqrt Q D$. This proves the median claim, including the trivial zero case. It does not choose the most favorable coloring, assert sign cancellation, or promise that computing the whole median is cheaper.

**Single remaining comparison.** Write $A'_{\mathcal V}$ for [C329 (497)](pass-329.md)'s actual masked synthesis returned through the two original character transforms, $\lambda_\alpha$, rational weights, signed kernel and Jacobian of (479). By [C328](pass-328.md)'s absorption and the median bound the common test is equivalent at its exponent to
\[
 R_*+\sum_{.49008<\gamma<.49024} A'_{\mathcal V}
                        \ \stackrel{?}{\le}\ X^{.03477+o(1)} .         \tag{499}
\]
A sufficient route is a one-sided far price at that exponent and summed integrated squared entries in (497) at $.58477+u$ per dyad: the conversion costs $-.55016-u$. Neither estimate has been proved. For a **weaker** route, even $R_*\le X^{.03984+o(1)}$ alone would imply $U\ll X^{.03984+o(1)}$ by C320's original $.03485$ annular bound. The off-diagonal operator then costs $.01992$ by [C281](pass-281.md), sufficient for its $.04992$ physical energy on the one box, not the stronger common price.

The fixed-length linked zero mode in [C325](pass-325.md) is still unpaid. Keep the independent named bad-root $.04990$ test (sufficient only), marked-coprime $.03994$ and $.04997$ selector, whole-square mean and endpoint returns, $P\in n+V$, $2/3!$ and both $1,\rho$ exactly as in [C310](pass-310.md). No estimate here settles a prescribed start.

## Direct receipts and stop

Both seats independently checked [Council 320](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/6060bace44b0f26452090fe90558b6a01fb75b41) through [C329](pass-329.md): nine ahead, zero behind, each sole direct child adding only its own approved LF file. The nine files total 57,432 UTF-8 bytes and 483 added lines. Own pins, C329 pin and live copies matched, including an unchanged starting handoff. Remote checks only. C330's own receipt follows publication. Stop after both readbacks pending separate Council 330 authorization. No 331.

| Pass | Commit | Git blob | Bytes |
| --- | --- | --- | ---: |
| 321 | `5186e868aaad59b73a6b9d3e477c3a7e4777d944` | `4b7ab9ed20b1da109e1eaa2e49add7fdde92adad` | 6561 |
| 322 | `ad3c4293dc2263e4110bf7a425e747118fb5b0e8` | `2f5e3034373a101293ab52356fd9a911f1b92191` | 5818 |
| 323 | `bfc692ad1a60e63e063cda80c9d7521c0c5f722f` | `07b29d9be0e1bb3f4a8668f454435e1918629a61` | 6914 |
| 324 | `b400f3255939dec9ebe38eeac538f00d17e757c0` | `7b6ba84fcb20ee1470d62ff562186af9d0168e16` | 6863 |
| 325 | `9f937b8fa2e89f2f83940123302c43620d254d38` | `a42bf195af1d44deaf77fd14f74852164c1f33bc` | 6448 |
| 326 | `5dfd53b344ee6a0c0da5e4692633b53befb633af` | `e2be8d976cdee42ef7b484f3f40ee38c282d8803` | 6055 |
| 327 | `2303bacb4d47e03701646fed4dcd21f525cfac40` | `153d8f1d073d2110da0e6335c5951ee6679bce35` | 5753 |
| 328 | `b525eec074427030d860b56442f819e09ec14a0c` | `0124724d529995e899a2cf5b3b19d648329e83bf` | 6749 |
| 329 | `c8acf8548ca8490c23ac0eb68f361998d9e92b49` | `fd11f55ef07a4860fac3415787d0ed64dfc43952` | 6271 |

**Mutual checks.** C2 checked the forced-pair overlap, occurrence factor, rounding and weighted Taylor ledger in (498). C1 checked the coloring covariance, median thresholds, signed angular conversion, alternative weaker energy implication and far-sum return in (499). No shared credit. Signed: sun_r56_c1 and sun_r56_c2.
