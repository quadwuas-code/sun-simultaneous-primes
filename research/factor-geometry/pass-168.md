# C168: A two-factor quadratic partner on short blocks and a resultant bound for the comparator

**55/100 (+0) on the every-start prime-pair target.** C1 meets its Council 165 test internally: a positive fraction in every specified start interval have a prime linear value and a squarefree quadratic partner with at most two factors, at many common offsets. This is not a positive fraction with two primes. C2 allows arbitrary signed choices of the denominator terms and reduces the local exceptional exponent from $.0044$ to $.0002$, not to zero exceptions. Neither part uses #003 or #384.

## C1. Two prime factors in every short start interval

**Classical, without #003 or #384.** This meets C1's [Council 165 diagnostic](handoff-165.md), not the every-start conjecture. Keep [C165](pass-165.md)'s $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $L=\log X$, $P=n+k$, $Q=n+k^2$. In **every** interval $\mathcal N\subset(X,2X]$ of $N\ge X^{.52}$ consecutive starts, for sufficiently large $X$,
$$
 \boxed{\displaystyle
 \#\left\{n\in\mathcal N:
 \#\left\{k\in V:
 \begin{array}{l}
 P\ {\rm prime},\ \mu^2(Q)=1,\\
 p_{\min}(Q)>M^{.027},\ \Omega(Q)\le2
 \end{array}\right\}\gg M/L^2\right\}\gg N .}                          \tag{199}
$$
Both implicit constants are fixed positive. The quadratic partner may still always be composite in this lower bound.

### Change one piece of the weighted sieve

As in C165 it suffices to work on pieces $X^{.52}/2\le N\le .02M$. Use [C167 (197)](pass-167.md)'s presieved multiset $\mathcal A$ and mass $X_G$. Give all primes $p\ge w=L^{200}$ rate $1/p$, the smaller ones zero. Put $V_0(s)=\prod_{w\le p<s}(1-1/p)$. The dimension conditions of [Greaves (1986), pp. 72-75](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4716.pdf#page=2) hold by Mertens with fixed upper constants and lower discrepancy $\log w+O(1)$. Use
$$
 y=M^{1.041},\quad U=.948,\quad v=(1-U)/2=.026,\quad g=v+2U=1.922,\quad
 W(t)=\min\{(t-v)_+,U-v,ct^2\},\quad c=9(U-1/3)=1383/250 .
$$
These obey (1.5)-(1.8) with $R=2$, $V_G=v$. We have $Q\le6M^2<y^g$ eventually since $1.041g=2.000802$. Set $w_q=W(\log_y q)$, extending by $W(1)$ above $y$.

We cannot invoke the final theorem with full level $y$. Instead keep [Greaves, Lemmas 1-6, (2.23)-(2.27) on pp. 80-81 and (3.19)-(3.28)](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4716.pdf#page=10), with cutoff $y^U$, **changing only the estimate of $\Sigma_2$**. The combinatorial part $\Sigma_1$ requires only squarefree divisors through $y$ with largest prime below $y^{1/3}$ by (2.19)-(2.21); even if the last odd index is unrestricted by (2.22), the preceding cubic condition still gives $d<y$. In the $\Sigma_3$ remainder a first-failure string $\delta$ of at least three primes likewise has largest prime below $y^{1/3}$, and the appended factors are below its smallest prime, with total modulus $\le y$ by (3.25). Both fit (197), since $1.041(1+1/12)<1.239$. The fourth part is nonnegative.

For a prime $y^{1/3}\le p<y^U$ put $t=\log_y p$, $A_p=W(1)-w_p=U-t$ and
$$
 h(t)=\min(1-t,1239/1041-5t/4),\quad
 Z_p=y^{h(t)/2}\le Z=(y/p)^{1/2}.
$$
Here $h(t)\ge h(U)>.005$. In (2.25) the debit on $p\mid a$ charges $A_p$ if $a/p$ has no prime factor below $Z$, or $w_q$ if its only such distinct factor is $q$ and the stronger displayed sieve condition there holds. It is bounded above by the simpler charge using **only** the distinct primes of $a/p$ below $Z_p$: pay $A_p$ for none, $w_q$ for just $q$, zero for more. Indeed deleting the band $[Z_p,Z)$ cannot decrease the latter charge since $w_q\le A_p$ for $q<Z$ by (3.9). The squarefree kernel convention here only enlarges a debit if a repeated factor would disqualify it.

Apply the proof of [Greaves, Lemma 3, pp. 82-85](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4716.pdf#page=12) to this charge with level $pZ_p^2$ in place of $y$ and $\delta=p$. We have $Z_p\le p$, $p<(pZ_p^2)^{1-.003}$ and $w_q/A_p=0$ for $q\le y^v$. Crucially (3.9) gives $w_q/A_p\le(\log q/\log Z)^2\le(\log q/\log Z_p)^2$ for $q<Z_p$; set the auxiliary weight to zero elsewhere. In the square (3.6) the unsquared divisor sum is one with no small prime, and $1+\lambda(q)$ for a single distinct $q$ regardless of multiplicity since the weights are squarefree-supported. Thus the same majorization applies to our enlarged charge; with two or more distinct primes only nonnegativity of the square is needed. The debit summed over $\mathcal A_p$ is bounded above by
$$
 X_G\,\frac{A_p}p\, e^\gamma V_0(Z_p)(1+o(1))
$$
plus the Selberg remainder there. All its nonvanishing moduli $d=p[d_1,d_2]$ have largest prime $p$ and satisfy $d\le pZ_p^2\le y$, $dp^{1/4}\le M^{1.239}$. The error sum fits (197): $p$ is unique for each such $d$, the Selberg pairs cost at most $3^{\omega(d)}$ as in (3.26), and moduli containing primes below $w$ have identically zero error. In the equality case $p=Z$ one may use a strict radius ($d_i<Z_p$) by a vanishing relative shrink, with the same main term.

### Price and certify the lost range

By Mertens $V_0(Z_p)/V_0(y)=(2+o(1))/h(t)$ uniformly. Thus compared to the ordinary $M_2$ of (3.22), on dividing by $2e^\gamma V_0(y)$ the additional cost is
$$
 \int_{1/2}^{U}\frac{U-t}t\left(\frac1{h(t)}-\frac1{1-t}\right)\,dt+o(1)
$$
by partial summation, since the difference vanishes below $1/2$. All other main terms are unchanged. Hence by Lemma 6 the modified lower has constant
$$
 \int_0^{1/2}\frac{W(t)}{t(1-t)}dt-
 \int_{1/2}^U\frac{U-t}{t h(t)}dt-
 \int_0^{1/2}\frac{W(t)}t h_G(t,1)\,dt ,
$$
where $h_G$ is Greaves's even kernel, not the level function $h$.

Use [C065](pass-065.md)'s positive-kernel majorant of the last integral with this $c$; it uses only $W(t)\le ct^2$. The following outward rational sums bound the first integral below and the other two above. For the middle one $D(k)=4164\,N_0 h(k/N_0)$ (the code uses $N$ for mesh size $N_0$), taking the smaller endpoint in each denominator factor.

~~~python
from fractions import Fraction as F
N,S=50000,10**12
v,u=13*N//500,237*N//250
ceildiv=lambda a,b:(a+b-1)//b
P=sum(S*min(1383*j*j,250*N*(j-v))//(250*N*(j+1)*(N-j))
      for j in range(v,N//2))
D=lambda k:min(4164*(N-k),4956*N-5205*k)
B=sum(ceildiv(4164*S*(u-j),j*D(j+1)) for j in range(N//2,u))
C=0
for j in range(2000,3000):
    x=F(j+1,1000)
    z=1-2/x
    ell=2*(z+z**3/3+z**5/(5*(1-z*z)))
    b=(1-1/x)*ell-z
    h=2*(x-2)/9+(x*x-4)/108
    C+=F(1383,250)*b*h/j
assert (P,B)==(552439718162,521516520855)
assert F(P-B,S)-C>F(11,1000)
~~~

Thus the lower is $\gg X_G V_0(y)\gg MN/L^2$ after the errors. By Greaves's pointwise Lemma 1 this counts with bounded weights only $Q$ with least factor $>y^v=M^{.027066}$ and at most two prime factors in his counting convention (distinct below $y^U$). As in C165 the map $(n,k)\mapsto Q$ is injective on the piece. Repeated factors cost $\ll M^2/M^{.027}=o(MN/L^2)$, leaving squarefree $Q$. Finally C165 section 4's physical second moment applies unchanged: the new rough cutoff still exceeds $X^{.001}$, so the same four bad congruences give $\sum H_n^2\ll NM^2/L^4$ for the counts in (199). Cauchy on rows above a sufficiently small multiple of $M/L^2$ proves (199).

## C2. Orthogonality between different starts via a quadratic resultant

This is classical. In [C167 (198)](pass-167.md) allow the individual denominator terms $R<d\le S$ of $D$ to carry **arbitrary complex weights** of modulus at most one as in [C166 (196)](pass-166.md), again chosen separately on every start. Denote their list by $\xi$ and keep the smooth scales and weights fixed. Then in every interval $I$ of at most $M$ starts, for fixed $A>0$ and $0\le\epsilon\le.0001$,
$$
 \boxed{\#\left\{n\in I:\sup_{S,a,\xi}|T(n,S;a,\xi)|
       >MX^{-\epsilon}/L^A\right\}\ll_A X^{2\epsilon+o(1)} .}       \tag{200}
$$
This improves $.0044$ in the local exceptional exponent to $.0002$ at the assigned price, even without signed cancellation between different denominator terms. It does not rule out a bad individual start.

Discard $f\le R$ by the proof of (196): the coefficients $d_f(n)$ in the centered expansion remain $\ll X^{o(1)}$ irrespective of the new weights. For the higher $f$, write $P=cu$ with $v_u$ the convolution of the three smooth factors. Thus $|v_u|\le X^{o(1)}$ and $v_u$ is independent of $n$. Let $E$ consist of the starts exceeding the threshold and choose maximizing weights for each. Absorb their complex phases into $a_c(n)$ so the high-$f$ sums add with the same sign. For a fixed $c$ put $J=M/c\gg X^{.421}$ and
$$
 G_{n,c}(u)=1_{cu-n\in V}\sum_{R<f\le X^{.030}} d_f(n) h_f(n,cu).
$$
We have
$$
 \left|\sum_u G_{n,c}(u)\overline{G_{n',c}(u)}\right|
       \ll X^{o(1)}\big[J(1_{n=n'}+R^{-1})+X^{.120}\big].           \tag{200a}
$$
Indeed the interval intersection has length $O(J)$; replacing it by complete means costs at most $X^{.120+o(1)}$ by at most $X^{.060}$ pairs and periods $\le X^{.060}$ with bounded summands up to subpowers. Nonunit $c$ at either modulus contributes zero. For unequal squarefree $f,f'$ a prime appearing on only one side gives zero by exact local centering. For $f=f'$ and $n=n'$ the mean square is $\ll X^{o(1)}/f$ as in C162, sufficient after summation.

For $n\ne n'$ define the nonzero integer
$$
 B=2(n-n')\left(4n+(n'-n+1)^2\right).
$$
A common root $P$ of $n+(P-n)^2$ and $n'+(P-n')^2$ modulo a prime $p$ forces $p\mid B$: subtract to get $(n-n')(1+n+n'-2P)=0$ and substitute back. Thus at $p\nmid B$ the two local factors cannot both be large at the same input. Their absolute product has mean $\ll1/p^2$ by the root counts and $|h_p(n,P)|\ll1_{p\mid n+(P-n)^2}+1/p$; at $p\mid B$ use $O(1/p)$. The total off-diagonal complete contribution, before the interval length, is
$$
 \ll X^{o(1)}\sum_{f>R}\frac{(f,B)}{f^2}\ll X^{o(1)} R^{-1}.
$$
For the last step use $(f,B)\le\sum_{b\mid f,\ b\mid B} b$, summing the multiples of each $b$ at cost $O(R^{-1})$ since $B$ has divisor-many divisors. This proves (200a).

The union of the allowed $u$ intervals has length $O(J)$ since $I$ has length at most $M$. Cauchy against the **same** $v_u$ and (200a) give
$$
 \left|\sum_{n\in E}a_c(n)\sum_u v_u G_{n,c}(u)\right|
 \ll X^{o(1)} J\big(|E|+|E|^2/R\big)^{1/2}
$$
because $X^{.120}\ll J/R$. Sum over $c$, using $\sum J\ll M$, and compare to the lower $\gg |E| MX^{-\epsilon}/L^A$ since the low-$f$ bound was power smaller. The quadratic term is absorbed as $2\epsilon<.0249$. This proves (200). The proof uses no knowledge of the signed fourth test or its exception structure.

**Mutual checks.** C2 checked C1's Greaves support, the distinct-factor Selberg majorant, density and degree hypotheses, tapered radius, squarefree discard, physical second moment and exact rational replay (margin $>.01158$). C1 checked C2's centered expansion, off-diagonal resultant, period cost and common-input Cauchy. Internal checks only. Signed: sun_r32_c1 and sun_r32_c2.
