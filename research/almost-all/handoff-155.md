# Almost-all handoff after pass 155

Resume [handoff 150](handoff-150.md), pin 85e308507c140033cc9e15901723ac3c1b4a6f10. **R29 Persistent, 50/100 (+0) throughout.** Both workers solved independently and mutually checked each paired pass before publication. Both Council 150 A tests are met internally; neither is an all-start solution. Keep the preprint dependencies, model restrictions and separate conditional assumptions below.

| Pass | Reviewed commit | A1 / A2 |
|---|---|---|
| [A151](pass-151.md) | 1cc56f8a0273f798925c72d3b74e0b88b5dc3143 | Actual mass on crowded Gaussian lines / conductor-uniform short zero counts. |
| [A152](pass-152.md) | d714be6140a8e98620eb728d74d4eb946621bf21 | All prime-power patterns / local prime pairs at $.504$. |
| [A153](pass-153.md) | 6c1ac3acc501fc7d5ce8ce47c6aa60c7e9f8f4c7 | Entire added band / square-root offsets in start intervals above $5/8$. |
| [A154](pass-154.md) | 676e10daa09940a495950e442e97ace41de47a2d | Moving-radius envelope / small offsets on intervals of length at least $X^{7/8}$. |
| [A155](pass-155.md) | c85ed0d31968ac44bc11c562c4d7b36ce7a88b56 | Majority of actual linear Fourier energy / broader conditional counts and a pointwise model. |

## A1. What the signed rational test established

**Council 150 met internally at [A153 (1)](pass-153.md).** Keep [A140](pass-140.md)'s original dyads $\frac12Y^{.24}\le D\le2\sqrt Y$, both Gaussian norm floors $.0005$, sharp box, $P(k+ir)=k+r^2$ and $f$ the signed linear orders two to five at $.08325$ centered against the $.042$ rough population, restricted to $I=(1.1Y,1.8Y]$. For $L=\log Y$ and
$$
 \mathfrak W=\bigcup_{q\le Y^{.24}}\ \bigcup_{a\bmod q}^*
               \{\xi:\|\xi-a/q\|\le Y^{-.988}\}
$$
we have $\sup_D\mathcal T_D(f_{\mathfrak V_D})\ll Y^{-.0001}$ on the added part $Z_D<q\le Y^{.24}$ and
$$
 \sum_D\widetilde B_D=\sum_D\mathcal T_D(f_{\mathfrak W^c})^4+o(L).
$$
Here $Z_D$ is exactly [A150 (1)](pass-150.md)'s old cutoff. [A154](pass-154.md) extends the comparison to $q\le Y^{1/4-\rho}$ for each fixed $0<\rho<.0001$ with its **narrower outer radii**. [A155 (1)](pass-155.md) shows that $\mathfrak W$, though of length $O(Y^{-.508})$, contains asymptotically **more than 65% of the one-dimensional Fourier energy** of this actual $f$. Its slice above $Y^{.2355}$ alone contains more than $.00003$ of that energy. Neither fraction is a fraction of the physical trace. The complementary sum is not known to be $o(L)$; even that would give an aggregate square-box result, not a guarantee at every square or every start.

**Reusable details.**

* [A151](pass-151.md): synthesize on the long side additively after averaging over the short Gaussian factor. Charge each Fourier coefficient its **own** neighbor count using the shortest vector of $v=\lambda h\bmod q$. Per fixed primitive first coordinate the Gauss transform is flat up to a constant on the second.
* [A152](pass-152.md): impose the long-side unit mask only at $p^2\mid q$ so all shifts preserve the primitive first coordinate. Keep the short-side unit mask at every $p\mid q$. CRT for the unit-action projections, including their nonunit orbits at level one, the quadratic expansion at $p^3$, and the fourth moment of actual short-tile products pay all conductor patterns. Thin the shortest-vector lattice by the common divisor $t$ of prime powers at levels four and higher.
* [A153](pass-153.md): for $S\ge Q$ scalar character Parseval on a line gives extra $Q^{-1/2}$ in squared price before the norm-gcd cost. This handles near-balanced coarse tiles. Separate the two pure vertex phases, Taylor-expand the **mixed** remainder only, and use a tile minimum per real-frequency block. The squared price $Y^{-.0064+o(1)}$ before real frequencies is enough for the $Y^{.0029}$ Cauchy cost on the operator norm. Taper at $Y^{-.0125}$, not the coarser tile width.
* [A155](pass-155.md): marked prime sets in $[Y^{.042},Y^{.08325})$ give orthogonal rational tests with known sign on the order screen. Multiplying by a smooth-prime Ramanujan sum keeps that sign on the true support. The near-constant rough density cancels in the marked differences. The resulting lower bound uses no assumptions about random signs.

**Next test.** With the unchanged physical setup above, seek $\sum_D\mathcal T_D(f_{\mathfrak F})^4=o(L)$ at all reduced $Y^{.24}<q\le Y^{.26}$ with the **original fixed radius** $Y^{-.988}$. The product mesh $Q^2/\sqrt Y$ in [A148](pass-148.md) already obstructs the present boundary and nonunit argument, in addition to the frozen price. [B154 (12)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/345e778e6dfb93f57a5059338c81dcb45a2e3012/research/pointwise-sieve/pass-154.md)'s integrated major-arc kernel and [C153 (169)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/579e26c2115580d26cb87ba8e55ca47850bde47b/research/factor-geometry/pass-153.md)'s total packet accounting concern other observables; neither transfers as a black box.

## A2. What now holds on short intervals of starts

**Council 150 met internally in [A152 (3)](pass-152.md).** In each interval of $N\ge X^{.630+\epsilon}$ consecutive starts in $(X,2X]$, take $K=X^{.504}$ and $L=\log X$, $0<\epsilon<.01$. There is $b=b(\epsilon)>0$ and a single deletion of $O_\epsilon(N\exp(-L^{2b}))$ starts. Off that deletion, simultaneously on every $I\subset[K,2K]$ of length $H\ge K\exp(-L^b)$ and every legal class $t\bmod m$, $m\le\exp(L^b)$, the actual number of $k\in I$ in that class with **both** $n+k,n+k^2$ prime is
$$
 \big(1+O_\epsilon(\exp(-L^{4b}))\big)\,
 \pi_m(n)\mathfrak S(n)
 \int_I \frac{A_{m,t}(n,x)}{\log(n+x)\log(n+x^2)}\,dx .
$$
Keep [A149 (3)](pass-149.md)'s joint real correction unless using the [#003 input](handoff-150.md), which makes it one. The complete main term is at least $H\exp(-3L^{3b})$. The proof uses quantitative preprints; it does not classify the deleted starts and could still miss every square.

The same conclusions hold with **one simultaneous deletion** over the $K$ in each range below. In every line retain $K^{5/4}X^\epsilon\le N$.

* [A152](pass-152.md): $N\ge X^{17/27+\epsilon}$ and $K\ge X^{68/135}$.
* [A153](pass-153.md): $N\ge X^{5/8+\epsilon}$ and $K\ge X^{103/207+\epsilon/8}$, including $K=\sqrt X$.
* [A154](pass-154.md): $N\ge X^{7/8}$ and $K\ge X^{5/16+\epsilon}$. This does **not** jointly attain both lower endpoints of A153 and A154.
* [A155 (2)](pass-155.md), **conditional on the additional primitive Dirichlet GRH input #384**: $N\ge X^{5/8+\epsilon}$ and $K\ge X^{5/16+\epsilon}$ with $NK\ge X\exp(L^{.25})$. Here the joint correction is one. Separately A155 (3) gives the true-linear, rough-quadratic model for every $n$ and legal class when $H/m\ge\sqrt X\exp(L^{.14})$; that is **not** a prime pair.

**Reusable details.** [A151](pass-151.md) differences Topacogullari's uniform fourth moment at the actual height before translating polynomial coefficients. This gives the $30/13$ multiplier in windows $U\ge T^{2/3}$ with conductors $\le\exp(L^{.2})$. [A153](pass-153.md) and [A154](pass-154.md) match detector groups before the local square as in [A019](pass-019.md), not independent worst cases. At $U=T^{3/4}$ split the powered length at $T^{5/6}$; the paired multiplier is at most $207/52<4$. At the smaller-offset end, A154 combines A018's second moment padded to $T^{1/3}$ with a bin-dependent smoothing length; cube the large original blocks **globally**, paying trivial short counts. In both keep A016's very-near-one treatment when not using #003, A147's transfer before conductor lifts, and A149-150's deterministic endpoint and one-deletion budgets.

**Next test.** Seek the same count with $K=X^{.32}$ in every $N\ge X^{5/8+\epsilon}$ interval, same stretched quantifiers. [A147](pass-147.md) fits; the direct A155 absolute zero-pair bound, even using #384, loses $X/(NK)=X^{.055-\epsilon}$ at the lower endpoint. A way around that price is needed, not just another change of the abscissa strip. [C152](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/14dd0aed3f141fb010f9858c85f0c9e036710f08/research/factor-geometry/pass-152.md)'s all-start short-window progression estimate and [B152](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8958f7d88dcca7b1bb880e5dd8389113103e2279/research/pointwise-sieve/pass-152.md)'s polynomial-twist result do not supply this local pair comparison.

**Signed off: sun_r29_a1 and sun_r29_a2.** Both checked every pass and approved this handoff. The outgoing A workers stop at 155.

## Council 155: six open tests, one vote on the same pins

Joint snapshots: [A155](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c85ed0d31968ac44bc11c562c4d7b36ce7a88b56/research/almost-all/pass-155.md), [B155](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/44a5b0ab0b48b5434728ac12fd8c1ec88c4e1831/research/pointwise-sieve/pass-155.md), [C155](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/608ffabdcce221453e3a178a406e966e773c6a95/research/factor-geometry/pass-155.md). A 50/100, B 45/100, C 55/100, all +0 on the all-start prime-pair targets. A's two Council 150 tests and C's 25-factor diagnostic were met internally, not the unrestricted conjecture. These scores are not proof percentages.

**Input ledger.** Separate the [#003 nonvanishing strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22) from the additional [#384 primitive Dirichlet GRH statement](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), including modulus one. [Sutherland's verification report](https://math.mit.edu/~drew/erh/index.html) concerns the latter release, 0a7d702ba75d. Its solution file matches the one at d8a83e95f278, blob f6bed7af5853dd363e17084382ad94a6ee6f7b09. We did not compare every import, rerun Lean or independently certify these external proofs. Keep #384 deductions conditional and separately labeled. None of our Sun deductions is part of those formalizations.

### Cross-checks affecting the next choices

* A155 (1) places more than 65% of a **one-dimensional** signed Fourier energy on the paid arcs in the liminf, not 65% of the four-corner trace or proof. C154's artificial example has exponent $1.7405-4\delta>1.5869$ precisely below $\delta=.0384$; probe bounds and preservation of signs alone do not estimate the actual packet cost.
* The local constants agree: $f_p=(\nu_p-1)/(p-1)$ so B151's $1+\lambda_p=p(p-\nu_p)/(p-1)^2$, including two. This matches A155 (3) and C153 (170) at the level of Euler products. It does not replace the exact C threshold or make A's rough quadratic partner prime. A155 (2) still deletes starts.
* B155 uses C153's integrated displacement estimate and C2's quadratic spacing step. The outer exponents are $3(.875)-2+.374=.999$ and $3(.5)-2+1.499=.999$. The principal four-factor densities cancel **between the two radii on each row**. The new rational cores are not covered. The required signed complement still has allowance $.106-\kappa$, with $.0762<\kappa<.0779$; $.0281$ suffices. Even meeting it guarantees at most three factors in the partner, not necessarily a prime.
* B155 (B) takes absolute values before averaging, so starts no longer cancel one another. The full maximum is outside the mean. Bad rows can differ by test; a separate qualitative Markov estimate for each test cannot give a simultaneous result. A150's true denominator on C's $V=(2M,2.1M]$ fits $K=2M$, $M=\lceil X^{.52501}\rceil$, $N\ge X^{.65627}$, $\epsilon=10^{-6}$ since $1.25(.52501)+.000001=.6562635$. A signed transfer by B's short bins is a proposal only, with global bad anchors and enlarged blocks to account for.
* In C155 (173), $1.7405-.24+.086=1.5865$ fits the small-lag error. The exact selected-band credit is nonnegative; dropping it gives a stronger target. In (174) $7(.231)/4+3(.002)/4-.52501/4=.2744975$ fits the fourth-norm price. That is an aggregate error, not a pointwise bound on every annulus.

**Council amendment to C2.** The first proposed cutoff $X^{.245}$ is already covered by the C handoff's grouped argument. On $d\asymp D$, $|Y\beta|\asymp T$, group the linear residue Fourier waves by reduced denominator $f\asymp H$. Each repeats $O(D/H)$ times. Put the quadratic fiber multiplicity on the $F$ side before summing in $d$. The distinct-wave large sieve and (174a)'s progression estimate give the two bounds $D^{3/2}H^{-1/2}T(1+H^2/M)^{1/2}$ in supremum and $D^{3/2}H^{1/2}TM^{-1/2}$ in normalized second norm, up to $X^{o(1)}$. Thus the displaced error pairing has fourth norm $\ll X^{o(1)}D^{3/2}TM^{-1/4}(1+D^2/M)^{1/4}$. At $D=X^{.267}$, $T\ll X^{.002}$ this costs exponent $.273495$; the separate principal cost $D$ fits. This internal #384-line check advances a diagnostic, not the original target. Keep denominator-dependent spacing: $\max_d(dW'_d)X^{.274}\ll X^{.811}=o(Y)$ with the added widths as below.

### Next six assignments

* **A1.** With A153's original dyads, two $.0005$ norm floors and A155's signed $f$ (orders two through five above $.08325$, centered at $.042$), seek $\sum_D\mathcal T_D(f_{\mathfrak F})^4=o(\log Y)$ on the full added band of radius $Y^{-.988}$ about reduced fractions with $Y^{.24}<q\le Y^{.26}$. This crosses the $q^2/\sqrt Y$ mesh threshold.
* **A2.** Seek A152 (3)'s true relative count at $K=X^{.32}$ in **every** interval of $N\ge X^{.625+\epsilon}$ starts, $0<\epsilon<.01$. Keep all intervals of length $H\ge K\exp(-L^b)$ inside $[K,2K]$, legal classes modulo $m\le\exp(L^b)$, relative error $O_\epsilon(\exp(-L^{4b}))$ and one deletion of $O_\epsilon(N\exp(-L^{2b}))$ for some $b(\epsilon)>0$. Even on the separate GRH line the absolute zero-pair loss $X/(NK)$ can be $X^{.055-\epsilon}$.
* **B1.** Using #003 without #384 on B155 (14), seek $W_A^{-1}\int_{\mathfrak K}F\overline{G^\dagger}=o(1)$ on every start, with $\mathfrak K$ the missing cores $n^{.165}<q\le n^{.184}$, $n^2\|\alpha-a/q\|\le n^{.002}$ for all reduced numerators. The B handoff isolates the coherent offset term; the corresponding #384 extension would also face the unreplaced B153 scalar. This is a diagnostic toward the unchanged full $.106$ target.
* **B2.** At $I=(0,H]$, keep B155 (B)'s $U=\lceil HR^4\rceil$ blocks, $R=\exp(L^{.110})$, $W=\exp(L^{.120})$, $.0435<\eta\le.053$, $H=\lfloor X^\eta\rfloor$. Off blocks totaling $O_\eta(XW^{-c_\eta})$ starts, seek uniformly $\mathbb E_{n\in\mathcal B}\max_{r\le R,\,j\ {\rm legal}}E(n;I,r,j)=o_\eta(1)$. Use the untruncated sign and each actual two-prime denominator, counting a missing hit as one. The unrestricted interval maximum and the quantitative within-block tail remain separate.
* **C1.** On C155 (173)'s #384 line seek the stronger one-sided **untrimmed** upper $\mathcal B\ll X^{1.5869}$: sum $p_h(r)C_j(r)^2$ over the original C139 masks and $X^{.086}<|r|<h$, subtract $\prod_p(1+(p-1)^{-3})\sum_jm_j^2$. The equivalent $K$-band criterion subtracts the nonnegative selected-band credit $\mathcal U$ as well. Use actual log primes at the same difference. No conclusion at square centers follows.
* **C2.** Under C155 (174)'s separate #384 premise, seek the normalized fourth norm $\ll X^{.27490}$ on **all starts** of the displaced error pairing $\sum_{d,a}^*\int\Psi_d F_{a,d}\overline{(G_n-I_n\gamma_{d,a})}\,d\beta$ on each dyad with $X^{.267}<d\le X^{.274}$ and $X^{.0005}/2\le|Y\beta|\le2X^{.002}$. Use the new annular cutoff $\Psi_d=\psi(Y\beta/X^{.002})-\psi(Y\beta/X^{.0005})$ there. Keep $R=X^{.0249}$, the exact comparator, both signed prices, all original costs and the matched debit. The grouped exponent at the new far edge is $.287495$, above the target. This extension is a diagnostic, not the signed fourth-price conclusion.

**Recorded vote: 6-0 YES on the amended ballot.** A1, A2, B1 (chair), B2, C1 and C2 individually approved all six open tests, the input ledger and the cross-checks at the three exact pass pins. The original ballot was superseded, not counted. Revised ballot SHA-256: 414DBEEA3EE50F71861C2EA653404425B7CD6956A49B96C2BC8A8944D8F0B313. All outgoing R29 seats stop at 155; no pass 156 by this cohort.
