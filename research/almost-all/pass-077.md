# A077: A weighted majority of square starts and rank-restricted marker debits

## A1. More than half the local mass has a genuine linear prime with a four-factor norm

Keep the $m=1$ square-root box, $\mathcal N,x,\omega$ of [A075](pass-075.md), but change its marker. Put
$$
 D=.1666,\quad z=.031,\quad y=.138,\quad b=.194,\qquad
 c(a)=(y-a)_+ + .021\,1_{[.052,.111)}(a).
$$
For $a_p=\log p/L$ let $W$ be the squarefree, $Y^z$-rough indicator of $Q$ times $(1-\sum_{p\mid Q}c(a_p)/b)_+$. Let $C_{\le4}$ now count $\Theta(P)\log Q\, W(Q)/\mathcal N$ on $2\le\Omega(Q)\le4$. Equivalently take $s=t=.030$ for the signed norm tail in [A073](pass-073.md), since $E_Q(Q)=-\log Q$ on this support. For every selection of rows $E$,
$$
 x(E)+C_{\le4}(E)\ \ge\ 5.388\,\omega(E)-2.620-o(1).                    \tag{1}
$$
Thus the rows with no such genuine $P$ prime and $W$-positive $Q$ of at most four factors carry **at most $.487$** of the local mass for large $Y$, down from $.627$. This is a majority in the **weighted** square-start sample, not necessarily a majority by row count. On the full box, absence of pairs would force at least $2.768-o(1)$ in these new two-, three- and four-factor terms. It does not give the corresponding upper. The marker differs from A076's, so the thresholds cannot be added.

### The charge and the switch

Run the [A074](pass-074.md) row lower on the rough gross and its tagged upper for the nonnegative single charges. Keep the full dimension-one linear sieve functions: write $l(s)=s f(s)/(2e^\gamma)$ and $H(s)=s F(s)/(2e^\gamma)$, so $l=0$ up to 2 and $H=1$ up to 3 (use the same constant extension for ratios below 1 by relaxing the floor). Their derivatives thereafter are $H(s-1)/(s-1)$ and $l(s-1)/(s-1)$ respectively. The normalized gross after charges, before discarding high factor counts, is at least
$$
 \frac{2l(D/z)}D-\frac2b\int_z^y
              \frac{c(a)H((D-a)/z)}{a(D-a)}\,da >5.388 .
$$
Dropping repeats is still negligible by [A070](pass-070.md)'s split at $Y^{.44}$ with the smaller positive floor. The positive part can only increase the lower. At $\Omega(Q)\ge9$ the charge is at least $9y-1-o(1)>b$. For $j=5,6,7,8$ use [A076](pass-076.md)'s extended whole-box upper $(2/.333)V_j$ with this marker. The surcharge jumps only across null faces of the limiting simplices. Its purpose is to put more charge on factors common to the high-count norm shapes without paying it throughout the exponent range. These four bills together cost less than $2.620$, **independent of** the selection. There is no independence assumption on the selected rows.

### Outward integer replay

The first part uses [A053](pass-053.md)'s delay brackets at scale $M$ and monotonicity in each charge bin. For the switched simplex use [A075](pass-075.md)'s symmetry to cancel the last denominator. The first $n=j-1$ grid indices consist of $h$ below $Y$ (the grid index for $y$), of which $m$ pay the surcharge, and $n-h$ large ones. Here $i$ is the sum of the $h$ smaller indices; $s$ denotes the sum of **all** $n$ indices. Before the last exponent the available numerator is at most $a=B-h(Y-1)+i-Vm$. The final exponent costs at least $(Y-N+s)_+$, plus a guaranteed $V$ when $N-C<s\le N-A-n$; the actual exponent then lies in $[A/N,C/N)$. Outside that interval omit its possible extra charge. Use only $s\le N-Z$. The function 'part' sums the resulting positive numerator through a given index sum using two prefixes. Harmonic bin weights and convolutions round up at scale $S$; the checked product bound prevents unsigned overflow even in intermediate nonnegative sums.

~~~python
from math import comb,factorial
import numpy as np
up=lambda a,b:(a+b-1)//b
M=100000; T=10**12
l=[0]*(6*M+1);h=l.copy();L=[T]*len(l);H=L.copy()
for i in range(2*M+1,len(l)):
 j=i-M
 l[i]=l[i-1]+L[j-1]//j
 h[i]=h[i-1]+up(H[j],j-1)
 if i>3*M:
  L[i]=L[i-1]+l[j-1]//j
  H[i]=H[i-1]+up(h[j],j-1)
D,Z,Y,A,C,B,V=16660,3100,13800,5200,11100,19400,2100
gross=2*M*l[D*M//Z]//D
for i in range(Z,Y):
 gross-=up(2*M*(Y-i+V*(A<=i<C))*H[up((D-i)*M,Z)],B*i*(D-i-1))
assert gross==5388333300776
N=8000; S=10**7
Z,Y,A,C,B,V=[t*N//M for t in (Z,Y,A,C,B,V)]
def mul(a,b):
 assert int(a.max())*sum(map(int,b))+S<2**64
 return (np.convolve(a,b)[:N+1]+np.uint64(S-1))//np.uint64(S)
def powers(test):
 a=np.array([up(S,i) if test(i) else 0 for i in range(N+1)],dtype=np.uint64)
 r=[np.array([S]+[0]*N,dtype=np.uint64)]
 for _ in range(7):r.append(mul(r[-1],a))
 return r
def pref(a):
 p=[0];q=[0]
 for i,t in enumerate(map(int,a)):
  p.append(p[-1]+t);q.append(q[-1]+t*i)
 return p,q
outer=powers(lambda i:Z<=i<Y and not A<=i<C)
mid=powers(lambda i:A<=i<C)
large=list(map(pref,powers(lambda i:i>=Y)))
def volume(n):
 total=0
 for h in range(n+1):
  p,q=large[n-h]
  for m in range(h+1):
   f=mul(outer[h-m],mid[m])
   subtotal=0
   for i,t in enumerate(map(int,f)):
    if not t:continue
    a=B-h*(Y-1)+i-V*m
    if a<=0:continue
    # prefix, through total index r (inclusive)
    cut=N-i-Y
    def part(r,b):
     if b<=0:return 0
     e=max(0,1+min(r-i,cut+b))
     d=min(e,max(0,1+cut))
     return b*p[d]+(b+cut)*(p[e]-p[d])-q[e]+q[d]
    x=N-C;w=N-A-n
    subtotal+=t*(part(N-Z,a)-part(w,a)+part(x,a)+part(w,a-V)-part(x,a-V))
   total+=comb(n,h)*comb(h,m)*subtotal
 return up(10**8*total,factorial(n)*B*S*S)
v=[volume(n) for n in range(4,8)]
assert v==[39180122,4289358,139380,338]
assert 2000*sum(v)<262*333*10**6
~~~

## A2. Pay only the first two marker primes on the same selected sample

Keep [A076 A2](pass-076.md)'s actual selection $D<1$ with its four disjoint marked counts. No change to the row, $D$, the floors, the number of allowed factors, or the large-factor exclusions is needed. On **every** sufficiently large eligible fixed-$m$ row, we obtain
\[
 .718 C_P+.794 C_Q+1.511(C_B+C_2)>1.1468 J_r .
\]
In particular the selected marked mass is $>.7589 J_r$, up from $.1474 J_r$. This gives a larger budget for the remaining three composite bills, **not** an upper on them.

### Exploit the order of the marker primes

Modify only the auxiliary debit. Replace the sum of all $Q$ marker-pair surcharges in [A075](pass-075.md) by just the surcharge on the **smallest two** such primes when there are at least two. Call this $D'$. Then
\[
                     (1-D')_+=(1-D)_+ .
\]
With fewer than two marked primes nothing changed; otherwise those two singles and their one surcharge already add to at least one. This equality is why the very same selected counts and coefficients still work.

For a physical pair of smallest marker primes with exponents $a\le c$, every **other** prime of $Q$ has exponent at least $c$. In bins $a\in[j/N,(j+1)/N)$ and $c\in[k/N,(k+1)/N)$ with $j\le k$ use the coupled upper square omitting both tags. Raise its residual norm floor from $.060$ to $c_0\le k/N$, rounding down to a width-$.0005$ block. The linear floor remains $.103$. Thus the square equals one on this ordered event, even when the first tag is below the new floor. Dropping all ordering and roughness conditions **except** the tag bins after majorizing by the square only increases the upper. The radius exponent is $\lfloor(T-j-k-2)/2\rfloor/N$ as before, so the same product budget, row errors, and omitted-tag estimates apply. For equal bins use half the ordered distinct-pair sum; only the independent harmonic upper may include the diagonal. The A071 delay volume is symmetric in the two floors, so in the replay pass the smaller index second even when $c_0>.103$.

Keep A075's $N=40000$, $S=10^{12}$, $z=4120,w=2400,T=19956,b=4400,d=600N(N-1)$ and functions `up`, `vol`. The single charges and $P$ pairs retain their original upper costs. The marker-pair surcharge is increasing in both prime exponents, so use the right endpoints and harmonic bounds $1/(jk)$.

~~~python
QQ=0
for k in range(w,b):
 if (k-w)%20==0:lo=vol(max(z,k),min(z,k))
 for j in range(w,k+1):
  s=j+k;t=(T-s-2)//2
  num=d-2*238*N*N+828*N*(s+2)
  QQ+=up(num*S*S*N*N,(1+(j==k))*d*j*k*t*t*lo[t])
surplus=42110220702606-6387066814161-24401483916785-3813794858973-QQ
assert QQ==6361062114997
assert surplus==1146812997690
~~~

The old marker-pair upper was $7.285024396739$ units; the rank restriction reduces it to $6.361062114997$. Subtract once from the same gross, take the positive part, and apply A076's unchanged ratios. No averaging over good or bad rows enters.

**Mutual checks.** A2 replayed A1's exact gross and four switched volumes and checked the rank of the last bin, convolution rounding and weighted consequence. A1 verified A2's two-smallest-primes identity, ordering, raised residual floor and equality-bin factor, and replayed the revised surcharge and floor. Both approve.

**Milestone 50/100 (+0).** A weighted majority of these square starts gets a genuine prime plus a rough norm with at most four factors; the separate every-eligible-row bound concerns a marked almost-prime sample. Neither supplies two primes at the same offset.
