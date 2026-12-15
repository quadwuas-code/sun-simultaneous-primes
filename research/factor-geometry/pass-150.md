# C150: A uniform twist estimate and a 26-factor partner on every start

**55/100 (+0).** Using the externally stated Dirichlet zero-free half-plane, we bound scalar logarithmic twists of the original signed vector and bring the long-window factor cap from 42 to 26 for every sufficiently large start. These are internal deductions using that input, not independent certification. Neither the packet estimate nor a second prime on every start follows.

## C1. An external strip supplies the scalar twists on the original signed vector

**Source update.** [OpenAI's scope note](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/003.md) and [Lean theorem statement](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean) give nonvanishing for $\Re s>7/8$, all Dirichlet characters, apart from the principal pole. We inspected this source, not a local rebuild of its proof. The following deductions use that external result. It is **stronger** than the necessary conclusion of [C147 (157)](pass-147.md), so the implication there should not be read as evidence against the packet estimate. None of our packet arguments proves the strip.

Take [C144](pass-144.md)'s original whole signed $Y$ and [C142](pass-142.md)'s $R_n$ with $z=X^{1/2200000}$. Then
$$
 \boxed{\begin{aligned}
 \sup_{\substack{I\subset(X,5X)\ {\rm interval},\ \alpha\in\mathbb R\\
                  X^{.8728}\le |t|\le X^{1.1731}}}
  \left|\sum_{m\in I}Y_m m^{it}e(\alpha m)\right|
    &\ll X^{15/16+o(1)},\\
 R_n &=1+O(X^{-1/17600000+o(1)})\qquad (X<n\le2X).
 \end{aligned}}                                                       \tag{163}
$$
The first estimate holds for $\Lambda$ as well, including the whole height range of C148, and improves the required scalar exponent in C146. It does **not** bound the mass of a packet on a $W=X^{.7405+o(1)}$ mask. The second puts **every** sufficiently large start in the ordinary regime $R_n>c$ for the small fixed $c$ of C145; the low-value transfer cannot pay the outstanding bill that way.

### A twisted prime estimate with an additive displacement

For $M$ sufficiently large, $I\subset[M,5M]$, any $\chi\bmod q$ and real $\lambda,t$, put $B_0=1+M|\lambda|\le M$. We show
$$
 \sum_{m\in I}\Lambda(m)\chi(m)m^{it}e(\lambda m)
 =1_{\chi=1}\int_I x^{it}e(\lambda x)\,dx
 +O\left(M^{7/8}\sqrt{B_0}(\log M)^3\log(q(3+M+|t|))\right).            \tag{163a}
$$
Set $\delta=1/\log M$. On $7/8+\delta\le\sigma\le2$ the logarithmic derivative of $(s-1)^{1_{\chi=1}} L(s,\chi)$ is $O(\delta^{-2}\log(q(3+|\Im s|)))$. Indeed at center $2+i\Im s$ take radius $9/8-\delta/2$. The external theorem gives an analytic logarithm in this disk; its real part is bounded above by $O(\log(q(3+|\Im s|)))$ by partial summation of the periodic character, with the principal pole canceled. At the center it is bounded below by the Euler product. Sum the differentiated Taylor bounds from C147's nonnegative real-part argument to get the estimate.

Smooth $1_I(My)$ only within $O(1/M)$ of the endpoints, by a unit-mass convolution, getting $w(y)$ supported in $[1/2,6]$ with bounded variation and $\|w''\|_1\ll M$. Integer and integral endpoint costs are $O(\log M)$. Write $V(s)$ for the Mellin transform of $w(y)e(\lambda My)$. On each vertical line in this strip,
$$
 \int_{\mathbb R}|V(\sigma+iv)|\log(q(3+|v-t|))\,dv
  \ll \sqrt{B_0}\log M\log(q(3+M+|t|)).
$$
Through $|v|\le100 B_0$ this follows by Cauchy and Parseval in $\log y$. From there to $M^4$ integrate once by parts in the phase $v\log y+2\pi\lambda My$ to get $O(1/|v|)$: its derivative has magnitude $\gg |v|$ and the remaining amplitude has bounded variation. Above $M^4$ two integrations in $\log y$ give $O(M^2/|v|^2)$. Shift the integral of $-L'/L(s-it,\chi) M^s V(s)$ from 2 to $7/8+\delta$. The horizontal sides vanish by these bounds, and the only pole crossed is $1+it$ in the principal case, giving the stated integral after removing the smoothing. This proves (163a).

For C142's nonprincipal primitive $\chi$ take $\lambda=t=0$. Partial summation over successive dyads gives
$$
 \sum_{m>z}\frac{\Lambda(m)\chi(m)}{m\log m}
       \ll z^{-1/8}(\log X)^{O(1)} .
$$
This is the Euler logarithm tail at one, by the same convergence from $\Re s>1$. Prime powers $p^j>z$ with $p\le z$ and $j\ge2$ contribute $O(z^{-1/2})$ in absolute value: split at $\sqrt z$, using $O(1/z)$ per smaller prime and $O(1/p^2)$ per larger one. Removing the small prime factors from the Euler product therefore proves the second line of (163).

### All additive frequencies, not only the rational ones

For $M=X$ take a reduced $a/q$ with $q\le X^{7/8}$ and $|\lambda|=|\alpha-a/q|\ll X^{-7/8}/q$ by Dirichlet approximation. At $q\le X^{1/8}$ expand $e(am/q)$ on the unit group in multiplicative characters. The coefficient absolute sum is $\le\sqrt q$ by Parseval; nonunit prime powers cost $O((\log X)^2)$. Since $qB_0\ll X^{1/8}$, (163a) gives $X^{15/16+o(1)}$ in error. The principal integral is $O(X/|t|)$ by one phase integration since $|t|\gg B_0$ with a power margin. Its coefficient has modulus at most one.

For $X^{1/8}<q\le X^{7/8}$ use [C112](pass-112.md)'s exact two-fold identity **before** any gcd deletion. Its boxes with all scales $\le20X^{2/3}$ group into two products $A,B\gg X^{1/3}$ with $AB\asymp X$. Absorb $m^{it}$ separately into their coefficients. The squared bilinear sum is
$$
             \ll X^{2+o(1)}((A+B)/X+1/q+q/X)
$$
by [C137](pass-137.md)'s geometric-sum argument with the same product interval as [C138](pass-138.md): at fixed pair on one side the two interval constraints cut out one interval on the other. This proves the desired saving for those boxes.

A free variable of length scale $N\gg X^{2/3}$ in the other boxes can be treated directly. The same proof handles **every** $N\gg X^{.5434}$, so it also applies to the smooth multiples $G$ of C144, independently of the rational approximation. At fixed complementary factor $d$, the phase in cycles is $t\log u/(2\pi)+\alpha du$. Put $\lambda_3=|t|/N^3$ and difference once with $H_0=\lfloor\lambda_3^{-1/3}\rfloor\ll N$. As in C147 the differenced second derivative at shift $h$ is of constant sign and size $\asymp h\lambda_3$. Thus on any subinterval of the dyad the unweighted sum divided by $N$, squared, costs
$$
 \ll H_0^{-1}+\frac1{H_0}\sum_{h\le H_0}
            \left(\sqrt{h\lambda_3}+\frac1{N\sqrt{h\lambda_3}}\right)
 \ll \lambda_3^{1/3}+|t|^{-1/3}.
$$
Here $\lambda_3\ll X^{1.1731-3(.5434)}=X^{-.4571}$. After taking the square root the saving exceeds $.076$ in the exponent. Partial summation restores the smooth and logarithmic weights; dyadic summation and complementary multiplicities cost $X^{o(1)}$ beyond the total length scale $X$.

Finally use $Y=B-G-E$ from C144. The estimate for $\Lambda$ applies to $B$ by partial summation and removing higher powers. The exceptional $E$ has $\ell^1$ norm $\ll X^{1-.0868+o(1)}$ by the square-divisor count there. This proves (163) on the actual signed input without selecting by factor order or subtracting any data-dependent phases. The collective collision estimate $\mathcal E_K(Y)\ll X^{1.5869}$ remains open.

## C2. From 42 to 26 possible prime factors on every sufficiently large start, using the external input

Use the external Dirichlet nonvanishing result stated in C1 and its uniform prime-sum consequence. This section is an **internal deduction using that input**, not an independent certification of the source. For $X<n\le2X$, $M=\lceil X^{.52501}\rceil$, $2M<k\le2.1M$, $P=n+k$, $Q=n+k^2$, put
$$
 \delta=1/980000,\qquad Z_*=X^\delta,\qquad U_*=(M/10)G_{Z_*}(n)/L.
$$
Take [C100](pass-100.md)'s sample at $Z_*$: $P$ prime, $Q$ squarefree, $(Q,n+1)=1$, and $P^-(Q)>Z_*$. On **every sufficiently large start**,
$$
 \boxed{\begin{aligned}
     \#\{\Omega(Q)\le26\}&>.005\,U_*,\\
     \#\{4\le\Omega(Q)\le26\}&>.0006\,U_* .
 \end{aligned}}                                                        \tag{164}
$$
The first conclusion extends and reprices C100's previously restricted second line, improving on [C144 (152)](pass-144.md)'s all-start 42. The second is a forced **composite** population, not evidence for prime pairs. The window differs from Team B's high half.

### One prime profile on all rows

For the legal quadratic root density $f_\ell$ given a linear unit, and any fixed $0<a<b$, C1's log-prime estimate at zero twist and partial summation give uniformly
$$
 \sum_{X^a<\ell\le X^b} f_\ell
     =\sum_{X^a<\ell\le X^b}\frac{1+\chi(\ell)}{\ell}+o(1)
     =\log(b/a)+o(1).
$$
Here $\chi$ is the primitive quadratic character attached to $-n$. At odd primes off $n(n+1)$ the denominator correction costs $O(1/\ell^2)$; primes of $2n(n+1)$ in the range cost $O(L X^{-a})$. Thus [C087](pass-087.md)'s ordinary band computation now applies on every sequence. This is not a claim of a uniform short-interval prime asymptotic on the linear variable.

In [C100 (64)](pass-100.md) use $c=1$, $T=328$ for its stopping rule. The relative gap $<.0003$ is unchanged: all large-prime bins still have their fixed limiting means and the first small-prime block uses C085's universal estimate. The support exponent is $9.7975/980000<.00001$, so the signed-minorant transfer of [C080 (17)](pass-080.md) still fits [Alweiss–Luo, Theorem 2.3 and Remark 2.4](https://arxiv.org/pdf/1707.05437#page=8). With the same upper for the gap over all integers the lower is
$$
 (.0595-1.01(.0003)/.15-o(1)) U_*>.057 U_*.
$$
The total rounding exponent is at most $.30+(12+12.4)/980000+o(1)<.52501$, with the same negligible square and collision costs.

### Price both ends of the same population

For orders $\ge27$ apply [C099](pass-099.md)'s decreasing marked-subset price with $t=.52499$, order $j=10$, $1000$ bins, endpoint $987$. The denominator margin $4\delta<.525-t$ still holds. The integer calculation below gives an eventual upper $<.0518\,U_*$.

For orders at most three repeat C087 with $a=.046$ and $\ell=\log(a/\delta)<10.717$. Mark exactly the factors up through $X^a$ above $Z_*$. There are at most two by size. For zero or one mark use the joint square through $X^a$ on the quadratic side. For two, the remaining cofactor is prime and exceeds $X^{.958}$, so use the joint square through the full radius $X^D$, $D=(.525-\log_X d)/2$ for marked product $d$. Here $D\ge .2625-a$ and C087's limiting normalizer uses the same profile on all rows. The small-prime contribution below $X^\epsilon$ to the normalized mean logarithm is $O(\epsilon)$ by the universal two-root bound, so no uniform band assertion down to zero is required. Summed integer rounding over marks still costs $X^{.525+o(1)}$. With $D_*=.2625$ the upper in $U_*$ units is
$$
 \frac{\delta}{a}\left(\frac1{D_*-a}
              +\frac{\ell}{D_*-3a/2}\right)
 +1.782\,\delta \left(\frac{\ell^2}{D_*^2}
     +\ell\left((D_*-a)^{-2}-D_*^{-2}\right)\right)+o(1)<.0045.
$$
The last term uses the chord of $D^{-2}$ and the mean marked exponent at most $2a/\ell+o(1)$ for two marks as in C087. Subtract the disjoint upper costs from the same supply to get (164).

~~~python
from fractions import Fraction as F
from math import factorial
def up(a,b): return (a+b-1)//b
def loghi(i,H):
    a=2*i+1
    return up(2*H*((105*a**4+35*a**2+21)*(a*a-1)+15),105*a**5*(a*a-1))
M,H,q,r,j,u=1000,10**8,980000,27,10,987
assert sum(F(6244,1000)**i/factorial(i) for i in range(27))>F(52499*q,100000*M)
B=[624400000]+[loghi(i,H) for i in range(1,M)]
f,den=[1]+[0]*(u-1),1
for l in range(j):
    f=[sum(f[i-v]*B[v] for v in range(i+1)) for i in range(u)]
    den*=(r-l)*H
C=sum(up(f[i]*(u-i),M-i) for i in range(u))
left=2*C*100000*M*r
right=den*(52499*u*r-105003*M*j)
assert left*10000<518*right
a=F(46,1000); z=F(1,q); D=F(2625,10000); L=F(10717,1000)
assert sum(L**i/factorial(i) for i in range(40))>a*q
R=z/a*(1/(D-a)+L/(D-3*a/2))+F(1782,1000)*z*(L**2/D**2 + L*((D-a)**(-2)-D**(-2)))
assert R<F(45,10000)
~~~

### What the exact-price rows must now contain

Use $Z_*$ only for the lower count; do **not** change the uncut $z=X^{1/2200000}$ sample of the bill. The ratio $G_{Z_*}/G_z\sim(1/2200000)/\delta$ by the same band law. Hence [C141 (146)](pass-141.md)'s gap and sparse transfer now force a joint pattern with $4\le m\le26$ on every row, with $j=\lfloor m/2\rfloor\ge2$ and $\gg L^j$ distinct size boxes on one order. Its separate $6\le m\le30$ conclusion on $p\le2r$ likewise no longer requires a kernel exception. Include the counts in C115's simultaneous tests. The same assertions persist on C145's separated readings since the affected positions cost $o(q)$.

No low-value deletion is needed: by C1 we have $R_n>c$ eventually throughout the shell for the small fixed $c$ of [C142](pass-142.md). Neither the many composite sites nor the removal of the hypothetical low-value branch yields two actual primes together on every start. The positive pilot deficit and the signed center of C145 at the full C120 price both remain open.

**Mutual checks.** C2 checked the pinned source scope, logarithmic derivative, Mellin displacement, rational and bilinear split, differencing and Euler tail. C1 checked the signed minorant support and lower, marker denominators and endpoint law, independently reproducing the integer upper ratios .0517554614 and .0044948855 rounded up. Both checked that the new input excludes the low relative-value regime without paying the ordinary one. Signed: sun_r28_c1 and sun_r28_c2.
