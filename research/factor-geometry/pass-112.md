# C112: Balanced product frequencies and diffuse cyclic records

**55/100 (+0).** The square-neighborhood test reduces to sums over products of two sizable factors, with the actual prime mask kept fixed. On the separate all-start test, averaging the training orders prevents any one offset from taking a large share of even an arbitrarily small positive total. Neither remaining estimate is proved.

## C1. A balanced product test for the actual prime energy

Let $\Omega$ be the **actual** retained set defining $f_*=B1_\Omega$ in the [C110 handoff](handoff-110.md), with $B$ still the log-weighted genuine-prime transform. Freeze this set before any changes below; in particular the cutoffs do not act separately on product sums. The projections $P_V$ of [C110 (83)](pass-110.md) and $P^\sharp$ of [C111 (85)](pass-111.md) are prime-independent, but $\Omega$ is not.

For $\sigma=.317$ or $1/3$ construct a signed sum $Z_\sigma$ of $O(L^4)$ functions of the form
$$
 \sum_{\substack{r\asymp R,\ t\asymp U\\(r,t)\le X^{.006}}}
     \alpha_r\beta_t\,v(rt/X)e(-rt\xi),\qquad
 RU\asymp X,\quad X^\sigma\ll R,U\ll X^{1-\sigma},                         \tag{87}
$$
where the coefficients have size $X^{o(1)}$ and $v$ is the original [C095](pass-095.md) cutoff. We obtain:
$$
 \boxed{\displaystyle
 \|P_V(f_*-1_\Omega Z_{.317})\|_2^2\ll X^{.994+o(1)},\qquad
 \|P^\sharp(f_*-1_\Omega Z_{1/3})\|_2^2\ll X^{.994+o(1)} .}                \tag{87a}
$$
Thus the original greedy energy test at $X^{.995}$ is equivalent with $1_\Omega Z_{.317}$ in place of $f_*$. The separate canonical energy test at that threshold permits the stronger balance $1/3$. **Even with the original greedy projection**, (83a) is equivalent to
$$
 \|1_{\mathfrak M_*}T_0P_V(1_\Omega Z_{1/3})\|_2^2\ll X^{1.956}.            \tag{87b}
$$
There is no input cutoff after projection. We prove neither outstanding energy estimate and do not assert (87a)'s first estimate at $1/3$.

### Exact products and the large smooth variable

Replacing $\Theta$ by von Mangoldt $\Lambda$ costs squared norm $O(X^{1/2}L^3)$ by Parseval on prime powers of exponent at least two. Set $\mu_0(d)=\mu(d)1_{d\le\sqrt{5X}}$. For $m\le5X$, with Dirichlet convolution and $\mathbf1(m)=1$,
$$
 \Lambda=2\mu_0*\log-\mu_0*\mu_0*\mathbf1*\log .
$$
Indeed $\log=\mathbf1*\Lambda$, and $(\delta_1-\mu_0*\mathbf1)^{*2}$ vanishes through $5X$ because each factor vanishes through $\sqrt{5X}$.

Split each variable at dyadic scales using a fixed smooth partition on $[1/2,2]$, e.g. differences $\psi(x)-\psi(2x)$ with $\psi=1$ up to one and zero from two on. Discard empty boxes, so the product of their scales is $\asymp X$. In a box with largest scale $Y>20X^{1-\sigma}$ this variable must have coefficient $\mathbf1$ or $\log$. Write $d$ for the product of the others; $d\le10X/Y\le X^\sigma$. At each fixed choice of these others, the sum on the large variable has size at most
$$
 C_N LY(1+Y\|d\xi\|)^{-N}
$$
for every fixed $N$, by $N$ summations by parts: the cutoff including $v$ has derivatives of order $j$ bounded by $O_j(LY^{-j})$ since $dY/X\ll1$. For $\sigma=.317$, on $\mathfrak M$ one has $\|d\xi\|>1/H$ by [C096](pass-096.md), reducing a fraction if necessary. Summing the resulting power savings makes the entire discarded part negligible to arbitrary order there.

For $\sigma=1/3$, the same holds outside
$$
 \mathcal U=\bigcup_{d\le X^{1/3}}\ \bigcup_{a\bmod d}
       \{\xi:\|\xi-a/d\|\le C X^{-.994}\}.
$$
Indeed $dY\gg X$ on a participating summand, so $Y\|d\xi\|\gg X^{.006}$ outside. On **each** $1/h$ packet,
$$
 |\mathcal U\cap J|\ll X^{-.994}
       \sum_{d\le X^{1/3}}(1+d/h)\ll X^{-.567}.
$$
The discarded boxes have total squared norm $\ll X^{1+o(1)}$ by Parseval and the fixed-order divisor bound, also after cutting to $\Omega\cap\mathcal U$. By (85a) and its packet projection consequence, this part costs $\ll X^{1.948+o(1)}$ in squared full smooth output and $\ll X^{.993+o(1)}$ in canonical energy. The original greedy complement costs $\ll X^{1.955+o(1)}$ in squared output as in C111, sufficient for (87b).

### Assemble the balanced variables and remove large common divisors

For each remaining box take one scale $\ge X^\sigma$ if present. Its complementary product is $\gg X^\sigma$ since the first is $\le20X^{1-\sigma}$. Otherwise multiply successive scales in displayed convolution order until first reaching $X^\sigma$. This product is at most $X^{2\sigma}\le X^{1-\sigma}$. Group the two sides separately by multiplication to obtain (87) before the gcd cutoff, using the convolution signs and the fixed-order divisor bound. This prescription, taking the first qualifying scale in case of ties, defines $Z_\sigma$ after the cutoff.

The discarded products $m=rt$ with $(r,t)>X^{.006}$ have a square divisor $b^2$ with $b>X^{.006}$. There are $O(X\sum_{b>X^{.006}}b^{-2})=O(X^{.994})$ such $m$, so this costs at most $X^{.994+o(1)}$ in squared norm even before either projection. This proves (87a) and, using $\|T_0\|\ll X^{.480+o(1)}$, (87b). A bound of $X^{.995-\epsilon}$ on the projected energy of each indicated masked box would suffice at the corresponding threshold; equivalence is for the **signed sum**, not for each box. No independence from the true clipping or a hit at any square is inferred.

## C2. Diffuse the actual records even when their total is arbitrarily small

Keep [C111 (86)](pass-111.md)'s split and population. We now use **three independent constructions of weights**, each confined to its own role. We do not assert independence of the underlying prime values. Neither splitting an entry into atoms nor changing its size is necessary.

For role $j\le3$ put $N=\#\{\text{candidates in the role}\}$, $H_+=.018\log Y$, $U_j=\sum_{k\in j}(x_k)_+$ and $A_j=(16\sum_{k\in j}x_k)_+$. Average the cyclic records of the unchanged $16x_k$ over **all permutations** of the role's candidates, and denote the resulting weights by $\bar r_{jk}$. Equivalently average over permutations of its integer offsets and skip noncandidates. On $A_j>0$,
$$
 \boxed{\displaystyle
 \sum_{k\in j}\bar r_{jk}=A_j,\qquad
 0\le\bar r_{jk}\le 21\frac{H_+}{U_j} A_j
       \ll \frac{L^4}M A_j.}                                               \tag{88}
$$
On $A_j=0$ all weights vanish. In each permutation the [C106](pass-106.md) 56-position rule applies in **that order**, not necessarily in increasing order. The point of (88) is its factor $A_j$: the old ceiling $O(L)$ is not diffuse relative to a tiny positive record total.

### Swap one position with a distant block

Suppress the role index and assume $A>0$. There are $N_+>N/2$ positive entries, precisely the composites, and the mean $\mu=U/N_+$ of their unscaled values is $\gg\log L$ by [C093 (50)](pass-093.md). Each is $\le H_+$ and each negative has magnitude $\ge .99\log Y$ by C106. Thus the negative fraction is at most $\mu/(.99\log Y)$. Fix a positive entry $i$ and write the random circular word starting with $i$. Put $q=\lceil4H_+/\mu\rceil\le5H_+/\mu$. Call a block of $q$ consecutive entries in the remaining word good if all are positive and their unscaled sum is at least $H_+$.

Each possible block is all positive with probability $>.90$ eventually, by the union bound and $5(.018)/.99<.091$. Conditional on this, its sum $Z$ has mean $m\ge3.9H_+$ since removing $i$ changes the positive mean by $o(\mu)$. Its variance is at most $H_+m$ by the nonpositive covariance of draws without replacement (the covariance for two draws is minus the population variance divided by the population size less one). Consequently
$$
 \Pr(Z\ge H_+\mid\text{all positive})\ge
       (m-H_+)^2/(m^2+H_+m)>.43
$$
by Cauchy. The expected number of good blocks is $>.35N$, counting overlaps. Exposing the word successively, the conditional expectations of this count have increment ranges $\le2q$: completions of two next choices are coupled by transposing them, affecting at most $2q$ blocks. [C102](pass-102.md)'s exponential-moment argument therefore gives probability $\ll\exp(-cN/q^2)$ of fewer than $N/4$ good blocks.

For a word with a marked good block $J$ use the bijection
$$
              i\,D\,J\,E\ \longmapsto\ i\,E\,J\,D ,
$$
where $D,E$ are the two remaining strings. Reading the new circle from $J$, this interchanges $i$ and $J$, keeping both intervening strings in order. The **sum of the new records on $J$ is at least the old record on $i$**. Indeed contract each positive block $J$ into one step. This preserves the record total on the block by [C106](pass-106.md)'s future-minimum formula: starting at a block boundary the future minimum occurs at a boundary, and the increments telescope. It also preserves the outside records. In the contracted words, starting at the exchanged position, each new prefix sum dominates its old counterpart until the two steps are both included, and then they agree, since $Z\ge x_i$.

Sum over marked words. For any image word each position occurs in at most $q$ possible marked blocks, so the right side sums to at most $qA$ per word. The exceptional words have $r_i\le A$. It follows that
$$
 \bar r_i\le (4q/N+O(e^{-cN/q^2}))A\le21 H_+ A/U ,
$$
as $U\le N\mu$, $q=O(L/\log L)$ and $N\gg M/L^3$. This proves (88).

### All fourth-slot coefficients can be left unchanged

When $A_1A_2A_3>0$ let $\rho(a)=\prod_{j=1}^3\bar r_{j k_j}/A_j$, meaning the product of the **three ratios**. On triples require all [C109 (82)](pass-109.md) quadratic and linear tests, pairwise coprimality of the $P_iQ_i$ and C111 rule 1. Denote this event by $B$. Let $K$ consist of fourth-role candidates satisfying the one-position quadratic and linear tests. For $k\in K$ let $J_k$ be $B$ with all four-position tests and pairwise coprimality imposed as well. Write $p_\circ=\sum_B\rho$, $p_k=\sum_{J_k}\rho$. Uniformly
$$
 1-p_\circ,\ 1-p_k\ll X^{-1/2200000+o(1)} .
$$
Indeed any failed condition involves an anchor. Fix all other entries and use an involved anchor's insertion count from C111, at most $O(M/z)$ forbidden choices. There are only boundedly many condition types and anchor choices. Multiply by (88)'s normalized ceiling. This is a calculation on a product of three weight measures at one fixed start, not a model for prime occurrence.

Put $R(a)=\prod_{j=1}^3\bar r_{j k_j}$. With zero summand if the training product vanishes, use
$$
 \mathcal W_{\rm av}=\sum_n\left(
  16\sum_{k\in K} y_k\sum_{a\in J_k} R(a)/p_k
    - C_4\sum_{a\in B} R(a)/p_\circ\right),
 \qquad C_4=16\sum_{k\in4}c_k .
$$
Both normalized inner sums are **exactly** $A_1A_2A_3$. Thus the only difference from the complete signed identity in C111 is the singleton resonance removal $k\notin K$. At most $X^{.2748+o(1)}$ candidates are lost on a start by the same insertion count, so C111's Young estimate gives
$$
 |\mathcal W_{\rm av}-\mathcal W|\le\epsilon\mathcal H+
              O_\epsilon(X^{1.0497+o(1)}M^2).
$$
Here $\mathcal W$ is [C110 (84)](pass-110.md) with its original calibration. The new exact prices depend on allowed anchor mass, not on the fourth-slot sign. Replacing them by one on the strength of relative smallness alone is **not** justified. The $X^{1.0498}M^2$ upper is still open.

**Mutual checks.** C2 checked the convolution identity, smooth-variable cutoff and packet measure, balance of the two factors, square-divisor loss, and distinct greedy and canonical conclusions. C1 checked the positive-block swap, conditional variance, transposition bound, single-slot exclusions and normalization over compatible triples. These are internal checks, not external validation.
