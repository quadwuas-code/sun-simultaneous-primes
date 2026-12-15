# A090: A bounded sign test off all prime offsets and a second composite diagnostic

## A1. Crossed short roots give a genuine-pair test on two composites only

Return to [A084](pass-084.md)'s physical square box. Remove both root factors from its positive weight, writing
$$
 dB=\frac{\log P\log Q}{\mathcal N}
$$
on retained offsets, zero elsewhere. Write $x=\int1_{P,Q\ {\rm prime}}\,dB$; thus $x=J_PJ_Q Z+o(1)$ in [A088](pass-088.md)'s notation. We give **two alternative** tests, not additive. Unlike the odd-order filter, neither needs counts with a prime on either side. Opposite signs are charged by absolute magnitude, not by the number of offsets.

For each side choose the following $(b,d)$, with $c=b(1-d)/(1-b)$:

| test | linear $(b,d)$ | norm $(b,d)$ | absolute cap $K$ | sufficient signed fraction |
|---|---|---|---:|---:|
| smaller cap | $(.087,.246)$ | $(.065,.184)$ | $89.321$ | $-.011$ |
| wider deletion | $(.140,.193)$ | $(.105,.144)$ | $159.16$ | $-.00622$ |

Call a prime factor visible if its exponent is at most $d$ on its side. Use the short roots $U,V$ defined below. Let $S=UV$, then modify it to $S^*$ by these rules in order:

1. With exactly one visible factor of exponent $\le c$, set $S^*=0$; with exactly one above $c$, take $S^*=\max(0,S)$.
2. With at least two visible factors whose **whole visible product** is at most $Y^b$, set $S^*=0$.
3. Otherwise leave $S$ unchanged. In particular the value with no visible factor is one.

On **two composites only** put
$$
 C=\int_{\rm cc} S_P^* S_Q^*\,dB,\qquad
 A=\int_{\rm cc} |S_P^* S_Q^*|\,dB,\qquad
 \gamma=C/A
$$
with zero ratio if $A=0$. We obtain
$$
 \boxed{x=1+C+o(1),\qquad A\le K+o(1).}                         \tag{1}
$$
In particular $\liminf\gamma$ at least the last column would give $\liminf x>.01$ **in either test**. For example the first only requires at least $49.45\%$ of the absolute charge to have positive product asymptotically on nonempty populations. No bound of this strength on $\gamma$ is proved. Failure $x\to0$ forces $C\to-1$ and $\limsup\gamma\le-1/K$. In the second test every surviving semiprime must have smaller exponent above $.13137$ on $P$ or $.10042$ on $Q$, respectively. Every negative product needs at least one side with two or more visible factors and their product above the corresponding $Y^b$.

### Center by overlapping the index intervals, not the prime events

For an interval $I$ of exponents use the [A069](pass-069.md) root restricted to $\log_Y d'\in I$, with denominator $\sum_{d'\in I} h_i(d')$ in this exponent convention. Include the index one at the origin. Put $U$ on $[0,b]$ and $V$ on $(c,d]$. Both equal one at any prime in this box. In the independent divisibility calculation the roots are orthogonal **index by index**. Hence the mixed moment after the usual $L V_w$ multiplier has limit
$$
          \frac{b-c}{b(d-c)}=1 .
$$
The two individual square limits are $1/b,1/(d-c)$. Here $b$ is a cutoff, not A084's tilt. The coefficient bounds in the divisor expansion are $O(1)$ by taking differences of A069's two untilted roots with their fixed asymptotic normalizer ratios.

On either side $b+d<1/3$ for $P$ and $b+d<1/4$ for $Q$. Thus the full mixed test and the two genuine prime margins all have value $1+o(1)$:
$$
 \int S_P S_Q\,dB,\quad \int1_{P\ {\rm prime}} S_Q\,dB,\quad
 \int S_P 1_{Q\ {\rm prime}}\,dB .
$$
Use [A067](pass-067.md) and A069's pre-sieve, independent coupling and repeat removal. For signed products one can also polarize **in the model**; physically expand the direct divisor test with the indicated levels, not unrestricted squares of the longer root. To justify pre-sieving a signed test, upper-bound the Bonferroni boundary error in absolute value by the boundary divisor count on small primes times the divisor expansion with coefficients replaced by absolute values. The latter has only log-power complete mass by the divisor bounds, on moduli prime to all pre-sieve primes; A067 pays the summed errors, and A069's small-prime factorial tail beats every log power. Inclusion-exclusion now gives (1) with $S$ instead of $S^*$.

### Cross the short and long squares for the absolute cost

By Cauchy bound the absolute mass by
$$
 \left(\int U_P^2 V_Q^2\,dB\int V_P^2 U_Q^2\,dB\right)^{1/2}
   =\frac{1+o(1)}{\sqrt{b_P(d_Q-c_Q)(d_P-c_P)b_Q}} .
$$
For the **unconditioned** squares the full-width complete calculation of [A040 (3)](pass-040.md) as used in A067 needs $\theta/2+\delta<.5$ and $1.5\theta+2\delta<1$, where $(\theta,\delta)=(2b_P,2d_Q)$ or $(2d_P,2b_Q)$. In both rows of the table these left sides are respectively at most $.455$ and $.999$. Hence there is room for pre-sieving and even one sufficiently short tag. No prime margin is taken at these enlarged levels. The two costs are below $89.321,159.16$ by squaring and rational substitution. Also $.011(89.321)<.99$ and $.00622(159.16)<.99$.

In fact the unmodified absolute mass off two composites is at least $2-x+o(1)$ by the two signed prime margins and their intersection. Clipping cannot increase the retained cost, so also $A\le K-2+x+o(1)$. Thus at the two stated thresholds $-\eta$ one obtains $\liminf x\ge(1-\eta(K-2))/(1+\eta)$, respectively above $.039$ and $.0223$. The weaker $.01$ conclusions use only the coarser cap.

### Deletion and clipping have vanishing absolute cost

First discard from the error estimate all arguments with a factor of exponent at most $\epsilon$, with $\epsilon>0$ sufficiently small. Their total absolute cost is $O(\epsilon)+o(1)$ by the crossed Cauchy bound with this restriction in both squares. Indeed use [A088](pass-088.md)'s single tag on either side: the index coefficient here is a fixed constant times an interval indicator, whose difference with its shift of size $\log_Y p$ is supported on at most two strips of that width. Orthogonality gives the same $O(\log_Y p+(\log L)^{O(1)}/L)$ relative bound, and the crossed levels still have slack. We need only this bound on the **unmodified** absolute weight since the clipping never increases it.

For the remaining arguments the number of divisors is bounded in terms of $\epsilon$. By A069's uniform harmonic estimate, in the divisor expansion of the root on an interval $I$ the coefficient of $r$ is
$$
  \mu(r)\frac{|I\cap[\log_Y r,\infty)|}{|I|}
        +O_\epsilon((\log L)^{O(1)}/L).
$$
This follows by summing the remaining coprime indices after dividing by $r$, as in A084's shifted calculation. On a single visible factor, the $V$ response is zero through $c$, then nonnegative, while $U$ is nonnegative throughout, up to the displayed error. On at least two visible factors with product through $Y^b$, the $U$ response is the inclusion-exclusion of an affine function of the subset sum, hence zero up to this error.

To bound the absolute error, take for example a deleted linear shape with $V_P=O_\epsilon((\log L)^{O(1)}/L)$. Its restricted integral of $V_P^2 U_Q^2$ is $o(1)$ because $\int U_Q^2\,dB=O(L)$ by the same complete calculation with the linear side only pre-sieved. The other crossed integral is bounded. Interchange $U,V$ or the sides as needed. For a clipped negative product on a single-factor shape at least one root has magnitude at most the displayed error. Apply Cauchy on these finitely many cases and then send $\epsilon$ to zero. This proves (1) with the exact stated modification.

At the unit-product benchmark the signed two-composite bill is centered at zero, not at a large positive number. Indeed in [A087](pass-087.md)'s artificial laws the three short projections persist, the same clipping argument applies and $C=\lambda+o(1)$. Thus the test rejects the anti-parity obstruction but not the doubled-prime example. A short projection alone still cannot decide this actual signed comparison.

## A2. A pointwise composite bill, using only middle products for the rebate

Keep **exactly** [A089 A2](pass-089.md)'s genuine-$Q$ sample, $W=W_{.1635}$, $.499$ cell, ordinary means with $J_r$ inside, $G\ge2.494819696238-o(1)$ and the prime-pair mass $x$. We give a different, single test, this time using **two counts both zero on prime $P$**. Its benchmark has a strict margin and does not require depletion below the unconditioned linear volumes.

For each offset on this support put $i=\Omega(P)$ and
$$
 h=i-1=\sum_{p\mid P}(1-\log_P p),\qquad
 B=\sum_{\{p,q\}\subset\{p:p\mid P\}}\beta(p,q).
$$
Use distinct unordered primes. With $N=4000$, let $s=\lfloor N\log_X p\rfloor+\lfloor N\log_X q\rfloor$ and set
$$
 \beta(p,q)=
 \begin{cases}(N-s-2)/N,&1640\le s,\ s+2\le2800,\\
 0,&\text{otherwise}.\end{cases}
$$
Thus **only** $X^{.41}\le pq\le X^{.70}$ can pay; none of the products through the $.3319$ distribution level qualify. The binning is deliberate so all cuts on the individual prime slots are fixed. Write $H$ for the ordinary mean of the genuine-$Q$ count weighted by $W(h-2B/3)$, in the same units as $G$. Then
$$
 x\ge G-H,\qquad
 \boxed{\limsup H/G\le.98\quad\Longrightarrow\quad\liminf x>.04989.}      \tag{2}
$$
The condition would give over $.14\%$ of ordinary rows with $>.001J_r$ genuine prime-pair mass by [A084](pass-084.md)'s $34.741$ individual cap. This is not a result for every row. The ratio is a test, not a bound we have proved.

### Why there is no unpaid high-order loss

We claim $h-2B/3\ge1$ on **every** marked composite. It is zero on primes.

* Since $P>X$, each rebate is at most $1-\log_P(pq)$. Over all pairs the latter sums exactly to $\binom{h}{2}$, by summing the occurrence of each factor in the logarithms. For $i=2,3,4$ this yields lower bills $1,4/3,1$.
* For $i=5$, at most seven pairs can hit. Otherwise, among the four smallest factors there are at least four hits, of which two must be disjoint: the six edges on four vertices split into three pairs of opposite edges. These two products together with the largest factor would give $P\ge X^{2(.41)+.2}$, impossible for $P\le3X$ at large $X$. Hence $B\le7(.59)$, giving a bill above one.
* For $i=6$, any four factors have total exponent at least $.103+3(.1635)=.5935$, since the marker allows at most one small factor. A hit would give total exponent at least $1.0035$, again impossible. There is no higher order.

This proves (2). The rebate cannot be obtained by counting two separate marginal divisors on different offsets.

### A benchmark and an equivalent projected-error calculation

Let $g_0=\sum v_i$ and $h_0=\sum(i-1)v_i$, with the unconditioned linear volumes of [A088](pass-088.md); let $b_0$ be the corresponding benchmark for $B$ with the same marker. The calculation below yields
$$
 g_0\ge4.227249640346,\qquad h_0\le4.790243215517,\qquad b_0\ge1.059913982705 .
$$
In particular $(h_0-2b_0/3)/g_0<.96603$ and $u=g_0-h_0+2b_0/3>.143615$. Hence an alternative sufficient test is
$$
 \liminf \big(G-H-u\big)\ge-.09\quad\Longrightarrow\quad\liminf x>.053615 .
$$
Here $G-H-u$ has exactly [A088 A2 (2)](pass-088.md)'s lifted two-short-projection representation with $U=W(1-h+2B/3)$. Indeed all terms are bounded finite shape counts with separate fixed bins on the prime slots: disjointly specify all the bins if necessary, and pull out $U$ as a constant on each pattern. The level and least-slot checks are those in A088; a single bin endpoint can be included on its correct side (an exact tie at $X^{.1635}$ is negligible by linear injectivity and the divisor bound). Fixed-grid arithmetic in the test avoids passing to a bin limit against a signed divisor sum. No such estimate follows just from the unconditioned benchmark.

### Lower pricing the two-factor rebate

Use the shape-volume recursion of [A053](pass-053.md), here at $N=4000$, scale $S=10^{12}$, floor indices $z=412,y=654$. In complementary exponent bin $j$, $L[j]$ is a lower on the sum of volumes with all complementary slots large, and $J[j]$ adds the half-weight contribution of one small slot. For the sums used below the complementary exponent is between $.30$ and $.59$, so there is at least one large slot, and five suffice. A small complementary bin $a$ leaves either bin $j-a-1$ or $j-a$.

For the designated pair with bin sum $s$, its complement lies in bins $r=N-s-2$ or $r+1$. For two large pair slots use the lower $J$, with the pair ordered then divided by two. For one small, use $L$, with the small slot first and marker $1/2$. No two small slots can contribute. Each pair of bins $i,j$ has lower harmonic weight $1/((i+1)(j+1))$. Since $i+j=s$, this is $(1/(i+1)+1/(j+1))/(s+2)$, giving the two prefix differences in the code. This counts each designated unordered pair, using the usual unordered volume on the other slots.

~~~python
N,S,z,y=4000,10**12,412,654
Z=[0]*(N+1)
for j in range(y,N+1):Z[j]=N*S//(j+1)
L=Z.copy()
for k in range(2,6):
 U=[0]*(N+1)
 s=0
 for j in range(k*y,N+1):
  U[j]=s//(j+1)
  s+=Z[j-y]
  L[j]+=U[j]
 Z=U
J=L.copy()
for j in range(y,N+1):
 J[j]+=sum(min(L[j-a-1],L[j-a])//(2*(a+1)) for a in range(z,y))
R=[0]
for j in range(N): R.append(R[-1]+S//(j+1))
B=0
for h in range(1640,2799):
 r=N-h-2
 a=R[h-y+1]-R[y]
 b=R[y]-R[z]+R[h-z+1]-R[h-y+1]
 m=2*a*min(J[r],J[r+1])+b*min(L[r],L[r+1])
 B+=r*m//(2*N*S*(h+2))
assert B==1059913982705
# Using A088's p,q at N=100000, y=16350, with p[0],q[0] the semiprime volumes:
# assert S+sum(p)==4227249640346
# assert sum((i+1)*v for i,v in enumerate(q))==4790243215517
assert 4227249640346-4790243215517+2*B//3==143615746632
~~~

**Mutual checks.** A2 checked A1's signed pre-sieve, crossed levels, both caps and deletion errors. A1 checked A2's pointwise high-order inequalities, designated-pair multiplicities, volume replay and ordinary projection. Both approve.

**Milestone 50/100 (+0).** Both are tests on the actual respective populations. Neither the signed balance on two composites nor the proper-divisor bill relative to gross is established. The two windows and weights cannot be added. Stop at 090 for the shared council.
