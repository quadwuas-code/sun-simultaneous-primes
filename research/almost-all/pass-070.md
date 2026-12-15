# A070: A sharp short-square obstruction and joint control under row selection

## A1. A sharp obstruction for coupled short-divisor squares

Use [A069](pass-069.md)'s $m=1$ full box, $x$, $w=L^{4000}$ and $T=LV_w$. Consider even a **joint**, not necessarily product, square with underlying polynomial
\[
 F(P,Q)=\sum_{e\mid P,d\mid Q}\lambda_{ed},\qquad
 \lambda_{11}=1,\quad |\lambda_{ed}|\le L^{10}.
\]
The indices here are squarefree with primes $>w$. Coefficients may vary with $Y$. For a fixed $\epsilon>0$ assume that for **every pair** of supported indices (even the same twice) the following lcm budgets hold:
\[
 [e,e']^{3/2}[d,d']^2\le Y^{1-\epsilon},\qquad
 \begin{cases}
 [e,e']\le Y^{1/3-\epsilon}& d=d'=1,\\
 [d,d']\le Y^{1/4-\epsilon}& e=e'=1 .
 \end{cases}                                                   \tag{1}
\]
This is more general than a rectangular or triangular cutoff on individuals; common factors can lower the lcm. On squarefree composites on both sides with no prime $\le w$ put
\[
 C(F)=\mathcal N^{-1}\sum_{\rm these\ pairs}\log P\log Q\,|F(P,Q)|^2.
\]

In the independent Bernoulli model of A069 let $\|F\|^2$ denote mean square. Write $F(0,\cdot)$ for setting **all linear divisibility indicators to zero**, and similarly for the other argument. Define
\[
 K(F)=1+T^2\|F\|^2-T\|F(0,\cdot)\|^2-T\|F(\cdot,0)\|^2 .
\]
The two conclusions are
\[
 \begin{split}
 C(F)&=x-1+K(F)+o(1+T^2\|F\|^2),\\
 K(F)&\ge35-o(1)+(5/12-o(1))T^2\|F-F_*\|^2.                 \tag{2}
 \end{split}
\]
Here $F_*$ is the product of the A069 $H$ functions at the **formal endpoints** $u_P=1/6,u_Q=1/8$. It is used only in the model. The floor 35 is sharp as an infimum of limits: take fixed exponents approaching those endpoints from below with no tag cuts in A069. Thus this whole method of choosing short squares cannot improve the limiting fractional deficit $1/35$ just by optimizing coefficients. It does **not** rule out proving the required composite lower by new arithmetic.

### Transfer, including the larger individual moduli

Expand $|F|^2$. The complete mixed estimate in [A067](pass-067.md) still applies to all the lcms $a,b$ allowed in (1), even outside the old rectangle. Indeed [A040 (3)](pass-040.md) with both lengths at the square-root scale bounds the nonzero cost relative to the trivial local majorant by
\[
 Y^{o(1)}\big(a^{1/2} b Y^{-1/2}+a^{3/2}b^2Y^{-1}\big),
\]
saving a power by (1) (take Fourier truncation slack sufficiently small). Also $b\le Y^{1/2-\epsilon/2}$, as needed for the zero second frequency. The additional small-prime sieve costs $Y^{o(1)}$. Coefficients at an lcm cost at most $L^{20}3^{\omega(ab)}$ times a further divisor power for shared primes. The complete majorants sum to a log power before these savings. For prime $P$ only $e=e'=1$ survive, so the axis budgets are exactly what [A066](pass-066.md) and A067 need on the two respective margins.

Use A069's Bonferroni, removal of repeated primes and replacement of joint by independent local laws. Its moment bounds absorb the extra $L^{20}$: physically $|F|\le L^{10}\tau(P)\tau(Q)$, and in the two models $|F|\le L^{10}2^{N_P+N_Q}$ with $N_i$ the number of successful indicators through $Y$. Cauchy for the two sides bounds its fourth moment by $O(L^{40+256})$. Thus coupling costs $o(1)$ even after both logarithms. Replacing $\log P,\log Q$ outside true prime weights by $L$ on the nonnegative physical terms costs a relative $O(1/L)$. The joint and two marginal normalizations are therefore $T^2,T,T$ up to relative $o(1)$ and additive $o(1)$ after multiplying by their respective model norms squared. The norm bounds below absorb these relative errors. Since $F(0,0)=1$, inclusion-exclusion gives the first formula in (2).

### Why large individual indices cannot defeat the endpoint

Use the orthonormal basis on each side
\[
 b_r=\prod_{p\mid r}\frac{g_p-1_{p\mid i}}{\sqrt{g_p(1-g_p)}},
 \qquad b_r(0)=\sqrt{h_i(r)}
\]
with A069's $g_p,h_i$. A divisor monomial expands only onto divisors of its index. Thus the support of the coefficients $f_{ed}$ of $F$ in this basis still satisfies the **mixed** lcm bound. In the contracted polynomial $F(\cdot,0)$ the basis support separately satisfies the **linear axis** bound by first deleting every $d>1$ in the original expansion. Similarly for $F(0,\cdot)$. The axis bound is not imposed on uncontracted basis indices.

Use the following overlap observation. Any subset of pairs of indices up to $Y$ for which every two members satisfy $(e,e')(d,d')\ge Y^\nu$ has total weight $\sum h_P(e)h_Q(d)=O_\nu(Y^{-c_\nu})$ for fixed $\nu>0$. Square the sum and insert $Y^{-\nu/2}\sqrt{(e,e')(d,d')}$. The unrestricted product up to primes $\le Y$ costs log powers, since the local sums are $1+2h_i(p)+\sqrt p\,h_i(p)^2$, $h_i(p)\ll1/p$. This includes the one-variable case.

* Among mixed basis indices, those with $e>Y^{1/3}$ have $(e,e')\ge Y^{2\epsilon/3}$ by (1); similarly $d>Y^{1/4}$ forces $(d,d')\ge Y^{\epsilon/2}$. Thus even the one-dimensional projections of these high sets have negligible weight. By Cauchy on each column or row and A069's $G$ sums,
\[
 \|F(0,\cdot)\|^2\le(1/3+o(1))T\|F\|^2,\qquad
 \|F(\cdot,0)\|^2\le(1/4+o(1))T\|F\|^2.                        \tag{3}
\]
These bounds hold for $F-F_*$ too since $F_*$ adds only low indices.
* In the contracted axes the same argument gives negligible weight to the sets $e>Y^{1/6}$ and $d>Y^{1/8}$ respectively. In the mixed basis the corner with **both** inequalities strict also has negligible weight: each $e^{3/2}d^2>Y^{1/2}$ there, so every two members have $(e,e')^{3/2}(d,d')^2\ge Y^\epsilon$.

Write $D=F-F_*$. In the central rectangle $e\le Y^{1/6},d\le Y^{1/8}$, the coefficient of $F_*$ is $\sqrt{h_P(e)h_Q(d)}/(G_P G_Q)$, using the two endpoint sums. Thus $\langle D,F_*\rangle$ is evaluation at $(0,0)$ restricted to that rectangle divided by $G_PG_Q$. The full evaluation vanishes. The missing rows and columns count the two high **contracted** tails minus their high-high intersection. Each contributes $O(Y^{-c}\|D\|)$ by Cauchy, the preceding negligible weights and (3), absorbing log powers into $c>0$. The two contracted inner products with $F_*$ obey the same bound by their respective tails. Consequently all cross terms in $K(F)$ cost $o(1+T^2\|D\|^2)$.

Finally $G_P\sim T/6,G_Q\sim T/8$ and
\[
 K(F_*)=(T/G_P-1)(T/G_Q-1)=35+o(1).
\]
Apply (3) to $D$ to get the stated coefficient $1-1/3-1/4=5/12$. In particular $C(F)\ge 34+x-o(1)$ uniformly. The missing strict improvement in the endpoint direction is precisely where pure positivity and the short projections stop; this is not a no-go theorem for signed long correlations or for arbitrary larger supports.

### Row consequence for the actual two-prime test

Apply A2's row argument below **separately** to A069's no-tag product with $(u,v)=(.1665,.1249)$ in our full $m=1$ box. Let $\ell_r$ be the real length of the allowed $k$ interval. Put
\[
 \sigma_w(r)=\prod_{p\le w}\frac{1-\nu_p(r)/p}{(1-1/p)^2},\qquad
 \nu_p(r)=\#\{k\bmod p:p\mid (r^2+k)(r^2+k^2)\},\qquad
 \omega_r=\ell_r\sigma_w(r)/\mathcal N .
\]
Then with A069's weights
\[
 \sum_r\left|\mathcal N^{-1}\sum_{k\in\Box_r}U_P(P)U_Q(Q)
                       -\omega_r/(uv)\right|=o(1).             \tag{3a}
\]
In particular $\sum_r\omega_r=1+o(1)$. These weights are not constant in the row.

Indeed the two levels are $.333,.2498$. With length $\sqrt Y$, A2's three root-mean-square exponents before losses are $.4163,.4578,.4993$ respectively, all below $.5$. Remove the $O(1)$ rows touching the endpoints of $I$ at cost $Y^{1/2+o(1)}$ physically and use a common offset interval for the rest, smoothed at relative width $L^{-B}$ for a sufficiently large fixed $B$. The physical transition cost is $o(Y)$ by A069's divisor moments and Cauchy. The local transition is negligible by the row bounds just below. Replace $\log P\log Q$ by $L^2$ by positivity. The small-prime sieve and square removal are as in A069. For each fixed row the large-prime divisibility law differs from the independent marginal model by total variation $O(L/w)$: outside primes dividing $r(1+r^2)$ the two split roots or zero inert roots are disjoint from the single linear root, giving $O(1/p^2)$ per prime; the $O(L)$ exceptional primes cost $O(1/p)$ each. The same moment argument as in A069 applies since even the larger root probabilities are $\le2/p$ for $p>w$. This gives the factor $1/(uv)$ after the exact row survival product. The estimates are uniform for every choice of bounded row signs, proving (3a).

To control the row factors used here, $\sigma_w(r)\ll\prod_{p\mid r(1+r^2)}(1+C/p)$: away from these primes the factors are $1-\chi_4(p)/p+O(p^{-2})$, with bounded partial products in the fixed field. Each fixed positive integer moment has bounded row average. Expand the majorant: the number of roots of $d\mid r(1+r^2)$ is at most $3^{\omega(d)}$ for squarefree $d$, so the main series converges with denominator $d^2$ and the rounding terms cost only a log power up to $d\ll Y^{3/2}$. In particular $o(R)$ exceptional rows carry $o(1)$ of $\sum\omega_r$.

Write $M_r=\mathcal N^{-1}\sum_{k\in\Box_r}(\Theta(P)U_Q+U_P\Theta(Q))$. Inclusion-exclusion on each row and nonnegativity of the remaining composite term give
\[
 x\ \ge\ \sum_r(M_r-\omega_r/(uv))_++o(1).
\]
This gives a necessary constraint on concentration of the two true margins under failure, not a proof of concentration. The argument does not extend (3a) to arbitrary genuine-prime row weights.

## A2. Joint divisor control with arbitrary row selection

Keep the original $.499$ fixed-$m$ setting and exact [A065](pass-065.md) half-marker, **not** [A069](pass-069.md)'s auxiliary $D_*$. Write $R=X^{1/2},H=X^{.499}$, $n=mr^2$, $P=n+k,Q=n+k^2$. Let $\psi(r,k)$ be the smooth cell bump of [A057](pass-057.md), $I_r=\int\psi(r,t)\,dt$. Take the legal cell $r\equiv a,k\equiv b\bmod W$. For $p\nmid W$ put $\nu_r(p)=\#\{k\bmod p:p\mid PQ\}$ and set
\[
 \mathfrak S_{r,W}=
 \prod_{p\mid W}(1-1/p)^{-2}
 \prod_{p\nmid W}\frac{1-\nu_r(p)/p}{(1-1/p)^2}.
\]
The local factor must stay **inside** any selected set of rows.

For every fixed $\epsilon>0$, apart from $O_{m,\epsilon}(X^{.4955+\epsilon})$ rows in the cell (fixed window and log exponents implicit), every row with $I_r\gg H L^{-O(1)}$ satisfies
\[
 \boxed{\displaystyle
 \sum_{k\equiv b\bmod W}\psi(r,k)
    \Big(\sum_{i=1}^9 I_i(P)\Big)\,g(Q)
 \ \ge\ 26.45\,\frac{\mathfrak S_{r,W} I_r}{W L^2}.}             \tag{4}
\]
Here $I_i(P)$ and $g(Q)$ are A065's exact squarefree masks with floors $.103,.050$ and norm half-charge through $.110$; $I_r$ without an argument denotes only the integral. In particular the same absolute exception count works for **any** subset selected afterwards, including the actual [A011](pass-011.md) deficient starts of the form $mr^2$. On truly pair-free rows the left side, if positive, must come entirely from offsets with at least one composite. We do not bound how many deficient rows lie inside the exceptions, nor infer from A011's longer-window abundance threshold a negligible two-prime count on this shorter window.

### The row mean square

For squarefree $e\le X^{.3319}$, $d\le X^{.2489}$ coprime to $W$ but not necessarily to one another, let $\rho_r(e,d)$ be the conditional density over $k\bmod [e,d]$ of $e\mid P,d\mid Q$ at the actual row. Given any coefficients $|\lambda_{ed}|\le X^{o(1)}$ independent of the row, put
\[
 \Delta_r=\sum_{e,d}\lambda_{ed}\left(
 \sum_{k\equiv b\bmod W}\psi(r,k)1_{e\mid P,d\mid Q}
        -\frac{I_r}{W}\rho_r(e,d)\right).
\]
Then
\[
 \left(R^{-1}\sum_{r\equiv a\bmod W}|\Delta_r|^2\right)^{1/2}
             \ll_\epsilon X^{.49675+\epsilon}.                  \tag{5}
\]
The sum over $r$ here and below is restricted to $X<mr^2\le2X$, $r>0$. In particular the discrepancy summed over **any** $N$ of these rows costs $O_\epsilon(\sqrt{NR}\,X^{.49675+\epsilon})$, without a regularity assumption on their indicator. This is an estimate for each fixed array, not a sum over moduli of absolute row errors.

To prove it, take $e\asymp E,d\asymp D$ and fix $s=(e,d)$, $d'=d/s$. The common primes require exactly $s\mid n(n+1)$ once $k\equiv-n\bmod e$. On $d'$ expand the norm-root test into at most $3^{\omega(d')}$ signed terms
\[
                  1_{v\mid r}\,1_{k\equiv\beta r\bmod d'},\qquad v\mid d'.
\]
Indeed at a split odd prime use the two roots of $-m$ times $r$, subtracting their intersection $p\mid r,k$; at an inert prime only this intersection occurs. At $2$ or a divisor of $m$ use the unique linear root. Combine by CRT. Group also by $v$; the common row test $1_{s\mid n(n+1),\,v\mid r}$ can now be dropped **after squaring** that group's absolute sum, as can $r\equiv a\bmod W$.

For each surviving residue in $k$ apply Poisson at modulus $M=W e d'\asymp WED/s$. The zero terms give exactly the displayed density after recombination. Truncate the remaining frequencies to $1\le |h|\le J=X^\delta WED/(sH)$ for arbitrarily small fixed $\delta>0$, with negligible tail by smoothness. If $J<1$ nothing remains. The amplitude is $O((H/M)L^{O(1)})$, with its row derivative bounded by the same times $1/R$ up to logs. The CRT phase in $r$ is quadratic with leading coefficient
\[
                 -hm\,\overline{Wd'}/e
\]
up to the common Fourier sign. All linear and constant terms may be retained without cost in the next bound.

In the squared sum compare two terms indexed by $e,h$ and $e_1,h_1$, writing $q$ for the reduced denominator of the difference of leading coefficients. Then
\[
 \frac{ee_1}{(e,e_1)^2(hm,e)(h_1m,e_1)}\ \le\ q\ \le\ ee_1 .
\]
Indeed every prime occurring on just one side survives unless it divides that numerator's $hm$ or $h_1m$. The normalized incomplete quadratic sum on any subinterval of length $O(R)$ is at most
\[
 L^{O(1)}(q^{-1/2}+R^{-1/2}+\sqrt q/R).
\]
This follows by differencing once: before dividing by $R^2$ the square is $O(R+(1+R/q)(R+q\log(2q)))$ by grouping shifts modulo $q/(q,2)$. Partial summation handles the amplitudes.

Summed against the trivial counts of the two indices, the $q^{-1/2}$ term costs an average $\ll X^{o(1)}s/E$. In fact $\sum_{1\le h\le J}\sqrt{(hm,e)}\ll_m J\tau(e)$ and
$\sum_{e,e_1\asymp E,\ s\mid e,e_1}(e,e_1)\ll s(E/s)^2\log(2E)$
by summing divisors of the gcd after division by $s$. For each $e$ we have $O(D/(sv))$ choices of $d'$, with $X^{o(1)}$ root terms each. The count of frequencies cancels $H/M$ up to $O(X^\delta)$. Thus this group's root mean square costs at most
\[
 X^{\delta+o(1)}\frac{ED}{s^2v}
       \left(\sqrt{s/E}+R^{-1/4}+\sqrt{E/R}\right).
\]
Sum by the triangle inequality over $s,v$ and dyadic boxes. The three exponents before losses are bounded by $.41485,.4558,.49675$ respectively. This proves (5).

### Applying (5) to the matched marker

Use [A069 A2](pass-069.md)'s pre-sieve at $w=L^{4000+A_0}$ and its level slack, with linear sieve lowers and uppers on primes $>w$. On $P$ take the lower and upper at floor $.103$, denoted by $l_P,u_P$ here. On $Q$ use
\[
 l_Q=S^-_{.050}-\tfrac12\sum_{X^{.050}\le p\le X^{.110},\,p\mid Q}
                      S^+_{.050;p},\qquad
 u_Q=\tfrac12(S^+_{.050}+S^+_{.110}).
\]
The tagged upper uses residual level $X^{.2489}/p$ before pre-sieve slack, or the level at the right endpoint of a fixed sufficiently fine exponent bin. Thus the actual mask before squarefreeness lies between these bounds after pre-sieving. The vector lower
\[
                      l_Pu_Q+u_Pl_Q-u_Pu_Q
\]
is valid by expanding the product of the two nonnegative upper excesses. Its coefficients have at most divisor and logarithmic losses on the indices in (5).

For clarity on the signed pre-sieve, approximate $1_{p\nmid PQ\ (p\le w,\ p\nmid W)}$ by the even Bonferroni sum near $\log L$. Pay its last elementary symmetric sum times the **absolute divisor expansion** of the vector expression for the error. Both resulting arrays meet (5), expanding a shared small-prime test by inclusion-exclusion, with $w^{O(\log L)}=X^{o(1)}$ absorbed within the level slack. In the row model the small-prime error beats every log power by Stirling since $\sum_{p\le w}\nu_r(p)/p=O(\log\log w)$; the absolute large-prime expansion has log-power expectation by Euler products with at most three forbidden residues per prime.

For $p>w$ the row model can be coupled to A069's two independent marginals at total variation cost
\[
 \ll_m \sum_{p>w}p^{-2}+\sum_{p>w,\ p\mid n(n+1)}p^{-1}\ll_m L/w .
\]
Away from these exceptions the norm has $1+\chi_{-m}(p)$ roots, the linear form one and no root is shared. As in A069, Cauchy and moments of $2^{N_i}$ absorb the weights (the marker contributes at most another log factor in moment bounds by counting marked primes). At small primes the exact joint product is
$\mathfrak S_{r,W}V_w^2(1+o(1))$ uniformly: the omitted tail has logarithm a fixed nonprincipal prime character tail plus $O_m(L/w)$ by the same root formulas. The product is bounded below uniformly, since $p\mid n$ gives only one forbidden residue, $p\mid n+1$ can only improve the generic factor, and $2,3$ always have a legal residue. At $3$, two norm roots already include the linear root. These observations also give at most log-power growth.

Consequently, in units $\mathfrak S_{r,W}I_r/(WL^2)$ the model lower is at least
\[
        B_0 D+C M_0-CD+o(1)>26.4582+o(1)
\]
in the limit of fine bins, with $B_0=4.811864617710$, $M_0=6.368684575438$, $C=6.090711242140$, $D=9.642721286690$ from A065's exact wider delay arrays. Indeed $B_0,M_0$ lower-bound the two marginal lower prices and $C,D$ upper-bound the two upper prices; the vector expression decreases in either upper with the lowers fixed. Take fixed bins leaving a margin over $26.45$. Endpoint conventions can use strict lower cutoffs; single-prime endpoints cost $o(1)$ in the model.

By (5) the physical arrays have discrepancy $o(HL^{-B})$ for any fixed required $B$ off $O_\epsilon(X^{.4955+\epsilon})$ rows, by Chebyshev since $.5+2(.49675-.499)=.4955$. Lastly repeated factors on the rough support cost $X^{.95+o(1)}$ over the whole box by injectivity on $P$ and the representation bound on $Q$, hence affect at most $X^{.451+o(1)}$ further rows at that precision. This proves (4). Short joint tests now tolerate arbitrary selection at a quantified cost. Neither of the mixed **genuine** marginals in A069 (5) has been transferred to arbitrary selected rows, and (4) does not force two factors, let alone two primes.

### A weaker constant with no exceptional rows

For the **same** mask, (4) with $26.45$ replaced by $5.78$ holds for **every** row satisfying the stated window conditions, for sufficiently large $X$ at fixed $m$. Indeed take $\theta=.2815,t=.2174$ in just the sieve weights. Now $\theta+t=.4989<.499$. Even the trivial discrepancy in each row costs $O(X^{.4989+o(1)})$: there are at most $2^{\omega(d)}$ compatible offset classes per modulus pair, with at most logarithmic rounding cost per class by partial summation. The local comparison is unchanged. In A065's wider replay substitute $(t,s)=(4348,5630)$ and keep $(z,y)=(1000,2200)$, with $2060$ for the linear floor. At scale $10^{12}$,
\[
 (M_0,D,C,B_0)=(5436580524639,10267646770433,7104795737123,3906525254117).
\]
Thus $B_0 D+C M_0-CD>5.78708$ before bin losses.

Here squarefreeness must also be enforced **per row**. Up to $p\le X^{.44}$ use the counts modulo $p^2$ starting at $p\ge X^{.050}$. The linear argument has one root and the norm has at most two for $p\nmid n$. This costs $\ll H X^{-.050}+X^{.44}$ offsets. At each of the boundedly many such $p\mid n$ use $p\mid k$ for the norm, with cost $\ll H X^{-.050}+1$ each. For larger squares write the argument as $h p^2$ with $h\le3X^{.12}$. For $P$, adjacent values of $hp^2$ in range are spaced by $\gg\sqrt X$ for fixed $h$. For $Q$, write $h=\ell j^2$ with $\ell$ squarefree. When $\ell=1$, $(jp-k)(jp+k)=n$ suffices. Otherwise $k+jp\sqrt\ell$ is an algebraic integer of norm $-n$ in a real quadratic field. There are at most $\tau(n)$ integral ideals of norm $n$ by the split, inert and ramified factorizations. For each such principal ideal there are only $O(1)$ admissible generators: the positive embedding is $\asymp\sqrt X$, and distinct positive unit ratios greater than one are bounded away from one uniformly by integer trace and norm $\pm1$. This gives $X^{.12+o(1)}$ offsets over all such $h$. All these costs are negligible on the row scale in (4).

This last result also applies if a single selected start of this fixed kernel has no prime pair. It ensures many **rough marked offsets**, not that any of those offsets carry two primes.

**Mutual checks.** A1 checked A2’s shared-root expansions, quadratic differencing, gcd averages, three exponents, vector signs, local product, exception count and per-row square removal. A2 checked A1’s lcm obstruction, central projection, factor $5/12$ and square-root row consequence. Both approve.

**Milestone 50/100 (+0).** Genuinely selected prime margins and prime pairs remain open. Stop at 070 for the joint council.
