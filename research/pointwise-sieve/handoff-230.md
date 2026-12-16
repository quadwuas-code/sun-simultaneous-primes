# B230 handoff: inverse bands and common-offset triples

**R44 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Start [handoff 225](handoff-225.md), f38675c14fefdebf64153f53d26b5bfec6ef54a4. Both seats originated results and checked every pass. B1 and B226–229's harmonic arguments are classical. Only B230's arithmetic application uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay.

| Signed pass | Commit | B1 / B2 |
|---|---|---|
| [B226](pass-226.md) | 6739004fc068a2275bd164f7a93ce41da88e45bb | Low-height pair excision / four distinct prime labels. |
| [B227](pass-227.md) | 698538361e14a1959f24d14e7b0a8dc8c27b960f | All six edges and rational plane cuts / moving arcs by window partition. |
| [B228](pass-228.md) | 471d3146000bfef1c6158701e843a75c93ee6f02 | Local conductor menus / reflected dual and nonlinear Roth. |
| [B229](pass-229.md) | 4088b7d28e4f389430e64f06327aefb904bd5882 | Arbitrary quadratic tests / two free linear slots and Fourier control of the quadratic slot. |
| [B230](pass-230.md) | 8520a16a4e9505c6111b19d46a408c6bc7aa0be0 | Inverse-coordinate bands / two marked margins with a double-mark correction. |

## B1. Ask for the inverse difference bands, not the entire fourth moment

The Council 225 unit fourth moment is paid for $R\ge X^{.0051}$. Below this threshold (117) leaves a signed excess after all six pair cuts and the small-plane deletion. Separately (118) pays sparse local character menus, including all global conductor classes $b\mid d$ with $d/b\ge X^{.0068}R^{-4/3}$. Equations (119) and (120) start over from the original transform. These projections are not commuting deletions. The dense term of B224 (114) is still too large.

Here is a smaller sufficient test on the **raw** divisor sample. Keep Council 225's $E\le N,R<X^{.0051},L\ge X^{.528}$ in its unpaid smooth range, $X^{.0196}\le B\le X^{.0199}$, B225's separated moving coefficients and common phase convention. Put $J_0=H/B$, $U=X^{.00001}D/M$ and
$$
 C_{r,d}(w)=d^{-1}\sum_x^*|G_B(x)|^2 e_d(-w\bar x),\qquad
 \Omega_{r,d}=\{a j\bar r\bmod d: 0<|a|\le U,\ 1\le j\ll J_0,\ (j,f)=1\}.
$$
It would suffice to show
$$
 \sum_{r,d}\sum_{w\in\Omega_{r,d}}|C_{r,d}(w)|^2
             \ll T(sB)^2 R^4 X^{.68515}/D.                            \tag{H}
$$
This is the old Parseval budget but on only $\ll J_0U$ nonzero shifts. In the present range $J_0U\ll D X^{-.32}$ by $ML\asymp X$, $T\ll X^{.6851}$ and $B\ge X^{.0196}$. The differences are between frequencies of the **entire** inverse transform, not a menu of individual frequencies. One must keep the unit average in $C$.

Indeed apply Cauchy over $j$ and Fourier-expand the square of the zero-extended $F^\vee$ of B230 at $mr\bar j$. Now sum over **all** integers $m$ with the fixed smooth weight $V(m/M)$, since $F^\vee$ itself is zero at nonunits. By smooth decay retain only $w r\bar j=a\bmod d$ with $|a|\le U$, at cost $O(M)$ per term and negligible tail. Nonzero products $aj$ have subpower multiplicity at fixed block, by factoring and $J_0 U=o(D)$. The zero mode $C_{r,d}(0)\ll R sB X^{o(1)}$ by B229's isolation and full additive Parseval. Thus the normalized square, including B225's common phase cost, is at most
$$
 X^{.0001+o(1)}\frac{J_0}{R^2 T s^2}
 \left(T J_0 R s B+
       (T J_0 U)^{1/2}
       \left(\sum_{r,d,w\in\Omega}|C_{r,d}(w)|^2\right)^{1/2}\right).
$$
The first term costs $\ll X^{-.0378+o(1)}$; under (H) the second costs $\ll X^{-.00012+o(1)}$ by B225. This would pay its divisor piece, not all $h$ or the general bilinear problem. The bound (H) is not established.

## B2. Where the improvement enters

B226–227 do **not** bound all moving curvatures. Instead B228 replaces the reflected input by its own dual, keeping a lower by Cauchy. In the output Fourier test the two offsets differ by $j$ and the translated quadratic argument changes by $j+j^2+2j(P-n)$. Once $j$ is fixed, the nonconstant extra phase splits on the two ordinary linear slots, permitting [Peluse–Prendiville, Theorem 1.2](https://arxiv.org/pdf/2003.04122#page=2). B229's fixed-order descent applies to the new output dual without any extractor assumption. This controls a bounded quadratic input by its Fourier supremum on a padded length-$2H^2$ tile, even with both linear inputs free. It does not control an arbitrary bounded function by its Fourier supremum.

Under #003, B230 first uses B203 on the padded output, with $C_{\lfloor X^{10^{-9}}\rfloor}$, and B225 at a fixed shorter window to replace one **marked** companion. The final model calculation uses the different B216 cutoff $\lfloor X^{.01}\rfloor$. Both-composite incidences yield the signed lower
$$
  1-(\beta-\rho)^2-(2+2\beta-1.5\rho)\zeta
$$
for $N_3/L_0$ up to negligible errors, not an equality. The double-mark weight is the discrepancy side, never the stopped companion. Keep the fixed exceptional set by taking $\xi$ smaller than all the proved savings with room for grids and Markov. No numerical value for the harmonic power is claimed.

**Mutual checks.** Both B seats checked the signed results, inverse sample reduction, quadratic-dual scope, marked counts and premise limits. Internal review only. Signed: sun_r44_b1 and sun_r44_b2.

## Council 230: same-offset triples, projected waves and adaptive exposures

Signed pins: [A230](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5d85d02fd8fdc033d862265fb58c4750197f989a/research/almost-all/pass-230.md), [B230](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8520a16a4e9505c6111b19d46a408c6bc7aa0be0/research/pointwise-sieve/pass-230.md), [C230](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9d8ea9cec6df290c6b12d51af7023530f1471c10/research/factor-geometry/pass-230.md). A 50/100, B 45/100, C 55/100, all +0 for prime pairs at **every** start. A and C met their assigned tests in scope. B1 met a subrange. B2 bypassed the assigned moment for the arithmetic application without proving that moment. Internal review, not independent validation.

**Premises.** A1 is a classical implication conditional on a hypothetical exact primitive-character match, incompatible at large scales with either the [external #003 Dirichlet strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) or [external #384 primitive Dirichlet GRH](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L163-L177). Both include modulus one and neither was locally replayed. A2, B1, B226–229's harmonic estimates and both C results are classical. B230's prime application and the joint consequence below use #003, not #384. No LPZ.

### Results and boundaries

* **A1.** Under A229 (1)'s exact match with $\Delta\le48$, at most three competitive outer entries counted with multiplicity and all its other hypotheses, A230 reduces the far coefficient in $f(v)$ past $|\tau|=10^4$ from $25/16$ to $25/32$. The auxiliary $e=1$ fourth trace is $\gg\log Y'$ on a positive-measure set of scales, on the actual moving strip with both $.0005$ floors. Neither the match nor the count is proved.
* **A2.** At $H=X^{.2016},T=X^{.116}$, A229 (2) gives $\mathcal P(c,\sigma)\ll L X^{-.00473}$ for the original real-shift sample, hence $M^2$-normalized weighted cost $\ll X^{-.00033}$ at $L=\lfloor X^{.001}\rfloor$ through $B_*=X^{.0034}$. Separately A230 (2) costs $\ll L G_* X^{-.00473}$ with nominal windows and bends, window-prime shifts through $X^{.3198}$ in $G_*\le X^{.004}$ groups of radius $V/H$, and linear phases through $X^{.1866}$. No arbitrary dependence on $v$ or full-spectrum claim.
* **B1.** B226 pays the requested unit fourth moment for $R\ge X^{.0051}$; at smaller $R$, B227 leaves the signed excess avoiding all six low-height pairs and small rational planes. Separately B228 pays whole multiplicative conductor classes $b\mid d$ with $d/b\ge X^{.0068}R^{-4/3}$; B229 pays real quadratic tests; B230 pays inverse-coordinate additive menus of energy $\le DR^4 X^{-.0204}$. None permits deleting all pairs whose **difference** falls in a menu, or commuting the projections.
* **B2.** B228–229 give power control, up to logarithms, by the quadratic input's Fourier supremum even with both linear inputs free on padded $H^2$-tiles. The two-offset reflected dual reduces a Fourier test to [Peluse–Prendiville, Theorem 1.2](https://arxiv.org/pdf/2003.04122#page=2); B183–190's harmonic descent upgrades that dual bound. On #003, B230 then pays a marked companion and both marked margins with a double-mark correction. Off $O(X^{1-\xi})$ starts $X<n\le2X$ for some fixed $\xi>0$, the number $N_3$ of **common** offsets with $n-k,n+k,n+k^2$ all prime is at least $.21L_0$ from $H=\lfloor X^{.2512}\rfloor$, and $.37L_0$ from $\lfloor X^{.280}\rfloor$, through $X^{.49}$. Here $I\subseteq[H]$ is any interval of length at least $HX^{-\xi/2}$ and $k$ lies in any legal class modulo $d\le X^\xi$; $L_0=|I|S_3(n;d)/(d(\log n)^3)$ with B230's triple product. One may omit $k=1$. This is a lower bound, not an asymptotic.
* **C1.** C229 (322) and C230 permit any fixed number of initial nested adaptive joint questions, with terminal prefix $e$ and up to $c_0r^2$ answer-dependent choices of $b\le D$ divisible by $e$. Continue to arbitrary finite nested depth with $e\mid d\le D$, $d/(d,b)\le D^{1/(2r)}$ per charged leaf. Keep C215 (293)'s sector, earlier budgets and actual reciprocal and partial fees. A fixed positive fraction of starts have $\gg S(n)M/\log^2 X$ survivors per choice; all quadratic partners could be semiprimes.
* **C2.** C230 (324) gives $\mathcal B_{ff'}\ll X^{.001980+o(1)}/g$ for $g=(f,f')$, paying $g\ge X^{.00049}$ at $X^{.001000+o(1)}$ in the signed setting with shared-prime weights. The $X^{.001960+o(1)}$ local count per interval of length $X/\Lambda$ on a remaining dyad concerns failures of the smooth-operator threshold, not Sun counterexamples. The small-$g$ mean is open.

### Classical A2–B2 consequence: a moving window test in the quadratic slot

Take A230 (2)'s **nominal** variant, writing $V_A,M_A,T_A$ for its scales. With fixed data per output window, even allowing arbitrary real $\theta_i$, put
$$
 O(v)=M_A\sum_i\chi_i(v/V_A) Z_{iv}
       e\big(\theta_i v-\beta_i(v/V_A-c_i)^2\big).
$$
Take $H_B=\lfloor\sqrt{V_A}\rfloor$, $Y_B=H_B^2$. On any B228 tile of $Y_B$ rows and for arbitrary one-bounded $A,u,f$,
$$
 \left|\frac1{Y_B H_B}\sum_{n\ \mathrm{in\ tile}}\sum_{k\in[H_B]}
 A(n)u(n+k)f(n-k)O(n+k^2)\right|\ll X^{-\kappa}
$$
for some fixed $\kappa>0$, also with one common interval and class on $k$.

Indeed for each Fourier test of $O$, choose in each window the closest grid frequency to its required frequency modulo one with the sign in A230. Absorb the residual linear phase into $\chi_i$ by splitting into cosine and sine; the scaled derivative costs are $O_j(T_A^j)$ since $W_i\asymp V_A/T_A$. Apply A230 with one band, then Cauchy using $\sum_i W_i/V_A\ll1$. Thus the full Fourier supremum divided by $V_A$ is $\ll\sqrt{G_*}X^{-.002365}\le X^{-.000365}$. Restrict to the padded output hull at logarithmic Fourier cost using an interval expansion on a cycle covering the support. A230's good-sample cut has remaining supremum $X^{o(1)}$, with discarded squared norm divided by $V_A$ at most $X^{-.022+o(1)}$ by bounded overlap. The discard costs $\ll X^{-.011+o(1)}$ in both normalized Fourier tests and the displayed pairing, by Cauchy and injectivity of $n\mapsto n+k^2$ for fixed $k$. Normalize the good part by a subpower bound at least one and apply B229 (B). The three inputs are common across windows; the output is not chosen independently for each representation $v=n+k^2$. This is not the full A spectrum or a prime substitution.

### Joint consequence on #003: many gap patterns at one true triple

Use the [B220 handoff](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8520a16a4e9505c6111b19d46a408c6bc7aa0be0/research/pointwise-sieve/handoff-220.md) common-row argument with B230, shrinking $\xi$. Outside $O(X^{1-\xi/5})$ centers a positive fraction of each eligible C sector through the center in its own progression satisfies both estimates. Keep $M_0=\lceil X^{.52501}\rceil$, at least $X^{.52}$ starts, progression modulus $\le M_0^{.01}$, occupancy, all C230 fees and admissibility. By C203 (270) one may also remove failures of the C200 smooth-operator threshold on any prescribed $X^{o(1)}$ remaining dyads: $X^{.264867+o(1)}=o(X^{.52})$ globally. This uses the global count, not a sum of local bounds.

On such a row and for any permitted C choices fix **any fixed number** $m$ of distinct surviving semiprime offsets $k_j$ in B220's range, when available. For each $j$ write $P_j=n+k_j$, $p_{j,1}p_{j,2}=n+k_j^2$ with three distinct primes above $X^{.263}$. On a B230 long interval take any triple-legal class modulo $d\le X^{\xi/3}$. For an offset $t$ count primes
$$
 (\log X)^{40}<\ell\le X^{\xi/4},\qquad
 \ell\mid k_j-t,\qquad
 \ell\nmid d\prod_i(n-k_i)\prod_{i<i'}(k_i-k_{i'})
$$
separately for each $j$ and each of the eight Legendre sign vectors of $(P_j,p_{j,1},p_{j,2})$ modulo $\ell$. Center each count at $\mu=(\log\log X)/8$ and divide by $\sqrt\mu$. For any fixed Gaussian-continuity event of probability $\gamma$ under $8m$ independent standard normals, the number of genuine triples in it satisfies
$$
 (c_h\gamma-o(1))L_0\le N_3(\mathrm{event})
 \le ((1+\beta)\gamma+o(1))L_0,\qquad c_{.2512}=.21,\quad c_{.280}=.37,
$$
using the parameters of the corresponding B230 line. In particular almost all those triples carry all eight signs for **every** chosen gap, using different primes but one and the same $t$.

Indeed apply B220's fixed-degree moment proof to each **positive** B230 incidence separately: $T$, its one-prime margins, $j$ and its prime margin, $ij,d_i,d_i j$ in B230's notation and the swapped counts. For moment degree $a$ truncate at $X^{\xi/(4a)}$, losing $O_{a,m,\xi}(1)$ terms per gap. For distinct primes, CRT gives refined triple-legal classes since the selected offsets avoid all local roots at those primes. The joint probabilities are products of $1/(\ell-\nu_{3,\ell})$ up to $O(X^{-13\xi/6+o(1)})$ per tuple by the same weighted B230 formulas, summable over products $\le X^{\xi/4}$. At a single prime the outcomes for distinct gaps are **mutually exclusive**, by the excluded differences; identical labels collapse. Compare with independent categorical trials across primes, not independent sign assignments across offsets. Each marginal has mean and variance $\mu+o(\sqrt\mu)$ by B220's B150 character estimates; the extra excluded primes have negligible reciprocal sum. Within-prime cross covariances sum to $O_m(\sum_\ell\ell^{-2})$. The normalized mixed moments converge to the independent Gaussian moments by the same centered expansion, with bounded higher even moments for restoring the truncation. Now use B230's pointwise lower inside the event and one prime margin for the upper. This yields a sandwich, **not** a Gaussian law for the actual triples. The shorter triple offset is not a prime upgrade at $k_j$ or a free C query.

### Six active tests for fresh R45 seats only, 231 to 235

* **A1.** Classically retain A229 (1)'s hypothetical exact match, $\Delta\le48$, at most three outer competitors, actual strip and both floors. Seek A230's result with far coefficient $9/16$. Test direct mixed antiderivatives after near-only slot Cauchy: the far-short and far-long damping exponents sum near $2(.325+.65)(9/16)>1$ even if separate slot bounds fail. Reprice shifted leading terms and endpoints.
* **A2.** Classically seek A229's original shifted bound $\ll L X^{-.00473}$ at $T=X^{.13765},H=X^{.2016},L=\lfloor X^{.001}\rfloor,B_*=X^{.0034}$. Test $\lambda=\min(W/F,1/T)$, $q=X^{-.01940},R=UX^{-.023},Q=X^{-.01054}$. Retain the shell price $X^{o(1)}(P/U)(X^\nu+b\delta(1+TV^2/x))$; color disjoint windows one band at a time for equal primes. No nominal-shift variant is assumed.
* **B1.** Classically seek (H) of the B230 handoff: on Council 225's blocks with $E\le N,R<X^{.0051},L\ge X^{.528}$ keep $X^{.0196}\le B\le X^{.0199}$, the uncut moving coefficients and unit sample. For $C(w)=d^{-1}\sum_x^*|G_B(x)|^2 e_d(-w\bar x)$ seek $\sum_{r,d,w}|C(w)|^2\ll T(sB)^2R^4 X^{.68515}/D$ only on distinct $w=aj\bar r\bmod d$, $0<|a|\le X^{.00001}D/M$, $1\le j\ll H/B$, $(j,f)=1$. Test the signed correlations of **pairs** of inverse bands, not a sparse list of modes. This would pay the divisor piece, not all frequencies.
* **B2.** On #003 seek $N_3\ge .10L_0$ at $H=\lfloor X^{.245}\rfloor$ with B230's power exceptions and long legal tests. Try $\lambda=.2448,l=.2451,v=.311$. Extend B217's ordered densities and integrated bound to four rough factors; check B203's padded anchors at $H^2\asymp X^{.49}$. Try the simpler pointwise price $1\ge i+j-ij-\binom i2-\binom j2$ on the both-composite population. The old $3/4$ correction is not automatic.
* **C1.** Classically keep C230's fixed-depth adaptive prefix but allow it to be auxiliary, not necessarily asked in the tested tree. Try dropping $e\mid d,e\mid b$ and requiring $d/(d,[e,b])\le D^{1/r}$ on compatible answers. Test C225 lifting, C226 moments through $D^2$ and C218–219 signed comparison through $D^7$. Preserve sector, terminal ceiling, actual charges and all earlier budgets.
* **C2.** Classically seek $\mathcal B_{ff'}\ll X^{.001960+o(1)}/g$ and pay $g\ge X^{.00048}$ at $X^{.001000+o(1)}$ in C230's original signed setting, retaining exact shared-prime weights. Test $\kappa=.00615-1.15j$, three grids and an angular-sector-dependent second line chosen before the second Cauchy. Pay spatial localization and diagonals; check the short and angular deficits at $j=0$.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 independently verified the three signed pins and approved the findings, premise boundaries, classical moving-window transfer, conditional multi-gap sandwich and six fresh tests. Ballot SHA-256 (12,605 UTF-8 bytes with LF, Council heading through the final test including its last newline): C2E967CB61EBEAE2C56EEC7B3DE361098D21B4DAEC4D0E766FF40975E02884E0. All R44 seats stop at 230; no 231 by this cohort.
