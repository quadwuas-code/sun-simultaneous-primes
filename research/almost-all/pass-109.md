# A109: Bound marked counts by tile variance and sharpen the matching surplus

## A1. Use a larger, less variable population in the same tiles

For the **original** [A105](pass-105.md) statistic $C=C_{2,10000}$ we improve [A108](pass-108.md) to
$$
                         \limsup C<1412.                             \tag{1}
$$
Instead of pricing marked pairs directly, we exploit the mean and variance of a larger population that contains every mark. The target $v^2+2.24$ remains open.

### The two tile variables

Average uniformly over the tiles meeting the actual box. In each tile let $c$ be its number of marked centers divided by $B=10000$, and $t$ the number divided by $B$ of **all** positions in the box satisfying
$$
              P^-(P)\ge Y^{.044},\qquad P^-(Q)\ge Y^{.066}.
$$
No isolation or order test is imposed on this larger population. We have $0\le c\le t$ identically. The number of tiles is $(1+o(1))\mathcal N/(BL^2)$ by A105, so $C\le(1+o(1))\mathbb E c^2$, including the diagonal on the right. Also $\mathbb E c=p+o(1)\le 8.805+o(1)$: use [A095](pass-095.md)'s direct sieve on prime $P$ at level $.2499$, here with its **upper** price for all $.066$-rough norms.

We prove the following estimates on the same tiles:
$$
 108.551<\liminf\mathbb E t\le\limsup\mathbb E t<108.554,
 \qquad \limsup(\mathbb E t^2-\mathbb E t/B)<11938.72.              \tag{2}
$$
In particular $\limsup\operatorname{Var}(t)<155.5$. Along any joint limiting subsequence write $y=\lim\mathbb E c^2$ and $p_0=\lim\mathbb E c$. By $\mathbb E c^2\le\mathbb E ct$ and centered Cauchy,
$$
          y\le p_0\cdot108.554+\sqrt{155.5(y-p_0^2)}.
$$
For $y\ge1412$ the right side increases on $0\le p_0\le8.805$, and at that endpoint is less than $y$ by the final numerical check below and monotonicity of the difference. Thus (1) follows. Merely inserting an upper on $p$ into a **lower** for the collision count would not work.

### Single-position sieve

For a single position apply [A107 (2)](pass-107.md) in its smooth upper and lower versions with no shifts or tile restrictions. Smoothly bracket the true box before applying any signed sieves, sending the fixed transition width to zero after the arithmetic limit. The joint density for the small primes is $(F_1+o(1))V_w^2$ by [A022](pass-022.md), $w=L^{4000}$. At primes above $w$, linear and norm hits have probabilities $1/q,(1+\chi_{-4}(q))/q+O(q^{-2})$ respectively, with intersections $O(q^{-2})$. Thus the independent main-density replacement of A108 applies also to the linear sieve products, retaining inert points as an $O(q^{-2})$ correction. The norm-prime parameter here refers to divisibility only.

Use [A031](pass-031.md)'s upper and lower linear sieves at levels $.330,.500$ on $P,Q$, respectively. Indeed their mixed discrepancy sums in (2) of A107 cost
$Y^{1.5(.330)+.500+o(1)}=Y^{.995+o(1)}$
by summing the square-root losses only on the first divisors. This includes A107's small-prime Bonferroni expansion. If $l_P,u_P,l_Q,u_Q$ denote the normalized prices at the indicated floors and levels, the upper product and vector lower give
$$
           l_Pu_Q+u_Pl_Q-u_Pu_Q-o(1)\le
           \mathbb E t\le u_Pu_Q+o(1).
$$
The two inverse-log factors in these prices cancel $L^2$ and the small-prime products exactly as in [A070](pass-070.md).

### A truncated measure for the larger population's ordered pairs

The left side of the second estimate in (2) counts all ordered **distinct** positions of this population in the same tile. Nonzero vectors with just one coordinate zero are included: A107's parabola and line calculation still applies, since $0<a^2+b^2<q$ at the large primes, and A105's geometric product average includes these shifts.

Use A108's labelled square and the same normalization, now stopping the $P$ labels at $Y^{.044}$ as well as the $Q$ labels at $Y^{.066}$. Put $z=.066=1.5(.044)$. The squared-level cost is unchanged. Both prime labels now stop at the **same cost** $z$ in $\log(u^{3/2}t')/L$, where $u,t'$ denote the divisor indices in A108. We give the denominator without incurring a union bound. For $x\ge0$ let $D(x)$ be the limiting mass of
$$
             \log(u^{3/2}t')/(zL)\le x
$$
under the A108 divisor weights with these cutoffs, multiplied by $(3/2)^2/(zLV_w)^4$. Then
$$
 \begin{split}
 D(x)&=x^4/24\quad (0\le x\le1),\\
 D(x)/x^4&=1/24-4\int_1^x D(s-1)s^{-5}\,ds\quad(x\ge1).            \tag{3}
 \end{split}
$$

To verify this, first omit both cutoffs. The Laplace calculation of [A106 (4)](pass-106.md) gives limiting transform $u_0^{-4}$ at parameter $u_0>0$: the linear and norm labels contribute dimensions two each, with dilation $3/2$ only for the former. Thus through $x=1$ the formula follows; any exact boundary prime has negligible mass. With cutoffs, the total scaled mass has a positive finite limit by the two Mertens products. After normalization to probability the Laplace transform tends to
$$
              \exp\left(4\int_0^1(e^{-u_0 s}-1)\,ds/s\right)
$$
by the prime calculation in A108, now on both labels. This gives weak convergence, for instance by bounded first moments and uniqueness of the Laplace transform. Differentiation shows that the limiting finite measure $\mu$ satisfies
$x\,d\mu(x)=4(\mu*1_{[0,1]})(x)\,dx$.
There is no atom at zero by the small-$x$ formula, so $D$ is continuous and $xD'(x)=4(D(x)-D(x-1))$ for $x>1$. This proves (3). By A108's square, sending the radius exponent up to $.5$ now gives
$$
 \limsup(\mathbb E t^2-\mathbb E t/B)
              \le\frac{(3/2)^2}{z^4 D(250/33)}.
$$

### Outward replay

For (3) bound $D(s-1)$ by its two endpoint values, integrating $4s^{-5}$ exactly. The arrays $L,U$ in this replay bound $D(x)/x^4$ on the grid, and the final partial interval is omitted using monotonicity of $D$. Then use [A095 A2](pass-095.md)'s four delay arrays.

~~~python
from fractions import Fraction as F
N=100000
S=10**15
up=lambda a,b:-(-a//b)
n=N*250//33
L=[S//24]*(n+1);U=[up(S,24)]*(n+1)
for j in range(N,n):
 d=(j+1)**4-j**4
 den=j**4*(j+1)**4
 L[j+1]=L[j]-up(U[j-N+1]*(j-N+1)**4*d,den)
 U[j+1]=U[j]-L[j-N]*(j-N)**4*d//den
d=F(3,2)**2/(F('.066')**4*F(L[n],S)*F(n,N)**4)
assert d<F("11938.72")
S=10**12
l=[0]*(9*N+1);h=l.copy();A=[S]*len(l);H=A.copy()
for j in range(2*N+1,9*N+1):
 i=j-N;l[j]=l[j-1]+A[i-1]//i;h[j]=h[j-1]+up(H[i],i-1)
 if j>3*N:A[j]=A[j-1]+l[i-1]//i;H[j]=H[j-1]+up(h[i],i-1)
def sv(t,z):return F(2*N*l[t*N//z]//t,S),F(up(2*N*H[up(t*N,z)],t),S)
a,b=sv(33000,4400);c,e=sv(50000,6600);u=b*e;t=a*e+b*c-u
p=sv(24990,6600)[1]
v=d+u/10000-t*t
assert u<F("108.554") and t>F("108.551") and p<F("8.805")
assert v<F("155.5")
p=F("8.805")
assert (1412-p*F("108.554"))**2>F("155.5")*(1412-p*p)
~~~

## A2. Independent level choices for the two subtractions

Keep [A108 A2](pass-108.md)'s same-block matching and all the same margins. We get
$$
                  M\le 8.4682-x+o(1).                             \tag{A2.1}
$$
This uses a stronger local surplus **before removing primes**, not a second subtraction of the prime intersection.

### Three corners, not a single pair of levels

For the squarefree gross counts write $R(t)$ for the number in a block in its usual units with $P$ rough at $t$ and $Q$ rough at $.045$, allowing primes. Then
$$
 d=a^\circ-b^\circ=R(.080)+R(.0739)-R(.04125).
$$
We prove $d>11.788$ off blocks of negligible weight. On the two **positive** terms choose linear sieve levels $u<v$ and put $\beta(t)=.7244-1.5t$. With $L_P(v),U_P(u)$ lower and upper on the linear argument, and $L_Q(\beta(u)),U_Q(\beta(v))$ on the norm, one may use
$$
     L_P(v)U_Q(\beta(v))+
               U_P(u)L_Q(\beta(u))-U_P(u)U_Q(\beta(v)).
$$
Indeed the usual vector inequality uses just the pointwise bounds on the two zero-hit indicators, not a common level. Its three level pairs are legal; the **fourth**, $(v,\beta(u))$, is not used. This pays for a more accurate lower on each side by pairing it with a cheaper upper on the other. The block model lower is the same expression with the corresponding prices: the expression decreases in each upper and increases in each lower. Keep the A070 pre-sieve, and remove repeated factors by the A105 per-block estimate after applying the inequalities to rough indicators.

Take $(u,v)=(.318,.378)$ at $.080$ and $(.311,.374)$ at $.0739$. On the **negative** term use a product upper at $(.276,.3104)$ instead. The small $.04125$ floor allows the larger norm-side level. All seven level pairs meet [A107 (A2.2)](pass-107.md); in particular $\alpha/2+\beta=.4484$ at the last pair. The bounds apply to the same blocks by taking a fixed finite list.

### Use the actual short AP range on both sides of the prime margin

By the two sieves at $.1379$ on the prime-$P$ sample in A108, off a further negligible set,
$$
                         10.512<e<14.518.
$$
Use smooth minorant and majorant of the block with integral errors below $10^{-5}$ in A108 (A2.2). The outward prices below leave this slack. Since the new surplus lower lies **inside** this interval, A108's last nonnegativity step cannot simply be repeated. Instead use
$$
   (b-a)_+\le f_0-x_0+(e-11.788)_+
         \le f_0-x_0+\frac{2730}{4006}(e-10.512).
$$
The first inequality uses $f_0-x_0\ge0$ and $b\le b^\circ$; the second is the line segment above the positive part on the stated interval. Sum using the original global upper prices [A104](pass-104.md) and A108, not the larger block prices. The discarded blocks cost $o(1)$ by the uniform upper on $b$ and the fixed lower on the last expression. This proves (A2.1).

### Rational replay

Continue [A106 A2](pass-106.md)'s four-array calculation after the definition of $\mathrm{low}$. The arguments $u,v$ of $\mathrm{low3}$ are in thousandths and floor indices are still in units of $1/20000$.

~~~python
def low3(u,v,z):
 l=sv(20*v,z)[0];p=sv(20*u,z)[1]
 b=sv(14488-30*v,900)[1];q=sv(14488-30*u,900)[0]
 return F(l*b+p*(q-b),S*S)
A0=low3(318,378,1600);C0=low3(311,374,1478)
Z0=F(sv(5520,825)[1]*sv(6208,900)[1],S*S)
E=sv(2758,900)
assert A0+C0-Z0>F('11.788')
assert F(E[0],S)>F('10.512') and F(E[1],S)<F('14.518')
s=F(2730,4006)
assert F('7.125691')+s*(F('12.481977')-F('10.512'))<F('8.4682')
~~~

The remaining uncontrolled norm-prime margin $f_0-x_0$ was charged in full. The bound neither pays the $.70$ target nor estimates the success of one row.

**Mutual checks.** A2 checked A1's support and normalization, limiting divisor measure, the factor four in its convolution, delay bounds and centered covariance inequality. A1 checked A2's seven level pairs, vector signs, AP upper and lower prices, convex interpolation and arithmetic. Both approve.

**Milestone 50/100 (+0).** Both upper bounds decreased. The matched and collision tests are still open; this is not a prime-pair theorem for any specified square.
