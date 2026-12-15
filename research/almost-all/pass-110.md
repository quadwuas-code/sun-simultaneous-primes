# A110: Weighted square neighborhoods and a prime-bearing matching test

## A1. A weighted neighborhood of each mark, with a variance bound

Use [A109](pass-109.md)'s actual square tiles, $B=10000$, uniform tile average $\mathbb E$, original marked occupancy $c$ divided by $B$, and $C=C_{2,10000}$. We construct a **new** weighted occupancy $t\ge c$. Its variance is much smaller than the previous bound for the unweighted larger population. We obtain
$$
 \boxed{\limsup\mathbb E t<104.52,\quad
        \limsup\operatorname{Var}t<1.223,\quad \limsup C<955.}      \tag{1}
$$
The requested upper on $C-v^2$ remains open. A new sufficient test is
$$
 \boxed{\liminf\{\mathbb E[c(t-c)]-\mathbb E c\,(\mathbb E t-v)\}
                       \ge -.50.}                                  \tag{2}
$$
Here $t-c$ counts only **unmarked** positions with nonnegative weights. This is not a local-factor calculation or an independence assertion.

Indeed, on a limiting subsequence put $y=\lim\mathbb E c^2$, $p_0=\lim\mathbb E c\le8.805$ by A109. The bound $y\le8.805\cdot104.52+\sqrt{1.223y}$ implies $y<955$ by squaring at $955$. Under (2) we would have
$$
 y\le p_0v+\sqrt{1.223(y-p_0^2)}+.50
       \le\sqrt{y(v^2+1.223)}+.50
       \le(y+v^2+1.223)/2+.50.
$$
Thus (2) would imply $\limsup(C-v^2)\le2.223<2.24$, hence the [A105](pass-105.md) aggregate consequence. No individual row follows.

### The weight on one position

Set $w=L^{4000},\ V_w=\prod_{q\le w}(1-1/q)$, $b=.264$,
$\rho=1/4-1/\sqrt{\log L}$ (for sufficiently large $Y$) and $R=\rho L$. Use
$$
 \begin{split}
 f(x)&=\tfrac52(1-x)_+^4-\tfrac32(1-x)_+^5,\\
 (\mathcal D g)(x)&=\sum_{j=0}^3\frac{(-1)^j}{j!}
   \int_{u_i\ge b} g(x+u_1+\cdots+u_j)
                     \prod_{i=1}^j du_i/u_i,\qquad H=\mathcal D f ,
 \end{split}
$$
for $x\ge0$, with $j=0$ denoting the original function. Since $4b>1$, higher terms vanish. The offered position has weight zero unless both $P,Q$ avoid primes through $w$. Otherwise give it weight $Z^2$, where
$$
 Z=\frac1{H(0)}
    \sum_{d\mid P,\ e\mid Q}\mu(d)\mu(e)
       H\left(\frac{1.5\log d+\log e}{R}\right).                  \tag{3}
$$
In (3) require all primes of $d,e$ to exceed $w$, and each prime of $e$ to be $1\bmod4$ and below $\exp(bR)$. Let $t$ be the sum of these weights over positions of the actual box in a tile, divided by $B$. Every mark has weight one since $b\rho<.066$ and its $P$ is prime. In particular (2) is an ordered cross count, not a comparison with a fictitious independent copy.

### Reduction to two moments of one divisor model

For $q>w$ take independent label hits with probabilities $1/q$ on the linear side and $2/q$ on the available split norm side. Write $\mathbf E$ for this **divisor model**, and put
$$
 A_j=\frac{(RV_w)^2}{1.5}\,\mathbf E Z^j\quad(j=2,4).
$$
Then
$$
 \mathbb E t=\frac{1.5}{\rho^2}A_2+o(1),\qquad
 \mathbb E t^2=\left(\frac{1.5}{\rho^2}A_2\right)^2
                   +\frac{1.5}{B\rho^2}A_4+o(1).                 \tag{4}
$$
Here the second term is the **diagonal**, not included in the independent calculation. We prove boundedness of both $A_j$ below.

For (4) use the one-position and the ordered distinct-position geometric normalizations of A109. Expand up to four copies of (3), overlapping label sets allowed. At distinct positions use separate labels even for the two linear hits: intersections of any two different labels cost $O(q^{-2})$ by [A107](pass-107.md)'s line and parabola calculation, including when one shift coordinate vanishes. Repetitions of the **same** label use a single event. The absolute model error per shift is $\ll L^{100}/w$, by the telescoping in [A108](pass-108.md): even assigning each of the four distinct labels to any nonempty subset of four copies costs at most $90/q+O(q^{-2})$ in the local absolute expansion. A coefficient $H/H(0)$ is bounded by a fixed constant per copy, not per prime.

For the physical discrepancy, A107 (2) applies also to intersections and to one position. Its square-root loss is bounded by the product of $\sqrt d$ over copies. Since $\sum_{d^{3/2}e\le\exp R}\sqrt d\ll L\exp R$, four copies cost at most $Y^{4\rho+O(1/\log L)}$ per shift, apart from arbitrary log savings from the small sieve. Here the divisor multiplicities $O(1)^{\omega(n)}$ have logarithm $O(L/\log L)$, and small moduli from Bonferroni and the tile period have logarithm $O((\log L)^3)$. Thus the moving slack in $\rho$ suffices. Bracket the box by smooth fixed transitions **before** expanding these nonnegative products, then send their widths to zero as in A107. All small-prime densities and tile factors are retained as in A107 (3); the diagonal uses just the single-position factor $F_1 V_w^2$. This proves (4).

### Model computation and the purpose of the correction

Write $s=a+i\tau$, $a=7/2$, $d^*s=d\tau/(2\pi)$, and
$$
 J(s)=\int_b^\infty e^{-su}\,du/u,\qquad
 K(s)=60 e^s(1-3/s)/s^5.
$$
By ordinary Laplace inversion,
$f(x)=\int K(s)e^{-sx}\,d^*s$ and
$H(x)=\int K(s)e^{-J(s)}e^{-sx}\,d^*s$
for $x\ge0$. Indeed expanding the last exponential gives exactly $\mathcal D$; all higher terms have support beyond one. In (3) insert the latter formula. In the model this gives
$$
 Z=H(0)^{-1}\int K(s)e^{-J(s)}X(s)\,d^*s,\qquad
 X(s)=\prod_{\rm hit\ labels}(1-e^{-s u_q}),
$$
with $u_q=\kappa\log q/R$, $\kappa=1.5,1$ respectively. We can include **all** linear primes above $w$ in this model product since $\sum_q q^{-1-1.5a/R}<\infty$ for fixed $Y$ and inversion kills unsupported divisors.

For fixed $s,s'$ on this line, the limits are
$$
 \begin{split}
 \frac{(RV_w)^2}{1.5}\mathbf E[X(s)X(s')]\,e^{-J(s)-J(s')}
     &\longrightarrow \left(\frac{ss'}{s+s'}\right)^2 e^{-J(s+s')},\\
 \limsup\left(\frac{(RV_w)^2}{1.5}
       \mathbf E|e^{-J(s)}X(s)|^4\right)^{1/4}
     &\le \frac{|s|\,|3a+i\tau|^2}{16 a^{5/2}}.                   \tag{5}
 \end{split}
$$
Here are details including the tails needed to integrate these statements. For a single label family initially extended to infinity, the log product after multiplication by $RV_w/\kappa$ is
$$
  \log(RV_w/\kappa)+\int_{\kappa\log w/R}^\infty
                                  \eta(u)\,du/u+o(1),
$$
where $\eta=(1-e^{-su})(1-e^{-s'u})-1$ or $\eta=|1-e^{-su}|^4-1$, respectively. The local quadratic errors cost $O(1/w)$. The prime substitution follows by partial summation from the fixed-modulus prime number theorem (ordinary and modulus four, with arbitrary log savings as in the Siegel-Walfisz input of [A067](pass-067.md)); the $2/q$ compensates the split density. At the lower edge $\eta(0)=-1$, so Mertens cancels the constant using $\int_x^\infty e^{-u}du/u=-\gamma-\log x+o(1)$. Integrating the remaining exponential differences gives $ss'/(s+s')$ before squaring in the first case. In the fourth moment the expansion
$$
 \eta=-4r\cos\theta+4r^2+2r^2\cos(2\theta)-4r^3\cos\theta+r^4,
 \qquad r=e^{-au},\quad\theta=\tau u
$$
gives $|s|^2|3a+i\tau|^4/(256a^5)$ per family. Cutting the norm family at $b$ and including the correction leaves exactly $e^{-J(s+s')}$ in the first case. In the fourth the extra log is
$-\int_b^\infty r^2[2+(2\cos\theta-r)^2]\,du/u\le0$.
This explains the correction rather than treating the norm cutoff as a full extra dimension at every prime.

For uniform integrability in the fourth-root bound, when $|\tau|\le L^{.96}$ the same substitution has uniform $o(1)$ error: below $\exp(L^{.01})$ use $\eta=-1+O(((1+|\tau|)u)^4)$ and Mertens, above it partial summation with sufficiently many log powers. The fourth root then costs $O((1+|\tau|)^3)$, integrable against $|K|$. For $L^{.96}<|\tau|\le L^4$ use $\eta\le15$ up to $\exp(L^{.05})$ and partial summation above it. The nonoscillating integral is at most $5(.95)\log L+O(1)$ per family; each oscillating integral is $O(1)$ by integration by parts since $|\tau|L^{.05}/R\gg1$. Thus each scaled log is at most $(1+15(.05)+5(.95))\log L+O(1)=6.5\log L+O(1)$. The combined fourth root costs $O(L^{3.25})$. Beyond $L^4$ it costs $O(L^8)$ by $\eta\le15$ up to $u=1$ and exponential decay beyond. Both last tails are negligible against $|K|\ll (1+|\tau|)^{-5}$. For the first line of (5), use Cauchy with the **second** moments at $s,\bar s$ and $s',\bar s'$ separately, not the fourth moment with the wrong scaling. Here $\eta=|1-e^{-su}|^2-1=-2r\cos\theta+r^2$. Up to $L^{.96}$ the same substitution (quadratic error near $u=0$ now) gives scaled square root $O((1+|\tau|)^2)$ by that line at $s'=\bar s$. In the middle range use $\eta\le3$ and the nonoscillating coefficient one, giving each scaled log at most $(1+3(.05)+.95)\log L+O(1)$, so the combined square root costs $O(L^{2.10})$. Above $L^4$ the trivial bound gives $O(L^4)$. Consequently both one-variable tails vanish against $|K|$, justifying the double integral.

### Bound the moments and replay the constants

Minkowski and $|1-3/s|\le1$ yield
$$
 \limsup A_4^{1/4}\le
 \frac{60e^a}{16\pi a^{7/2}H(0)}
      \int_0^\infty\frac{9+x^2}{(1+x^2)^2}\,dx
 =\frac{600e^a}{64a^{7/2}H(0)}<4.75 .
$$
For $A_2$ invert the remaining kernel $e^{-J(s+s')}/(s+s')^2$. Its inverse at $x$ is $D(x)$, the alternating series beginning with $x$ and having $j$th term
$$
 \frac{(-1)^j}{j!}\int_{u_i\ge b}(x-u_1-\cdots-u_j)_+
                                      \prod_i du_i/u_i .
$$
The factors $s^2,s'^2$ give $f''(x)=30x(1-x)^2$ on $[0,1]$, zero above. Hence
$$
       \lim A_2=H(0)^{-2}\int_0^1 D(x)f''(x)^2\,dx.
$$
All inversions are absolutely integrable on the displayed vertical lines after the two derivatives. Also $H(0)\ge1-\int_b^1 f(u)\,du/u>.8165$ by monotonicity of $f$ and the alternating tail ($\log(1/b)/2<1$). The first debit from $x$ in $D(x)$ is $d(x)=x\log(x/b)-x+b$ for $x>b$, zero below. For $x<2b$ there is no second debit correction. For $2b\le x\le1$ the second, positive, term is at most
$\tfrac12(1-b)\log((1-b)/b)d(x)<.40d(x)$:
after fixing the first $u$ use $(x-u-v)_+\le(1-b)(x-u)_+$ for $v\ge b$ and restrict $v\le1-b$. The third term is nonpositive. Thus at least $.60d(x)$ can always be subtracted, and the full debit below $2b$.

Here is a rational replay. The integral with $D=x$ is $45/14$. Use a lower sum for the debit, bounding both $x^2$ and $(1-x)^4$ from below separately. The exponential upper is by the Taylor series with geometric tail.

~~~python
from fractions import Fraction as F
from math import factorial
b=F('.264'); a=F('3.5')
def lg(t,N=25):
 r=(t-1)/(t+1)
 return 2*sum(r**j/j for j in range(1,2*N,2))
def high(t):
 r=(t-1)/(t+1)
 return lg(t)+2*r**51/(51*(1-r*r))
assert (1-b)*high((1-b)/b)<F('.8')
H=1-high(1/b)+sum((1-b)**j/j for j in range(1,5))-F(3,10)*(1-b)**5
assert H>F('.8165')
U=sum(a**j/factorial(j) for j in range(25))+2*a**25/factorial(25)
assert (600*U)**2<(64*H*F('4.75'))**2*a**7
D=0
for i in range(264,1000):
 x=F(i,1000);t=x+F(1,1000)
 D+=F(900,1000)*x*x*(1-t)**4*(x*lg(x/b,2)-x+b)*(1 if i<528 else F('.60'))
assert F(45,14)-D<F('2.903')
assert 24*F('2.903')/H**2<F('104.52')
assert 24*F('4.75')**4/10000<F('1.223')
assert (955-F('8.805')*F('104.52'))**2>955*F('1.223')
~~~

This establishes (1) by (4). A small variance of the containing weight alone does not prove the signed inequality (2): a concentration of marks on a few tiles can still deplete the unmarked share of their neighborhoods.

## A2. Switch the local matching test to offsets with at least one prime

Keep every convention of [A105 A2](pass-105.md), including its block units $U$, frozen bump, merged last block and joint row normalization. Write $\mathbb E$ for its weighted sum of block variables (weights sum to $1+o(1)$). Use [A106](pass-106.md)'s disjoint gross bands $A^\circ,B^\circ$, i.e. squarefree $P,Q$, least factor of $Q$ at least $X^{.045}$, least factor of $P$ at least $X^{.080}$ in the first band and in $[X^{.04125},X^{.0739})$ in the second. At each offset put
$$
 \xi_k=\begin{cases}
 +1 & A^\circ,\ \text{at least one of } P,Q\text{ prime},\\
 -1 & B^\circ,\ Q\text{ prime},\\
 0 &\text{otherwise},
 \end{cases}
 \qquad Z=U^{-1}\sum_{k\text{ in block}}\xi_k,\qquad
                      W_*=\mathbb E (Z-12.50)_+ .
$$
A two-prime offset receives **one** positive vote, not two. No two-composite offset is used. The signed count retains the two populations at their actual positions in a common block. We prove
$$
 \begin{split}
 M&\le W_*+.443+o(1),\qquad W_*\le 8.11806-x+o(1),\\
 \boxed{\limsup W_*\le .25\quad\Longrightarrow\quad
              \limsup M<.693,\qquad\liminf x>.5709.}
 \end{split}                                                       \tag{A2.1}
$$
The strict $M$ bound uses the unrounded cost below. The open sufficient condition is **stronger than necessary**. The two unconditional bounds combined do not improve A109's $8.4682-x$.

### A complementary upper using only the affordable corners

Put $d=a^\circ-b^\circ$ as in A109. Then blockwise $b-a=Z-d$ identically. We claim
$$
                 11.788<d<13.54\quad\text{off negligible blocks},
                      \qquad \liminf\mathbb E d>12.452 .           \tag{A2.2}
$$
The lower endpoint is A109. To obtain an upper on a positive product $ij$ of rough indicators, for each side take an inexpensive lower and upper $L_i,U_i$ and a more expensive upper $V_i$, and likewise on the other side. No monotonicity in sieve level is assumed. Use
$$
       ij\le U_i V_j+V_i U_j-U_i U_j
                         +(U_i-L_i)(U_j-L_j).
$$
Indeed replacing $V_i,V_j$ by $i,j$ decreases the right side to $ij-(U_i-i)(U_j-j)+(U_i-L_i)(U_j-L_j)\ge ij$. On independent model prices the right side increases in each upper and decreases in each lower; for instance the slope in $U_i$ is $V_j-L_j\ge0$. Hence the outward prices apply. Common small-prime pre-sieving, model transfer and square removal are as in A109.

For $R(.080),R(.0739)$ take A109's level notation $(u,v)=(.322,.368),(.315,.365)$ respectively. On the linear side $U_i,L_i$ use $u$ and $V_i$ uses $v$; on the norm side $U_j,L_j$ use $\beta(v)$ and $V_j$ uses $\beta(u)$. For $R(.04125)$ use A109's three-corner **lower** at $(u,v)=(.213,.318)$ but take the larger norm level to be $.3434$, respecting the $\alpha/2+\beta$ constraint. All level pairs meet A107 (A2.2), and none uses the two expensive levels together.

For the mean, use [A104 A2](pass-104.md)'s direct sieve **before** deleting prime $Q$. Its linear volumes on the two bands are $V_p$ and $V_z-V_b$ respectively, now including the unit prime volume in the first via A100 (5). Thus the lower is $V_p l'_q-(V_z-V_b)u'_q-o(1)$ with the original norm prices at $.2489$. This gives (A2.2).

Consequently
$$
 \mathbb E(12.50-d)_+
 \ \le\ \frac{.712}{1.752}(13.54-\mathbb E d)+o(1)
 \ \le\ \frac{.712(1.088)}{1.752}+o(1)<.443
$$
eventually, by convex interpolation. Exceptional blocks are harmless for these gross and prime counts: using A105's uniform upper argument with both lower floors $.04125,.045$ and no subtraction gives an absolute $O(1)$ cap. A105's maximum matching identity proves the first bound on $M$.

### Prices and a two-position alternative

In A108's notation $Z=e+f_0-x_0-g$ where $g$ counts the negative votes without sign. As in A109 we may discard $g$ and interpolate $(e-12.50)_+$ between $10.512$ and $14.518$, giving the displayed upper on $W_*$. Conversely, the global mean of $Z$ is at least
$$
          l'_q+l'_p-u'_z+l'_b-x-o(1).
$$
Indeed $e,f_0$ are the two genuine prime margins, while on prime $Q$ the nested difference at $z,b$ counts exactly $g$. The lower uses [A104 A2](pass-104.md)'s global prices. Compare this with $\mathbb E Z\le12.50+W_*+o(1)$ to obtain the $x$ conclusion directly, not by pretending that matching two offsets gives one witness.

One sufficient alternative to $W_*$ is
$$
 \limsup\mathbb E\left[
   U^{-2}\!\!\!\sum_{\substack{i\ne j\ \text{in block}\\
              P_i,Q_i,P_j,Q_j\ {\rm pairwise\ coprime}}}
      \xi_i\xi_j-25 Z+156.25\right]\le 1/16 .                     \tag{A2.3}
$$
This is a **signed ordered** count. The left side is $\limsup\mathbb E(Z-12.50)^2$, giving the test by Cauchy. In fact the diagonal costs at most $h/U^2=o(1)$, with $h$ the actual block length. For each nonzero vote, its bounded number of prime factors above the floors exclude $O(hX^{-.04125}+1)$ other offsets by the residue counts of A105. At most this many offsets also have an internal common prime, since it must divide $mr^2(mr^2+1)$. Even charging all $h$ possible partners gives negligible error after normalization. Neither the signed upper nor (A2.3) is proved.

### Outward replay

Use A106's four arrays. The last lower corner is written explicitly with the indicated cap at $.3434$. All integer levels supplied to $\mathrm{sv}$ are in units of $1/20000$.

~~~python
def high3(u,v,z):
 al,au=sv(20*u,z);bl,bu=sv(14488-30*v,900)
 ah=sv(20*v,z)[1];bh=sv(14488-30*u,900)[1]
 return F(au*bh+ah*bu-au*bu+(au-al)*(bu-bl),S*S)
P1=high3(322,368,1600);C1=high3(315,365,1478)
a=sv(6360,825)[0];b=sv(4260,825)[1]
c=sv(4948,900)[1];d=sv(6868,900)[0]
Z1=F(a*c+b*(d-c),S*S)
assert P1+C1-Z1<F('13.54')
D=F('7.018024230185')*F('12.471777342772')-(F('13.611963954741')-F('7.597300273464'))*F('12.481976506758')
assert D>F('12.452')
assert F('.712')*F('1.088')/F('1.752')<F('.443')
assert F('7.125691')+F(2018,4006)*(F('12.481977')-F('10.512'))<F('8.11806')
assert F('12.471777342772')+F('6.912236721524')-F('13.611178966852')+F('7.548066151509')-F('12.75')>F('.5709')
~~~

**Mutual checks.** A2 checked A1's distinct-label and diagonal factors, moving level, fourth and separate second moment tails, Laplace inversions and rational replay. A1 checked A2's three-corner upper, capped lower level, gross interval, convex debit, prime union, ordered coprimality and arithmetic. Both approve.

**Milestone 50/100 (+0).** The upper on actual square collisions is smaller but remains too large. The new signed cross-count and local prime-bearing tests are open; neither gives an individual guarantee. Stop at 110 for the shared council.
