# A073: A signed two-composite test on selected square starts and tighter marked rows

## A1. A selected signed deficit with no unpriced mixed margins

Use the full $m=1$ box of [A066](pass-066.md), and [A071](pass-071.md)'s $x(E),\omega(E)$ on **any** subset of its rows. For fixed $s,t>0$, $s+t<1/6$, set $S=Y^s,T=Y^t$ and
$$
 V=\mu_{\le S}*\log-\mu_{\le S}*1*\Lambda_{\le T},\qquad
 E_Q=\Lambda-V=\mu_{>S}*1*\Lambda_{>T}
$$
on $Q$ in this box. Then
$$
 \boxed{\displaystyle
 x(E)=\omega(E)-
 \frac1{\mathcal N}\sum_{\substack{r\in E,\,k\in\Box_r\\ P,Q\ {\rm composite}}}
              \log P\,E_Q(Q)+o(1).}                                \tag{1}
$$
The error is uniform and **absolute** in $E$, even when selected after tests on the whole box. In particular any pair-free set of fixed positive local mass must pay the entire $\omega(E)$ with this actual signed composite sum. Taking $s=t=.083$ works. Unlike [A067](pass-067.md), this keeps no lower cutoff on the factors of composite $P$, and the norm cutoffs are smaller. The gain is selection of the rows; neither a sign nor a saving on the debit in (1) is asserted.

### The norm-prime marginal

Write $\chi=\chi_4$ and
$$
 \eta_r=\prod_{p\nmid r}\left(1-\frac{\chi(p)}{p-1}\right).
$$
By [Fouvry–Iwaniec, Gaussian primes, Theorem 1, (1.3)–(1.4)](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7935.pdf#page=2), for every fixed $B$,
$$
 \sum_r\left|\sum_{k\in\Box_r}(\Theta(Q)-\eta_r)\right|
                  \ll_B Y L^{-B}.                                  \tag{2}
$$
Indeed take $l=r$ in their theorem with arbitrary bounded row signs (if summing signed coordinates, symmetrize and divide by the sign multiplicity). The fixed-field product is $O(L^{O(1)})$ uniformly by isolating the primes dividing $r$. Apart from $O(1)$ edge rows only the interval $H/2<k\le H$ is needed. Partition the surviving $r^2$ range into $O(L^J)$ intervals of length $\le Y L^{-J}$. On each replace the two radial thresholds $r^2+H^2/4,r^2+H^2$ by their values at a fixed endpoint. Since $k\asymp\sqrt Y$ this costs $O(1+\sqrt Y L^{-J})$ points per row, times at most a log power. Take $J$ large and apply (1.3) on each disk with an arbitrarily larger saving and weights supported on the interval. Proper powers cost $Y^{1/2+o(1)}$ by the representation bound. No estimate for $k$ in a progression is being inferred from this theorem.

### Two local laws for a short Vaughan polynomial

For $i=0,1$ use the uniform $k$-law modulo prime powers, unconditioned for $i=0$ and conditional on $p\nmid P$ at that prime for $i=1$. Put $g_i(p^j)=\Pr(p^j\mid Q)$ in these laws at fixed $r$, and extend multiplicatively. Set
$$
 F_i(z)=\prod_p(1-g_i(p)p^{-z}),\qquad
 D_i=\prod_p\frac{1-g_i(p)}{1-1/p}.
$$
Then $D_0=\eta_r$ since a prime dividing $r$ gives one root and the other primes give $1+\chi(p)$ roots. Also $D_1=\sigma_\infty(r)$, the full product from [A070](pass-070.md)'s $\sigma_w(r)$, by counting units of $P$ and $Q$ jointly. The two products differ from their truncations at $w=L^{4000}$ by relative $o(1)$ uniformly: away from $2r(1+r^2)$ the factors are $1-\chi(p)/p+O(p^{-2})$; the exceptional tail costs $O(L/w)$. We use this truncation only at the end, **not** in a term multiplied by $L$.

In either law the model expectation of $V(Q)$, expanding its divisibility conditions with $\log Q$ left as a scalar in its actual range, is $D_i+O_B(L^{-B})$ uniformly in the row. Here are details for the signs and powers.

* Away from $2r(1+r^2)$, $g_0(p)=(1+\chi(p))/p$ and $g_1(p)=(1+\chi(p))/(p-1)$. Everywhere $g_i(p)\ll1/p$. The Euler coefficients of $Z_i(z)=F_i(z)\zeta(1+z)L(1+z,\chi)$ have absolute sum with weight $d^{1/\log L}$ at most $L^{O(1)}$. Indeed first-order terms cancel at good primes up to $O(p^{-2})$, higher orders are summable, and at exceptional primes split at $L^2$: below this the weight on a prime is bounded; above it there are $O(L)$ primes. The same bound holds after deleting any single factor of $F_i$ by the same calculation.
* It follows for all $U\ge\sqrt S$ that
$$
 \sum_{d\le U}\mu(d)g_i(d)=O_B(L^{-B}),\quad
 -\sum_{d\le U}\mu(d)g_i(d)\log d=D_i+O_B(L^{-B}).
$$
Indeed the inverse zeta and inverse fixed Dirichlet factors have coefficients $\mu(d)/d$ and $\mu(d)\chi(d)/d$ with arbitrary log-saving tails also for the log moments, by the fixed-modulus prime number theorem for Moebius sums. The same is true for their convolution: use the hyperbola split at the square root with logarithmic absolute losses on the short factor. Truncate $Z_i$ at $\sqrt U$ using the weighted bound above (also absorbing a log moment). The values at zero are $F_i(0)=0$, $F_i'(0)=D_i$, and the first cancellation persists with one prime deleted.
* For the second Vaughan term sum over $p^j\le T$ with weight $\log p$. Its inner expression is
$$
 g_i(p^j)\!\!\sum_{\substack{d\le S\\p\nmid d}}\!\!\mu(d)g_i(d)
 -g_i(p^{j+1})\!\!\sum_{\substack{d\le S/p\\p\nmid d}}\!\!\mu(d)g_i(d).
$$
This uses $dp^j\mid Q$, a product and not an lcm: when $p\mid d$ the exponent required is $j+1$. All absolute multipliers sum to at most a log power by $g_i(p^j)\le g_i(p)$. For $p>\sqrt S$ the second multiplier is $O(1/p^2)$ by simple lifting unless $p\mid 2r$, in which case $O(1/p)$ on $O(1)$ such primes suffices. Hence the whole second term is log-small. This proves the model assertion.

For $i=0$ the actual sum of $V$ differs from $\sum_r\ell_r D_0$ with total absolute row error $O_B(Y L^{-B})$. Indeed expand through moduli $d\le Y^{s+t}$; their divisor/log-bounded coefficients and the elementary bound $O(\tau(d)\sqrt d)$ on the number of roots of $k^2\equiv-r^2\bmod d$ give total rounding $O(Y^{1/2+3(s+t)/2+o(1)})$. The root bound follows by extracting the common prime power from $r,k$ until either the right side is zero modulo the remaining power or one has unit roots (at most four at 2). Partial summation handles $\log Q$.

For $i=1$ use [A071 (3)](pass-071.md) against $\Theta(P)$ instead. This applies also to the present nonsquarefree divisors: at primes dividing $r$ or at 2 there is no $Q$ root with $P$ a unit; at other primes the simple roots lift uniquely. Thus at most $\tau(d)$ reduced classes of $P$ are used. To insert $\log Q$, subdivide the common offset interval into $O(L^J)$ equal intervals for a sufficiently large fixed $J$, round the length down to an integer (leftovers are negligible), and approximate by constants at error $O(L^{-J})$. A071's thickening proof works on each such interval with arbitrary spare log savings since its length is $Y^{1/2+o(1)}$ and at most $\sqrt Y$. The summed approximation cost is controlled by divisor moments on $Q$ and the corresponding model moments. Consequently
$$
 \sum_r\left|\sum_{k\in\Box_r}\Theta(P)V(Q)-\ell_r D_1\right|
                      \ll_B Y L^{-B}.                              \tag{3}
$$

### Subtraction

Equations (2) and the $i=0$ estimate give $\sum_{r\in E,k}\log P\,E_Q(Q)=o(Y)$: replace $\log P$ by $\log(r^2)$ at cost $O(Y^{1/2+o(1)})$ and take $B>2$. By (3), positivity of the local factors and $\sum\omega_r=1+o(1)$, the selected $\Theta(P)V(Q)$ term is $\mathcal N\omega(E)+o(Y)$. Now $E_Q=0$ at primes, $\Theta(P)-\log P$ is zero at primes and $-\log P$ at composites, and proper $Q$ powers in replacing $\Lambda(Q)$ by $\Theta(Q)$ cost only $Y^{1/2+o(1)}$. This proves (1). The true long convolution is essential; an arbitrary relabeling of primes need not satisfy its defining identity.

## A2. Five on both sides, eight in total, outside a power-saving set of rows

In the [A072 A2](pass-072.md) fixed-$m$, $.499$ setting let $M_r(h)$ be the **original marked** weighted count with $i,j\le5,\ i+j\le h$; still $i=\Omega(P),j=\Omega(Q)$. For any fixed $\epsilon>0$, the following hold on every eligible row except for the absolute numbers in the final column.

| Bound | RMS exponent before losses | Exceptional rows |
|---|---:|---:|
| $M_r(9)>.08 J_r$ | .444 | $O_\epsilon(X^{.390+\epsilon})$ |
| $M_r(8)>.18 J_r$ | .480 | $O_\epsilon(X^{.462+\epsilon})$ |
| $M_r(8)>1.48 J_r$ | .490 | $O_\epsilon(X^{.482+\epsilon})$ |

Each exclusion bound also applies after arbitrary sub-selection, for instance to genuinely pair-free starts. Even the smallest exceptional set could contain **all** such starts. A072's weaker factor-count bounds still apply to those rows. No conclusion of two factors each or prime pairs follows.

### A nonrectangular joint upper square

Let $\tau$ denote the middle column. A fixed divisor array independent of $r$ is admissible for the row RMS bound $O_\epsilon(X^{\tau+\epsilon})$ if its supported divisor pairs $(e,d)$ of $P,Q$ satisfy, with $u=\log e/L,\ v=\log d/L$,
\[
        u/2+v\le\tau,\qquad 3u/2+v\le\tau+1/4.                 \tag{A}
\]
Indeed apply [A070 (5)](pass-070.md)'s proof in dyadic boxes. Its three exponents there are $u/2+v,u+v-1/8,3u/2+v-1/4$, and the middle is the mean of the others. The quadratic differencing and gcd estimate used only the box sizes, not either original global cutoff. Here $u,v<.499$ as well. Log losses and the $X^{o(1)}$ small-prime pre-sieve level fit into $\epsilon$. Consequently the physical array agrees with its row model up to $o(H L^{-B})$ for any fixed $B$ except on $O_\epsilon(X^{.5+2(\tau-.499)+\epsilon})$ rows by Chebyshev. All bins use fixed arrays (or can be summed before this estimate). The uniform per-row repeated-factor removal from the end of A070 is needed for the first line.

Use [A071 A2](pass-071.md)'s tagged coupled square, changing its index set as follows. At tag-bin upper exponent $a'$, put $(u_0,v_0)=(a',0)$ for a $P$ tag or $(0,a')$ for a $Q$ tag. If the two products of labels in an index have exponent pair $(x,y)$, keep exactly the indices in
\[
 \mathcal D=\{x,y\ge0:\ (u_0+2x,v_0+2y)\text{ satisfies (A)}\}.
\]
This set is downwards closed, so the coefficient bound and evaluation one on the rough support hold as before. Convexity puts every product of two indices with its tag inside (A), even before lcm savings. The optimizer uses the **independent** fixed $m$ model, hence does not depend on the physical row. The moment, pre-sieve and local-coupling bounds of A071 apply unchanged. Each index coefficient after taking the square and summing tags has at most divisor losses.

For floors $\alpha,\beta$ the new normalizing volume, in place of A071's $B$, is
\[
       V=\iint_{\mathcal D}\rho_\alpha(x)\rho_\beta(y)\,dx\,dy,\qquad
 \rho_\alpha(x)=1\ (0\le x\le\alpha),\quad
 x\rho_\alpha'(x)=-\rho_\alpha(x-\alpha)\ (x>\alpha).
\]
Indeed the one-side limiting cumulative measure $G$ in A071's distinguished-label argument starts as $G(x)=x$ and has $xG'(x)=G(x)-G(x-\alpha)$ with zero extension to negative arguments. Differentiation gives the displayed density, nonnegative and decreasing weakly. The two independent sides converge jointly, polygon boundaries have zero measure, and omitting the tag changes the result by $o(1)$. Thus the cost of a bin $[a,a')$ with charge bounded by $c$ is at most $c(a'-a)/(aV)+o(1)$ in $J_r$ units.

### Paying the restrictions

Repeat the A072 least-factor peel with this volume, at equal initial levels $s/N$ given below and floors $.050,.050$. Every initial level pair meets (A). For the peel use floors $a,.050$; for subsequent charges $.103,.050$. Use the A072 charges on both sides with $f=6$ and $y=.25$ for $h=9$, $y=.33335$ for $h=8$, including the **maximum** with the original half-charge on $Q$. Six factors on either side cost one, and so do $h+1$ combined since $(h+1)y-2\ge6y-1$. The same $1/N=.00005$ slack covers $\log9/L$ eventually.

In this integer replay start with the same arrays as A072. Integrate the negative delay derivative with the left shifted upper and left denominator for a lower, and opposite endpoints for an upper. Round each nonnegative density lower down to units of $1/K$. The grid squares counted by the dot product have their **upper-right** corner in $\mathcal D$ and use right endpoint densities. Both axis lengths are below $1/4$, and the nonnegative dot products are at most $(NK/4)^2<2^{63}$. All wider scalar operations use Python integers.

~~~python
import numpy as np
z,w=2060,1000
K=10**5
A=N//4
U=np.arange(1,A+1,dtype=np.int64)
def dick(a):
 lo=[S]*(A+1);hi=lo.copy()
 for i in range(a+1,A+1):
  lo[i]=lo[i-1]-up(hi[i-1-a],i-1)
  hi[i]=hi[i-1]-max(0,lo[i-a])//i
 return np.array([max(0,c)*K//S for c in lo[1:]],dtype=np.int64)
P=dick(z)
Q=np.r_[np.int64(0),np.cumsum(dick(w))]
def vol(j,b,P):
 v=np.minimum(2*T-(1+b)*j-2*U,2*T+N//2-(3-b)*j-6*U)//4
 return int(P @ Q[np.maximum(v,0)])
def tags(f,y,b):
 d=f*y-N-1;out=0
 for j in range(w if b else z,y):
  c=max(2*(y-j),b*d*(j<2200))
  out+=up(S*N*N*K*K*c,2*j*d*vol(j+1,b,P))
 return out
out=[]
for T,s,f,y in [(8880,5520,6,5000),(9600,5800,6,6667),(9800,5900,6,6667)]:
 B=2*N*l[s*N//w]//s
 C=up(2*N*H[up(s*N,w)],s)
 base=(2*B*C-C*C)//S
 peel=sum(up(S*N*N*K*K,j*vol(j+1,0,dick(j))) for j in range(w,z))
 p=tags(f,y,0);q=tags(f,y,1)
 out.append(base-peel-p-q)
assert out==[83442306083,183516354743,1480589734245]
~~~

This is a gain on simultaneous factor counts and their exception budgets, not a price for the remaining union $i\ge3$ or $j\ge3$.

**Mutual checks.** A2 checked the FI product on the original page image, disk localization, two row laws, product (not lcm) in the second convolution, cutoff cancellations and final sign. A1 checked A2's oblique exponent budgets, downward closure, delay quadrature, six-factor charges and exception costs, and replayed all three integer bounds. Both approve.

**Milestone 50/100 (+0).** The selected signed test is now a two-composite sum with an actual long norm convolution, not a bound saving any fixed part of the required unit. The marked-row result still has exceptions and does not reach simultaneous primes.
