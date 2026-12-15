# A093: Force a positive share on the original bill and cap the genuine-norm price

## A1. A 38.02% floor on the original absolute-weight share

Return to the **first** [A090](pass-090.md) test, including its exact $S^*$ and $dB$, not [A092](pass-092.md)'s exchange. For [A091](pass-091.md)'s $A_\pm$ we obtain
$$
       \liminf A_+>1.5872,\qquad
       \boxed{\liminf\frac{A_+}{A_++A_-}>.3802.}              \tag{1}
$$
This is a lower on **the actual absolute-weight share**, not a fraction of offsets. It comes from forcing simultaneous positive responses on both composite sides. It does not reach $.4945$. For the second bound use $A_-=A_++1-x+o(1)$ and $x\ge0$; we do not divide two lower bounds.

### Put both shape labels on one positive measure

Use [A069](pass-069.md)'s untilted roots $F_i=H_{i,t_i}$ on $i=P,Q$, respectively $t_P=.1666,\ t_Q=.1249$. On the retained box put
$$
                   dM=t_P t_Q F_P^2 F_Q^2\,dB .
$$
Its mass is $1+o(1)$. On either side take $b,c,d$ from A090, write $e$ for a prime-factor exponent and $u(e)=\min(e/t_i,1)$. The following labels are **zero unless the side is composite**. In the table $f,s$ denote limiting responses of $F_i,S_i^*$ before squaring the former. All unnamed factors must be above $d$. Visibility is exactly as in A090.

| visible factors | $f$ | $s$ |
|---|---|---|
| none | $1$ | $1$ |
| one, $c<e\le d$ | $u(e)$ | $\min(e/b,1)(e-c)/(d-c)$ |
| two, $b\le e,e'\le d$, $e+e'>d+c$ | $u(e)+u(e')-1$ | $(e+e'-d-c)/(d-c)$ |

The table follows by affine inclusion-exclusion of the short roots: in the last row the product lies beyond every index cutoff. All retained linear and norm exponents on these shapes are bounded below by a fixed positive constant. The [A090](pass-090.md) error is uniformly $o(1)$ on them, and $f$ is bounded below away from zero. For the last row, if both exponents are below $t_i$, use $d+c>t_i$; if just one is below, use $b>0$.

Let $K=1000$. Assign an integer $k_i$ between zero and $K$ to each of the above shapes, using fixed bins with $k_i/K\le s/f^2$ throughout the bin as below. Assign zero elsewhere. If both labels are positive then both sides are composite and $S_P^*,S_Q^*$ are positive for all sufficiently large $Y$. Consequently
$$
              A_+\ \ge\ \frac{\int k_P k_Q\,dM}{t_P t_Q K^2}-o(1).
$$
In particular no prime row or column can contribute to the right. Each marginal mass $M\{k_i\ge j\}$ for $j>0$ tends to $t_i$ times the usual unordered prime-shape integral of $f^2$ over its bins. Indeed [A084](pass-084.md) and [A088](pass-088.md) transfer a single bounded fixed-slot shape against the opposite square at these levels, using [A076](pass-076.md) for shaped norms; on the linear side take the least slot for three or more factors as there. The floor is positive on every shape and all bin faces are null. Only the opposite *square* is inserted, not any actual prime or second shape condition.

If $p_j,q_j$ are lower bounds on the two limiting marginal masses, then
$$
       \liminf A_+\ \ge\ \frac1{t_Pt_Q K^2}
           \sum_{j,l=1}^K (p_j+q_l-1)_+.                       \tag{2}
$$
This is inclusion-exclusion at every threshold pair on the same measure, followed by the exact expansion of the integer product into nested upper sets. Using all threshold pairs retains more than pricing one rectangle. No independence or uniformity on individually selected rows is required.

### Integer certificate

Use [A091](pass-091.md)'s $V$ recurrence at floor $d$ for all unnamed factors. The complement total exceeds $d$ even with two visible factors. With none visible subtract the unit prime volume. For a bin of a visible exponent use the harmonic lower $1/(i+1)$ in grid units. For a pair count ordered bins divided by two, including when the bins coincide. In each rectangle round $s$ down at the lower endpoints and $f$ **up** at the upper endpoints when defining the label, but round $f$ **down** in the marginal mass. The complementary argument is covered by two or three adjacent bins according to the number of slots. The arrays before multiplication by $t_i$ are scaled by $S$.

~~~python
from fractions import Fraction as F
N,K,S=10000,1000,10**14
def hist(b,d,t):
    c=b*(N-d)
    m=N-b
    delta=d*m-c
    V=[0]*(N+1)
    v=0
    for j in range(d,N+1):
        V[j]=(N*S+v)//(j+1)
        if j>=2*d:v+=V[j-d]
    A=[0]*(K+1)
    A[K]=V[N]-S
    for i in range(c//m+1,d):
        h=min(i,t); g=min(i+1,t)
        k=min(K,K*min(i,b)*(i*m-c)*t*t//(b*delta*g*g))
        A[k]+=h*h*min(V[N-i-1:N-i+1])//((i+1)*t*t)
    for i in range(b,d):
        for j in range(max(b,d+c//m+1-i),d):
            h=min(i,t)+min(j,t)-t
            g=min(i+1,t)+min(j+1,t)-t
            k=min(K,K*((i+j-d)*m-c)*t*t//(delta*g*g))
            A[k]+=h*h*min(V[N-i-j-2:N-i-j+1])//(2*t*t*(i+1)*(j+1))
    for i in range(K-1,-1,-1):A[i]+=A[i+1]
    return A[1:]
p,q=1666,1249
P=hist(870,2460,p);Q=hist(650,1840,q)
a=sum(max(0,p*x+q*y-N*S) for x in P for y in Q)
B=F(a*N,K*K*p*q*S)
assert a==33028926480588832462470
assert B>F('1.5872') and B/(2*B+1)>F('.3802')
~~~

## A2. An unconditional cap on the original genuine-prime price

Use [A090 A2](pass-090.md)'s unchanged $.499$ population, fixed bins, genuine $Q$, $f=h-2B/3$ and ordinary normalization. Let $D_i$ be the marked $i$-factor counts as in [A089](pass-089.md), and $B_3$ the mass of $W_P B$ on triples. Then, up to $o(1)$,
$$
 H\le2G-2x-D_2-\tfrac23 B_3+.14925,\qquad
 H\le1.5G-1.5x-.5D_2+1.96666 .
$$
In particular
$$
 \boxed{\limsup H/G<2.05983,\qquad \liminf H_c/G_c>.86813.}
$$
The first is an **upper on the actual prime-conditioned ratio**, not its unconditioned benchmark. If $H/G\ge2$ along a sequence, over $94\%$ of the marked mass there must have at least three linear factors, and $B_3\le.223875+o(1)$. The second advances [A092](pass-092.md)'s actual rough-composite comparison. Neither reaches $.98$ from above or $.96525$ from below, respectively.

### Keep the rebate inside a positive-part switch

For $s=1.5,2$ use $W_P(f-s)_+$ on $i\ge3$. For $i=1,2$ the prices $f$ are exactly $0,1$. At $s=2$ also retain the full negative difference $-2B/3$ on triples. Upper-bound the positive terms by [A084](pass-084.md)'s direct $2/.2489$ prime-norm price times their linear volumes. This is legitimate on each finite original exponent pattern by A090; the positive part is taken **first** on the pattern, not after averaging a signed rebate. Use A092's individual cap and fixed lifts. The replay gives the two additive upper prices including the sixth order, for which $(5-s)v_6$ suffices by [A084](pass-084.md).

Now use $G\ge2.494819696238-o(1)$ for the first ratio and share. For the second write $r,g_0,u,l$ as in A092. The centered error of the full rough sample is at most $r(u-l)+o(1)$, so
$$
 \limsup(r-H_c/G_c)
 \le\frac{1.96666+.534654(6.01308)+.965792(u-l)}{53.3192}
 < .09721 .
$$
Here $r>.965346$ and the smaller slope $1.5$ is preferable because the genuine upper for $G$ is much larger than the lower.

### Integer replay of the joint rebate prices

Work on the limiting sorted simplex of $j$ prime slots. Sorting removes the factorial. Use $N$ coarse bins per unit, $m=4000/N$. For the first $j-1$ exponents fix the nondecreasing coarse bin indices $a_i$. The last exponent is determined by the sum; its coarse index is at most $r=N-\sum a_i$ and at least $\ell=\max(a_{j-1},r-j+1)$. The full volume of a cell is at most $N/(\ell\prod a_i)$ by the simplex density. Lower bounds on the first and later indices use the rounded-down floors; apply the half-marker only if the first bin lies entirely below the marker end. All boundary cells are over-counted, never omitted.

For a pair of known coarse indices of sum $h$, its original fine sum ranges from $mh$ to $m(h+2)-2$. Thus a guaranteed hit contributes at least $(N-h-2)/N$, else use zero. For the last slot use its lower index $r-j+1$ in checking the left threshold and its upper $r$ in the right threshold and rebate. The resulting $b$ is a lower for $NB$ **across all pairs on that cell simultaneously**. This is only volume integration; no limit against an uncontrolled grid is taken.

~~~python
from itertools import combinations
def bounds(j,N,sv):
 m=4000//N
 z,y=412//m,654//m
 S=10**15
 T=[0]*len(sv)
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
   den=3*100*l*(2 if m*(a[0]+1)<=654 else 1)
   for i in a:den*=i
   for t,s in enumerate(sv):
    q=3*N*((j-1)*100-s)-200*b
    if q>0:T[t]+=-( -q*S//den )
 next_slot([],N)
 return T
sv=[150,200]
a=bounds(3,2000,sv)
b=bounds(4,2000,sv)
c=bounds(5,500,sv)
assert a==[180000682776276,0]
assert b==[52500976592714,12341418148711]
assert c==[12228732174578,6215507568931]
for k,cap in enumerate((196666,14925)):
 v=100*(a[k]+b[k]+c[k])+(500-sv[k])*5586534000
 assert v*20000*10**5<cap*2489*100*10**15
~~~

**Mutual checks.** A2 verified A1's unmodified sign responses, shape transfer, histogram bounds and threshold replay. A1 verified A2's sorted cells, complementary cuts, six upper sums and both ratios. Both approve.

**Milestone 50/100 (+0).** Neither the $.4945$ sign share nor the $.98$ genuine-prime price is established. The square box and the $.499$ cell have distinct weights and populations.
