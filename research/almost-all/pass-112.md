# A112: Pair the tile frequencies and isolate a failure of local overlap

## A1. Pair the Laplace variables to reduce the diagonal cost

Keep [A111](pass-111.md)'s original $R_*,c,t,C_{2,10000}$ unchanged. We get
$$
 \boxed{\liminf R_*>-631,\qquad
        \limsup\mathbb E c^2<669,\qquad\limsup C_{2,10000}<669.}    \tag{1}
$$
Instead of separately estimating four copies of a divisor sum, take an $L^2$ bound on its square, retaining a two-frequency kernel. This permits a slower cutoff. The desired $-.50$ still does not follow.

### Auxiliary square and order of limits

Use A111's auxiliary $u$ with
$$
 g(x)=(1-x)(2+14x-19x^2-14x^3+40x^4+18x^5)
      =\sum_{j=0}^5c_j(1-x)^{j+1},\quad 0\le x\le1
$$
and zero beyond. The polynomial in parentheses has all positive degree-five Bernstein coefficients (replay below). Define $f(x)=\int_x^1(y-x)g(y)\,dy$ below one and zero beyond. **First** replace $f(x)$ by
$f_\eta(x)=\int_0^\eta f(x+u)\phi_\eta(u)\,du$
for a fixed smooth probability density compactly supported inside $(0,\eta)$. Use [A110](pass-110.md)'s correction $\mathcal D f_\eta$ and arithmetic support. Write $h_\eta=(\mathcal D f_\eta)(0)$, $h=\lim_{\eta\downarrow0}h_\eta=\int_0^1 Dg>.957$.

Set $a=5/2$ and $P(y)=\sum_{j=0}^5 (j+1)!\,c_j((1+y)/5)^j$. At $s=a+i\tau$, $\theta=\arctan(\tau/a)$, the Laplace kernel before correction is
$$
 K_\eta(s)=e^s s^{-4} P(e^{-2i\theta})\int_0^\eta e^{-su}\phi_\eta(u)\,du.
$$
The last factor is at most one in modulus and decays rapidly for **fixed** $\eta$. Thus A110's fourth-moment and separate second-moment tail estimates hold: the same ranges work at this fixed positive $a$ since the nonoscillating coefficients at zero and polynomial growth orders are unchanged. Take $Y\to\infty$ first. The mean then tends as $\eta\downarrow0$ to $24\int D g^2/h^2<74.722$ by A111. Below the limiting variance upper is $<.185$, so both strict bounds hold for sufficiently small fixed $\eta$. Every mark still has unit weight.

### Fourth moment with two frequencies left together

Write $X_s=e^{-J(s)}X(s)$ in A110's notation and $\lambda=(RV_w)^2/1.5$ for its model normalization. For $s'=a+i\tau'$ one has
$$
 \limsup_{Y\to\infty}(\lambda\mathbf E|X_s X_{s'}|^2)^{1/2}
 \le e^{J(2a)}
 \frac{|s|^2|s'|^2 |2a+s|^2|2a+s'|^2}
      {16a^3|s+s'|^2|s+\bar s'|^2}.                              \tag{2}
$$
Indeed, for one unrestricted family apply the prime integral of A110 (5) to
$\prod_{z\in(s,\bar s,s',\bar s')}(1-e^{-zu})-1$ with the four slots distinguished. The result is the product of all odd subset sums divided by the product of the nonempty even subset sums, by integrating exponential differences. The two families square that answer before taking the square root. For the cutoff correction, put $r=e^{-au}$, $d=\cos(\tau u)$ and $d'=\cos(\tau'u)$. After cancellation of the linear terms, the integrand removed above $b$ is
$$
 r^2(2+4dd'-2r(d+d')+r^2)\ge-2r^2
$$
by testing the four corners of $[-1,1]^2$. Thus the extra log after square root is at most $J(2a)$. This proves (2).

Apply Minkowski to the **double** inversion for $Z^2$ in the scaled model $L^2$ norm. For fixed $\eta$ passage to the limiting bound (2) is justified by Cauchy on the two fourth moments and the preceding tail estimates. Put $\xi=\tau/a$,
$B(\xi)=(9+\xi^2)|P(e^{-2i\theta})|/(1+\xi^2)$. Combining kernels gives
$$
 \limsup A_4^{1/2}
 \le \frac{e^{2a+J(2a)}}{16a^5 h_\eta^2}
 \iint_{\mathbb R^2}
 \frac{B(\xi)B(\xi')}{((\xi-\xi')^2+4)((\xi+\xi')^2+4)}
                \frac{d\xi\,d\xi'}{(2\pi)^2}.
$$
Use $2BB'\le B^2+(B')^2$. The integral of the reciprocal denominator in $d\xi'/(2\pi)$ is $1/(8(\xi^2+4))$, by convolution of two Cauchy densities. With $\xi=\tan\theta$ set $T(y)=(2+5y+2y^2)P(y)=\sum_i T_i y^i$. Then
$$
 \limsup A_4^{1/2}\le
 \frac{e^{2a+J(2a)}}{512a^5h_\eta^2}
             \sum_{i,j}T_iT_j(-1/3)^{|i-j|}.                       \tag{3}
$$
Indeed $B(\tan\theta)=|T(e^{-2i\theta})|$ and
$(1+3\cos^2\theta)^{-1}=\tfrac12\sum_{n\in\mathbb Z}(-1/3)^{|n|}e^{2in\theta}$.
The interval has length $\pi$ with measure $d\theta/(2\pi)$. The integral bound is finite independently of the smoothing factor, unlike the product of separate one-frequency bounds on the unsmoothed input.

Finally $J(2a)\le e^{-2ab}/(2ab)<.204$. Use $24/10000$ times the square of (3) for the variance. Substitute the mean and variance bounds into the two centered inequalities of A111, using $1.106+.431$ for the sum of standard deviations, to obtain (1).

### Outward replay

Keep the definitions through the function $\mathrm{price}$ from [A111](pass-111.md), with $a$ reset here. In this replay $h$ is a lower enclosure.

~~~python
a=F(5,2)
q=[2,14,-19,-14,40,18]
d=len(q)-1
assert min(sum(F(comb(i,j)*q[j],comb(d,j)) for j in range(i+1))
           for i in range(d+1))>0
g=mul([1,-1],q)
h=price(g,True); m=24*price(mul(g,g),False)/h**2
c=[(-1)**j*sum(comb(i,j)*u for i,u in enumerate(q)) for j in range(d+1)]
P=[sum(F(factorial(j+1)*u*comb(j,i),5**j) for j,u in enumerate(c)) for i in range(d+1)]
T=mul([2,5,2],P)
D=sum(x*y*F(-1,3)**abs(i-j) for i,x in enumerate(T) for j,y in enumerate(T))
def ex(t):return sum(t**j/factorial(j) for j in range(35))+2*t**35/factorial(35)
V=F(24,10000)*(ex(F('5.204'))*D/(512*a**5*h**2))**2
p=F('8.805')
s=2*a*b
assert s*F('.204')*sum(s**j/factorial(j) for j in range(10))>1
assert h>F('.957') and m<F('74.722') and V<F('.185')
assert (669-p*F('74.722'))**2>F('.185')*(669-p*p)
assert F('24.33')**2>669-p*p
assert p*(F('74.722')-F('7.4'))+F('1.537')*F('24.33')<631
~~~

## A2. Missing overlap inside the actual blocks; a sharp warning about marginal tests

Keep [A111 A2](pass-111.md)'s actual counts and weights. Let
$$
     F=f_0-x_0,\qquad G=g,\qquad
     H_*=\mathbb E\min(F,G).
$$
Both sides counted in $H_*$ have **composite** $P$ and genuine prime $Q$. The minimum is taken inside each original row-block, not on global counts. We get
$$
  \boxed{5.98962-x-H_*-o(1)\le W_*
           \le 8.02518-x-H_*+o(1).}                               \tag{A2.1}
$$
In particular the $.25$ test requires $\liminf(x+H_*)\ge5.73962$. The obstruction below shows why even the local unlabelled sum $F+G$ would not be enough, **even if one knew the global joint law**.

Indeed $(F-G)_+=F-\min(F,G)$. In $W_*$ the change on adding $e-12.50$ is between $-\mathbb E(12.50-e)_+$ and $\mathbb E(e-12.50)_+$. Interpolate both on A111's $[10.683,14.317]$; the midpoint is exactly $12.50$. Thus the two costs are bounded respectively by
$(14.317-12.471777342772)/2+o(1)$ and $(12.481977-10.683)/2+o(1)$ from [A104](pass-104.md)'s mean bounds on $e$. Now use $6.912236721524-o(1)\le\mathbb E f_0\le7.125691+o(1)$. Exceptional blocks cost $o(1)$ as in A111.

### An artificial block exchange preserving the entire pooled law

This part concerns **models only**, not an edit to $(mr^2+k,mr^2+k^2)$, and does not realize the actual row geometry, progressions or mixed congruence laws. Take [A087 A1](pass-087.md)'s weighted squarefree integer measures $\nu_P,\nu_Q$ at $Y=X$ (so this example uses the sum-of-two-squares norm measure). Interpret each block by its measure in normalized units; take two types of equal weight. Hats denote model statistics, with $\widehat M$ the mean positive shortage before any coprimality graph. In the baseline put $d\nu_Pd\nu_Q$ on each type. We construct an exchange with:

* **exactly** the same pooled joint law, both one-coordinate laws on each type, the whole prime-$P$ column, $F+G$, $x_0$, $e$ and both gross counts on each type;
* on each type the same integrals to arbitrary inverse-log accuracy for every norm divisor sum through $X^{.45}$ against an arbitrary linear observable, under A087's coefficient and log-mass bounds;
* $\widehat x\to1$ in both laws, yet $\widehat W_*$ is zero eventually in the baseline and $>6.002$ eventually after exchange. Also $\widehat M>5.976$ and $\widehat H_*<.0041$ after exchange.

Write $A',B'$ for the two **linear only** composite bands of [A110](pass-110.md): squarefree $P$ with least-factor exponent at least $.080$, or in $[.04125,.0739)$ respectively. Let $a,b$ be their $\nu_P$ masses, so $a>b$ eventually. Put
$$
 \phi=(b/a)1_{A'}-1_{B'},\qquad
                d\nu_\pm=(1\pm\phi(P)h(Q))\,d\nu_Pd\nu_Q .
$$
Here $|h|\le1$ will have integral zero both overall and on the rough event $R=\{P^-(Q)\ge X^{.045}\}$. Thus the laws are nonnegative and all claimed exact invariances follow by integration: $\int\phi=0$, $\phi$ vanishes on primes and is supported on the two bands. In particular the prime pair still gets one positive vote. We want $h$ almost one on primes but invisible to short divisors.

### Correct the norm parity by a single large tag

Use $\mu$ for the Möbius function and $J(Q)$ for the number of prime factors of $Q$ with exponent in $[.46,.47]$ (at most two). All integrals in this paragraph are against $\nu_Q$. Put
$$
 c=-\frac{\int_R\mu}{\int_R\mu J},\quad
 \delta=\frac{\int\mu(1+cJ)}{\nu_Q(R^c)},\quad
 h=\frac{-\mu(1+cJ)+\delta1_{R^c}}{1+2c+|\delta|}.
$$
We show that $0<c<10^{-9}$ eventually and $\delta$ is smaller than any inverse log power. The two required zero integrals are exact. In particular $h$ equals $1/(1+2c+|\delta|)$ on primes.

For the signed rough integral at total exponent $t$ and floor $q=.045$, the alternating sum of the fixed-slot volumes, starting with the **negative** prime, is
$$
             S(t)=-\rho(t/q-1)/t\quad(t\ge q)
$$
where $\rho$ is the Dickman function. Indeed [A095](pass-095.md)'s slot recursion gives $tS(t)=-1-\int_q^{t-q}S(u)\,du$ (empty before $2q$), which is the integrated delay equation. The split-prime multiplicity cancels the half density on every slot as in A087. Distinguishing a single prime in $J$ reverses the sign and removes that slot's factorial divisor. Consequently the limits in $c$ are
$$
       -\int_R\mu\to\rho(1/q-1),\qquad
       \int_R\mu J\to\int_{.46}^{.47}
               \rho((1-t)/q-1)\frac{dt}{t(1-t)}\ge .04\rho(11)>0.
$$
By $x\rho(x)\le\rho(x-1)$ the limiting ratio is at most $25/(12\cdots21)$. For the other correction, $\nu_Q(R^c)$ is bounded below already by semiprimes with their smaller exponent in $[.02,.03]$. A087 (1)'s one-coordinate Möbius cancellation applies to $T(1+cJ)$ for every tested divisor polynomial $T$: products after expansion have level at most $.45+.47=.92<1$ with only divisor multiplicity. Taking $T=1$ handles $\delta$; the $1_{R^c}$ correction against general $T$ then costs arbitrary inverse log powers by absolute divisor moments. This proves the projection claim. It does **not** allow extra arbitrary factors on the norm side.

### Prices of the exchange

Write $r$ for the limiting $\nu_Q$ mass of $R$ and reuse $a,b,c$ for their limits. The two prime masses tend to one. In the baseline the limiting vote is $r+a-b$; under the exchange it is
$$
                     r+a-b\ \pm\ 2b/(1+2c).
$$
Indeed the $F,G$ shifts are opposite and each has magnitude $b/(1+2c)$. The gross difference is $(1+a-b)r$ in both types. Thus even the sign of a large local vote excess is not fixed by the common pooled data. For the numerical checks, [A095](pass-095.md)'s total-volume arrays at $N=200000$ give $\mathrm{total}(9000)=(12476184284830,12477570604547)$; use A104's three other enclosures. The upper for the minimum uses $2\min(F,G)=F+G-|F-G|$ and averages the two signs.

~~~python
from fractions import Fraction as Q
from math import prod
assert Q(25,prod(range(12,22)))<Q('1e-9')
a,A,b,B,r,R=map(Q,['6.018024','6.018463','6.012499','6.014664','12.476184','12.477571'])
s=2*b/(1+Q('2e-9'))
assert R+A-b<Q('12.50')
assert (r+a-B+s-Q('12.50'))/2>Q('6.002')
assert (r+a-B+s-(1+A-b)*R)/2>Q('5.976')
assert (A+B-s)/2<Q('.0041')
assert Q('6.912236721524')-(Q('14.317')-Q('12.471777342772'))/2>Q('5.98962')
~~~

This obstruction is to **inferring local overlap from the stated projections**; it supplies no lower bound on the physical $W_*$ beyond (A2.1).

**Mutual checks.** A2 checked A1's two-frequency subset ratio and cutoff correction, Cauchy convolution, Fourier factor, smoothing limits, covariance and rational replay. A1 checked A2's positive-part prices, signed delay equation, tag level, local and pooled invariances, and independently replayed the four volume arrays and all bounds. Both approve.

**Milestone 50/100 (+0).** The square-tile collision cap is smaller but still too large. The block exchange is an obstruction to a particular inference, not evidence against the conjecture. Neither route guarantees a prime pair on any prescribed row.
