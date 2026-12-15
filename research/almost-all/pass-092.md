# A092: An exact sign exchange and a composite-norm price comparison

## A1. Preserve A090's signed bill; exactly locate the positive side of an exchange

Keep [A090](pass-090.md)'s $dB$, $x$ and **the same two-composite support**. The exchange below preserves the **signed total** $C$ to $o(1)$ but not its absolute denominator. Take
$$
 \theta=.3333,\qquad z=.15275,\qquad t=.12495,\qquad U=H_{Q,t}^2
$$
using [A069](pass-069.md)'s norm root. We construct a short linear weight $J(P)$ equal to one if every factor is $\ge Y^z$, nonpositive otherwise on the retained sample. On both composites denote by $B_+,B_-$ the integrals of $(J(P)U(Q))_+,(-J(P)U(Q))_+$ respectively. Then
$$
 B_+-B_-=C+o(1)=x-1+o(1),\qquad
 B_+=a+x+o(1),\quad B_-=a+1+o(1),\quad 15.4128<a<20.4145.       \tag{1}
$$
Here $a$ may vary with $Y$. In particular
$$
 \liminf\frac{B_+}{B_++B_-}>.48428,\qquad
 \boxed{\liminf\frac{B_+}{B_++B_-}\ge.4882\ \Longrightarrow\
                   \liminf x>.0125.}
$$
The second is an **open** test; it would imply $C>-.9875$ eventually with slack. This is not the $.4945$ test on the original absolute weights. The small numerical gap is a normalization effect, **not** a measure of proximity to a proof. Even $x=0$ algebraically permits a share above $.48428$.

### Manufacture the exact sign split

Here are details establishing the short weight without needing a pointwise formula for a particular implementation of the linear sieve. For the independent linear divisibility model of A069 put $T=L V_w$. We require $T\,\mathbb E J=1$ on the large primes $p>w$. First obtain a lower sieve with scaled expectation **above** one.

Use [Heath-Brown, Corollary 5.1, (1.2) and (5.8)](https://arxiv.org/pdf/math/0209360#page=36) with all primes, $\omega(p)=1$, $y=Y^\theta$, cutoff $Y^z$. We use the **lower conclusion of the corollary**, not the inequality printed for $M^-$ immediately before it. The dimension condition follows from Mertens; $2<\theta/z<4$. On any probability-scale nonnegative array $v$ on the residues modulo $\operatorname{lcm}(1,\ldots,\lceil y\rceil)$, **without fixing its mass**, this gives
$$
  \sum_{n\ {\rm rough}}v_n+
  \sum_{d\le y}\Big|\sum_{d\mid n}v_n-1/d\Big|
   \ \ge\ \frac{2\log(\theta/z-1)/\theta+o(1)}L .
$$
Here rough means no prime below $Y^z$. For rational arrays realize arbitrary multiplicities by distinct positive representatives of each residue and divide by the common denominator taken as the sieve size parameter. The $d=1$ remainder covers the mass error. Extend by continuity; enlarging the error sum only helps.

By finite linear programming duality there are real $|\lambda_d|\le1$ such that $\sum_{d\mid n,d\le y}\lambda_d\le1_{\rm rough}$ pointwise and $\sum\lambda_d/d$ is at least this lower bound. Indeed minimize the displayed objective over $v\ge0$, writing each absolute error as the sum of its two slack variables with signed difference fixed. Average the dual inequality for a uniform residue **conditionally on all prime-hit indicators below $Y^z$**. Each $d$ contributes the monomial for $e=\prod_{p\mid d,p<Y^z}p$ times $e/d$, by CRT including powers. Thus the compressed coefficients are $O(\log Y)$ by the harmonic sum, on squarefree $e\le y$ only.

Set the indicators through $w$ to zero. This discards only nonpositive values in the full expectation, so its remaining $T$-scaled expectation is at least $2\log(\theta/z-1)/\theta+o(1)>1.003$. The constant coefficient is at most one and bounded below by a fixed positive number: the positive part is bounded by this coefficient times the rough indicator, whose scaled mean tends to $e^{-\gamma}/z$ by Mertens. Divide by the constant coefficient; the result $J_0$ is one on rough points, nonpositive elsewhere. Its scaled mean lies between $1.003$ and a bounded constant for large $Y$.

Finally put $N=(H_{P,.14}-H_{P,.07})^2$ with A069's linear roots. It is zero on rough points and $T\mathbb E N\to1/.07-1/.14$ by orthogonality. Set
$$
               J=J_0-\frac{T\mathbb E J_0-1}{T\mathbb E N}\,N .
$$
This preserves both sign requirements with bounded multiplier, costs at most level $\theta$ and gives the required scaled mean exactly.

### Transport and locate both bills

Apply [A067](pass-067.md)–[A069](pass-069.md) as for A090, with levels $\theta,2t$ and slack for the pre-sieve. Compressed coefficients and those of $N$ cost at most a log times a fixed divisor power. In detail $|J|\ll L\,\tau(P)^2$ on physical points and the same bound with $2^{\#\mathrm{hits}}$ in place of $\tau$ in the model. Thus A069's repeat and coupling bounds still absorb the extra log, and A090's signed pre-sieve applies. The three integrals of $JU$, $1_{P\ {\rm prime}} U$, $J1_{Q\ {\rm prime}}$ are $1/t,1/t,1$ up to $o(1)$, respectively. This proves the first identity of (1).

For the positive part the linear factor is **exactly** the rough indicator. Let $V(R)$ be [A091](pass-091.md)'s unordered prime volume sum at floor $z$ and exponent total $R$, and let $p$ denote the $dB$ mass of rough $P$ with genuine prime $Q$. We have
$$
        a=(V(1)-1)/t-p,\qquad 1-o(1)\le p\le 2/\theta+o(1).
$$
Indeed the linear sieve at this floor against prime norms with level $\theta$ gives the stronger lower $2\log(\theta/z-1)/\theta-o(1)$ and the stated upper, by [A076](pass-076.md)'s prime-side sieve normalization and [A066](pass-066.md)'s full-width genuine-norm level. Repeats on this fixed floor are negligible. The mass of rough **composite** $P$ against $U$ without excluding prime $Q$ is $(V(1)-1)/t+o(1)$ by [A084](pass-084.md), [A088](pass-088.md)'s direct fixed-slot transfer: through six factors, least slot in $[z,1/3+o(1)]$ for three or more, norm test at $.2499$. From it subtract $p-x$ since $U$ is one on primes. This gives (1), without inserting a prime norm into any selected composite-composite population.

### Replay

Use A091's recurrence $RV(R)=1+\int_z^{R-z}V$ for $R\ge z$, with empty integral if necessary. In bin $j$ the lower uses full bins through $j-Z-1$, the upper through $j-Z$, $Z=zN$.

~~~python
from fractions import Fraction as F
N,S,Z=200000,10**12,30550
l=[0]*(N+1); h=l.copy()
a=b=0
for j in range(Z,N+1):
    if j>=2*Z:b+=h[j-Z]
    l[j]=(N*S+a)//(j+1)
    h[j]=(N*S+b+j-1)//j
    if j>=2*Z:a+=l[j-Z]
r=F(3333,10000); t=F(12495,100000)
q=1-2*F(Z,N)/r
assert 4*(q+q**3/3)/r>F('1.003')
assert (l[N],h[N])==(3675615543483,3675735860191)
m=(F(l[N],S)-1)/t-2/r
M=(F(h[N],S)-1)/t-1
assert m>F('15.4128') and M<F('20.4145')
assert m/(2*m+1)>F('.48428')
eta=1-2*F('.4882')
assert (1-eta*(2*M+1))/(1+eta)>F('.0125')
~~~

## A2. An unsigned comparison on composite norms, with both prices on the same grid

Keep [A090 A2](pass-090.md)'s original $.499$ cell and ordinary row means with $J_r$ **inside**. In addition to $G,H$ on actual prime $Q$, form $G_c,H_c$ by changing only the norm condition to

$$
       Q\ \text{composite},\qquad P^-(Q)\ge X^{.040}.
$$

Keep squarefree $P$, floor $.103$, the $.1635$ half-marker $W_P$, and exactly the same bins in $f=h-2B/3$. Thus $H_c/G_c$ is the mean of the **nonnegative** price $f$ among marked offsets on this composite-norm population. No root, signed projection or prime norm occurs in its definition. Write $r=(h_0-2b_0/3)/g_0$ for the unconditioned linear ratio, **not** the row variable here. We obtain
$$
 .965346<r<.965792,\quad
 \liminf H_c/G_c>.8324,\qquad
 \boxed{\liminf H_c/G_c\ge.96525\ \Longrightarrow\
    \limsup(H-.98G)<-.00305,\quad\liminf x>.05294.}
$$
The implication asks for a **lower** on the composite-norm price: the more it absorbs, the less remains for prime norms. The target is below the lower endpoint of the benchmark; neither that benchmark nor the $.8324$ result establishes it.

### Center before applying the two sieve prices

Let $G_z=G+G_c,\ H_z=H+H_c$ for the full $.040$-rough norm sample. With $\delta=.2489$ take outward lower and upper sieve prices
$$
 l=14.035673861783,\qquad u=14.037302315758 .
$$
Up to $o(1)$,
$$
 g_0l\le G_z\le g_0u,\qquad |H_z-rG_z|\le r(u-l).
$$
Indeed $W_P(f-r)$ is $-r$ on prime $P$ and nonnegative on every composite by A090. Its positive and negative parts **each** have volume $r$, not $rg_0$. Apply [A088](pass-088.md)'s underlying direct distributions in each fixed lift on each of these finite linear shapes (A090's original fixed bins). Sieve the norm at $\delta$, using the conditional $g_*$ and [A053](pass-053.md)'s delay functions as in [A084](pass-084.md) with the roles of the sides interchanged. The cell unit follows from [A038](pass-038.md)'s local product. These are inequalities between nonnegative counts before subtraction. No norm-squarefree restriction is necessary. The individual two-label square at radius $.040$ on both sides gives $G_z\le2/.040^2+o(1)$ **per row** in $J_r$ units by [A071](pass-071.md); all other bounded weights here are dominated by a fixed multiple of this. Thus [A088](pass-088.md)'s fixed-lift tail comparison applies to the physical counts.

Using [A086](pass-086.md), [A087](pass-087.md) and [A090](pass-090.md),
$$
 2.494819696238-o(1)\le G\le6.01308+o(1),\qquad
 53.3192<G_c<56.8488
$$
for sufficiently large $X$ in the latter pair. For an unconditional upper on $H-rG$ price only the composite overcharge $W_P(f-1)$ on linear composites, whose volume is $1-g_0+h_0-2b_0/3<.855394$. The direct switch upper for genuine prime $Q$ on these nonnegative shapes is $2/\delta$ by A084. Hence
$$
 H-rG\le .855394(2/\delta)+(1-r)G-x+o(1).
$$
It follows that $\limsup(r-H_c/G_c)$ is at most
$$
 \frac{.855394(2/\delta)+.034654(6.01308)+.965792(u-l)}{53.3192}<.13285 ,
$$
giving the stated actual lower. Conversely, put $A=H_c/G_c$. The exact equality
$$
 H-.98G=(H_z-rG_z)+(r-A)G_c-(.98-r)G
$$
gives, if $\liminf A\ge.96525$, an upper limit of at most
$$
 .965792(u-l)+.000542(56.8488)-.014208(2.494819696238)<-.00305.
$$
Now $x\ge G-H$ gives the claim. This is a whole-cell sufficient test, not a density-to-individual transfer.

### Outward replay with the original rebate held fixed

Run [A053](pass-053.md)'s delay recursion through $7N$ with $N=100000,S=10^{12},t=24890,z=4000$. Then $(2N\,l_{\lfloor tN/z\rfloor}/t,\ 2N\,H_{\lceil tN/z\rceil}/t)$ rounded down and up in its scaled units give exactly the displayed prices. For the volume recursion reset $z=10300,y=16350$ through six factors. The lower and upper scaled sums $g_0,h_0$ are $(4227249640346,4227559913310)$ and $(4789653807109,4790243215517)$ respectively.

For $b_0$ refine each original bin into $m=3$ equal subbins for integration **only**. For coarse pair sum $h$ and subindices $i,j$, the fine sum is $mh+i+j$ and the complement lies in bins $r,r+1$ in the code below. Each harmonic weight is bounded at the appropriate endpoint. Apply $1/(AB)=(1/A+1/B)/(A+B)$ to the two endpoint indices; the two prefix differences are for both slots large (ordered, then halved) and one small (small first, with half-marker). Keep the old coefficient $(3998-h)/4000$ throughout. The remaining slots follow A090's recursion, using opposite endpoints for upper versus lower.

~~~python
from itertools import product
def rebate(m,hi):
 N,S,z,y=4000*m,10**12,412*m,654*m
 q=(lambda a,b:-(-a//b)) if hi else (lambda a,b:a//b)
 choose=max if hi else min
 Z=[0]*(N+1)
 for j in range(y,N+1): Z[j]=q(N*S,j+1-hi)
 L=Z.copy()
 for k in range(2,6):
  U=[0]*(N+1)
  t=0
  for j in range(k*y,N+1):
   if hi:t+=Z[j-y]
   U[j]=q(t,j+1-hi)
   if not hi:t+=Z[j-y]
   L[j]+=U[j]
  Z=U
 J=L.copy()
 for j in range(1200*m,2361*m):
  J[j]+=sum(q(choose(L[j-a-1],L[j-a]),2*(a+1-hi)) for a in range(z,y))
 R=[[0] for i in range(m)]
 for k in range(m):
  for j in range(4000):R[k].append(R[k][-1]+q(S,max(m*j+k+1-hi,1)))
 def f(i,l,h):return R[i][h+1]-R[i][l]
 B=0
 for h in range(1640,2799):
  for i,j in product(range(m),repeat=2):
   r=N-m*h-i-j-2
   a=f(i,654,h-654)+f(j,654,h-654)
   b=f(i,412,653)+f(j,h-653,h-412)
   t=a*choose(J[r],J[r+1])+b*choose(L[r],L[r+1])
   B+=q((3998-h)*t,8000*S*(m*h+i+j+2*(1-hi)))
 return B
assert (rebate(3,False),rebate(3,True))==(1061400521619,1062889532477)
~~~

**Mutual checks.** A2 checked A1’s linear sieve source, duality, CRT compression, presieve, sign split and both numerical bounds. A1 replayed A2’s delay arrays, three-way rebate refinement and ordinary normalization, checking the centered signs and limits. Both approve.

**Milestone 50/100 (+0).** The exchange does not settle the sign imbalance. The actual composite-norm ratio lower falls short of its sufficient threshold. Neither result forces simultaneous primes.
