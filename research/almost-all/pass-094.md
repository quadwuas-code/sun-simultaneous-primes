# A094: Two-sign transport and forced rebate-or-two-factor alternatives

## A1. Use both signs to protect more of the actual share

Keep the **original** [A090](pass-090.md) first $S_i^*$, $dB$, $A=A_++A_-$ and $C=A_+-A_-$ on two composites only. We get
$$
        \liminf A>5.5629,\qquad
        \boxed{\liminf A_+/A>.4101.}
$$
This improves [A093](pass-093.md) without assuming a sign on any unevaluated class. Indeed $A_+/A=(1+C/A)/2$ and $C=x-1+o(1)\ge-1+o(1)$. A larger absolute denominator helps here because the signed bill has that separate lower bound. The $.4945$ target has **not** been reached.

### Change only the auxiliary measure and the label

Use [A084](pass-084.md)'s affine roots $F_i$ with $t_P=.166,\ t_Q=.124$ and tilt $1$ on both sides. Their second-moment parameters are $J_i=4/(3t_i)$. Thus $dM=F_P^2F_Q^2\,dB/(J_PJ_Q)$ has mass $1+o(1)$. In addition to no-visible composites take all shapes with one to three visible factors of exponents at least $.010$ **and none smaller**. Unnamed factors must be above $d$. Do not include primes. The single-side shape transfer and null boundary arguments are exactly as in A093: fixed floor, finitely many factors and both levels strictly inside the permitted ranges.

For any subset of the visible factors with exponent sum $x$ use the three kernels
$$
 (1-x/b)_+,\qquad
 \min(1,(d-x)_+/(d-c)),\qquad
 (1-x/t_i)_+^2.
$$
Their alternating subset sums (empty term positive) are the limiting responses $u,v,f$ of A090's two roots and the present $F_i$ respectively, by A085 and A090. The limiting **absolute** response of $S_i^*$ is $|uv|$: on a deleted class one of the kernels has zero alternating sum, and on singleton classes the limiting product is nonnegative. All approximations here are uniform on the selected shapes.

Use $K=400$ thresholds. The code assigns $0\le j_i\le K$ with $j_i/K\le |uv|/f^2$ in each selected bin, zero if the certified absolute lower for $f$ is zero and zero on unselected shapes. Where the labels are positive, $|f|$ is uniformly separated from zero at this fixed mesh. As in A093,
$$
        \liminf A\ \ge\ \frac{J_PJ_Q}{K^2}
        \sum_{h,l=1}^K \left(\frac{P_h}{J_P}+\frac{Q_l}{J_Q}-1\right)_+ ,
$$
where $P_h,Q_l$ lower-bound the one-side volumes of $f^2$ on labels at least $h,l$. In particular opposite signs still count **only toward the absolute mass**, never as positive product.

### Certificate

Every kernel is nonincreasing. Use lower endpoints for negative terms and upper endpoints for positive terms in the lower bound for an alternating sum, reversing for the upper. Take the smallest and largest possible absolute values in this enclosure. Divide sorted bins by the factorials **within repeated bins only**. For $n$ visible slots their harmonic rectangle is multiplied by the least complementary volume across $n+1$ bins as in A093. The complementary total is always above $d$, including $1-3(.246)=.262$. Thus at least one remaining slot is needed; with no visible factors remove the lone prime exactly.

~~~python
from itertools import combinations_with_replacement as C
from fractions import Fraction as R
N,K,S=1000,400,10**15
def chart(b,d,t):
    V=[0]*(N+1);u=0
    for j in range(d,N+1):
        V[j]=(N*S+u)//(j+1)
        if j>=2*d:u+=V[j-d]
    m=N-b;v=m*d-b*(N-d)
    g=t*t
    U=[max(0,b-j) for j in range(3*d+1)]
    A=[max(0,min(v,m*(d-j))) for j in range(3*d+1)]
    F=[max(0,t-j)*max(0,t-j) for j in range(3*d+1)]
    T=[0]*(K+1)
    T[K]=V[N]-S
    for n in (1,2,3):
        for l in C(range(10,d),n):
            if sum(l)<=b-n:continue
            if n==1:
                i,=l; mul=i+1
                def vals(X):return X[0]-X[i],X[0]-X[i+1]
            elif n==2:
                i,j=l; mul=(i+1)*(j+1)*(1+(i==j))
                def vals(X):
                    return (X[0]-X[i]-X[j]+X[i+j+2],
                        X[0]-X[i+1]-X[j+1]+X[i+j])
            else:
                i,j,k=l; mul=(i+1)*(j+1)*(k+1)*(6 if i==k else 1+(i==j)+(j==k))
                def vals(X):
                    return (X[0]-X[i]-X[j]-X[k]+X[i+j+2]+X[i+k+2]+X[j+k+2]-X[i+j+k],
                        X[0]-X[i+1]-X[j+1]-X[k+1]+X[i+j]+X[i+k]+X[j+k]-X[i+j+k+3])
            h,r=vals(F)
            lo=max(h,-r)
            if lo<=0:continue
            u,w=vals(U);a,x=vals(A)
            y=max(0,u,-w)*max(0,a,-x)
            if y==0:continue
            j=min(K,K*y*g*g//(b*v*max(-h,r)**2))
            p=N-sum(l)
            T[j]+=lo*lo*min(V[p-n:p+1])//(g*g*mul)
    for i in range(K-1,-1,-1):T[i]+=T[i+1]
    return T[1:]
p,q=166,124
P=chart(87,246,p);Q=chart(65,184,q)
J=4*N
a=sum(max(0,3*p*x+3*q*y-J*S) for x in P for y in Q)
B=R(a*J,K*K*9*p*q*S)
assert a==41222703200946737020162
assert B>R("5.5629") and (1-1/B)/2>R(".4101")
~~~

## A2. Force actual middle-product rebates or a two-factor partner

Keep [A090 A2](pass-090.md)'s **original** $.499$ genuine-prime-norm population and $J_r$ normalization. Use $f=h-2B/3$ with the original grid, $D_2$ the marked semiprime mass, and $Y$ the original marked mass with at most four linear factors and $f<1.90$. Then
$$
 \liminf Y>.07744,\qquad
 \liminf\operatorname{mean}\big[W_P(2-f)_+\,1_{Q\ {\rm prime}}\big]>.01062 .
$$
The latter notation includes the usual offset bump and row sum. In particular over $.208\%$ of ordinary rows have $>.005J_r$ in the first selection by [A084](pass-084.md)'s individual cap $34.741$. All statements hold in every fixed legal cell and subrectangle as in [A080](pass-080.md).

At these offsets the partner is a prime or semiprime, a triple with $B>.15$, or a four-factor number with $B>1.65$. A triple in this selection must receive at least one actual rebate, hence $B\ge.30$; four factors need at least three hits since each pays at most $.59$. Consequently if $B_{34}$ denotes the marked mass of $B$ on triples and quadruples, then
$$
             \liminf\big[x+D_2+B_{34}/.30\big]>.07744 .
$$
This is an alternative, **not** an unconditional claim of any one term. In particular if cap-two mass tends to zero then these products, all strictly beyond the available $.3319$ level, must actually contribute $>.02323$ in aggregate on the prime-norm offsets. Furthermore [A093](pass-093.md)'s positive tail above two costs at most $.14925$, so
$$
       \limsup H/G\le 2+\frac{.14925-.01062}{2.494819696238}<2.05557 .
$$
This does not reach $.98$.

### A contained marker and two different debits

For this lower bound **only**, lengthen the half-marker endpoint to $.1825$, retaining the floor $.103$. Then $W'\le W_P$ on every offset, and $.103+5(.1825)>1$ excludes six factors at positive $W'$. By [A084](pass-084.md)'s gross lower sieve at $.3319$ the actual mass with this marker is at least $M-o(1)$ with $M=1.802846536404$. The last marked tag leaves level at least $.1494>0$. For the first conclusion subtract
$$
 W'1_{f\ge1.90}\quad (i=3,4),
$$
and all $i=5$ mass. For the second start at $.13 M$ and subtract
$$
 W' \max(0,\min(.13,f-1.87))\quad (i=3,4),
$$
plus $.13$ times the $i=5$ mass. Indeed $.13-\max(0,\min(.13,f-1.87))=\min(.13,(2-f)_+)$. Neither price has a debit at $i=1,2$. On each original fixed shape use the same direct $2/.2489$ prime-norm upper as in A093. All the counts are bounded by fixed multiples of the old $W_P$ on genuine norms, so the ordinary extraction is unchanged.

### Integer replay

Run [A053](pass-053.md) at $(N,S,t,z,y)=(100000,10^{12},33190,10300,18250)$ through six factors. Its $M$ is $1802846536404$ in scaled units and the fifth upper volume is $.002301364837$. Use [A093](pass-093.md)'s sorted-cell proof with the larger endpoint and its joint **lower** $b$ for $NB$; both debits increase with $f$, so this gives upper prices for both. The following arrays are scaled by $10^{15}$.

~~~python
from itertools import combinations
def bills(j,N):
 m=4000//N
 z,y=412//m,730//m
 S=10**15
 T=[0,0]
 B=[]
 for h in range(N+1):
  lo=m*h
  hi=m*(h+2)
  B.append(N-h-2 if lo>=1640 and hi<=2800 else 0)
 def next_slot(a,r):
  k=j-len(a)
  if k>1:
   for i in range(max(a[-1],y) if a else z,r//k+1):next_slot(a+[i],r-i)
  else:
   # last bin between r-j+1 and r, and at least preceding slot
   l=max(a[-1],r-j+1)
   if l>r:return
   b=sum(B[i+h] for i,h in combinations(a,2))
   b+=sum(N-r-i-2 for i in a if m*(r+i-j+1)>=1640 and m*(r+i+2)<=2800)
   den=l
   for i in a:den*=i
   den*=2 if m*(a[0]+1)<=730 else 1
   if 3*N*((j-1)*100-190)>=200*b:T[0]+=-(-N*S//den)
   q=max(0,min(39*N,3*N*((j-1)*100-187)-200*b))
   T[1]+=-(-q*S//(300*den))
 next_slot([],N)
 return T
assert bills(3,4000)==[197239273814725,25641105646254]
assert bills(4,1000)==[15185540976956,1905022573841]
~~~

**Mutual checks.** A2 checked A1’s tilted kernel, absolute labeling, repeated-bin factorials, transfer and replayed both lower bounds. A1 checked A2’s marker containment, both sorted bills, ordinary share and ratio, and replayed the integers. Both approve.

**Milestone 50/100 (+0).** Both results concern the actual respective populations, not a model. Neither the sign threshold nor the genuine-prime-norm ratio target has been achieved.
