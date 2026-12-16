# A260: Literal candidate deficits and a one-row native stress test

**R49 Persistent. 50/100 (+0) on genuine simultaneous primes at every start.** [A259](pass-259.md). A1 recovers the literal candidate restriction for the signed comparison and bounds a smaller compatible selector at shell scale, not singleton scale. A2 tests exactly which native signed and narrow spectral summaries survive a synthetic one-row erasure. This is the end of the 251–260 numbered block; no new prescribed witness or every-start theorem.

## A1. Recover the literal candidate mask in the signed comparison, at shell scale

Keep A258's normalized **signed** odd output and A259's literal C134 candidates. The all-linear-prime operator estimate cannot be applied directly with the row-dependent candidate filter. There is instead a one-sided comparison that retains the true negative composite contributions and needs no arbitrary-candidate-mask operator theorem.

Fix $B>0$, a legal $a\bmod r$ with $r\le L^B$, and a native interval $J$ of length $|J|\ge N X^{-.0000002}$ as in [A257](pass-257.md). Let $\mathcal C_J$ denote the actual C134 candidates in this class and interval, and $\mathcal P_J$ the actual linear-prime sites there. Put
$$
 \mathsf M_C=\sum_{k\in\mathcal C_J}\Re P_F^\natural(Q_k),\qquad
 \mathsf D_C=\sum_{k\in\mathcal C_J}
                  \big(\Re P_F^\natural(Q_k)-F^\natural(Q_k)\big),
$$
and define $\mathsf D_{\rm all}$ by the same residual on $\mathcal P_J$. On every actual row,
$$
 \mathsf M_C\asymp |J|G_z(n)\pi_r(n),\qquad
 \mathsf D_C\le \mathsf D_{\rm all}
                  +10^{-86}|J|G_z(n)\pi_r(n)
             \le \mathsf D_{\rm all}+10^{-60}\mathsf M_C .        \tag{260.1}
$$
These are the exact signed odd quantities, not a prime-probability reformulation.

### Discard the genuine outside sites with the right inequality direction

The candidate-lower step A257 applies to genuine prime $P$ and rough $Q$ in this very interval and class. The global [C081 (20)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry/pass-081.md) bound for removing repeated quadratic factors and the $(Q,n+1)$ collisions is $O(M/z+M^{2/3+o(1)})$ on each full native row. This is $o(|J|G_z(n)\pi_r(n)/L)$ even at the stated interval threshold since $.0000002<1/2200000$ and $r$ is polylogarithmic. Thus $|\mathcal C_J|\asymp |J|G_z(n)\pi_r(n)/L$, using also the actual upper from A257. As in A259 the normalized completed odd model is positive and comparable to $L$ at each such rough candidate: its real prefactor remains between fixed positive bounds, its Ramanujan terms are positive on rough outputs, and they include all squarefree indices $\le z$. For the numerical relative allowance, $\mathsf M_C\ge10^{-21}|J|G_z\pi_r$ eventually follows from the $.05$ rough candidate lower, $\log z=L/2200000$, and the prefactor floor $10^{-10}$ as in A253/A259.

On $\mathcal P_J\setminus\mathcal C_J$ there can be no positive term of $F^\natural$: if $Q$ is prime it automatically lies on the candidate list. Also the completed model is nonnegative wherever $Q$ is rough, even when the squarefree or collision rule removes that site. A possible negative model term elsewhere is bounded in absolute value by a fixed prefactor times $E_0$, since $J_{\rm full}=0$ there and $E_0\ge|V_{\rm mod}-J_{\rm full}|$. The actual class-relative $E_0$ estimate of A256 pays this by the first error in (260.1), including its power-small rounding. Consequently the omitted terms in the **residual** can hurt this upper only through the tiny negative model envelope. Their oppositely signed odd-composite part can only help. This gives the desired direction without hiding a positive discarded hit.

### An actual shell upper for a stricter singleton-sensitive selector

Choose $0<\delta<\min(.0000002,c_F/4)$, where $c_F$ is the actual A258 signed replacement exponent. If $\mathsf D_C\ge\mathsf M_C/2$ on any tested legal cell of length $|J|\ge N X^{-\delta}$, (260.1) forces $\mathsf D_{\rm all}\gg |J|G_z\pi_r$ on that very cell. The exact adaptive interval maximum of A256, applied with the true A258 signed residual, therefore excludes at most $O_B(X^{1-c_F+\delta+o(1)})$ starts before the **literal candidate-carried signed** sum is positive at half its model scale on every tested cell. This asserts positive signed sums on the actual candidate supports, not just on the larger all-$P$ population. It leaves genuine unresolved names, and the half-model threshold is not a pointwise theorem.

For the actual short–native product (259.1) impose the additional condition $\mathsf D_C\ge\mathsf M_C/2$ in the full native cell. Denote the sum with this smaller selector by $\mathcal U^\sharp$. Every whole failure meeting A259's primitive short condition still enters: there the actual signed native debit is nonpositive, hence $\mathsf D_C\ge\mathsf M_C$. The unchanged A259 compensation gives $\mathcal U^\sharp=\sum AB$ exactly. On this selector, (260.1) gives $M B^0=\mathsf D_C\le 2|\mathsf D_{\rm all}|$. For the weighted short rule A258's actual projection formula also bounds $A^0\ll C_R(n)\ll\log R$: the complete real bracket is at most four, and the true score being subtracted is nonnegative. Take the sign of the actual full-row residual as the bounded first input of (258.2), with true linear primes as the second. It yields $\sum_n|\mathsf D_{\rm all}|\ll XM X^{-c_F}$. Thus on the smaller compatible selector we have the actual one-sided **shell-scale** upper
$$                       0\le\mathcal U^\sharp
                                     \ll X^{1-c_F}\log R .       \tag{260.2} $$
This does not assert the same upper on the larger selector of A259: its fixed small model-envelope error is not uniformly below that selector's $L^{-3}$ floor. A singleton still costs $\gg(\log L)^4/L^4$ on the present selector, so the needed $O(L^{-4})$ upper is nowhere supplied by (260.2). No treatment of the omitted short primitive rows, no named unresolved witness, and no #003 or #384.

## A2. A native signed erasure test, with the short taper and real composites unchanged

Extend [C078 section 2](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry/pass-078.md)'s moment construction and [XR022 section 5](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md)'s **medium** test to this different **native** output and the A258 signed odd product. Fix one actual $n$, $S=M^2$ and $J=(4S,4.5S]$. All its $Q_k$ at $k\in V$ lie in $J$ for sufficiently large $X$. Let $Z$ be exactly the distinct genuine quadratic prime outputs of actual long hits at this row (the construction works for any prescribed subset). There are $O(M)$ of them. Write $B=\lfloor X^{.000001}\rfloor$, $B_0=\lfloor X^{.0000005}\rfloor$, and $m=\lceil100B\rceil$.

There is a nonnegative **synthetic** log-prime weight $\Theta'$ agreeing with $\Theta$ off $J$, zero on $Z$ and composites, with all other primes of $J$ changed by relative $O(B^5L^2/M)$. For every $q\le B$, residue class and polynomial of degree $\le m$, the exact corresponding polynomial moment of $\Delta_\Theta=\Theta'-\Theta$ on $J$ is zero. We keep the actual reference model and its Page parameters fixed. No integer's true primality is changed.

### Exact moments on the native band

Repeat C078's normalized Gram on $[4,4.5]$ with primitive characters of conductors at most $B$ and degree-$m$ polynomials in $y/S$. The coefficient norm is the sum of their squared polynomial norms on this fixed interval. The usual Legendre evaluation and polynomial variation bounds give point evaluation $O(B^2)$ in coefficient norm and variation $O(m^3)$ for each normalized pair product. For a primitive inducing product of conductor $\le B^2$ use the prefix formula at height $T_0=B^{10}$ and distance cutoff $.00004$. At scale $S$ the discarded errors are
$$
 \ll B^2(T_0^{-1}L^2+S^{-1/2}L^2+S^{-.00004}T_0 L)
        \ll B^{-8}L^2
$$
before polynomial variation. Their full operator cost $O(B^2m^3B^{-8}L^2)$ is $o((BL)^{-1})$. Use the same joint density and repulsion as C078 at $\log T_0/\log S<.00001$. A primitive inducing ratio occurs at most once per block row or column, by uniqueness of the primitive lift after fixing the first character; hence the ordinary waves have joint row and column budget at most $10^{-4}\eta$, where $\eta=1-S^{\beta-1}$ for the possible Gram outlier, one otherwise. The real outlier has operator cost at most $1-\eta$ if it is present, and its conductor then is $\le B^2$, so $\eta\gg(BL)^{-1}$. The Gram is thus bounded below by $c/(BL)$ as in C078. This auxiliary Gram outlier does not replace or redefine the Page factor in $F^\natural$.

Deleting $Z$ perturbs the normalized Gram by $O(B^4L/M)=o((BL)^{-1})$. Solve the same moment-restoration system on the remaining actual primes: the deletion functional has coefficient norm $O(B^2L/M)$, the correcting coefficient norm is $O(B^3L^2/M)$, and its point evaluations are $O(B^5L^2/M)=o(1)$. Conjugation symmetry makes the correction real, so the corrected remaining weights are positive. Orthogonality on true unit primes gives the asserted exact moments, including all nonunit classes (empty here).

### Preserve the short pairing and the signed native composite sites

Interpret the synthetic modification in $F$ only by multiplying each actual prime factor's contribution by its synthetic relative prime weight, without inventing any new flags. A product with at least two rough factors in the support $y\le5S$ cannot use a prime from $J$: the other factors would multiply it by at least $z$, so $y>5S$. Therefore **all** the original nonzero negative composite odd terms remain exactly unchanged. Only the prime term of the normalized signed function changes, by
$$
        \Delta_F(y)=2D(y)\sqrt{\log(4.5S)/\log y}\,\Delta_\Theta(y)
                              \qquad (y\in J),
$$
zero off $J$. This is also the change to the exact reciprocal prime term of XR022 there; the cutoff is one on $J$. The actual linear primes are below $3X<J$, and all genuine C071 short outputs and the support of its projected input $v(\cdot/X)\Theta$ are below $4X<J$. The short truth test, the actual weighted short projection and its linear predicate are therefore unchanged. The exact long C134 candidate list depends on the same true linear primes and the genuine integer factorizations, not the synthetic weights; it is unchanged as well.

In the severe case split $D=D_0+D_1\chi_w$ exactly on the affected primes; in the ordinary case take constant one. The two radial multipliers of $\Delta_\Theta$ extend analytically to $|y/S-4.25|\le1$, with supremum $X^{o(1)}$: in the severe denominator, $|y^{2(\beta-1)}|\le(3.25S)^{2(\beta-1)}$ keeps its distance from one at least $\eta_z$, and the logarithms use the same positive-real branch. For each reduced $a/q$ with $q\le B_0$, complete the character and rational phase at $[q,w]\le B$. For real $|\theta|\le B_0/S$ approximate the radial factor and $e(-\theta y)$ by their Taylor polynomials about $4.25S$, each of degree at most $\lfloor m/3\rfloor$. The first error is exponentially small by the fixed analytic disk; the second is so by the factorial bound since $B_0\ll m$. Their product has degree at most $m$ and vanishes against the exact moments in every completed class. Thus
$$
 \sup_{q\le B_0,\ (a,q)=1,\ |\theta|\le B_0/S}
           |\widehat{\Delta_F}(a/q+\theta)|\ll SL e^{-cB}.
$$
These are **narrow native arcs**, not the wider B118 inverse-theorem arcs or all individual prefix APs.

There is simultaneously a power-small two-input norm change. Its absolute output mass is $O(B^5M X^{o(1)})$ from the $O(M)$ erasures and the small reweighting of remaining primes, even after the reciprocal. Each fixed $y$ is seen at only $O(1+X/M)$ pairs $y=n+k^2$ in the actual native norm: successive squares have spacing $\asymp M$ and $n$ has range $X$. It follows that
$$
                    \|\Delta_F\|_*\ll B^5 X^{o(1)}/M .
$$
So the synthetic signed output still satisfies the power-level norm comparison to A258's fixed reference model, after reducing the exponent if needed. Yet at the erased row its true-prime **weighted flags in the synthetic test** are all gone, and its weighted signed long sum is nonpositive with the original composite terms intact. The positive reference reserve is unchanged.

This tests what the small-arc moments and the shell operator norm can fail to distinguish on **one native row**, even with the signed odd terms and the unchanged short input. It is not a second arithmetic prime sequence, does not say the real signed remainder is large on any prescribed row, and does not prove impossibility of a finer singleton arithmetic test. No #003 or #384.

**Mutual checks.** A2 checked A1’s physical candidate count and outside-sign inequality, conditional envelope, half-model selector and shell-to-singleton gap. A1 checked A2’s true-prime Gram, exact moment restoration, fixed reciprocal analytic periods, unchanged composite and short supports, and the small two-input norm of the synthetic change. Internal only. Signed: sun_r49_a1 and sun_r49_a2.
