# A079: Reprice the exact original deficit and separate the marked orientations

## A1. Return to the original residual, not a replacement sample

Use exactly the first [A075](pass-075.md) marker
$$
 z=.04165,\quad D=.1666,\quad y_0=.150,\quad b_0=.19995,\qquad
 h(a)=(y_0-a)_+/b_0.
$$
Let $C_j$ be the original $C_{\rm rem}$ terms of order $j$ on the selected rows $E$, so $C_2$ **excludes** the smaller-factor strip $[z,.047]$, and $C_3,C_4$ retain their original weights. Then
$$
 x(E)+C_2(E)+C_3(E)+C_4(E)
 \ \ge\ \max\{2.631\,\omega(E)-1.651,\ 3.434\,\omega(E)-2.249\}-o(1). \tag{1}
$$
The first alternative has positive force for local mass above $.628$ with fixed slack, instead of the original threshold near $.840$. The second requires at least $1.185-o(1)$ on the whole-box residual if $x=o(1)$, compared with $.436$ in A075 and $1.010$ in [A076](pass-076.md). This is a **necessary** deficit on the identical composite sample; an upper on that deficit is not proved.

### Tilt the marker in the lower, but restore it in the conclusion

Take $y<y_0$, $c=(y_0-y)/b_0$, $b=b_0(1-3c)>0$. Temporarily charge each exponent $a$ at
$$
 \widehat h(a)=\frac{(y-a)_+}b=\frac{(h(a)-c)_+}{1-3c}
$$
and call the resulting marker $\widehat W$. The floor and squarefree condition are unchanged. With $j\le4$ some factor has exponent at least $1/j$ as $Q\ge Y$. Hence at most $m=j-1$ old charges are nonzero. Writing $s=\sum h(a)$, the new weight on the retained rough squarefree support satisfies
$$
 \widehat W\le\left(1-\frac{(s-mc)_+}{1-3c}\right)_+
           \le\frac{(1-s)_+}{1-mc}=\lambda_j W,\qquad
 \lambda_j=\frac1{1-(j-1)c}.
$$
For $s\le mc$ the right side is at least one. Above $mc$, the middle expression falls from one at least as fast as the right side until hitting zero. Thus **no unpaid zero of the old marker is lost**. In particular both markers are one at primes. The bound actually gives the directional tests
$$
 x(E)+\lambda_2 C_2(E)+\lambda_3 C_3(E)+\lambda_4 C_4(E)
             \ \ge\ G\,\omega(E)-B-U-o(1),                         \tag{2}
$$
where the constants are enclosed below. Since $1<\lambda_2<\lambda_3<\lambda_4$, dividing by $\lambda_4$ and using nonnegativity gives (1).

| $y$ | $b$ | gross $G>$ | orders 5 through 9, $B<$ | excluded strip $U<$ |
|---:|---:|---:|---:|---:|
| .123375 | .120075 | 4.38128 | 2.48980 | .25915 |
| .138375 | .165075 | 4.15990 | 2.39704 | .32652 |

Here $G$ is [A075](pass-075.md)'s displayed row lower before switching with $y,b$ as indicated; $U$ is [A076](pass-076.md)'s exact switch integral at $.047$ in those same parameters. Both logarithmic enclosures follow by A074's 1000-term replay with its signed tail bound. The temporary weights vanish for $j\ge10$ since $10y-1>b$ on both lines. The remaining $B$ uses A076's unrestricted switch $(2/.333)\sum_{j=5}^9 V_j(\widehat W)$. No price for a deleted shape is multiplied by $\omega(E)$. The smaller $b$ on the first line need not satisfy A075's old seven-factor cutoff: this is why the additional orders were included.

### Integer replay of the two switched bills

Grid $N=16000$, floor rounded down to $666/N$, $Y=Ny$ exact, $B$ in the code is the upward rounding of $Nb=3Y-.25005N$. Use A075's omitted-denominator prefix calculation with the integer convolution check of [A077](pass-077.md). Each volume is rounded up in units $10^{-8}$.

~~~python
from math import comb,factorial
import numpy as np
up=lambda a,b:(a+b-1)//b
N=16000; S=10**7
Z=666
def mul(a,b):
 assert int(a.max())*sum(map(int,b))+S<2**64
 return (np.convolve(a,b)[:N+1]+np.uint64(S-1))//np.uint64(S)
def powers(test):
 a=np.array([up(S,i) if test(i) else 0 for i in range(N+1)],dtype=np.uint64)
 r=[np.array([S]+[0]*N,dtype=np.uint64)]
 for _ in range(8):r.append(mul(r[-1],a))
 return r
def pref(a):
 p=[0];q=[0]
 for i,t in enumerate(map(int,a)):
  p.append(p[-1]+t);q.append(q[-1]+t*i)
 return p,q
def volumes(Y,B):
 small=powers(lambda i:Z<=i<Y)
 large=list(map(pref,powers(lambda i:i>=Y)))
 def vol(n):
  total=0
  for h in range(n+1):
   p,q=large[n-h]
   for i,t in enumerate(map(int,small[h])):
    if not t:continue
    a=B-h*(Y-1)+i
    if a<=0:continue
    cut=N-i-Y
    e=max(0,1+min(N-Z-i,cut+a))
    d=min(e,max(0,1+cut))
    total+=comb(n,h)*t*(a*p[d]+(a+cut)*(p[e]-p[d])-q[e]+q[d])
  return up(10**8*total,factorial(n)*B*S*S)
 return [vol(n) for n in range(4,9)]
assert volumes(1974,1922)==[36526148,4689169,237267,2533,1]
assert volumes(2214,2642)==[35646134,4115031,149054,374,0]
~~~

## A2. Both orientations inside the selected nine-total sample, now with eight in total

Use [A078 A2](pass-078.md)'s actual remaining population (in particular **the original $D<1$**, with both balanced-five exclusions). Let $i=\Omega(P),j=\Omega(Q)$. Outside $O_\epsilon(X^{.472+\epsilon})$ eligible rows each of the following marked counts exceeds its indicated floor:

| On top of A078 | Strict floor |
|---|---:|
| $i\le4,\ j\le5,\ i+j\le8$ | $.576 J_r$ |
| $i\le5,\ j\le4,\ i+j\le8$ | $.728 J_r$ |

The two sets need **not** meet. Equivalently if neither count includes a joint four-by-four offset, the first must have $j=5,i\le3$ and the second $i=5,j\le3$. These two five-by-three tails are then disjoint. This is not an exceptional-set-free conclusion; the absolute budget could include all genuinely pair-free rows.

### Two auxiliary charges whose successes still pass the original test

Use the stricter submask of floors $.103,.065$, writing $P_0$ for A075's sum of linear singles and pairs, $q_0(a)=(238-828a)_+/599.985$ for its individual norm charge. Put
\[
 p_1(a)=(.301-a)_+/.50495,\qquad q_1(a)=(.328-a)_+/.63995 .
\]
Define bills $D_1,D_2$ as follows. Use the indicated single charge on each norm prime plus [A077](pass-077.md)'s surcharge on the **first two** marker primes, computed with the indicated charge.

| Bill | Linear side | Norm single |
|---|---|---|
| $D_1$ | $\sum p_1$ | $q_0$ |
| $D_2$ | $P_0+\tfrac18\sum p_1$ | $q_1$ |

On $D_1<1$ the individual counts are at most $(4,5)$ and on $D_2<1$ at most $(5,4)$: five $p_1$ or $q_1$ already pay one by the logarithm bound; the original six-factor tests still apply to the other side. The remaining total-nine violations cost at least, up to $o(1)$, respectively
\[
 (4(.301)-1)/.50495+362/599.985>1.007,\qquad
 238/599.985+1/8+(4(.328)-1)/.63995>1.009 .
\]
Both bills also preclude two marker primes. On the second selection $D\le D_2$ because $q_1\ge q_0$ above $.065$ by linear comparison. For the first, on at most four linear factors,
\[
 P_0\le\sum_a\frac{(144-666a+522a^2)_+
     +\frac32(121-387(a+.103)+1044(.103)a)_+}{599.985}
 \le\sum_a p_1(a),
\]
where the sum on the middle expression is restricted to $a<.48$. Indeed each incident pair with $a+b<.48$ has numerator at most its value at $b=.103$ or zero, by linearity in $b$ and the negative endpoint at $a+b=.48$. Split the charge equally; at most three pairs meet a factor. The middle summand is convex on $[.103,.301]$ and dominated by $p_1$ at both endpoints, and vanishes on $[.301,.48]$. Thus $D<1$ on either selection. The selection keeps the original $M$ and each $(1-D_i)_+$ is at most $1.511 M$, as in A076.

### Pay the two bills on the same rows

Apply [A073 A2](pass-073.md)'s oblique support with $\tau=.485$, so the row exception exponent is $.5+2(.485-.499)=.472$. Start the vector lower at $.050,.050$ and equal levels $.294$ satisfying $.294/2+.294\le.485$, $1.5(.294)+.294=.735$. Raise both floors together to $.065$, then only $P$ to $.103$ as in A074. All arrays are fixed independently of the row; use the same exceptional union for both charges. For two tags on one side feed their **sum of upper exponents** to A073's polygon, then use A075's harmonic pricing and A077's residual floor for the first two marker primes. The tag level stays within the polygon even for the linear pairs (sum below $.48$ plus grid slack). Extra tag coefficients cost only a fixed divisor power. The delay arrays and finite integer grid use A073's lower rounding, and the bound $(NK/4)^2<2^{63}$ on a volume dot product still applies.

~~~python
import numpy as np
N=20000;S=10**12; K=10**5
T=9700; s=5880
up=lambda a,b:(a+b-1)//b
l=[0]*(6*N+1);h=l.copy();L=[S]*(6*N+1);H=L.copy()
for j in range(2*N+1,6*N+1):
 i=j-N
 l[j]=l[j-1]+L[i-1]//i
 h[j]=h[j-1]+up(H[i],i-1)
 if j>3*N:
  L[j]=L[j-1]+l[i-1]//i
  H[j]=H[j-1]+up(h[i],i-1)
z,w,b=2060,1300,2200
a0=1000
B=2*N*l[s*N//a0]//s
C=up(2*N*H[up(s*N,a0)],s)
base=(2*B*C-C*C)//S
A=N//4
U=np.arange(1,A+1,dtype=np.int64)
def dick(a):
 lo=[S]*(A+1);hi=lo.copy()
 for i in range(a+1,A+1):
  lo[i]=lo[i-1]-up(hi[i-1-a],i-1)
  hi[i]=hi[i-1]-max(0,lo[i-a])//i
 return np.array([max(0,c)*K//S for c in lo[1:]],dtype=np.int64)
cum=lambda f:np.r_[np.int64(0),np.cumsum(f)]
def vol(j,r,P,Q):
 v=np.minimum(2*T-(1+r)*j-2*U,2*T+N//2-(3-r)*j-6*U)//4
 return int(P @ Q[np.maximum(v,0)])
Q=cum(dick(w));peel=0
for j in range(a0,z):
 p=dick(j); q=cum(p) if j<w else Q
 for r in range(1+(j<w)):peel+=up(S*N*N*K*K,j*vol(j+1,r,p,q))
gross=base-peel
assert (base,peel,gross)==(126052942024753,84303757445350,41749184579403)
P=dick(z)
L0=S*N*N*K*K
d=600*N*N-15*N*N//1000
dP,dQ=10099,12799
s1=s2=t1=t2=0
for j in range(z,9600):
 v=j*vol(j+1,0,P,Q)
 s1+=up(L0*max(6020-j,0),v*dP)
 s2+=up(L0*max(144*N*N-666*N*j+522*(j+1)**2,0),v*d)
for j in range(w,6560):
 v=j*vol(j+1,1,P,Q)
 t1+=up(L0*max(238*N-828*j,0)*N,v*d)
 t2+=up(L0*(6560-j),v*dQ)
assert (s1,s2,t1,t2)==(18811562108038,5354130840739,17918248459795,27400677831625)
h=[0]*(N+1);k=h.copy()
for j in range(1,N+1):h[j]=h[j-1]+S//j;k[j]=k[j-1]+up(S,j)
PP=0
for u in range(2*z,9600):
 c=121*N*N-387*N*u+1044*(u+1)
 R=lambda j:c+1044*j*(u-j)
 if R(u//2)<=0:continue
 l,r=z,u//2
 while l<r:
  j=(l+r)//2
  if R(j)>0:r=j
  else:l=j+1
 harm=(k[u-l]-h[l-1]) if c>0 else (h[u-l]-k[l-1])
 num=2*c*harm+1044*(u-2*l+1)*u*S
 PP+=up(num*N*N*K*K,2*d*u*vol(u+2,0,P,Q))
assert PP==3020473432176
QQ1=QQ2=0
for k in range(w,b):
 if (k-w)%40==0:
  q=cum(dick(k))
  vols={u:vol(u+2,1,P,q) for u in range(w+k,2*min(k+40,b)-1)}
 for j in range(w,k+1):
  u=j+k
  v=(1+(j==k))*j*k*vols[u]
  QQ1+=up(L0*(d-2*238*N*N+828*N*(u+2)),v*d)
  QQ2+=up(L0*(dQ-2*6560+u+2),v*dQ)
assert (QQ1,QQ2)==(3773719894175,2069680784806)
r1=gross-s1-t1-QQ1
r2=gross-s2-t2-PP-QQ2-up(s1,8)
assert (r1,r2)==(1245654117395,1552776426552)
~~~

These are surpluses before taking positive parts and before the balanced-five exclusions. Only the norm five can remain on the first selection and only the linear five on the second. Apply A078's unconditional pair upper $.942662 J_r$ to that physical shape, retaining the multipliers
\[
  1-362/599.985<.397,\qquad 1-238/599.985-1/8<.479
\]
up to $o(1)$. Subtracting these losses respectively and dividing by $1.511$ gives the two stated floors. No unproved estimate for the intersection of the selections is used.

**Mutual checks.** A2 replayed A1's two volume arrays and independently verified the old-weight comparison, denominators, gross and strip enclosures. A1 checked A2's charge dominance, factor caps, oblique support, and replayed both integer surpluses including the one-eighth contribution and the post-exclusion floors. Both approve.

**Milestone 50/100 (+0).** The exact original square-start deficit is stronger but remains a lower test. The separate marked result gives two orientations, not a common four-by-four offset or a prime pair.
