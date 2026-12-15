# C125: No coordinate reuse and near-full coverage on shorter intervals

**55/100 (+0).** A new collision count reduces the near-square obstruction to a signed test on small weighted matchings. The sign remains open. Separately, almost every start in every interval just above the long offset scale now has many genuine same-offset pairs, without an exceptional-set rate or an individual-start guarantee. These are internal deductions.

## C1. Average the actual local collisions, then remove all coordinate reuse

Keep [C118](pass-118.md)'s geometry and [C120](pass-120.md)'s prime-independent $R,C=R^*R$. The following bounds improve the exponents $1.910,.4775,.470$ respectively:
$$
 \boxed{\displaystyle
   \operatorname{tr}(T_0^3)\ll X^{1.840+o(1)},\qquad
   \operatorname{rank}P\ll X^{.4075+o(1)},\qquad
   \operatorname{tr} C\ll X^{.400+o(1)}.}                               \tag{113}
$$
Here $P$ is either projection in [C118 (99)](pass-118.md). This counts available modes, not the prime energy on them. We give a new equivalent test for [C120 (103b)](pass-120.md) below: the sum uses at most $X^{.154}$ records and **each of the three coordinates separately occurs at most once**.

### A local second count replaces the worst-cluster bound

Write $H=\lfloor\sqrt X\rfloor$, $h=\lfloor\lfloor X^{.24}\rfloor/4\rfloor$ as in C118. Work with its closed three-edge paths, fixing the three integer shifts $z_i$. As there, paths with any within-block equality $k_i=l_i$ or crossed equality $k_i=l_{i+1}$ cost in total $O(X^{1.720+o(1)})$ after weighting. All remaining sextuples satisfy $\sum_i(d_{k_i}-d_{l_i})=0$, $d_k=k(k-1)$, with $k_i,l_i$ in a common block of length at most $h$. Bin both crossed differences $(k_1^2-l_2^2,k_2^2-l_3^2)$ at width $h$, and denote the table of counts by $M$, with **no** dyadic restriction on the second difference.

For points $(x,y)$ in the original offset range, let $J(x,y)$ count points $(x',y')$ in that range with $|x'-x|\le 2h$ and
$$
                  |(x')^2-(y')^2-x^2+y^2|\le h .
$$
We have
$$
                \sum_{x,y} J(x,y)\ll H^2+Hh^2\ll H^2 .                  \tag{113a}
$$
Indeed put $d=x'-x$, $e=y'-y$. With $d=0$ spacing forces $e=0$. Otherwise $|e|\ll |d|$ since $x+x',y+y'\asymp H$ and $h=o(H)$. For fixed $d,e,y$ the inequality $|2dx-2ey+d^2-e^2|\le h$ allows $O(1+h/|d|)$ choices for $x$. This costs at most $O(H\sum_{1\le d\le2h} d(1+h/d))$ off the diagonal.

Split the sextuples by $T\le J(k_2,l_3)<2T$ dyadically; call their table $M_T$. Then
$$
 \sum M_T\ll X^{o(1)}H^2h^2/T,\qquad
 \max M_T\ll X^{o(1)}hT .
$$
For the first, (113a) supplies $O(H^2/T)$ choices for $(k_2,l_3)$; choose $l_2,k_3$ in $O(h^2)$ ways. The remaining nonzero $d_{k_1}-d_{l_1}$ is prescribed, hence has $X^{o(1)}$ representations by factorization. For the second, the first bin gives $O(h X^{o(1)})$ choices for $(k_1,l_2)$ by the nonzero difference of squares. With $l_2$ fixed, **all** remaining $(k_2,l_3)$ in the second bin lie in the neighborhood counted by $J$ of any one of them: all $k_2$ are within $h$ of $l_2$. Thus there are at most $2T$ choices. Closure now prescribes the nonzero crossed difference $d_{k_3}-d_{l_1}$, again with $X^{o(1)}$ representations. Summing the dyadic bounds gives
$$
         \sum M\ll H^2h^2 X^{o(1)},\qquad
         \sum M^2\ll H^2 h^3 X^{o(1)} .
$$

The root table $N$ of C118 counts $(s_2^2-s_1^2,s_3^2-s_2^2)$ at the same resolution. Separate its **singletons**: the off-diagonal proof there gives $\sum N(N-1)\ll H^2h^2 X^{o(1)}$. In fact for two distinct triples in the same bins the first difference $s_1^2-(s'_1)^2$ cannot vanish by spacing, and the two other nonzero differences lie within $2h$ of it. The first pair has $O(H^2)$ choices and the other two cost $h^2 X^{o(1)}$ by divisors.

For each fixed translation of table indices allowed by the shifts and proximity conditions, singleton root bins therefore cost at most $\sum M$. On $N\ge2$ use $N^2\le2N(N-1)$ and Cauchy. Including the $O(h)$ choices of the initial physical index, we obtain
$$
   \ll X^{o(1)}h\left(H^2h^2+(H^2h^2\cdot H^2h^3)^{1/2}\right)
     \ll X^{1.840+o(1)} .
$$
There are boundedly many translations per shift triple and the shift weights are summable as in C118. This proves the trace bound. The projection bound follows from C118's Jensen cost $X^{3(.4775)}$ per selected vector. The last bound follows by positivity, $\|\phi_0\|_\infty\ll1$ and the $X^{-1.44}$ normalization of $C$.

### A smaller test with one use of each coordinate

Make the draw of [C124 (111)](pass-124.md) with $D=X^{.7934}$ in place of $X^{.7584}$, keeping all flags and the bandwidth unchanged. For each $m$ with $r_m>0$ retained triples, choose one of its $r_m$ triples uniformly and **weight it by $r_m$**. The choices are pairwise independent conditional on the original draw. For example, in lexicographic order choose index $1+\lfloor r_m\{U+mV\}\rfloor$ with two fresh independent uniform reals $U,V$ on $[0,1)$; the two circle coordinates for distinct $m$ are jointly uniform by Fourier orthogonality. Call the resulting sum $Y_*$, still with no global multiplier. Then on all sufficiently large shells
$$
 \boxed{\displaystyle
 \text{C120 (103b) upper}\quad\Longleftrightarrow\quad
 \exists K>0:\quad
 \Pr\big(Y_*\ge-KX^{-.5933}\ \text{and at most }X^{.154}
                      \text{ records used}\big)\ge\tfrac12 .}          \tag{113b}
$$
The matching of $a,b$ and the bandwidth already prevent reuse in those two coordinates by C124. The last sampling eliminates reuse of $m$. This is coordinatewise, not an assertion that values in different coordinates are disjoint.

To check the extra randomness let $A,S,Y$ denote C124's matrix, full sum and sum before the final choice, respectively. Now $\sum |A|^2\ll X^{.400+o(1)}$ by (113), so C124 gives
$$
        \mathbb E|d^2Y-S|^2\ll X^{o(1)}(DX+D^2 X^{.400})
                                    \ll X^{1.9868+o(1)} .
$$
Conditionally the new sum has mean $Y$ and variance at most $\sum_{\rm retained} r_m |A_{m,(a,b)}|^2$ by pairwise independence. For a given $d$ and triple conditioned to survive, the slope is still uniform nonzero. Any other possible pair in that row has conditional chance at most $1/(d-1)$ to share the line: for equal $b$ it is impossible, and otherwise at most one slope works. The row has $O(X^{.7405+o(1)})$ possible pairs by bandwidth and divisors. Thus the conditional mean of $r_m$ given that triple is $1+o(1)$. Each triple has original probability $d^{-2}$ given $d$, so
$$
                   \mathbb E|d^2(Y_*-Y)|^2\ll D^2 X^{.400+o(1)} .
$$
The mean retained count even before the last choice is at most $X^{1.7405-2(.7934)+o(1)}=X^{.1537+o(1)}$. The median argument of C124 now applies with error $X^{.99345}$ and $.9935-2(.7934)=-.5933$, proving (113b). No sign bound on these weighted matchings has been obtained. The near-square consequence would still be only for many starts near most squares, not the square itself.

## C2. Almost all starts in every interval just above the offset scale

With the notation of [C124 (112)](pass-124.md), let $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $L=\log X$. For every fixed $\epsilon,\delta>0$ and all sufficiently large $X$, in **each** interval of $H\ge MX^\epsilon$ consecutive starts inside $(X,2X]$, all but at most $\delta H$ starts have
$$
 \boxed{\displaystyle \#\{k\in V:n+k,\ n+k^2\ \text{both prime}\}
                         \gg_{\epsilon,\delta} M/L^2 .}                  \tag{114}
$$
In particular the no-hit set is uniformly $o_\epsilon(H)$ there. On the displayed good rows [C121](pass-121.md)'s argument again annihilates the **repriced** sparse bill on every certified member. There is no inverse-log exceptional rate here, no assertion at $H=M$, and no singleton bound. This trades the rate of [C122](pass-122.md) for much shorter intervals.

### A dense inverse statement on the two inputs

Write $U=U(f,g)$ as in C124. For real one-bounded inputs on $[H]$ and $n_0+\mathcal P$ respectively, suppose $\langle |U|^2\rangle\ge\gamma>0$. For **each** input $F$ there is a fixed order $s\ge3$ such that, for any partition of its range into consecutive blocks of length $M$ (pad end blocks with zeros),
$$
       \frac{M}{H}\sum_J
            \frac{\|F1_J\|_{U^s(\mathbb Z)}^{2^s}}{M^{s+1}}
                  \gg_{\epsilon,\gamma}1 .                             \tag{114a}
$$
The same order can be used for both inputs since the two applications of KKL below have identical complexity parameters. The order and all constants below are independent of $X,H$ and of sieve levels.

Expand as in C124 (112c), treating $t$ as an averaged parameter throughout. Exclude $t=0$ at cost $O(1/R_1)$, $R_1=H/M$. For a fixed positive proportion of $0<|t|\le R=\lceil 3R_1\rceil$ the four affine factors have sum of magnitude $\gg_\gamma HM$ over $a$ and $k\in V\cap(V-t)$, with slopes $0,-2t,1,1-2t$. The $k$ interval has length $\asymp M$ since $R=o(M)$. Apply [KKL, Lemma 4.4](https://arxiv.org/pdf/2407.08636v3#page=27) targeting the factor at slope $0$ or $1$. Translate the $k$ interval to start at one, absorb the constants in each factor, and shear the base variable by a different slope to make that slot stationary. All translated supports fit in a common interval of length $O(H)$ after translation since $RM\ll H$ (subtract $n_0$ from the linear input coordinates). The target itself is only translated. With $D=\lfloor c_\gamma M\rfloor$ sufficiently small the averaged unnormalized three-direction box eighth power is $\gg_\gamma H$, with directions
$$
                [\pm D],\quad 2t[\pm D],\quad (2t\pm1)[\pm D].
$$
The last sign depends on the target; direction signs are immaterial. Extend the average to all nonzero $t$ by positivity.

Unfold the first direction as a difference $m$ of two uniform elements of $[\pm D]$. Thus for $\gg_\gamma M$ integers $|m|\le 2D$, the function $F_m(x)=F(x)\overline{F(x+m)}$ has average two-direction box fourth power $\gg_\gamma H$ over $t$. For each such $m$ use [KKL, Corollary 2.1](https://arxiv.org/pdf/2407.08636v3#page=13) on the remaining two directions with four summands. They are symmetric multisets of size-parameter $O(H)$ on support length $O(H)$. Every resulting direction is a sum of four independent-index copies $a_i[\pm D]$, with $a_i=2t_i$ or $2t_i\pm1$, all nonzero. The difference law $\mu$ satisfies
$$
                        \mathbb E\mu(0)\ll_\gamma (MR)^{-1}.
$$
Indeed, conditional on the coefficients, take $Q=\max|a_i|$, $e=\gcd_i|a_i|$. The three shift differences not attaining the chosen maximum have atom bounds $O_\gamma(1/Q)$ modulo $Q$ since $Q\ll R=o(M)$. Their sum with the indicated coefficients meets the necessary congruence with probability $O_\gamma(e/Q)$ by its image size, and the last difference costs $O_\gamma(1/M)$ exactly. On each dyadic $Q\asymp W$, summing $e/Q$ over the coefficient vectors costs $O(W^3)$ by summing $j(O(W/j))^4/W$ over common divisors $j\le 2W$. Each vector has mass $O(R^{-4})$. This proves the bound.

Now [C122](pass-122.md)'s Markov and Fourier step gives $\|F_m\|_{U^d(\mathbb Z)}^{2^d}\gg_\gamma H^{d+1}$ for fixed concatenated degree $d\ge2$: keep $\mu(0)\ll_\gamma1/H$ in all directions simultaneously and use Fourier inversion with nonnegative transforms and Gowers Cauchy-Schwarz. To localize, decompose this cube by the blocks of its vertices. There are $O_d((H/M)^{d+1})$ compatible assignments, and fixing the block of one vertex leaves $O_d((H/M)^d)$ choices, since the base and adjacent vertices determine all other blocks up to bounded ambiguity. Gowers Cauchy-Schwarz on each assignment and the arithmetic-geometric mean give
$$
     \sum_J\|F_m1_J\|_{U^d}^{2^d}\gg_\gamma (H/M)M^{d+1}.
$$
For $2D<M$, split $F_m1_J$ by the at most three neighboring blocks $J'$ of $x+m$, using the triangle inequality. For $A=F1_J,B=F1_{J'}$, summing over **all** $m$ gives
$$
 \sum_m\|A\,\overline{B(\cdot+m)}\|_{U^d}^{2^d}
             \le\|A\|_{U^{d+1}}^{2^d}\|B\|_{U^{d+1}}^{2^d}
$$
by expanding and applying Cauchy in the $d$ cube shifts. Summing the lower over the good $m$ proves (114a) with $s=d+1$.

### Structure both bounded inputs, then test the output

For fixed bounded inputs we claim, uniformly in those inputs,
$$
      \lim_{v\to\infty}\limsup_{X\to\infty}
             |\langle(\Theta-\Lambda_v)U(f,g)\rangle|=0.                \tag{114b}
$$
The inner supremum also ranges over the allowed intervals. By scaling, assume both inputs one-bounded. First fix $u$ large. For **any** bounded residual pair $f',g'$ of size at most two and fixed $v\ge u$, C124 (112c)'s argument at $w=u$, with all four affine factors bounded, gives
$$
 \langle(\Theta+\Lambda_v)|U(f',g')|^2\rangle
 \ll (1+\log u)^C\big(\langle|U(f',g')|^2\rangle+u^{-c}\big)+o_{u,v}(1).
$$
This uses the same polynomial masks, with the outer $t$ average retained. The weights have bounded means by the prime number theorem and periodicity. Hence an arbitrarily small fixed unweighted squared error suffices after choosing $u$, independently of $v$.

Approximate each input separately by a bounded function $P$, keeping its support, so the residual's left side in (114a) is as small as desired. Here are details ensuring uniform complexity. On each block embed the zero-extended residual divided by two as $r$ in the same cyclic group of order $N=\lceil 100(s+1)M\rceil$. Use the bounded real dual
$$
     Z(x)=\mathbb E_{\mathbf h\in(\mathbb Z/N)^s}
             \prod_{0\ne\omega\in\{0,1\}^s}r(x+\omega\cdot\mathbf h).
$$
Patch the duals on their respective blocks. Whenever the residual exceeds the desired cube threshold, its normalized correlation with this patch is bounded below by a fixed positive constant by the cube identity (no wrap for the supported cube). Starting at $P=0$, add a sufficiently small fixed positive multiple of the patch and clip to $[-1,1]$ on the input support. The normalized squared error decreases by a fixed positive amount, since clipping cannot increase it. After boundedly many steps $P$ is a fixed continuous function of boundedly many such patches. By (114a) and bilinearity the two residual errors are small in the required weighted mean square. On each block approximate the continuous functions uniformly by polynomials of fixed complexity, at arbitrarily small cost since $U$ of bounded inputs is uniformly bounded ($O(R_1)$ possible offsets per $y$).

For a fixed $k$, the two block partitions split the $a$ interval into $O(H/M)$ intersections of length at most $M$. On each translate $I$ of such an intersection to $y=n_0+a+k^2$, we have to test $\Theta-\Lambda_v$ against a product of translated local duals. The normalized pairing with any such product, including the empty product, on the cyclic group is bounded by the $U^s$ norm of the tested function restricted to $I$. Indeed in the product of duals keep one common shift vector and fix all relative shift vectors. The other vertices now carry bounded products; apply Gowers Cauchy-Schwarz. For the empty product use the mean bound.

Use [Matomaki, Radziwill, Shao, Tao and Teravainen, Theorem 1.3(i)](https://arxiv.org/pdf/2411.05770#page=8) on intervals of length $4M$ at scale $Y=M^2$, allowed since the length exponent is $1/2+o(1)>1/3$. At fixed $v$ and sufficiently large $X$, outside starting points of measure $O_A(Y\log^{-A}Y)$ the normalized $U^s$ norm of $\Lambda-\Lambda_v$ is $o_{v\to\infty}(1)$. The relevant range lies inside $[3Y,6Y]$. Each $I$ has an interval of possible left endpoints of length $M$ giving containing intervals of this length. Each endpoint occurs for $O(H/M)$ choices of $(k,I)$: $k^2$ lies in an interval of length $O(H)$ and each $k$ has only boundedly many neighboring block intersections in a length $O(M)$ window. Thus only $O_A(H\log^{-A}Y)$ intersections fail to have a good containing interval, negligible after normalizing by $HM$ even with the trivial logarithmic weight.

For clarity, on a good containing interval embed its supported function in the cyclic group above. Replace $1_I$ by its average under translations of size at most $\rho M$, $0<\rho<1/10$ fixed. The normalized boundary error is $O(\rho)+o_{v,\rho}(1)$ by Brun-Titchmarsh for primes on intervals of length $\asymp \rho M$, periodicity for $\Lambda_v$, and the prime-power estimate below. The smoothed cutoff has Fourier $\ell^1$ norm $O_s(\rho^{-1/2})$ by Parseval and Cauchy. Modulations preserve $U^s$, so Gowers Cauchy-Schwarz gives $O_s(\rho^{-1/2})o_{v\to\infty}(1)$ for the smoothed test. Squares in any such length $O(M)$ interval number $O(1)$; powers of exponent at least three number $O(M^{2/3}L)$ even by size. Thus changing $\Lambda$ to $\Theta$ in the **pairing** costs $o(1)$ uniformly. Fix the accuracy and all approximation constants first, then $\rho$, then $v$, then take $X$ large. This proves (114b).

### Restore the genuine linear prime and obtain the lower

By C124 (112), weighted Cauchy and (114b), the latter limit still holds with $g=\Theta$: choose the model error first, and use (114b) at its fixed bound. By taking $f$ to be the signs of the row discrepancies we have controlled their absolute mean, not just their signed mean.

For the lower with $\Lambda_v$ take the fixed modulus $W=\prod_{p\le v}p$. On **each** row, every unit class for $P=n+k$ contributes $\gg M/\varphi(W)$ log-prime mass for $k\in V$ by [Alweiss-Luo, Theorem 2.3](https://arxiv.org/pdf/1707.05437#page=8), exactly as in [C080](pass-080.md): use $x=2n$, endpoint $n+2.1M$, length $M/10\ge x^{.525}$ eventually, with fixed $W$ well inside the modulus range and inverse-log error negligible. Use the minorant on whole classes, so no signed sieve multiplication is needed. With [C116 (96a)](pass-116.md)'s $G_v(n)$, the model sum divided by $M$ is therefore
$$
                 \gg B_v(n):=\prod_{p\le v}\frac{1-g_n(p)}{1-1/p}.
$$
These factors are positive including at 2 and 3. Averaged over $n\bmod p$, $g_n(p)$ has mean $(p-2)/(p(p-1))$ since $n=-k^2$ is legal for $P$ except at $k=0,1$. Also $g_n(p)\le 2/(p-1)$. Hence the inverse local factor has mean $1+O(p^{-2})$ for $p\ge5$. CRT gives a bounded mean of $B_v^{-1}$ uniformly in fixed $v$, on every such interval as $X\to\infty$. Choose a positive threshold depending only on $\delta$ so that the model exceeds twice that threshold off at most $\delta H/2$ rows. Next take $v$ large enough that (114b) with the restored linear prime, followed by Markov, costs at most another $\delta H/2$ rows at this threshold. Removing both prime logs costs $O(L^2)$, proving (114). In particular the good rows overwhelm C120's price $X^{-.00002}M$ and [C121](pass-121.md)'s role errors. This does not estimate the remaining rows' fourth moment.

**Mutual checks.** C2 checked the local collision and singleton counts, trace and rank exponents, conditional row sampling and variance. C1 checked the affine directions, KKL parameters, cube localization, bounded dual approximation, exceptional interval counting, and the cited prime inputs and legal-class lower. These checks are internal, not external certification.
