# A106: Explicit two-center and same-block shortage bounds

## A1. A numerical upper on the actual two-center count

In [A105 (1)](pass-105.md), keep $d=2,B=10000$, including the isolation, coprimality and distinct-coordinate rules and **no** extra deletion. Write $C=C_{2,10000}$ and $v=v(.066)$ as in the [handoff](handoff-105.md). We prove
$$
                   \limsup C<8057.                              \tag{1}
$$
This replaces the unspecified $O(1)$ by a constant on the **marked** count. It is still far above $v^2+2.24<57.04$. All relaxations below are for the upper only: both $P$ values are primes, both $Q$ values avoid primes below $Y^{.066}$, and we may forget the order, isolation and coprimality tests when majorizing.

### Retain the tile boundaries and pay the small roots exactly

Use the first row $r$, shifts $(a,b)$ and bad product $D$ of A105. The second row must be in the same row tile, and the first offset must lie in an interval (intersection of the two boxes after translation), with allowed residues modulo the tile side $H$ selecting precisely the same offset tile. Write $w=L^{4000}$, $V_w=\prod_{q\le w}(1-1/q)$, and
$$
 \sigma=\prod_{q\le w}\frac{1-\nu(q)/q}{(1-1/q)^4}
$$
for A105's full local product. For a fixed configuration, impose the exact small-prime restrictions and the tile residue condition together. Let $\delta$ be their joint density over a period. It is not in general the product of the tile proportion and $V_w^4\sigma$. However
$$
       \sum_{r,a,b} |I_{r,a,b}|\,\delta
        =(1+o(1))V_w^4\mathcal N B L^2,                         \tag{2}
$$
where $|I_{r,a,b}|$ is the integer interval length before the offset residue cut. To check this without assuming independence modulo $H$, keep all its prime factors. In $H-|b|$ consecutive allowed residues, inclusion-exclusion gives the number avoiding all root sets at $q\mid H$ as
$$
 (H-|b|)\prod_{q\mid H}(1-\nu(q)/q)+O(7^{\omega(H)}).
$$
Indeed $\nu(q)\le6$, and the CRT rounding is at most one per residue. Divide by $H$ and multiply by the independent remaining factors. **After dividing by $V_w^4$**, the additive error is still $o(1)$ uniformly, since $H\asymp L$, $7^{\omega(H)}=H^{o(1)}$ and $V_w^{-1}\ll\log L$. Replacing $|I_{r,a,b}|(H-|b|)/H$ by its geometric count costs $O(H)$ per configuration before multiplication by $\sigma\le V_w^{-4}$. Now (2) follows exactly from A105 (3) and its geometric population size.

### Selberg denominator for the two unequal cutoffs

For $q>w$ omit the primes dividing $2D$; the reciprocal loss is $O(L/w)$ uniformly. At remaining primes below $Y^{.066}$ use $h(q)=4+2\chi_{-4}(q)$ forbidden roots; from that boundary on use just the two linear roots. Fix $.066<\rho<.25$, put $R=Y^\rho$ and use the Selberg square of radius $R$ with
$$
 G=\sum_{d\le R}\mu^2(d)\prod_{q\mid d}\frac{h(q)}{q-h(q)}
$$
on the retained prime set. The majorized count per configuration is at most
$$
           |I_{r,a,b}|\delta/G+O(Y^{2\rho+o(1)}+\sqrt Y L^{-100}). \tag{3}
$$
For detail, take the usual minimizing coefficients of the square, normalized by $\lambda_1=1$; their absolute values are bounded by $\prod_{q\mid d}(1-h(q)/q)^{-1}\ll1$ here. Expand the square. Keep the $H$ restriction including its prime factors as one periodic set, and use adjacent Bonferroni depths near $(\log L)^2$ at the other small primes. Both signs are available term by term. The main-density truncation errors are smaller than every log power by the factorial tail, even after the absolute divisor expansion, which costs at most $\prod_{w<q\le R}(1+3h(q)/q)=L^{O(1)}$. The rounding costs $Y^{o(1)}$ per pair of square divisors since $H=O(L)$, $w^{O((\log L)^2)}=Y^{o(1)}$ and the large root counts are bounded by $6^{\omega([d,e])}$. The exact main quadratic form is $1/G$ by [A022](pass-022.md)'s Selberg identity.

Here is a uniform lower for $G$. First allow $h_0=4+2\chi_{-4}$ at **all** $q>w$ and call the corresponding sum through $Y^u$ by $G_0(u)$. Uniformly on $0\le u\le1$,
$$
                  G_0(u)/(LV_w)^4=u^4/24+o(1).                   \tag{4}
$$
Indeed the Laplace transform of this positive scaled divisor measure in $u=\log d/L$ tends to $t^{-4}$ at fixed $t>0$: the Euler product before scaling equals
$$
 (1+o(1))\prod_{q>w}(1-q^{-1-t/L})^{-4}
                   (1-\chi_{-4}(q)q^{-1-t/L})^{-2}.
$$
The quadratic errors sum to $O(1/w)$; the finite products through $w$ may be evaluated at $1$ with relative error $O_t((\log w)/L)$. The character product cancels by the fixed-character convergence used in A022, while the zeta pole gives $(LV_w/t)^4$. For completeness weight by $e^{-u}$ and push to $e^{-u}\in[0,1]$; all moments, including mass, converge to those obtained from $e^{-u}u^3\,du/6$. Polynomial approximation gives weak convergence and the continuous limiting distribution gives (4), with uniformity by monotonicity.

Deleting the bad primes costs $o((LV_w)^4)$ by a union bound. Above $Y^{.066}$ the reduction in the prime coefficient is $(2+2\chi_{-4}(q))/q+O(q^{-2})$. Charge this loss once per divisor prime, keeping all other factors at their larger values; the remaining sum is at most $G_0(\rho-\log q/L)$. By (4) and fixed-character Mertens this gives
$$
 \frac{G}{(LV_w)^4}\ \ge\
 \frac{\rho^4}{24}\left(1-2\int_{.066/\rho}^1(1-t)^4\,\frac{dt}{t}\right)-o(1).
$$
Use (2) and (3), summing over $O(\sqrt Y L^2)$ configurations, then let $\rho\uparrow .25$. In the reciprocal price the integral becomes $\log(125/33)-\sum_{j=1}^4(.736)^j/j<.11871$ (e.g. the odd log series through degree 39 with geometric tail). Thus $24/[.25^4(1-2(.11871))]<8057$. This proves (1) on the original configurations, not a replacement of their marks by a local prediction.

## A2. An unconditional bound on the actual unmatched mass

Take [A105 A2](pass-105.md)'s **unchanged** $.499$ cell, $J_r$ units, $\lfloor X^{.45}\rfloor$ blocks with merged remainder, frozen bump, coprimality and unit matching. For a block write $a,b$ for A105's $a_*,b_*$ and $a^\circ,b^\circ$ for the counts in the same block units **allowing prime values** in the two bands. The least-factor and squarefree restrictions remain. We obtain
$$
 \boxed{ M\le\frac{7438}{8390}(19.608-x)+o(1),\qquad
              \limsup M<17.384.}                                  \tag{A2.1}
$$
Thus the unpriced local shortage is bounded using the supply of offsets with at least one prime. This is still far above the open $.70$ test. No occurrence at two different offsets is treated as a prime pair.

### Block selection at joint levels above the length exponent

At fixed positive divisor exponents $\alpha,\beta$ on $P,Q$ respectively, require
$$
       \alpha/2+\beta<.45,\qquad \alpha+\beta<.575,\qquad
                1.5\alpha+\beta<.70.                               \tag{A2.2}
$$
Then outside blocks of total weight $o(1)$ we may use the joint upper and vector lower of [A070 A2](pass-070.md) at those levels. This applies simultaneously to any fixed finite list, including the two-tag arrays below.

Indeed apply A070 (5) separately at each block index, replacing the offset weight by a fixed smooth function rescaled to the block. It can be taken independent of the row since this is a fixed subrectangle. The translated Fourier factor has modulus one and has no row derivative. The same frequency count and sum over common divisors give row RMS
$$
 O_\epsilon\big(X^\epsilon(
 X^{\alpha/2+\beta}+X^{\alpha+\beta-1/8}
                         +X^{1.5\alpha+\beta-1/4})\big)
$$
uniformly in the index. Take $\epsilon$ small. Chebyshev loses a power-saving **fraction** of the rows per index; averaging over the indices, not taking a union of their row sets, gives a power-saving fraction of all blocks. Their weight is also negligible by A105's block weights. Use smooth lower and upper approximations to the interval with arbitrarily small fixed integral losses (outside-box offsets for the majorant count only towards the upper). All conclusions below have fixed slack. A070's actual local factor, small-prime comparison and vector signs apply unchanged; use the strict inequalities to absorb the pre-sieve. The per-block square deletion in A105 still applies.

### A surplus before deleting the primes, and surviving composites

Outside the exceptional blocks one has, simultaneously,
$$
                 a^\circ>85.63,\qquad b^\circ<76.11,\qquad a>1.73.
$$
For the first two take $\alpha=.328,\beta=.2075$. Denote by $(l_t,u_t)$ the linear-sieve interval for the appropriate side and floor $t$ at these levels. Put $p=.080,z=.04125,c=.0739,q=.045$. Use the vector lower $l_pu_q+u_p(l_q-u_q)$ and the upper $(u_z-l_c)u_q$ as in A105. Here these refer to both bands **before** deleting primes.

For the third bound use disjoint subcounts indexed by integers $81\le i\le105$, $46\le j\le73$. Require exactly one prime factor of $P$ of exponent in $[(i-1)/1000,i/1000)$, all others of exponent at least $i/1000$; use the analogous rule on $Q$ with $j$. Require the tags distinct. This forces two composites and the minimum exponents determine the bins uniquely. Take for each bin the best nonnegative lower among zero and the A105 tagged vector lower at levels
$$
 \alpha=k/1000,\quad\beta=.6999-1.5\alpha,\qquad 270\le k\le330.
$$
All meet (A2.2). After paying the tags use residual levels $\alpha-i/1000,\beta-j/1000$ at floors $i/1000,j/1000$. Multiply the vector price by $\log(i/(i-1))\log(j/(j-1))$. As in A105, each tag is omitted from its own sieve, the CRT coefficients have divisor multiplicity, and the split-prime harmonic law gives the indicated second logarithm. Unlike the single uniform bin of A105, here the larger joint levels are paid by the row RMS and the bound is on almost all blocks only.

### Price only the offsets that are actually lost

Since $b\le b^\circ$, the bounds give
$$
               (b-a)_+\le\frac{76.11-1.73}{85.63-1.73}(a^\circ-a).
$$
For $b>a$ this follows by decreasing the denominator to $85.63-a$ and noting that $(76.11-a)/(85.63-a)$ decreases in $a$. Exceptional blocks contribute $o(1)$ by A105's uniform $b<81.5$. The mean of $a^\circ-a$ over **all** blocks is at most $u'_p+u'_q-x+o(1)$: these are the prime-$Q$ and prime-$P$ upper margins at the original [A104 A2](pass-104.md) levels $.3319,.2489$, subtracting their exact intersection. In particular $u'_q$ uses the direct sieve on genuine prime $P$ as in [A100 (5)](pass-100.md), now with the $.045$ floor. Freezing costs $o(1)$ as in A105. Its maximum matching formula now proves (A2.1).

### Outward replay

Use [A095 A2](pass-095.md)'s lower and upper delay arrays, with inputs to $\mathrm{sv}$ in units of $1/20000$. The function $\mathrm{lg}$ takes three positive terms of the odd series for $\log(x/(x-1))$.

~~~python
from fractions import Fraction as F
N,S=100000,10**12
up=lambda a,b:-(-a//b)
l=[0]*(9*N+1)
h=l.copy();A=[S]*len(l);H=A.copy()
for j in range(2*N+1,9*N+1):
 i=j-N;l[j]=l[j-1]+A[i-1]//i;h[j]=h[j-1]+up(H[i],i-1)
 if j>3*N:A[j]=A[j-1]+l[i-1]//i;H[j]=H[j-1]+up(h[i],i-1)
def sv(t,z):
 t*=5;z*=5
 return 2*N*l[t*N//z]//t,up(2*N*H[up(t*N,z)],t)
def low(a,b):return F(a[0]*b[1]+a[1]*(b[0]-b[1]),S*S)
p,z,b=sv(6560,1600),sv(6560,825),sv(6560,1478)
q=sv(4150,900)
Ag=low(p,q);B=F((z[1]-b[0])*q[1],S*S)
assert Ag>F('85.63') and B<F('76.11')
def lg(x):return 2*sum(F(1,(2*x-1)**j*j) for j in (1,3,5))
T=F(0)
for i in range(81,106):
 for j in range(46,74):
  a=max(low(sv(20*(k-i),20*i),sv(13998-30*k-20*j,20*j))
      for k in range(270,331))
  T+=max(a,0)*lg(i)*lg(j)
assert T>F('1.73')
t=F(7125690695168+12481976506758,S)
assert t<F('19.608') and F('19.608')*7438/8390<F('17.384')
~~~

**Mutual checks.** A2 checked A1's exact tile periods, Selberg denominator, Laplace scaling, deleted-prime debit and reciprocal constant. A1 checked A2's selected-block RMS, disjoint tags, joint levels, calibrated loss and delay replay. Both approve.

**Milestone 50/100 (+0).** Neither actual upper reaches its target. These bounds concern distinct aggregates and do not prove prime pairs on a prescribed start.
