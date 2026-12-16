# C299: A true initial cofactor debit and a signed test for the remaining correlations

**R53 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 290](handoff-290.md), [C298](pass-298.md). These deductions use external #384 (primitive Dirichlet GRH including modulus one), not #003. The original A011-deficient names, $2X$ only by that test, remain unaltered. No previously unresolved start is certified.

## C1. Pricing a thin first band removes all shared-factor terms from a marked cubic box

Keep the single $b=.0100$ cut of [C290 (420)](pass-290.md). Split the actual marks at $q=X^a$ into $\mathcal I_-$ including equality and $\mathcal I_+$ above it. Here are two **alternative**, nonadditive choices. Subscripts on $K,E$ mean the exact original [C291](pass-291.md) sums on these subintervals. All entries are in $B_n^{\rm sh}$ units.

| $a$ | gross $K_-+E_-$ upper | $K_-$ lower | $E_-$ upper | sufficient $E_+$ upper, still required |
| --- | ---: | ---: | ---: | ---: |
| $.01003$ | $.095243$ | $.003024$ | $.09222$ | $.15777$ |
| $.01008$ | $.253350$ | $.008045$ | $.24531$ | $.00468$ |

Indeed [C289](pass-289.md)'s joint sieve at the real $q$ progression with both $P$ and $Q/q$ prime gives the [C290](pass-290.md) bound with $\log(1.1)$ replaced by $\log(a/.010)$, since the moving root mass and radius $\ge.257$ hold on each such subinterval. By (423) the core constant uses $\log\frac{a(\kappa-.010)}{.010(\kappa-a)}$. For either logarithm at argument $r$, set $u=(r-1)/(r+1)$ and use $2(u+u^3/3)$ below, $2(u+u^3/(3(1-u^2)))$ above. At $\kappa=1.05002$ the two gross constants $2\kappa\log(a/.010)/.257^2$ are below $.09524276,.25334942$; both retain slack after the tiny fixed count error and $o(1)$. These are **upper bounds**, not measured losses. Even the first option spends a large part of the allowed $.250$ on a small initial segment. The original allowance is not enlarged.

**One marked box of the remaining annulus.** Restrict (431)–(435) throughout to $\mathcal I_+$, writing $\rho_+$ for its radial sum. These proofs apply unchanged: a further fixed mark endpoint preserves every prime-prefix and signed interval argument. Take $f=g=q\ell\in(S/2,S]$ with $q\in\mathcal I_+$ and $\ell$ a prime, $S=X^{.030}$. Then $\ell\gg X^{.019}$, so $q$ is the unique band mark, $B_f=1$, and the literal weight is $\rho_*(Q)$ restricted to this upper band **minus** $w_q(Q)$, i.e. $\rho_+(Q)-w_q(Q)$. Here the two centered start factors $H_qH_\ell$ of (435) can be replaced in total by $h_qh_\ell$ at cost $M X^{-.005+o(1)}$. For each fixed auxiliary $P$, sum $\bar h_q$ first when present, with $\ell$ fixed and $S/2<q\ell\le S$; the signed character and bounded-variation estimate of (435) applies. For the term containing only $\bar h_\ell$ fix $q$ and use the same estimate above $X^{.019}/2$. The other factors sum absolutely at subpower cost by the harmonic and physical divisor bounds.

Fix [C263](pass-263.md)'s three ordered cube-root prime dyads and keep the physical $P\in n+V$ with $2/3!$ as in C298. In the transformed full-slot product define
\[
 L_f(t)=X^{-1/2}\sum_U a(U)U^{it}h_q(n,U)h_\ell(n,U),\qquad
 \mathcal L(u)=\{f\text{ as above}:q\le X^u\}.
\]
Here $U$ denotes the ordered product, $a(U)$ its true multiplicity. Each $h_p$ has zero unit mean, absolute character coefficient sum $O(1)$ and vanishes on nonunits. Thus $L_f(t)\ll X^{o(1)}$ by the genuine shifted prime bounds, retaining also the correct exceptional roots. The following signed upper, uniformly for $a\le u\le.011$, would pay this one box:
\[
 \sum_{\substack{f,f'\in\mathcal L(u)\\(f,f')=1}}
       \int E(t)\overline{L_f(t)} L_{f'}(t)\,dt
             \ \le\ X^{.060-a+o(1)} .                                  \tag{437}
\]
The height envelope $E$ is C267's, not the cofactor exterior $E_n$. The ordered sum is real. All noncoprime terms are paid: pairs sharing $q$ number $\ll S^2\sum_{q>X^a}q^{-2}\ll X^{.060-a}$, and those sharing $\ell$ number $\ll S^2 X^{-.019}$. This includes the diagonal. Hence (437) is equivalent at its exponent to that upper on the whole squared norm of the prefix sum of $L_f$.

For the true transforms, integrate by parts in $\log_X q$ to retain $w_q$. Both $w_{X^u}$ and its parameter derivative have bounded scaled radial derivatives, so their transformed windows and that for $\rho_+$ are each dominated on the common band by a fixed multiple of $E$. Cauchy in height on each prefix, including the original $X^{1/2}$, gives $X^{.5+(.060-a)/2+o(1)}$, respectively $X^{.524985+o(1)}$ or $X^{.52496+o(1)}$, **both fee-small**. C263's lower-height, repeated-slot and endpoint costs still fit since the sum of absolute character costs is $\ll S X^{o(1)}$ and the physical coefficient sum is divisor-bounded before smoothing. This separate marked test does not alter C2's thresholds.

The available separate estimate in (437) is only $X^{.060+o(1)}$. Even a proof would leave the other annulus terms and $\sum_k'((1-\mathcal P_S)b_+)(Q)$, with [C293](pass-293.md)'s $\Delta_{n,+}$ kept in $E_+$. Neither a bound for the last column nor the full complementary loss has been obtained.

## C2. Two different necessary signatures on a genuinely unresolved name

Retain [C297 (434)](pass-297.md)'s exact root list, $m_p,J,H$ and [C298](pass-298.md)'s character frame under #384, with $0<\epsilon<.01$. No assertion below assumes an unresolved name exists.

**Failure of the stronger same-root comparison.** If $J\mathcal T_n\ge X^{.04990+\epsilon}$ at arbitrarily large scales, C297 before projection gives
\[
 J\sum_{p,b}\|A^0_{p,b}\|^2\gg X^{.04990+\epsilon},
 \qquad J\ge X^{.02495+\epsilon/2-o(1)} .
\]
Indeed the errors are below the displayed power and each squared norm is $X^{o(1)}$ at most. At least $X^{.04990+\epsilon-o(1)}/J$ distinct bad split primes then have a genuine root $b$ with $\|A^0_{p,b}\|\gg X^{.02495+\epsilon/2}/J$: smaller roots together can absorb at most half by choosing the constant small. For each such root, at least $S X^{.02495+\epsilon/2-o(1)}/J$ characters satisfy
\[
 \Re\big(\chi(b)\langle u_a,h_{a;b}\rangle\big)\ge\tfrac12\|A^0_{p,b}\|.
\]
This follows from the exact mean in (434) and the subpower cap; negative terms cannot supply that mean. Also $\sum_{p\in\mathcal B(n)}m_p>J X^{.00982}$ forces the raw common test to fail by a power. The converse does not follow.

**Failure of the actual bad-root norm would require more.** Put $a=(p,\chi)$ with $p\in\mathcal B(n)$ and $\chi\ne1$, and
\[
 d_a=-\frac{Sp}{(p-1)^2}\sum_{b\in\mathcal R_p(n)}\overline{\chi(b)},
 \qquad \mathcal W_n=\left\|S^{-1}\sum_a d_a Z_a\right\|_{L^2(E)}^2 .
\]
This is the actual squared bad-root norm, not $J\mathcal T_n$. If $\mathcal W_n\ge X^{.04990+\epsilon}$ at arbitrarily large scales, a graph as in (436) must exist **entirely on these bad labels**, now with
\[
 \begin{gathered}
 D\le \Re(\overline{d_a}d_{a'} I_{aa'})<2D,\qquad
 D\ge X^{.04990+\epsilon/2}/J^2,\\
 \#\mathrm{edges}\ge S^2 X^{.09980+\epsilon}/J^2,\qquad
 \deg_{\min}\ge S X^{.09980}/J^3 ,                                      \tag{438}
 \end{gathered}
\]
where only nonisolated vertices count. Keep (436)'s competitor sum on each oriented edge with this $D$ and the original unweighted $M_j$. The first line replaces the unsigned dyadic test, not both tests at once.

To prove this, the same-prime part costs $J X^{o(1)}$ by the own-block trace. The **positive** real edge mass before division by $S^2$ is therefore $\gg S^2 X^{.04990+\epsilon}$. There are $O(J^2 S^2)$ edges, so discarding entries below twice the lower cutoff for $D$ loses a vanishing fraction. Pick a dyadic band with $mD\ge S^2 X^{.04990+7\epsilon/8}$. Since $|d_a|=O(1)$, use (436)'s same retention probability $D^2 X^{-\epsilon/4}$ and both competitor estimates. The expected retained count before the negligible bad fraction is at least $S^2 X^{.09980+9\epsilon/8}/J^2$. Pruning below the stated degree costs only $O(S^2 X^{.09980}/J^2)$ by the $O(JS)$ vertices. This proves (438), requiring at least $X^{.00980}$ different prime moduli in each surviving neighborhood even at $J=S$ as a worst-case upper scale.

The exact positive signs in (438) are additional information. A failure of (412) alone need not produce them: its same-root Cauchy test is sufficient, not necessary. Neither signature has been ruled out for all actual names.

**Mutual checks.** C2 checked both nonadditive subband prices, the two actual progression weights, repeated-factor counts and the transformed thresholds in (437). C1 checked the unprojected root mean, dependence on $J$, positive signed dyad, graph thinning and degree pruning in (438). No power failure or exclusion of one was established. Signed: sun_r53_c1 and sun_r53_c2.
