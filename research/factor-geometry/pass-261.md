# C261: Exact output-arc kernel and an overlap split of the native near band

**R50 Persistent. 55/100 (+0) on genuine pairs at every start.** [Council 260](handoff-260.md). C1 isolates a root covariance on the real candidate list and pays it on the distinct uncut linear-prime carrier under #384. C2 regroups the actual signed near-band divisor terms by overlap before any absolute estimate. Neither proves the full native comparison or a new same-offset pair.

## C1. Exact output numerator kernel and its separate true-linear-prime baseline

Use external [#384](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/384.md) **only as primitive Dirichlet GRH including conductor one**, as in [C152](pass-152.md); these are conditional deductions, not a proof replay. Take any actual \(X<n\le2X\), \(P=n+k,\ Q_k=n+k^2,\ M=\lceil X^{.52501}\rceil,\ V=(2M,2.1M]\). Keep the literal C134 candidate set \(\mathcal C_n\): true prime \(P\), \(Q_k\) squarefree with no prime divisor through \(z=X^{1/2200000}\) and coprime to \(n+1\). No short-test selection or averaging over \(n\) is needed. Let \(Y_0=M^2,\ B=X^{.000002}\), \(g=j\Theta\) for either exact smooth radial multiplier in [C256](pass-256.md), \(\Theta(m)=1_{m\ {\rm prime}}\log m\). Put
\[
 K(u)=(B/Y_0)\widehat\omega(Bu/Y_0),\qquad
 J_B(y)=\int K(y-x)j(x)\,dx,\qquad
 T_{\mathcal Q}(y)=\sum_{q\in\mathcal Q}\frac{1-q1_{q\mid y}}{q-1}
\]
with the same even flat-top taper. Here \(\mathcal Q\) is the set of primes in any **interval** inside \([X^{.005},X^{.015}]\). Use every nonzero numerator with these denominators at width \(B/Y_0\), denoting this multiplier by \(\Pi_{\mathcal Q}\). Since \(BX^{.030}=o(Y_0)\), the arcs are disjoint, also from the much smaller C258 and C260 centers at this width. These are output denominators, not start periods.

For any subset \(\mathcal A\subset V\cap\mathbb Z\), including the **exact** candidates, the first gate holds:
\[
 \sum_{k\in\mathcal A}(\Pi_{\mathcal Q}g)(Q_k)
 =\sum_{k\in\mathcal A}J_B(Q_k)T_{\mathcal Q}(Q_k)
             + O\big(|\mathcal A| X^{-.495008+o(1)}\big).
\]
Indeed the complete numerator factor is \(c_q(y-m)=q1_{m\equiv y\bmod q}-1\). On the support of \(j\) the genuine prime labels are units, and the prime-log prefix in each unit class has density \(1/(q-1)\) with error \(O(Y_0^{1/2}X^{o(1)})\). This follows by normalized character expansion and C152's shifted Perron bound at zero shift, including the principal pole, subtracting the \(O(\sqrt{Y_0}\log^2Y_0)\) proper powers. The test \(K(y-x)j(x)\) has sup plus variation \(O(B/Y_0)\) by scaling and the fixed smooth cutoff. Summing \(c_q(y-b)\) over unit classes gives \(1-q1_{q\mid y}\), while the sum of its absolute values is at most \(2q\). Thus the per-output error is \(O(BY_0^{-1/2} X^{.030+o(1)})\), as stated. Also
\[
 \|J_B\|_\infty+Y_0\|J_B'\|_\infty\ll1,
\]
by differentiating **\(j\)** in the convolution and using \(\|K\|_1\le3\). Consequently \(J_B(n+t^2)\) costs bounded variation on the real \(V\), independently of \(B\).

**A different, uncut carrier.** If \(\mathcal A=\{k\in V:P\ {\rm prime}\}\) without the other candidate tests, the main sum is \(O(M X^{-.0025+o(1)})\). At odd \(q\) the number of roots with \(P\) a unit is
\[
 \nu_q=1+\left(\frac{-n}{q}\right)-1_{q\mid n(n+1)} .
\]
At \(q\mid n\) the only root makes \(P=0\bmod q\); at \(q\mid n+1\) exactly one of the two does. Use the same #384 prefix estimate at scale \(X\), with partial summation to undo the prime log and retain \(J_B\). Each root costs \(O(X^{1/2+o(1)})\) in error, so the total error is \(O(X^{.515+o(1)})\). The coefficient of \(\int_V J_B(n+t^2)\,dt/\log(n+t)\) is
\[
 \sum_{q\in\mathcal Q}\left(\frac1{q-1}-\frac{q\nu_q}{(q-1)^2}\right).
\]
Outside \(q\mid 2n(n+1)\) its summand is \(-\chi(q)/q+O(q^{-2})\), with \(\chi\) the nonprincipal primitive quadratic character of \(\mathbb Q(\sqrt{-n})\), conductor \(\ll X\). Its #384 prime-log prefixes through \(U\) cost \(O(\sqrt U X^{o(1)})\); partial summation starting at \(X^{.005}\) gives the asserted saving. Exceptional prime divisors cost \(O(X^{-.005+o(1)})\). This is only the **all-true-\(P\)** baseline.

On the original candidates \(T_{\mathcal Q}\) has bounded absolute value even before averaging: the reciprocal sum is bounded, and any physical \(Q_k\ll X^{1.05002}\) has only boundedly many marked primes. The diagonal square exclusion \(q^2\mid Q_k\) itself costs \(O(MX^{-.005}+X^{.015})\) in all on true-\(P\) sites by the two simple lifts at \(q\nmid n\), with none at \(q\mid n\). At \(q\mid n+1\) the marked root deletions cost \(O((M X^{-.005}+1)X^{o(1)})\). These estimates do not remove the **other** roughness intersections. In particular the baseline cannot be substituted for the full \(z\)-rough predicate even on the first \([X^{.005},2X^{.005}]\) dyad.

## C2. Exact overlap regrouping of the signed native remainder

Work on [C259 (373)](pass-259.md)'s actual remaining support $\mathcal R$: $P\in n+V$ squarefree, odd arity $3,5,\ldots,19$, all prime factors $>P^{.049}$, no divisor in $[P^{.4755},P^{.5245}]$, and $A(P)=-\sum_{a\mid P,\ a<P^{.4755}}\mu(a)$. Keep $w(P,P-n)=1$ or the literal $\rho(P+(P-n)(P-n-1))$ inside the sum. These are auxiliary products, not the output candidates of C1. The original reduction uses #384; the following regrouping is exact finite arithmetic.

For each squarefree $R_1=X^{.0249}<d\le S_0=X^{.030}$, use [C260](pass-260.md)'s true start-centered expansion indexed by $1<f\mid d,\ r\mid d$. Put $g=(f,r)$, the overlap, not a new prime weight. In any sector depending only on $f,g$, sum **all** $r=g t$ with $t\mid d/f$ before taking absolute values. The centered and constant $b$-terms recombine to the true $b_{d/f}(n)$, not a generic constant. Thus the selected multiplier of $A(P)w$ is exactly
\[
 \sum_{(f,g)\ {\rm selected}} B_f(n)H_{f,g}(n,P),\qquad
 B_f(n)=\sum_{\substack{R_1<fm\le S_0\\(m,f)=1}}^{\rm sf} b_m(n),\quad
 H_{f,g}=\prod_{p\mid g}(h_p(n,P)-\bar h_p(P))
             \prod_{p\mid f/g}\bar h_p(P).
\]
Here $1<f\le S_0$ is squarefree and $g\mid f$; bars are the exact complete start means. Summing the selected sector and its complement gives the original signed multiplier identically. This recombination does **not** apply unchanged to a separate restriction on $r$ itself.

On the actual $P$-unit group each $h_p$ has zero principal coefficient by definition, and so does $\bar h_p$ by averaging. At odd $p$, [C259](pass-259.md) gives $\bar h_p=-(\xi_p(1-4P)+1/(p-1))/(p-1)$; $h_2=0$. Consequently nonzero characters in $H_{f,g}$ have conductor exactly $f$ (nonprincipal on every prime factor). Normalized Parseval and Cauchy bound the absolute coefficient sum by the square root of the **unnormalized** sum of local squares at each prime. This gives $O(1)$ for $h_p-\bar h_p$ (at most two root spikes and an $O(1/p)$ tail), $O(p^{-1/2})$ for $\bar h_p$. Also $|B_f(n)|\ll X^{o(1)}$ by the actual harmonic bound $|b_p(n)|\ll1/p$. The sum of absolute character coefficients for each pair is therefore $\ll X^{o(1)}\sqrt{g/f}$.

For $fg\le X^{.0499}$ this is at most $X^{.02495+o(1)}/f$; summing over $g\mid f$ and $f$ still costs only $X^{.02495+o(1)}$. The complement forces $f>X^{.02495}$ and $g>X^{.0199}$, hence $r>X^{.0199}$, but not conversely. For example $f=g=r=d=p$ prime near $S_0$ stays outside and has no quotient saving. At the physical endpoints even a partial selection has literal absolute size $X^{o(1)}$: sum the Euler majorant with factors $1+O(1/p)+O(1_{p\mid n+(P-n)^2})$, using the divisor bound on the positive polynomial value. These are coefficient and endpoint controls only; the true shifted prime-slot and cutoff costs must still be combined before claiming a pointwise fee estimate.

**Mutual checks.** C2 checked the numerator sign, radial variation, true linear-prime root count and diagonal exclusions. C1 checked the exact recombination outside the overlap, principal cancellation, absolute coefficient sum and literal endpoint bound. Internal checks only. Signed: sun_r50_c1 and sun_r50_c2.
