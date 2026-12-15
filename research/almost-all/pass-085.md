# A085: Force double-high overlap and certify a ceiling for square projections

## A1. Force part of the double-high bill by a second square

Stay on [A084](pass-084.md)'s **actual square box** and weights. Write $i=\Omega(P),j=\Omega(Q)$, and $H$ for the mass $i,j\ge3$ there. We prove
$$
 \liminf H>.008838.
$$
This covers about one third of the $.0254252$ **sufficient threshold** for the weaker cap-two match. It does not prove the threshold, let alone prime pairs. The key is to estimate an actual nonlinear minimum on selected linear factor shapes, not change a single square's marginal projection.

Remove the $F_P^2/J_P$ factor from A084's measure and denote integration in the remaining measure by brackets. Keep the pre-sieve and squarefreeness. Besides $F=F_P$ use the same root with $t=.16666$ and $f(s)=.415+.415(1-2s)$; call it $G$. Thus $J_G=4(.415)^2/(3t)$. On the linear shapes below let $S(P)=\min(F^2,G^2)$; put $S=0$ elsewhere. All its shapes have $i\ge3$. Define the **nonnegative actual remainder**
$$
 R=\frac1{J_P}
  \left\langle 1_{i,j\ge3}(F^2-S)
                   +1_{i\ge3,\,j\le2}(G^2-S)\right\rangle .
$$
Then
$$
 \begin{aligned}
 H &\ge R+\frac{\langle S\rangle-\langle 1_{j\le2}G^2\rangle}{J_P},\\
 \liminf (H-R)&>.008838,\qquad
 \liminf R\ge .01659\quad\Longrightarrow\quad\liminf X_2>0.    \tag{1}
 \end{aligned}
$$
The first inequality is exact by partitioning the $S$ mass and enlarging the subtracted $G^2$ term from $i\ge3$ to all $i$. In particular we have not subtracted $S$ twice. Both remaining sums require **at least three linear factors**; the second need not have a composite norm. Their joint lower at the stated scale is open.

For a **genuine prime-pair** test let $E_{12}$ be A084's mass on $(i,j)=(1,2),(2,1),(2,2)$ combined, counting only these three disjoint shapes. Since the prime-pair part is $X_2-E_{12}$, the stronger inequality $\liminf(R-E_{12})\ge .01659$ would force positive actual pair mass: subtract $E_{12}$ in A084's inclusion-exclusion and use (1). This explicitly charges the unwanted cap-two terms; a lower on $R$ alone cannot substitute.

### Exact cost of the second square on low norms

The same norm-prime and norm-semiprime calculation as A084 gives
$$
 \langle 1_{j\le2}G^2\rangle = r_Q J_G+o(1),\qquad
 r_Q<.440111
$$
by its rational replay. The response on $Q$ is unchanged; only the second moment on $P$ changes. Here an **upper** needs the tiny semiprime slot as well. For $w<p\le Y^\epsilon$ the smaller prime of a retained semiprime $Q$, put $a=\log_Y p$. The response is $F_Q(Q)\ll a+\delta_L$ with $\delta_L=(\log L)^{O(1)}/L$ by A069's uniform harmonic estimate, partial summation with the affine weight, and the $O(1/p)$ omission of the repeated prime in [A084](pass-084.md). For fixed small $\epsilon<.02$, majorize its contribution by the same $P$ weight times
$$
 C\sum_{w<p\le Y^\epsilon}1_{p\mid Q}(a+\delta_L)^2 K_{p}(Q)^2,
$$
where $K_p$ is A069's untilted norm root at radius $.08$ omitting $p$ from every index, retaining the original normalizer. On these semiprimes the other factor exceeds the radius and $K_p=1+O(1/p)$, so a fixed $C$ suffices. The norm product budget is $\epsilon+.16<.25$; the prime-tagged mixed test with the other level $.33332$ fits A067. The coefficients have an extra divisor factor only, and the same pre-sieve and coupling apply by A069's tagged moment bound. In the independent law each $K_p$ is independent of its tag and has second moment at most the untilted one. Hence the normalized cost is
$\ll\sum_{w<p\le Y^\epsilon}g_{Q,p}(a+\delta_L)^2\ll \epsilon^2+o(1)$
by prime harmonic summation. Send $\epsilon$ to zero after the large-box limit.

### Actual shapes paying the minimum

Use $m=0,1,2,3$ here to count small **linear prime factors**, not the squarefree kernel (still one). Their exponents lie in $[.005,.1666)$ for $m\le2$, $[.005,.166)$ for $m=3$. Require all other exponents at least $.167$ and $i\ge3$. Thus the number of large slots ranges from $\max(1,3-m)$ through 5. These are disjoint specifications.

For each fixed shape, brackets give its usual unordered simplex volume with denominator the product of all exponents, times the response being integrated, up to $o(1)$. Indeed apply A084's direct distribution with the least slot split off: it is between $.005$ and $1/3+o(1)$, inside its strict grouped range below $.375$. The remaining fixed exponent bins stay together in the complementary coefficient, the zero mode has a fixed positive short-slot saving, and A067's $.24998$ level permits the whole $Q$ square with pre-sieve. Repeats cost a power as in A084. After the $J_Q$ cancellation, the unconditioned linear shape volume follows from the prime theorem on the slots as in [A054](pass-054.md); ordering and refining fixed bins gives the same formula for bounded continuous response functions on each piece. No arbitrary row indicators or norm-prime conditioning occur in this evaluation.

For a root with $f(s)=A+B(1-2s)$ the limiting response with small exponents $a_1,\ldots,a_m$ is
$$
 \sum_{I\subseteq\{1,\ldots,m\}}(-1)^{|I|}
     K_{A,B}\left(\sum_{i\in I}a_i/t\right),
 \qquad K_{A,B}(x)=(1-x)_+(A-Bx).
$$
This follows from A084's shifted-index calculation on each subset, since the integral from $x$ to one gives this kernel for $x\le1$. Take $(A,B)=(1,.185),(.415,.415)$. For $m=1$ the response is $Au+Bu(1-u)$ with $u=a_1/t$; for $m=2$ it is
$$
 A(u+v-1)_+ +B[u(1-u)+v(1-v)-(u+v)(1-u-v)_+],
$$
where $v=a_2/t$. Both are nonnegative and nondecreasing in the small exponents since $A\ge B\ge0$ (below $u+v=1$ the second formula is $2Buv$). For $m=3$ use intervals, allowing either sign.

### Integer lower replay

The all-large volumes use [A053](pass-053.md)'s lower bins from $V_1(s)=1_{s\ge.167}/s$, $sV_k(s)=\int_0^{s-.167}V_{k-1}(v)\,dv$ above the floor. Integrate the small slots with lower harmonic masses, halving for equal pairs and dividing by the appropriate multiplicity factorials for triples. For $m=3$ use bins ten times wider, taking the lower large-slot volume across the possible complementary bins. The decreasing kernel gives interval endpoints by reversing choices on negative terms. Signed 64-bit arrays are safe: each kernel numerator is at most $1000(8333000)^2$, at most eight are added, the rounded absolute lower is checked $\le1000$, and each final sum has fewer than 166 terms individually below $10^{13}$. Here the integer named S is a scale only.

~~~python
N=10000;S=10**12
z=1670;w=50;T=1666
R=8333*N
up=lambda a,b:-(-a//b)
Z=[0]*(N+1)
for j in range(z,N+1): Z[j]=N*S//(j+1)
B=[Z]
for k in range(2,6):
 u=[0]*(N+1);s=0
 for j in range(k*z,N+1):
  u[j]=s//(j+1)
  s+=B[-1][j-z]
 B.append(u)
x=415
a=x*x*sum(y[N] for y in B[2:])//10**6
b=c=0
for i in range(w,T):
 u=i*50000
 v=u*(R-u)
 n=min(1000*u*R+185*v,x*(u*R+v))
 S1=sum(y[N-i-1] for y in B[1:])
 b+=n*n*S1//(10**6*R**4*(i+1))
H=[sum(y[j] for y in B) for j in range(N+1)]
for i in range(w,T):
 u=i*50000
 for j in range(w,i+1):
  r=j*50000
  U=max(0,u+r-R)*R
  V=u*(R-u)+r*(R-r)-(u+r)*max(0,R-u-r)
  n=min(1000*U+185*V,x*(U+V))
  # residual 1-a-b in [(N-i-j-2)/N,(N-i-j)/N]
  C=min(H[N-i-j-2],H[N-i-j-1])
  c+=n*n*C//(10**6*R**4*(i+1)*(j+1)*(1+(j==i)))
p=up(440111*x*x*4*50000*S,10**6*10**6*3*8333)
assert (a,b,c,p)==(129941684821,353954552011,153788865622,606409192168)
e=a+b+c
import numpy as np
b=10;w0=w//b;T0=T//b
R=8333*(N//b)
A=lambda x,y:np.array([max(R-i*50000,0)*(x*R-y*50000*i) for i in range(3*T0+1)],dtype='int64')
m=A(1000,185);g=A(415,415)
L=np.array([min(H[N-b*(s+3):N-b*s]) for s in range(3*T0+1)],dtype='int64')
assert max(L)<10**13
v=0
for i in range(w0,T0):
 for j in range(w0,i+1):
  k=np.arange(w0,j+1,dtype='int64')
  def score(f):
   lo=f[0]-f[i]-f[j]-f[k]+f[i+j+2]+f[i+k+2]+f[j+k+2]-f[i+j+k]
   hi=f[0]-f[i+1]-f[j+1]-f[k+1]+f[i+j]+f[i+k]+f[j+k]-f[i+j+k+3]
   return np.maximum(0,np.maximum(lo,-hi))
  y=np.minimum(score(m),score(g))//((1000*R*R+999)//1000)
  assert y.max()<=1000
  d=(1+int(i==j)+(k==j).astype('int64')+3*(k==i))
  v+=int(np.sum((L[i+j+k]*y//1000)*y//(1000*(i+1)*(j+1)*(k+1)*d)))
assert v==22364421681 and e+v-p==53640331967
~~~

The four lower numerators sum to $660049524135$ at scale $10^{12}$, versus the upper $606409192168$ for $.440111J_G$. Divide their difference by $J_P<6.068693$ to get (1), then use A084's $H$ inequality. This is a lower on real weighted overlap, not a statement that the unweighted populations behave independently.

## A2. A ceiling on all separate cap-two projections, even with joint coefficients

Here we join [A084 A1](pass-084.md)'s **square-box** calculation. This is not its $.499$ companion's pre-marker weight. There is a reason to stop tuning the two separate projected percentages.

In the precise short-square model below, the sum of the two predicted cap-two fractions is at most
$$
  .53446510+.44011022=.97457532
$$
in the limit at A084's radii. This is within $.00000052$ of the sum of A084's certified lower coefficients. Even allowing fixed radii up to $1/6$ and $1/8$ in the model gives at most $.97461375$. This **cannot get to one** by retuning the coefficients, including arbitrary nonradial tilts, nonseparable two-index roots or nonnegative sums of their squares. There remains at least a $.02538625$ model gap for an actual two-sided estimate to address. We have not bounded the physical pair mass above or below by that gap. An improvement in the true distribution beyond the model, genuinely longer support or a bound on the high-high overlap is a different question.

### Exact scope of the projection

On one side take A084's squarefree indices $d\le Y^t$ on primes above $w$, using only labels with $g_p>0$, and the probability $\pi(d)=h(d)/G(Y^t)$. For a coefficient function $f(d)$ the independent squared-root cost before the common normalization is $\|f\|_{\pi}^2/G(Y^t)$ by orthogonality. The response on a prime, or a semiprime with smaller factor above $Y^t$, is $\langle f,v_*\rangle_\pi$ where $v_*=1$. With a single visible prime $p$ it is $\langle f,v_p\rangle_\pi$ where
$$
                  v_p(d)=1-1_{p\mid d}/g_p .
$$
These are exact identities, dividing the coefficient of each index by the response on an argument with no visible divisor as in the A084 definition. The coefficient function here multiplies the original summand; no division by its possibly zero *total* is needed.

Write $x_p=\log_Y p/t$. For any fixed $0<\epsilon<1$, retain labels with $\epsilon\le x_p\le1$ and use masses
$$
  m_*=R=1+\log((1-t)/t),\qquad m_p=g_p/(1-tx_p).
$$
Define the projected fraction by
$$
 \frac{t\sum_j m_j|\langle f,v_j\rangle_\pi|^2}{\|f\|_\pi^2}.
$$
Here $R$ includes primes and the invisible semiprime volume. The other masses tend weakly to $d\nu_t(x)=dx/(x(1-tx))$ on $[\epsilon,1]$ by the fixed-field harmonic law. Hence for A084's smooth radial coefficient this is precisely its separate projection in the limit $Y\to\infty$, then $\epsilon\downarrow0$. **Only that order of limits is used.** The bounds below apply to the displayed quadratic form for all arrays. We do not assume the actual semiprime distribution against arbitrary arithmetic arrays matches this model, or that the untested tiny factors in a physical count are absent.

### A nonnegative limiting kernel, including the diagonal

The supremum is the norm of the finite Gram operator with kernel $t\langle v_i,v_j\rangle_\pi$ acting with column masses $m_j$ (the two products of an operator and its adjoint have the same norm). Uniformly on the fixed label interval,
$$
 \pi(p\mid d)/g_p=1-x_p+o(1),\qquad
 \pi(pq\mid d)/(g_pg_q)=(1-x_p-x_q)_++o(1)\quad(p\ne q).
$$
Indeed factor out $h(p)$ or $h(p)h(q)$, use [A069](pass-069.md)'s uniform scaled $G$ asymptotic and omit the factored primes from the remaining indices at relative cost $O(1/p+1/q)$. Thus the prime-to-label entry without $t$ tends to $x$, and the distinct-label entry is
$$
    1-(1-x)-(1-y)+(1-x-y)_+=(x+y-1)_+ .
$$
The same-label diagonal **after multiplication by its mass** is instead $(1-x)/(1-tx)+o(1)$, by expanding $v_p^2$. It cannot be estimated by just the continuous kernel.

Take a positive comparison function $h_*=1,\ h(x)=xH(x)$ with $H(1)=1$. By the weighted row-sum bound (Schur test), an upper $\lambda$ follows if for $0\le x\le1$
$$
 t\left(R+\frac{1-x}{1-tx}H(x)
       +x\int_0^1\frac{(1-u)H(1-xu)}{1-t(1-xu)}\,du\right)
                   \le \lambda H(x).                              \tag{4}
$$
For a label row divide by $x$, using $y=1-xu$ in the off-diagonal integral from $1-x$ to 1. At $x=1$ the same inequality is the atom row. On a fixed $[\epsilon,1]$ the comparison is bounded away from zero. Taking absolute values of the finite Gram entries costs only $o(1)$ in these row sums because the limiting entries are nonnegative, the total label mass is bounded there, and the continuous kernel integrals converge uniformly by equicontinuity. Extending the positive off-diagonal integral down to the full interval only enlarges the bound. This proves the asserted order of limits.

For an arbitrary two-index coefficient array the projected first fraction is the first quadratic form averaged over the second index with its $\pi$ law, divided by the combined squared norm, and vice versa. Equivalently apply the one-side estimate to every column, then every row. Thus the bounds **add** even without factorization. Sums of nonnegative square weights give cost-weighted averages. For smaller fixed radii use the endpoint certificates below: all terms on the left of (4), including $tR$ since $(tR)'=1+\log((1-t)/t)-1/(1-t)>0$, increase for $0<t\le1/6$. This is a model comparison only; it does not give endpoint distribution estimates.

### Rational certificate for (4)

The following $H$ polynomials are in increasing powers, scaled by $10^{11}$. Upper-bound the logarithm by its odd series with positive geometric tail, and $1/(1-ty)$ by $\sum_{j=0}^{11}(ty)^j+(ty)^{12}/(1-t)$. As $H>0$, this enlarges the integral. Its resulting polynomial $J(x)$ uses $\int_0^1(1-u)u^k\,du=1/((k+1)(k+2))$. Clear $1-tx$; the routine `pos` checks the minimum Bernstein coefficient on $[0,1]$, so positivity of that number proves positivity throughout.

~~~python
from math import comb
from fractions import Fraction as F
def add(a,b):
 return [(a[j] if j<len(a) else 0)+(b[j] if j<len(b) else 0)
         for j in range(max(len(a),len(b)))]
def mul(a,b):
 g=[0]*(len(a)+len(b)-1)
 for i,r in enumerate(a):
  for j,s in enumerate(b):g[i+j]+=r*s
 return g
def pos(g):
 n=len(g)-1
 return min(sum(g[k]*F(comb(j,k),comb(n,k)) for k in range(j+1))
            for j in range(n+1))
def check(t,lam,cs):
 t=F(t);lam=F(lam)
 v=1-2*t
 R=1+2*sum(v**(2*k+1)/(2*k+1) for k in range(100))+2*v**201/(201*(1-v*v))
 H=[F(a,10**11) for a in cs]
 assert sum(H)==1 and pos(H)>0
 A=mul(H,[t**j for j in range(12)]+[t**12/(1-t)])
 J=[sum(A[j]*(-1)**k*comb(j,k) for j in range(k,len(A)))*F(1,(k+1)*(k+2))
    for k in range(len(A))]
 U=add(mul(H,[lam-t,t-lam*t]),mul([R]+J,[-t,t*t]))
 assert pos(U)>0

check('.16666','.53446510',[118241137559,-17461244753,-949037695,203581074,
                          -41725029,8790356,-1782717,315198,-33993])
check('.12499','.44011022',[116850878766,-17889948503,1269720411,-281209948,
                          61742412,-13616279,2907251,-533344,59234])
check('1/6','.53447910',[118241336591,-17461095812,-949460293,203670402,
                       -41742781,8794015,-1783439,315323,-34006])
check('1/8','.44013465',[116851250355,-17889967078,1269288278,-281112777,
                        61720281,-13611287,2906158,-533141,59211])
~~~

**Mutual checks.** A2 checked A1's actual overlap partition, small-semiprime tag, direct shape transfer, interval arithmetic, ordered multiplicities and exact lower replay. A1 checked A2's shifted coefficient responses, diagonal term, Schur row comparison, nonseparable extension and all four positive Bernstein certificates. Both approve.

**Milestone 50/100 (+0).** The new nonlinear calculation pays part of the cap-two overlap gap; the model calculation explains why separate square projections alone stop short. The additional semiprime losses for a genuine pair are unpriced. Stop at 085 for the shared council and fresh handoff.
