# A080: Remove every low composite divisor and price the marked row populations

## A1. No composite norm divisor at the entire row level

Keep [A079](pass-079.md)'s **original** $C_{\rm rem}$ ($m=1$, $P$ genuinely prime, original $W$, two through four factors on $Q$, smaller semiprime factor exponent above $.047$). Retain only those terms with
$$
                  pq>Y^{1/6}\quad\text{for all distinct primes }p,q\mid Q.
$$
Call this $C^*(E)$. A further restriction $C^\circ(E)$ requires a prime factor in $[Y^{.05},Y^{.48}]$. Then, uniformly in the selected rows,
$$
 \begin{aligned}
 x(E)+C^*(E)&\ge 2.631\,\omega(E)-2.187-o(1),\\
 x(E)+C^\circ(E)&\ge 2.631\,\omega(E)-2.564-o(1).                      \tag{1}
 \end{aligned}
$$
Thus the **first** whole-box necessary residual when $x=o(1)$ is $.444-o(1)$, slightly above [A075](pass-075.md)'s $.436$ even though **all** terms having any composite divisor up to the row level are gone. The second version leaves $.067-o(1)$ in a smaller common prime-factor band. These constants are not proportional to $\omega(E)$, nor are the two bills additive. On the narrower support choose the smallest prime in the band to label each term just once; it is one of the first two factors. It splits modulo four ($p\equiv1\bmod4$), since an odd inert prime dividing a sum of squares would divide both coordinates, contradicting squarefreeness.

### The pair price

Use A079's first temporary tilt $y=.123375,b=.120075,z=.04165$, and put $u=2y-b=.126675,\ v=3y-b=.25005$. A positive tilted marker requires the sum of any two exponents to exceed $u$ and the sum of any three to exceed $v$. This follows by keeping just those charges. If the two smallest sum to $s\le1/6$, their contribution bounds the weight above by $(s-u)/b$. Only orders 3 and 4 are relevant. Use the unrestricted [A076](pass-076.md) switch, restricted to these shapes; all new faces are null on the limiting simplex. The following bounds are for the simplex volumes **before** multiplying by $2/.333$:
$$
 \begin{aligned}
 V_3^{\rm low}&\le\int_u^{1/6} f(s)\,ds,
 & f(s)&=\frac{(s-u)}{b\,s(1-s)}\log\frac{s-z}{z},\\
 V_4^{\rm low}&\le\int_u^{1/6} f(s)
       \left(\log\frac{1-v}{v-s}
              -\frac{(s-u)(1-s)}{2y(1-v)}\right)\,ds .
 \end{aligned}
$$
Indeed order all slots, canceling the factorial. For the smaller pair integrate $1/[a(s-a)]$ from $z$ to $s/2$. For triples the remaining denominator is $1-s$. For quadruples the third exponent $c$ exceeds $v-s$; drop the additional constraint $c\ge s-a$ and integrate $1/[c(1-s-c)]$ from $v-s$ to $(1-s)/2$. The weight bound improves by $(y-c)/b$ on $[v-s,y]$, since this additional charge is mandatory and $y-(v-s)=s-u$. Throughout this interval $c(1-s-c)\le y(1-v)$; using that bound in the subtracted integral gives the stated correction.

For an outward replay take the increasing numerator and log at the right, the denominator $s(1-s)$ at the left, and lower the correction using opposite endpoints. All log arguments exceed one. The geometric bound after 90 odd powers controls the tail.

~~~python
from fractions import Fraction as F
z,y,b=map(F,('.04165','.123375','.120075'))
s0,t0=2*y-b,3*y-b
N=256; S=10**12
step=(F(1,6)-s0)/N
def up(t):return -((-t.numerator*S)//t.denominator)
def loghi(x):
 v=(x-1)/(x+1)
 a=v; f=F(0)
 for k in range(90):
  f+=a/(2*k+1);a*=v*v
 return F(up(2*(f+a/(181*(1-v*v)))),S)
v3=v4=0
for i in range(N):
 l=s0+i*step;r=l+step
 f=step*(r-s0)*loghi((r-z)/z)/(b*l*(1-l))
 h=loghi((1-t0)/(t0-r))-(l-s0)*(1-r)/(2*y*(1-t0))
 v3+=up(f)
 v4+=up(f*h)
assert (v3,v4)==(50591620488,97869214377)
assert 2000*v3*1000<304*333*S and 2000*v4*1000<588*333*S
~~~

Hence these losses total less than $.892$. In the first line of (1) subtract $.892$ in addition to A079's $2.48980+.25915$ from the gross $4.38128\,\omega(E)$. In the second line, for semiprimes use the small strip up to $.05$ in place of $.047$ at cost $<.40612$, and the balanced strip with smaller exponent above $.48$ at cost $(2/.333)\log(.52/.48)<.48074$. These are A076's two-slot integrals for the temporary marker; on the balanced strip the weight is one. For three or four factors there cannot be two below $.05$ by the pair condition. If none lie in the band, at least two exceed $.48$, impossible since $2(.48)+z>1$ and $\log Q/L=1+o(1)$. Finally divide both inequalities by $\lambda_4=.19995/.120075$ using A079's pointwise comparison to the **old** marker. This proves (1).

### Exact prime-tag transfer with multiplicity

For either retained sample let $A(Q)$ be its indicator times the original marker, zero elsewhere. Choose any fixed $z<\sigma<1/6$ and $0<\tau<\min(z,1/6-\sigma)$. Let $E_{s,t}$ be [A073](pass-073.md)'s actual $\mu_{>Y^s}*1*\Lambda_{>Y^t}$ and define
$$
                 \Delta=E_{\sigma,\tau}+E_{\tau,\sigma}-2E_{\tau,\tau}.
$$
Put $m_\sigma=\#\{p\mid Q:p\le Y^\sigma\}$ and $Z=\sum_{p\mid Q,\,p\le Y^\sigma}\log p$. **Several** primes can be visible when $\sigma>1/12$; the guarantee is that no product of two is visible. On the retained sample the respective values are
$$
 E_{\sigma,\tau}=(m_\sigma-1)\log Q-Z,\qquad
 E_{\tau,\sigma}=-\log Q+Z,\qquad E_{\tau,\tau}=-\log Q .
$$
Indeed in the first term, for a logarithm slot $p$, the missing short Möbius sum on $Q/p$ is $1-m_\sigma+1_{p\le Y^\sigma}$, since only individual visible primes occur besides 1. The full Möbius sum is zero. In the second term just the visible logarithms are absent; in both latter terms 1 is the only missing Möbius divisor. Thus $\Delta=m_\sigma\log Q$ on this sample. At $\sigma\le1/12$ the count is at most one.

By A073 (3), $\sum_{E,\Box}\Theta(P)\Delta=o(\mathcal N)$ uniformly: the three short-polynomial main terms cancel, as do the three copies of $\Lambda(Q)$. Consequently the retained mass is **exactly**, up to $o(1)$,
$$
 \frac1{\mathcal N}\sum_{E,\Box}\Theta(P)
 \left[A(Q)\log Q\,1_{m_\sigma=0}
                    -\left(1-\frac{A(Q)}{\max(1,m_\sigma)}\right)\Delta(Q)\right].
$$
This gives an alternative target in (1): the truly blind mass plus a signed compensation on the complement of the multiplicity-adjusted mask. Each visible retained term is counted once even if several primes are visible. The identity is not a saving; in particular the adjusted factor cannot be dropped from the second term.

## A2. Ordinary row coverage on the actual selected sample, including three by three

Fix squarefree $m>0$, a **fixed squarefree** $W$ and a legal pair $r\equiv a,k\equiv b\bmod W$ as in [A031](pass-031.md). Use a fixed positive-width subrectangle of $X<mr^2\le2X,\ 1\le k\le H=X^{.499}$ in the scaled variables $r/\sqrt X,k/H$. Fix any smooth nonnegative nonzero bounded offset bump compactly supported in that interval, use its integral for $I_r$, and use [A070](pass-070.md)'s $J_r=\mathfrak S_{r,W}I_r/(W L^2)$. Take **ordinary** percentages of the rows in the rectangle with $r\equiv a\bmod W$.

For large $X$, the following percentages have more than $.01J_r$ of marked mass in [A078 A2](pass-078.md)'s **actual selected sample**, additionally satisfying the indicated simultaneous restrictions. Recall this means at least $\gg H/L^2$ distinct offsets in the chosen class (constants may depend on the fixed data).

| At one and the same offset | Strict ordinary row share |
|---|---:|
| $i\le4,\ j\le4$ | $91.8\%$ |
| $i\le3,\ j\le4$ | $55.2\%$ |
| $i\le3,\ j\le3$ | $27.7\%$ |

Here $i=\Omega(P),j=\Omega(Q)$; the old $D<1$, squarefreeness, both floors, marker and five-factor exclusions are respected. These percentages are not assertions on every row or on prime pairs. In particular a sparse set selected by actual pair failure could lie entirely among the missing rows.

### Row credits and which residuals suffice

Keep [A079](pass-079.md)'s submask $.103,.065$. Let $A$ be the sum of $q_1$ and its first-two surcharge on $Q$, and $P_0$ the original linear bill. Rerun the A079 row argument at $\tau=.498$ and equal initial levels $.2992$, meeting $1.5(.2992)+.2992=.748$. Outside $O_\epsilon(X^{.498+\epsilon})$ rows we have
\[
 \sum_k\psi(1-A-P_0)_+>5.816J_r,\qquad
 \sum_k\psi(1-A)_+>13.727J_r .                                  \tag{B}
\]
All sums are restricted to the indicated cell and gross squarefree submask. In using the row argument take a smooth row cutoff equal to one on the interval of interest, extending its ends slightly inside the dyadic range; boundary intervals can first be trimmed arbitrarily little. Fixed smooth supports away from the window endpoints use the same derivative estimates as [A030](pass-030.md), [A057](pass-057.md) and A070, with no central-half requirement: one can use finitely many translated, rescaled interior cutoffs and sum the estimates. Choose $\epsilon<.002$.

Positive weight implies $j\le4$ and at most one marker prime. On any surviving desired offset either positive part is at most $1.511 M$ by A076 since $q_1\ge q_0$. The following losses suffice before this conversion:

1. **Four by four.** Use the first sum. It already enforces $D<1$ and $i\le5$. Remove $i=5$ at cost at most $.604$ per offset by A076, with the smooth weight understood.
2. **Three by four.** Use the second sum. Remove all $i\ge4$ at unit cost. Also enforce the original $D<1$. On $a\ge.065$, $q_1(a)\ge(4/3)q_0(a)$ by comparing the affine functions at $.065$ and their slopes. Thus a surviving old failure requires $P_0>1/4$. For $i\le2$ this is impossible. For $i=3$ the largest exponent is at least $1/3$ and its sum with the smallest is at least half the sum of the total exponent and the smallest, hence at least $.5515>.48$. Thus only the two smaller factors can contribute. Their combined charge including their pair is at most $.358$ (evaluate at $.103,.103$); it is below $.25$ if the second exponent is at least $.185$ (evaluate at $.103,.185$). The singles decrease on their support; the pair has its maximum at the lower endpoints or zero by the same endpoint argument as in A079. Hence to cover the old failures it suffices to bill $.144$ on triples with **two** exponents in $[.103,.185)$, since an actual old failure has $1-A\le1-(4/3)(1-.358)=.144$.
3. **Three by three.** From the second test also remove $j=4$ with at most one marker prime at cost $.513$ per offset: the raw linear sum on $Q$ gives $A\ge(4(.328)-1-o(1))/.63995$. If exclusions overlap, these are upper bills and may overpay.

All remaining shapes automatically meet A078's two five-factor exclusions. In the last two lines it is essential to enforce the old selection; just ignoring $P_0$ would not do so.

### Whole-cell upper prices, then ordinary row normalization

Use [A065 A2](pass-065.md)'s **wider** estimates in any fixed legal lifted cell modulo $d$ (squarefree multiple of $W$). The unit is $F_m I_\eta/(L^2 N_{PQ}(d))$, with $I_\eta$ the product of the offset integral and that of a smooth row majorant. The following bounds are absolute in that unit, not multiplied by the fraction of failed rows:

* For $P$ shapes use its direct level $.2489$, upper sieving $Q$ at floor $.065$ with multiplier $<8.913$. For $i=5$ the volume is $<.08752$ and for $i\ge4$ combined it is $<.649245$. For the restricted triples it is at most
\[
 \frac{\log^2(.185/.103)}{2(.630)}<.273 .
\]
Indeed the third exponent is at least $.630$, and the two small prime slots are unordered. For the restricted direct estimate split off one of the two small slots against the other two, dividing by two after ordering the small slots freely. Its exponent lies in $[.103,.185]$ inside A057's bilinear range; the restrictions on the second small prime and the complementary largest prime are individual slot cuts on the other block. Thus the divisor coefficients, zero-mode calculation and boundary treatment of [A052](pass-052.md), A065 still apply. Equivalently partition the two small exponents into fixed bins, use upper boxes and refine after taking the limit. Repeats can be dropped as before.
* For $Q$ with $j=4$ use [A064](pass-064.md)'s upper switch at A065's wider $.3319$ and upper sieve **all** $.103$-rough $P$, multiplier $<6.091$. Price zero or one small slot in $[.065,.110]$, the others above $.110$, with **full** weight in both cases. This uses A064's two separate nonnegative majorants, omitting the factor $1/2$ on the one-small case, not an upper borrowed from a different mask. The minimum exponent has only increased; the last slot, giant split and margin $.499-.3319-1/6>0$ are unchanged. The combined volume is $<1.20608$.

To see why each such upper bounds the **mean** of the corresponding row debit divided by $J_r$, repeat [A078 A1](pass-078.md)'s finite lifting for general fixed $m$. Put $f_p(r)=(1-\nu_r(p)/p)/(1-1/p)^2$, $\bar f_p$ its mean, $F_m=\prod_p\bar f_p$. For $T$ beyond the primes of $W$ take $d=W\prod_{p\le T,p\nmid W}p$. For each fixed row class $c\bmod d$ over $a$ sum the legal lifts of $b$; there are $(d/W)\prod_{p\mid d,p\nmid W}(1-\nu_c(p)/p)$, and all relevant rough offsets lift legally eventually. The identity
\[
  \frac{F_m}{N_{PQ}(d)}
       =d^{-2}\prod_{p\mid d}(1-1/p)^{-2}\prod_{p>T}\bar f_p
\]
shows that after summing lifts the unit is the truncated $J_{c,T}$ times the row integral divided by $d$, times $\prod_{p>T}\bar f_p$. The true $J_r$ there is at least $J_{c,T}\prod_{p>T}\min_u f_p(u)$. Both tails tend to one by [A022](pass-022.md)'s fixed-character estimate for $m$. Divide, sum over classes and take $X\to\infty$ first, then $T\to\infty$. Smooth majorants of the row interval may have relative integral arbitrarily close to one; take this limit last. This proves the claimed ordinary averages with fixed data.

Consequently the three mean losses are bounded above, up to $o(1)$, by
\[
 \begin{split}
  .604(.08752)(8.913)&<.472,\\
  (.649245+.144(.273))(8.913)&<6.138,\\
  6.138+.513(1.20608)(6.091)&<9.907 .
 \end{split}
\]
A failed row outside (B)'s exceptions must spend at least its stated credit minus $.020$ in row units, since $1.511(.01)<.020$. Thus the three failed proportions are at most $.472/5.796,\ 6.138/13.707,\ 9.907/13.707$ up to $o(1)$, which gives the table.

### Integer replay

Run A079's code with `T=9960; s=5984` and omit its numerical assertions. The first credit is `gross-t2-QQ2-s2-PP`, the second `gross-t2-QQ2`. Append the following; the volume recursion is [A053](pass-053.md)'s upper with **no** half-charge on the one-small slot.

~~~python
assert (gross,t2,PP,QQ2)==(42300737216693,26599294715884,2710595056115,1973933674140)
assert s2==5200476783837
def shapes(z,y):
 Z=[0]*(N+1)
 for j in range(y,N+1):Z[j]=up(N*S,j)
 out=[]
 for r in range(2,10):
  U=[0]*(N+1);B=0
  for j in range(r*y,N+1):
   B+=Z[j-y];U[j]=up(B,j)
  out.append(U[N]+sum(up(Z[N-j-1],j) for j in range(z,y)))
  Z=U
 return out
Psh=shapes(2060,2060)
assert (Psh[3],sum(Psh[2:]))==(87519302593,649244230031)
assert shapes(1300,2200)[2]==1206072277636
assert up(2*N*H[up(4978*N,1300)],4978)==8912921080708
assert up(2*N*H[up(6638*N,2060)],6638)==6090711242140
~~~

**Mutual checks.** A2 checked A1's ordered pair integrals, outward arithmetic, old-marker comparison and the corrected visible-prime multiplicity in the signed transfer. A1 checked A2's fixed-cell lifting and two switched levels, exact gross and volume replay, old-selection recovery and all three ordinary percentages. Both approve.

**Milestone 50/100 (+0).** A1 narrows a necessary residual where the linear term is already prime. A2 obtains quantitative fixed-cell coverage, not an exclusion of all missing rows or a prime pair at every start. Stop at 080 for council and handoff.
