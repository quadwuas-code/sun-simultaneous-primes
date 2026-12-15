# A111: Bound the original centered tile loss and split the prime conductors

## A1. Price the centered loss on the original tiles by a second square

Use exactly [A110 (2)](pass-110.md), with its original $c,t$ and $B=10000$; write
$$
 R_*=\mathbb E[c(t-c)]-\mathbb E c\,(\mathbb E t-v).
$$
No coprimality, distinct-coordinate or extra sieve restriction is added to this test. We get
$$
 \boxed{\liminf R_*>-727,\qquad
        \limsup \mathbb E c^2<763,\qquad\limsup C_{2,10000}<763.}   \tag{1}
$$
The elementary $t\ge c$ gave only $R_*\ge-8.805(104.52-7.4)-o(1)$, and A110 gave a collision cap of 955. This is still far from $-.50$.

### Change the majorant, not the statistic

Define an auxiliary tile weight $u$ by [A110 (3)](pass-110.md), retaining all its cutoffs, its correction $\mathcal D$, and the presieve. Change only the input polynomial to
$$
 f(x)=\int_x^1(y-x)g(y)\,dy\quad(0\le x\le1),\qquad
 g(x)=(1-x)^2(3+25x-68x^2+66x^3+127x^4)
$$
with both zero above one. The displayed polynomial is nonnegative since $25-68x+66x^2>0$. As before, $u\ge c$, including the full unit contribution of every mark. We show
$$
            \limsup\mathbb E u<82.372,\qquad
            \limsup\operatorname{Var}u<2.                         \tag{2}
$$
On any joint limiting subsequence put $p_0=\lim\mathbb E c\le8.805$, $y=\lim\mathbb E c^2$. Then
$$
 y\le 82.372p_0+\sqrt{2(y-p_0^2)} .
$$
For $y\ge763$ the right side increases up to $p_0=8.805$, where it is below $y$ by the last checks and monotonicity. Thus $y<763$. For the original centered expression use
$$
 R_*=\mathbb E c\,(v-\mathbb E u)
        +\operatorname{Cov}(c,t-u)+\mathbb E[c(u-c)] .
$$
The last term is nonnegative even on tiles where the two weights differ substantially. Centered Cauchy and A110 bound the limiting loss by
$$
       (82.372-7.4)p_0+2.521\sqrt{763-p_0^2}<727,
$$
again increasing up to $8.805$. This proves (1), not a change from $t$ to $u$ in the goal.

### Preserve cancellation inside the polynomial

Write $g(x)=\sum_{j=0}^4 c_j(1-x)^{j+2}$ below one, so $c_j$ in order are $153,-595,892,-574,127$. In A110's Laplace inversion the new kernel is
$$
 K(s)=\frac{e^s}{s^5}\sum_{j=0}^4\frac{(j+2)!\,c_j}{s^j},
 \qquad \Re s=a=7/2.
$$
It still decays as $O((1+|\Im s|)^{-5})$, so [A110 (4)–(5)](pass-110.md)'s distinct-position transfer, separate diagonal and integrable tails apply unchanged. With $D$ as there and $h=(\mathcal D f)(0)$, Fubini and the second-moment inversion give
$$
        h=\int_0^1 D g,\qquad \lim\mathbb E u=24h^{-2}\int_0^1 D g^2 .
$$
For $b=.264$, put $d(x)=x\log(x/b)-x+b$ above $b$, zero below. Bound
$$
 x-d(x)+\frac{(x-2b)_+^3}{3}-\frac{(x-3b)_+^4}{144b^3}
 \le D(x)\le x-d(x)+\frac{(x-2b)_+^3}{12b^2}.
$$
Indeed in the two-variable correction $b^2\le u_1u_2\le1/4$ on the simplex, and in the last correction $u_1u_2u_3\ge b^3$. The plain integrals of the remaining length are $(x-jb)_+^{j+1}/(j+1)!$ before the extra $1/j!$. These checks in particular give $h>1$.

For the diagonal fourth moment set
$$
 P(y)=\sum_{j=0}^4(j+2)!\,c_j((1+y)/7)^j=\sum_i P_i y^i,\qquad
 D_P=5\sum_i P_i^2+4\sum_i P_iP_{i+1}
$$
with zero extension. Substitute $\Im s=a\tan\theta$ in the A110 fourth-root Minkowski bound. Since $1/s=(1+e^{-2i\theta})/7$, it becomes
$$
 \limsup A_4^{1/4}
 \le\frac{e^a}{16\pi a^{7/2}h}
  \int_0^{\pi/2}(5+4\cos(2\theta))|P(e^{-2i\theta})|\,d\theta
 \le\frac{e^a\sqrt{5D_P}}{32a^{7/2}h}.
$$
The second inequality is Cauchy in the indicated positive measure and exact cosine orthogonality. Estimating the five coefficients separately would lose the cancellation. As in A110, the variance upper is $24/10000$ times the fourth power of this bound.

### Outward replay

Here $\mathrm{tail}(n,r,j)=\int_r^1 x^n(x-r)^j dx$. Integrate the first debit by parts and choose a log endpoint according to each monomial's sign.

~~~python
from fractions import Fraction as F
from math import comb, factorial
b=F('.264'); a=F(7,2)
def mul(p,q):
 t=[0]*(len(p)+len(q)-1)
 for i,x in enumerate(p):
  for j,y in enumerate(q): t[i+j]+=x*y
 return t
r=(1-b)/(1+b)
z=2*sum(r**j/j for j in range(1,82,2))
assert 2*r**83/(83*(1-r*r)) < F(1,10**19)
def tail(n,r,j):
 return sum(comb(j,i)*(-r)**(j-i)*(1-r**(n+i+1))/(n+i+1) for i in range(j+1))
def price(g,lower):
 s=0
 for n,u in enumerate(g):
  y=z+(F(1,10**19) if (u>0)==lower else 0)
  d=(y-tail(n+1,b,0))/(n+2)-tail(n,b,1)
  h=tail(n,2*b,3)
  t=h/3-tail(n,3*b,4)/(144*b**3) if lower else h/(12*b*b)
  s+=u*(F(1,n+2)-d+t)
 return s
q=[3,25,-68,66,127]
g=mul([1,-2,1],q)
h=price(g,True); m=24*price(mul(g,g),False)/h**2
c=[(-1)**j*sum(comb(i,j)*u for i,u in enumerate(q)) for j in range(5)]
P=[sum(F(factorial(j+2)*u*comb(j,i),7**j) for j,u in enumerate(c)) for i in range(5)]
A=5*sum(t*t for t in P)+4*sum(x*y for x,y in zip(P,P[1:]))
U=sum(a**j/factorial(j) for j in range(25))+2*a**25/factorial(25)
v=F(24,10000)*(5*A*U**2/(32**2*a**7*h**2))**2
p=F('8.805')
assert h>1 and m<F('82.372') and v<2
assert (763-p*F('82.372'))**2>2*(763-p*p)
assert F('26.19')**2>763-p*p
assert p*(F('82.372')-F('7.4'))+F('2.521')*F('26.19')<727
~~~

## A2. A conductor split on the actual prime-bearing blocks

Use [A110 A2](pass-110.md)'s exact $.499$ cell, units, row-block weights and votes. As there $e$ counts prime $P$ with squarefree $.045$-rough $Q$, $f_0$ counts prime $Q$ with squarefree $.080$-rough $P$, $x_0$ their intersection and $g$ the unsigned negative vote count, all divided by $U$. Thus $Z=e+f_0-x_0-g$ counts a prime pair **once**. We obtain
$$
      \boxed{ W_*\le8.02518-x+o(1),\qquad M\le8.37765-x+o(1). }      \tag{A2.1}
$$
This is only a small gain on the $.25$ and $.70$ tests; neither follows.

### Preserve the conductor denominator for the high zeros

We may replace $.138$ by $.14013$ in [A108 (A2.2)](pass-108.md), including the divisor weights. This is a deduction on the sampled blocks, not a claim that the published continuous theorem applies there. Use A108's smooth explicit formula. With primitive conductor $d\le X^{.138}$ keep its entire proof, including its original height. Enlarging the range of **multiples** in the character expansion is harmless: the same bound $\sum_{q\le X^{.14013},\,d\mid q}1/\varphi(q)\ll L^2/d$ holds throughout, and the discarded conductors of A108 still cost arbitrary log savings. The total per-character explicit-formula, induction and prime-power errors after character expansion are $O_f(X^{.14013}L^2/h)$ as a sum over the moduli, still negligible.

On $X^{.138}<d\le X^{.14013}$ truncate at $T=X^{.55001}$; $Th/X\gg X^{.00001}$ allows any required smooth tail saving. Use [Koukoulopoulos (1.2), p. 2](https://arxiv.org/pdf/1405.6592#page=2) with $c_*=2.40001$ and put
$$
        \lambda=c_*(2(.14013)+.55001)=1.9926563027 .
$$
For zeros $\beta\le .863$ use the continuous mean square with the $X^{.001}$ sparsity loss exactly as in A108. On summing primitive characters, the bound for A108 (A2.3) restricted to these zeros is
$$
      \ll L^{O(1)}X^{.001}
       \big(X^{.83027-1}+X^{-(2-\lambda).137}\big),
          \qquad (2-\lambda).137=.0010060865301.
$$
Cauchy on a dyadic conductor range costs $O(D)$ for the square root of the character count, canceled by the $1/D$ from multiples, as before.

For $\beta>.863$ **do not use this Cauchy step**. Keep the factor $L^2X^{-.138}$ and take absolute values of the individual smooth zero terms, each $O_f(X^{\beta-1})$ even at a fixed endpoint. Summing density on strips of width $1/L$, their total contribution after the multiples sum is
$$
         \ll_f L^{O(1)} X^{-.138+(\lambda-1).137},
                   \qquad (\lambda-1).137=.1359939134699 .
$$
No additional zero removal is needed in the new conductor range. Both exponents save a fixed power. This proves the new unweighted AP assertion, and the final divisor-weight insertion uses A108's trivial estimate and Cauchy as before.

### Use the gain before taking local positive parts

Apply the two sieves of [A109 A2](pass-109.md) at level $.14012$ on the genuine prime-$P$ support. The fixed cell and small-prime pre-sieve fit in the slack. With smooth interval envelopes of integral error less than $10^{-5}$ this yields $10.683<e<14.317$ off blocks of negligible weight. Keep $d_0=a^\circ-b^\circ>11.788$ there, renaming A110's gross difference to avoid confusion with the conductor. For $t=12.50$ or $11.788$ separately,
$$
     (Z-t)_+\le f_0-x_0+(e-t)_+
         \le f_0-x_0+\frac{14.317-t}{3.634}(e-10.683).
$$
Use the first $t$ for $W_*$ and the second for A105's unmatched count since $(Z-d_0)_+\le(Z-11.788)_+$. Exceptional and final merged blocks cost $o(1)$ by the A110 uniform cap. The global bounds $\mathbb E e\le12.481977+o(1)$ and $\mathbb E f_0\le7.125691+o(1)$ of A104, together with $\mathbb E x_0=x+o(1)$, give (A2.1). This still charges the entire unmatched positive norm-prime margin and drops the negative votes; no local control of their difference is asserted.

Replay with [A106](pass-106.md)'s four delay arrays and its $1/20000$-tick function $\mathrm{sv}$. Rescale the inputs here by $5$ so as to use the finer $1/100000$ ticks instead.

~~~python
def fine(t,z):
 return 2*N*l[t*N//z]//t,up(2*N*H[up(t*N,z)],t)
assert fine(14012,4500)==(10683277092292,14316407945190)
a,b=map(F,('10.683','14.317'))
assert F(10683277092292,S)*F('.99999')>a
assert F(14316407945190,S)*F('1.00001')<b
for t,c in [('12.50','8.02518'),('11.788','8.37765')]:
 assert F('7.125691')+(b-F(t))*(F('12.481977')-a)/(b-a)<F(c)
~~~

**Mutual checks.** A2 verified the corrected polynomial, simplex bounds, Laplace and cosine factors, centered inequalities and arithmetic. A1 checked the primary density estimate, conductor split, two error exponents, AP transfer, local convex prices and arithmetic. Both approve.

**Milestone 50/100 (+0).** Both estimates are for the original aggregate samples. The square-tile and local prime-bearing tests remain open, with no individual-start guarantee.
