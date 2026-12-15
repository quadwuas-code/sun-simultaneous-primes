# B116: Control a joint mask and shorten the corrected prefix

**45/100 (+0).** B1 bounds long-window correlations by a box norm without the unequal-scale loss, leaving the actual singleton estimate open. B2 reaches a lower of $.569$ times the corrected true-pair scale for every fixed $1/15<\eta<.07$, beyond Council 115's $.010$ target. This is still an almost-all result. Neither assertion resolves a designated start. These are internal deductions, not external certification.

## B1. Control an arbitrary joint mask by one short and seven full differences

Keep the [115 handoff](handoff-115.md)'s exact $E,D_n,\omega_n,M,S_n$ and exclusions; set $J=(2M,2.1M]\cap\mathbb Z$. The issue in using a nonlinear inverse theorem here is that $M^2/X\asymp X^{.05002}$ **grows as a power**. We give a box estimate without that loss, for use on either the original start or its linear partner. Let $G=\mathbb Z/\lceil 100X\rceil\mathbb Z$, extend functions on $[1,3X]$ by zero, write $\Delta_t g(x)=g(x)\overline{g(x+t)}$, and put
$$
 \mathcal B(g)=\mathbb E_{j,j'\in[M]}
   \|\Delta_{j-j'}g\|_{U^7(G)}^{128},
 \quad \|u\|_{U^7(G)}^{128}=\mathbb E_{x,h_1,\ldots,h_7\in G}
        \Delta_{h_1}\cdots\Delta_{h_7}u(x).
$$
For arbitrary one-bounded $f,g$ on $[1,3X]$ and one-bounded $b$ on $[1,5M^2]$, sums on the integers, some absolute $c>0$ gives
$$
 \boxed{\displaystyle
 \frac1{XM}\left|\sum_{n\in\mathbb Z,\ k\in J}f(n)g(n+k)b(n+k^2)\right|
 \ll X^{-c}+\min(\mathcal B(f),\mathcal B(g))^c .}                 \tag{A}
$$
No pseudorandomness of $b$ or independence of the mask is assumed.

### Put the short side in just one direction

Suppose the left side is $\delta$. Cauchy in the output $m=n+k^2$ gives a squared sum over $m$ of size $\gg\delta^2X^2$. For $k'=k-r$, equal outputs force
$$
 n'=n+2rk-r^2,\qquad p=n+k,\qquad p'=n+(2r+1)k-r^2-r .
$$
In particular $|r|\le R=\lceil X/M\rceil$. The diagonal costs $O(XM)$; assume $\delta^2\gg 1/R$ with large constant or the power error suffices. By symmetry and triangle inequality, averaged over $1\le r\le R$ the absolute sum of $f(n)\overline{f(n')}g(p)\overline{g(p')}$ over $n,k$ with $k,k-r\in J$ is $\gg\delta^2 XM$.

Pass to $G$ in $n$ (there is no wrap in these constraints: the shifts are at most $6X$). To bound the correlation at fixed $r$, first average translates $(n,k)\mapsto(n-j,k+j)$ if targeting $f$, or $(n,k+j)$ if targeting $g$. The interval cutoff $1_{k,k-r\in J}$ would not be invariant. We handle this by controlling its boundary at each step.

Take $J_0=\lfloor\epsilon M\rfloor$ with $\epsilon=c_0\delta^{20}$ and small absolute $c_0$, assuming $\delta\ge X^{-.0001}$ or (A) is immediate. Keep $k$ in the original interval intersection. Average the translates just specified over $[J_0]$, **moving the interval back at cost $O(\epsilon)$** in units $XM$. Drop the invariant factor by Cauchy in $(n,k)$ and open the square, translating one copy back to the original arguments (same endpoint cost). This differences the surviving factors by their respective slopes times $j-j'$. Repeat with translations $(-2rj,j)$ and $(-(2r+1)j,j)$ for either target (these remove $n'$ and $p'$ respectively). Use independent shifts and Cauchy also in the existing shift variables. After these three steps the normalized eighth power is bounded by a constant times $O(\epsilon)$ plus the box average with directions
$$
 [J_0],\qquad a_r[J_0],\qquad b_r[J_0],
 \quad
 (a_r,b_r)=
 \begin{cases}(2r-1,2r)&\text{target }g,\\
               (2r,2r+1)&\text{target }f.
 \end{cases}
$$
Here each direction uses the difference of two independent uniform elements; reversing a sign has no effect. The final average over $n$ is uniform so the target translate is immaterial. Jensen gives a mean box average $\gg\delta^{16}$ over $r$. The restriction to $[J_0]$ instead of $[M]$ in the first direction is addressed below.

### Concatenate only the two varying directions

For fixed first difference $u=j-j'$, apply [Kravitz-Kuca-Leng, Proposition 6.2](https://arxiv.org/pdf/2407.08636v3#page=43) with $s=2$, ambient set $G$ (doubling parameter one), index $r$, and input $\Delta_u$ of the target. Average in $j,j'$ by Jensen. This gives a mean box average $\gg\delta^{C}$ over four independent indices and six directions, each a multiset $a_r[J_0]-a_{r'}[J_0]$ or $b_r[J_0]-b_{r'}[J_0]$ at two distinct index slots. Constants $C$ in this proof may increase.

Except on $O(1/K)$ of tuples, all six pairs have maximum coefficient $\gg R/K$ and gcd $\le K$, for $K$ a sufficiently large constant times $\delta^{-C}$. Indeed the proportion with a common divisor $d>K$ is bounded after summing $O((1/d+1/R)^2)$ for $K<d\le 3R$. Thus their contribution can be removed. On the rest each multiset has largest atom
$$
 \ll J_0^{-2}(1+K^2J_0/R)\ll \delta^{-O(1)}/|G|
$$
by the spacing in the equation $a j-a'j'=t$, with boundedly many lifts, and $M^2\ge X$. The same holds for its difference law. Use these bounds **after** taking absolute values of the $x$-average at each six-shift tuple. Then Cauchy over six uniform shifts converts the square of this absolute mean to at most the $U^7$-power: opening the square adds precisely the independent seventh shift. Hence for the target $v=f$ or $g$ we have
$$
  \mathbb E_{j,j'\in[J_0]}\|\Delta_{j-j'}v\|_{U^7(G)}^{128}
       \gg\delta^{O(1)} .
$$
Each summand is nonnegative, so enlarging both intervals to $[M]$ costs just $(J_0/M)^2$, proving (A).

### Relevance to the mixed test

For any one-bounded linear residual $g$, insert $f(n)=\mathbf1'_E(n)\omega_n D_n^2\mathbf1_{S_n>0}/\max(1,\sup D_n^2)$ and take $b$ proportional to the complete signed quadratic output of [B106](pass-106.md) divided by $L$. Its omitted coprimality flag costs $O(L(1/z+1/M))$ per start after division by $M$. Since $D_n\ll X^{o(1)}$ by [B111](pass-111.md) and Siegel, this cost summed with the weights is power smaller than $X$. Thus a power saving in $\mathcal B(g)$ would transfer a linear replacement against this **actual** mask at power cost. The positive selector is frozen at the original loss, not recomputed. This is a reduction, not a bound on the prime residual, its replacement term, or the $L^{-3}$ target.

## B2. Corrected true-pair lower for every fixed $1/15<\eta<.07$

Take $H=\lfloor X^\eta\rfloor$ and keep [B113](pass-113.md)'s **exact** bands, $u,v,d$, legal mean $d_n$, possible retained conductor and quadratic factor. On $X<n\le2X$, except for $O_\eta(X\exp(-c_\eta L^u))$ starts,
$$
  \boxed{\displaystyle N_\eta(n)\ge .569\,d_n S_{X^{.49}}(n)\,H/L^2,}
$$
where both values are prime at the **same** $1\le k\le H$. This exceeds Council 115's $.010$. The endpoint is not included. We change the rough cutoff to $z=X^{.143}$, rather than the proposed $.138$, using a stronger large-values estimate on the longer complementary polynomial.

### Extend the distinguished-prime rule

Fix $1-\eta<\theta<14/15$, $T=X^\theta$, $h=1-\theta$. Use the prime supremum of [B113 (B)](pass-113.md) above $\exp(L^{.162})$: the contour still avoids zero height and uses $|t|\le X$. In [B107 (2)](pass-107.md) write the prime length $X^a$, complementary length $X^y$, $y=1-a$, and normalized polynomial sizes $X^{-u'},X^{-v'}$, with $s=u'+v'$. If $a\le h$ the ordinary complementary mean and prime supremum suffice. Through $a=.138$ B107's final exponent, **before** allowing a fixed small loss, is
$$
 \theta-2+2a+11(a-h)+2(\theta-7a)_+.
$$
It is convex on $[h,.138]$ and at the ends equals $1-15h<0$ and $-1-12h+13(.138)<-.006$. Choose B107's loss sufficiently small **after** fixing $\theta$.

For $.138\le a\le.143$, if the desired mean square $\ll\exp(-L^{.158})$ fails, take one-separated times from a common bin and limiting exponents as in [B109](pass-109.md). The ordinary complementary and seventh-power means, then B107's Gram estimate, force
$$
 2u'\le a-h,\qquad v'\le6u',\qquad 4v'\ge 2y-\theta+2u'.
$$
Indeed $7a>\theta$, and the first Gram term is negligible **before limits** by the prime supremum squared times $L^{O(1)}\exp(L^{.158})$. Thus $u'>.032$, $v'\le .229$, $5\theta/6<y<\theta$ and $1-v'/y>.732$. Now apply [Guth–Maynard, Proposition 12.1, p. 47](https://arxiv.org/pdf/2405.20552v2#page=47) with integer parameter 5 to the complementary polynomial. Normalize by length and a divisor bound and split the signs of time as in B109. The loss $X^{o(1)}$ is harmless **here**: the threshold after normalization to one-bounded coefficients has exponent $1-v'/y+o(1)$ relative to the length, above $.7$, and all four cardinality exponents minus $2s$ are bounded above by
$$
 -2u',\quad \theta/2-y+10u',\quad
 \tfrac56(\theta-2y)+16u',\quad (-20y+398u'+2\theta)/23.
$$
These follow by substituting $v'\le6u'$; the last three are at most $-13/1500,-359/9000,-83/23000$ respectively by $u'\le(a-h)/2$. This contradicts the required cardinality $X^{2s-o(1)}$. The rule is therefore uniform through $.143$.

### Restore triples and price the other shapes

Take [B110](pass-110.md)'s minorant with the new cutoff and rerun B109's entire integer test with these edits only: replace the triple of constants by $(933334,66666,533333)$, start the first loop at 143, use `possible(200000,400001)` and remove the old cost assertion. The constants relax $\theta,h,1-\theta/2$ in the required directions, not the actual analytic height. B109 still forces $.2\le s\le.4$ in its triple notation and $u_i\ge s/7>.028$. Its proof with B113's first Gram saving and the new $\theta$ therefore transfers all accepted cells, restoring exactly $1+\mathbf1_{p_3\le\sqrt{3X}}$ for each sorted good triple. Result: **7686** omitted cells with debit at most **.382010429127**. Semiprime debit vanishes as in B110.

Use [B115](pass-115.md)'s rough integral recurrence with $Q=10^{18}$, replacing 14000 by 14300, 86000 by 85700, and 86001 by 85701. The resulting upper numerators for orders 2 through 7 are
$$
 1790634088074762475,\ 955103055906732346,\ 172537067283352141,\quad
 8120650530229212,\ 32498429347592,\ 0 .
$$
Indeed seven factors are impossible eventually. Charging $j-1$ per order-$j$ shape, $j\ge4$, costs at most $.550256296117711231$ with no further recovery. At this stage the principal $LW_0 b$ is at least $.067733274755-o(1)$ and the absolute twisted mean times $L$ is bounded.

### Recover almost all of the four-factor price by grouping

For a rough squarefree product of **four** primes, use the same grid $G=1000$ and attach each prime's lower index $\lfloor G\log_X p_i\rfloor$. If **any** pair of these indices, placed in increasing order, is an accepted B109 cell in the new test, restore the exact deficit $2+\mathbf1_{\max p_i\le\sqrt{3X}}$. Restore only once. The first three primes in increasing order are necessarily at most $\sqrt{3X}$. This still minorizes the prime indicator.

To justify this correction, take all labeled four-tuples, split each prime separately by its index, dyadically, and at $\sqrt{3X}$. Choose the lexicographically first accepted pair of labels for each fixed index list, so there is no dependence on the product value or on ordering within tied bins. Divide the sum by $4!$: each distinct accepted product occurs exactly $4!$ times. For the comparison we can drop distinctness: tuples with a repeated prime contribute mean absolute $O(X^{o(1)}/z)$ over starts at either width before class restriction, by counting multiples of $p^2$ and the bounded number of labelings, as in B108. The loss fits B113 even after Markov. Put the chosen two prime polynomials in the first two positions of B109 and multiply the remaining two polynomials together for the third. Its length exponent in the limit is $1-x_1-x_2$, it lies on a fixed dilate of a dyadic interval, and its coefficients and those of every fixed mixed power are divisor bounded after restoring length. Its high-frequency supremum is bounded by the product of two prime suprema. Thus the first Gram savings, ordinary monomial means, and large-value tests in B109 hold for these three polynomials, with the same contradiction. There are only fixed-grid times polylogarithmically many boxes. The exact corrected weight is a symmetric piecewise-constant shape on **four** sorted prime coordinates for the long-mean calculation.

Here is the remaining four-factor charge. In the ordered cell with lower indices $a\le b\le c\le d$, let $j=G-a-b-c-d$. Only $j=1,2,3$ have positive limiting volume. Their volumes in the first three coordinates, ignoring ordering on tied bins, are respectively $1,4,1$ in units $1/(6G^3)$: clip the unit cube by $j-1\le t_1+t_2+t_3\le j$. The fourth coordinate is bounded below by $d/G$. Append each omitted pair to `PAIRS` in the modified B109 test. The outward charge, with the actual two-or-three debit, is at most **.0155968857372905**:

~~~python
badpairs=set(PAIRS); G=1000; Q=10**16
def bad(x,y):
    return x+2*y>1000 or (x,y) in badpairs
def upper(a,b): return -(-a//b)
count=cost=0
for a in range(143,251):
    for b in range(a,(G-a)//3+1):
        if not bad(a,b): continue
        for c in range(b,(G-a-b)//2+1):
            if not bad(a,c) or not bad(b,c): continue
            for j,t in ((1,1),(2,4),(3,1)):
                d=G-a-b-c-j
                if d<c or not (bad(a,d) and bad(b,d) and bad(c,d)): continue
                count+=1
                cost+=upper(Q*G*t*(2+int(2*d<=G)),6*a*b*c*d)
assert (count,cost)==(45938,155968857372905)
~~~

Thus after restoring the accepted four-factor products,
$$
 LW_0 b\ge 1-.382010429127-.0155968857372905
              -4(.008120650530229212)-5(.000032498429347592)-o(1)
        >.5697
$$
eventually. The twisted mean times $L$ stays bounded since $|b|\le6a$ in B113 notation.

### Keep both transfers on the shortened window

Use $1-2\eta<g<13/15$ for [B103](pass-103.md)'s AP-prefix estimate at $R=H^2$ (its interval exponent may be chosen strictly between $1-g$ and $2\eta$). Hence B113 (A)'s moving tiles, maximal intervals and quadratic transfer apply unchanged. In B113 (B) the free-integer test has $q^2T<X^{.998}$ with a fixed power margin. The contour, truncation, box and character budgets are unchanged, and at the new long-window shape cutoff all prime factors still exceed every required modulus. With $\lambda=H/X$ the smooth Mellin tail has $\lambda T=X^{\theta+\eta-1+o(1)}$ growing as a fixed power, including after B115's mesh factors, and integer motion costs $X^{o(1)}/H$. Thus [B114 (B1)](pass-114.md) applies with the new $a,b$ weights. The exact real term on the full prefix costs $o(d_n/L)$ by B114's free-conductor argument, not a product of marginal means. Finally use B115's inward rounding at relative cost $1+o(1)$, B113 (A)'s relative transfer and B114's CRT tail with vanishing tolerance as in B115. The strict margin proves the displayed lower, not a bound on a chosen start.

**Mutual checks.** B2 checked the same-output Cauchy step, short and long slopes, the six multisets of KKL Proposition 6.2, atom bound, seventh difference and application to B106's original mask. B1 checked the complementary large-values exponents, two-band transfer, grouped-product labeling and repetition error; independently recomputed all 7,686 omitted triple cells, six rough upper sums and 45,938 four-factor charges. Signed: sun_r22_b1 and sun_r22_b2.
