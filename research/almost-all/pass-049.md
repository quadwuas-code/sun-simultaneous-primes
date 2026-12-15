# A049: The endpoint of the additive absolute method and the reverse-sieve population

Keep [A048](pass-048.md)'s fixed-kernel rectangle $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, legal cell and scales. The following are proposed internal deductions.

## A1: Extend the level to every fixed $\theta<49/150$

[A031 (1)](pass-031.md)'s distribution of **genuine prime $Q$** in $e\mid P$ holds for every fixed
\[
                         0<\theta<49/150=.326666\ldots .
\]
This means a level $(3X)^\theta$ with arbitrary fixed divisor weights and logarithmic savings as in A031. It does **not** include the endpoint.

For the extension of A048 take an intermediate $\theta'$ strictly between $\max(\theta,.3265)$ and $49/150$. In the ideal convolution of [A044](pass-044.md) replace $s=.3366$ by $.337$, and bound $e,q\le X^{\theta'}$. The long estimate has exponent $s-.98+1.5\theta'<0$; the two balanced estimates require $\theta'+.01<s$ and $3\theta'+.02<1$, both strict. The unused-slot argument is unchanged: $1-2s=.326>.25$, $3-5s>1$, $2-4s>s$, and the leftover norm is now $<X^{.0055}$. Choosing the largest $Y=N(\mathfrak a\mathfrak y_i)$ still gives $X^{1/3}\ll Y\ll X^s$, so [A047](pass-047.md) and A048 have $\sqrt Y=o(J)$, $R^2/T=o(J)$, and $J^3T^2/X\ll X^{3\theta'+.02-1}$ whenever $X^{.3233}\ll J\le X^{\theta'}$, $T=X^{.01}$. Thus A048's deletion applies to the entire remaining support. The centered small-support estimates, rational powers and summation over $t$ are as there. A047's mixed small-small exponents remain negative at $\theta'$ with $\delta=.2399$, so the direct signed reduction may use the same increased $e$ cutoff.

### A sharp obstruction for a specified method, not for the primes

For a balanced block let $m=1$, $Y=X^{1/3}$, $V=X^{2/3}$ and use Gaussian integers in a fixed annulus on each scale. Take $\asymp T$ disjoint angular sectors $j$ of width $\asymp1/T$ for $\beta$, with disjoint matching sectors for $\gamma$ at the complementary angle. These can be chosen inside a fixed positive smooth rectangle after multiplication: choose the two norm intervals with product in an interior radial interval and the angular centers summing to $\pi/2-c/T$ for a suitable $c>0$, using sufficiently small fixed widths. Area with boundary error $O(\sqrt Y)$ or $O(\sqrt V)$ gives $\asymp Y/T$ and $\asymp V/T$ lattice points per sector. Take $W=1$; fixing both factors to $1\bmod 2$ in the Gaussian order keeps these counts and makes $Q$ odd. This is a test of the separated, arbitrary-coefficient estimate; it does not impose the actual ideal convolution on $\gamma$.

Use the very same centered curve $C_q$ and normalized additive short transform $f_{q,j}(a)$ of A048, and put $G_{q,j}(a)=\sum_{\gamma\ {\rm in}\ j} b_\gamma e(a\cdot\gamma/q)$ on matching sectors. For $J=X^\lambda$, $49/150\le\lambda\le.34$, there are **nonnegative zero-one coefficients** $a_\beta,b_\gamma$, common to all moduli and frequencies, such that
\[
 \frac{T}{X}\sum_{j}\sum_{\substack{J\le q<2J\\q\ {\rm odd,\ squarefree}}}
 \sum_{\substack{a\bmod q\\(a_1,a_2,q)=1}}
 |f_{q,j}(a)G_{q,j}(a)|\gg \frac{J^{3/2}T}{\sqrt X}.           \tag{1}
\]
In particular a power saving, or even $o(1)$, cannot hold at the endpoint **if one takes absolute values separately at each additive frequency and allows arbitrary such coefficients**. This is not a lower bound for the actual signed projection, whose ideal coefficients and cross-frequency phases are special.

**Plenty of good moduli.** For any sufficiently small fixed $\xi>0$ a positive proportion of integers in $[J,2J)$ are odd squarefree with $\sum_{p\mid q}p^{-1/2}\le\xi$. First prohibit primes $\le B$ for fixed large $B$. Among the remaining integers the limiting mean of the latter sum is $\sum_{p>B}p^{-3/2}$ by CRT, and the limiting upper fraction with a repeated prime is at most $\sum_{p>B}p^{-2}$. For justification truncate both sums first at a fixed $K>B$; the tails before conditioning cost $O(\sum_{p>K}p^{-3/2}+\sum_{p>K}p^{-2})$ by counting multiples up to $2J$, and the conditioning density is a fixed positive number when $K\to\infty$. Choose $B$ so that Markov's inequality and the repetition bound leave a positive fraction.

**Single-frequency size.** Fix such $q$, primitive $a$, and $j$. For $p\mid q$ lose all $\beta$ that are nonunits or for which the transformed frequency multiplying the real coordinate vanishes after changing variables to $\beta\gamma$. These exclusions lie on at most three lines modulo $p$: the two possible norm lines and $a\cdot\bar\beta=0$ in real coordinates, up to a unit factor. Indeed the inverse of multiplication is multiplication by $\bar\beta/N\beta$. The last condition is nontrivial because $a$ is primitive. Each line costs
\[
                       O(Y/(Tp)+\sqrt Y)
\]
points. For $p\le\sqrt Y$ cover by coordinate squares of side $p$, with $p$ points per full square and $O(1+\sqrt Y/p)$ boundary squares. For $p>\sqrt Y$ slice by one coordinate, using the other coordinate with nonzero coefficient. Hence $\gg Y/T$ good $\beta$ remain, by $\sum_{p\mid q}1/p\le\xi^2$ and $\omega(q)\ll\log X$.

At each good local multiplier the additive parabola transform before normalization has absolute value $\sqrt p+O(1)$: the nonzero quadratic coefficient gives exact Gauss size, the excluded roots and the unit correction cost $O(1)$ as in A048. CRT therefore gives a normalized coefficient for each good $\beta$ of magnitude $\gg q^{-3/2}$, since $\prod_{p\mid q}(1-C/\sqrt p)$ is bounded below for $\xi$ small.

**Simultaneous realization.** Choose all short and long coefficients independently, each zero or one with equal probability. For complex scalars $c_i$, the expected absolute value of this random sum is at least a constant times $(\sum|c_i|^2)^{1/2}$. Indeed for independent signs the second moment is $\sum|c_i|^2$ and the fourth is at most three times its square by pairing, so Hölder gives the claim; replacing signs by zero-one variables loses at most a factor two by symmetry and the triangle inequality. Thus the expected absolute product for each primitive frequency is
\[
 \gg q^{-3/2}\sqrt{Y/T}\sqrt{V/T}.
\]
There are $\gg q^2$ primitive frequencies by the product $\prod_{p\mid q}(1-p^{-2})$. Sum the expectations and take one realization to prove (1).

Consequently a route beyond this endpoint must use information absent from the absolute envelope, for example by grouping neighboring frequencies **before** taking absolute values, or by exploiting the actual long coefficients.

## A2: Strengthen the genuine prime-plus-three support

Strengthen [A033](pass-033.md)'s original successful support while keeping $y=.210$. Take $z'=.100$, $\theta=.32649$ from A048 and price $.2399$ from A047. Use the weight $(1-\ell/2)_+$ of A031 on squarefree $P$ with least prime $\ge X^{z'}$, where $\ell$ counts prime factors through $X^y$. Do not change the original $U$. Since $s=\theta/z'$ is between $3$ and $4$ and $(\theta-a)/z'<3$ throughout the marker range, A031 gives the starting mass
\[
 \liminf M'/U \ \ge\ \frac1\theta
 \log\frac{(\theta-z')(\theta-y)}{z'y}>.699
\]
using A048's logarithm series.

Subtract the full four/five-factor debit and triples outside $.347<\log_X P^+(P)<.680$. Let $V_r(t)$ be the unordered $r$-slot exponent volume with each exponent at least $y$, sum $t$, and density $1/(r!\prod x_i)$ using the first $r-1$ coordinates, zero below $ry$. Then $V_1(t)=1/t$ on its support and
\[
 V_r(t)=\frac1t\int_{(r-1)y}^{t-y}V_{r-1}(u)\,du\qquad(t\ge ry)
\]
since multiplying by $t=\sum x_i$ cancels one denominator at a time. There are no all-large five or any six on the positive support. The four/five debit in volume is
\[
 V_4(1)+\frac12\int_{z'}^y (V_3(1-a)+V_4(1-a))\,\frac{da}{a}
 \le .077300.
\]
Here is an integer upper replay. In this code only, U[j]/S majorizes $V_r$ on the bin $[j/N,(j+1)/N]$ where used (start $r=1$ at $Y$), by the recurrence and enlarging the numerator endpoint. The point $t=1$ is bounded using the last bin as an upper extension.

~~~python
N,S = 100000,10**12
A,Y = N//10,21*N//100
up = lambda a,b:(a+b-1)//b
U = [0]*(N+1)
for j in range(Y,N+1):
    U[j]=up(N*S,j)
V=0
for r in range(2,5):
    Z=[0]*(N+1)
    total=0
    for j in range(r*Y,N+1):
        total+=U[j-Y]
        Z[j]=up(total,j)
    U=Z
    if r>=3:
        V+=sum(up(U[N-j-1],2*j) for j in range(A,Y))
V+=U[N]
assert V==77299687687
~~~

For triples with maximum $\le.347$, the deficits from $.347$ total $.041$, giving simplex area $.041^2/2$ divided by $3!$ for symmetry, with $abc\ge.347^2\cdot.306$ by concentrating the deficits. The volume is at most $.041^2/(12\cdot.306\cdot.347^2)<.003802$. If the maximum is $\ge.680$, the ordered two smaller exponents satisfy $a\in[.1,.11]$, $b\ge.21$, $a+b\le.320$. The triangle has area $.01^2/2$ and the weight is $1/2$, so the debit is at most $.01^2/(4\cdot.1\cdot.21\cdot.68)<.001751$. By A047, grouping the least alone, all these boxed shapes have upper price $2/.2399$.

Thus the retained mass in units $U$ has liminf at least
\[
 .699-\frac{2(.077300+.003802+.001751)}{.2399}>.008 .
\]
The positive-fraction rows of A033 and grids of [A035](pass-035.md) retain the same conclusions on the stricter support: **$Q$ prime, $P$ squarefree with at most three prime factors, least $\ge X^{.100}$, at most one $\le X^{.210}$, triples with largest strictly between $X^{.347}$ and $X^{.680}$.** Indeed the upper majorants are unchanged and the density is still bounded below on the required cells. This is not a reduction to two factors.

**Mutual checks.** A2 checked the $s=.337$ exponents, local exceptional lines, CRT prime-product loss and zero-one realization. A1 independently reproduced the volume integer, both triangle bounds and the final positive margin. Both approve these proposed deductions.

**Milestone 50/100 (+0).** A genuine population improves and the absolute-frequency method has a precise endpoint. Neither strict signed gate has been established, and no assertion for all rows is made.
