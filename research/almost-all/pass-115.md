# A115: Test a signed tile fluctuation and telescope the block surplus

## A1. A factor-two test on a single signed sum outside the prime-and-shape sample

Use [A114](pass-114.md)'s true square tiles, $B=10000$, single signed divisor weight $U$, model price $m=(LV_w)^2/G$, and $v$ of [A101](pass-101.md). Keep only positions avoiding primes through $w$ on both values. Call $Q$ special if it is squarefree of order two to five with $P^-(Q)\ge Y^{.066}$. The test uses this set $\mathcal A$:

* if $Q$ is not special, include the position regardless of $P$;
* if $Q$ is special, include the position **only when $P$ is composite**.

There is **no isolation test in this observable**. In particular no prime $P$ with special $Q$ contributes, even if it would fail isolation. Do not restrict rows, offsets or pairwise divisors further. In a tile let
$$
       h=B^{-1}\sum_{i\in\mathcal A}U_i-(m-v),\qquad
       d=B^{-2}\sum_{i\in\mathcal A}U_i^2,\qquad
       \Gamma=\frac{\mathbb E h^2}{\mathbb E d}.                  \tag{1}
$$
This is a ratio of two pooled averages, **not** an average of tile ratios. The numerator squares a signed sum after subtracting a fixed model benchmark, not its observed mean. The denominator is the diagonal alone.

We obtain three sufficient tests. Only the first pays [A110 (2)](pass-110.md) itself.
$$
 \boxed{\begin{array}{ll}
 \limsup\Gamma\le2  &\Longrightarrow\quad\liminf R_*>-.497,
                                      \quad\liminf x>.09690,\\
 \limsup\Gamma\le10 &\Longrightarrow\quad\liminf x>.01530,\\
 \limsup\Gamma\le12 &\Longrightarrow\quad\liminf x>.00124 .
 \end{array}}                                                     \tag{2}
$$
Conversely $x\to0$ forces $\liminf\Gamma>12.18$. None of the three upper bounds on this **actual** statistic is known. The implication concerns the aggregate square box, not any prescribed start.

### Why the diagonal is paid, even with no isolation in the test

Let $c'$ count all prime-$P$ special-$Q$ positions divided by $B$, and keep the **isolated** $c$ in $R_*$. We have $\mathbb E(c'-c)^2=o(1)$. Indeed the first moment is $o(1)$ by [A103](pass-103.md), and $\mathbb E(c')^3=O(1)$: [A105 (2)](pass-105.md)'s fixed order upper bounds for two or three distinct positions use only roughness, before deleting equal rows, equal offsets or failures of isolation. The diagonal repetitions reduce to lower orders. Interpolate these first and third moments.

Consequently with $p=\mathbb E c$ and $q$ the full signed tile sum of A114,
$$
 h=q-c'-m+v,\quad\mathbb E h=v-p+o(1),\qquad
           \mathbb E d=(m-p)/B+o(1).                              \tag{3}
$$
The last identity uses (3)–(4) of A114 on one position for $U^2$, subtracting the exact unit square at every omitted position. In particular the denominator is bounded away from zero: $m\ge12-o(1)$ since dropping the split-label upper cutoff in $G$ gives an upper $(R_0V_w)^2/(2\cdot1.5)+o((LV_w)^2)$ by [A106 (4)](pass-106.md)'s two-dimensional Laplace calculation with linear dilation $1.5$. Here $R_0/L\to1/2$. Also $p\le8.805+o(1)$ by A109.

### The projection removes its own variance

Write $\bar q=q-\mathbb E q$, $\bar t=t-\mathbb E t$. By (3), $c=v+\bar q-h+o_{L^2}(1)$. Insert this in $R_*=pv-\mathbb E c^2+\operatorname{Cov}(c,t)$. The cancellation in [A114 (4)](pass-114.md) gives
$$
 \begin{split}
 R_*&=-\mathbb E h^2+\mathbb E[h(v+2\bar q-\bar t)]+o(1),\\
 \mathbb E(2\bar q-\bar t)^2&=\operatorname{Var}t+o(1).
 \end{split}                                                       \tag{4}
$$
Indeed $\operatorname{Cov}(q,t)-\operatorname{Var}q=o(1)$, so both identities keep the original $t$, including its diagonal. No independence from the prime marks is used.

Pass to a limit point $s=\lim(\mathbb E h^2)^{1/2}$. If $\limsup\Gamma\le2$, (3) and $p\ge v-s-o(1)$ on this subsequence give
$$
                 s^2\le 2(29.404-7.40036+s)/10000,\quad s<.06645.
$$
By (4), $\liminf_{\rm sub}R_*\ge-s^2-s\sqrt{v^2+.072}>-.497$.

For all three $x$ implications use $\delta=\lim(p-v)$ along a further subsequence. If $\delta>0$ and $\limsup\Gamma\le k$ then
$$
       \delta^2\le s^2\le k(29.404-7.40036-\delta)/10000.
$$
Here retaining the **minus** sign is useful. By [A095 (1)](pass-095.md), $x\ge.163142+v-p-o(1)$, also sufficient when $\delta\le0$. On $x\to0$ every limit has $\delta\ge.163142$ and (3) gives the asserted ratio lower. This last argument uses just the mean gap; (4) is needed for the original centered test.

### Outward replay

~~~python
from fractions import Fraction as F
m=F('29.404'); v=F('7.40036'); b=F('.163142')
r=F('.06645')
assert r*r>2*(m-v+r)/10000
assert (F('.497')-r*r)**2>r*r*(F('7.402')**2+F('.072'))
for k,d,a in [(2,'.06624','.09690'),(10,'.14784','.01530'),(12,'.16190','.00124')]:
 d=F(d)
 assert d*d>k*(m-v-d)/10000 and b-d>F(a)
assert 10000*b*b>F('12.18')*(m-v-b)
~~~

## A2. A multilevel estimate for the actual cost of replacing the local surplus

Keep the actual [A110](pass-110.md) $.499$ cell and notation: $d$ is the difference of the two gross bands per block, $Z$ the signed prime-bearing count, $W_*=\mathbb E(Z-12.50)_+$. No shortage may be matched against a different block. We prove
$$
 \boxed{\limsup\mathbb E(12.50-d)_+<.244,\qquad
 M\le W_*+.244+o(1)\le 8.26918-x+o(1).}                         \tag{A2.1}
$$
This improves the $.443$ replacement cost in A110 and the $8.37765-x$ unconditional estimate in [A111](pass-111.md). The resulting two open tests on [A114](pass-114.md)'s exact $V_1$ are
$$
 \begin{array}{c|ccc}
 \limsup V_1\le &\limsup W_* & \limsup M & \liminf x\\ \hline
 .24218&<.25&<.494&>.5709\\
 .448&\le .45581&<.70&>.365
 \end{array}                                                       \tag{A2.2}
$$
The second line does **not** imply the original $.25$ goal. The $x$ bounds use A110's lower on the *mean* signed vote, not a claim that two matched offsets make a prime pair.

### Full-cell equality for the calibration

We will also need equality to $o(1)$ in [A114 (A2.2)](pass-114.md) for the **full** ordinary mean, on products of upper sieves and nonnegative sieve widths. Its proof already gives equality for the truncated reciprocal weight through fixed $D$, up to the small-prime factor $1+o_{D\to\infty}(1)$, by using smooth lower as well as upper brackets. For the reverse comparison observe
$$
 \left|\frac{\mathfrak S_{r,W}^{\le D}}{\mathfrak S_{r,W}}-1\right|
 \le o_{D\to\infty}(1)+O_m\left(\sum_{\substack{D<\ell\le w\\
            \ell\mid r(mr^2+1)}}1/\ell+L/w\right).
$$
Above $D$ use A114's minimum product and bound the loss from each exceptional row residue by $O_m(1/\ell)$, using $1-\prod(1-x_i)\le\sum x_i$ for losses in $[0,1]$. For each tested $\ell$ insert the extra row congruence in the small-prime period of that same full-cell upper. Relative to the old local survival its density costs $O_m(1/\ell)$, since only boundedly many row residues qualify. There are at most $w=L^{4000}$ extra tests; their small periods fit in the strict power slack, and the Bonferroni boundary still saves arbitrary logs. Apply the large-prime density replacement with the extra small-prime main factor retained. The weighted main cost is thus $O_m(\sum_{\ell>D}\ell^{-2})$ times bounded prices. Take $X\to\infty$ before $D\to\infty$. This proves the required equality, also for fixed signed combinations of those products. No full-cell estimate is used after restricting to a chosen set of blocks.

### A path of level pairs for one positive product

Work on the presieved positions. Fix a linear floor $z_0$ among $.080,.0739,.04125$, and the norm floor $.045$. Call the two rough indicators $a,b$ here, ignoring squarefreeness temporarily. Omit norm inert hits above $w$ from $b$ as in A113: the omitted primes below the floor divide $r,k$, affecting only $O(h L/w+L)=o(U)$ offsets in a block of length $h$. The resulting change to the **true unweighted** gross products and the squarefree deletion of [A105](pass-105.md) are $o(1)$ in block units.

Use A113's normalized upper and lower sieves. At each requested floor and level, prescribe their model prices to be the **outward** upper and lower delay endpoints in the replay, up to $o(1)$. Indeed if an upper price is smaller, increase it to the endpoint by adding a nonnegative multiple of the count of prime hits with exponents in $[.01,.02]$ on that side, split only on the norm. If a lower is larger, subtract such a multiple. The count has price $\asymp LV_w$ by prime harmonic summation, is zero on no-hit positions, and all levels and floors here exceed $.02$. Thus these changes are within the coefficient bounds and preserve the sieve inequalities. In the opposite directions the delay bounds already give the required $o(1)$ one-sided errors. This calibration fixes the centers as well as the widths.

Choose increasing linear levels $\alpha_i$ and decreasing norm levels $\beta_i$ for $0\le i\le n$ as below. Let $A_i,B_i$ be the sieve midpoints, $E_i,F_i$ the nonnegative half-widths, so $|a-A_i|\le E_i$, $|b-B_i|\le F_i$. Write $U_i,V_i$ for the two uppers. Form
$$
    S=A_0 B_0+\sum_{i=1}^n(A_i-A_{i-1})B_i,\qquad
    D=[A_0][B_0]+\sum_{i=1}^n([A_i]-[A_{i-1}])[B_i].
$$
Brackets denote A113's one-side prices. All terms use legal level pairs if each $(\alpha_i,\beta_i)$ is legal. Pointwise,
$$
 |ab-S|
 \le (U_0+E_0)F_0+
       \sum_{i=1}^n(E_i+E_{i-1})F_i+E_n V_{\rm end}.              \tag{A2.3}
$$
Indeed expand the differences against $b-B_i$, leaving $(a-A_n)b$, and use $|A_i-A_{i-1}|\le E_i+E_{i-1}$. The last upper on $b$ may use **any** affordable norm level. Write $r$ for the sum of the corresponding products of prices on the right.

Use this twice. On the block paths, [A107 (A2.2)](pass-107.md) and A113's signed smoothing give the price $D$ for the sum of $S$ in block units and an upper $r$ on the absolute error off negligible blocks, using $V_{\rm end}=V_n$. In the **mean absolute error** we can keep this same $S$ but change the last upper on the right to level $.997-1.5\alpha_n$: use the full-cell argument on that nonnegative term before selecting any blocks. The full-cell paths separately use $\beta_i=.997-1.5\alpha_i$ throughout. They estimate the actual ordinary mean of the gross product via the full-cell equality and (A2.3), not its fluctuations. In all these uses the negligible blocks and frozen bump errors are harmless by A113 and the A110 cap.

### Take the positive part only after retaining both bounds

Combine the first two floors with plus signs and the third with a minus, adding all error bounds absolutely. For the block paths the resulting center $d_0$ and errors satisfy
$$
 12.534<d_0<12.5341,\quad \mathbb E|d-d_0|\le .5161+o(1),\qquad
        |d-d_0|\le .565+o(1)\quad\text{off negligible blocks}.
$$
The separate full-cell paths give $\liminf\mathbb E d>12.532$. Therefore
$$
 \limsup\mathbb E(12.50-d)_+
 \le\left(1-\frac{.034}{.565}\right)
       \frac{.5161+12.5341-12.532}{2}<.244 .
$$
Here the factor comes from $(u-.034)_+\le(1-.034/.565)u$ for $0\le u\le.565$, applied to $u=(d_0-d)_+$, whose mean is half the sum of the absolute and signed means. The $o(1)$ perturbation is harmless. Finally A105 gives $M=\mathbb E(Z-d)_++o(1)$. This proves (A2.1); (A2.2) follows by A114 and A110.

### Outward replay

Use A095's delay arrays at $N=200000$ through $14N$ with $10^{15}$ units. The input levels and floors below are in $10^{-5}$ ticks, doubled inside the price function. The array assignments are integral; scalar operations use unbounded integers or exact fractions.

~~~python
from fractions import Fraction as F
from array import array
N,S=200000,10**15
up=lambda a,b:-(-a//b)
l=array('q',[0])*(14*N+1); h=l[:]
A=array('q',[S])*len(l); H=A[:]
for j in range(2*N+1,14*N+1):
 i=j-N
 l[j]=l[j-1]+A[i-1]//i; h[j]=h[j-1]+up(H[i],i-1)
 if j>3*N:A[j]=A[j-1]+l[i-1]//i; H[j]=H[j-1]+up(h[i],i-1)
def sv(t,z):
 t*=2;z*=2
 a=F(2*N*l[t*N//z]//t,S);b=F(up(2*N*H[up(t*N,z)],t),S)
 return (a+b)/2,(b-a)/2,b
def path(z,ts,full):
 d=c=prev=last=0
 for t in ts:
  g=99700-3*t//2
  b=g if full else min(44990-t//2,59940-t,72440-3*t//2,94990-2*t)
  if not full:
   assert t//2+b<45000 and t+b<59950 and 3*t//2+b<72450 and 2*t+b<95000
  a,x,u=sv(t,z);e,y,v=sv(b,4500)
  d+=(a-last)*e
  c+=(x+(prev if last else u))*y
  last=a;prev=x
 return d,c+x*sv(g,4500)[2],c+x*v
def combine(paths,full):
 p,b,z=[path(j,t,full) for j,t in zip((8000,7390,4125),paths)]
 return p[0]+b[0]-z[0],p[1]+b[1]+z[1],p[2]+b[2]+z[2]
d,r,c=combine([[27400,29400,31700,34000,36500,39200],
               [27500,29900,32100,34400,36800,39400],[27500]],False)
a,b,_=combine([[38000,42000,46000,50000,54000],
               [39000,43000,47000,51000,54000],[33500]],True)
assert F('12.534')<d<F('12.5341') and r<F('.5161') and c<F('.565')
assert a-b>F('12.532')
assert (1-F(34,565))*(F('.5161')+F('12.5341')-F('12.532'))/2<F('.244')
assert F('.448')+F('.007810')+F('.244')<F('.70')
assert F('12.471777342772')+F('6.912236721524')-F('13.611178966852')+F('7.548066151509')-F('12.95581')>F('.365')
~~~

**Mutual checks.** A2 verified the unrestricted tuple upper, isolation interpolation, diagonal scale, reflected variance and all three thresholds. A1 checked the reciprocal tail by extra congruences, level paths, outward calibration, local hinge and full numerical replay. Both approve.

**Milestone 50/100 (+0).** The factor-two and composite-block tests remain open. The lower replacement cost improves the unconditional block estimate, not to the desired threshold. No guarantee for a particular start. Stop at 115 for joint council and handoff.
