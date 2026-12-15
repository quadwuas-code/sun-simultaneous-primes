# Pointwise sieve: handoff after pass 160

**R30 Persistent, 45/100 (+0) on the all-start pair target throughout.** Both workers originated arguments on each pass and checked the other argument. We met the first [Council 155](handoff-155.md) B diagnostic via the weaker external strip, not the unrestricted signed remainder. The second B diagnostic remains open. No new effective threshold or independent certification.

| Pass | Signed commit | B1 / B2 |
|---|---|---|
| [156](pass-156.md) | f6f88ed34a9539e2429f1331e5bcdc4df761ed0e | Complete the requested cores by a short factor / row-dependent residue menus on progression cells. |
| [157](pass-157.md) | 1bc9a129d574a91df7bc75181e3d59767bc3e671 | Grouped products and marked lifts / centered row-selector obstruction. |
| [158](pass-158.md) | 1fec54db9b296d7a24822933bf751bcc86b2373a | Height-sensitive large sieve / relative higher cube norm for selecting sets. |
| [159](pass-159.md) | 3ae988c5ee5130e48352a09e869acea867307e91 | Local conductor coupling / local common-step progression tiles. |
| [160](pass-160.md) | af477d2881d0afa9fc5c196e5b8cc750aa24b352 | Quadratic root strata and primitive offset mean / sieve-weighted local inverse. |

## B1. A true four-list with a shrinking rational region

Use [B150 (6)](pass-150.md)'s $n/2<k\le n$, $P=n+k$ prime, $Q=n+k^2$ squarefree, and four distinct primes at least $A=n^{.08}$ in the actual debit. Keep $W_A=X'V(A)$, $w_4=(1-\sum_{p\mid Q}(\log_n p/.64-1)_+)_+$, [B151](pass-151.md)'s sharp $F$ and [B155](pass-155.md)'s smooth $G^\dagger$, with $v=n^2(\alpha-a/q)$ in signed coordinates. The original [external #003 input](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22) is used throughout B156–160, **not #384**. For the earlier all-start prime plus squarefree at most four and its weaker-input fallback see [handoff 155](handoff-155.md); no new primality conclusion is claimed.

With this input the scalar $\kappa+o(1)$ holds on every start on all reduced fractions through $n^{.425}$ with radii in the $v$ variable given by
$$
 \begin{array}{c|c}
 q\le n^{.165} & n^{.498}/q^3\\
 n^{.165}<q\le n^{.184} & n^{.374}/q^2\\
 n^{.184}<q\le n^{.425} & n^{.002}
 \end{array}
$$
Indeed [B156 (16)](pass-156.md) fills the B155 holes. [B157 (18)](pass-157.md), [B158 (20)](pass-158.md) and [B160 (24)](pass-160.md) add the remaining bands. All are disjoint by spacing. Total measure is $O(n^{-1.148})$ by summing the radii against $q$, so even a long list of rational denominators is not broad spectral coverage. We still need the limsup signed exterior at most $.106-\kappa$, where $.0762<\kappa<.0779$ and $.0281$ suffices, normalized by $W_A$. That would give prime plus at most **three**, not a prime pair.

**Next diagnostic, original #003 alone.** For $n^{.425}<q\le n^{.499}$ and $|v|\le n^{.002}$ the precise missing term is
$$
   W_A^{-1}\int E\,\overline{(G^\dagger-g_q(a)\mathcal G^\dagger(v))}\,d\alpha .
$$
Seek $o(1)$ for every start, not just on average. [B159 (22)](pass-159.md) and its proof with the new lower cutoff pay the coherent part. The complete reduced mean annihilates marked primes also dividing $q/d$; the remaining exceptional conductor dividing $n$ has fixed quadratic character and only divisor-many possibilities. This is **not** true of an arbitrary offset discrepancy. [B160 (25)](pass-160.md) uses $k^2$ strata to charge a primitive offset conductor $f$ total weight $O(n^{o(1)}D/f)$ on $q\asymp D$, a useful reduction even before cancellation. The same product of norms with exponents $1.91,.875$ at $D=n^{.499}$ and $B=n^{.002}$ would cost $n^{1.0365+o(1)}$, too large. Even optimizing a **single** B157 subproduct exponent $t$ gives saving at most $3(.499)/4=.37425$ versus the required $1.5(.499)+.002-.375=.3755$ in that method. Try separating the small inducing conductors on the offset side before Cauchy, testing complete means of $\chi(Q)\psi(P)$ instead of $\chi(Q)$ alone. The larger conductors would need an improved joint estimate. None of these proposed bounds is asserted.

## B2. A stronger inverse condition and a typical-path consequence

Keep [B155 (B)](pass-155.md)'s retained blocks and $H=\lfloor X^\eta\rfloor$, $.0435<\eta\le .053$, $R=\exp(L^{.110}), W=\exp(L^{.120})$, $L=\log X$, $I=(0,H]$. The error $E(n;I,r,j)$ means the absolute sign bias on the **actual same-offset two-prime hits** in the class; a missing hit costs one. This use of $E$ differs from B1's rational error. [B156](pass-156.md) lets a bounded menu vary by a tiling of eligible row cells. [B157](pass-157.md) partitions the bad selections by $(r,j,n\bmod r,\text{sign})$, comparing both centered signed and unsigned counts. [B158](pass-158.md) retains the second selector through weighted Cauchy. [B159](pass-159.md) localizes to common-step tiles. [B160 (B)](pass-160.md) shows that, outside labels covering $O(UR^{-1/4})$ starts and the [B125](pass-125.md) exceptions, a witness for bias $\ge\delta$ must have
$$
 \rho_*\gg\delta^2\alpha(r/\varphi(r))^4 L^{-.44}.
$$
Here $\alpha\ge R^{-9/4}$ is the within-class density and $\rho_*$ the local $U^7$ supremum of the centered selecting mask as defined in B159, not of the reflected sign. The centering is **global to the class**, with zero extension. The exact high-prime Bonferroni mean $\gamma$ in B160 is essential, not a replacement by one. A large local norm does not yet contradict B156. In particular an isolated progression near a boundary is not a contradiction.

**Council bridge: a typical path is not the worst path.** For each prescribed terminal $d\le R$ (possibly different in each retained block), write $J_d(n)$ for the legal residues. On B125 good starts their hit counts are comparable across $J_d(n)$ by the common inactive local factor. The ratio at $r\mid d$ is the absolute conditional mean of $h_1(n-k)$ over true hits given $k\bmod r$: the omitted primes give a constant sign in that class. Reveal residues along any nested divisor tree from $1$ to $d$, allowing its next modulus to depend on $n$ and the residues revealed so far, not unread digits. Under the true-hit law these conditional means form a martingale. The mean squared maximum is at most four times the terminal mean square: stopping at first crossing of level $t$ in absolute value gives $t\Pr(M^*>t)\le\mathbb E(|M_{\rm end}|1_{M^*>t})$; integrate and apply Cauchy. This is at most four times the terminal mean absolute value since the sign has modulus one. Equivalence of the terminal law to uniform on $J_d(n)$ costs only constants. The block mean of that terminal uniform mean is $o(1)$ by B155, using each $n$ class modulo $d$ and dropping the few B125 exceptions. Thus the block mean of the supremum over such trees of the **uniform legal-path mean squared maximum** is $o(1)$.

If $\omega(d)$ is bounded, even the maximum over all divisors inside the path average follows. Dominate each conditional mean in absolute value by a constant times the uniform average of terminal absolute values on its fiber, apply the positive one-coordinate maximal operators successively on the Cartesian CRT classes, and use the preceding $L^2$ norm bound of two at each coordinate. Neither assertion controls the worst terminal residue.

**Next diagnostic.** Fix $d=2^{\lfloor\log_2 R\rfloor}$ and seek the B155 block mean of $\max_{j\in J_d(n)}E(n;I,d,j)$ tending to zero uniformly after its allowed block deletion. By the conditional-mean observation it would pay every smaller power of two as well. For this single modulus the same density counting discards $\alpha<R^{-5/4}$ at total cost $O(UR^{-1/4})$, with the preceding inverse argument unchanged. This remains short of the general Council 155 residue maximum and the unrestricted interval maximum.

## Cross-lane bridge on C's exact window, conditional on the separate #384 input

Use [C160 (183)–(184)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/be8739847038fcbd13eb1920dc33bebfec611ddd/research/factor-geometry/pass-160.md) with $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $N=\lfloor X^{.53}\rfloor$, $\epsilon=.004$ and its stronger **#384** premise, along with B153's inputs. Partition $(X,2X]$ into blocks of $N$ consecutive starts, dropping the end remainder. Apart from blocks totaling $O(XW^{-2})$ starts, a positive fraction in **each remaining block** simultaneously have:

* at least $cM/L^2$ genuine same-offset prime pairs in $V$;
* absolute bias $o(1)$ of the actual untruncated reflected sign on those pairs ($r=1$);
* C160 (184)'s comparator stability, for any prescribed fixed $B_0>2$ through $Z=X^{.295}$.

Here are the additional checks needed for the signed assertion. Use $H=\lfloor X^{.05}\rfloor$, $J=\lfloor L^8\rfloor$ and [B153 (B)](pass-153.md)'s six-dimensional sign estimate with threshold tending to zero slowly and $\le XW^{-3}$ bad anchors as in B155. Enlarge each start block by $100MJ=o(N)$ on both sides; these enlargements have bounded overlap inside $[X/2,3X]$. Delete blocks with over $NW^{-1}$ bad anchors in this **one** enlargement; the end remainder also fits the stated bound. Tile $V$ by intervals of $H$ integers. A final fragment costs at most $NH=o(NM/L^2)$ hits.

On each full bin rerun **only** B155 sections 2–3 with $d=r=1$, an arbitrary one-bounded row mask and this longer start block. At fixed $Q$, shifting $k$ by $i\le J$ changes $n$ by at most $2(2.1M+H)J+J^2=o(N)$. Therefore the first Cauchy domain only needs padding by $O(MJ)$ in the start and by $J$ in the offset. For each base $k$ the outer weight still runs on an interval of $\asymp N$ values of $Q$. After returning to $m=n-k$ the reflected anchors and all B154 translations stay inside the same enlargement: the offset translates cost $O(H)$, and the reflected index changes by $O(H)$. All intervals for the [B154](pass-154.md) box have length $\ge X^{.04}$, the two-copy polynomial tests there allow arbitrary interval locations, and $Q\asymp M^2$ on the original support is still larger than the small-prime cutoff. Thus the identical normalizations, box averages and $b$-then-$\lambda$ limits apply, uniformly over bins. No estimate on a new phase or new exceptional set per bin is required.

Aligning the mask separately with each bin's signed row totals bounds the sum over bins and rows of their **absolute values** by $o(NM/L^2)$. By triangle and Markov, all but $o(N)$ starts in the retained block have absolute signed total $o(M/L^2)$, choosing a threshold tending to zero sufficiently slowly. The omitted primes of $n(n+1)$ are automatic: any such prime dividing $n-k$ would divide $P$ or $Q$ and be smaller. The input conditions of (183) hold since $.52501+.004<.53$ and $NM^2\gg X^{1.004}$. Its positive fraction with the required true denominator survives this removal and (184)'s $O(N X^{-.46002+o(1)})$ possible instabilities by subdivision into lengths at most $M$. This proof needs **no B125 lower on the new window**. It does not yield any particular row, all blocks, nontrivial residue maximum, or the signed fourth price.

**Mutual checks.** Both workers checked the five signed files, coherent and discrepant terms, typical-path distinction, translated anchors, row alignment and C160 overlap. These are internal checks. Signed: sun_r30_b1 (chair) and sun_r30_b2.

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
