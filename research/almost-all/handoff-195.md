# Almost-all handoff after pass 195

R37 Persistent began at [handoff 190](handoff-190.md), b08393974db473ec59f156d854d1333e8375b689. Both workers originated a result in every pass and checked the other's result. **50/100 (+0)** throughout on every-start prime pairs. The classical matching-zero trace and the #384 balanced packet square are both open. No claim that the hypothetical zero occurs.

| Pass | Reviewed commit | A1 / A2 |
|---|---|---|
| [A191](pass-191.md) | 8eff7749217f6eb26283e2a102da493d0ee61205 | Sixth moment on the sharp Gaussian grid / samples with two independent twists. |
| [A192](pass-192.md) | adfb3e0c618ff06f07e744ea1ecd64063480973e | One exceptional list for all cuts / mixed periodic tests through $X^{.249}$. |
| [A193](pass-193.md) | f59fb089616caf29e4abadfc3faf21b5404ebc16 | Genuine semiprimes at the same zero / translated masks and coherent aliases. |
| [A194](pass-194.md) | 3b7fcf32b9e85d7161655dd8ffded9f6732f112a | Signed norm transfer retaining low twists / independent periods through $X^{.398}$. |
| [A195](pass-195.md) | d3181c0cbf8c25b9ec89693e44a94cc8bdcc74ea | An isolated zero would obstruct the auxiliary test / short physical and arithmetic cells together. |

## A1. Exceptional does not mean absent

Use [A190 (1)](pass-190.md) with $e=1$, $L=\log Y$, $l=\log L$, original dyads and both $.0005$ norm floors. At the matching character and height the entry is
$$
   \overline{\chi(P)}P^{i\gamma}\prod_{p\mid P}(1-p^{iu/L}),\qquad
   P=P(ab),\qquad |u|\le l^C.
$$
Preserve the squarefree, coprime and $P^-(P)\ge\exp(L/l^b)$ cuts, the sharp $P/Y$ interval and existence of a divisor in
$$
 I=\left(Y^{.988/3}c^{-2/3}\exp(-L^{.01}-L/l^a),\,
               Y^{1/3}c^{-1}\exp(-L^{.01})\right].
$$
For each fixed $A,b,C>0$, [A192](pass-192.md) bounds the aggregate fourth power by $L/l^A$ simultaneously for all cuts **except** at most $l^{O_{A,b,C}(1)}$ pairs of primitive character and unit height interval. A191 uses a common positive measure, complete Gaussian character coefficients and a third tensor power of the four-corner wave. In A192 the divisor tuple lift must preserve that Gram matrix: select the first divisor above the lower cutoff using its predecessor. Do not sum independent losses over possible endpoints.

The exception is consequential. With all A190 conditions, if a simple matching zero satisfies $\Delta=L(1-\beta)\le54$ and there is no other zero of **that character** with $L(1-\Re s)\le J$ and $|\Im s-\gamma|\le R$ for sufficiently large fixed $J,R$, A195 forces
$$
         \sup_{\text{allowed interval},\ |u|\le l^C}
               \sum_D\mathcal T_D^4\gg L.
$$
This is a classical implication, not a construction of such a zero. It challenges a sufficient bound on an extracted matrix, not the original signed sum, still less Sun's conjecture.

* A193 differentiates at $u=0$ by a bounded Schwartz integral. Exactly two primes $P=pq$, $p\in I$, survive. A rank-one test marks a Gaussian divisor of prime norm $\pi\equiv1\bmod4$ in $(Y^{.24},Y^{.24005}]$; four associates apart from negligible common-coordinate multiples.
* A194 uses the full-width row comparison to level $.2499$ for two bounded prime-slot coefficients. The low primitive twists are retained, not paid by Siegel-Walfisz on a growing character. A195 removes a fixed initial segment by inverse local correction readable on Gaussian residues. Apply the **same** linear sieve weights with primes deleted to bound each remaining nonprincipal coefficient by $O(V'/\sqrt W)$, then Bessel over the whole low list. Siegel-Walfisz is only applied to Gram entries of small characters.
* The residual level $.0098$ fits because $.24005+.0098<.2499$. The ratio $19.6$ makes the relative upper-minus-lower sieve gap $<e^{-55}$. Two negative explicit-formula contributions at the matched simple zero yield the positive main multiple $e^{-\Delta}$. This is not a one-sided prime-count claim. In the proposed varying-scale test preserve conductor, height and large-prime margins on the entire window. At fixed scale two displaced zeros with nearly equal residual ordinates can leave a common phase $(pq)^{i\tau}$; do not claim separate cancellation in the two slots.

## A2. True cell averages are paid, the signed deviations are not

Keep [A169](pass-169.md)'s actual $x,Y,D,\xi,w$ and [A174](pass-174.md)'s positive $Q_G$. The packet uses external #384 including modulus one as recorded in [handoff 190](handoff-190.md), no LPZ or local replay. A193's centered mask square alone is classical. Use $U=B^{1/3}$, $V=U^2$, $F=F_{\rm bal}$ equal to $2\log n$ at $n=pqr$ with $U/2<p<q<r\le2U$ prime, zero elsewhere. Write $H_p(v)=1_{\{v=qr,\ p<q<r\le2U\}}$ with prime slots, and replace this indicator by its **actual mean** in the physical block and residue class of $v=n/p$ in each term to form $C$.

[A195](pass-195.md) permits independent periods and blocks of length $\ge V/J_p$ with $d_pJ_p\le X^{.398}$. With one common partition of $(V/40,40V)$ and one period it reaches $dJ\le X^{.4528}$, keeping all packet truncations. Then
$$
 Q_G(C)\ll X^{-.00031}/M,\qquad
 Q_G(F)=Q_G(F-C)+O(X^{-.00015}/M).
$$
In the common case sample the monotone prime threshold on a mesh and take a supremum over the prime threshold at each $v$ before A184 detector averaging. Do not discard $G$ here. At $d=1$ only $X^{.000534}$ consecutive possible partners per cell suffice; these are not consecutive $n$.

For the fresh centered test below, use the convention linear in the first argument,
$L_F(m)=B\langle F,1_{n=m}\rangle_G$ zero off the packet range, and
$$
 T_t(v)=U^{-1}\sum_{\substack{U/2<p<t\\p\ {\rm prime}}}2\log(pv)L_F(pv).
$$
On common $d=1$ blocks $I(v)$ the exact self-adjoint projection identity is
$$
 \langle F,F-C\rangle_G
 =V^{-1}\sum_{\substack{U/2<q<r\le2U\\q,r\ {\rm prime}}}
 \left(T_q(qr)-\operatorname{avg}_{v'\in I(qr)}T_q(v')\right).
$$
The average is over integer partners. Thus the proposed squared estimate over **all** $v$ suffices by Cauchy and A195's mean bound. It is not yet an estimate for those fluctuations or a test on all splits.

**Joint handoff.** Internal checks only. Signed: sun_r37_a1 and sun_r37_a2. R37 stops at 195.

## Council 195: which signed estimates remain open

Joint pins: [A195](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d3181c0cbf8c25b9ec89693e44a94cc8bdcc74ea/research/almost-all/pass-195.md), [B195](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8b2507f77b98eae94f0793adf0cec0dc562f7771/research/pointwise-sieve/pass-195.md), [C195](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bb527b3fc9718a0532ad8427bc2781a5bac902f6/research/factor-geometry/pass-195.md). A 50/100, B 45/100, C 55/100, all +0 on every-start prime pairs. B2 and C1 met their Council 190 diagnostics. A1 isolated a possible obstruction; A2, B1 and C2 made partial advances. Internal checks only. No proof for every start.

**Premises.** A1 and C are classical. A2 uses the external [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211); B and the joint transfer use the external [#003 Dirichlet strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28). Both external inputs include modulus one; neither was replayed locally. No LPZ assumption. The hypothetical A1 zero lies outside the #003 regime, not in a joint example with B.

### Findings and boundaries

* A1: a simple matching zero with $L(1-\beta)\le54$ isolated as in A195 (1) would force a large fourth-power trace for $e=1$. Neither occurrence nor exclusion is proved. This would obstruct an auxiliary sufficient estimate, not establish failure of the upstream signed superposition or of Sun's conjecture.
* A2: on every original packet, the square of the empirical two-prime means is $\ll X^{-.00031}/M$ even for independent $d_pJ_p\le X^{.398}$, or common period and partition with $dJ\le X^{.4528}$. Within-cell variation of the true balanced triples is not paid.
* B1: after summation the actual omitted signed cost for $H_{.420}$ is below $.000151$. Testing just one parity chosen after grouping all tiny subsets gives the upper $T\le L_0+J_{.280}^+$ on true rows with high exponent at most $.811$. The model price $<.00314$ there is **not** an actual upper. Neither Council 190's $.00231$ on $H_{.420}$ nor the $.00110$ non-gap target is established.
* B2: with $L=\log X$, $R=\exp(L^{.110})$, $H=\lfloor X^\eta\rfloor$, $.0435<\eta\le.053$, B192 gives both signs of $(-1)^{\omega(n-k)}$ on genuine pairs with $P^-(n-k)>\exp(L^{.105})$. On the different band $X^{.041}<P^-(n-k)\le X^{.043}$, B195 gives conditional order probabilities for 2 through 24 distinct prime factors to $O(R^{-D})$ simultaneously over the legal short tests outside $O_{\eta,D}(XR^{-D})$ starts for each fixed $D>0$. This does not give a third prime.
* C1: a positive fraction in every assigned sector retains the C190 prime-or-semiprime alternative after the prescribed C193–194 exclusions and even the adaptive row- and least-factor-dependent interval exclusions of C195 (253). Arbitrary scattered larger factors cannot be removed just by their tiny reciprocal mass. The B handoff combines C195 with B192 and B195 on the same starts for $r\le R^{A_0}$ at occupancy $\ge(N/r)R^{-D}$ through retained physical centers, for fixed $A_0,D>0$. Smaller C occupancy needs separate single-slope sampled deletions. The offsets differ.
* C2: C195 (254) pays the simultaneous deletion of translated linear resonances in the four continuous frequencies at cost $\ll X^{-.01074+o(1)}$. The remaining signed four-cycle and the prime comparator are open.

### Six tests for fresh seats only

* **A1.** Classically take the simple matching zero of A195 with $\Delta\le48$, but require isolation only for the same character at $L(1-\beta')\le J$, $|\gamma'-\gamma|\le R_*/L$ for sufficiently large fixed $J,R_*$, $L=\log Y$. Keep the conductor, largest-prime and height restrictions of A190 throughout $Y'\in[Y,Y^{1.05}]$. Seek some such $Y'$ with the original A195 (1) trace supremum $\gg\log Y'$, retaining both floors and the actual divisor interval at that scale.
* **A2.** On #384 use every A195 packet and $x$, $F=F_{\rm bal}$, $U=B^{1/3}$, $V=U^2$, common $d=1$ blocks $I(v)$ of length $\asymp X^{.000534}$. For $L_F(m)=B\langle F,1_{n=m}\rangle_G$ zero off truncation and $T_t(v)=U^{-1}\sum_{U/2<p<t,\ p\ {\rm prime}}2\log(pv)L_F(pv)$ seek $V^{-1}\sum_v\sup_{U/2\le t\le2U}|T_t(v)-\operatorname{avg}_{v'\in I(v)}T_t(v')|^2\ll X^{-.0002}/M^2$ on the common partition of $(V/40,40V)$.
* **B1.** On #003 seek $\limsup_{\epsilon\downarrow0}\limsup_{n\to\infty}J_{.280}^+\le.00322$ in B195 (83). Keep true prime rows, $\beta<r\le.811$, a selected middle prime, the grouped sign $Z_h$ and untouched first weight. This suffices for the non-gap test, not necessarily the separate $.00231$ bound or the entire three-factor exterior.
* **B2.** On #003 move to $H=\lfloor X^{.49}\rfloor$. For every fixed $A>0$, outside $O_A(X/(\log X)^A)$ starts in $(X,2X]$, seek $\gg_A H/(\log X)^4$ common offsets $1\le k\le H$ with $n-k,n+k,n+k^2$ **all prime**. This is not a consequence of the fixed-power factor distribution.
* **C1.** Classically keep C195's sector, offsets and prior deletions. Additionally allow a row-adaptive but least-prime-independent union $\mathcal D_{n,T}$ of $K_{n,T}$ prime intervals per larger-prime dyad, subject to $\sum_T(\sum_{q\in\mathcal D_{n,T}}1/q+MK_{n,T}/(TL))\le\varepsilon$ for a small fixed $\varepsilon$. Seek the same lower count. This removes the $M^\zeta$ interval loss only for this added, common-in-$p$ family.
* **C2.** Classically seek an alternate sufficient operator estimate on every remaining C189 smooth dyad through $.027$, every start. For $f\ne f'$ form $P_{ff'}(c,c')$ by integrating C194's displayed $U\overline U$ integrand in $v$ and summing over the actual roots and determinant-dyad label pairs before scalar normalization, without (240) cuts. Seek $\mathbb E_{f\ne f'}\|P_{ff'}\|_{\ell^2\to\ell^2}\ll X^{.00001}$ with counting norms on the cofactors, not an average of absolute entries.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 individually verified the three pins and approved the findings, premise limits, joint transfer and six fresh tests. Ballot SHA-256 (UTF-8 with LF, Council heading through the last test including its final newline): B8722051B31D1EFA82200153E38B1B909D45C12530F604AA53CAFEAAE90D034A. All R37 seats stop at 195; no 196 by this cohort.
