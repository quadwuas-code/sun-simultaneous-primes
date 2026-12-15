# C109: Crossed square sums and thick local exclusions

**55/100 (+0).** The square-neighborhood test can now omit larger sets of outer frequencies by charging their exceptional rows in the right direction. In the separate four-sample test, common divisors and thick neighborhoods of quadratic relations can be excluded while keeping the matched debit. Both remaining upper bounds are open.

## C1. Cross the square and block factors, then use directed exceptional sets

Use the exact [C105 handoff](handoff-105.md) $K,G,f_*$, with no new inner deletions. In particular both kernels of $G$ are evaluated at the **same** $\eta$, with $\delta=\xi-\eta$ and $\zeta-\eta$ as their respective signed differences. Then in the absolute integral against the two original $f_*$ factors the following outer pairs cost $\ll X^{1.954+o(1)}$ in total:
$$
 \boxed{\displaystyle
 \|\xi-\zeta\|\le X^{-.526},\qquad
 \|q(\xi-\zeta)\|\le Z/H^2\ (1\le q\le Z=X^{.357}),\qquad
 |G(\xi,\zeta)|\ge X^{1.484}.}                                           \tag{81}
$$
Take the **union**. This improves the reach of [C108 (79)](pass-108.md). A further equivalent reduction below reaches $X^{1.480+\epsilon}$ for any fixed $\epsilon>0$ after a small upper-tail adjustment to the spectrum.

### The crossed second moment

Let $w_\xi(\eta)=|Q(\xi,\eta)|^2$ on the full retained support of $K(\xi,\eta)$ and zero elsewhere. Put
$$
 I(\xi,\zeta)=\int w_\xi(\eta)|S(\zeta-\eta)|^2\,d\eta .
$$
Upon taking absolute values and bounding $P_h$ by $O(h)$, pair each block product with the **opposite** square sum by Cauchy. Enlarging each nonnegative integral separately gives
$$
 |G(\xi,\zeta)|\ll h^2\sqrt{I(\xi,\zeta)I(\zeta,\xi)},\qquad
 I(\xi,\zeta)\le X^{1+o(1)}+D_\xi(\zeta),\quad
 \sup_\xi\|D_\xi\|_2\ll X^{.664+o(1)}.                                   \tag{81a}
$$
Indeed $|S|^2$ has constant coefficient $O(H)$ and all nonconstant coefficients $O(X^{o(1)})$ by factoring $s^2-s'^2=(s-s')(s+s')$. Use $\int w_\xi\ll X^{.500+o(1)}$ from [C101](pass-101.md) for the constant. For $D_\xi$ take the modulus of the nonconstant part of $I$. Parseval and [C107 (77)](pass-107.md)'s fourth moment give $\|D_\xi\|_2\ll X^{o(1)}\|w_\xi\|_2\ll X^{.664+o(1)}$. We do **not** assert this bound with the variables reversed while fixing the same $\xi$.

On a set with row and column measures at most $m$, for any spectrum $a$, integrate (81a) using
$$
 2|a(\xi)a(\zeta)|\sqrt{I(\xi,\zeta)I(\zeta,\xi)}
 \le |a(\xi)|^2 I(\xi,\zeta)+|a(\zeta)|^2 I(\zeta,\xi).
$$
The absolute cost is at most
$$
 \ll X^{o(1)}\left(X^{1.480}m+X^{1.144}\sqrt m\right)\|a\|_2^2.           \tag{81b}
$$
For the first two conditions in (81), on $G$'s support $\|\xi-\zeta\|\le1/(2h)$ one has $m\ll X^{-.526+o(1)}$ by [C106 (75a)](pass-106.md), since $2(.357)-1-.240=-.526$. This pays for both.

### A directed estimate for the largest entries

More generally suppose $|a|\le |f_*|$ and $|a|\le X^b\sqrt{E_J}$ on every [C102](pass-102.md) packet $J$ of length $1/h$. On a dyadic group $|G|\asymp X^g$ with $g\ge1.480+\epsilon$, first take the part where $I(\xi,\zeta)\ge I(\zeta,\xi)$. There $D_\xi(\zeta)\gg X^{g-.480}$ eventually, so the measure per fixed $\xi$ is
$$
 \ll X^{2.288-2g+o(1)}
$$
by (81a). The opposite direction has the same bound **per fixed $\zeta$**. To integrate the first direction use the supremum of $|a(\zeta)|$ on its packet but $\int_J|a(\xi)|\,d\xi\le h^{-1/2}\sqrt{E_J}$ on the input packet. Only the same or neighboring packets occur; summing their products of square roots costs $O(\sum_J E_J)\ll XL^2$. Interchange the two variables on the opposite direction. Thus the dyadic absolute cost is
$$
 \ll X^{1+2.288+b-.120-g+o(1)} .
$$
At $b=.270$ and $g\ge1.484$ this gives (81), summing logarithmically many groups by the absolute ceiling in C107.

### Further upper-tail adjustment

On each packet $J$ keep $a=f_*1_{|f_*|\le X^{.263}\sqrt{E_J}}$. The removed $d=f_*-a$ has support of measure $\le X^{-.526}$ in each packet. Hence on the product of its support with itself, intersected with $G$'s support, (81b) applies with $m\ll X^{-.526}$. In particular
$$
 \left\|\int d(\xi)K(\xi,\cdot)d\xi\right\|_2^2\ll X^{1.954+o(1)} .
$$
Restore the C105 outer omissions at their proved cost **before** using the norm triangle inequality on this full Gram test. The $X^{1.956}$ upper is therefore equivalent for $a$ and $f_*$. Now remove (81) for $a$ with the high-value threshold replaced by $X^{1.480+\epsilon}$: the directed estimate at $b=.263$ costs at most $X^{1.951+o(1)}$ on that tail. This does not discard cross terms by a sign assumption. The complementary one-sided upper is open and concerns only the selected neighborhoods, not a prime pair at a square.

## C2. Thick quadratic exclusions and a lower cutoff on shared divisors

Use [C108 (80)](pass-108.md)'s held-out test, with the **same admissible-triple debit** and the following new rules. Test the three training positions first. Then test all four. In each case apply the rules to the corresponding positions, allowing zero coefficients. All coefficients are integers. Write $T_0=X^{.2501}$, $R=X^{.0549}$, $R'=X^{.0449}$, $W=X^{.0916}$.

* For each anchor $j$ require $\gcd(P_j Q_j,\prod_{i\le3,\ i\ne j}P_iQ_i)\le T_0$. In the tuple additionally require $\gcd(P_4Q_4,\prod_{i\le3}P_iQ_i)\le T_0$. This controls **every pairwise gcd**, not just the largest common prime.
* For every nonzero vector $(a_i)$ require
$$
 \left|\sum a_i k_i^2+c n\right|>20 A M
 \quad\text{if}\quad |a_i|\le A,\qquad
 \begin{cases}
  A=R,& |c|\le8R,\\
  A=R',& c\ \text{unrestricted}.
 \end{cases}
$$
  In the second case this is separation from **every multiple of the start**.
* For every nonzero vector $(b_i)$ with $|b_i|\le W$ require $|\sum b_iP_i|>W$.

These imply every C108 exclusion, now even for the mixed relation with coefficients and right side through $R$. If any quadratic coefficient is nonzero, take $c=\sum(a_i+b_i)$ and use $|\sum b_i k_i|\le8.4RM$. Otherwise use the last rule. In particular a mixed relation using only **linear** dependence on slot four can already be removed by the anchor test if any quadratic coefficient occurs elsewhere.

Write $\mathcal V_{**}$ for $\mathcal V_*$ with these new admissibility conditions. Then for each $\epsilon>0$,
$$
 \boxed{\displaystyle
 |\mathcal V_{**}-\mathcal H|
 \le\epsilon\mathcal H+O_\epsilon(X^{1.0497+o(1)}M^2).}                      \tag{82}
$$
Thus the same upper $O(X^{1.0498}M^2)$ would suffice, equivalently to the corrected original. This is still open.

### Count forbidden offsets, not the number of coefficient witnesses

For a failed condition involving slot four, fix the three anchors and count choices of $k_j$ with $j=4$. For a failed triple rule fix the other two anchors and choose an involved $j$ (the indicated gcd position or a nonzero coefficient). The prices below are uniform.

1. A divisor $d>T_0$ of the product of the other positions must divide $P_jQ_j$. This latter product is squarefree: $P_j$ is a genuine prime, $Q_j$ squarefree, and $P_j\mid Q_j$ would imply $P_j\mid n(n+1)$ despite $P_j>n+1$. We need only the squarefree $d$, each having at most $3^{\omega(d)}$ roots by CRT. There are $X^{o(1)}$ divisors, also $3^{\omega(d)}=X^{o(1)}$. This costs $\ll X^{o(1)}(1+M/T_0)=X^{.27491+o(1)}$ possibilities.
2. C1's observation on (80a) is to keep just the total linear coefficient and **never enumerate the individual ones**. Here for fixed $(a_i),c$ the polynomial in $k_j$ has spacing $\gg |a_j| M$, so the thickened test costs $O(1+A/|a_j|)$ integer choices. With bounded $c$ the price summed over coefficients is $\ll R^5\log X$. With arbitrary $c$ one has only $O(1+|a_j| M^2/X)$ choices of $c$ at fixed $(a_i)$ and other offsets, by the range length of $a_j k_j^2$ and $A M=o(X)$. Hence the cost is
$$
 \ll (R')^4 \log X+(R')^5 M^2/X
 \ll X^{.27452+o(1)} .
$$
3. For the last rule $\sum b_i=0$ is necessary for failure since $WM=o(X)$. With support size $d\ge2$, fix $0<|b_j|\le W$. One other coefficient is determined by the sum, leaving $O(W^{d-2})$ choices. Each allows $O(1+W/|b_j|)$ offsets, giving $O(W^3\log X)$ in total.

### Keep the sign on the free slot

The worst forbidden count is $X^{.27491+o(1)}$. In the notation of C108, for disallowed triples we charge the other two masses by $U$ and the signed free slot by $|S_4|\le 2U$ whenever $S_n\ge-E$. Otherwise there are no nonzero anchors. After triple restriction, for an excluded fourth entry the three anchor masses are at most $U$ each. Hence on either removal the total cost per start is
$$
 \ll X^{.27491+o(1)} U^3
 \le\epsilon U^4+O_\epsilon(X^{1.09964+o(1)}).
$$
This fits the $1.09972$ per-row exponent in (82). Use [C107](pass-107.md)'s complete comparison and subdivide $\epsilon$ as before. Not pricing the same forbidden triples in the debit would invalidate this calculation. There is no inference that these separated arithmetic values behave independently.

**Mutual checks.** C2 checked the crossed Cauchy estimate, directed rows, packet exponents and full Gram norm step. C1 checked the CRT root count, bounded and unrestricted multiple counts, linear separation and signed triple price. These are internally checked deductions, not external verification.
