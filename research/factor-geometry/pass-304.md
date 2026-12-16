# C304: A sharper upper on the marked row and a longer paid physical shift band

**R54 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 300](handoff-300.md), [C303](pass-303.md). These are internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved A011-deficient starts if present, including $2X$ only by that short test. Neither a previously unresolved start nor the strict high-by-long or native C134 target is settled.

## C1. Pay genuine rough composites without subtracting the old prime-loss upper

Use [C303](pass-303.md)'s $R,D,\kappa$ and $a=.01003$, $b=.011$ as the upper-band endpoints here. Put $c=.525009$, $t=\log_X q$, $r_q=(c-t)/2$ and $Y_q^*=X^{r_q}$. On the same true-prime carrier let $J$ sum $h_q(y)\log y$ when $P^-(y)>Y_q^*$ and $J_c$ denote its **composite** portion. Since $Y_q^*>T_q$, all $s=1$ sites not in $J$ have an actual factor below $y$, so are composite. By the repeated-factor estimate of C303,
\[
 W_0=R-D-J+J_c+O(X^{.52462}),\qquad
 J<2.92945 B,\qquad E_+<2.83621 B-J_c .                              \tag{446}
\]
In particular $W_0>125.63 B$ independently of the old gross bound. The unknown positive return $J_c$ now has only **two to four** prime factors of $y$ counted with multiplicity, since $5r_q>\kappa-t+o(1)$. This is not a prime guarantee.

**Joint price.** For fixed $q$, bound $J$ on integer offsets marked $q\mid Q$ and $(P,q)=1$, without requiring $q^2\nmid Q$ in the upper. Sieve $P,Q$ off $q$ through $Y_q^*$ by [C289](pass-289.md)'s joint square at the same radius. All targeted sites survive. In its dual mean, the quadratic labels have limiting normalized density $e^{-\gamma}$ on $[0,1]$ by [C284](pass-284.md); omitting $q$ costs $o(1)$ there. Hence the linear harmonic sum integrated over the product triangle contributes $(e^{-\gamma}/2+o(1))r_q L$. The mark's linear-unit factor cancels as in C289; $G_{Y_q^*}/G_z\sim\delta/r_q$ uniformly. Total rounding including the log weight costs $X^{c+o(1)}\sum_q1/q=o(B)$, not a fee-scale error. Thus, with (391)'s fixed count tolerance,
\[
 \frac JB\le(1+10^{-1000})\,8\kappa
 \int_a^b\frac{dt}{t(c-t)^2}+o(1).
\]
The integral is $c^{-2}\log(b(c-a)/(a(c-b)))+(b-a)/(c(c-b)(c-a))$. Including $8\kappa$ gives a constant in $(2.929445,2.929446)$ by C300's four-term log enclosure. Also $K_+>.093247B$ by subtracting C300's core constants with the same count tolerance. Since $J-J_c=K_++E_+$ exactly, this proves (446), improving the available $2.842 B$ upper slightly even without counting $J_c$. The prime mass is not being subtracted a second time.

For (442), $R,D$ cancel before any rounding and $\Delta_{n,+}$ stays once. With just this upper on $J$, $J_c\ge2.67845B$ would be sufficient for the stated $.15776B$ signed price eventually; no such lower is proved. An upper on $J$ is **not** a lower on the needed subtraction. The separate $.72B$ complement and original flat (403) correction are unchanged.

## C2. Gain a full $S$ in the physical shift length, including the paired means

Return [C303 (445)](pass-303.md)'s packet cuts and work on the exact matrix in [C290 (421)](pass-290.md). For a fixed integer $h=P'-P$, put
\[
 g_h(P)=X^{-1}a(P)a(P+h)\mathcal K(\log((P+h)/P)),
 \qquad G_h(\theta)=\sum_P g_h(P)e(\theta P)
\]
on the original ordered products (zero elsewhere). Let $T(h)$ be the matrix on $p\ne q,b,c$ with entries $\sum_Pg_h(P)A_{p,b}B_{q,c}$, using [C282](pass-282.md)'s paired indicators on this exact shift. We get
\[
 \|T(h)\|_{\rm HS}^2\ll S^{-2}X^{o(1)},\qquad
 \left\|\sum_{h\in I}\lambda_h T(h)\right\|_{\rm HS}^2
    \ll |I|^2 S^{-2}X^{o(1)}\quad (|\lambda_h|\le1).                 \tag{447}
\]
Here $I$ and weights are common to the entries. In particular, (421) can replace its lower cut $X^{.01738}$ by $X^{.04738}$ at the same squared error price $.03476$. The gain is on $P'-P$, **not** on C303's gap between two copies of $P$.

**Both denominators at once.** We have $\sum_P|g_h(P)|^2\ll X^{-1+o(1)}$. For each $p,q$, make the rectangular array of $g_h$ masses in residue pairs $(P\bmod p,(P+h)\bmod q)$. Applying each raw $d$ means restricting to units, projecting off their constant and scaling by $-p/(p-1)$ or $-q/(q-1)$, since every product is a unit. These maps kill constants even on the full residue spaces and have bounded norm. Thus full additive Parseval bounds the raw squared cost by a constant times
\[
 \sum_{p\ne q}\frac1{pq}\sum_{a=1}^{p-1}\sum_{b'=1}^{q-1}
         |G_h(a/p+b'/q)|^2.
\]
The extra $e(b'h/q)$ is of modulus one. Each fraction is reduced with denominator exactly $pq$; it occurs at most twice by unique factorization and CRT. The distinct points are separated by $S^{-4}$. By geometric summation on a length $O(X)$ interval the dual row sum is $O(X+S^4\log X)$ as in [C292](pass-292.md). This gives the first bound for the raw term.

**One or zero denominators.** Similarly a single raw vector summed against $g_h$ has total squared cost $\ll S^{-1}X^{o(1)}$ across moduli by the one-denominator spacing $S^{-2}$; translating $P$ by $h$ only changes phases. Also $\sum_{p,b}^*|\alpha_{p,b}(\pm h)|^2\ll \sum_p p^{-2}\ll S^{-1}$ by the literal $-d_{p,b}(\mp h)/(p-2)$, zero on nonunits. Each mixed term is an outer product restricted to distinct moduli. The pure term has both $\alpha$ factors and $|G_h(0)|\ll X^{o(1)}$. This proves the first bound including both signs; triangle gives the second. Since $2(.04738-.030)=.03476$, one can also delete any $O(X^{.04738})$ further common remote shifts, selected after inspecting the data. This bounds the squared norm of the change, not the difference of squared norms.

**Scope.** The first unpaid common term is the same signed paired matrix over $X^{.04738}<|h|\le X^{.5304}$ at $.03477$, up to the optional common deletions. For the separate [C285 (412)](pass-285.md) root test, write $J$ again for the number of bad split moduli, unrelated to C1, and assume $J>X^{.02495}$. A nonzero fixed $|h|\le X^{.5304}$ meets only $O(1)$ dyadic prime divisors, each with $O(X/S)$ first products in the two true classes. Thus $O(X^{.04989}S/J)$ arbitrary extra shifts cost $.04989$ including the outer $J$, on top of the existing short return with $H'_n$ and the same unmodified bad split list. That one-sided $.04990$ target is still open, and neither calculation prices the marked-composite test (440).

**Mutual checks.** C2 checked the joint radius integral, omission of the marked prime, composite factor count and arithmetic in (446). C1 checked the two-denominator spacing, the mixed and pure corrections and the actual named exclusions in (447) and below. These are separate tests, not additive credits. Signed: sun_r54_c1 and sun_r54_c2.
