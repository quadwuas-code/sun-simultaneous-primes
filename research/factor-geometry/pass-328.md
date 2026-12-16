# C328: Mixed low-factor marks and absorption of the outer angular strip

**R56 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [C327](pass-327.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Pay a mixed low prefix on either side, with arbitrary surviving arity

Retain the **same** $f,\beta$ and $\mathcal R$ as [C327 (492)](pass-327.md). Inside $\mathcal R$ let $\mathcal M$ be the actual marks where $N$ has $m\ge1$ prime logs $\alpha<x_1<\cdots<x_m$ of sum $D\le\beta$, and **all** other prime logs exceed $R=.25199$. No assignment to $P$ or $y$ is prescribed. Then
\[
 \sum_{\mathcal M} f(s) C_+ < .174110B,\qquad
 N_+\le D_{527}(\mathcal R')+\sum_{\mathcal R'}(f(s)-1)C
                         +(.237169+.000036)B,                         \tag{494}
\]
where $\mathcal R'=\mathcal R\setminus\mathcal M$. This is a new family, not another price on $\mathcal W\cup\mathcal H$.

**One square for all unmarked profiles.** Here $s=m\le24$. No two unmarked primes can enter the detector together since $2R>\theta+.001$. For $m\ge2$ the empty unmarked subset vanishes after taking all small differences, since $D<\theta-.001$. A single unmarked log $z$ can contribute only for $\theta-D-.001<z<\theta+.001$. There are at most two such $P$ labels by size and at most one such $y$ label: two alone would have sum below $\log_X y-D$, and two plus another unmarked factor would be too large. Per contributing singleton, the even-subset antichain proof of [C323](pass-323.md) bounds the adverse part by $2Jx_1 C_m$. Use the cap of **three** across the union of all unmarked profiles, not a separate sieve for each profile.

For $m=1$ the raw difference $(t)_+-(t-x_1)_+$ lies between zero and $x_1$; for the empty unmarked subset it is exactly $x_1$. At most three other $P$ and four other $y$ factors are possible by $R$ and the two total logs. Thus $C_+\le 2J(7-1)x_1$. No antichain estimate was applied to a first difference.

At each of the $m$ small primes keep its actual side. Summing over both disjoint side events as in [C326](pass-326.md) uses density $v_\ell$ with limiting harmonic measure $2\,dx/x$. Use the same joint square off $q$ and these marks as in C321: a linear root costs $1/\ell$, and the omitted unit factors differ from one by $o(1)$ for boundedly many primes above $X^\alpha$. The product of the small primes is at most $X^\beta$, so rounding has exponent $.011+\beta+2R<.517$. The limiting assignment factor is $2^m$.

For $m=1$ the resulting cost in $B$ units is at most $6.11\cdot2\cdot6 f(1)(\beta-\alpha)=.093437175$ in limsup. For $2\le m\le24$ replay C323's original scalar integer computation with $k=101$ down to $4$, index sum at most $102$, and unchanged scale $512$. Multiply each term **before** its ceiling by $3\cdot2^m f(m)$ and sum from $m=2$ with $C_2=1$. This gives $80671788$ billionths, beginning $32432954,17374605,4859201,0,0,5507252$. The first inequality follows. Split the original transferred row before any Taylor replacement, applying the same error once just on $\mathcal R'$. This proves the second.

A sufficient remaining test is $D_{527}(\mathcal R')+\sum_{\mathcal R'}(f(s)-1)C\le.01373B$. It is open, notably on sites with no low tag or with intermediate primes. The separate $.72B$ remains unpaid.

## C2. Absorb most of the annular strip by its own true Gram mass

Use the original single-box unmasked raw mass $U=\mathfrak F(1)\ge0$ of [C291](pass-291.md), and $K=X^{.03477}$. Let $A_{\mathcal V}$ denote the **signed** dyad contribution in [C320 (479)](pass-320.md) with the [C326](pass-326.md) and [C327](pass-327.md) permitted deletions and ordered spectral cuts. Then
\[
 |A_{\mathcal V}|\ll X^{.017425-|\gamma-.49016|/2+o(1)}\sqrt{U+K}.
\]
Consequently the common test is equivalent at its exponent to just
\[
 \mathcal R_>+\sum_{.49008<\gamma<.49024} A_{\mathcal V}
                              \ \stackrel{?}{\le}\ K X^{o(1)} .       \tag{495}
\]
Use dyad partitions clipped at the thresholds. The far term is unchanged, and this does **not** prove a stand-alone absolute estimate at $K$ on the removed strip.

**Close the norm comparison on the same signal.** In [C327](pass-327.md)'s notation, $\|G\|_{\rm HS}=\|P^*P\|_{\rm HS}$. The latter Gram uses the retained weight $E^0\le E$, hence is dominated in positive order by the full height Gram on the same right labels. Its squared Hilbert-Schmidt norm $\operatorname{tr}((P^*P)^2)$ is thus bounded by that of the full Gram by eigenvalue monotonicity. Equal-prime entries there cost at most $S^3X^{o(1)}$ in total squared modulus by the shifted prime bounds. For unequal primes [C281](pass-281.md)'s two unit transforms weight each squared entry by $\asymp S^{-2}$ in $U$. Therefore
\[
 \|G\|_{\rm HS}^2\ll X^{.060+o(1)}(U+K),\qquad
 \|B\|_{\rm HS}^2\le\|B\|_{\rm op}\operatorname{tr}B
                         \ll X^{.58501+\gamma+o(1)}.
\]
The entry mask only decreases the positive squared norm. Before that mask the projected synthesis has squared norm at most $\operatorname{tr}(BG)$: $L\Pi_B$ and $\Pi_G P$ amount to applying **external orthogonal projections** to $LP$ on the left and right (use the singular decompositions of $L$ and $P$ separately). No commuting of the two internal projectors is needed. Apply Hilbert-Schmidt Cauchy, then (479)'s two weighted transforms, kernel and Jacobian with combined exponent $-.55016-u$. This gives the dyad bound.

**Absorption, not subtraction.** Write $R=\mathcal R_>+\sum_{\mathcal V} A_{\mathcal V}$. By [C310](pass-310.md)'s whole deletion bounds, [C313](pass-313.md)'s centered interpolation and (479), $U\ll K X^{o(1)}+|R|$ and $|R|\ll K X^{o(1)}+U$, with $R\ge -K X^{o(1)}$: the retained whole square equals $R+O(K X^{o(1)})$. The omitted dyads together cost at most $X^{o(1)}\sqrt{K(U+K)}$. If (495) holds, the resulting square-root inequality forces $U\ll K X^{o(1)}$; conversely this bound pays the omitted dyads and gives (495). The surviving strip, its $.58477+u$ trace test, and the far contribution remain open. No price transfers to the named or marked comparisons.

**Mutual checks.** C2 checked the small differences, three active singletons for higher orders, disjoint side densities, first-order cap and integer upper in (494). C1 checked the full-height Gram comparison, orthogonal contractions, square-root absorption and unchanged far sign in (495). No shared credit. Signed: sun_r56_c1 and sun_r56_c2.
