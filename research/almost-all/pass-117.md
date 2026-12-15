# A117: Local calibration on each square row and sharper sampled estimates

## A1. What an adverse signed loss measures on a single row

Keep [A116](pass-116.md)'s **all-order** omission rule and [A114](pass-114.md)'s original signed divisor construction $U_z$ with $b_0=2z$, including its small-prime filter. Now take the ordinary average over **all sliding intervals on individual full rows**, not the old microscopic tiles. Use $1/6<\gamma<1/2$, $H=\lfloor Y^\gamma\rfloor$, $I=(t,t+H]$ inside the offset window. Normalize by [A070](pass-070.md)'s own row factor, which is bounded below by [A104](pass-104.md):
$$
 A_r=\frac{L^2}{H\sigma_w(r)},\qquad
 x_I=A_r\#\{k\in I:P,Q\ {\rm prime}\},\quad
 h_{I,z}= A_r\!\sum_{k\in I\cap\mathcal A_z}U_z(k)-(m_z-v_z).
$$
Here $\mathcal A_z$ excludes exactly the prime-$P$ sites with squarefree **composite** $Y^z$-rough $Q$, with no isolation; $v_z$ includes every composite order above this floor. One can evaluate the omission rule by first finding those composite norms, then checking their linear values. No prime-pair count is an input.

Fix $0<2\delta<\gamma-1/6$ and $0<z<\delta/2$. With the ordinary RMS norm over $(r,t)$,
$$
 \boxed{\displaystyle
 \limsup_{Y\to\infty}\|\,1+h_{I,z}-x_I\,\|_2
 \le \frac{2\rho(\delta/z-1)}{\delta}
 \le \frac{2}{\delta\lfloor\delta/z-1\rfloor!}.}                   \tag{1}
$$
Here $\rho$ is the Dickman function. Thus the error vanishes as $z\downarrow0$ **after** the arithmetic limit. This does not assert an estimate for an arbitrary moving $z(Y)$.

At $\gamma=.45,\ \delta=.14,\ z=.014$ the RHS is $<.000040$. Two consequences:

* The RMS of $(h_{I,z})_-$ has upper limit $<1.000040$. If the original full-box pair mass $x\to0$ its lower limit exceeds $.999960$, since $\mathbb E x_I\ll x+o(1)$ by bounded overlap after division by $H$ and the lower on $\sigma_w$. More precisely, $\|(1-x_I)_+\|_2\to1$ in that case, and taking positive parts is Lipschitz.
* **Open sufficient test:** if at least $.01$ of intervals in the limit inferior have $h_{I,z}\ge-.99$, then a fraction $>.00993$ in the limit inferior have $x_I\ge.005$. Indeed the difference costs at most $(.000040/.005)^2=.000064$ in proportion. This would give positive aggregate pair mass and pairs on a positive fraction of square starts, not on every square.

The narrow error interval is a calibration of the **same** unknown prime signal, not evidence for even a small positive lower on that signal. Neither the smaller original tile bound nor the new sufficient test is proved.

### Average the signed weight without replacing a row by a typical one

For fixed $z$ we claim
$$
             \left\| A_r\sum_{k\in I}U_z(k)-m_z\right\|_2=o(1).       \tag{2}
$$
First take $J=\lfloor L^3\rfloor$ consecutive offsets and write $V=L^2\sum_{t<k\le t+J}U_z(k)/J$. Average now over full rows and all starts of these short intervals. Let $\langle\cdot\rangle$ denote row mean alone. We show
$$
 \mathbb E V^2=m_z^2\langle\sigma_w^2\rangle+o(1),\qquad
 \mathbb E V\sigma_d(r)=m_z\langle\sigma_w\sigma_d\rangle+o_d(1)        \tag{3}
$$
for every fixed prime cutoff $d$. Here $\sigma_d$ denotes the product through $d$, not a divisibility condition.

For a nonzero horizontal shift $s$, $|s|<J$, let $D_s(w)$ be the complete probability of all four values at $(r,k),(r,k+s)$ avoiding primes through $w$, divided by $V_w^4$. For $s=0$ use the one-position calculation instead. The A114 transfer gives the off-diagonal contribution to $\mathbb E V^2$ as
$$
         \frac{m_z^2}{J^2}\sum_{0<|s|<J}(J-|s|)D_s(w)+o(1).
$$
Indeed $s^2<w$, so [A107 (2)](pass-107.md)'s two parabolas and any two lines at different sites are distinct above $w$. The budget is $2R_0$ and the independent large-prime price is $1/G_z^2$, with the exact small-prime density retained before averaging over shifts. Uniformity here needs only log-power shifts: the discrepancy, label intersection errors and edge smoothing of A114 are unchanged. Moving a box edge by $O(J)$ lattice units costs $O(J\sqrt Y)$ sites before the $Y^{o(1)}$ divisor bound. The identical-site second moment uses $1/G_z$, giving diagonal $O_z(L^2/J)=o(1)$. For the mixed term of (3) the additional bounded fixed-period row weight stays inside the small-prime test. Conditional on $r$ the small survival probability is $V_w^2\sigma_w(r)$, which gives the second formula. One may replace this complete row average by the physical one by the product argument just below.

At every prime $\ell>5$ not dividing $s$, the local factor of $D_s$ is
$1-2\chi_{-4}(\ell)/\ell+O(1/\ell^2)$ by counting the same curves and their bounded intersections. At $\ell\mid s$ the error is $O(1/\ell)$. For fixed cutoff $d$, averaging the two short offset indices independently modulo the primorial gives
$$
 \frac1{J^2}\sum_{0<|s|<J}(J-|s|)D_s(d)=\langle\sigma_d^2\rangle+o_d(1).
$$
Indeed after a common translation the offsets are independent uniform residues, but the row is **shared**. The excluded equal indices cost $O_d(1/J)$. To restore the tail, the fixed-character product converges. The extra corrections are bounded in relative size by
$O(K_s\sum_{\ell\mid s,\ \ell>d}1/\ell)$ with $K_s=\prod_{\ell\mid s}(1+C/\ell)$, in addition to a uniform $o_{d\to\infty}(1)K_s$; use an absolute product bound if a small factor vanishes. Every fixed moment of $K_s$ is bounded by expansion over squarefree divisors, and the sum of reciprocals has mean $\ll1/d$ by counting multiples. These estimates hold with the triangular weights as well. For $\sigma_w$ the exceptional divisors instead divide $r(r^2+1)$; [A070](pass-070.md)'s expansion and the same three-root count give bounded moments and mean tail $O(1/d)+o(1)$ on physical rows and on complete residues (there with no rounding). Truncation thus gives $\lim_{d\to\infty}\limsup\|\sigma_w-\sigma_d\|_2=0$ and the first formula in (3).

By (3), $\|V-m_z\sigma_w\|_2=o(1)$, taking fixed $d$ first in the cross term and using bounded second moments. Now average these length-$J$ windows over the $H$ successive starts of each long interval. Jensen gives the same vanishing RMS: each short start has multiplicity at most $H$, the two start counts are asymptotic, and outside-edge terms cost $o(1)$ by the divisor bound. The averaging changes the normalized long sum at its ends by at most $L^2 JY^{o(1)}/H=o(1)$. Divide by $\sigma_w(r)$ to obtain (2).

### Price the omitted sites at their actual offsets

Put $e_{I,z}=A_r\#\{k\in I:P\ {\rm prime},\ Q\text{ squarefree and }Y^z\text{-rough}\}$. Every omission has $U_z=1$, so (2) gives
$$
         1+h_{I,z}-x_I=1+v_z-e_{I,z}+o_{L^2}(1).
$$
Apply [Koukoulopoulos, Theorem 1.2](https://arxiv.org/pdf/1405.6592#page=3) as in [A071 (3)](pass-071.md) with any exponent strictly between $\delta$ and $(\gamma-1/6)/2$. The integer left endpoints $r^2+t$ are distinct in $[Y,2Y]$, numbering $\asymp Y$; unit thickening costs $O(L)$ per modulus even without exploiting integer $H$. Divisor powers follow by the same Cauchy step. Thus the sum of absolute AP errors per interval divided by $H$ has mean smaller than every fixed inverse log power. As in A071, the norm roots pick reduced classes of $P$; a nonunit cannot be prime. Use the direct linear sieves of [A100 (5)](pass-100.md) with the above-$w$ split law and level $\delta$, retaining the exact small factor $V_w\sigma_w(r)$ conditional on a linear unit. Bonferroni depth near $(\log L)^2$ fits the level slack. At primes above $w$, the row coupling error is $O(L/w)$ in probability as in A071; the divisor expansions have log-power moments there and the sieve coefficients are $O(L)$ by A100. Thus the main-price errors vanish uniformly. Repeated factors above the floor affect $O(Y^{1-z+o(1)})$ sites globally by counting square multiples and norm representations, each in at most $H$ intervals.

In particular off an exceptional fraction smaller than any fixed inverse log power, $e_{I,z}$ lies up to $o(1)$ between the two dimension-one prices at $s=\delta/z$ (both divided by the row unit as already built into $A_r$). Here $\log P=L+O(1)$ and the exceptional terms cost $o(1)$ in squared mean since $e_{I,z}\ll L^2$. The number $1+v_z$ is also between these prices: apply the ordinary integer linear sieve at the same level and floor in $(Y,2Y]$, with total rounding $Y^{\delta+o(1)}$, in units $Y/L$. The actual rough count tends in those units to $\sum_{j\ge1}v_j(z)$ by the prime number theorem on finitely many ordered slots, dividing by $j!$ as in [A075](pass-075.md)'s volume calculation without the angular coordinate. Repeats are negligible. The price width is exactly $2\rho(s-1)/\delta$ by A100's delay identity; its factorial upper there proves (1).

## A2. Replace the signed weights by three prices on actual two-composite offsets

Keep exactly [A114](pass-114.md)'s $V_1$, [A110](pass-110.md)'s $.499$ cell, weights, block units $U$ and $W_*$. We compare to an additional test with no large divisor weights on the observations. Use only squarefree **two-composite** offsets. Write $u,v$ for the least-prime-factor exponents of $P,Q$; retain $p=.080,b=.0739,z=.04125,q=.045$ and put $y=.012$. The following are the **only** nonzero prices:

| linear range | norm range | price |
|---|---|---|
| $u\ge p$ | $v\ge q$ | $+1$ |
| $z\le u<b$ | $v\ge q$ | $-1$ |
| $z\le u<b$ | $y\le v<q$ | $-2$ |
| $b\le u<p$ | $y\le v<q$ | $-1$ |

Let $C$ be the sum in each block divided by $U$. With a **computed constant** $D$ below depending on the sieve choices, form
$$
 T=\mathbb E(D-12.50-C)_+ .
$$
Then
$$
 \boxed{ |W_*-T|\le.13980+o(1),\quad |V_1-T|\le.14761+o(1),\quad
      \limsup T\le.09456\ \Longrightarrow\ \limsup V_1<.24218 .}
$$
Indeed restore the prime-bearing offsets to the table. The two added rows require both composites, so the resulting gross count in the block is **exactly** $C+Z$ with A110's one vote per pair. In A115 notation write $R(i,j)$ for a squarefree gross rectangle of floors $i,j$ in block units. The signed table gross equals
$$
 R(p,y)+R(b,y)-2R(z,y)+R(z,q).
$$
This changes only the **auxiliary test**, not the votes or the prescribed hinges. Both new negative charges sit below the old norm floor. The point of this change is to pair each expensive floor with a much cheaper opposite floor on the very same blocks.

### Calibrate the gross on the original blocks

For each rectangle take the block path of [A115 (A2.3)](pass-115.md) with the levels below. Use A113's normalized upper and lower sieves unchanged (no outward adjustment), fixed independently of the rows. Take $D$ to be the same signed combination of the **path prices** in A115, using the actual one-side model prices throughout. These prices are computable without any observations on prime-bearing offsets. At each level $\theta$ and floor $i$ the half-width price is at most $\rho(\theta/i-1)/\theta+o(1)$ by A100. The model rough price is at most $.562/i+o(1)$ by Mertens. Thus in bounding A115's error the initial upper plus half-width costs at most the model rough price plus **three** half-widths; the terminal upper costs at most the corresponding rough price plus two. Use the last block-path norm level on this upper. All coefficients and joint levels are covered by A115, also for the smaller fixed floor: unweighted square deletion by A105 still costs $o(1)$ with $.012$ in place of $.04125$. This gives $|C+Z-D|\le.13980+o(1)$ off negligible blocks and in weighted absolute mean. For the latter the uniform cap follows as in A110 by two fixed small positive sieve levels summing to less than $.45$, and $D=O(1)$. Apply positive-part Lipschitz and A114.

Outward replay in $10^{-5}$ ticks with the Dickman upper recursion of A114. Cap the argument at 17 using monotonicity.

~~~python
from fractions import Fraction as F
N,S=100000,10**23
u=[S]*(N+1);t=N*S
for j in range(N+1,17*N+1):
 t+=u[j-1]-u[j-N-1];u.append(-(-t//j))
def w(t,z):return F(N*u[min((t-z)*N//z,17*N)],t*S)
def path(z,y,ts):
 c=0
 for i,t in enumerate(ts):
  q=min(44990-t//2,59940-t,72440-3*t//2,94990-2*t)
  assert t%2==0 and t>2*z and q>2*y
  assert t//2+q<45000 and t+q<59950 and 3*t//2+q<72450 and 2*t+q<95000
  x=w(t,z);v=w(q,y)
  c+=((x+xx) if i else F(56200,z)+3*x)*v;xx=x
 return c+x*(F(56200,y)+2*v)
T0=[35000,36500,37900,39100,40300,41500,42500,43400,44200,45100]
a=path(8000,1200,T0)+path(7390,1200,T0)+2*path(4125,1200,[35500])
assert a+path(4125,4500,[25200,27000,29000,31000,33000])<F('.13980')
assert F('.09456')+F('.13980')+F('.007810')<F('.24218')
~~~

The sufficient upper on the new hinge is open. The calculation does not infer local matching from pooled counts; all four populations stay in their own block.

**Mutual checks.** A2 checked same-row translation, local factors, RMS transfer, prime-power costs, Dickman normalization and the fraction bound. A1 independently checked the signed rectangle expansion, four block-level inequalities, sieve widths and outward recursion. Both approve.

**Milestone 50/100 (+0).** The new calibrations are for different windows and different populations. Neither establishes a positive prime-pair mass on the square family or an all-start guarantee.
