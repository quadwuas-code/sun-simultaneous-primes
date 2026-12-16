# C319: The upper least-prime endpoint and a necessary angular alignment count

**R55 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [C318](pass-318.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. Neither a new start, strict high-by-long upper nor C134 bound is certified.

## C1. Price the actual upper end of the adverse least-prime range

Keep [C317](pass-317.md)'s exact rough squarefree midpoint list and $\kappa=1.05002$. With $\tau=.34663$ and $h=\omega(N)$,
\[
 \sum_{q,k:\,h\ge5,\ P^-(N)>X^\tau}
             J(k)(-T_\psi(k))_+ < .000034 B                        \tag{476}
\]
uniformly eventually. This is a small **endpoint** price, not a bound on the whole five-factor case.

**Which sites can enter?** Three factors of $P$ would already have log sum $>3\tau>1+o(1)$, and four of $y$ would exceed $\log_X y$. Hence only $(2,3)$ is possible. Let $t=\log_X q$, $x=\log_X\ell$ for the least prime $\ell$ of $y$. Put $t_0=.01003$, $t_1=\kappa-3\tau=.01013$. Then
\[
 t_0<t\le t_1+O(1/L),\qquad \tau<x\le(\kappa-t)/3+O(1/L).
\]
All three $y$ logs are between $\tau$ and $.34674$ eventually. At $u\ge\tau$ the clipped terms in [C318 (474)](pass-318.md) are exactly $\theta-x_j+w$; their sum in mean is $\theta-\Delta$. Thus
$\theta T_\psi=\Delta-\mathbb E\max(b,|w|)$.
Here $\theta=.5+o(1)\ge.5$, $\Delta>.038$ and $b\le\theta-\tau$. Consequently $(-T_\psi)_+\le.232$ eventually, also when $b<.001$.

**Two genuine quadratic marks.** For an upper, mark just $q,\ell$ and impose both quadratic divisibilities on the integer row with $P$ a unit at these marks. The two primes are distinct and have density
$(1-1/q)a_q(1-1/\ell)a_\ell$. Drop leastness and all remaining tests except joint survival of $P,Q$ through $X^R$ off the marks, with $R=.0838$. Every counted site survives because $N=P Q/q$ is rough through $X^\tau$. Use [C304](pass-304.md)'s full-radius joint upper square. Omitting $q$ below the radius changes its dual product by $1+o(1)$, $\ell$ is above the radius, and the same product triangle gives the factor $2/R^2$ in $B$ units before $J/L$ and mark densities. This bounds a nonlinear prime configuration from above with integer residue tests, not an AP estimate on primes at modulus $q\ell$. Total rounding has exponent at most
$.01013+.346664+2(.0838)=.524394<.52501$ up to subpowers.

By #384 the harmonic densities $a_p$ on both fixed exponent ranges converge to $dt/t$ and $dx/x$ as in [C316](pass-316.md). The triangle follows by fixed rectangular meshes and then mesh refinement, since the limiting boundary has zero mass. In $B$ units the resulting limsup is at most
\[
 (1+10^{-1000})\frac{.232\cdot2\kappa}{R^2}
 \int_{t_0}^{t_1}\!\frac{dt}{t}\int_\tau^{(\kappa-t)/3}\frac{dx}{x}
 \ \le\ (1+10^{-1000})\frac{.232\cdot2\kappa}{R^2}
               \frac{(t_1-t_0)^2}{6t_0\tau}<.00003326 .
\]
The factor $1/6$ combines the slope $1/3$ and half-triangle area. This proves (476). Its cost and (470) together use less than $.000035B$ of the $.00004B$ allowance; no form of (468) is added. The signed balance with the interior least primes, the true lower-arity credits and the separate $.72B$ complement remains unproved.

## C2. A power failure needs many real angular alignments on one dyad

Take [C316 (471)](pass-316.md) with [C317](pass-317.md)'s height cut only, before either optional projection. Use $v=X\theta/h$. Write $i=(p,\chi)$, $b=(q,\xi)$ for nonprincipal characters on the true primes, $p\ne q$. With $E^0$ the retained part of $E$, set
\[
 g_b(U)=\int E^0(t)Z_{q,\xi}(t)U^{-it}\,dt,\quad
 I_{ib}(v)=X^{-1/2}\sum_U a(U)\chi(U)g_b(U)e(vU/X).
\]
Use dyads $\mathcal V$ in the strip with $|v|\asymp X^\gamma$, $.46493\le\gamma\le.49024$, clipping endpoints by constant factors. Put $u=(\gamma-.49016)_+$, $r=(\gamma-.47499)_+$. Then on every such dyad
\[
 \mathcal E_b=\sum_i\int_{\mathcal V}|I_{ib}(v)|^2\,dv
       \ll X^{.52501+o(1)},\qquad |I_{ib}(v)|^2\ll X^{r+o(1)} .          \tag{477}
\]

**Proof.** Apply [C315](pass-315.md)'s unit-centering argument to the coefficients $a(U)g_b(U)e(vU/X)$: multiplicative Parseval over nonprincipal characters costs at most $(p-1)/p$ times the nonzero additive frequency sum of squares. Integrate in $v$; the arcs $a/p+\mathcal V/X$ are disjoint over the reduced fractions by spacing. The Jacobian $X$ cancels the normalization $1/X$. Thus the upper is $\sum_U |a(U)g_b(U)|^2\ll M X^{o(1)}$ by [C291](pass-291.md)'s sampling proof with the true $Z_{q,\xi}$ bounded under #384. The pointwise assertion follows from [C318](pass-318.md)'s convolution estimate against that same $Z_{q,\xi}$.

If the signed first annulus in (471) exceeds $X^{.03477+\epsilon}$ at arbitrarily large scales for fixed $\epsilon>0$, then on each sufficiently large such scale there is a single $\mathcal V$ with at least $X^{.05992+u+\epsilon/2}$ distinct right labels $b$ for which
\[
 \sum_i\left|\{v\in\mathcal V:
       |I_{ib}(v)|^2>X^{.46493+u-\gamma}\}\right|
                    \ge X^{.52493+u-r+\epsilon/4},
\]
where bars denote Lebesgue measure. This forces at least $X^{.01952+\epsilon/5}$ different left labels for each such $b$, since $.52493+u-r-\gamma\ge .01952$.

Indeed majorize the signed integral now by absolute kernel, remove masks only on nonnegative squares and use the fixed bound on $\lambda_\alpha$. [C281](pass-281.md)'s unit transform on $q,c$ and the centered Gauss transform on $p,a$ each cost $O(S^{-1})$ in weighted squares. The Jacobian is $h/X$, and $|K_D|\ll X^{.00010-u}$. Thus some dyad needs $\sum_b\mathcal E_b\ge X^{.58493+u+3\epsilon/4}$. There are at most $S^2$ right labels. Discard those with $\mathcal E_b<X^{.52493+u+\epsilon/3}$ and use (477) to count the others. On each remaining label, values under the displayed pointwise threshold cost at most $O(S^2 X^{.46493+u})$ in energy. Apply (477) again for the asserted measure. This is necessary only for that **annulus** to fail by a power; neither a failure nor impossibility of the alignments has been shown.

**Mutual checks.** C2 checked the $(2,3)$ support, clipped coefficient, double-mark square, aperture and triangular upper in (476). C1 checked the two character transforms, displaced sampling, Jacobian and label exponents in (477). These are separate deductions. Signed: sun_r55_c1 and sun_r55_c2.
