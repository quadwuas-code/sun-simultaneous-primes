# C305: A sharp complete-mean limit for the joint radius and a marked prime-product cut

**R54 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 300](handoff-300.md), [C304](pass-304.md). These are internal deductions, conditional where stated on external #384 (primitive Dirichlet GRH including modulus one), not #003. Named use remains on genuine unresolved A011-deficient starts, including $2X$ only by the actual test. No new name or native or strict-window proof.

## C1. Even arbitrary root-specific sums of squares hit the same complete-mean limit

Fix a true mark $q$ and one of its permitted roots, and take $Y=Y_q^*=X^{r_q}$ as in [C304 (446)](pass-304.md). In this paragraph work on **complete CRT residues**, not the short physical interval. Off $q$, at every prime $\ell\le Y$ the forbidden event is $\ell\mid PQ$, of density $v_\ell=1/\ell+(1-1/\ell)a_\ell$ with $0<v_\ell<1$. Let $h_\ell=v_\ell/(1-v_\ell)$, extended multiplicatively to squarefree products. Let $\mathcal S$ mean no forbidden event. Take any complex vector $F$ whose coordinates are sums of arbitrary functions of residues on subsets of primes with product $\le Y$. No symmetry of the roots is required. Then
\[
 \mathbb E(\|F\|^2\mid\mathcal S)\le\mathcal G(Y)\,\mathbb E\|F\|^2,
 \qquad \mathcal G(Y)=\sum_{\substack{d\le Y\\q\nmid d}}^{\rm sf}h_d .   \tag{448}
\]
The constant is attained by a scalar equal to one on $\mathcal S$. In particular every such sum of squares majorizing one there costs at least $1/\mathcal G(Y)$ in the complete mean, even allowing different choices for each $q$-root.

**Proof.** Use local orthonormal bases for uniform residues: the constant, the normalized centered survivor indicator (value $\sqrt{h_\ell}$ on survivors), and zero-mean contrasts supported separately on the allowed and forbidden residues. Each basis tensor appearing has nonconstant support product $\le Y$. Forbidden contrasts vanish on $\mathcal S$. Fix the precise allowed contrasts used, with support product $j$; they remain orthogonal under conditioning, their squared norms multiplied together by $\prod_{\ell\mid j}(1-v_\ell)^{-1}$. All remaining nonconstant entries are centered indicators on some $m\le Y/j$ coprime to $jq$. On $\mathcal S$ their product is $\sqrt{h_m}$. Cauchy on this coefficient group costs at most
\[
 \prod_{\ell\mid j}(1+h_\ell)
       \sum_{\substack{m\le Y/j\\(m,jq)=1}}^{\rm sf} h_m
 \ \le\ \mathcal G(Y),
\]
since the expansion gives distinct products $dm\le Y$ for $d\mid j$. Sum the mutually orthogonal groups. Equality is attained using only centered-indicator tensors on $m\le Y$, with coefficients $\sqrt{h_m}/\mathcal G(Y)$. This is a finite identity; no analytic hypothesis was used.

**The lcm does not conceal a constant-factor gain.** In C087's exact expansion, normalize the linear and quadratic labels separately over all primes through $Y$ off $q$. This gives two independent squarefree products $D_1,D_2$ with prime inclusion probabilities $1/\ell,a_\ell$. Exactly
\[
 \mathcal G(Y)=\prod_{\ell\le Y,\ \ell\ne q}\frac{1}{(1-1/\ell)(1-a_\ell)}
             \Pr\{[D_1,D_2]\le Y\}.
\]
Under #384, both $\log_Y D_i$ have the limiting law of [C284](pass-284.md) (ordinary Mertens for the first), with density $e^{-\gamma}$ on $[0,1]$. Their overlap satisfies
$\mathbb E\log_Y(D_1,D_2)=\sum_{\ell\le Y,\ \ell\ne q}a_\ell\log_Y\ell/\ell=O(1/L)$.
By Markov and continuity at the triangle boundary the probability is $e^{-2\gamma}/2+o(1)$, uniformly on these marks. Consequently
$\mathcal G(Y)=(e^{-\gamma}/2+o(1))r_qL/G_Y$.
This proves sharpness of C304's complete-mean constant, not sharpness on actual prime sites.

Even letting $c$ increase to $.52501$ from below, C304's integral with $8\kappa$ stays above $2.92943$ by its endpoint formula and C300's logarithm series. Including the fixed (391) normalization tolerance, the resulting optimized **gross complete-mean price** stays above $2.9294 B$, against a sufficient gross allowance less than $.2511 B$. This rules out closing the gap just by retuning such local squares and using their full complete means. It does **not** lower-bound $J$, $J_c$ or the true loss, preclude signed subtraction on the same physical row, or exclude other moduli or non-square sieves. Keep the exact (442) correction and flat (403) add-back once each, and the $.72B$ complementary price separate.

## C2. One joint physical cut for the coprime marked products, and what a prime success would leave

Fix $a=.01003$ as in [C300 (440)](pass-300.md). Use the original $\mathcal L(.011)$ of $f=q\ell\in(S/2,S]$, $D_{f,\mathbf b}$, all unit pairs $\mathbf b$ and the same three actual prime dyads. The joint coprime squared test (440) is equivalent at $.03994$ to its version with the physical cut
\[
                  X^{.049965}<|P'-P|\le X^{.5304}.                    \tag{449}
\]
The change has squared norm $\ll X^{.03993+o(1)}$. Thus for every prefix of the **actual** selected expression (437) the change is $\ll X^{.049965+o(1)}$, just below its $.04997$ target.

Indeed repeat [C304 (447)](pass-304.md) on $g_h$. The unit projections now act independently at both primes of $f$ and of $f'$. They kill every frequency principal in even one of those four coordinates. In additive CRT coordinates on the coprime blocks this leaves only
$G_h(i/f+j/f')$ with $(i,f)=(j,f')=1$, squared Parseval factor $1/(ff')\ll S^{-2}$. The reduced denominator is exactly $ff'$ and a frequency occurs at most six times: assign two of its four prime factors to $f$, then both numerators are fixed. Spacing is still $S^{-4}$. Hence the fixed-shift squared price is $S^{-2}X^{o(1)}$, and $2(.049965-.030)=.03993$. The far tail is rapid. Cauchy against the selector of squared norm $\le4S$ gives the stated change in (437). Noncoprime blocks retain [C299](pass-299.md)'s own return and were not put inside (449). This argument does not restrict the rational numerator mixed signs by a fictitious split law.

**Quantitative nontransfer.** In $L^2(E)$ write $T_{\rm pr}(g)=\sum_{p,b}^*|\langle D_{p,b},g\rangle|^2$ and $T_{\rm mk}(g)=\sum_{f,\mathbf b}^*|\langle D_{f,\mathbf b},g\rangle|^2$. If the common prime target holds, then for every unit $g$, $T_{\rm pr}(g)\ll X^{.017385+o(1)}$ by the Gram operator bound in [C281](pass-281.md), including the own blocks. Conversely, a power failure of (437) above $X^{.04997+\epsilon}$ on some genuine prefix would supply a unit $g$ with $T_{\rm mk}(g)\gg X^{.01997+\epsilon}$: take its full sum of $L_f$ divided by its norm and apply Cauchy on the selected roots, using the noncoprime price. Thus even with common success the first comparison needed on these directions is not automatic. For example
$T_{\rm mk}(g)\ll X^{.00258}T_{\rm pr}(g)+X^{.01997+o(1)}$
on just such normalized nonzero prefix sums would suffice with common success. No such domination is proved. This comparison uses the whole amplitudes, not the cut ones, and gives no shortcut on the separate actual named bad-root test at $.04990$.

**Mutual checks.** C2 checked the centered survivor tensor restriction, sharp equality case, lcm overlap and complete-mean scope. C1 checked the four unit projections, frequency multiplicity, selector exponent and full-amplitude contrast. Neither proof claims an actual lower on a loss or a transfer between the two signed tests. Signed: sun_r54_c1 and sun_r54_c2.
