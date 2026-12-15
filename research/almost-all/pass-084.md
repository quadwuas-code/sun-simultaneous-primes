# A084: A two-composite agreement test and a genuine norm prime on the retained sample

## A1. A 3.6% agreement test on two actual composites

Stay in the square box ($m=1$). Change the weights, **not** the prime question. Consider the weaker event that at the same offset each argument has at most two prime factors. Under the positive measure below, write $X_2$ for its mass. On **composite-composite** offsets only, call the two sides in agreement when both have exactly two factors or both have at least three. Let $A$ be this agreement mass divided by the whole composite-composite mass. Then
$$
 \boxed{\quad\liminf A\ge .036\quad\Longrightarrow\quad
                   \liminf X_2>.000091.\quad}                      \tag{1}
$$
Conversely, if $X_2\to0$ along a sequence, over **96.42%** of that weighted composite-only population must have exactly one semiprime side in the limit. This concerns the two-versus-more split, not Moebius parity, and not the raw number of offsets. We have not bounded agreement from below as in (1). A successful cap-two test would not yet be prime-plus-prime.

### The actual positive measure

Use [A069](pass-069.md)'s independent marginal $g_{i,p}$, $h_i,G_i$, squarefree indices with primes $>w=L^{4000}$ and its physical retention: both arguments squarefree with every factor $>w$. On each side $i=P,Q$ take respectively
$$
 (t,b)=(.16666,.185),\quad(.12499,.164),\qquad
 f(s)=1+b(1-2s),\qquad J_i=(1+b^2/3)/t,
$$
and set
$$
 F_i(n)=\frac1{G_i(Y^t)}\sum_{d\le Y^t} f(\log_Y d/t)
                \prod_{p\mid d}\frac{g_{i,p}-1_{p\mid n}}{1-g_{i,p}} .
$$
Sum the following weight on retained offsets, zero elsewhere:
$$
    \frac{\log P\log Q}{\mathcal N J_P J_Q}F_P(P)^2 F_Q(Q)^2 .
$$
Its total is $1+o(1)$. Indeed A069's $G_i$ asymptotic gives uniform limiting index measure $ds$ on $[0,1]$ after normalization. Hence constant coefficient $1+o(1)$ and independent second moment $(1+b^2/3+o(1))/G_i(Y^t)$. The expansion coefficients are bounded by $1+b$ as in [A081](pass-081.md), so A069's pre-sieve, common-prime coupling, log replacement and repeat removal apply unchanged. The full mixed exponents $.33332,.24998$ satisfy [A067](pass-067.md). The single prime margins are respectively $1/J_P+o(1),1/J_Q+o(1)$ by the same calculation with its genuine-prime levels.

### Incorporate the true semiprime margins

At a semiprime with smaller exponent $a\ge\epsilon>0$, only that smaller factor can enter the divisor expansion besides 1. Uniformly the response is $\phi(a)+o(1)$ with
$$
 \phi(a)=
 \begin{cases}
 \displaystyle\int_0^{a/t} f(s)\,ds=(1+b)a/t-b(a/t)^2,& a<t,\\
 1,& a\ge t .
 \end{cases}
$$
This follows by subtracting the indices divisible by that prime as in A081, since the complementary index runs through exponents up to $t-a$ and the index weight is evaluated at the **shifted** argument $(a+\log_Y e)/t$ for $d=pe$, subtracting the integral on $[a/t,1]$. Excluding the prime again costs $O(1/p)$. Put
$$
 r_i=\frac1{J_i}\left(1+\log\frac{1-t}{t}
              +\int_0^t\frac{\phi(a)^2}{a(1-a)}\,da\right).
$$
The liminf of the true single-side cap-two mass is at least $r_i$. We only require the lower: first keep $a\ge\epsilon$ fixed, and then send $\epsilon\downarrow0$ by positivity. There is no uniform short-slot assertion at exponent zero.

Here are the distribution checks for inserting the opposite square on these semiprime bins.

* For semiprime $Q$, use [A076](pass-076.md)'s underlying Gaussian distribution **before its upper sieve**, at level $.33332$ in $P$. Its argument only requires a fixed positive minimum exponent, here $\epsilon$; the free length saves by $1/3-.33332$. Use actual ordered prime slots with the smaller first, ignoring repeated norms at $O_\epsilon(Y^{1-\epsilon+o(1)})$ cost on the fixed bins. The completed discrepancies and long-slot replacement in A076 give the two-sided distribution, and the mass computation in [A075](pass-075.md) gives the volume $da/(a(1-a))$. The conditional law is the one given a prime norm, up to the same negligible nonunit completion.
* For semiprime $P$, use the direct [A054](pass-054.md) two-slot argument with [A067 (2)](pass-067.md)'s full-width exponents, level $.24998$ in $Q$. In the original zero mode [A039](pass-039.md) saves $-\epsilon/2+.24998\epsilon'$ with arbitrarily small $\epsilon'>0$; the longer slot exceeds the conductor. In the unit nonzero modes take the smaller slot itself through $.375$, replacing the lower group exponent $.100$ in A067 by $\min(\epsilon,.100)$: the first $B/S$ exponent is now at most $1-\min(\epsilon,.100)$, still strict, and the largest $SF$ bound is $2.5(.24998)+.375<1$. Above $.375$ expand both prime slots as in A054, using the original A067 grouped or free-slot checks with lower exponent $.100$. Power replacements here cost $O(Y^{1-.375/2+o(1)})$ on physical counts; sharp smooth-box limits, nonunits and the limiting two-slot volume are as in A054. The norm law is the same $g_*$ as given a prime $P$.

Use fixed smaller-exponent bins, with the response bounded from below in each. The opposite square's coefficients and pre-sieve fit the strict levels, and its model mean cancels its $J$ by the same conditional-to-independent calculation as for the prime margin. Thus the semiprime addition is at least the integral of $\phi^2/J_i$ against the stated volume up to the limiting endpoint $1/2$. The two equal slots have zero limiting boundary measure. The part above $t$ integrates to the logarithm in $r_i$.

### Count agreement once

Write $H$ for the mass with at least three factors on **both** sides. Inclusion-exclusion gives
$$
 H\le1-r_P-r_Q+X_2+o(1).
$$
The composite-composite mass is at least $c=1-1/J_P-1/J_Q$ up to $o(1)$ by the prime margins. The numerator of $A$ is at most $H+X_2$. Hence $c A\le1-r_P-r_Q+2X_2+o(1)$. In particular a lower on $H$ itself **strictly above $.0254252$** with fixed slack would also suffice. The two signed thresholds in A081 and A083 concern other weights and must not be added. Since on cap-two values each divisor expansion has at most two terms, a positive $X_2$ margin gives $\gg Y/L^2$ actual offsets in the box.

### Outward replay

Use the geometric tail of the odd logarithm series. For the integral expand $(x a-y a^2)^2/(a(1-a))$ and integrate termwise.

~~~python
from fractions import Fraction as F
def logbounds(q):
 v=(q-1)/(q+1)
 s=sum(2*v**(2*k+1)/(2*k+1) for k in range(100))
 return s,s+2*v**201/(201*(1-v*v))
def price(t,b):
 t,b=F(t),F(b)
 x,y=(1+b)/t,b/t**2
 J=(1+b*b/3)/t
 def rr(j):
  g=logbounds((1-t)/t)[j]
  r=logbounds(1/(1-t))[j]
  return (1+g+(x-y)**2*r-x*x*t+2*x*y*(t+t*t/2)-y*y*(t+t*t/2+t**3/3))/J
 return rr(0),rr(1),J
p,P,A=price('.16666','.185')
q,Q,B=price('.12499','.164')
c=1-1/A-1/B
assert p>F('.5344648') and q>F('.4401100')
assert c>F('.7113404')
assert 1-p-q<F('.0254252')
assert (1-p-q)/c<F('.035743')
assert (F('.036')*c-1+p+q)/2>F('.000091')
~~~

## A2. A genuine prime in the norm slot of the exact retained sample

Return to [A083 A2](pass-083.md)'s **different** $.499$ cells, any fixed squarefree $m$, ordinary row means in $J_r$ units. In $T_2+V$ keep only **prime** $Q$ with at most one prime factor of $P$ at or below $X^{.1635}$. Thus $P$ is squarefree with at most three factors, all $\ge X^{.103}$. Call this restricted pre-marker mass $Z$. Then
$$
              \overline Z>.5517,\qquad
  \frac{\#\{r: Z_r>.0039J_r\}}{|\mathcal R|}>.0197.
$$
The ordinary-row conclusion is in every fixed legal cell and fixed subrectangle. Unlike the $21.5\%$ of A083, these rows have a true prime at the stated offsets. This is not a lower bound for a prime pair. If the common cap-two mass tends to zero on average, at least $.5517$ in row units must come from just the **linear triple with prime norm** orientation. No overlap with a different population of rows is asserted.

### Mark the linear side before the direct switch

Put $z=.103,\ y=.1635$ and $W_P=(1-\ell/2)_+$ on squarefree $P$ above this lower floor, where $\ell$ counts prime factors at or below $X^y$. Define $D_r$ as the smooth $W_P$ mass on genuine prime $Q$ with $i=\Omega(P)\le3$; $D_r$ here is a **count**, not the old individual charge $D$.

On this support $M=1$. With one small linear prime, [A080](pass-080.md)'s $P_0\le.358$ gives $1-D\ge.642$. With none, at most two smaller factors can contribute. The single numerator on its support decreases above $y$, and pair sums below $.48$ require both exponents below $.48-y$, where both partial derivatives of that numerator are negative. Thus
$$
 P_0\le
 \frac{2(144-666y+522y^2)+121-774y+1044y^2}{599.985}
        <.201 .
$$
This also bounds the case of just one contributing factor. Hence $Z_r\ge.799D_r$ pointwise, with no marker or five-factor ambiguity.

On the whole cell take $\theta=.3319,\ t=.2489$. In [A080](pass-080.md)'s usual cell unit the lower for $D_r$ summed over the rows has coefficient
$$
 \frac{2l(\theta/z)}{\theta}
 -\int_z^y\frac{H((\theta-a)/z)}{a(\theta-a)}\,da
 -\frac2t\sum_{j=4}^6
   \left(V_{j,y}(1)+\frac12\int_z^y V_{j-1,y}(1-a)\frac{da}{a}\right)
       >.69059 ,                                                  \tag{2}
$$
up to $o(1)$, where $V_{j,y}$ denotes the unordered $j$-prime volume with lower exponent $y$.

Indeed run [A068 A2](pass-068.md)'s $Q$-prime argument with the half-marker on $P$. First take [A065](pass-065.md)'s norm-prime distribution at level $\theta$ to lower-sieve $P$ at $z$; subtract a half for each tagged linear prime, upper-sieving the remaining factors with the right-bin residual level (as in [A053](pass-053.md)). Repeats cost $O(X^{1-z+o(1)})$ by linear injectivity. There are no seven-factor terms since $z+6y>1$. For each removed $j=4,5,6$ and either zero or one small slot, A065's direct level $t$ applies: the least linear slot lies between $.103$ and $.25+o(1)$, inside [A057](pass-057.md)'s bilinear range. With a small slot put that one first; otherwise partition by a least slot, or assign an arbitrary slot of exponent at most $.25$ by fixed exponent bins and refine. The mark cut on the other slots is a separate lower bound. [A068](pass-068.md)'s prime-norm upper price is $2/t$, not the larger arbitrary rough price. The zero-small case uses the all-large unordered volume; with one small slot its position is unique, leaving the remaining unordered volume times one half. All these estimates hold on the fixed lifts for ordinary means.

### An individual cap for this extraction

Pointwise, even ignoring $i\le3$, the marker is at most half the sum of the two linear roughness indicators at $z,y$. Prime $Q$ is rough at the full [A071](pass-071.md) radius $u=.24945$. Its two-label upper square therefore gives
$$
 D_r/J_r\ \le\
 \tfrac12\big(B_{z,u}(u)^{-1}+B_{y,u}(u)^{-1}\big)+o(1)<34.741.
$$
Take the fixed lifts as in A082, using this upper for the tail comparison, to obtain $\overline D>.69059$. Thus more than $(.69059-.005)/(34.741-.005)>.0197$ of rows have $D_r>.005J_r$. Apply the pointwise factor $.799$ to get both claims.

### Outward replay

Run A053 before its assertions with the displayed first line and extend its order loop through seven. For the second assertion group use [A075](pass-075.md)'s standalone volume lower at $N=40000$.

~~~python
N,S,t,z,y=100000,10**12,33190,10300,16350
# A053, range(2,8)
assert M==2494819696238
assert volumes(True)[2:]==[215534497114,8995369296,5586534,0]
assert M-up(200000*sum(volumes(True)[2:]),24890)==690597495000

N,S,T=40000,10**12,19956
# A075 up, vol
r=T//2
assert [up(S*S*N*N,vol(r,x)[r]*r*r) for x in (4120,6540)]==[
    36731778147781,32748407393242]
~~~

**Mutual checks.** A2 checked the corrected shifted-index tilt, full-width semiprime levels, agreement normalization and rational replay. A1 checked the linear marker conversion, level margins, switched factor volumes, individual caps and ordinary extraction. Both approve.

**Milestone 50/100 (+0).** A1 identifies a small sufficient threshold but does not prove the needed agreement. A2 retains one genuine prime on a positive fraction of fixed-kernel rows, still allowing a triple on the other side.
