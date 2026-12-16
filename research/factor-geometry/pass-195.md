# C195: Exclusions chosen after seeing the factors and a nonresonant four-cycle

**R37 Persistent. 55/100 (+0) on every-start prime pairs.** Both arguments are classical. C1 allows the larger-prime exclusions to be chosen after inspecting each selected row, separately for every least prime, with an interval-complexity charge. C2 pays a simultaneous family of translated linear resonances in the four actual continuous frequencies. Neither result closes the prime-pair problem.

## C1. A larger-prime deletion chosen separately on each row and for each least factor

Keep the full [C190 (243)](pass-190.md) sector and offset statement, including its rowwise arbitrary least-prime deletion. Also keep [C193 (249)](pass-193.md) and [C194 (251)](pass-194.md), with their prescribed families fixed as there. All small constants may shrink. Fix $0<\zeta<\delta$, where $\delta$ is C190's constant. There is a fixed positive fraction of starts in the sector on **each** of which we can additionally delete larger primes by the following rule, without falling below $\gg_\zeta S(n)M/L^2$ surviving offsets.

For each relevant dyad $[T,2T)$ of C194 use
$$
 \mathcal P_T=\{p\text{ prime}: M^{.501}\le p\le M^{1-\delta},
             \ 2M^2/T\le p\le 6M^2/T\},\qquad
 R_T=\lfloor T/M^{1+\zeta}\rfloor .
$$
Use only dyads meeting $4M^{1+\delta}< q\le 6M^{1.499}$, so $T\ge2M^{1+\delta}$ and $R_T\gg M^{\delta-\zeta}$. Indeed $4M^2<Q<6M^2$ implies these restrictions on every semiprime in (243). For every $p\in\mathcal P_T$ let $\mathcal D_{n,p,T}$ consist of the primes in a union of $K_{n,p,T}$ real intervals within the dyad, clipped to the relevant range. We can require $q\notin\mathcal D_{n,p,T}$ **simultaneously for every choice of the family** satisfying
$$
 \boxed{\displaystyle
 \sum_{T}\sum_{p\in\mathcal P_T}\frac1p
  \left(L\sum_{q\in\mathcal D_{n,p,T}}\frac1q
         +\frac{K_{n,p,T}}{R_T}\right)\le\varepsilon_\zeta .}       \tag{253}
$$
Here and below simultaneously means each choice leaves the stated number of offsets, not that the same offsets must survive every choice. Both this family and the least-prime exclusions $\mathcal A_n$ may be chosen after seeing all factors on the row. Prime $Q$ is untouched.

For instance, take $\zeta=\delta/4$. On each selected row we may exclude **any** set of larger primes of sufficiently small reciprocal sum formed by at most $M^{\delta/2}$ intervals per dyad, independently of $p$. Indeed $\sum_{p\in\mathcal P_T}1/p\ll1/L$ by the elementary prime upper bound, and there are $O(L)$ dyads. Arbitrary scattered sets do not qualify just by having small reciprocal sum: the set of all larger factors seen on a row has mass $O(M^{-\delta})$ but need not have the required interval complexity.

### One common deletion pays for all cells unusually poor in primes

Divide each dyad into $R_T$ equal intervals, taking disjoint half-open cells and clipping at the relevant endpoints. For a fixed small $\kappa>0$ mark every cell whose prime reciprocal sum is below $\kappa/(R_T L)$. All primes of the marked cells together cost $O(\kappa)$ in reciprocal sum. Remove this **one common set** by [C192](pass-192.md), adding this debit to the two prescribed ones before Markov as in C191–194. Choose $\kappa$ sufficiently small at this stage. Discard also C190's negligible comparison exceptions. This chooses the good rows independently of all subsequent $\mathcal D_{n,p,T}$. No lower theorem for primes in individual short intervals is required.

### Pay the unmarked cells by an upper sieve on the original offset

Fix such a start and a prime $p\in\mathcal P_T$. For a single cell, $(n+k^2)/p$ in that cell restricts $k\in V$ to an interval of length $O(pT/(M R_T))=O(M/R_T)$. Count the possible hits with $p\mid Q$ using the nonnegative [C190](pass-190.md) upper sieve $W_b$, $b=\zeta/1000$. Its moduli are coprime to $p$ and the congruence for $Q$ has at most two roots modulo $p$. The CRT calculation there, on this shorter interval, gives
$$
 \ll_\zeta \frac{S(n)M}{p R_T L^2}+ M^{44b+o(1)}
          \ll_\zeta \frac{S(n)M}{p R_T L^2}
$$
since $M/(pR_T)\gg M^\zeta$ and $S(n)\gg1/L$. Every hit being debited survives the short sieve. Of the unmarked cells meeting the chosen intervals, at most $2K_{n,p,T}$ need be charged as endpoint cells. Every other such cell is fully included, so their number is at most
$$
                 (R_T L/\kappa)\sum_{q\in\mathcal D_{n,p,T}}1/q .
$$
Multiply and sum over $p,T$. By (253) we lose at most $O_\zeta((1+\kappa^{-1})\varepsilon_\zeta S(n)M/L^2)$ offsets, uniformly in the choices. Choose $\varepsilon_\zeta$ sufficiently small. This proves the claim without inferring primality from the surviving semiprimes.

## C2. Remove translated resonances involving all four continuous frequencies

In [C194 (252)](pass-194.md) retain the six prescribed pair cuts. Set $\mu=.0059$. For **every** primitive integer vector $\mathbf m$ with $2\le\#\operatorname{supp}\mathbf m\le4$ and $\max|m_e|\le X^\mu$, up to common sign, prescribe one real translation $b_{\mathbf m}$ with the same permitted dependencies as the pair cuts. We can additionally impose
$$
 \boxed{\displaystyle |\mathbf m\cdot\boldsymbol\xi+b_{\mathbf m}|>J
                   \quad\text{for all these directions}}           \tag{254}
$$
by smooth deletion at total cost $\ll X^{-.01074+o(1)}$ on the normalized cycle. Precisely, multiply by $\prod_{\mathbf m}(1-\chi((\mathbf m\cdot\boldsymbol\xi+b_{\mathbf m})/J))$ with $0\le\chi\le1$ smooth, one on $[-1,1]$ and zero outside $[-2,2]$. The retained signed four-cycle still needs the [C190 (244)](pass-190.md) estimate.

### One relation: use two squared norms and two signed estimates

Fix the vertices, roots and determinant labels before integrating. Write $d\nu_e(\xi)$ for the complex measure on an edge in C194, including its normalization and its Fourier bin integral. In particular its total variation is $\ll X^{p+o(1)}/H_0$ and on any interval of length $J$ there is the additional factor $J/\Omega\ll X^{-.268}$. Put
$$
             F_e(r)=\int e(rm_e\xi/J)\,d\nu_e(\xi).
$$
For any $m_e\ne0$ and fixed nonnegative Schwartz majorant $w\ge|\widehat\chi|$ (a sufficiently high inverse polynomial with integrable derivatives also suffices),
$$
     \int w(r)|F_e(r)|^2dr
              \ll X^{2p+o(1)}H_0^{-2}J/\Omega.
$$
Indeed after expansion the kernel costs $O((1+|\xi-\xi'|/J)^{-2})$ by Fourier decay. Apply the short interval bound on successive intervals of length $J$ in one variable and the full mass bound on the other.

On **every** edge for $|r|\le X^{.001}$ we also have the signed bound
$$
                 |F_e(r)|\ll X^{o(1)} B_{*,e}/H_0 .
$$
Indeed recombine the bin factor and use [C188](pass-188.md) for the individual label. In [C180](pass-180.md)'s nearest integral the only change is translating the difference of the two cube-root multipliers by $\pm rm_e/J$. Thus $a_2$ changes by $O(X^{.0069}/(J\eta))\ll X^{-.052+o(1)}$ by C188. The nonstationary deletion still restricts the original signed difference divided by $\eta$ to a fixed compact interval away from zero (with the appropriate sign). The same strip coordinates and lattice apply. On that compact box the stationary phase function, after extracting $\Lambda$, changes in every fixed smooth norm by $o(1)$: the three-halves power is evaluated away from zero. The normalized differences in [C178](pass-178.md) are averages of derivatives, so its nonvanishing gradient and fold alternatives persist by their uniform open conditions. The smooth amplitude estimates and [C179](pass-179.md) through C188's lattice steps are unchanged. This argument keeps the translated phase inside the exponential.

Fourier invert one $\chi$. The tail $|r|>X^{.001}$ is negligible by rapid decay and total variation. Use Cauchy on two nonzero coordinates with the squared estimates and the signed bounds on the others. Average their two $B_*$ factors over the cofactors at fixed moduli by [C189](pass-189.md)'s second moments, valid even for adjacent edges. After summing the labels as in C194 and all $O(X^{4\mu})$ directions this costs
$$
                  X^{2p-.268+4\mu+o(1)}\le X^{-.01127+o(1)}.
$$

### Restore the simultaneous exclusions

The two-coordinate directions can instead be included in C194's cuts (or their smooth versions): each section uses $O(X^{3\mu})$ intervals of length $J$, from $O(X^{2\mu})$ directions of width $O(X^\mu J)$ each. Since $3\mu<.018$, the same bound applies, grouping the combined deletion as one $[0,1]$-valued mask per pair. For the remaining directions the difference between $1-\prod(1-\chi)$ and $\sum\chi$ is bounded by the sum of pairwise products. Distinct primitive directions modulo sign have a nonzero integral two-column minor. Fixing the other two variables, the intersection forces each pivot variable into an interval of length $O(X^\mu J)$ by inversion. Use absolute variation on all four edges, obtaining after summing over pairs
$$
                  X^{4p-2(.268)+10\mu+o(1)}\le X^{-.01074+o(1)}.
$$
Finally the intersection of any remaining direction with a C194 pair cut has a nonzero pivot outside that pair. Integrate this variable first on length $O(J)$, then use one section bound on the pair. The total is $\ll X^{4p-.268-.250+4\mu+o(1)}\le X^{-.02814+o(1)}$. These are absolute bounds only for overlaps. For individual directions the preceding signed argument is essential. This proves (254), not the estimate on its complement.

**Mutual checks.** C2 checked C1's prime-poor cells, order of choices, short-offset CRT, weighted graph budget and rowwise specialization. C1 checked C2's short-interval squared norms, modulation stability, cofactor average, overlap pivots and exponent margins. Internal checks only. Signed: sun_r37_c1 and sun_r37_c2.
