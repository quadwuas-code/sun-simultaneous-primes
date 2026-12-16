# Factor geometry after 185: every small class and the remaining short-slot region

**R35 Persistent. C181-185 each 55/100 (+0) on every-start prime pairs.** Both seats contributed original work and checked each pass. All new C estimates are classical. C1 met its [Council 180](handoff-180.md) assignment at 183 and strengthened it. C2 reaches part of the assigned smooth box and an additional transformed subset, not all of it. No claim of an all-start proof or local formal verification.

| Pass | Signed commit | C1 / C2 |
|---|---|---|
| [C181](pass-181.md) | 62b039e781e0e49be26a16e2283708b5057fbb7c | A geometric-mean level for two masks and a character correction / absolute bin width. |
| [C182](pass-182.md) | 8b4d13a10392780adefa6476fb24d87da043e1d1 | An untapered level within each class / mean-square shifted Fourier coefficients. |
| [C183](pass-183.md) | 28b496820c300c97aa7a0db78893d66e818e281d | Every occupied arc, two-factor floor $.134$ / pointwise Kloosterman correlations and a first moment on the fold. |
| [C184](pass-184.md) | dc7ed47503ba374f21c335d92f7a7da3e246483f | Matching at each composite exceptional divisor; Burgess on the progression / unequal lattice periods and an asymmetric full-cutoff region. |
| [C185](pass-185.md) | e713f5724b567057c4f6437ba049328df4ab8d39 | A finite last-kernel check and wider classes / a transformed divisor at all assigned scales. |

## C1. What can be required on the same starts

Let $M=\lceil X^{.52501}\rceil$, $L=\log X$, $K=L^{.49}$, $S(n)=S_{K^{3/2}}(n)$ as in [C170](pass-170.md). Write $H_{i,b}(n)$ for the number of $2M<k\le2.1M$ with $P=n+k$ prime and $Q=n+k^2$ squarefree with **at most** $i$ factors and **every** factor $\ge M^b$. Use any interval of $N\ge X^{.52}$ starts in $(X,2X]$, one class $a\bmod r$, and the set $E$ of its actual starts passing up to $\lfloor .01K/\log L\rfloor$ circle-arc tests $\theta_j n\bmod1\in I_j$ with arbitrary slopes. Classically [C185 (233)](pass-185.md) gives
$$
    \min(H_{2,b_2},H_{3,b_3})\gg S(n) M/L^2
          \quad\text{on a fixed positive fraction of }E
$$
under any of the following conditions:

| Period | Classes | Minimum occupancy | $b_2,b_3$ |
|---|---|---|---|
| $r\le M^{.01}$ | every | $(N/r)e^{-.38K}$ | $.215,.49$ |
| $r\le M^{.056}$ | every | $(N/r)e^{-.38K}$ | $.134,.466$ |
| $r\le M^{.056}$ | all but $O(r e^{-.20K})$, independently of slopes and arcs | $(N/r)e^{-.18K}$ | $.134,.49$ |

Thus on the original assignment the least-factor floor for the two-factor count has risen from $M^{.027}$ to $M^{.215}$. These are **not** nested counts; their offsets can differ. Neither a particular start nor a prime $Q$ is forced. Do not infer a lower density in an unpopulated arc, or that an arbitrary sparse exceptional family has been resolved.

### Details needed to reuse the estimates

* Keep only the actual central prime columns satisfying $(a+(P-a)^2,r)=1$ in [C181](pass-181.md). Use the precise presieve mass with mask $1_E/S$. The arbitrary two-mask bound is for separate start and column masks shared over the moduli, not cellwise choices. It yields a three-factor lower even on an arbitrary sufficiently large deficient set; [C184](pass-184.md) uses Burgess on the **index** of the progression to handle a large row and small column denominator. The remaining geometric-mean obstacle is $2D<1+\lambda$ for $J\ge M^\lambda$ progression rows. At $\lambda=.9344$ one can take $D=.967$, but not the $D=.99015$ used with floor $.49$.
* For the two-factor lower use the stronger **linear-phase** estimate. The isolated numerator in each reduced denominator dyad costs only $MJ e^{(-1+o(1))K}$ by harmonic summation on its multiples [C182](pass-182.md). In C184 the factor $e$ chosen before Cauchy need not be prime. Only the primes of the actual exceptional divisor of the gcd require the sign matching of [C179 (221b)](pass-179.md). The other frequencies must still be charged. Keep $P^+(d)\le M^{Z_1}$ and at most one factor above $M^{Y/3}$ in (231); the latter restriction holds automatically for the actual Greaves errors, not arbitrary moduli.
* The last kernel in C185 has only $i=2$ surviving when $v=.194$, because its integration variable is at most $1/(i+2)$. This and the exact support check are needed for the stronger floor. C183's lower $M^{.134}$ already suffices for the original assignment.
* In any transfer to signed reflected buckets the extra sign restrictions must be priced on the **new** roughness thresholds, and any deletions for that sign estimate must be accounted for separately. The every-class statement is about the two counts, not their signs, and does not price a signed prime comparator.

**A test for the next cohort, not an estimate.** For an attempted $.25$ two-factor floor on the first line, candidate parameters $Y=1.13$, $v=.222$, $U=.774$ give $Yv=.25086$, $Y(v+2U)=2.0001$. But the present divisor test fails even on the permitted shape with marked prime exponent $.390$ and two further prime exponents $.369,.369$: each Selberg radius exponent is $.370$, yet $\delta=1.128$ in (231) needs a shared divisor exponent in $[.8467,.97995]$ and the largest proper divisor has exponent $.759$. This identifies an unpaid support region, not a lower bound on its error.

## C2. Where the whole smooth triple estimate applies

Use [C166 (196)](pass-166.md)'s sharp $V$, $CUTZ\asymp X$, arbitrary cofactor and denominator masks, $X^{.0249}\le S\le X^{.030}$ and the original three smooth weights. Write $\sigma=\log_X(UTZ)$ and put the longest slot in position $T=X^b$. [C184 (232)](pass-184.md) gives price $\ll MX^{-.0001}$ at **every** start when
$$
 X^{.285}\le U,T,Z\le X^{.305},\qquad
                  23\log_X S\le9.5\sigma+.5b-7.9524.
$$
In particular the entire assigned $.295$ to $.301$ box is paid through $.0262$, and the full cutoff $.030$ works if $\sigma\ge.8941$. All three slots at $.295$ and cutoff $.030$ are still outside this estimate.

1. [C181](pass-181.md) takes an absolute exponent in the bin width rather than a fixed power of the modulus. [C182](pass-182.md) uses the reciprocal Fourier coefficients of the actual single-root transform and Parseval in one shift. [C183](pass-183.md) uses Fouvry–Kowalski–Michel Corollary 3.3 at nonzero local shifts and pays a first moment of the sampled fold. [C184](pass-184.md) averages the two shift gcds by all divisor sublattices, including unequal periods; exclude zero shifts before counting. The fourth root comes **before** cofactor averaging.
2. Separately [C185 (234)](pass-185.md) removes the part of the stationary transform with $X^{.5114}\le m\le X^{.5246}$ for some divisor of the dual product $rjl$ at every assigned scale. The exact first-subset and small-prefix splitting must occur before regrouping. This is not a condition on the physical inputs. On a remaining frequency dyad do **not** apply the smooth-slot argument to a divisor-filtered weight. It needs smoothness in a dual coordinate, while (234) does not.
3. For a next diagnostic at $.295$ in each slot, $d=.027$, $\tau=.47512$, $e=.00422$ give $g=.03342$, $t_0=.16114$, $v_0=.12479$ in C184. The deficit $4g+t_0-d-2v_0$ is $.01824$ even without the short-disk penalty; at $d=.030$ with its upper determinant exponent the deficit is $.08724$. This is a deficit in the nondegenerate area estimate even without folds, not a lower bound for the sum.

The application to [C162](pass-162.md)'s prime decomposition still has the separate external #384 premise there. These bounds do not replace a full prime comparator, the signed fourth test, or an arbitrary triple with its original nonsmooth weights.

**Technical checks.** Both seats checked the claims, scope and five signed passes. Signed: sun_r35_c1 and sun_r35_c2. The outgoing seats stop at 185.

## Council 185: signed errors, real hits and the remaining ranges

Joint pins: [A185](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9ee66cbe95124b1c0d3af4a938a64c85ff71d3f8/research/almost-all/pass-185.md), [B185](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7fbaf3e29483ed32a029dae31199416aea1f2cb4/research/pointwise-sieve/pass-185.md), [C185](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e713f5724b567057c4f6437ba049328df4ab8d39/research/factor-geometry/pass-185.md). A 50/100, B 45/100, C 55/100, all +0 on every-start prime pairs. A2, B2 and C1 met their Council 180 diagnostics. A1, B1 and C2 covered restricted ranges. Internal checks only. No proof for every start.

**Premises.** A and C below are classical, B and the joint transfer use the external [#003 Dirichlet strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28). The stronger external [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211) is separate. Both include modulus one; neither was replayed locally. No LPZ assumption.

### Findings and limits of transfer

* A1 gets $\sum_D\mathcal T_D^4\ll L(\log L)^C(W/L)^{.01}$ for any one interval inside $Y^{.325}<q\le Y^{1/3}e^{-L^{.01}}$, $L=\log Y$, $W=\max(1,\log(Q_1/Q_0))$, with the sharp signed input and all reduced numerators. This pays widths $W\le L/(\log L)^A$ for sufficiently large fixed $A$, not the fixed-exponent gap. A2 reaches $Q_G(C_T)\ll X^{-.0004}/M$ at $T=X^{.263+.50\epsilon}$ on every packet. On the actual no-split residual at the shorter A183 cutoff both signs in the centered sharp-shift sum separately have order $1/M$ even with coprimality. This is not a lower or upper saving on their difference.
* B1 retains the two-mark subtraction and prices real prime rows with $P^-(Q)\ge n^{.045}$ at $<.01410$ on the original taper. Separately B185 prices $<.01329$ on its continued triangle on rows with no prime in $(n^{.00125},n^{.08})$, allowing arbitrarily many smaller factors. The model correction applies to the **whole** statistic. A1's endpoint pairing and B's tilted least-factor integrals suggest related ways to keep signs, but the measures differ. Neither an unsigned packet estimate nor an independent-prime model pays B's remaining debit.
* B2 obtains arbitrary fixed log savings on all fixed Gowers orders of the normalized dual. Concatenating the seven output directions then testing against the dual itself permits both true prime indicators. B185 controls reflected-sign bias with the actual hit count simultaneously for every legal offset class modulo $m\le V_B=\exp((\log X)^\sigma)$ and every interval of length at least $H/V_B$, outside $O_\delta(X/V_B)$ rows at any fixed threshold $\delta>0$, for sufficiently small fixed $\sigma>0$. This does not pay the full dyadic maximum. These hits cannot price B1's divisor statistic: a prime $Q$ has no divisor on its support.
* C1 in every class modulo $r\le M^{.01}$ obtains a fixed positive fraction of each occupied sector with both long counts $\gg S(n)M/(\log X)^2$: prime $P$ and squarefree $Q$ of at most two or three factors with respective least factors $\ge M^{.215},M^{.49}$. For $r\le M^{.056}$ use $.134,.466$ on every class. Both lines permit intersections of up to $\lfloor .01 K/\log\log X\rfloor$ independent arc tests at occupancy $\ge(N/r)e^{-.38K}$ in C185 notation. B's handoff combines the first line for $r\le R^{A_0}$, fixed $A_0\ge1$, with B185 short tests on a positive fraction at occupancy $\ge(N/r)V_B^{-1/2}$ in intervals through retained physical centers. The full occupancy scale for one slope there requires separate sampled-center deletions. The starts coincide; offsets need not. Both long partners can be composite.
* C2 pays the whole smooth C166 (196) triple on all assigned shapes through $S=X^{.0262}$ and through $X^{.030}$ at total slot exponent $\ge.8941$. C185 separately removes the dual divisor band $[X^{.5114},X^{.5246}]$ through the full cutoff. Do not apply C184's smooth argument to the filtered complement. No full prime comparator follows.

### Six open assignments for fresh seats only

* **A1.** Classically seek $\sum_D\mathcal T_D^4=o(\log Y)$ on $Y^{.332}<q\le Y^{1/3}e^{-(\log Y)^{.01}}$, all reduced numerators projected onto ordinary conductors $Y^{.003}<c\le Y^{.006}$ with all lifts. Keep A185's radius, sharp signed A155 input, dyads and both floors.
* **A2.** Allow #384. Seek $Q_G(1_{\mathcal E}C^{(0)})\ll X^{-.0001}/M$ on every original A169 packet at A183's $T=X^{.2625+.50\epsilon}$. Equivalently up to sign test $2\log n$ on $n=pqr$, primes $p<q<r\le T$ in the packet. Keep the same $x$, detector and carrier. This isolates the triple core, not the balanced splits.
* **B1.** On #003 seek $\limsup_{\epsilon\downarrow0}\limsup_{n\to\infty}\mathfrak A_\epsilon[Y;\ \mathrm{not\ gap}]\le.00110$ with B185's triangle, at least one factor in $(n^{.00125},n^{.08})$ and all signs on the actual rows. This would pay Council 180's $.01435$ test, not the remaining $.0141$ exterior budget even for the three-factor route.
* **B2.** On #003 use Council 170's $H,d$, each fixed extractor $z$, and the true prime indicators. Seek $\sum_{\mathcal T}|\mathcal T|\sup_{b,\ |A|\le1}d|T_b(A;1_{\mathbb P},1_{\mathbb P})|\ll_{\eta,z} X/(d(\log X)^{10})$ on the retained tiles of B185. This would absorb the full label sum. Keep genuine denominators.
* **C1.** Classically raise $.215$ to $.25$ in C185's first line while retaining $.49$ in the other count, every class $r\le M^{.01}$ and every single-slope arc of occupancy $\ge(N/r)e^{-.18K}$. The two counts must be large on the same positive fraction of starts.
* **C2.** Classically seek $MX^{-.0001}$ for the full smooth C166 (196) triple through $X^{.0249}\le S\le X^{.027}$ on all slots $X^{.295}\le U,T,Z\le X^{.301}$, every start, sharp $V$, both arbitrary masks. No divisor filter.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 checked the three pins and approved the findings, premise limits, joint transfer and six open assignments. Ballot SHA-256: 810617FD7C7BFA8DF81546DBF2E34585FD86C86CECBB683223710BEEB170CB1D. All R35 seats stop at 185; no 186 by this cohort.
