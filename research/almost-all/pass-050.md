# A050: A phase-sensitive off-diagonal and a positive-mask triple test

Continue [A049](pass-049.md) with fixed squarefree $m>0$, $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, $L=\log X$ and the same smooth windows and legal cell. Keep $U=.08e^\gamma T_cV_c(X^{.08})$ for the second test. These are proposed internal deductions.

## A1: A signed off-diagonal target beyond the absolute barrier

Test whether [A031](pass-031.md)'s genuine prime-$Q$ distribution can reach $e\le X^{.3275}$. A049 handles supports $q\le X^{.3266}$ (retain arbitrary allowed $e$ weights in the centered prime-first argument, summing $b(t)$ absolutely). For $J\asymp q$ between $X^{.3266}$ and $X^{.3275}$, run [A044](pass-044.md) with $s=.337$; its long factor cost still saves. For every balanced group take the shorter side, and in the unused $T_3$ choose the largest $N(\mathfrak a\mathfrak y_i)$, giving $X^{1/3}\ll Y\ll X^{.5}$, $YV\asymp X$. Keep [A048](pass-048.md)'s $f_{j,q}(a)$ including any modulus weight of size $X^{o(1)}$; all windows and congruences are separated as there. Let $D=\sqrt V$, $R=D/J$, $T=X^{.01}$, $\rho=J^3T^2/X$.

Cauchy on the long coefficients costs $X^{O(\epsilon)} V$ in the square. Majorize the long sector by [A047](pass-047.md)'s nonnegative bandlimited rectangle $w_j$ of sizes $D,D/T$. The remaining majorized Gram form is
\[
 \sum_{j,q,q',a,a'} f_{j,q}(a)\overline{f_{j,q'}(a')}
       W_j(a/q-a'/q'),\qquad
 W_j(x)=\sum_\gamma w_j(\gamma)e(x\cdot\gamma),
\]
with $W_j$ bounded by $O(V/T)$ and zero off the corresponding dual neighborhoods of widths $O(1/D),O(T/D)$ modulo the dual lattice. Both fractions are primitive. Normalize by $YX/T^2$, giving the desired square bound after restoring Cauchy. A **uniform power-saving upper bound on the real part restricted to $(q,q')<X^{.003}$** would suffice for the new level. Indeed all other terms, including the diagonal, save a power even in absolute value, as follows.

First group by exact $g=(q,q')$. By $2|ff'|\le |f|^2+|f'|^2$ and symmetry it suffices to multiply each row count by $|f|^2 V/T$ and sum. For a fixed center $(j,q,a)$ and $g\mid q$, overcount neighbors by requiring only $g\mid q'$. As in A047 (3), now Poisson in $n=q'/g$ of scale $J/g$, the shift is $gn a/q$ and the dual congruence is $w\cdot a=0\bmod q/g$, taking the scaled Fourier support of the $n$ bump sufficiently small. Thus the row count is
\[
 \ll \frac{J^3T}{Vg}u ,
\]
where $u$ counts those lattice vectors of radial size $O(R)$ and transverse size $O(R/T)$ satisfying the congruence.

* For $g\ge X^{.01}$, $u\ll1+R$ by fixed lattice packing and $R/T=o(1)$. Hence the normalized cost is $\ll X^{O(\epsilon)}\rho(1+R)X^{-.01}$ by A048's total short energy and divisor bounds; $\rho\ll X^{.0025}$ and $\rho R\ll X^{2(.3275)+.02+1/3-1}$, sufficient.
* For $X^{.003}\le g\asymp G<X^{.01}$ the congruence still forces collinearity since $R^2/T=o(q/g)$. Stratify $u$ dyadically. For $u\ge2$ a shortest vector in the congruence sublattice obeys $|w|\ll R/u$, $|w_{\rm tan}|\ll R/(Tu)$ as in A048. Fix $g$ and $w\ne0$. The number of centers in $q,a$ satisfying the congruence is at most
\[
 \sum_{\substack{q\asymp J\\g\mid q}}qg(w_1,w_2,q/g)
 \ll X^{O(\epsilon)}J^2
\]
by divisor expansion. A048's orientation average and pointwise Fourier estimate therefore bound the restricted short energy summed over these $g$ by $\ll X^{O(\epsilon)}Y\min(1,G/(\rho u^2))$, the first term using $\tau(q)=X^{o(1)}$. Thus the normalized cost is
\[
 \ll X^{O(\epsilon)}\min(\rho u/G,1/u)
 \le X^{O(\epsilon)}\sqrt{\rho/G},
\]
also enough ($u=1$ uses $\rho/G$). Restore the dyadic costs.

The remaining signed small-gcd estimate is open, **not** a level increase. This preserves phases instead of using A049's failed frequency-by-frequency envelope.

## A2: One upper comparison on actual triples, without a semiprime lower bound

This is a **new, separate test**, not a change to A048's $H,\mathcal R$ or A049's stronger least-prime conclusion. Use
\[
 z_0=.061,\qquad y=.210,\qquad \theta=.32665,\qquad \delta=.2399 .
\]
On squarefree $P$ with $P^-(P)\ge X^{z_0}$ put $w(P)=(1-\ell/2)_+$ as in A031, with $\ell$ counting factors through $X^y$; put $w=0$ otherwise. Write
\[
 A_{\le j}=\langle w(P)1_{\Omega(P)\le j}\Theta(Q)\rangle,\quad
 \lambda_3(P)=w(P)1_{\Omega(P)=3},\quad
 A_3=\langle\lambda_3(P)\Theta(Q)\rangle.
\]
We obtain
\[
 \liminf A_{\le3}/U>1.32255 .
\]
The natural switched model volume of **all** weighted triples here is $\mathcal V_3<1.15475$. Thus even the one-sided estimate $\limsup A_3/U\le 1.14\mathcal V_3$ would give positive mass on $A_{\le2}$, hence A033's positive fraction of rows with $\gg X^{.49}/L^2$ offsets in the unmasked full window. It is enough to rule out appreciable **enrichment** of prime $Q$ on one positive triple mask; this does not require an asymptotic or a separate positive lower bound on semiprimes.

### Ranges and bookkeeping

A049 allows $\theta<49/150$. The switched estimate of A047 on the three-, four- and five-factor boxes extends to this smaller $z_0$ by taking the least prime as its short group. Indeed $z_0\le\beta\le\alpha\le1/3$ in that notation: the nonzero-mode exponents are still strict, in particular $.995-\beta/2\le.9645$. A038's spacing proof used in A047 only requires the same $J^2/F$ saving, unchanged. [A036](pass-036.md)'s physical and zero-mode nonunits save $X^{-z_0+o(1)}$ in their large terms, [A039](pass-039.md)'s short zero-mode loss becomes $-.0305+\delta\epsilon<0$, and the repeated slots cost at most $X^{1-z_0+o(1)}$ by row uniqueness. A042's positive boundary majorants still apply. The price per unit simplex volume is therefore $2/\delta$.

Define $l(v)=vf(v)/(2e^\gamma)$, $u(v)=vF(v)/(2e^\gamma)$ for the linear-sieve functions in A031. The monotone functions $l,u$ start at $0,1$ up to $2,3$ respectively, thereafter $l'(v)=u(v-1)/(v-1)$, $u'(v)=l(v-1)/(v-1)$. From A031's marker bins and the unconditional genuine-prime level, the starting mass in units $U$ has liminf at least
\[
 M=\frac{2l(\theta/z_0)}{\theta}
    -\int_{z_0}^y\frac{u((\theta-a)/z_0)}{a(\theta-a)}\,da.
\]
With A049's unordered volumes $V_j(t)$, no six factors are possible on the positive support since $z_0+5y>1$. Subtract the four/five debit, and keep the triples:
\[
 D_0=V_4(1)+\frac12\int_{z_0}^y(V_3(1-a)+V_4(1-a))\frac{da}{a},\qquad
 \mathcal V_3=V_3(1)+\frac12\int_{z_0}^y V_2(1-a)\frac{da}{a}.
\]
The grid below gives $M>2.5118$, $D_0<.14265$ and the stated bound on $\mathcal V_3$. Hence
\[
 \liminf A_{\le3}/U\ge M-2D_0/\delta>1.32255 .
\]

### A signed divisor form on the very same offsets

Put
\[
 \mathcal E_3=-\sum_{d>X^\delta}\mu(d)\log d\,
          \langle\lambda_3(P)1_{d\mid Q}\rangle .
\]
The above level and [A038](pass-038.md)'s ordinary derivative give
$A_3/U=\mathcal V_3+\mathcal E_3/U+o(1)$, including the same negligible prime powers. Therefore a sufficient bound is
\[
 \boxed{\limsup \mathcal E_3/U\le .167 .}
\]
Here it is an **upper** bound and $\lambda_3\ge0$. If $A_{\le2}/U\to0$ along a sequence, then along it $\liminf A_3/(\mathcal V_3 U)>1.145$. This is a necessary enrichment for failure, not a contradiction. Indeed the actual upper estimate is still much larger. As in A044, bound $A_3$ by half the sum of the rough mass and the high-least-factor triple mass. The numerical replay below gives
\[
 \limsup A_3/U\le \frac{u(\theta/z_0)}{\theta}
                    +\frac{V_3(1)}{\delta}
   <4.6053+.34136/.2399<6.029.
\]

### Outward grid replay

For the delay equations use increasing numerator endpoints and decreasing reciprocal endpoints on each step, rounded outward. The marker integral uses the left endpoint in $u$'s composite argument (rounded up in its grid index) and the smaller endpoint of each positive denominator factor. For the volumes use A049's recurrence and upper bins. In this code only, lowercase and uppercase array pairs enclose $S l(j/N)$ and $S u(j/N)$ respectively.


~~~python
N,S = 20000,10**12
t,z,y = 6533,1220,4200
up = lambda a,b:(a+b-1)//b
l = [0]*(6*N+1)
h = l.copy()
L = [S]*(6*N+1)
H = L.copy()
for j in range(2*N+1,6*N+1):
    i = j-N
    l[j] = l[j-1]+L[i-1]//i
    h[j] = h[j-1]+up(H[i],i-1)
    if j>3*N:
        L[j] = L[j-1]+l[i-1]//i
        H[j] = H[j-1]+up(h[i],i-1)
M = 2*N*l[t*N//z]//t
M -= sum(up(N*H[up(N*(t-j),z)],j*(t-j-1)) for j in range(z,y))
R = up(N*H[up(t*N,z)],t)
U = [0]*(N+1)
for j in range(y,N+1):
    U[j]=up(N*S,j)
D = V = 0
for r in range(2,5):
    Z = [0]*(N+1)
    total = 0
    for j in range(r*y,N+1):
        total += U[j-y]
        Z[j] = up(total,j)
    U = Z
    v = sum(up(U[N-j-1],2*j) for j in range(z,y))
    if r==2:
        V += v
    else:
        D += v
    if r==3:
        C = U[N]
        V += C
    if r==4:
        D += U[N]
assert (M,D,V,R,C)==(2511811414194,142647509145,1154748248949,
                     4605276542771,341352401359)
~~~

**Mutual checks.** A2 checked the Gram normalization, exact-gcd symmetrization, short-energy multiplicities and correlated exponent bounds. A1 independently reproduced all five integers, checked the smaller least-prime cutoff and verified the margin arithmetic. Both approve these proposed internal deductions.

**Milestone 50/100 (+0).** A049's level is not raised here. The triple enrichment test remains open; no two-factor, simultaneous-prime or all-input conclusion. Stop at 050 for council.
