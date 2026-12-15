# A114: Project onto unmarked sites and price composite-test errors on the full cell

## A1. A projection on the true tiles and a test on unmarked sites alone

Return to the actual [A110](pass-110.md) labels, $c,t,R_*$ of [A111](pass-111.md), and no changes to isolation. We construct a signed tile variable $q$ which, like $t$, counts every mark with weight one before division by $B=10000$. Unlike $t$ it is a **single** divisor sum, not a square. With the explicit model means $\tau,m$ below, put
$$
 D_*=\mathbb E\big[(t-c-\tau+v)(q-c-m)\big]-m/B .                 \tag{1}
$$
The two factors use only **unmarked** positions and constants. In the ordered expansion the same-position terms are retained. We prove
$$
 \boxed{\begin{array}{ll}
 \limsup D_*\le .288 &\Longrightarrow\quad\liminf R_*>-.50,\\
 \limsup D_*\le 1.10 &\Longrightarrow\quad\liminf T(.066,5)>-.15,
                                   \quad\liminf x>.01314 .
 \end{array}}                                                     \tag{2}
$$
Neither upper on $D_*$ is proved. The second, weaker test bypasses $R_*$; both concern the square box in aggregate only.

### Raise the level for a single signed response

Set $r_0=1/2-1/\sqrt{\log L}$, $R_0=r_0L$, $b_0=.132$. Above $w=L^{4000}$ take linear labels for primes $\ell$ of cost $1.5\log\ell\le R_0$, and norm labels for split primes $\ell<\exp(b_0R_0)$ of cost $\log\ell$. As in [A110](pass-110.md), $X_j$ denotes a divisibility indicator and $g_j=1/\ell$ or $2/\ell$ its independent **model** probability. Labels at one prime on different sides remain separate. Over all subsets $A$ of total cost at most $R_0$, including the empty set, put
$$
 G=\sum_A\prod_{j\in A}\frac{g_j}{1-g_j},\qquad
 U=G^{-1}\sum_A\prod_{j\in A}\frac{g_j-X_j}{1-g_j}.
$$
At each position avoiding the small primes on both sides, give weight $U$; give zero elsewhere. Sum in the tile and divide by $B$ to obtain $q$. Every mark has no hit and hence contributes one, since $b_0r_0<.066$.

For every polynomial $F$ supported on these label sets, model orthogonality gives
$$
              \mathbf E(U F)=F(0)/G .                             \tag{3}
$$
Indeed for a monomial on a nonempty supported set $D$, only subsets $A\subset D$ (including equality) can contribute, and their signs sum to zero. This applies to $1,U$ and **the full** A110 weight $Z^2$: $2R<R_0$ and $.264R<b_0R_0$. All three have value one at zero. The coefficient of a label monomial on $D$ in $U$ has modulus at most $\prod_{j\in D}(1-g_j)^{-1}=O(1)$ by downward closure and $\sum_{j\in D}g_j\ll L/w$.

Write $\tau=(LV_w)^2\mathbf E Z^2$ and $m=(LV_w)^2/G$. Then
$$
 \begin{split}
 \mathbb E q=m+o(1),\quad \mathbb E t=\tau+o(1),\quad
 \operatorname{Var}q=\operatorname{Cov}(t,q)+o(1)=m/B+o(1),\\
 \limsup m<29.404,\quad \limsup \operatorname{Var} t<.072,\quad
                    \limsup \operatorname{Var}(t+q)<.081.          \tag{4}
 \end{split}
$$

### Physical transfer and constants

For the mixed moments apply A110's labelled transfer to $U,U^2,Z^2 U$. Products on distinct positions give the products of the model means, and (3) supplies the same-site contribution $m/B$. Indeed the summed square-root discrepancy of [A107 (2)](pass-107.md) costs at most $Y^{2r_0+O(1/\log L)}$ per shift since $2R<R_0$. The large-prime density error is bounded by the same absolute expansion as in A110 with at most three copies. For signed weights smooth the sharp edges within scaled width $L^{-J}$ rather than squeezing signed sums. The derivative costs are fixed log powers swallowed by the moving slack, taking the small-sieve savings sufficiently large afterwards. The boundary contains $O(YL^{-J}+\sqrt Y)$ positions per shift. The absolute weights are bounded by fixed powers of the divisor functions of the four arguments. Their fixed moments sum to $Y L^{O(1)}$ by Hoelder, linear injectivity on the slightly enlarged box and the norm representation bound. Thus Cauchy makes the boundary cost negligible for large fixed $J$. This retains the original small-prime and tile factors, including shifts with a zero coordinate.

For the denominator, at fixed total norm cost $s R_0$, the linear part gives
$$
             (R_0 V_w/1.5)\big((1-s)_++o(1)\big)
$$
uniformly by [A106 (4)](pass-106.md)'s dimension-one Laplace calculation. The unrestricted norm-label mass is asymptotic to $e^\gamma b_0 R_0 V_w$ by split-prime Mertens. Under that normalized mass, hits occur independently with probabilities $2/\ell$ and $\mathbf E s=b_0+o(1)$ by prime harmonic summation. Use $(1-s)_+\ge1-s$. Thus $\limsup m\le6/(e^\gamma b_0(1-b_0))<29.404$ using A108.

To sharpen the **original** variance of $t$, apply [A112 (2)–(3)](pass-112.md) to the old $g(x)=30x(1-x)^2$ with $a=7/2$, not to A112's new weight. Its kernel already decays as the fifth inverse power, so no smoothing is needed. Use $2a=7$ in its polynomial and A110's $h>.8165$. The computation below gives the last two bounds of (4).

### Center without assuming independence from the marks

Expanding the two unmarked sums in (1), (4) gives
$$
             D_*=-R_*-\operatorname{Cov}(c,q)+o(1).
$$
Along any joint limiting subsequence write $p_0=\lim\mathbb E c$, $z=\lim\operatorname{Var}c$, $d=\lim D_*$. The moments are bounded by A112 and (4). Then
$$
       z\le p_0(v-p_0)+d+\sqrt{.081z},
 \qquad\liminf_{\rm sub} R_*\ge -d-\sqrt{.0029404z}.
$$
For $d\le.288$ the first bound implies $\sqrt z<3.89$ by $p_0(v-p_0)\le v^2/4$ and [A101](pass-101.md); hence the first implication. For $d\le1.10$ maximize $\sqrt{.081z}-z$ to obtain $p_0(p_0-v)\le1.10+.081/4$, forcing $p_0<v+.1499$. Use [A095 (1)](pass-095.md) and [A105](pass-105.md) for the second implication.

### Outward replay

Here $J(2a)\le e^{-2ab}/(2ab)<.086$ in A112's notation.

~~~python
from fractions import Fraction as F
from math import comb,factorial
a=F(7,2); b=F('.264')
s=2*a*b
assert s*F('.086')*sum(s**j/factorial(j) for j in range(15))>1
c=[0,30,-30]
P=[sum(F(factorial(j+1)*u*comb(j,i),7**j) for j,u in enumerate(c)) for i in range(3)]
T=[0]*5
for j,u in enumerate(P):
 for i,v in enumerate((2,5,2)):T[i+j]+=u*v
D=sum(x*y*F(-1,3)**abs(i-j) for i,x in enumerate(T) for j,y in enumerate(T))
def ex(t):return sum(t**j/factorial(j) for j in range(35))+2*t**35/factorial(35)
V=F(24,10000)*(ex(F('7.086'))*D/(512*a**5*F('.8165')**2))**2
m=6/(F('1.781')*F('.132')*F('.868'))
assert m<F('29.404') and V<F('.072')
assert F('.072')+3*m/10000<F('.081')
assert F('3.89')**2>F('7.402')**2/4+F('.288')+F('.285')*F('3.89')
assert (F('.50')-F('.288'))**2>F('3.89')**2*m/10000
assert F('1.10')+F('.081')/4<F('.1499')*(F('7.40036')+F('.1499'))
~~~

## A2. Charge the errors globally at a higher level, without moving the hinge

Retain [A113 A2](pass-113.md)'s **physical** $W_*$ and its exact row-block support. We reduce the error of the composite-only approximation substantially, by paying the errors on **larger, unselected positive populations**. For a *different* observable $V_1$ we get
$$
       \boxed{|W_*-V_1|\le .007810+o(1),\qquad
             \limsup V_1\le .24218\ \Longrightarrow\ \limsup W_*<.25.}
                                                                    \tag{A2.1}
$$
Hence the stated test would give [A110](pass-110.md)'s aggregate implications. This sharpens the calibration, **not** the bound on the unknown signed sum. The new weights can be large.

Define $V_1$ by the A113 formula (A2.2) with all the same floors $p,z,b,q$, pre-sieve, midpoint convention, $[T_P]=1,[T_Q]=0$ and only the following parameter changes:
$$
 \theta_P=.4749,\quad\theta_Q=.4400,\qquad
                s_P=.008,\quad s_Q=.00005 .
$$
Here $\theta_i$ are the respective sieve levels and $s_i$ are radii for the two-square combinations. In particular no norm-prime distribution at linear level $.4749$ is asserted. The gross signed calibration still uses just
$$
              (.016,.4400),\quad(.4749,.0001),\quad(.016,.0001)
$$
on the selected blocks. These meet [A107 (A2.2)](pass-107.md); the closest last constraint is $2(.4749)+.0001=.9499$. Thus the A113 argument up to the four nonnegative width errors is unchanged.

### A full-cell positive-product bound in the ordinary row units

For nonnegative one-side divisor polynomials $D_P,D_Q$ of the kinds below, with bounded prices and respective levels $\alpha,\beta$, we use
$$
       \mathbb E\left[\frac1U\sum_{k\ {\rm in\ block}}
                           D_P(P)D_Q(Q)\right]
         \le [D_P][D_Q]+o(1),\qquad 1.5\alpha+\beta<.998 .           \tag{A2.2}
$$
Both sides are presieved as in A113, the original offset class is imposed, and $\mathbb E$ uses **all blocks**, not a subset chosen after testing. There is **no** positive part in (A2.2). It suffices to consider one sieve width and one positive square. Replace the frozen by the original bump, costing $o(1)$ by the physical divisor bound as in A113.

First fix a large prime cutoff $D$ containing the prime divisors of $2mW$, and write $\mathfrak S_{r,W}^{\le D}$ for the partial product of [A070](pass-070.md). Uniformly in $r$,
$$
       \mathfrak S_{r,W}^{-1}
       \le (1+o_{D\to\infty}(1))(\mathfrak S_{r,W}^{\le D})^{-1}.
$$
Indeed above $D$ the generic root count $2+\chi_{-m}(\ell)$ is an upper bound even when $\ell\mid r(mr^2+1)$. The product of the resulting minimum factors converges by the same fixed-character prime sum as A070. This upper replacement is where positivity matters. For fixed $D$ the reciprocal on the right is periodic of constant modulus. Work on each of its row residue classes. Smoothly majorize the scaled box and nonnegative normalized offset bump, with arbitrarily small fixed integral excess. If the bump depends on the scaled row, include its normalized factor $X^{.499}\psi/I_r$ in this smooth majorant. The constants implicit here and in the following period estimates can depend on $D$.

Here is the two-variable discrepancy for the unequal side lengths $R=X^{.5},H=X^{.499}$. Repeat [A107 (2)](pass-107.md)'s Poisson proof with one site, parabola $k=-mr^2$ and split lines $k=\pm\sqrt{-m}\,r$ at primes above $w$. Joint hits at a prime give only boundedly many points. At primes on a parabola the same quadratic Gauss bound holds since $\ell\nmid 2m$. At primes on a line, a nonzero frequency $(h,j)$ must satisfy $h^2+mj^2\equiv0$ there. After dividing out a common divisor $e$ from the parabola modulus as in A107, the line lattice with product modulus $B$ has minimum spacing $\gg_m\sqrt B$ since the same positive definite condition holds on differences. Thus A107's off-zero bound per divisor pair $d_P,d_Q$ is now
$$
                   \ll X^{o(1)}(R/H)\sqrt{d_P}.
$$
In detail the period $M$ including small congruences gives prefactor $RH/M^2$, but the Fourier ball can use radius $X^\epsilon M/H$ instead of $X^\epsilon M/R$; use arbitrary fixed $\epsilon$ and smooth decay. This gives the indicated $R/H$ loss up to arbitrarily small powers. Summing costs at most $X^{.001+1.5\alpha+\beta+o(1)}$, below the area exponent $.999$. Small-prime Bonferroni at depth near $(\log L)^2$ has subpower periods and multiplicity. For the boundary error use its last symmetric sum times the absolute divisor expansion, just as in A070.

At the zero frequency the small-prime average through $D$, **including the reciprocal weight**, is exactly $V_D^2$ conditional on the legal cell: on each row class the offset survival probability equals $\mathfrak S_{r,W}^{\le D}V_D^2$. At $D<\ell\le w$ the row-averaged forbidden fraction is $(2+\chi_{-m}(\ell))/\ell+O_m(\ell^{-2})$ since only boundedly many row residues are exceptional. Thus the remaining small-prime product divided by $(V_w/V_D)^2$ is $1+o_{D\to\infty}(1)$ uniformly for $w>D$. For $\ell>w$ the two marginal hit laws have errors $O_m(\ell^{-2})$ and the joint hits cost $O_m(\ell^{-2})$, by the parabola and line description. Replace by the independent model as in [A108 A1](pass-108.md): the two square indices give at most three assignments of a label, the other side one, with absolute coefficients bounded by a fixed log power per polynomial before grouping. The telescoping cost $O_m(w^{-1}L^{O(1)})$ is negligible here (the Euler product uses at most $9/\ell+O_m(\ell^{-2})$ and the dual coefficient costs $O(L)$). The small-sieve factorial error also beats the log powers. The row and offset cell factors cancel against the row count and $W$ in $U$; the remaining $L^2 V_w^2$ gives the two prices. Take the smooth excess to zero and then $D\to\infty$. This proves (A2.2) in the required direction.

### Price actual prime columns by a positive square

On the three linear widths $U_j-L_j$ with $j=p,z,b$, replace the opposite *prime* requirement by the larger A113 square $J_Q(.2855/2)$, with limiting price $2/.2855$. On the norm width use $J_P(.3710/2)$ instead. These products meet (A2.2):
$$
             1.5(.4749)+.2855=.99785,\qquad
             1.5(.3710)+.4400=.99650.
$$
The pre-sieve already holds on contributing points, and the square equals one at primes. This replacement is an **upper bound for a width**, not a comparison of the signed charges themselves. By [A100](pass-100.md) write $\Delta(\theta,z)=2\rho(\theta/z-1)/\theta$ for the upper-minus-lower sieve price bound, with Dickman's $\rho$. The total weighted absolute error on the original votes is at most
$$
       \frac{\sum_{j=p,z,b}\Delta(.4749,j)}{.2855}
            +\frac{\Delta(.4400,q)}{.3710}+o(1).
$$
The half from the midpoint has canceled each numerator two from the opposite square. As in A113 the prime-pair vote is one and square removal on the true margins costs $o(1)$. Apply Lipschitz continuity block by block. This proves (A2.1) with the following outward replay, using the upper Dickman recursion of A100 and rounding the delay argument down.

~~~python
from fractions import Fraction as F
N,S=100000,10**25
u=[S]*(N+1); t=N*S
for j in range(N+1,12*N+1):
 t+=u[j-1]-u[j-N-1]
 u.append(-(-t//j))
def width(a,z):return F(2*N*u[(a-z)*N//z],S*a)
p=sum(width(47490,z) for z in (8000,4125,7390))
q=width(44000,4500)
assert p<F('.002229699') and q<F('1.01e-8')
assert p/F('.2855')+q/F('.3710')<F('.007810')
assert F('.007810')+F('.24218')<F('.25')
~~~

**Mutual checks.** A2 checked A1's supported projection of the original square, signed boundary treatment, mixed diagonal, revised variance and both centered implications. A1 checked A2's ordinary periodic normalization, unequal Fourier scales and split-line lattice, legal block and full-cell levels, and the half-width charges. Both independently replayed the constants and approve.

**Milestone 50/100 (+0).** These are two distinct, still-open aggregate tests. A sharper error bound on the second test is not an upper bound on the remaining signed composite sum or a prime-pair guarantee.
