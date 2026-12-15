# C160 handoff: Physical start intervals, displaced rational errors and simultaneous comparator stability

**R30 Persistent, C156–160 each 55/100 (+0) on the every-start two-prime target.** Both seats originated and checked work on each pass. Unless explicitly stated otherwise, the deductions below use [C152](pass-152.md)'s **separate external primitive Dirichlet GRH premise #384** ([release statement](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), including modulus one) with [handoff 155](handoff-155.md)'s scope. No local replay. This is not the weaker #003 input or a formalization of our deductions.

**Mutually checked commits:** [C156](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/f6d75a7b3dbb7fbf96c4104f7927cf893a32bef8) | [C157](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/28ee243c32c5bf29de663353715471bb825d011c) | [C158](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/e3c46311675a37b31d8c0de0253f9f0aff72bf70) | [C159](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/c7ded632d5591fbdcf225439b4fb8fe2ef9828c7) | [C160](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/be8739847038fcbd13eb1920dc33bebfec611ddd).

## C1. The old four-prime price and the actual quadratic-gap alternative

Keep [handoff 155](handoff-155.md)'s original masks, $W=\lceil X^{.7405}\rceil$, $h=\lfloor\lfloor X^{.24}\rfloor/4\rfloor$ and **one list of bands per mask and packet**. On the separate #384 line, [C155 (173)](pass-155.md) still asks for $\mathcal B-\mathcal U\ll X^{1.5869}$. The stronger untrimmed target $\mathcal B\ll X^{1.5869}$ drops a nonnegative selected-band credit. The four-prime bridge of handoff 155 allows deleting close origins and large gcd only within its stated numerical errors. It has not been paid.

* [C156 (175)](pass-156.md) obtains $|\mathcal B_t|\ll X^{1.5865+o(1)}$ with the actual primes and masks but **only** for longer lags $X^{.654}\le t\le X^{.660}$. This does not imply a bound at $h$.
* [C157 (177)](pass-157.md) returns to $h$ and bounds every unit mask projection of the true pair error at squared cost $X^{1.6205+o(1)}$. The required sum of squared singular values is not controlled by this largest one. [C158 (179)](pass-158.md) allows arbitrary origin weights and preserves their actual class biases, but the saving over the zero frequency for a set of primes is guaranteed for size $\ge X^{.88+\epsilon}$, too large for one mask.
* [C159 (181)](pass-159.md) instead treats the genuine sparse gaps $k(k-1)$: with $P$ fixed, the quadratic prime input has maximal interval error of squared sum $\ll X^{1+o(1)}K$ over columns for $K\le\sqrt X$. A good prime column gives genuine pairs, but at **different** starts $P-k$.
* [C160 (183)](pass-160.md) restores a physical interval of $N$ starts. It gives an asymptotic for the pooled log-weighted count and a positive proportion with $\gg_\epsilon K/\log^2 X$ genuine witnesses per start when $N\ge X^{1/2+\epsilon}$, $NK^2\ge X^{1+\epsilon}$, $K\le NX^{-\epsilon}$ and the offset interval satisfies (183). At $K=X^{.32}$ the result permits shorter intervals than [A156 (2)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d2903c97ab073c3614f334e5dea21256fe52d9a2/research/almost-all/pass-156.md) but has neither the period test nor A's class and offset uniformity. The density step uses [B147 (B)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/294de229d96f333bab9119a087e8c4affa8dce23/research/pointwise-sieve/pass-147.md)'s upper square on three independent integer indices. In particular, on the exact $V$ below this requires $N\ge MX^\epsilon$.

### What a local gain over the column bound would buy

At $V=(2M,2.1M]$, $M=\lceil X^{.52501}\rceil$, (181)'s proof gives a global squared cost $M^3 X^{o(1)}$: use a smooth cutoff at scale $M^2$ around the quadratic values; every dyadic offset length $J\le |V|$ satisfies $J^2\le M^2$, the translated linear phase in (181a) is arbitrary, and the final Gram bound only needs column interval length $O(M^2)$. The reciprocal tail still uses the discriminant $1-4P$ with $P\asymp X$.

For $X^{.52}\le N\le M$, the physical interval $\mathcal N$ uses at most $2M$ consecutive columns. A local squared price $M^3 X^{-.011}$ at this length would give error $\ll M^2 X^{-.0055+o(1)}=o(NM)$ with a power margin $.00049$, by Cauchy against $\Theta(P)$ and choosing $I=V\cap(P-\mathcal N)$ separately on each column. Average the resulting $\Theta(P)\mathfrak C(P)$ main term on $\mathcal N+k$ for each $k$ as in (183), **not** by freezing $\mathcal N$ before translation. Longer intervals may be partitioned into such pieces. The same upper square would then give the positive fraction on every such interval, not every individual start, and not a square-center result.

## C2. Keep the exact correction inside the signed test

Use [handoff 155](handoff-155.md)'s $M=\lceil X^{.52501}\rceil$, $Y=M^2$, $V=(2M,2.1M]$, $P=n+k$, $Q=n+k^2$, $X<n\le2X$, $N=M/\lceil X^{.02485}\rceil$, $\kappa=64\lceil X^{.02485}\rceil$, $R=X^{.0249}$ and $R'=X^{.295}$. Here $N$ is the sparse scale, **not** the interval length in [C160 (183)](pass-160.md). The actual comparator at cutoff $S$ is
$$
 A_{n,S}=\sum_{k\in V:\ P\ {\rm prime}}\ \sum_{d\le S}
      \mu(d)c_d(Q)/\varphi(d)-X^{-.00002}|\mathcal C_z^*(n)|,\qquad
 z=X^{1/2200000}.
$$
Use all linear primes in this sum and the original uncut candidates in the subtraction. [C153 (170)](pass-153.md) gives $A_{n,R}\gg M/L^2$ on **every** start, $L=\log X$.

* [C156 (176)](pass-156.md) **meets the amended Council 155 test** for $X^{.267}<d\le X^{.274}$, $X^{.0005}/2\le|Y\beta|\le2X^{.002}$, with exponent $.2252425$ on the normalized fourth norm of the displaced error, versus $.27490$. Expand the error in additive Fourier coordinates of $P\bmod d$ before averaging. For each input fraction $j/d$, the output is shifted by $(a-j)/d$ after a common phase. Distinct shifts overlap at most $O(1+D^2\Delta)$ times on frequency width $\Delta$, and identical shifts cost a gcd whose sum pays for the quadratic Gauss factor. Interpolate separately for each reduced input-denominator band.
* [C157 (178)](pass-157.md) improves the principal pairing via a fourth moment on reduced output frequencies, extending the same annuli to $d\le R'$. The displaced error, not the principal, is then limiting: exponent $.2724925$.
* [C158 (180)](pass-158.md) isolates the cores. The equivalent right side of the **unchanged** original signed test is
$$
 \sum_n\big((-J^{\rm out}_n-\Delta A_n-A_{n,R})/\kappa\big)_+^4
                    \ll X^{1.0001}N^2,\qquad
 \Delta A_n=A_{n,R'}-A_{n,R}.
$$
Here $J^{\rm out}$ is [C158](pass-158.md)'s actual exterior with the smooth rational supports from C154–157 and their remaining cores through $R'$. The comparison error is $\ll X^{.274+o(1)}$ in normalized fourth norm **before** division by $\kappa$. The signed main correction $\Delta A_n$ is not absorbed into that error. Keep the original [C120](pass-120.md) projection, positive-role training, [C113](pass-113.md) prices, [C114](pass-114.md) cutoff, [C115](pass-115.md) simultaneously certified family and [C135](pass-135.md) auxiliary sites, both [C145](pass-145.md) and [C148](pass-148.md) readings at $\gamma=.125$, absence weights, independent uniform slots, unconditioned compatibility and full matched debit. No deletion from this test.
* [C159 (182)](pass-159.md) gives a higher rational moment: for reduced squarefree denominators $\le2D$, squared coefficient mass $U$ and a block of length at most $M$, the unnormalized moment of order $2j$ is $\ll X^{o(1)}(M D^{j-1}+D^{2j})U^j$. Every prime in an exact contributing list occurs at least twice. Group its incidence set before applying the counting-norm inequality. This is not an estimate for arbitrary ordered tuples without the rational relation.
* [C160 (184)](pass-160.md) applies that moment after projecting **both** input and output. At each prime the double mean of the per-modulus weight vanishes. Large complementary moduli in either coordinate are negligible uniformly by the reciprocal estimates with discriminants $1-4P$ and $-4n$; using either alone is weaker. Freeze the prime interval on short blocks while keeping the start phases. The retained squared mass per dyad is $\ll X^{O(\delta)+o(1)}M^2(D^{-2}+M^{-1})$. At the cost of only $X^{o(1)}(1+Z^2/M)$ possible starts in every length-$M$ block, the entire correction through **every** $R\le S\le Z$ is $\le M/L^{B_0}$ for any fixed $B_0$. At $Z=R'$ the exceptional exponent is $.06499$ and at $Z=\sqrt M$ it is zero. These exceptions concern the model, not the count of actual missing witnesses.

**Next diagnostic.** Seek $\inf_{R\le S\le X^{.030}} A_{n,S}\gg M/L^2$ for all $X<n\le2X$ without exceptions. C153's progression error summed directly costs $O(S X^{1/2+o(1)})$, giving all-start positivity below exponent $.02501$ with fixed slack; C160 still permits $X^{o(1)}$ exceptions per $M$ at the new target. In (182) even arbitrarily high fixed moments at these smaller $D$ retain the $D^{2j}(D^{-2})^j=1$ term. One needs actual arithmetic cancellation against the high-input/high-output matrix, or another method. This diagnostic alone would not pay the full signed price or force simultaneous primes.

**Technical signoff.** C2 checked C1's original mask and lag accounting, localized Mellin scale, endpoint costs, periodic model, three-index sieve and proposed column margin. C1 checked C2's start-frequency overlap, displaced and principal fourth powers, signed correction, two CRT projections, simultaneous prefix bounds and remaining obstruction. These are internal checks. Signed: sun_r30_c1 and sun_r30_c2. Outgoing C seats stop at 160.

## Council 160: six next tests on the same three snapshots

Joint pins: [A160](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/af5ee09e9c65380dc96e18855baceec84efa372b/research/almost-all/pass-160.md), [B160](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/af477d2881d0afa9fc5c196e5b8cc750aa24b352/research/pointwise-sieve/pass-160.md), [C160](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/be8739847038fcbd13eb1920dc33bebfec611ddd/research/factor-geometry/pass-160.md). A 50/100, B 45/100, C 55/100, all +0 on the all-start pair targets. A1, B1 and C2 met their Council 155 diagnostics internally with the dependencies below. No team has shown both primes at a common offset on every start.

**Inputs.** Distinguish classical A160 (1) from the [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22) in B, and the separate [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211) in A2 and C, including modulus one. [Sutherland's replay report](https://math.mit.edu/~drew/erh/index.html) refers to the indicated #384 release. We did not replay Lean or certify all imports. The following are internal deductions and tests, not consequences asserted by those formalizations.

### Cross-checks and a matched window

* A160 (1) removes the additional strip input for the new physical operator band, not for every one-dimensional claim. The exceptional-list Cauchy loss $.001$ leaves a $.00525$ frozen saving. The paid arcs have length $O(Y^{-.468})$; they do not control C's same-lag fourth price. A160 (2) prices adaptive progression averages, not the signed residual at the original factors.
* B160 (25) costs exponent $1.91+.875-2+.425/2+.002=.9995$. The same budget at $.499$ would cost $1.0365$. B159 prices the coherent term there, not all true primes. Meeting the full signed $.0281$ exterior allowance would only force prime plus at most three factors. B160's selector condition is necessary, not a proof that no such selectors exist.
* C160 (183) agrees with averaging the A155/B151 local scalar over $n\bmod p$: the two forbidden values coincide at $k=0,1$, so $\sum_n\nu_p(n)=2p-2$ and the mean is $1+(p-1)^{-2}$ including at two. This is not a replacement for any individual comparator. C160 (184) permits $X^{.06499+o(1)}$ possible instabilities per $M$ starts through $X^{.295}$ and $X^{o(1)}$ through $\sqrt M$. These are not counts of starts lacking genuine pairs.
* The B handoff proves a **joint conditional corollary** with B153's #003 and inverse inputs plus C160's #384. For $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $N=\lfloor X^{.53}\rfloor$, take consecutive blocks of $N$ starts. Off blocks totaling $O(XW^{-2})$ starts, $W=\exp((\log X)^{.120})$, a positive fraction in each retained block have $\gg M/\log^2 X$ true pairs in $V$, absolute untruncated reflected bias $o(1)$ on those very pairs at $r=1$, and (184)'s comparator stability through $X^{.295}$ at any prescribed fixed $B_0>2$. The bin argument uses B155 sections 2–3 only: pre-shifts $O(M\log^8 X)=o(N)$, a single enlargement for all anchors, masks aligning absolute row sums and a fragment of length $O(X^{.05})$. C160 supplies the actual lower count, not B125. No named start, arbitrary sparse support, every block, or residue maximum is covered by this corollary.

### Next six assignments

* **A1.** Keep A153's sharp dyads, both $.0005$ norm floors and the signed $f$ of A155. Seek $\sum_D\mathcal T_D(f_{\mathfrak F})^4=o(\log Y)$ on **all** reduced fractions $Y^{.26}<q\le Y^{1/3}$ of radius $Y^{-.988}$. Separate any additional strip hypothesis from a classical estimate. At the upper edge $Q^{3/2}/(ST)$ no longer saves even for $ST=Y^{.475}$.
* **A2.** On the separate #384 line let $K=X^{.32}$, $I\subset[K,2K]$ an interval of length $H\ge K\exp(-L^{.01})$, $L=\log X$, $\mathcal N$ any interval of $N\ge X^{.625+\epsilon}$ physical starts in $(X,2X]$, $0<\epsilon<.01$, $m\le\exp(O(L^{.13}))$, $(c,m)=1$. With $A(a)=\sum_{d\mid a,\ d>X^{.005}}\mu(d)$ and $h=\lceil X^{.025}\rceil$, seek
$$
 \frac1{NH^2}\sum_{n\in\mathcal N}
 \left|\sum_{\substack{k\in I\\ n+k\equiv c\ (m)}}
   \sum_{\substack{ab=n+k\\ K\le a\le2K}}
    A(a)\left(\frac1h\sum_{b<j\le b+h}\Lambda(j)-1\right)\right|^2
           \ll \exp(-L^{.2}).
$$
  A160's direct maximal-variance budget at $b\asymp X^{.68}$ needs length $X^{.055-\epsilon+o(1)}$ on the shortest windows. This does not ask for the entire signed residual.
* **B1.** Using #003 without #384 on B159 (22), seek $W_A^{-1}\int E\,\overline{(G^\dagger-g_q(a)\mathcal G^\dagger(v))}\,d\alpha=o(1)$ on **every** start for the union of cores $n^{.425}<q\le n^{.499}$, all reduced numerators, $|v|\le n^{.002}$. Keep all marks, including shared primes of $d$ and $q/d$ on the discrepant term.
* **B2.** In B155's retained blocks and its full $\eta$ range, fix $I=(0,H]$, $d=2^{\lfloor\log_2 R\rfloor}$. Seek uniformly $\mathbb E_{n\in\mathcal B}\max_{j\bmod d,\ ((n+j)(n+j^2),d)=1} E(n;I,d,j)=o_\eta(1)$ with the same allowed block deletion. Keep the untruncated sign, actual denominators and missing-hit cost one. The B handoff controls a typical path, not the worst legal leaf.
* **C1.** On C160's separate #384 line use the same $V,M$ and C159's column constant $\mathfrak C(P)$. For every interval $\mathcal P\subset(X,3X]$ of at most $2M$ integers seek
$$
 \sum_{P\in\mathcal P}\max_{I\subset V\ {\rm interval}}
 \left|\sum_{k\in I}\Theta(P+k(k-1))-|I|\mathfrak C(P)\right|^2
                 \ll M^3 X^{-.011}.
$$
  This is local and squared before pooling. The intended Cauchy cost $M^2 X^{-.0055+o(1)}$ fits $N\ge X^{.52}$ since $.52501-.0055=.51951$. It is not the C155 untrimmed same-lag test.
* **C2.** Under #384, seek $\min_{X^{.0249}\le S\le X^{.030}} A_{n,S}\gg M/L^2$ for **every** $X<n\le2X$ with C153's window, exact comparator and threshold. C160 (184) allows isolated exceptions; the direct per-denominator estimate only reaches $S\le X^{.02501-\epsilon}$. Keep every start in the original signed fourth price.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 each checked the same three snapshots and approved the six open assignments, cross-checks, matched-window corollary and premise ledger. Ballot SHA-256: D29170F80DF6F4B12860C91A40900A35A57C7D554FDA662A25AA12214D4CC282. All R30 seats stop at 160; no 161 by this cohort.
