# C335: Partial sieve response and the remaining distinct-modulus correlations

**R57 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [C334](pass-334.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Recover the actual square response when a smaller quadratic prime is present

On the **same** $(3,2)$ family $\mathcal T$ of [C334 (506)](pass-334.md), retain $A=.3331$, $R=.09022$, the linear fractional cover and $F$. Then uniformly eventually
\[
 0\le \sum_{\mathcal T}FC<.00783B,\qquad
 N_+\le(.206239+.000036+.01893+.00783)B+
 D_{527}^F(\mathcal R'\setminus(\mathcal U^+\cup\mathcal T)).           \tag{508}
\]
This replaces the $.01547B$ price. It uses a nonzero square on some sites that fail the square's survival test.

**Response of the first square.** Keep the original marks $q,p$ from (506), with $p\mid P$. For the [C087](pass-087.md) joint square let $v_\ell=1/\ell+(1-1/\ell)a_\ell$ off the marks, $h_\ell=v_\ell/(1-v_\ell)$. Let $\mathcal G(b)$ sum squarefree $h_m$ over $m\le X^b$ off the marks. By [C283](pass-283.md)'s downward inversion, the minimizing weights have $\lambda_1=1$ and
\[
 \lambda_\ell=-\frac{\mathcal G^{(\ell)}(R-z)}
                         {(1-v_\ell)\mathcal G(R)},\qquad
 z=\log_X\ell\in[\alpha,R],
\]
where the superscript also omits $\ell$. Uniformly, $\lambda_\ell=-(1-z/R)^2+o(1)$.

Indeed, normalize the products through $X^R$ by $\prod_{s\le X^R,\ s\nmid qp}(1-v_s)$ over primes. Then $\mathcal G(b)$ times this factor for $0\le b\le R$ is the distribution function at $b/R$ of the sum of independent labels $\log_{X^R}s$ present with probabilities $v_s$. This represents the dual only. In [C284](pass-284.md)'s Laplace computation the limiting exponent doubles, since $v_s=1/s+a_s-a_s/s$ and omissions of large marks cost $o(1)$. Thus the limit is the convolution of two of its laws, of distribution function $e^{-2\gamma_{\rm E}}u^2/2$ on $[0,1]$. Continuity gives uniform convergence; omitting $\ell$ changes normalized masses by $o(1)$. The ratio proves the assertion.

**Pay just the shortfall.** Use $2/3$ times that first square on all sites. When $z>R$ for the smaller $y$ log the weight is $2/3$. When $z\le R$ there is exactly one hit off the marks, so with $u=z/R$ the weight is $(2/3)(2u-u^2)^2+o(1)$. Against C334's $4z$ cap the shortfall is at most
\[
                   4z(1-6u)_+ +o(1).
\]
Indeed $u(2-u)^2\ge121/216>6R$ on $[1/6,1]$, and $(2-u)^2\ge121/36>36R$ below it. Apply C334's extra-mark square only to this positive remainder, with the uniform $o(1)$ covered through $R$ since $z>\alpha$ and the total marked upper there is bounded.

Thus in (506)'s last display replace $8/R$ by at most
\[
 \int_0^{R/6}\frac{4(1-6z/R)}{(R-z/2)^2}\,dz
 \le \frac{1}{3R(11/12)^2}.
\]
The resulting bound is $<.007825$. The full common restoration is still charged once.

**335 gate.** The specified least-$y$ family was paid in [C331](pass-331.md), then included in [C333](pass-333.md)'s larger $.01893B$ upper. Adding only (508)'s disjoint family leaves a sufficient $.01790B$ on the remaining weighted sum. This is still unproved, as is the original unsplit (498). Both signs of the remaining $(2,3)$ and the real $(3,2)$ charge must be considered alongside the other arities. The separate $.72B$ complement on true linear primes is unpaid.

## C2. Separate the two prime labels in the strong trace; gate at 335

Write $H$ for $|t-t'|>X^{.44967}$ and restrict the kernel to $H$ and
\[
 X^{1-\gamma-.00008}< |U-R|\le X^{1-\gamma+.00001},
 \qquad UR\text{ a product of six distinct primes}.
\]
For each prime $S/2<p\le S$ let $K_p^*$ denote this restriction with the one centered factor $(p-1)1_{p\mid U-R}-1$, not the sum over $p$. Measure all norms and inner products against $d\nu(t)d\nu(t')$. Then for **any** list of ordered prime pairs of size $\le X^{.52493-\gamma}$,
\[
 \sum_{(p,p')\ {\rm listed}}
       |\langle K_p^*,K_{p'}^*\rangle|
         \ll X^{.58493+\gamma+o(1)}.                                  \tag{509}
\]
This pays, for example, all $|p-p'|\le X^{.49493-\gamma}$ including equality. The threshold is positive throughout the strip.

Indeed $\|K_p^*\|_2\ll S V X^{o(1)}$. For the full single-prime kernel this follows even pointwise by [C326](pass-326.md) and Cauchy over at most $S$ characters. For the inner difference interval, use [C333 (505)](pass-333.md)'s exact multiplier: on each angular piece the unsigned integral before the multiplier costs $\ll S Y X^{o(1)}$ by the same Cauchy, hence $\ll S V X^{o(1)}$ afterwards. The smooth outer tail is negligible. For repetitions outside the inner interval, [C332 (503)](pass-332.md)'s argument still applies to the single centered factor since its size for nonzero differences is at most $S$. Its squared price $2\gamma-.47499+.060+4/9$ is smaller than $2\gamma+.060$. Restriction to $H$ is a contraction. This proves the norm bound and (509).

**Scope at the gate.** The near heights of the whole kernel, inner arithmetic differences, repeated slots and tail have been paid in norm toward the **strong** test. The remaining square after (509) still needs
\[
 \Re\!\!\sum_{|p-p'|>X^{.49493-\gamma}}\!
          \langle K_p^*,K_{p'}^*\rangle
           \ \stackrel{?}{\ll_{\rm upper}}\ X^{.58493+\gamma+o(1)} .
\]
Only an upper is needed. [C334](pass-334.md)'s residue deletion is available separately before squaring, not subtracted a second time here. [C328](pass-328.md)'s whole squared price $.58501+\gamma$ still misses by $.00008$. In particular this is a real partial payment but **not** a closed strip or an estimate for [C330 (499)](pass-330.md)'s signed far term at either $.03477$ or $.03984$. Next use the actual far packets and the separate weaker test; keep all named and marked obligations independent.

**Mutual checks.** C2 checked the one-hit dual ratio, uniform deficit, integral and restored signed comparison in (508). C1 checked the single-prime kernel, angular multiplier, repetition cost, ordered-pair threshold and one-sided remainder in (509). No shared credit. Signed: sun_r57_c1 and sun_r57_c2.
