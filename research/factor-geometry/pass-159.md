# C159: Actual quadratic gaps in each prime column and local positivity for the comparator

**55/100 (+0).** Under the separate external Dirichlet GRH input, C1 controls the maximal error for the exact gaps $k(k-1)$ in mean square over the linear values $P$, not over the starts $n=P-k$. C2 bounds the possible failures of the enlarged comparator in every short block. Neither settles either original upper.

## C1. From ordinary gaps to the actual sparse quadratic gaps

Use the **separate external #384 premise** of [C152](pass-152.md) with the scope in [handoff 155](handoff-155.md); no local Lean replay. Let $1\le K\le\sqrt X$, $L=\log X$, and for $X<P\le 2X$ define
$$
 \mathfrak C(P)=2\,1_{P\ {\rm odd}}
          \prod_{p>2}\left(1-\frac{(\frac{1-4P}{p})}{p-1}\right).
$$
Then
$$
 \boxed{\displaystyle
 \sum_{X<P\le2X}
   \max_{I\subset[1,K]}
    \left|\sum_{k\in I} \Theta(P+k(k-1))-|I|\mathfrak C(P)\right|^2
                        \ll X^{1+o(1)}K .}                         \tag{181}
$$
The maximum is over intervals of integers. The sum is over all integers $P$ and hence also bounds the sum restricted to primes. Outside $O(X^{1+o(1)}/K)$ **prime columns**, each such prime $P$ has $\gg K/L^2$ offsets in $[1,K]$ giving genuine Sun pairs at $n=P-k$. This does not keep $n$ fixed. In particular $K=\lfloor\sqrt h/2\rfloor$ places **every** gap below [C157](pass-157.md)'s $h/2$; those gaps were too sparse for its exceptional count alone.

### Work first on one interval of $J$ consecutive offsets

Write $T(\xi)=\sum_{k\in I}e(\xi k(k-1))$. For $(a,q)=1$, $q\le J$ and $|\beta|\le1/(qJ)$,
$$
 |T(a/q+\beta)|^2\ll X^{o(1)}
              \frac{J^2}{q(1+J^2|\beta|)}.                           \tag{181a}
$$
Indeed Fourier-expand the periodic quadratic modulo $q$; its normalized coefficients are $\le\sqrt{2/q}$ by differencing. Translate the interval to $[1,J]$, absorbing the resulting linear phase. For the $q$ remaining sums the phase derivatives range over translates by $j/q$ of an interval of length at most $2/q$. The boundedly many nearest an integer cost $O(\min(J,|\beta|^{-1/2}))$ apiece: cut where the derivative lies within $\sqrt{|\beta|}$ of an integer and apply monotone first differences on the rest. At zero displacement use the trivial estimate. The others cost $O(q\log(2q))$ together by the same first derivative bound. Since $q\le J$ and $J^2|\beta|\le J/q$, this proves (181a).

Use the smooth cutoff $w$ of [C158 (179)](pass-158.md). Put $F_J=w(\Theta-R_J)$, where $R_J(m)=\sum_{q\le J}\mu(q)c_q(m)/\varphi(q)$. We claim
$$
  \sum_{X<P\le2X}\left|\sum_{k\in I}F_J(P+k(k-1))\right|^2
       \le \int|\widehat F_J(\xi) T(\xi)|^2\,d\xi
       \ll X^{1+o(1)}J .                                               \tag{181b}
$$
The first inequality is Plancherel. Assign frequencies to reduced $a/q$ as in (181a) by Dirichlet approximation, reserving the inner $|\beta|\le1/(3qJ)$ for that center; the reserved intervals are disjoint by spacing. Subtract first just the assigned principal wave $\mu(q)\widehat w(\beta)/\varphi(q)$ from $\widehat{w\Theta}$. On each dyad $|\beta|\asymp\Delta$ starting with the full central interval $|\beta|\le J^{-2}$, the summed squared error integral at a given $q$ is $\ll qX^{1+o(1)}\Delta$ by [C153 (169a)](pass-153.md). At $X\Delta\asymp1$ or slowly growing, truncate the Mellin integral there at $X^\epsilon(1+X\Delta)$ for arbitrarily small fixed $\epsilon>0$; integration by parts gives arbitrary power tails and the extra $X^\epsilon$ in the squared estimate is harmless. [C156](pass-156.md)'s sampled correction applies through $|\beta|\le1/2$. Thus (181a) charges only $X^{1+o(1)}$ per $q$ and dyad.

For any model wave $a/q$ **not assigned** to $\xi$, write $\beta=\xi-a/q$ modulo one in centered representatives. On its remaining support $X|\beta|\ge X/(3qJ)\ge J/(3q)$. Completion of the rational quadratic as above with arbitrary linear term gives the uniform partial-sum estimate $O((J/\sqrt q+\sqrt q)\log(2q))$ by the geometric sum. After translating, partial summation of $e(\beta k^2)$ costs $O(1+J^2|\beta|)$. Consequently
$$
                  |T(\xi)|^2\ll X^{o(1)}J(1+X|\beta|)^3.
$$
The centers are spaced at least $J^{-2}\ge X^{-1}$, so $\sum_{q,a}^*(1+X|\beta|)^{-2}\ll1$. Weighted Cauchy for the remaining waves, then rapid decay of $\widehat w$, costs $\ll X^{1+o(1)}J\sum_{q\le J}1/\varphi(q)$ in the integral. This proves (181b), including the endpoint $K\asymp\sqrt X$.

### Evaluate the model and make the test maximal

For the model sum replace $T(a/q)$ by $J$ times its complete period mean. The discrepancy is $\ll \sqrt q\log(2q)$ by completion on the last incomplete period. The resulting squared coefficient mass over all reduced frequencies is $\ll X^{o(1)}\sum_{q\le J}q/\varphi(q)\ll JX^{o(1)}$. Their spacing and the geometric-sum Gram bound therefore cost $\ll X^{1+o(1)}J$ on the columns.

The complete period model divided by $J$ equals the Euler expansion of $\mathfrak C(P)$ through squarefree $q\le J$. Indeed $p^{-1}\sum_{k\bmod p}c_p(P+k(k-1))$ is the root count minus one. The tail is $O(J^{-1/2}X^{o(1)})$ uniformly by [C158 (180)](pass-158.md)'s reciprocal estimate with $1-4P<0$: apply its dyadic proof with ambient size $X+T'$ on every denominator dyad $T'>J$, and sum geometrically with an arbitrarily small exponent loss. The character is nonprincipal. This also identifies the Euler product by taking real parts of the Dirichlet variable down to one from above (or use the GRH prime sum for convergence there). On odd $P$ the product is $\gg 1/L$ by comparison with $1/L(1,\chi_{1-4P})$ up to positive absolutely convergent factors and the factor at two; the character partial sums over periods give $L(1,\chi_{1-4P})\ll L$.

This completes the bound $X^{1+o(1)}J$ on each interval. Decompose any subinterval of $[1,K]$ into at most two standard dyadic intervals per scale. Cauchy and summing all those squared tests over the dyadic tree costs only logarithms, proving (181). The prime-column consequence follows by taking the full interval and using the lower bound. It is not a bound for [C155 (173)](pass-155.md)'s entire lag matrix.

## C2. A local positivity estimate by higher moments of rational waves

Keep [C158 (180)](pass-158.md)'s separate #384 assumption, notation and exact signed test. In **every** interval $I$ of at most $M$ starts in the shell,
$$
 \boxed{\displaystyle \#\{n\in I:A_{n,R}+\Delta A_n<cM/L^2\}
                 \ll X^{.339976+o(1)}.}\tag{182}
$$
This concerns only the enlarged comparator. No exception is removed from the prime-pair problem.

**Higher moments.** For reduced frequencies $\theta$ with squarefree denominators $\le 2D$, coefficients $z_\theta$ and any fixed positive integer $s$,
$$
 \sum_{n\in I}\left|\sum z_\theta e(\theta n)\right|^{2s}
 \ll X^{o(1)}(M D^{s-1}+D^{2s})\Big(\sum|z_\theta|^2\Big)^s .
$$
To prove it, group the output of the $s$-th power by reduced denominator $\asymp S$. In its exact squared coefficient mass, any contributing list of $2s$ input denominators $d_i$ has each prime occurring at least twice, by clearing denominators. For a fixed list the contribution in absolute value is at most
$O_s(\min(D^{s-1},D^s/S))\prod b_{d_i}$, where $b_d$ is the coefficient norm at $d$. Indeed apply Cauchy between the two halves. Within each half the number of representations at a frequency is bounded by $\prod d_i/\operatorname{lcm}(d_i)$ there, as in [C157](pass-157.md). The lcm is at least the largest individual denominator and at least $S$ up to constants.

The sum of $\prod b_{d_i}$ over these lists is $\le X^{o(1)}(\sum b_d^2)^s$. Group the primes by their exact index sets $J$, $|J|\ge2$, with products $g_J$, so $d_i=\prod_{J\ni i}g_J$. Drop coprimality and sum each variable in turn by Hölder on its $|J|$ factors, bounding their counting $\ell^{|J|}$ norms by $\ell^2$. Each final squared norm counts only divisor-many factorizations per denominator. The geometric-sum Gram bound on the output block costs $O(M+S^2\log(2S))$; $S\ll_s D^s$ gives the claim after summing blocks by triangle.

**Freeze the interval of primes, not the start phases.** Fix a small $\delta>0$ and partition $I$ into $O(X^\delta)$ blocks of length at most $MX^{-\delta}$. Use C158's negligible terms for $m>X^\delta$ and its full nominal comparison. In the remaining projected discrepancy freeze the prime interval and its nominal sample at $n_0+V$ for one start per block. This costs $\ll MX^{-\delta+o(1)}$ per start: for an endpoint integer $b$,
$$
 \sum_{rm\le R'}|W_r(n,b)\bar w_m(b)|\ll X^{o(1)}
$$
where $rm$ is squarefree. Indeed each summand is $\le X^{o(1)}(rm,n+(b-n)^2)/(rm)$ by CRT; use a divisor sum on the positive polynomial. For the nominal sample use the row bounds and the unit-class denominator.

On $d\asymp D$ the resulting polynomial has total squared coefficient mass at most
$$
 X^{\delta+o(1)}\sum_d d^{-1}\|u_d(n_0)\|_2^2
 \ll X^{\delta+o(1)}D^{-2}\sum_{H\ll D\ {\rm dyadic}}
       (D/H)\min(H^2 X,(M+H^2)M)
 \ll X^{\delta+o(1)} M\sqrt X/D.
$$
The first step uses (180)'s matrix bound and at most $O(X^\delta)$ coincident outputs. Next apply additive Parseval in $b$: reduced input frequencies of denominator $f\asymp H$ repeat $O(D/H)$ times. Their squared sum is bounded by the large sieve of [handoff 155](handoff-155.md), and separately by $H^2X^{1+o(1)}$ by [C152](pass-152.md)'s character estimates on the frozen interval: unit-class orthogonality costs an average of squared character errors, then additive Parseval costs $f$. Finally $\min(HX,M^2/H)\le M\sqrt X$ and $D<\sqrt X$.

Apply the moment bound at threshold $M/L^4$ on each dyad and block. For $D=X^v$ the count exponent up to $O_s(\delta)+o(1)$ is
$$
 \max\{.52501-v-.02501s,\ s(v-.02501)\}.
$$
Minimize over $1\le s\le7$: adjacent switches occur at $v=.55002/(s+2)$ and the largest value on $[.0249,.295]$ is $.339976$ at $s=3,4$, $v=.110004$. Taking arbitrarily small fixed $\delta$ proves (182). The exterior and the original fourth bound remain open.

**Mutual checks.** C2 checked C1's translated Gauss bound, Farey allocation, omitted-wave cost, incomplete periods, reciprocal tail and dyadic maximum. C1 checked C2's higher-moment grid multiplicities, repeated-prime Hölder estimate, endpoint freezing, complementary frequency projection and switching exponents. These are internal checks. Signed: sun_r30_c1 and sun_r30_c2.
