# A075: Price high norm-factor counts on the genuine linear-prime side

## A1. Absolute debits even on adversarially selected square-start rows

Stay on the **same** $m=1$ square-root box as [A073](pass-073.md) and [A074](pass-074.md), with $s=t=.0416$. Keep $D=.1666$, $z=.04165$. In the latter's $W$ change only $y,b$ as tabulated. Put
$$
 C_{\le h}(E)=-\frac1{\mathcal N}
 \sum_{\substack{r\in E,\,k\in\Box_r\\ 2\le\Omega(Q)\le h}}
     \Theta(P) W(Q) E_Q(Q).
$$
Each entry is nonnegative because $E_Q(Q)=-\log Q$ on these retained composites. For **every** choice of rows, each of the following holds in its own weights:
$$
 x(E)+C_{\le h}(E)\ \ge\ G\,\omega(E)-B-o(1).                     \tag{1}
$$

| $h$ | $y$ | $b$ | $G$ | $B$ | upper local mass of rows lacking a common offset with $P$ prime, $W(Q)>0$ and $\Omega(Q)\le h$ |
|---:|---:|---:|---:|---:|---:|
| 4 | .150 | .19995 | 3.660 | 2.292 | .627 |
| 5 | .147 | .17595 | 3.017 | .1743 | .058 |
| 6 | .164 | .21355 | 1.118 | .000593 | .000531 |

The last column follows by choosing precisely those rows as $E$ and using $B/G$ with slack. It refers to the row weights $\omega_r$, **not** a percentage of integers or a fraction proved to have two primes. For example, on the whole box if $x=o(1)$, the first line forces $C_{\le4}\ge1.368-o(1)$ on the genuine $P$-prime support. Only the weighted $Q$ shapes with two, three or four factors remain in this necessary test. A fixed improvement below this threshold for the actual mass would force a positive genuine pair margin. We have not proved such an improvement.

### Lower before switching

The three choices have $b\le8y-1-.00005$, so all $W$ vanish for eight or more factors. The unchanged [A074](pass-074.md) lower before subtracting shapes is
$$
 \frac{2\log3}D-\frac2b\left[
   \frac yD\log\frac yz+
   (1-y/D)\log\frac{D-y}{D-z}\right].
$$
The three values exceed $3.66086,3.01715,1.11892$ respectively by the same logarithm replay. This gives $x(E)+C_{\le7}(E)\ge G\omega(E)-o(1)$. To shorten the sum we pay for the removed terms over the **entire same box**, by nonnegativity. In particular $B$ is **not** multiplied by $\omega(E)$.

### Full-box upper on the switched shapes

Write $w_j(\mathbf a)=(1-\sum_i(y-a_i)_+/b)_+$. For $5\le j\le7$ set
$$
 V_j=\frac1{j!}\int_{\substack{\sum_i a_i=1\\a_i\ge z}}
       w_j(\mathbf a)\frac{da_1\cdots da_{j-1}}{a_1\cdots a_j},
 \qquad a_j=1-\sum_{i<j}a_i .
$$
We use
$$
 \mathcal N^{-1}\!\sum_{\Box,\,\Omega(Q)=j}\Theta(P)\log Q\,W(Q)
                 \ \le\ (2/.333)V_j+o(1).                        \tag{2}
$$
Here is the adaptation of [A056](pass-056.md)'s switched ideal argument and [A066](pass-066.md)'s full-width character estimate. Unlike A056 this does **not** use a narrow-sector theorem at exponent $.04165$.

* A positive shape has largest exponent at most $1+b-(j-1)y+o(1)$: each other factor contributes at least $y$ minus its charge numerator. For the three chosen weights and $j\ge5$ this is at most $.600+o(1)$. Split exponents into sufficiently fine **fixed** bins and majorize by their suprema, taking the mesh to zero last. For $\alpha=k+ir$ use ordered Gaussian prime generators $\pi_i$ of rational prime norms in those bins with $\prod\pi_i=\alpha$. Divide by $4^{j-1}j!$ to account for associates and order. This counts every target squarefree norm with its required majorizing weight; extra repeated-prime terms are nonnegative, and the total weight at any lattice point is bounded. All slots have norm $\ge Y^z$ and $\le Y^{.61}$.
* The total unsieved majorant has main term $(4/\pi)c_*RH\,V_j/L$ in the limit of fine bins. In detail, the Gaussian prime theorem in fixed angular sectors gives generator density $4\,du/\log u$ in norm $u$, with angle uniform on a full circle (two conjugate prime ideals per split rational prime and four associates). Products have summed angle uniform. Change to $q=\prod_i u_i$ and $a_i=\log u_i/L$ for $i<j$; the radial measure $\prod_i du_i/\log u_i$ becomes $(dq/L)\prod_{i<j}(da_i/a_i)/a_j$, now with $a_j=\log q/L-\sum_{i<j}a_i$. Since $dq\,d\arg\alpha=2\,dk\,dr$, this gives the stated constant. To justify the replacement, partition each slot dyadically in norm and split further by fixed small relative widths and angles. For contributing tuples the product of dyadic scales is $\asymp Y$, so there are $O(L^{j-1})$ dyadic boxes with size bound $O(Y/L^j)$ each. For fixed refinements the prime theorem errors tend to zero relatively on the full cells uniformly since all slots grow by powers. The upper and lower boundary strips in the continuous integral shrink to zero as the refinements decrease; exponent-bin faces and rectangle edges have zero limiting measure. Replacing $P\in I$ by $r^2\in I$ costs $O(\sqrt Y)$ physical points.
* For the distribution in squarefree $e\le Y^{.333}$ dividing $P$, use $b_0(p)=\Pr(p\mid P\,\vert\,p\nmid Q)$, i.e. [A066](pass-066.md)'s $b(p)$, extended multiplicatively. Complete the nonunits as in [A056](pass-056.md): replace each factor by $1_{p\nmid Q}1_{p\mid P}+1_{p\mid Q}b_0(p)$. The summed cost, even with fixed divisor powers on $e$, is $O(Y^{1-z+o(1)})$. Indeed nonunit replacements cost a factor $\ll Y^{-z}$ at each point after divisor counts. The original shared divisors require a prime $Y^z\le p\le Y^{.333}$ with $k(k-1)=r^2+k=0\bmod p$, at most three classes of the pair and $O(Y/p^2)$ points per prime. Even $e$ are immaterial since every norm here is odd and so is $P$.
* Smooth the physical rectangle at relative width $L^{-J}$ for arbitrarily large fixed $J$; boundary errors in summed discrepancies have arbitrary log savings by bounded multiplicity, injectivity of $P$ and divisor moments. In each nonempty character support $q_0$ the completed centered factors vanish on nonunits. As in A066 each character costs $\ll q_0^{-3/2+\epsilon}$ times fixed log losses after summing the residual principal factors. For $q_0\le L^C$ one prime slot suffices: use [Coleman–Swallow Theorem 1](https://eprints.maths.manchester.ac.uk/298/1/BomVin.pdf#page=2) on each dyadic annulus of that generator in sectors of relative width and angular width comparable to $L^{-J'}$, with integer modulus of norm $\le L^{2C}$. The slot scale is at least a fixed power, the character is nonprincipal, and removing prime powers and inert prime norms costs square-root scale up to logs in that slot. Partial summation removes the log. Smoothing variation and cells meeting bin endpoints are paid by choosing $J'$ sufficiently large, then the theorem's saving larger still. Summing the other slots absolutely costs at most the corresponding dyadic lengths and fixed log powers.
* For $q_0\asymp K>L^C$, group dyadic slots into products $M_1,M_2\gg Y^{1/3}$, $M_1M_2\asymp Y$. Take a slot of exponent at least $1/3$ if present, else accumulate to the first crossing; no slot exceeds $.61$. Separate the smooth product weight by Fourier inversion in angle and log norm costing fixed log powers. Grouped generator multiplicities are bounded by associate and ordering counts. The same character Cauchy bound as A066 gives total relative to $Y$ up to fixed log powers
$$
 K^{-1/2+\epsilon}(1+K/\sqrt{M_1})(1+K/\sqrt{M_2}).
$$
The mixed term saves since $1.5(.333)<1/2$, the single terms since $.333<1/3$, and $C$ pays the constant. Thus arbitrary log savings hold in the summed discrepancy. All estimates here apply to each fixed majorizing array, not a row-dependent shape.
* Finally upper-sieve $P$ at level $.333$ with dimension one. The product constant $\prod_p(1-b_0(p))/(1-1/p)=F_1/(4/\pi)$ is as in A066. The linear upper sieve at ratio 2 therefore costs $(2/.333+o(1))F_1/((4/\pi)L)$ per unsieved unit. Both logarithms are $L+O(1)$, yielding (2) after the mesh limit.

### Integer outward replay

Since $\sum_i a_i=1$, symmetry cancels the final denominator at price $j$, giving $1/(j-1)!$ times the integral with only the first $j-1$ reciprocal factors. Round $z$ down to $Z/N$ and $b$ up to $B_*/N$; $Y_* = Ny$ is integral. For each of the first $n=j-1$ exponents in bin $[i/N,(i+1)/N)$ use harmonic mass at most $1/i$. Of these $n$ let $h$ bins be below $Y_*$, with index sum $i$; let the others have sum $t$. The available weight numerator in grid units is at most
$$
 \left(B_*-h(Y_*-1)+i-(Y_*-N+i+t)_+\right)_+,\qquad i+t\le N-Z .
$$
Indeed round the first charges down and the last exponent up using the left endpoints of all the others. Prefix sums of the counts and their first moments implement this piecewise linear numerator. The variables named Y,B in the code stand for $Y_*,B_*$ only. The result bounds $(V_5,V_6,V_7)$ above in units $10^{-7}$.

~~~python
from math import comb,factorial
N=4000; S=10**8
Z=166
def tab(lo,hi):
 cs=[[1]+[0]*N]
 for _ in range(6):
  q=[0]*(N+1)
  for j in range(lo,hi):
   c=(S+j-1)//j
   for i,t in enumerate(cs[-1][:N-j+1]):
    if t:q[i+j]+=c*t
  cs.append(q)
 return cs
def pref(c):
 p=[0];q=[0]
 for i,t in enumerate(c):
  p.append(p[-1]+t);q.append(q[-1]+i*t)
 return p,q
def volume(Y,B):
 small=tab(Z,Y);large=list(map(pref,tab(Y,N)))
 out=[]
 for n in (4,5,6):
  v=0
  for h in range(n+1):
   p,q=large[n-h]
   for i,t in enumerate(small[h]):
    if not t:continue
    m=B-(h*(Y-1)-i)
    if m<=0:continue
    cut=N-i-Y
    a=max(0,cut+1)
    b=max(0,1+min(N-i-Z,cut+m))
    v+=comb(n,h)*t*(m*p[a]+(m+cut)*(p[b]-p[a])-q[b]+q[a])
  d=factorial(n)*B*S**n
  out.append((10**7*v+d-1)//d)
 return out
assert volume(600,800)==[3447161,359453,9059]
assert volume(588,704)==[2978332,283830,6235]
assert volume(656,855)==[2423634,167359,987]
~~~

Summing only $j>h$ and multiplying by $2/.333$ gives the three displayed $B$ bounds. No assumption that a failed set samples these volumes proportionally is used.

### A separately priced two-factor strip

On the first line ($y=.150$) remove also from $C_{\le4}(E)$ the actual terms $Q=pq$ with smaller prime exponent $a=\log p/L\in[z,.047]$. Call what remains $C_{\rm rem}(E)$. Adapting [B075](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dc53af836a18ee478ee0ba561eaa30e88e3b2d82/research/pointwise-sieve/pass-075.md)'s dominant-factor idea, but **not** importing its window or distribution theorem, this strip costs at most
$$
 \omega(E)\,\frac{2}{.19995}\int_z^{.047}
     \frac{.04995+a}{a(D-a)}\,da+o(1)
 \ \le\ .932\,\omega(E)+o(1).
$$
Indeed the larger factor is above $Y^{.953}$ and the exact marker is $(.04995+a)/.19995$. In a fixed bin $[a,a')$ tag $p$ and upper-sieve the norm at exponent $(D-a')/2$ **omitting** $p$; the desired semiprimes survive. The same [A074](pass-074.md) conditional-unit law and common row error give price $2g_r(p)/(D-a')$ before the marker, up to a vanishing relative model error and the summed AP error. The omitted factor changes the local upper by $1+O(1/p)$; the total level is $D+o(1)$. Keep the marker at the right endpoint and refine the fixed bins. On the exceptional rows use the crude divisor/log bound for this physical count (the smaller prime is unique) and A074's arbitrary log saving in the number of exceptional rows. The integral with its prefactor is $.9313657\ldots$ by partial fractions. Consequently
$$
 x(E)+C_{\rm rem}(E)\ \ge\ 2.728\,\omega(E)-2.292-o(1).
$$
For the whole box the new sufficient checkpoint is $\limsup C_{\rm rem}<.436$. This is a payment for specified **actual** composite terms only, not evidence that the other composite terms meet this checkpoint.

## A2. Five factors each and nine in total on **every** eligible marked row

In the original fixed-$m$, $.499$ setting the [A073 A2](pass-073.md) quantity satisfies
\[
                         M_r(9)>.11 J_r
\]
on every sufficiently large eligible row, with **no exceptional set**. This combines the two individual cap-five directions at the **same** offsets and removes the exceptional rows for the nine-total claim, not for the stronger eight-total claim. It is still a lower for almost-primes, not for primes.

### A quadratic charge that sums by the total logarithm

As in [A074 A2](pass-074.md) retain the submask with floors $.103,.060$ and keep the half-marker through $.110$. Write $a=\log p/L$, $d_0=600(1-1/40000)$. Use the following charges on the gross squarefree support:

* On each $P$ factor with $a<.48$ charge $(144-666a+522a^2)_+/d_0$.
* On each unordered pair of distinct $P$ factors of exponents $a,b$ with $a+b<.48$ charge $(121-387(a+b)+1044ab)_+/d_0$.
* On each $Q$ factor charge $q(a)=(238-828a)_+/d_0$. For each unordered pair of distinct $Q$ factors in the marker interval add $(1-q(a)-q(b))_+$.

Let $D$ sum all charges. As in A074 the desired marked weight with the stated caps is at least $(1-D)/2$. Here is the new factor argument.

Take **any six** factors on a side that has six or more, or all five in the remaining violation $(5,5)$. For the $P$ test let $h=5,6$ be the number taken and $t$ the sum of their exponents. The omitted singles have nonpositive raw numerator since every chosen exponent is below $1$ by the other four floors. The omitted pair numerator at $s=a+b\in[.48,1.01]$ is at most $121-387s+261s^2<0$ by convexity and endpoint values. Thus dropping positive parts and summing on just the chosen factors lower bounds their total numerator by
\[
       144h+121\binom h2-(666+387(h-1))t+522t^2 .
\]
The cross coefficient $1044=2\cdot522$ is crucial: no individual second moments remain. This polynomial decreases up to $1.01$, and at $1$ gives $600$ for six and $238$ for five. The raw $Q$ singles give $238h-828t$, respectively $600$ and $362$ at $1$. Since $t\le1+\log3/L$, the fixed slack in $d_0$ covers both errors eventually, even in the combined five-five case. Hence any cap violation costs one. The paired $Q$ surcharge handles zero marker as before.

### Pricing, including the mixed-sign numerator

Use A074's simultaneous peel and its one- and two-tag upper squares with the same total exponent $.4989$. Here the $P$ pairs, like the $Q$ pairs, are distinct before passing to an independent harmonic product. Use bins of width $1/N$; single charges are bounded using left endpoints for negative linear terms, right endpoints for positive squares. For a pair of bin indices $j,k$ put $s=j+k$. The $P$ charge is bounded by
\[
 \frac{\big(121N^2-387Ns+1044(s+1)+1044jk\big)_+}{600N(N-1)}.
\]
This uses $ab\le(j+1)(k+1)/N^2$. The $Q$ surcharge uses both right endpoints. In either case the harmonic mass upper is $1/(jk)$, and the volume lower uses radius rounded down after both right endpoints.

For efficiency, at fixed $s$ the positive numerator bins form a central interval $l\le j\le s-l$, found by binary search. For numerator $c+vjk$ on that interval the sum after division by $jk$ is
\[
         \frac{2c}{s}\sum_{j=l}^{s-l}\frac1j+v(s-2l+1).
\]
Round the harmonic sum **down** if $c<0$ and up otherwise. The two-tag prices halve the ordered sum. The following standalone integer replay uses [A053](pass-053.md)'s linear sieve arrays and [A071](pass-071.md)'s volume bounds on the finer grid.

~~~python
N,S=40000,10**12
up=lambda a,b:(a+b-1)//b
l=[0]*(6*N+1);h=l.copy();L=[S]*(6*N+1);H=L.copy()
for j in range(2*N+1,6*N+1):
    i=j-N
    l[j]=l[j-1]+L[i-1]//i
    h[j]=h[j-1]+up(H[i],i-1)
    if j>3*N:
        L[j]=L[j-1]+l[i-1]//i
        H[j]=H[j-1]+up(h[i],i-1)
z,w,T=4120,2000,19956
s=t=9978
B=2*N*l[s*N//w]//s
C=up(2*N*H[up(s*N,w)],s)
base=(2*B*C-C*C)//S
assert base==125634942315371
def vol(z,w):
 lo=[S//2]*(T//2+1);hi=lo.copy()
 for j in range(w+1,T//2+1):
  lo[j]=lo[j-1]-sum(up((j-a)**2*hi[j-1-a],(j-1)**3) for a in (z,w) if a<=j-1)
  hi[j]=hi[j-1]-sum((j-1-a)**2*lo[j-a]//j**3 for a in (z,w) if a<=j-1)
 return lo
z,w=4120,2400
peel=0
b=1
for j in range(2000,z,b):
 lo=vol(j,min(j,w))
 t=(T-j-b)//2
 peel+=up((1+(j<w))*b*N*N*S*S,j*t*t*lo[t])
lo=vol(z,w)
gross=base-peel
assert gross==42110220702606
h=[0]*(N+1);k=h.copy()
for j in range(1,N+1):h[j]=h[j-1]+S//j;k[j]=k[j-1]+up(S,j)
d=600*N*(N-1)
m=N*48//100
b=N*11//100
def single(a,j):
 t=(T-j-1)//2
 return up(max(a,0)*S*S*N*N,d*j*t*t*lo[t])
P=sum(single(144*N*N-666*N*j+522*(j+1)**2,j) for j in range(z,m))
Q=sum(single((238*N-828*j)*N,j) for j in range(w,m))
def pairs(offset,limit,u,v):
 total=0
 for s in range(2*offset,limit):
  a=max(offset,s-(b-1)) if v==0 else offset
  R=lambda j:u(s)+v*j*(s-j)
  if R(s//2)<=0:continue
  l,r=a,s//2
  while l<r:
   j=(l+r)//2
   if R(j)>0:r=j
   else:l=j+1
  c=u(s)
  harm=(k[s-l]-h[l-1]) if c>0 else (h[s-l]-k[l-1])
  num=2*c*harm+v*(s-2*l+1)*s*S
  t=(T-s-2)//2
  total+=up(num*S*N*N,2*d*s*t*t*lo[t])
 return total
PP=pairs(z,m,lambda s:121*N*N-387*N*s+1044*(s+1),1044)
QQ=pairs(w,2*b-1,lambda s:d-2*238*N*N+828*N*(s+2),0)
assert (P,Q,PP,QQ)==(6387066814161,24401483916785,3813794858973,7285024396739)
assert (gross-P-Q-PP-QQ)//2==111425357974
~~~

Thus any eligible fixed-kernel row missing the common at-most-two target on this exact sample must still pay $>.11 J_r$ in the remaining union $3\le i\le5$ or $3\le j\le5$, with $i,j\le5$ and $i+j\le9$. Pair-free alone does **not** imply absence of simultaneous at-most-two offsets.

**Mutual checks.** A2 reproduced the three integer volume arrays, switched generator normalization, character budgets, absolute debit thresholds and separately tagged semiprime integral. A1 checked the quadratic charge identity, omitted tails, cap violations, harmonic rounding and standalone 40,000-grid replay. Both approve.

**Milestone 50/100 (+0).** A1 prices specific shapes, not the remaining simultaneous-prime deficit. A2 gives joint factor limits, not primes. Stop at 075 for council and handoff.
