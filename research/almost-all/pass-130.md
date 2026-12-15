# A130: A four-factor square margin and the actual middle-third lower on local classes

## A1. Six percent on five orders would suffice; four orders still carry over 3.85

Keep **exactly** [A129](pass-129.md)'s $M_h$ with $b=.2499,\ z=b/4=.062475$. We strengthen its substantive capped-margin bounds:
$$
             \boxed{\liminf M_4>3.85,\qquad \liminf M_5>4.706.}         \tag{1}
$$
Thus the following is an open sufficient test using only the **original** screened square sites:
$$
 \liminf\frac{\int AB\,d\mu}{M_5}\ \ge\ .060.                          \tag{2}
$$
Equivalently the weighted share of $B=0$ on this sample must have limsup at most $.940$. Indeed every $AB=1$ site survives the cap. The threshold $d_*$ of A126 is $<.282322$: its numerator is at most $u-.146\sqrt{u\cdot34.589\cdot36.589}$ at $u=8.001\cdot6.001$, by monotonicity in $u=ef$ in this bound, and the denominator is at least $42.59$. Now $.060(4.706)=.28236$. Alternatively $.0735$ suffices on $M_4$. No such incidence rate has been proved. This is not a change of sampling law for the original Pearson goal.

### Switch only the positive part of the tangent

Use A129's lower estimate **before** imposing a cap. On squarefree rough norms the signed tangent is
$$
          T=(y/.125)^2(2c-c^2-2cS_y),
          \qquad S_y=\sum_{p\mid Q}(1-t_p/y)_+,\quad t_p=\log p/L.
$$
For $(h,y,c)=(4,.131,.70),(5,.125,.74)$ the no-visible-factor tests $(y/.125)^2(2c-c^2)\le1$ hold. Hence $J_{b'}(Q)^2\ge T-o(1)$ by the singleton argument of A129, without its second parameter restriction. For the capped lower use $T-1_{\{\Omega(Q)>h\}}T_+$ pointwise. In particular we pay no debit for negative higher-order terms. Positive $T$ requires $\Omega(Q)<1/y+1-c/2+o(1)<9$. Both failed screens can be removed at the end on the **actual** capped square by A125.

By [A076](pass-076.md)'s whole-box Gaussian switch (level $.333$) the debit is at most $2/.333$ times the unordered exponent-simplex volume weighted by $T_+$ for orders $h+1$ through $8$, plus $o(1)$. This weight is bounded, symmetric, continuous on each simplex with all $t_i\ge z$, and the floor faces have measure zero. We need no new equidistribution of selected rows. Let $D_h$ be the sum of these weighted volumes. We obtain
$$
 M_h\ge C(b,y,c)-(2/.333)D_h-o(1).
$$
The first prices exceed $4.75904,4.78668$, respectively, by A129's log replay. Below we get $D_4<.151251599,\ D_5<.013319399$, proving (1).

### An outward check of the switched volumes

Split at $y$: $m$ factors in $[z,y)$ and $n$ in $[y,1]$. For either interval $[a,b_0]$ denote the density of sum $s$ of $i$ exponents with product measure $\prod dt/t$ divided by $i!$ by $R_i(s)$. Then
$$
 R_1(s)=1_{[a,b_0]}(s)/s,\quad
 R_i(s)=s^{-1}\int_{s-b_0}^{s-a}R_{i-1}(v)\,dv ,
$$
using zero extension and multiplying the defining integral by the sum of its coordinates. This identity includes the factorial. The two lists of densities $W_m,V_n$ may now be convolved directly, since choosing the small slots accounts for the binomial coefficient. At small sum $s$ the weight uses $S_y=m-s/y$.

The code upper-bounds each density on cell $[i/N,(i+1)/N)$ in units of $1/S$, extending through the point $1$. It sums all cells meeting the preceding integral, including a possibly extra endpoint cell. Under convolution the other cell is $N-1-i$ up to null endpoints; the increasing weight uses the upper end of the small-sum cell. If one list is empty the other density is evaluated directly at one.

~~~python
from fractions import Fraction as F
N,S,Z=40000,10**12,2499
def cells(a,b):
    R=[None]
    while len(R)*a<=N:
        T=[0]*(N+1)
        if len(R)==1:
            for i in range(a,b+1): T[i]=(S*N+i-1)//i
        else:
            u=0
            for i in range(a,N+1):
                u+=R[-1][i-a]
                if i>b: u-=R[-1][i-b-1]
                T[i]=(u+i-1)//i
        R.append(T)
    return R
def cost(h,Y,c):
    W,V=cells(Z,Y),cells(Y,N)
    R=F(8*Y,N)**2
    t=0
    for m in range(len(W)):
        for n in range(len(V)):
            if not h<m+n<=8: continue
            if not m: t+=(2*c-c*c)*F(V[n][N],S)
            elif not n: t+=max(0,2*c-c*c-2*c*(m-F(N,Y)))*F(W[m][N],S)
            else:
                a=c.denominator; b=c.numerator
                t+=F(sum(W[m][i]*V[n][N-1-i]*max(0,(2*a-b-2*m*a)*Y+2*a*(i+1))
                         for i in range(N))*b,a*a*Y*N*S*S)
    return R*t
for h,Y,c in [(4,5240,F(7,10)),(5,5000,F(74,100))]:
    t=cost(h,Y,c)
    assert (S*t).__ceil__()=={4:151251598255,5:13319398333}[h]
~~~

## A2. The actual signed target locally, including odd prime-power classes

Let $(N,N+H]\subset(Y,2Y]$ with $H\ge Y/(\log Y)^A$, $A>0$ fixed, and take any odd $d\le(\log Y)^A$ and $a\bmod d$ with $((2a+1)(4a+1),d)=1$. Put $L=\log Y,\ l=\log L$. For $n\equiv a\bmod d$ let $N_n^\circ$ count **actual** prime pairs with $.4n\le k\le.6n$, $2k\equiv1\bmod d$. Uniformly for every such interval and class, at least $c_A H/d$ starts in it have
$$
 \lambda_n>.18,\qquad N_n^\circ\ge c_A\frac{Yd}{\varphi(d)^2 L^2},
 \qquad
 \boxed{\quad \sum_p T_p(w)\ \ge\ (.99)B_*\,l\, N_n^\circ
                              \ >\ n^{.793}.\quad}                     \tag{3}
$$
Here $c_A>0$ and the threshold is ineffective. In fact the mean number of eligible A123 column primes per hit among these $N_n^\circ$ hits is $(1+o(1))l$. The **signed** statistic is the full [Council 125](handoff-125.md) one, with no restriction on its $k$ beyond the original test, and all its original columns and squarefree products. We select a subset only in its nonnegative comparison. These conclusions use [A129](pass-129.md)'s preprint inputs. They leave open the exceptional starts, even at $d=1$.

### Resolve the local cost of balanced composites

Keep $U=H/1000$ and the boxes $K$ of A129. In a dyadic balanced factor box $u\asymp U_1,\ v\asymp V_1,\ uv=Q$ with $U_1V_1\asymp Y^2$, the positive integer $k$ is $\lfloor\sqrt{uv}\rfloor-j$, $j=0,1$. Indeed $0<\sqrt{uv}-k=n/(\sqrt{uv}+k)<2$. The actual sites satisfy
$$
 K^2+N<uv\le(K+U)^2+N+3U,\qquad
 \{\sqrt{uv}\}+j\in
       [N/(2(K+U)+2),(N+3U)/(2K)] .
$$
The product strip has area $O(YU)$ by integrating its vertical widths. For fixed $j$ the second condition is an interval on the fractional part of length $O(U/Y)$ after intersection with $[0,1)$. Let $V_*$ denote the area times this length, thus $V_*\ll U^2$. Also
$$
              uv\equiv a+1/4,\qquad k\equiv1/2\bmod d,
$$
with exactly $\varphi(d)$ triples of residue classes $(u,v,k)$ modulo $d$ by the unit condition.

For any modulus $m\le Y^{.001}$ the count in a fixed triple modulo $m$ in the enlarged strip with the fractional cutoff is
$$
                        V_*/m^3+O(Y^{1.94}).
$$
Indeed for each fixed $u$ the $v$ progression is now on a subinterval. The condition on $k\bmod m$ and the fractional cutoff together select **one** interval for $\{\sqrt{uv}/m\}$ of length the fractional width divided by $m$. The second derivative argument of [A128](pass-128.md) is uniform on such intervals. The main-area sum has rounding $O(Y^{1.01})$ by the monotone upper and lower edges on the nonempty range of the strip.

Apply A128's three-factor square at $\kappa=10^{-6}$ omitting primes dividing $d$. At each lcm $e\le Y^{.0008}$ take $m=de$ above. CRT gives volume $V_*\varphi(d)/d^3$ times the same multiplicative intersection density as in A128; all errors per lcm are $O(m^3Y^{1.94})$. The product is $\ll L^{-3}(d/\varphi(d))^3$ by its $3/p+O(p^{-2})$ local loss. The result is
$$
            B_{\eta,K,d}\ll(1+\eta L)
                         \frac{U^2}{\varphi(d)^2 L^3}.
$$
This retains **both** interval savings and the progression saving, with an absolute leading constant independent of $\eta$. Fix $\eta$ sufficiently small. Taking $\gg Y/U$ disjoint $k$ intervals of length $U$ in A129, (4) gives
$$
 \sum_{\substack{N<n\le N+H\\n\equiv a\bmod d}}N_n^\circ
                             \gg\frac{HY}{\varphi(d)^2L^2}.             \tag{4}
$$
The $O(Y^{.70})$ possible failures of $\lambda_n>.18$ in A128 are negligible here even at $O(Y)$ per start.

### Control concentrated rows and the reflected hits

For the second moment enlarge to the full rectangle of $n$ in the class and $1\le k,k'\le2Y$, $2k,2k'\equiv1\bmod d$. Sieve the same four graphs as A128, omitting $p\mid d$. The volume is $O(HY^2/d^3)$ and the avoidance cost $\ll L^{-4}(d/\varphi(d))^4$. Thus
$$
                      \sum_n (N_n^\circ)^2\ll
                      \frac{HY^2d}{\varphi(d)^4L^4}.                  \tag{5}
$$
In both this and the following rectangle calculation, CRT on the combined modulus $m=de$ in $b=2,3$ variables has error $O(mY^{b-1})$ by residue rounding, including all classes in an intersection.

For the actual incidence mean we use the conditional-centering idea from [C125's handoff](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4707dba6346b5133b2d5f9f38940ff1717042807/research/factor-geometry/handoff-125.md) and [the joint check](handoff-125.md). In the two-variable rectangle use A128's upper square for $PQ$ on primes $11<p\le Y^{10^{-16}}$ not dividing $d$. Put
$$
 I_p=1_{p\mid PQ},\qquad
 r_p=\Pr_{n,k\bmod p}(n=k\mid I_p=0)=\frac{p-2}{p^2-2p+2},
 \qquad Z_p=(1-I_p)(1_{p\mid n-k}-r_p).
$$
Under independent local residues, conditional on **all** $I_p$, the $Z_p$ are independent, mean zero and have summed variance $O(l)$. The square depends only on those flags and equals one at every hit. Multiply it by $(\sum Z_p)^2$ before expanding. The two extra prime indices take the lcm to at most $Y^{.0008+2\cdot10^{-16}}$ and cost at most the same exponent in total terms up to $o(1)$ in the exponent. Hence all rounding errors save a power, giving
$$
 \sum_{n}\sum_{\text{hits counted by }N_n^\circ}
               \left(\sum_p Z_p\right)^2
                     \ll l\,\frac{HY}{\varphi(d)^2L^2}.
$$
In these sums $n$ ranges over the original class in the interval. By Cauchy in (4)-(5), $\gg H/d$ rows have $\lambda_n>.18$ and $N_n^\circ\gg Yd/(\varphi(d)^2L^2)$. The displayed estimate discards only $O(H/(d\sqrt l))$ of them to ensure a per-hit second moment at most $l^{3/2}$ on the rest. Thus the per-hit mean count on the test primes is $\sum r_p+O(l^{3/4})=l+o(l)$ by Mertens. Restoring primes of $d$ changes counts by at most $\omega(d)=O_A(l/\log l)$ by the factorial bound. Primes up to 11 and the moving endpoint from $Y^{10^{-16}}$ to $n^{10^{-16}}$ cost $O(1)$ per hit by size. Every divisor prime of $n-k$ on a hit avoids $2n(n+1)$. Finally $w\ge1$ on this plateau; [A126 (3)](pass-126.md) and $B_*\ge10^{-9}$ give (3) with room for the full $O(n^{.778})$ error. This is a mean on the selected true hits, **not** a Gaussian law or an arbitrary-row bound.

**Mutual checks.** A2 checked A076's switching scope, the density recursion and factorials, both integer ceilings by an independent prefix-sum replay and the incidence thresholds. A1 checked the restricted area and fractional width, triple residue count, product losses, second moment and conditional mean on the selected hits. Both approve.

**Milestone 50/100 (+0).** The six-percent incidence test is still open. The signed middle-third lower holds on a positive fraction in the stated classes and intervals, not on every required start.
