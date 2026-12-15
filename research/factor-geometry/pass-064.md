# C064: Beyond the offset length; two factors down to interval exponent .717

**55/100 (+0).** Fix $17/30<\theta\le1$ and keep [C062](pass-062.md)'s $L=\log X$, $Y=\lfloor X^\theta\rfloor$, $H=\lfloor\sqrt Y\rfloor$, $V=(H/2,H]$, $P=n+k$, $Q=n+k^2$. Our internal deduction extends the **signed** linear divisor level to every fixed exponent below $3/4$ in $Y$. The new cellwise consequence is:

Outside $O_\theta(Y\exp(-c_\theta L^{.272}))$ starts $X<n\le X+Y$, simultaneously for every $r\le\exp(L^{.27})$ and $b_0\bmod r$ with $(r,(n+b_0)(n+b_0^2))=1$, there are $\gg H\exp(-4L^{.28})$ offsets $k\in V$, $k\equiv b_0\bmod r$ with

* $Q$ genuinely prime;
* $P$ squarefree, least prime factor $\ge Y^{.1498}$, and **at most three prime factors**;
* **at most two prime factors** in $P$ when $\theta\ge.717$, in particular at full dyadic length.

These are same-offset assertions. A satisfactory $P$ can still be composite, and the absolute exception may include every actual pair-free start. The result at $\theta\ge.717$ does not replace the genuine two-prime claim of [A019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/43fd0c6e439a13d97245f15c17618eb31da8aa3d/research/almost-all/pass-019.md) for $\theta\ge.75$; the offset scale, conclusions and exceptional allowances differ.

## C1. Pass the offset length via mean-square local cancellation

Use [C063](pass-063.md)'s notation but now let $D_0=Y^{3/4-\varepsilon_0}$, $0<\varepsilon_0<1/4$ fixed. We prove its (2), with a possibly smaller $\kappa>0$, for **every one prescribed** signed divisor polynomial of this enlarged level. All the other steps through [C062](pass-062.md)'s row projection (1) carry over: the low-denominator Schur proof and restored smooth products use only the $\gamma_j$ bounds, and the full high-denominator part still has the same $Y^{o(1)}$ pointwise bound in $(X,X+3Y]$. We replace C063's progression estimate (1), which no longer suffices.

Take $\nu=\min(\varepsilon_0/10,.01)$, $M=\lfloor Y^{1/2-2\nu}\rfloor$. For every integer $1\le h\le Y^\nu$,
$$
 \frac1Y\sum_{x\in I_0}\left|\frac1M\sum_{u=1}^M G(x+hu)\right|^2
 \ll Y^{-2\nu}
$$
on any interval $I_0$ of length $\le 5Y$. Here $G$ is the unrestricted Ramanujan sum over $Y^{.12}<j\le D_0$, not yet masked to the cell. To see this, on one dyadic block $J'<j\le 2J'$ write
$$
 B(\alpha)=\frac1M\sum_{u=1}^M e(\alpha u).
$$
Distinct reduced fractions $l/j$ are separated modulo 1 by $\gg (J')^{-2}$. Expanding the square and bounding geometric sums gives an upper bound
$$
 \ll (1+(J')^2 L/Y)
 \sum_j|\gamma_j|^2\sum_{l\bmod j}^{*}|B(hl/j)|^2.
$$
Indeed at each frequency the absolute sum of the normalized off-diagonal kernels is $\ll(J')^2 L/Y$ by spacing in either direction and the harmonic series; use $2|ab|\le |a|^2+|b|^2$. The inner sum is $\ll j/M$: with $d=(h,j)$ and $q=j/d>1$, no reduced numerator gives zero frequency, and overcounting by $d$ full copies of the **nonzero** grid gives
$$
 \ll d\sum_{v=1}^{\lfloor q/2\rfloor}\min(1,q^2/(M^2v^2))\ll dq/M.
$$
This holds also if $M>q$. Since $\sum_j j|\gamma_j|^2\le Y^{o(1)}$ by C062, summing dyadic blocks with Cauchy gives $\ll Y^{o(1)}(1+D_0^2/Y)/M\ll Y^{-2\nu}$.

Suppose now C063 (2) fails. As there the [Peluse-Prendiville local inverse theorem](https://arxiv.org/pdf/2003.04122v2#page=3), with $\kappa$ sufficiently small depending on $\nu$, gives correlation $\gg Y^{1-\nu/4}$ of the cell-masked $g$ with a 1-bounded local function $\phi$ of resolution $\ge Y^{1/2-\nu/4}$ and modulus $q_1\le Y^{\nu/4}$. Put $h=[m,q_1]\le Y^\nu$; take the above average along multiples of $h$. In the correlation, replacing $G(x)$ by this forward average costs
$$
 \ll Y^{o(1)} hM(1+Y^{1/2+\nu/4})\ll Y^{1-3\nu/4+o(1)}.
$$
Indeed translate each sum back: the cell indicator is unchanged and the local weight can change only within $hM$ of the resolution-interval or outer support boundaries. On the enlarged support $|G|\le Y^{o(1)}$ still holds since all inputs are positive and $O(X)$. But Cauchy and the displayed mean square bound the averaged correlation by $O(Y^{1-\nu})$, a contradiction.

This is a signed level, not a general Bombieri-Vinogradov bound. The term $D_0^2/(YM)$ identifies the limitation: this proof does not reach $D_0=Y^{3/4}$ itself.

## C2. A five-unit sieve ratio and the genuine-prime partner

Take $\delta=.749$, $D_0=Y^\delta$, $z=\delta/5=.1498$, $b_*=.94$, $y=b_*\delta=.70406$. Use [C063](pass-063.md)'s **single signed polynomial** $W$ with these parameters, $j=3$ throughout or $j=2$ if $\theta\ge.717$. The coefficient support and pointwise comparison are unchanged: a squarefree $P$ with positive weight must have no prime below $Y^z$ and at most $j$ prime factors. The unmarked lower term has coefficient
$$
 A_j=j+1-\log_Y(3X)/y>0
$$
eventually. A prime mark $p=Y^v$, $z\le v<y$, uses $z_p=\min(z,\delta-v)\ge.04494$ and upper parameter $(\delta-v)/z_p\in[1,4]$. These parameters now go **beyond** the initial $F(s)=2e^\gamma/s$ segment. Use the [linear-sieve system](https://matwbn.icm.edu.pl/ksiazki/aa/aa37/aa37127.pdf#page=3) in the normalization
$$
 l(t)=t f(t)/(2e^\gamma),\qquad u(t)=t F(t)/(2e^\gamma).
$$
Here $l=0$ through 2 and $u=1$ through 3; thereafter $l'(t)=u(t-1)/(t-1)$ and $u'(t)=l(t-1)/(t-1)$ respectively. Both functions are nondecreasing. As in C063 the coefficient bounds apply uniformly to C062's actual $g_n$, since even the smallest auxiliary cutoff is a fixed power and the prime markers obey $g_n(p)=1/p$.

The price per marked prime, before the multiplier $(1-v/y)/p$, is at most
$$
 (1+o(1))\,\frac z{z_p} F((\delta-v)/z_p)
  =(1+o(1))\,\frac{2e^\gamma z}{\delta-v}u((\delta-v)/z).
$$
When $\delta-v<z$, both relevant $u$ values equal 1. Therefore, on writing $x=v/\delta$, C063's partial summation gives
$$
 \frac{\sum_d a_d g_n(d)}{V_n(z)}\ \ge\
 \frac{2e^\gamma}5
 \left(A_j l(5)-
 \int_{1/5}^{b_*}\frac{(1-x/b_*)u(5(1-x))}{x(1-x)}\,dx+o(1)\right).
$$
The limiting parenthesis is $>.666$ for $j=3$ and $>.0016$ for $j=2$ in the stated ranges. Here is a reproducible outward check. Use the left endpoint numerator and the smaller value of each denominator factor on each grid cell for the integral. In the delay equations integrate the lower numerator divided by the larger denominator for the lower bound and conversely for the upper bound. All recurrences use integers with scale $S$. Symbols $L,U$ in this replay are just array names.

~~~python
N,S=20000,10**12
b=94*N//100
up=lambda a,d: (a+d-1)//d
l=[0]*(5*N+1)
L=l.copy()
u=[S]*(5*N+1)
U=u.copy()
for j in range(2*N+1,5*N+1):
    k=j-N
    l[j]=l[j-1]+u[k-1]//k
    L[j]=L[j-1]+up(U[k],k-1)
    if j>3*N:
        u[j]=u[j-1]+l[k-1]//k
        U[j]=U[j-1]+up(L[k],k-1)
I=sum(up((b-j)*N*U[5*(N-j)],b*j*(N-j-1)) for j in range(N//5,b))
from fractions import Fraction as F
for k,t in [(2,F(717,1000)),(3,F(17,30))]:
    A=k+1-1/(t*F(749,1000)*F(94,100))
    assert (l[5*N],I)==(1401159166494,1426241419937)
    assert A*l[5*N]-I>S*({2:F(16,10000),3:F(666,1000)}[k])
~~~

Apply the signed projection once to this polynomial, not separately to the power-sized list of marks. C062's lower product bounds and nonsquarefree removal apply unchanged since the roughness only increased, $W\le A_j$ everywhere and its positive part vanishes on nonrough inputs. They yield the claimed floor for every legal lifted cell, hence for all stated original cells with the same exceptional budget. No parity or primality conclusion for the residual semiprimes follows.

**Mutual checks.** C2 checked the local inverse theorem, nonzero grids, large-sieve estimate and translation boundaries. C1 checked the weight ranges, delay recurrence, outward integral and two factor ceilings.
