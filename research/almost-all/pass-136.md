# A136: Two-mark square price and a crossed-lattice transfer for both hard brackets

## A1. A direct two-mark upper on the original price and a lower for the signed reading

Use [A132 (1)](pass-132.md)'s **unchanged** $R,W$, $x$ of [A125](pass-125.md) and both actual screens in $M_5$. We get
$$
 \boxed{\begin{aligned}
 \limsup M_5&<7.897,\\
 .94R+.06W&\ge\max(x-1.027,\ R-.112)-o(1).
 \end{aligned}}                                                      \tag{1}
$$
Thus $\liminf R\ge-.1637$ would suffice for the council floor $-.2757$ **on the signed reading itself**. We have not proved this. We do not move the sample to another roughness threshold; the following slightly shorter root is only a pointwise majorization device.

### Charge two marks with the full residual level

Write $b=.2499$, $z=b/4$, $y=b/2$, $t_p=\log_Y p$ and $u_p=(1-t_p/y)_+$. On the capped rough sample the limiting [A131](pass-131.md) root differs from $J'=1-\sum_{p\mid Q}u_p$ by at most $.0024$: at most four exponents are below $.125$, each singleton increases in magnitude by at most $.0004$ on passing from $y$ to $b'=1/e$, while at most six **opposite** corrections from pairs are each $\le.0004$. No triple is visible. Since $|J'|\le1$, the squared error in the sense of $|J^2-J'^2|$ is at most $.00481+o(1)$. Now enlarge **only the upper** to all $Y^z$-rough norms on actual prime $P$, with weight
$$
              1.00481-\sum_p (2u_p-u_p^2)+2\sum_{p<q}u_pu_q.
$$
It is nonnegative even outside the order cap. Both failed screens can be dropped for this upper, by exact contraction on prime $P$.

By [A129](pass-129.md)'s genuine linear-prime transfer we obtain
$$
 M_5\le1.00481\,U-T+W_2+o(1),\qquad
 U=\frac2b\left(1+\int_3^4\frac{\log(t-2)}t\,dt\right),
$$
$$
 T=\frac8b\int_1^2\frac{(1-t^2/4)\log(3-t)}{t(4-t)}\,dt,\qquad
 W_2=\frac4b\int_0^{1/2}\int_0^{1/2}
         \frac{uv}{(u+v)(1-u)(1-v)}\,du\,dv .
$$
Indeed the unmarked upper is [A095](pass-095.md)'s upper delay at ratio four. A singleton at exponent $zt$ uses the lower at residual ratio $4-t\in[2,3]$, price $2\log(3-t)/(b-zt)$ per $dt/t$. For the ordered distinct pair at exponents $y(1-u),y(1-v)$ the **upper** at residual ratio $2(u+v)\le2$ costs $2/(y(u+v))$ against $du\,dv/((1-u)(1-v))$. The order absorbs the coefficient two. This is the same linear sieve as [A031](pass-031.md): for a positive ratio below one can equivalently weaken the auxiliary sieving limit to a third of the residual exponent, giving the same upper. First keep $u,v\ge\delta>0$, use fixed exponent bins and the residual level after both upper bin edges, omitting the marked primes from the sieve. Their omitted product factors are $1+o(1)$, the marked sums of $g_*$ give the indicated log measures, and each modulus has only divisor multiplicity. The discarded pairs cost $O(\delta)$ by the unmarked upper and at most sixteen rough factors. Refine, then let $\delta\downarrow0$; no uniform sieve at zero level is needed. These estimates are on the full **square** box, not transferred from unrestricted starts.

### Return to the readings

By A132 (2), $R\ge x+5.71406-Ub/.333-o(1)\ge x-.932-o(1)$, using the unmarked upper at ratio four on the reversed side and discarding the nonnegative order tail. A132 also gives $x\ge R+.64367-o(1)$ using its exact outward numbers. Meanwhile $W=x+\sum_{j=2}^5 v_j(J^2)-M_5+o(1)\ge x-2.509-o(1)$ by A131 with [A125 (1)](pass-125.md) on the original physical square. These give (1).

Here is a rational replay. The first upper uses right logarithms, left denominators; the singleton integrand decreases, and the pair integrand is increasing in each variable. The odd log series error on $[1,2]$ is $<1/S$ by A129. For $5.71406$ use the lower version of A132's recurrence.

~~~python
from fractions import Fraction as F
N=1000; S=10**12; b=F('.2499')
def log(a):
    u=(a-1)/(a+1)
    return 2*sum(u**j/j for j in range(1,28,2))
U=1; T=0; W2=0
for i in range(1,N+1):
    t=1+F(i,N)
    U+=(log(t)+F(1,S))/(N*(t+2)-1)
    T+=(1-t*t/4)*log(3-t)/(N*t*(4-t))
    for j in range(1,N+1):
        d=(i+j)*(2*N-i)*(2*N-j)
        W2+=-(-2*N*i*j*S//d)
U*=2/b; T*=8/b; W2*=1/(b*N*N*S)
assert F('1.00481')*U-T+W2<F('7.897') and U*b/F('.333')<F('6.646')
N,z=200000,16650
v=[S]; r=[0]*z+[N*S//(j+1) for j in range(z,N+1)]
for k in range(2,6):
    f=r; t=0; r=[0]*(N+1)
    for j in range(k*z,N+1):
        t+=f[j-z-1]; r[j]=t//(j+1)
    v.append(r[-1])
assert sum(v[1:])>5714060000000
~~~

For $\sum_{j=2}^5 v_j(J^2)>5.388$ use [A130](pass-130.md)'s lower cell analogue below. Keep only whole preceding cells valid throughout the output cell, round down, and take the lesser square at the two endpoints as the zero is a mesh point. The subtracted $.006\cdot8$ uses A131's root error and its upper unweighted volume $<8$.

~~~python
N,S,Z=40000,10**12,2499
def cells(a,b):
    R=[None]
    while len(R)*a<=N:
        T=[0]*(N+1)
        if len(R)==1:
            for i in range(a,b): T[i]=S*N//(i+1)
        else:
            u=0
            for i in range(a,N+1):
                u+=R[-1][i-a]
                if i>=b: u-=R[-1][i-b]
                T[i]=max(0,(u-R[-1][i-a])//(i+1))
        R.append(T)
    return R
W,V=cells(Z,5000),cells(5000,N)
q=F(0)
for m in range(5):
    for n in range(6-m):
        if not 2<=m+n<=5: continue
        if not m: q+=F(V[n][N],S)
        elif n:
            q+=F(sum(W[m][i]*V[n][N-1-i]*
                min((5000*(1-m)+i)**2,(5000*(1-m)+i+1)**2)
                for i in range(N)),5000**2*N*S*S)
assert q-F('.006')*8>F('5.388')
~~~

## A2. A larger Type II range by crossing the *same* lattice

Keep $L=\log X$, $P=n+k$, $Q=n+k^2$, $X<n\le2X$, any interval $J\subset[X/3,3X]$, any one-bounded start mask $f$, and any odd $c\bmod8$. Use the genuine prime minus wheel $g(P)=1_{P\equiv c\bmod8}(\Theta(P)-C_z(P))$ of [B134](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/1ff4ebd7f03f03274587599a11cb7cefe9cf3603/research/pointwise-sieve/pass-134.md). For any fixed $\epsilon>0$, fixed divisor-power bounds on both coefficient sequences, and every fixed $A>0$ we obtain
$$
 \boxed{\quad
 \left|\sum_n f(n)\sum_{k\in J} g(P)
       \sum_{\substack{d\sim D\\d\mid Q}}\beta_d\alpha_{Q/d}\right|
 \ll_{\epsilon,A} X^2L^{-A},
 \qquad X^\epsilon\le D\le X^{1-\epsilon}.
 \quad}                                                          \tag{2}
$$
The constant can also depend on the coefficient bounds. This extends B134's $X^{1/2-\epsilon}$ ceiling. It does not reach $D\asymp X$.

### Use all allowable second shifts

We give the changes to [B132](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/1ff4ebd7f03f03274587599a11cb7cefe9cf3603/research/pointwise-sieve/pass-132.md) and [B133](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/1ff4ebd7f03f03274587599a11cb7cefe9cf3603/research/pointwise-sieve/pass-133.md). As in B132 assume a large correlation (normalized size at least $L^{-O(1)}$), truncating divisor powers and normalizing $g$ to be one-bounded. Cauchy on the cofactor gives a large normalized correlation on many pairs of divisor indices $p,q\sim D$ (not necessarily primes), with
$$
 M=X/D,\quad n_1=pm-k^2,\quad n_2=qm-l^2,\quad
 \theta=\sqrt{q/p},\qquad t=\sqrt{pq}.
$$
This still costs $O(XM)$ triples per pair on B132's enlarged domain since $l=\theta k+O(1)$ and $M\ge X^\epsilon$. Keep its first two differences $h,r$ from
$$
 U=\{(a,s)\in\mathbb Z^2: |pa|\le\lambda X,\ |ta-s|\le\lambda\},
                 \qquad \lambda=L^{-C}
$$
with $C$ sufficiently large. B132 leaves the arguments $n_2+el+2qka_i-2ls_i+\mathrm{const}$ for $i=(a_i,s_i)=0,h,r,h+r$ and $e=0,1$.

For each of the six with $i\ne0$ (labels counted with multiplicity), translate by **another** $(v,b)\in U$:
$$
 k\mapsto k+b,\quad l\mapsto l+qv,\quad
 m\mapsto m+2lv+qv^2-ev-2B(i,(v,b)),\qquad B(i,(v,b))=a_i b-s_i v .
$$
There is no need for $p\mid b$: the $k$ coefficient already contains $q$. This integral additive action preserves the indicated argument and changes every other argument by a constant. Here $|B|\ll\lambda^2 M$ by cancellation of the $t$ terms. Thus $n_2$ changes by $O(\lambda X)$ and so does $n_1$: the latter also has the terms $2plv-2kb+pqv^2-b^2=O(\lambda X)$ by $l=\theta k+O(1)$ and $b=tv+O(\lambda)$. B132's boundary count $O(\lambda+1/M)$ in normalized units still applies. Its last-pair step only uses the strip, $M\gg1$, the divisor moment for $q$, and the same congruence $n_2\equiv-l^2\bmod q$. Thus its large box conclusion holds with two unchanged $S_0$ and six new multisets
$$
 S_{i,e}=\{q((1-e)v-2B(i,(v,b))):(v,b)\in U\}.
$$

### The two long coordinates and the exact determinant

Use B133's reduced basis $u_1,u_2$ for $U$ in coordinates $(pa/(\lambda X),(ta-s)/\lambda)$, reciprocal lengths $M_1\ge M_2$, so $M_1M_2\asymp\lambda^2 M$. Outside a power-saving fraction of pairs one has $M_2\ge X^\rho$, $\rho=\epsilon/8$. Indeed otherwise the first basis vector gives, up to sign,
$$
  1\le a\ll X^\rho/\lambda\le X^{2\rho},
 \qquad \|a\sqrt{pq}\|\ll X^\rho/(\lambda M)\le X^{-5\rho}.
$$
Here $a=0$ is impossible by the second scaled coordinate. For fixed $a$ there are $O(aD)$ possible nearest integers, each giving $O(1+DX^{-5\rho}/a)$ possible integers $pq$ by the derivative of the square root. After summing $a$, even with multiplicity $X^{o(1)}$ by the divisor bound, this costs $O((DX^{4\rho}+D^2X^{-3\rho})X^{o(1)})$ pairs.

Suppose B133's averaged squared spectrum at $\xi$ is $\ge\delta$, with $X^{-c_*}\le\delta\le1$, $c_*>0$ sufficiently small in terms of $\epsilon$. For $\gg\delta D^2$ good pairs its (A1) now reads
$$
  \mathbb E_{w,w'\in U}
   \left|\mathbb E_{u\in U}e(2q\xi B(u,w-w'))\right|^2\gg\delta .
$$
Indeed expand the squared multiset average, average $h,r$ first and discard the unit phase; the fourth power for $h+r$ is at most the square. Write $w=x_1u_1+x_2u_2$ and similarly for $w'$. The integer basis is unimodular, so $B(u_2,w-w')=\pm(x_1-x'_1)$ **exactly**. Geometric summation on the convex $u_2$ slices therefore gives
$$
                \|2q\xi(x_1-x'_1)\|\ll \delta^{-1}/M_2
$$
on $\gg\delta |U|^2$ pairs. Indeed $|U|\asymp M_1M_2$ and $|x_j|\ll M_j$. Fix $w',x_2$ to retain $\gg\delta M_1$ first coordinates. B133's spacing observation gives
$$
  \|2j q\xi\|\ll \delta^{-3}/(M_1M_2)
      \ll \delta^{-3}/(\lambda^2 M),\qquad 1\le j\ll1/\delta.
$$
On $\gg\delta D$ indices $q$ such a $j$ exists. Pigeonhole it and apply the observation again, this time to $q$. Thus $\|j'\xi\|\le H/X$ for some $1\le j'\le H$, $H=(2/(\delta\lambda))^{O(1)}$. Both applications have power slack by $M_2\ge X^\rho$, $D,M\ge X^\epsilon$ and the choice of $c_*$. The same conclusion for $S_0$ follows by B133's original geometric sum.

This is exactly B134's single-direction input. Its [Kravitz-Kuca-Leng Proposition 6.2](https://arxiv.org/pdf/2407.08636v3#page=43) iteration uses independent index slots *within each concatenated direction*, not independence of the eight directions. With this $c_*$ a fixed number of iterations still suffices: the summed $2^t$-th powers of the averaged squared spectrum are polylogarithmic by the $O(H^2)$ frequency count above and the group size below $X^{-c_*}$. Hence B134 gives a large fixed-order Gowers norm of the normalized $g$, contradicting [Leng, Theorem 7](https://arxiv.org/pdf/2312.10772v5#page=32) and [Tao-Teravainen, (2.9)](https://arxiv.org/pdf/2107.02158#page=9) with Siegel's ineffective lower as there. This proves (2).

### Both handoff brackets on the specified scale

Take exactly $X/2\le K\le2X$, $K<k<1.02K$, $Y=(1.2K)^2$, $Z=Y^{.25-4\eta}$, $Z_+=Y^{.25+10\eta}$ for fixed $0<\eta<10^{-4}$. For $\Lambda=1/4,1$ take
$$
 b_\Lambda(Q)=1_{Q\ {\rm odd}}
 \sum_{\substack{Z_+\le p<q\ {\rm primes}\\ pq\mid Q,\ pq^2\le\Lambda Y}}
                 1_{P^-(Q/(pq))\ge Z}.
$$
Then B134 (A) holds for **both** $b_\Lambda$ on any subinterval of this block. In (2) take the first factor $p$ itself: $Z_+\le p<Y^{1/3}$ so, for example, $\epsilon=.2$ works after dyadic splitting. With $m=Q/p$ the sum over prime $q\mid m$ testing $P^-(m/q)\ge Z$ is divisor-bounded. Separate $p\le\min(q-1,\lfloor\Lambda Y/q^2\rfloor)$ by [A127](pass-127.md)'s cyclic Fourier comparison with $O(L)$ coefficient cost. The odd gate is automatic on $g\ne0$. Increase $A$ to absorb both logarithmic losses. This meets A2's stated **linear removal** goal; evaluating the remaining wheel against these brackets is a separate question.

**Mutual checks.** A2 replayed both rational blocks and checked the two-mark residual levels, reversed price and original denominator. A1 checked the new additive action, exceptional basis count, exact cross determinant, spectral exponents, concatenation and bracket scale. Signed: sun_r26_a1 and sun_r26_a2.

**Milestone 50/100 (+0).** These are internal deductions. The signed floor is not shown, and the linear-prime replacement does not evaluate the wheel or establish prime pairs on every start.
