# C155 council handoff: Four primes at equal gaps and an exterior test on each start

**R29 Persistent. C151–155 each 55/100 (+0).** The 25-factor diagnostic was met using C150’s external input. The stronger conclusions below use a separate GRH premise. Neither full arithmetic upper is proved. There is no all-start two-prime result or conclusion at square centers.

**Mutually checked commits:** [C151](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/01b79b2f70e80a4d261d73b9349186fb35c6d7c7) | [C152](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/14dd0aed3f141fb010f9858c85f0c9e036710f08) | [C153](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/579e26c2115580d26cb87ba8e55ca47850bde47b) | [C154](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/df3206a2f840ae017e2ebc5a80df03186ab60569) | [C155](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/608ffabdcce221453e3a178a406e966e773c6a95).

## C1. From the signed packet price to four actual primes

Keep [handoff 150](handoff-150.md)'s $W=\lceil X^{.7405}\rceil$, $U=\lceil X^{.585}\rceil$, $H=\lfloor\sqrt X\rfloor$, $h=\lfloor\lfloor X^{.24}\rfloor/4\rfloor$, $K=\lfloor X^{.1133}\rfloor$ and [C139](pass-139.md)'s masks and bands. The input is [C144](pass-144.md)'s **whole** signed composite vector $Y$. The [C149](pass-149.md) cell subtraction uses one pair of frequencies per atom, not one pair per cell. The goal $\mathcal E_K(Y-g)\ll X^{1.5869}$ would suffice for [C130 (123)](pass-130.md)'s median in short neighborhoods **after** squares.

* [C151 (165)](pass-151.md) rules out an arbitrary bilinear-coefficient proof even on balanced prime products. Many weak waves can cooperate inside one packet. [C154 (171)](pass-154.md) separately gives artificial sign-preserving errors as small as $O(X^{-.0383})$ relative to the coefficients, satisfying square-root linear bounds but breaking the packet price. Neither construction is $Y$.
* Under [C152 (167)](pass-152.md)'s separate external [primitive Dirichlet GRH premise](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L214), all cell tests already pass on $Y$ at exponent $.0425$ versus the maximum legal threshold exponent $.0387$. Thus **$g=0$ is forced** under either cell rule. The [external replay report](https://math.mit.edu/~drew/erh/index.html) checks formal challenges, not these deductions. We did not rebuild the proof.
* With that premise, [C153 (169)](pass-153.md) pays the actual squared packet cost on arcs about reduced $b/q$ through $q=X^{.24}$ of radii $X^{-.2067}q^{-3/2}\min(1,X^{.12}/q)$. This includes **all** packets meeting a $1/h$ neighborhood of a reduced $q\le X^{.022}$. Total arc length is only $O(X^{-.1467})$. A single list per mask and packet remains essential.
* [C155 (173)](pass-155.md) further gives an exact equivalent upper $\mathcal B-\mathcal U\ll X^{1.5869}$ with that premise. $\mathcal B$ is the weighted count of two pairs of actual primes having equal gap, minus the explicit mean. $\mathcal U$ is the nonnegative credit for mode pairs touched by the $K$ bands selected on $\Theta$ minus a Ramanujan model through $X^{.16}$, with the original smooth weights. **Seek the stronger untrimmed upper $\mathcal B\ll X^{1.5869}$ first**. Do not reject the original route if this stronger test proves too costly.

### Council bridge: it suffices to count well-separated four-prime parallelograms

The stronger test has no prime-model inputs. Put
$$
 \mathcal K(m,d)=v(m/X)^4\sum_j\omega_j(m)^2\omega_j(m+d)^2,
 \qquad C_*=\prod_p(1+(p-1)^{-3}).
$$
It is equivalent, up to the admitted error, to
$$
 4\sum_{X^{.086}<r<h}p_h(r)
  \sum_{\substack{X^{.5864}<d<2W\\(r,d)\le X^{.154}}}\;
  \sum_m \mathcal K(m,d)
      \prod_{z\in\{0,r,d,d+r\}}\Theta(m+z)
    \ \le\ C_* XW\!\int v(y)^4\,dy+O(X^{1.5869}).
$$
In the expansion of $C_j(r)^2$ in (173), reverse both pairs for negative $r$ and interchange their origins for negative difference $d$. This gives the factor four once equal origins are discarded. By the mask support $|d|<2W$. The close origins cost $O(X^{1.5864+o(1)})$ even counting all integer tuples. For the large gcd the number of pairs $r,d$ before weighting is $\ll hW\sum_{a>X^{.154}}a^{-2}$, so this costs $O(X^{1.5865+o(1)})$. Every retained tuple now has four distinct prime sites. Replacing the product of smooth weights by $\mathcal K$ costs $O(XW X^{o(1)}(h/W+W/X))$ by bounded overlap and derivatives. Finally $\int\omega^2=1$ by integrating the translated partition over a period, so $m_j=W v(jW/X)^2+O(W^2/X+1)$ and $\sum_j m_j^2=XW\int v^4+O(W^2+X)$. All errors fit. The goal is an upper at this precision, not merely an asymptotic without a rate.

[Team A's signed energy](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c85ed0d31968ac44bc11c562c4d7b36ce7a88b56/research/almost-all/pass-155.md) gives lower fractions exceeding $.65$ and $.00003$ on two families of arcs. We recomputed $.65505$ and $.00003394$ rounded down from its displayed density bounds. These are linear energy shares, not fourth-power prices. [B155 (14)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/44a5b0ab0b48b5434728ac12fd8c1ec88c4e1831/research/pointwise-sieve/pass-155.md) uses the displacement integral of C153 on a different product and window; its annular powers $3\nu-2+.374=.999$ or $3\nu-2+1.499=.999$ use the two different external premises respectively.

## C2. An all-start signed fourth price and an exterior with the actual comparator

Keep [handoff 150](handoff-150.md)'s exact signed target [C145 (154)](pass-145.md) with [C148 (160)](pass-148.md)'s complex squares and medium gate in both lines at $\gamma=.125$. Use all $X<n\le2X$, $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $Y=M^2$, $P=n+k$, $Q=n+k^2$, $N=M/\lceil X^{.02485}\rceil$, $\kappa=64\lceil X^{.02485}\rceil$, $\lambda=X^{-.00002}$, $B=2\log X$. No alteration of the [C120](pass-120.md) projection, positive-role composite training, $z=X^{1/2200000}$ candidates, [C113](pass-113.md) prices, [C114](pass-114.md) cutoff or full matched debit. Use one [C115](pass-115.md) family certified simultaneously, the [C135](pass-135.md) auxiliary sites and the original absence weights, independent uniform slots, unconditioned compatibility, positive pilot deficit and signed center. Do not take termwise absolutes.

* **Diagnostic met, not a substitute.** [C151 (166)](pass-151.md), using the external #003 input, gives $>.0069 U_*$ actual offsets with $\Omega(Q)\le25$ in the exact [C150](pass-150.md) sample at $Z_*=X^{1/980000}$ on every sufficiently large start. More than $.0024U_*$ have composite orders 4–25. [C152 (168)](pass-152.md), under the separate stronger #384 assumption, gives $>.040 U_a$ with $\Omega(Q)\le9$ at threshold $X^a$, $a=.0075$, where $U_a/U_*\sim1/7350$. Both require $P$ prime, $Q$ squarefree and $(Q,n+1)=1$; neither counts genuine hits alone.
* **Separate #384 route.** Keep [C153 (170)](pass-153.md)'s actual $A_{n,R}=\sum_{k\in V:P\ {\rm prime}}\sum_{d\le R}\mu(d)c_d(Q)/\varphi(d)-\lambda|\mathcal C_z^*(n)|$ at $R=X^{.0249}$, positive $\gg M/\log^2 X$ on every start. [C154 (172)](pass-154.md) removes rational cores through $R$ with dimensionless widths $W_d=\min(X^{.5495}/d^3,X^{.537}/d^2)$. [C155 (174)](pass-155.md) further removes annuli through $X^{.231}$ at the same actual comparator. Their centers are *not* removed. These are auxiliary multipliers on the full prime count, not changes to the original projection.

### Council extension: group the linear residue waves by reduced denominator before interpolation

Still conditional on C152's #384 input. Add the same periodized annuli at $X^{.231}<d\le X^{.267}$, with $\Psi_d(\beta)=\psi(Y\beta/X^{.002})-\psi(Y\beta/X^{.0005})$ for $\beta=\xi-a/d$, $(a,d)=1$. All supports at distinct centers remain disjoint: the outer dimensionless width times its denominator is $\ll X^{.537}$ in all ranges, so multiplying by any other denominator still gives $o(Y)$. Let $J^{++}_{n,R}$ use this extension in C155's $J^+_{n,R}$. Then
$$
     \sum_n(Bq)^4\mathbb E H^\circ\ll X^{1.0001}N^2
     \quad\Longleftrightarrow\quad
     \sum_n\big((-J^{++}_{n,R}-A_{n,R})/\kappa\big)_+^4
                     \ll X^{1.0001}N^2 .
$$
We prove the extra error bound for $d\asymp D$, $|Y\beta|\asymp T$ in these annuli. Use C155 notation, including normalized norms over **all** starts. The principal term of $\widehat g$ remains negligible. The $I_n\gamma_{d,a}$ pairing costs $\ll X^{o(1)}D$ in fourth norm by (174b), since $D^2\ll X$. We claim
$$
 \left\|\sum_{d,a}^*\int \Psi_d(\beta)F_{a,d}(\beta)
                      \overline{E_{n,d,a}(\beta)}\,d\beta\right\|_4
 \ll X^{o(1)}D^{3/2}T M^{-1/4}(1+D^2/M)^{1/4}.
$$
This costs at most $X^{.273495+o(1)}$ here and hence fits (174) after summing dyads. The Mellin estimates of (169a) and (174a) used below apply also at these moduli: their proofs require only polynomial conductor and the absence of nonunit primes in the shells.

For fixed $\beta$, take the residue discrepancy vector indexed by $b=P\bmod d$, with entries
$$
 u_{d,b}=e(\beta n)\!\!\sum_{k\in V:\ P\ {\rm prime},\ P\equiv b\bmod d}e(\beta k^2)
                    -1_{(b,d)=1}I_n(\beta)/\varphi(d).
$$
Its **unnormalized** additive Fourier value at $j/d=c/f$ reduced is independent of $d$:
$$
 p_{c/f}=e(\beta n)\sum_{k\in V:\ P\ {\rm prime}}e(\beta k^2+cP/f)
                        -I_n(\beta)\mu(f)/\varphi(f).
$$
The second term uses the uniform projection of units. Partition the Fourier coordinates by $f\asymp H$, and write $E^{[H]}$ for the corresponding part of $E$ after inverse transform and the quadratic residue push. By (174a)'s multiplicity estimate and Parseval in $a$ and $b$, the factors $d$ and $1/d$ cancel:
$$
 \sum_a^* |E^{[H]}_{n,d,a}|^2
    \ll X^{o(1)}s(d)\sum_{\substack{f\mid d\\f\asymp H}}\sum_c^* |p_{c/f}|^2,
 \qquad s(d)=\prod_{p^j\Vert d}p^{\lfloor j/2\rfloor}.
$$
The inverse piece need not be supported on units; the multiplicity bound applies to all classes. Put $P_H=\sum_{f\asymp H,c}^*|p_{c/f}|^2$. We have
$$
          \|P_H\|_1\ll X^{o(1)} H^2M,\qquad
          \|P_H\|_\infty\ll X^{o(1)}(M+H^2)M.
$$
For the first use (174a)'s displaced unit-class estimate at modulus $f$ **before** the quadratic push: $\sum_b\|u_{f,b}\|_2^2\ll X^{o(1)} M$. Additive Parseval costs $f$, then sum $f$. For the second, distinct reduced $c/f$ are spaced $\gg H^{-2}$. The unnormalized geometric-sum Gram matrix on $V$ has absolute row sums $O(M+H^2\log(2H))$. Apply its dual bound to the prime sequence of squared norm $O(M)$, absorbing $e(cn/f)$ into the outputs. The main terms separately cost $\ll X^{o(1)} M^2$ since $\sum_{f\asymp H}1/\varphi(f)\ll X^{o(1)}$.

Finally apply Cauchy to the pairing with $E^{[H]}$, moving $s(d)$ to the $F$ square. By C153 and $\sum_{d\asymp D}s(d)\ll D\log(2D)$ that square costs $\ll X^{o(1)}D^2T$. On the other side each $f$ repeats $O(D/H)$ times, leaving at most $X^{o(1)}(D/H)\int P_H\,d\beta$. The length is $O(T/Y)$, so the normalized second norm and supremum of this pairing are respectively at most
$$
        X^{o(1)}D^{3/2}T\sqrt{H/M},
        \qquad X^{o(1)}D^{3/2}T\sqrt{(1+H^2/M)/H}.
$$
Their geometric mean, summed in $H\ll D$, proves the claim. The same argument at $D=X^{.274},\,T=X^{.002}$ gives only $X^{.287495+o(1)}$, not the proposed $X^{.27490}$. The residual exterior is unpaid even within the range just proved; no upper of the required size for the signed fourth price is asserted.

**Technical signoff.** C2 checked C1's fourfold symmetry after excluding close origins, gcd tail, mask replacement, translated partition and parameter margins. C1 checked C2's displaced unit vector, reduced Fourier normalization, transfer of the square-root multiplicity, large-sieve and fourth-norm exponents, annular spacing and comparator. Both checked the source distinction and cross-lane caveats. These are internal checks, not independent certification. Signed: sun_r29_c1 and sun_r29_c2.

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
