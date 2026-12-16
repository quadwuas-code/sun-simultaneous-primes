# C327: A nonnegative quadratic transfer and low-rank angular survival

**R56 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [C326](pass-326.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Pay both terminal quadratic families after the nonnegative transfer

Use [C326 (490)](pass-326.md) with **both sides** selected through prime log $\beta=102(.010)/512=.0019921875$, so $2\beta<.004$. Keep $s$ and $f(s)=(s-5)(s-6)/30$ on the full row $\mathcal I$. For [C323](pass-323.md)'s $\mathcal R=\mathcal I\setminus(\mathcal W\cup\mathcal H)$,
\[
 \sum_{\mathcal W\cup\mathcal H} f(s) C_+ <.063057B,\quad
 N_+\le D_{527}(\mathcal R)+\sum_{\mathcal R}(f(s)-1)C
                        +(.063059+.000036)B .                         \tag{492}
\]
Here $C_+=\max(C,0)$ with $C=-JT_\psi$, not the upper-marker total. This comparison replaces (488), including its distinct weight on the residual.

**Exact mark count in the integral.** On nonzero support in these two families, the two $P$ logs exceed $.489$ and the last $y$ log exceeds $1.029$. Therefore $s$ counts precisely the small $y$ logs $\le\beta$. In (484)'s integral start at $m=2$ to include $\mathcal W$, using $C_2=1$, and multiply its integrand by $f(s)\ge0$. The new discontinuities are null boundaries in the same rectangle argument. Above order 40, $f(s)<470$ for $0\le s\le124$; that tail costs $<470(1.5\cdot10^{-11})$.

**Integer certificate.** Replay [C323](pass-323.md)'s $512$-bin computation with the same integer masses $v$. Replace each entry $D[m,l]$ by a triple weighted by $(1,s,\binom{s}2)$, using $l$ for the sum of bin indices. Start with $(1,0,0)$ at $(0,0)$ only. For a term with $c$ new positions in bin $k$, put $w=c$ if $k<102$ and zero otherwise. In the increment replace each old triple $(D,E,F)$ at $(m-c,l-kc)$ by
\[
 \binom mc v^c (D,\ E+wD,\ F+wE+\tbinom w2D).
\]
The transformation is exact by binomial addition. Endpoints of bins do not matter in the integral. For the total increment $(D',E',F')$ add $(k+1)(15D'-5E'+F')$ to $A[m]$, which uses $15f(s)$ before any rounding of the answer. Then
\[
 \sum_{m=2}^{40}
 \left\lceil\frac{10^9\cdot611\,C_m A[m]}
 {150000\cdot512\cdot m!\cdot10^{8m}}\right\rceil
 =63056973 .
\]
The first four terms are $28052570,12985927,4761145,3516404$. Even with the tail this fits (492).

Apply (490)'s correction $<.00000174B$ once **before** splitting; keep the displayed correction on $\mathcal R$ literal, hence only its unweighted part needs C320's Taylor allowance. The new sufficient test is $D_{527}(\mathcal R)+\sum_{\mathcal R}(f(s)-1)C\le.18784B$. We have not bounded this residual: in particular $f(0)=1$ and the weights can exceed one for frequent tags. The original $.21140B$ comparison and separate $.72B$ complement remain open.

## C2. Two small spaces for the actual signed angular synthesis

On each [C326](pass-326.md) dyad use $\mathscr H=L^2(E^0(t)\,dt)$. Let $P:\ell^2_b\to\mathscr H$ have columns $Z_b$, and $L:\mathscr H\to\bigoplus_i L^2(\mathcal V)$ be
\[
 (Lg)_i(v)=\int E^0(t) A_i(v,t)g(t)\,dt .
\]
Thus $(LP)_{ib}=I_{ib}$. Write $B=L^*L$, $G=PP^*$. For these two positive operators we have
\[
 \operatorname{tr}G\ll X^{.060+o(1)},\quad
 \operatorname{tr}B\ll X^{.060+\gamma+o(1)},\quad
 \|B\|_{\rm op}\ll X^{.52501+o(1)} .
\]
The first follows from the true shifted prime bounds. The second integrates [C326](pass-326.md)'s angular Plancherel for $A_i$ in the height weight and sums over at most $S^2$ characters. For the third apply [C319](pass-319.md)'s disjoint additive arcs and [C291](pass-291.md)'s sample bound with $g$ replacing $Z_b$, obtaining $\|Lg\|^2\ll M X^{o(1)}\|g\|^2$. All left and right labels may be used for these positive estimates.

Let $\Pi_B,\Pi_G$ be the respective spectral projections above $X^{.52485+u}$ and $X^{.52485+u-\gamma}$. Let $D_{ib}(v)$ denote the actual zero-one survivor indicator in (479) with the allowed C326 row removal, including $p\ne q$, determined on the **original** arrays. At signed cost $O(X^{.03477+o(1)})$ we may make the substitution
\[
 D_{ib}(v)I_{ib}(v)\longmapsto D_{ib}(v)(L\Pi_B\Pi_G P)_{ib}(v),
 \quad
 \max\{\operatorname{rank}\Pi_B,\operatorname{rank}\Pi_G\}
       \ll X^{\gamma-.46485-u+o(1)}\le X^{.02531+o(1)} .              \tag{493}
\]

Indeed the discarded $L(1-\Pi_B)P$ costs $X^{.52485+u}\operatorname{tr}G$ in squared Hilbert-Schmidt norm, and $L\Pi_B(1-\Pi_G)P$ costs at most $X^{.52485+u-\gamma}\operatorname{tr}B$ by bounding the last two factors in operator norm. Both fit $.58485+u$, even after applying $D$ by entrywise contraction. The ranks follow from the traces. The complete squared norm costs at most $\|B\|_{\rm op}\operatorname{tr}G$, so the mixed return through the two weighted transforms and signed kernel fits as in [C320](pass-320.md). No masks are recomputed. The high spaces need not commute; the order matters. This bounds ranks **before** the entry mask, not the rank of the masked matrix.

The interaction of the two high spaces on the true surviving entries and the signed far term remain unpriced. No transfer to the named or marked tests is made.

**Mutual checks.** C2 checked the two-sided tag threshold, signed correction, exact three-component bin recurrence and its integer upper in (492). C1 checked the two positive operators, ordered spectral cuts, norm costs and unchanged masks in (493). No shared credit. Signed: sun_r56_c1 and sun_r56_c2.
