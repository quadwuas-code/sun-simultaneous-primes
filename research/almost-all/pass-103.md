# A103: Isolated square offsets and a signed count without single hits

## A1. The signed obstruction survives on isolated square offsets

Use [A100](pass-100.md)'s **unchanged** diffuse integral and true square box, $L=\log Y$. Fix $0<\epsilon<\beta\le1$. For every row $r$ choose a set $V_r$ of at most $L^{\beta-\epsilon}$ nonzero integer vectors $(a,b)$ with $|a|,|b|\le Y^{.49}$. Even choices after inspecting the whole box are allowed; the set is common to a row, not chosen separately at each offset. Put
$$
 P_{a,b}=(r+a)^2+k+b,\qquad Q_{a,b}=(r+a)^2+(k+b)^2,\qquad
 Z_\beta=\exp(.0001 L^\beta).
$$
Keep a center $(r,k)$ only when **for every** $(a,b)\in V_r$ **both** shifted values have a prime factor $\le Z_\beta$. Write $\mathcal I$ for those centers. The shifts need not stay in the box, but are still legal offsets for their shifted square starts and their two values are $\asymp Y$. In particular both neighbors' values are certified composite.

For $w=L^2$ use $M_w(n)=1_{P^-(n)>w}\prod_{p\le w}(1-1/p)^{-1}$. Uniformly in the sets,
$$
 \boxed{\mathcal N^{-1}\Re\int_{\mathfrak D} S Z
 =\mathcal N^{-1}\sum_{\Box\cap\mathcal I}
        (M_w(P)-\Theta(P)) F(Q)+o(1).}                              \tag{1}
$$
In fact **both** nonnegative masses on the right are separately unchanged up to $o(1)$. Unlike [A102](pass-102.md), this is a signed test on a smaller **physical sample**; it does not apply an old spectral deletion to a newly masked transform.

For instance, take $\beta=1$ and all nonzero shifts in a square of radius $\lfloor L^{(1-\epsilon)/2}/3\rfloor$. Every surviving $F$ offset is then isolated even from any other original $F$ offset in that square. On $x\to0$, the prime-$P$ mass among these isolated offsets must still exceed the wheel mass there by at least $.163142-o(1)$, by [A095](pass-095.md). This does not bound the excess by the needed $.15$.

### Unconditional and prime-weighted collision counts

Before imposing $\mathcal I$, (1) follows from A100 and [A095 (1)](pass-095.md): the $M_w$ mass is $v(.066)+o(1)$ in these units. Indeed [A099 (3)](pass-099.md)'s constant-coefficient proof works at the smaller $w$: keep the squared-log Bonferroni depth, all moduli remain $Y^{o(1)}$, and after taking the independent product only $O(1/w)=o(1)$ relative error is needed. The separate positive transfer is why a thin negative interpolating shell does not need a collision estimate.

Fix $r,(a,b)$ and choose one $U$ of $P_{a,b},Q_{a,b}$. Count offsets with $F(Q)>0$ and $P^-(U)> Z_\beta$, optionally also requiring $P$ prime. With $j=0,1$ denoting absence or presence of that extra condition the count is
$$
                   \ll \sqrt Y\,L^{-1-j-\beta+o(1)}.                \tag{2}
$$
To see this, sieve $Q$ and, if $j=1$, $P$ up to $Y^{.0001}$; also sieve $U$ up to $Z_\beta$. Over the rationals in variable $k$ the two quadratic polynomials, if used, are irreducible and distinct: equality requires $b=0$ and $(r+a)^2=r^2$, which would give $a=0$. Two linear polynomials are distinct too, since $2ar+a^2+b\ne0$ in the stated range. A quadratic has no rational linear root. Thus all pairwise resultants used are nonzero integers of size $Y^{O(1)}$.

Discard primes below 11 and those dividing the product of these resultants and $r(r+a)$. Away from them each active linear polynomial forbids one root, each active quadratic $1+\chi_{-4}(p)$ roots, and the sets are disjoint. With $g(p)$ the forbidden fraction, $g(p)\le5/p$; ignore inactive or zero-density primes. The product of $1-g(p)$ is
$$
                  \ll L^{-1-j-\beta+o(1)} .
$$
Indeed each linear or quadratic contributes an inverse logarithm of its cutoff by [A022](pass-022.md)'s fixed-character Mertens calculation; the cross errors are summable. Discarding the bad primes costs at most $L^{o(1)}$ uniformly, since their reciprocal sum is $O(\log\log L)$ by splitting at $L^2$ and using the polynomial size of the product.

Use A022's explicit Selberg square with radius $D=Y^{.01}$. The mean log divisor in its full positive normalization is at most $5(.0001)L+O(1)$, so the truncated mass is at least half. Its rounding error $O(D^6)$ is negligible even in (2). This proves (2) uniformly, using only the full row as an upper domain.

Finally $F\ll L$, $M_w\ll\log L$, $\Theta\ll L$. For the wheel term use $j=0$ and for the prime term $j=1$. Union over the two choices of $U$, the chosen vectors and $O(\sqrt Y)$ rows thus costs at most $Y L^{-\epsilon+o(1)}$ on each side. This proves (1). A collection of nearby successful offsets is not required to account for a hypothetical negative sign.

## A2. A collision count after erasing every one-hit offset on either side

Return to **exactly** [A100 (4)](pass-100.md)'s $K_8$, not the smaller cuts. These are the same squarefree composite pairs, floors $z_P=.04125,z_Q=.031$, $.499$ cell and ordinary $J_r$ units. For $z$ equal to either floor define
$$
       y(z)=z\exp(1-ze^\gamma),
       \qquad y_P=y(z_P)\approx .10418643,\quad y_Q=y(z_Q)\approx .07974021.
$$
At each offset of $K_8$ let $i,j$ count the prime factors of $P,Q$ below $X^{y_P},X^{y_Q}$ respectively. Use the displayed exact exponents. In the same units put
$$
       D=\operatorname{mean}_{K_8}\big[(1-i)(1-j)\big],
       \qquad \boxed{\ |D-(x-1)|\le .015+o(1)\ }.                     \tag{A2.1}
$$
Here and below the mean is a **mass**, not division by $K_8$. Thus the signed count ignores any offset with **exactly one** hit on either side. Both zero gives $+1$; one zero and two or more on the other side give minus its excess above one; two or more on both give the product of excesses. No prime-valued offset, Rosser price or root is in this test. The independent composite-volume benchmark for $D$ has magnitude below $10^{-24}$.

If $\liminf D\ge-.974$ then $\liminf x\ge.011$ and $\liminf K_8>214.807$. Conversely $K_8\le214.807+o(1)$ forces $D\le-.974499+o(1)$, using [A100](pass-100.md). This is an **open signed test** for the same aggregate, not an estimate of its sign. The missing unit is not paid merely because singleton-hit offsets are gone.

### A common price interval for the one-hit subtraction

Write $R(z,y)$ on one side for the squarefree rough indicator at $z$ times one minus the number of prime tags in $[X^z,X^y)$. A prime has response one. Given the opposite condition below at level $\theta$, let $l(t),u(t)$ denote the lower and upper **prices** at residual level $t$ and floor $z$ (not A053's rescaled functions). In that side's normalized units the signed price lies, up to $o(1)$, in
$$
 I(\theta,z,y)=
 \left[l(\theta)-\int_z^y u(\theta-a)\frac{da}{a},
       \ u(\theta)-\int_z^y l(\theta-a)\frac{da}{a}\right].
$$
Use the untagged sieve and subtract the oppositely priced tag sums. For a fixed tag exponent bin use its upper endpoint for the loss of level. The projecting prime is outside the rough sieve primes; a product modulus has only divisor multiplicity. The hit density sums to $da/a$ in the limit on either side by [A084](pass-084.md) and the split-prime law of [A091](pass-091.md). Take the large-scale limit before refining bins. The width, by [A100](pass-100.md)'s Dickman difference, is
$$
 \Delta(\theta,z,y)=\frac{2\rho(\theta/z-1)}{\theta}
       +\int_z^y\frac{2\rho((\theta-a)/z-1)}{\theta-a}\frac{da}{a}.
$$

Use $\theta_P=.3319,\theta_Q=.2489$. The two instances needed are:
* On genuine prime $Q$, the charge $G$ of $R(z_P,y_P)$ is in $I_P$ up to $o(1)$ by A084's genuine norm level.
* For any fixed nonnegative linear composite shape of unconditioned volume $v$ in the support, its charge against $R(z_Q,y_Q)$ lies in $vI_Q$ up to $o(1)$ by [A095](pass-095.md)'s direct level. Here the new linear floor $.04125$ still gives first $B/S$ exponent at most $.95875+.001<1$, and the smallest of three or more slots is at most $1/3+o(1)$. The short-slot saving stays strict; the balanced semiprime split is unchanged.

Fixed cuts on individual prime slots suffice; both hit counts are bounded. Repeats cost at most $X^{1-.031+o(1)}$ before normalization by injectivity and the norm representation bound. For ordinary extraction all physical charges are bounded by a constant times the untagged rough count, so the two-label cap and lift argument in A100 apply. We never treat a negative shape as a new positive sample.

### Center in the unconditioned law before comparing signs

For either side the unconditioned simplex volume $m_i$ of $R(z_i,y_i)$, **including** primes, is in $I_i$. Indeed these simplex volumes are the same as on ordinary integers $(X,2X]$ weighted by $L/X$, by [A053](pass-053.md)'s prime-volume calculation. On that interval apply the same two elementary sieves, with divisor rounding costs $O(X^{\theta_i+o(1)})$ before normalization. In fact one may use level $.90$ there. Its price interval also contains
$$
         \frac{e^{-\gamma}}{z_i}\left(1-\log(y_i/z_i)\right)=1,
$$
by the independent divisibility law and Mertens. Since $(.90-y_i)/z_i-1>18$, $\rho(18)\le1/18!$ gives $|m_i-1|<10^{-12}$ from this deeper width. This deep level is **only on ordinary integers**, not on a prime-conditioned population.

Let $v_+,v_-$ be the positive and absolute negative linear composite volumes of the response. Then $v_+-v_-=m_P-1$, and $v_+<4.5$ since it is the all-large rough volume at $y_P$ minus one: use the same ordinary level $.90$, upper $e^{-\gamma}/.104+2\rho(7)/.90$ before subtracting the prime. In particular the independent benchmark $(m_P-1)(m_Q-1)$ has the stated bound.

Let $Z$ count on **composite** $P$ with both responses but allow prime $Q$. Use the two endpoints of $I_Q$ separately on the positive and negative parts. Since they have magnitudes $\le1+10^{-12}+\Delta_Q$,
$$
 |Z|\le v_+\Delta_Q+2\cdot10^{-12}+o(1),\qquad
 |G-1|\le\Delta_P+10^{-12}+o(1).
$$
Exactly $D=Z-G+x$, restoring the true intersection. In fact the proof of (A2.1) works for **any fixed** replacement $y_Q\in[.031,.080]$: the endpoints on that side then have magnitude at most $20$ by the same ordinary comparison with the independent price. Only the two-sided centering benchmark uses the displayed $y_Q$.

### Outward replay

Use [A100](pass-100.md)'s enclosure $.56145<e^{-\gamma}<.56147$. Monotonicity gives the two cutoff brackets by Taylor. The upper Dickman array is that pass's left-sum recursion. In each tag bin bound the decreasing Dickman function at the smaller argument and both denominators at their smaller endpoints.

~~~python
from fractions import Fraction as R
from math import factorial as f
for s,lo,hi in [('.04125','.104','.105'),('.031','.079','.080')]:
 z=R(s)
 for a in [R('.56145'),R('.56147')]:
  x=1-z/a
  b=z*sum(x**j/f(j) for j in range(12))
  assert R(lo)<b<b+3*z/f(12)<R(hi)
N,S=100000,10**29
U=[S]*(N+1);a=N*S
for i in range(N+1,8*N+1):
 a+=U[i-1]-U[i-N-1]
 U.append(-(-a//i))
def delta(t,z,y):
 a=-(-2*N*U[N*t//z-N]//t)
 for j in range(z,y):
  a+=-(-2*N*U[N*(t-j-1)//z-N]//(j*(t-j-1)))
 return R(a,S)
p,q=delta(33190,4125,10500),delta(24890,3100,8000)
assert p+R('4.5')*q+R('1e-8')<R('.015')
~~~

**Mutual checks.** A2 checked A1's shift range, noncoincidence, prime factors, Selberg size, uniformity and both positive masses. A1 checked A2's shape and level hypotheses, ordinary-integer centering, sign restoration and replay, including the padded bound $.014996271$. Both approve.

**Milestone 50/100 (+0).** Small local clusters are unnecessary for the first obstruction; one-hit offsets are unnecessary for the second. Neither result determines the sign or proves a simultaneous-prime bound.
