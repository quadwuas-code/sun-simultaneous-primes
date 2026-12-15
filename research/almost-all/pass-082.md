# A082: A stronger selected square-box lower and a universal small-union obstruction

## A1. Move to the longer full-box level, then price the complement

Use exactly [A081](pass-081.md)'s square box, selected $E$, $C^*=B+S+o(1)$ with $\sigma=.16,\ \tau=.005$. We get
$$
 x(E)+B(E)+S(E)\ \ge\
        3.678-11.269\big(1-\omega(E)\big)-o(1).                 \tag{1}
$$
This is positive with fixed slack above local mass $.674$. In the whole box, absence of pairs forces the **same** blind-plus-signed mass to be at least $3.678-o(1)$, up from $.444$ in [A080](pass-080.md). This does not approach an individual-row assertion: the upper in A081 is still larger and (1) loses force on small selected sets. In particular we did not multiply a global margin by the mass of a failed set.

### The signed credit before any shape deletion

Keep $z=.04165,\ y=.150,\ b=.19995$ and put $c(a)=(y-a)_+/b$. On the squarefree $Y^z$-rough norms form the **unclipped** weight $1-\sum_{p\mid Q}c(a_p)$. Let $T(F)$ be its sum against $\Theta(P)\log Q/\mathcal N$ on rows $F$, with zero weight off this support. With the linear sieve functions $l,H$ of [A077](pass-077.md),
$$
 \begin{aligned}
 T(\mathrm{all})&\ge\frac{2l(D/z)}D-
 \int_z^y\frac{2c(a)H((D-a)/z)}{a(D-a)}\,da-o(1)
 >7.674-o(1),\qquad D=.24990,\\
 T(F)&\le\omega(F)\left(\frac{2H(d/z)}d-
 \int_z^y\frac{2c(a)l((d-a)/z)}{a(d-a)}\,da\right)+o(1)
 \le 11.269\omega(F)+o(1),\qquad d=.16660 .
 \end{aligned}                                                     \tag{2}
$$
For the first line **only**, use [A067 (2)](pass-067.md) on the full $m=1$ box; there is no row multiplier. Its norm divisibility law $g_*$ conditioned on $P$ a unit is exactly $2(p-2)/(p(p-1))$ at split primes, zero otherwise. Hence $\prod_p(1-g_*(p))/(1-1/p)=F_1$ by the same local counting, and the area times $F_1$ is asymptotic to $\mathcal N$. The fixed-class prime theorem gives dimension one and tagged harmonic measure $da/a$. Run [A074](pass-074.md)'s rough lower and tagged uppers at $D$ and $D-a'$ for each fixed bin $[a,a')$, respectively. Use the complete linear sieve functions as in A077. The pre-sieve and the summed tags use only level $D+o(1)<1/4$ and divisor/log-power coefficients.

The second line instead uses [A071 (3)](pass-071.md)'s **row** level with A074's law. Take a rough **upper** and subtract tagged **lowers**, now with level $d-a'$ after the tag. Use zero for a lower at ratio $\le2$. This applies with absolute total error on arbitrary $F$ by the same row argument; excluded rows in an upper on $T(F)$ can be paid using the trivial log-power bound and A074's arbitrarily small log-exceptional proportion. In both lines omit the tag prime from the sieve, refine fixed bins after the limit, and discard rough repeats by A074. Replacing $\log Q$ by $L$ costs $o(1)$: on rough support the number of charges is bounded and the unweighted rough upper in the same units is bounded. We have not used an upper on a clipped sum in place of an upper on this signed test.

### Subtract the previously removed shapes at their full prices

Use $T(E)=T(\mathrm{all})-T(E^c)$ and (2). Clipping increases $T(E)$ to the original marker sum before deletions. The orders $\ge5$ cost at most $2.292+o(1)$ by [A075](pass-075.md); the excluded semiprime strip costs at most $.358+o(1)$ by [A076](pass-076.md). For orders 3 and 4 with a product of two primes $\le Y^{1/6}$, apply A080's ordered pair integrals now with **the original** $y,b$: $u=2y-b=.10005,\ v=3y-b=.25005$. Indeed $s\in(u,1/6]$ implies $s-z<y$ and $0<v-s\le y<(1-s)/2$, so its third-factor correction applies. The loss is below $1.346+o(1)$. All three losses are absolute and none is scaled by $\omega(E)$. Subtraction from $7.674$ gives (1).

### Outward replay

For the pair integrals run A080's code with $.150,.19995$ in place of $.123375,.120075$ and $N=512$; the two integers before its assertions are $79642099209,144365082103$. Their sum times $2000/(333\cdot10^{12})$ is below $1.346$. For (2) the upper tag integral uses left charge and right-end residual denominator; the lower reverses these choices. The delay arrays bracket as in A077.

~~~python
M=100000;T=10**12
up=lambda a,b:-(-a//b)
l=[0]*(6*M+1);h=l.copy();L=[T]*len(l);H=L.copy()
for i in range(2*M+1,len(l)):
 j=i-M
 l[i]=l[i-1]+L[j-1]//j
 h[i]=h[i-1]+up(H[j],j-1)
 if i>3*M:
  L[i]=L[i-1]+l[j-1]//j
  H[i]=H[i-1]+up(h[j],j-1)
D,d,Z,Y,B=24990,16660,4165,15000,19995
G=2*M*l[6*M]//D
U=up(2*M*H[4*M],d)
for i in range(Z,Y):
 G-=up(2*M*(Y-i)*H[up((D-i)*M,Z)],B*i*(D-i-1))
 U-=2*M*(Y-i-1)*l[(d-i-1)*M//Z]//(B*(i+1)*(d-i))
assert (G,U)==(7674302675240,11268193229944)
~~~

## A2. The proposed small-loss test cannot hold on every row

Keep exactly [A081 A2](pass-081.md)'s smooth pre-marker masses $T_2,U$. We have the individual upper and, on [A080 A2](pass-080.md)'s fixed legal cells and rectangles, the ordinary mean lower
$$
 \frac{T_2+U}{J_r}<42.463,\qquad
 \frac{1}{|\mathcal R|}\sum_{r\in\mathcal R}\frac{U}{J_r}>1.072
$$
for sufficiently large $X$. In fact the lower uses only $i\le4,j=3$. Hence **more than $1.93\%$** of ordinary rows have $U>.2541J_r$ by $(1.072-.2541)/(42.463-.2541)>.0193$. This rules out a *universal* upper at either the old $.2041$ or the new $.2541$ threshold. It does **not** rule out a small loss on a selected failing set, nor show that a row with a large loss lacks cap-two offsets. The pointwise upper is not remotely close to the sufficient threshold. No row here is claimed to have or lack a genuine prime pair.

### A prescribed response to tagged factors on both sides

Use the coupled [A071](pass-071.md) square **root** $F_u$ with rough floors $.103,.060$, normalized to one on the rough support, and $t=.4989/2$. In the independent model its second moment is $1/G_u$, with $G_u/(L V_{w_0})^2\to B(u)$. Introduce all single labels on $P,Q$ from their respective floors up to exponent $t$, with the original individual A075 charges $c_j$ and indicators $I_j$; these labels are distinct from the rough labels. On each fixed exponent bin with upper endpoint $a'_j$ choose a constant $0\le b_j\le 1-\sqrt{1-c_j}$ uniformly in the bin; use zero when $a'_j=t$. Set
$$
 s_X=\sum_j b_j g_j,\qquad
 F=(1-s_X)F_t+\sum_{j:\,b_j>0} b_j (g_j-I_j)F_{t-a'_j}.
$$
On the actual rough support $F=1-\sum_j b_j I_j$. For $D<1$ the sum subtracted is at most $1-\sqrt{1-D}$ since $c\mapsto1-\sqrt{1-c}$ has increasing derivative and vanishes at zero, and the omitted charges are nonnegative. Thus $F^2$ majorizes **the entire selected weight**, counting the union once, with no separate price on its overlap. Outside the support the square is nonnegative.

Each root term is supported at $t$, so its square fits A071's $.4989$ product. Its absolute coefficients have only an extra divisor factor and bounded tag harmonic sums; the same pre-sieve, conditional-to-independent coupling and CRT errors apply. The tag labels are independent in the model, not asserted independent on physical offsets. Orthogonality gives the exact second moment
$$
 (1-s_X)^2/G_t+\sum_j b_j^2 g_j(1-g_j)/G_{t-a'_j}.
$$
After A071's normalization use $B$ in place of $G$ and $da/a$ for the tagged harmonic measure. The following upper replay uses [A075](pass-075.md)'s $N=40000,S=10^{12},z=4120,w=2400,T=19956,d=600N(N-1)$ and its functions `up,vol`. Here $c$ in the code is the scaled $b_j$, capped using the volume to limit its second-moment price. The single charges decrease on this range; $s,h$ bracket the limiting $s_X$.

~~~python
from math import isqrt
lo=vol(z,w);t=T//2
B=[i*i*lo[i]//(N*N) for i in range(t+1)]
s=h=R=0
for j in range(w,t):
 a=j+1
 for q in range(2):
  if not q and j<z:continue
  f=238*N*N-828*N*a if q else 144*N*N-666*N*a+522*a*a
  c=min(S-1-isqrt((d-f)*S*S//d),4*B[t-a]*S//(5*B[t]))
  if c<=0:continue
  s+=c//a; h+=up(c,j)
  R+=up(c*c,j*B[t-a])
assert (B[t],s,h,R)==(16611099517,193099916874,193146904654,3266168874062)
assert up((S-s)**2,B[t])+R==42462113939735
~~~

### Force part of the union with a genuine three-prime norm

Take an **ordered** norm triple with two smaller exponents $x<y$ both above $.110$ and largest $1-x-y+o(1)>y$. The largest incurs zero charge and there are no marker primes. Put $q(x)=(238-828x)_+/599.985$, $p_1(a)=(.301-a)_+/.50495$. On the squarefree gross support, the unclipped expression
$$
               1-q(x)-q(y)-\sum_{p\mid P} p_1(\log_X p)
$$
lies below the $i\le4,j=3$ part of $U$ per offset. Indeed five linear primes already cost one eventually. With at most four, [A079 A2](pass-079.md)'s incident-pair bound gives $P_0\le\sum p_1$ for the **original** charge, so positive contributions pass the original $D<1$ and neither balanced-five exclusion applies.

Use fixed, separated-by-order bins as in the replay. In [A060 A1](pass-060.md)'s **inner** construction at $\theta=.3319$, put the two smaller prime-ideal slots in the indicated bins, the largest last and use divisor of multiplicity **one**: the first two slots are assigned in just one order, the last exceeds both by the bin cuts. For the first product $A$ keep $NA\ge3X^{1/3}$ on the balanced part and $NA\le X^{1/3}$ on the giant part. The bins already ensure $NA\le X^{1-.110}$, and each of the first slots is below $X^{2/3}$. The omitted transition has zero limiting volume. The quotient $\log N\mathfrak p_{\rm last}/\log(3X/NA)$ is at most one. Use this inner weight on the **positive part first**, then lower by the signed expression, so no signed majorization is implicit.

The fixed bins on the first two slots leave A060's switched proof unchanged: in the balanced case the first product and last slot are each $\gg X^{1/3}$, so the two-bin restriction stays in one coefficient; in the giant case it stays in the short complementary coefficient, with no new cut on the last slot and $.499-.3319-1/6>0$. The fixed-ray calculation gives volume $dx\,dy/(xy(1-x-y))$ with A080's cell unit. Repeated primes cost $O(X^{1-.103+o(1)})$ by the linear injectivity and norm representation bounds, harmless here. For the gross linear rough condition the lower price is at least $4.811864617710$ by [A065](pass-065.md). For each $p_1$ tag through $.301$, the residual upper at level $\theta-a$ has price $2/(\theta-a)$ since $(\theta-a)/.103<3$; below ratio one relax the sieving floor. Use the upper bin endpoint for the level. These tagged sums use the same switched divisor-weighted remainder, omitting the tag itself. Thus per unit volume use the lower
$$
 4.811864617710(1-q(x)-q(y))
               -\int_{.103}^{.301}\frac{2p_1(a)}{a(\theta-a)}\,da.
$$
We retain only bins giving a positive certified lower. With width $1/M$ and bin indices $a,b$ the test $a+2b+3\le M$ ensures the last exponent exceeds the other two, since $Q>X$. The denominator upper uses the right endpoints on the two smaller exponents and the left endpoints in their complement.

~~~python
N=10000;S=10**12
up=lambda a,b:-(-a//b)
A=4811864617710
debit=sum(up(2*N*(3010-i)*S*2,10099*i*(3319-i-1)) for i in range(1030,3010))
assert debit==3117561343643
M=1000
q=lambda i:max(0,238*M-828*i)
d=599985
v=r=0
for a in range(110,334):
 for b in range(a+1,(M-a-3)//2+1):
  u=(A*(d-q(a)-q(b)))//d-debit
  if u<=0:continue
  r+=S*M//((a+1)*(b+1)*(M-a-b))
  v+=u*M//((a+1)*(b+1)*(M-a-b))
assert (r,v)==(1297214845700,1072451163610)
~~~

### Remove row weights on a lower, not just an upper

Lift the fixed squarefree modulus through primes $p\le T_0$ as in A080 and sum all legal lifts of the offset. In each lifted row class $c$, that calculation gives a lower in the truncated unit $J_{c,T_0}$ times $\prod_{p>T_0}\bar f_p$. Smooth **minorants** now approximate the row interval from inside. To replace $J_{c,T_0}$ by the true individual $J_r$ one needs more than the minimum comparison for upper bills.

Outside a fixed set of primes, $f_p(r)/\min_u f_p(u)$ is one unless $p\mid n(n+1)$ and is always $\le1+C/p$, $n=mr^2$. The mean of the product of those latter upper factors for $p>T_0$ differs from one by $o_{T_0\to\infty}(1)$ after taking the large-$X$ limit. Indeed expand over nontrivial squarefree $d\ll X^2$ with primes above $T_0$. In a fixed lift the divisibility has at most $3^{\omega(d)}$ residue classes modulo $d$ by the two polynomials $r,r^2m+1$. Thus the mean excess is at most
$$
  \prod_{p>T_0}(1+3C/p^2)-1+
  O_{T_0}\left(X^{-1/2}\sum_{d\ll X^2}(3C)^{\omega(d)}/d\right).
$$
The latter sum is at most a log power by the Euler product. Since the minimum and mean tails tend to one as in A080, the mean positive part of $J_r/J_{c,T_0}-1$ tends to zero in this order of limits. The first upper in this pass bounds the resulting loss in the ordinary mean by $42.463$ times that positive-part mean. This gives the asserted lower, with fixed slack, on the very same normalized rows. It gives no such lower on an arbitrary small selection.

**Mutual checks.** A2 checked A1’s full-box and complementary levels, split law, sign, both delay prices and recalculated pair integrals. A1 checked A2’s centered square, ordered triple switch, original charge, tail removal and both integer replays. Both approve.

**Milestone 50/100 (+0).** A1 raises the necessary mass on the exact retained square-box sample. A2 shows why the small absolute union target cannot hold universally. Neither supplies two primes for every input.
