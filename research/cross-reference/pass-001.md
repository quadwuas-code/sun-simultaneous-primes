# XR001: A common prime grid around any start, and why its primes miss the center

**Cross Reference 01/25.** Six-worker internal synthesis, not external certification. The strongest pointwise conclusion is about **other starts sharing prime columns around a prescribed center**. No proof of Sun, no recovered witness on a designated missing row. Even the large grid below cannot supply a second output by copying one of its quadratic primes.

**Pinned sources.** A = [Almost-all](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/4855279aea41572cfc7bbba89dd65d31aef860c3/research/almost-all), B = [Pointwise Sieve](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/91b12bbf368d9070694ae20645ef93549ba60737/research/pointwise-sieve), C = [Factor Geometry](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry). A001 means the numbered pass-001.md at that A pin; likewise B and C. Each section keeps its own source notation.

**Coverage read in full this round:** A/B/C each at 001, 043, 085, 127, 169, 211 (18/750 distinct scheduled pass files; none missing). Also the [founding README](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/356eed274a4838a4b40e883f0977b8dd37f7a4ab/README.md) and [Council 001](../council-001.md), especially sections 2-4. Additional targeted sources below do not advance the scheduled count.

## 1. XR1 + XR2: simultaneous columns on both sides, without a central prime assumption

Use B001 (inputs 1-4), B002, C001 (narrow upper), A001 (statement), A135 (3), B043 section B1 and the fixed-linear transformation of B248 section B2. This uses the **preprint-dependent** transposed law of A135, not B248's #003 premise. Fix $a>0$, $0<\epsilon<1$, let $n$ be any sufficiently large integer, $L=\log n$, $D=\lfloor n/L^a\rfloor$, and $r=\lfloor(1-\epsilon)L/(2\log L)\rfloor$.

There are $r$ distinct integer shifts from each of $[D,2D]$ and $[-2D,-D]$ and at least $n^{\epsilon-o(1)}$ common distinct primes $P=n+k$, $.6n<k\le .8n$, with the following properties.

* At the center, $Q=n+k^2$ has at most eight prime factors counted with multiplicity. If composite, it is **wide** in C001's exact sense.
* For **every** chosen $P$ and **every** chosen $d$, the new start $n-d$ has the genuine pair $P,\ Q_d=P+(k+d)(k+d-1)=n-d+(k+d)^2$ at the admissible offset $k+d$. Thus both sides share the same set of prime columns. Every shifted start can also be required to satisfy A001's short-pair and B043's high-half five-factor conclusions, **at independently chosen offsets**.

**Proof.** Re-run B001-002 on primes in $(1.6n,1.8n]$, replacing both BV endpoints and taking the new prime count $\asymp n/L$ before setting the roughness threshold to its $1/28$ power. The dimension and lift bounds are identical, the length and count still have the original orders, and the strict size exponent $2.005$ still holds. This leaves $\gg n/L^3$ candidates, not an unjustified restriction of the whole-window lower. For large $n$ the small-prime screen in C001 is automatic. Remove $O(n^{7/8})$ narrow composites and $O(n/L^5)$ bad odd columns in A135 (3) at $Y=n$, interval exponent $a+1$, order one.

For each remaining $P$, both $k+d$ intervals lie in $(n/3,3n]$ and are legal high-half offsets at the respective shifted starts, since $D=o(n)$. Each side gives $\gg D/(L\log L)$ choices by A135's uniform $G_*(P)$ lower. Remove destinations exceptional for A001 or B043 over a bounded number of adjoining dyadic shells. Taking exponent $a+4$ for A001, this costs $O_a(n/L^{a+4}+n^{.170})$ per column by injectivity in $d$. Each column therefore supplies at least $(cD/(L\log L))^{2r}$ ordered tuples without repetition for large $n$. At most $(2D)^{2r}$ tuples are possible. One occurs for
$$
 \gg \frac n{L^3}\left(\frac{c}{2L\log L}\right)^{2r}
   =n^{\epsilon+o(1)}
$$
columns. This proves a lower bound, not a count asymptotic.

**Exact challenge.** Put $\ell=k+d>n/2$. If $Q_d=n+j^2$ for any integer $0\le j<n$, then $\ell^2-j^2=d\ne0$ with $|d|\le2D$, impossible since every nonzero difference costs at least $2\ell-1>2D$. The same argument with $|d-d'|\le4D$ shows distinct cells have distinct quadratic primes (equality with the same shift forces the same column). Separately, the combinatorial counting proof survives deleting destinations in **any** additional set of size $n^{1-\delta}$, fixed $\delta>0$, at negligible per-column cost. That is a robustness statement for these counts, not permission to alter arithmetic data. The mechanism admits a hole about the center, and the square-gap obstruction rules out directly recycling these particular quadratic values. Neither rules out other bridges.

### Many destination rows, not just one grid (XR2)

In fact on each side $\gg D$ shifts individually have $\gg |S|/L$ true hits with $P$ in the central set $S$ of wide-or-prime B002 candidates above. The common-column sets can now vary with the shift. Here are the details of the extra second moment.

For $y=n^{.001}$, a sieve of at most four forbidden classes per prime up to $y$ in an interval of length $H\ge n^{.9}$ gives an upper $\ll H\prod(1-\nu_p/p)$ for the surviving count; a full cover means zero. Indeed in the elementary Selberg square of radius $n^{.1}$ the normalizer times this product is the probability that the product of independent selected primes (probabilities $\nu_p/p$) is at most $n^{.1}$. Its expected log is at most $(.004+o(1))L$, so the probability exceeds $.9$. Selberg coefficients are bounded by $\prod(1-\nu_p/p)^{-1}=n^{o(1)}$; rounding costs $n^{.2+o(1)}$ after CRT root counts.

Write $W=\prod_{p\le.001L}p\le n^{.002}$. The distribution of $S$ modulo $W$ is dominated by a constant times the uniform distribution on residues with $P Q$ coprime to $W$. Indeed the B002 lower before simplifying is $\gg nV(r_0)/L$ for the new roughness threshold $r_0$, with $V(z)=\prod_{p<z}(1-\rho_n(p)/(p-1))$. The deletions above do not change that order of lower bound. On a legal progression apply the preceding upper above $.001L$ to $P,Q$ through $y$, using $\nu_p=1+\rho_n(p)$ and $V(y)\asymp V(r_0)$ by B001's dimension bound. The full product splits as $(1-1/p)(1-\rho_n(p)/(p-1))$ at each prime. This proves domination. On uniform legal residues both $G_*(P)$ of A135 and its inverse have bounded mean: at an odd prime the symbol $\chi_p=(\frac{1-4P}p)$ has mean $O(1/p)$ after excluding at most three residues, so either local factor has mean $1+O(p^{-2})$.

On either side write $N(d)$ for the number of shifted hits on $S$. A135 (3) and Cauchy with the inverse mean give $\sum_d N(d)\gg D|S|/L$. For $\sum_d N(d)^2$ sieve integer triples $P,P',d$ through $y$ on the six forms $P,Q(P),P',Q(P'),Q_d(P),Q_d(P')$, where $Q(P)=n+(P-n)^2$. At an odd prime $p$ let $a_p=p-1-\rho_n(p)$ and let $m_d$ count legal $P\bmod p$ with $Q_d(P)=0\bmod p$. Then $m_d\le2$ (quadratic in $P$), and averaging first in $d$ gives
$$
 \mathbb E_d m_d=p^{-1}\sum_{P\ {\rm legal}}(1+\chi_p)=1+O(1/p).
$$
The exact local survival is $\mathbb E_d((a_p-m_d)/p)^2=(a_p/p)^2(1-2/p+O(p^{-2}))$, with two handled separately. Apply the same Selberg square, now with forbidden density at most $8/p$ (the expected log is at most $(.008+o(1))L$). For squarefree $q\le n^{.2}$ the joint forbidden classes number at most $8^{\omega(q)}q^2$; each has rounding $O(n^2/q^2)$ in the box. Total rounding $n^{2.2+o(1)}$ is negligible. Hence including the diagonal
$$
 \sum_d N(d)^2\ll Dn^2 V(y)^2/L^4\ll D|S|^2/L^2 .
$$
Cauchy on rows above a sufficiently small multiple of $|S|/L$ proves the claim. Discarding the previous negligible set of destinations remains affordable.

One can choose the common grid itself among rich shifts. The inverse mean makes $G_*(P)\ge c_0$ on at least nine tenths of $S$ for a small fixed $c_0>0$, giving $\ge c_1 D/L$ choices each side after deleting exceptional destinations. Discard shifts with $N(d)<\eta |S|/L$ on each side. Their total incidence loss per side is $\le2\eta D|S|/L$; for $\eta$ sufficiently small a fixed fraction of columns retains at least $c_1D/(2L)$ choices on both sides by Markov. Repeat the tuple count. The opposite shifts need not have the same magnitude.

## 2. XR2: pay exceptions in the correct dimension

On A043 section A2's fixed-squarefree-$m$ rectangle $X<mr^2\le2X$, $k\le X^{.49}$, B043 section B1's $O(X^{.170})$ exceptional starts cost at most $X^{.660+o(1)}$ sites even with subpower pointwise weights. Thus **if** A043's unproved $\liminf\mathcal R/U\ge-.735$ yields its positive-fraction rows (prime quadratic, squarefree linear partner with at most two factors), they can also satisfy B043's high-half conclusion, except negligibly. The windows do not overlap. C043's $o(X)$ exceptional budget on the unsieved triple count can contain the entire $\asymp_m\sqrt X$ row family; it gives no such transfer. These are distinct quantifiers, not a three-way witness.

## 3. XR3 + XR4: cap total factors in B085's signed test

This is a necessary condition only, with B085 section B1's original ordinary hypotheses and preprint dependencies. In B085 (2) retain the two explicit terms unchanged. Within $B_n^{(17)}$ keep only $s=\Omega(Q)\le59$; the right side can still be taken as $.02583 C$. Alternatively keep $s\le55$ and use $.0159 C$. Neither cap is the crossing-divisor order. The same bounded-kernel exception convention applies after enlarging the finite test list.

Transplant C084 (28)-(29) and C085's factorial argument, **not** the short-window numerical constants. In B079 section B1's integer sieve and B080 (A) weak-law normalization, let $u=.00072$, $t=.997$. Sum $(t-\log_Y d)_+$ over squarefree $j$-prime tags $d\mid Q$ on squarefree support with least factor $\ge Y^u$. Use $x=(.999-\log_Y d)/2\ge.001>u$. The $j$ marks replace B079's three: omit them from the sieve, with fixed $j$ and each prime at least $Y^u$. Rounding still uses $dY^{2x}=Y^{.999}$ and uniqueness of the unordered tag. Since $x^2-(x-u)^2\ge u(t-\log_Y d)$, B079's upper, after summing the local measures, is at most
$$
 (4/u)\, 7.235^j C/j!+o(C),
 \qquad \log(t/u)<7.235 .
$$
The finite-band transfer of B080 applies with strict slack. Each output of order $s\ge S$ pays at least $\binom{s}{j}(t-2j/s-o(1))$ by averaging its tag log products before clipping. B084's crossing subsets inside the other $s-1$ primes form an antichain: adjoining a prime multiplies the product by at least the least prime, whereas the crossing interval is open on the left and has precisely that ratio. Only even orders $\le16$ are positive in B085; a uniformly random maximal chain therefore gives at most $\binom{s-1}{16}$ positive crossings for $s\ge56$. Negative crossings need not be charged for this lower bound. The resulting ratio decreases with $s$. The charge divided by $C$ is bounded in limsup by
$$
 \frac{4(7.235)^j\binom{S-1}{16}}
 {u\,j!\binom Sj(t-2j/S)} ,
$$
giving $.00016659$ or less for $(S,j)=(60,29)$ and $.010069$ or less for $(56,27)$. With all signs charged at $S=60$ replace 16 by 17 for $.00042136$ or less. This leaves the lower orders and the two unbalanced terms unpaid.

An optional stronger cutoff uses $e^{-5z}(t-z)_+$ in place of $(t-z)_+$ at $z=\log_Y d$. This function is convex (upward derivative jump at $t$), so Jensen still applies. In the upper, the $j$-fold prime mass now uses $\int_u^t e^{-5v}\,dv/v<E_1(5u)<-.577-\log(.0036)+.0036<5.054$ by B084's exponential-integral bound. In the preceding charge replace $7.235$ by $5.054$ and multiply by $\exp(10j/S)$. At $j=25$, $S=52,51$ the two bounds are below $.00725,.02247$ respectively, leaving $>.0187C$ with $s\le51$ or $>.0035C$ with $s\le50$ in the crossing term.

## 4. XR4: C's surviving sparse bill needs a very small signed numerator

Use B120 section B1, B124's pointwise candidate lower, B125 (A3), B127 (A1), C115 (94b), C120's repricing and C121 section C2. With $L=\log X$, $M=\lceil X^{.52501}\rceil$, the **same** $V=(2M,2.1M]$, let $A(n)=\sum_{k\in V,P\ {\rm prime}} F(Q)$, $Z_n=A(n)/B_{F,n}$, $\lambda=X^{-.00002}$. Every genuine hit is a C candidate and $F\le2g$ for log-prime $g$. Therefore
$$
 S'_n\le\lambda M-A(n)/2.
$$
If $A(n)\ge4\lambda M$ then every certified sparse member has zero bill on that row: $\lambda M/\kappa\asymp X^{.50014}$ dominates $L^2\sqrt N$ with $N\asymp X^{.50016}$. Since $\#\mathcal Y_n\gg M/L^3$ and $W_F\gg L X^{-o(1)}$ uniformly (ineffective), a surviving contribution requires **one-sided** $Z_n\le X^{-.00002+o(1)}$, not merely $Z_n<1/2$. In particular B127 (A1)'s hypothetical aligned rows with $Z_n\gg_\epsilon\Delta\gg q^{-1/2}/L$, $q=X^{10^{-12}}$, all disappear from this bill even though they can fail B125's signed half-price test. No real zero is assumed for the deterministic filter. C127's positive-density information or A127's displaced donors do not bound the remaining fourth moment at single-row scale.

## 5. XR5: a sparse, relatively Fourier-flat residual for C169

Classically use the exact C166-167 rectangle and C169 (201) with $K=L^{.49}$, $L=\log X$. Write
$$
 \Delta(g)=\sum_{d\in\mathcal D}3^{\omega(d)}
 \left|\sum_{P\in\mathcal P\ {\rm prime},\, n\in\mathcal N}
 g(n)1_{(Q,W)=1}(1_{d\mid Q}-1/d)\right|.
$$
For a row indicator of density $\alpha\ge e^{-L^{.30}}$ on $\mathcal N$, apply **only** B169's centered logistic lemma with additive atoms and $\epsilon=L^{-.15}$, not its #003 tile theorem. We get $0\le m\le1$, $\mathbb E m\le\alpha$ and $r=g-m$ with
$$
 |r|\le1,\qquad \mathbb E|r|\le2\alpha,\qquad
 \sup_\theta|\mathbb E r(n)e(\theta n)|\le3\epsilon\alpha.
$$
Indeed the score mass is $O(\epsilon^{-1}\log(e/\alpha)+\log(1/\epsilon))=O(L^{.45})$ by the potential decrease and centering; for $1-\alpha<\epsilon\alpha/2$ take $m=\alpha$. The relative polynomial in B169 has additive coefficient mass $\exp(O(L^{.45}\log^2L))=\exp(o(K))$. Thus the reverse triangle inequality and (201) give $|\Delta(g)-\Delta(r)|\le\Delta(m)\ll MN e^{-.39K}$. The exact twisted presieve denominator is essential.

For thinner selectors $\Delta(g)\ll\alpha MN L^{O(1)}$ suffices **absolutely**, not relatively. For fixed $n$ dominate the divisibility sum by $4^{\omega(Q)}$. As in A169's divisor grouping, omit the bounded number of prime factors above $M^{1/4}$ and group the rest until each completed product exceeds $M^{1/4}$, never exceeding $M^{1/2}$. Since $Q\le5M^2$, at most ten groups suffice. The largest by cardinality gives $4^{\omega(Q)}\ll\sum_{h\mid Q,\ h\le M^{1/2},\,\mu^2(h)=1}4^{10\omega(h)}$. Each such $h$ allows at most $2^{\omega(h)}$ roots in $k$, and the Euler product yields the asserted fixed log power after summing even over integer columns. The $1/d$ part costs $O(L^3)$ per site. It remains to bound the joint residual against the actual divisor-root tests, not just single Fourier modes.

## 6. XR6: adaptive interval leaves at the short quadratic scale

Assume B211 section B2's **external #003** premise including modulus one. Inspired by the row-dependent first queries of C211 (285), let $H=\lfloor X^{.30}\rfloor$, $R=\lfloor X^\rho\rfloor$, $0<\rho\le10^{-8}$, $D=\lfloor X^{.01}\rfloor$ and
$$
 G_n(k)=C_R(n-k)C_R(n+k)(\Lambda-C_D)(n+k^2).
$$
After seeing $n$, allow any family of residue leaves $k=b\bmod d$ with $d\le X^\tau$ disjoint **as periodic sets before windowing**. Each carries its own weight of modulus at most one and its own interval within $[H]$. Call the resulting mask $w$. Then
$$
 \left\|\sup_w\left|\sum_{k\le H}w(k)G_n(k)\right|\right\|_{\ell^2_n(X,2X]}
 \ll \sqrt X H X^{-10^{-6}+2\rho+\tau+o(1)}.
$$
Indeed retain the norm **before** row Cauchy in B197's quadratic convolution and B211 (B): for each common real $\theta$ the $e(\theta k)$ sum has the displayed bound without $\tau$, by summing tile squares and paying both linear expansions. Expand each interval on the cyclic group of length $H$; coefficient $j$ has size $O(1/(1+|j|))$ at centered frequencies. At each $j$ the remaining periodic weights have only $O(X^{2\tau})$ possible rational frequencies. Parseval on the common lcm bounds the coefficient Euclidean norm by $O(1/(1+|j|))$ by disjointness. Cauchy in those rational frequencies at each start permits row-specific choices; then take the row norm and sum $j$. For $\tau=4\cdot10^{-7}$, the defect is $O(HX^{-3\cdot10^{-7}})$ outside $O(X^{1-5\cdot10^{-7}})$ starts by Chebyshev. This does not condition on C211's hidden larger prime or replace either linear model by actual primes. A211's selected-band estimate does not imply such replacement.

### Erasing a quarter-power set of starts (XR6 + XR5)

This is a **countermodel to inference from numerical output estimates alone**, not a claim about the primes or #003. Take any set $E$ of $\le X^{.25}$ starts $X<n_0\le2X$. Erase every $n_0+j^2$ for $0\le j<n_0$, $n_0\in E$, from a synthetic prime-label predicate and set $\Lambda$ to zero at those values, keeping all model weights fixed. No Sun witness remains at any start of $E$ in this predicate.

* In B250 section B2's constructed arrays all labels are $\le3X$ for large $X$, so the relevant erasure set has size $O(X^{.75})$. With $f(a)=a(a-1)$ and $z=n+k-f(i)$, any $z+f(a)$ or $z+f(a)+f(b)$ fixes $n$ given the erased label, $k$ and the three differences $i-k,a-k,b-k$ of size at most $D\le X^\xi$ in B250's common block. For $H_0\le H\le2H_0$, this contaminates $O(X^{.75}H_0D^3)$ central incidences $(n,k)$. Discarding $O(X^{.76})$ further starts over the doubling list leaves $\le HX^{-.005}$ contaminated offsets per remaining start ($\xi<10^{-13}$). B250's indicated hit lower $HX^{-o(1)}$ makes the additional fraction power-small, including for the rare prescription. This fits the inverse-log budgets or, for fixed array size, power budgets with possibly weakened exponents. This preserves the numerical array and incidence bounds, **not** ancillary arithmetic or retention assumptions.
* In the adaptive estimate above the number of changed sites $(n,k)$ is $O(H X^{.75})$ by fixing $k$ and the label. Cauchy within each row and $X^{o(1)}$ pointwise model costs give extra norm $\ll H X^{.375+o(1)}$, negligible. In C169 (201) at most $O(X^{.25}(\sqrt M+1))$ central labels $P$ can be erased by spacing of squares. The weighted divisor cost per site is $X^{o(1)}$ and $X^{.25+o(1)}N\sqrt M$ fits that estimate since $M\asymp X^{.52501}$.

Thus these large-incidence and adaptive numerical controls tolerate specified holes. This argument does not preserve prime identities, Dirichlet series or the theorems from which the estimates were deduced.

**Checks and scope approvals.** XR1, XR2, XR3, XR4, XR5 and XR6. XR2 challenged XR1 on interval restriction, endpoint spacing and diagonal deletion. XR3 checked the scope of XR2. XR4 tested the crossing signs and XR3 checked XR4's shared-window implication. XR5 and XR6 checked each other's Fourier budgets. The six seats are internal contributors, not six independent external referees.
