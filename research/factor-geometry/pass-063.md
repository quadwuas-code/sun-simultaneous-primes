# C063: A linear divisor level just below the offset length

**55/100 (+0).** Use [C062](pass-062.md)'s actual translated starts, $17/30<\theta\le1$, $Y=\lfloor X^\theta\rfloor$, $H=\lfloor\sqrt Y\rfloor$, $V=(H/2,H]$, $L=\log X$, $P=n+k$, $Q=n+k^2$. We extend its signed projection (1) from $D_0=Y^{1/4-\varepsilon_0}$ to
$$
 D_0=Y^{1/2-\varepsilon_0}\qquad(0<\varepsilon_0<1/4\text{ fixed}).
$$
This controls a prescribed signed combination, not absolute distribution errors summed over the level. In the same almost-all translated rows and admissible cells it gives $Q$ prime with $P$ squarefree of at most four prime factors, at most three for $\theta\ge.74$, and $P^-(P)\ge Y^{.1225}$. Precisely, outside $O_\theta(Y\exp(-c_\theta L^{.272}))$ starts in $(X,X+Y]$ this holds at $\gg H\exp(-4L^{.28})$ offsets in **each** legal cell $k\equiv b_0\bmod r$, $r\le\exp(L^{.27})$, $((n+b_0)(n+b_0^2),r)=1$. This is an internal deduction, not an all-start result or a two-prime guarantee.

## C1. Discard large *Fourier denominators* using the nonlinear Roth local inverse theorem

Keep C062's $m,K,z_0$, cell $(a,b)$ and polynomial $W(x)$ with the new level and $|a_d|\le\tau(d)^A$ independent of the individual start in the cell. Writing $c_j$ for the Ramanujan sum, expand $W(x)=\sum_{j\le D_0}\gamma_j c_j(x)$ with $\gamma_j=\sum_{j\mid d}a_d/d$ as there. Split at $J_0=Y^{.12}$ and write $G(x)=\sum_{j>J_0}\gamma_j c_j(x)$. **Do not truncate the $d$ in $\gamma_j$.**

For $x\in (X,X+3Y]$,
$$
 |G(x)|\le L^{O_A(1)}\sum_{j\le D_0}\frac{\tau(j)^A}{j}\sum_{u\mid(j,x)}u
 \le L^{O_A(1)}\tau(x)^{A+1}=Y^{o(1)}.
$$
The first inequality uses C062's coefficient bound and the Ramanujan divisor identity; the second sums over multiples $j$ of each $u\mid x$ by Euler product. On any finite arithmetic progression of positive step $h<J_0$, we also have
$$
 \left|\sum_{x\ {\rm in\ AP}}G(x)\right|\ll D_0Y^{o(1)}.                  \tag{1}
$$
Indeed $c_j$ for $j>J_0$ has zero sum over a full period $j/(h,j)$ along this progression by additive orthogonality. On a remaining fragment its absolute sum is at most
$\sum_{u\mid j}u(j(h,u)/((h,j)u)+1)\le2j\tau(j)$, by counting multiples of $u$. Sum against $|\gamma_j|$.

Let $f,h_2$ be arbitrary 1-bounded functions supported on the integers of $(X,X+3Y]$ and $g(x)=1_{X<x\le X+3Y,\ x\equiv a+b\ (m)}G(x)$. For some $\kappa>0$ depending on the fixed gap $\varepsilon_0$,
$$
 \left|\sum_x\sum_{k\ge1} f(x)g(x+k)h_2(x+k^2)\right|
 \ll Y^{3/2-\kappa}.                                                     \tag{2}
$$
To prove this, translate all three inputs by $\lfloor X\rfloor$ into $[N]$, $N=3Y+2$, dividing $g$ by $\max(1,\|g\|_\infty)=Y^{o(1)}$. If the bound fails, for large $Y$ the normalized average exceeds $Y^{-2\kappa}$. By [Peluse–Prendiville, Theorem 1.5 and Definition 1.3](https://arxiv.org/pdf/2003.04122v2#page=3), either $N\ll Y^{O(\kappa)}$, impossible for $\kappa$ small, or $g$ correlates by $\gg Y^{1-O(\kappa)}$ in absolute sum with a bounded function constant on the intersections of intervals of length $\gg Y^{1/2-O(\kappa)}$ with classes of modulus $\ll Y^{O(\kappa)}$. Here the constants in $O(\kappa)$ are absolute. Intersecting also with $x\equiv a+b\bmod m$ leaves $O(Y^{1/2+O(\kappa)})$ progressions with step at most $m Y^{O(\kappa)}<J_0$. By (1) the correlation is $\ll Y^{1-\varepsilon_0+O(\kappa)+o(1)}$, a contradiction for $\kappa$ sufficiently small.

In (2) restrict $x=n$ to the start interval and the class $a\bmod m$, so the restriction on $g$ enforces $k\equiv b\bmod m$. Impose $k\in V$ by the interval condition on $Q-n=k^2$ using a cyclic group of size $10Y+10$ (no wraparound for the supported positive differences). Its Fourier expansion has coefficient $\ell^1$ norm $O(L)$ by the geometric sum bound, and modulates only $f,h_2$. Take $h_2=T_*/O(L)$ and choose $f$ to cancel the phase of each resulting row sum. Therefore
$$
 \sum_{X<n\le X+Y,\ n\equiv a\ (m)}
 \left|\sum_{k\in V,\ k\equiv b\ (m)}T_*(n+k^2)G(n+k)\right|
 \ll L^2Y^{3/2-\kappa}.
$$
Outside $O(Y^{1-\kappa/3})$ rows the inner sum is $\ll H Y^{-\kappa/3}$, negligible even against C062's smallest suppressed prefactor and after all cell unions.

For $j\le J_0$, C062's shifted Fourier argument uses only squarefree support coprime to $m$, the bound on $\gamma_j$ and an upper cutoff below $Y^{1/4-\varepsilon_0'}$. All hold with the original **full** coefficients. Its retained rational sums involve only $j\mid s\le K/m<J_0$. When completing the smooth product restore the original $\gamma_j$ for all $j\le D_0$; the same Rankin bound applies since only their uniform estimate is needed. Re-expansion therefore recovers the entire $\sum_{d\le D_0}a_d g_n(d)$ from C062 (1). This completes the level extension.

## C2. One signed Richert polynomial at that level

The level gain is useful even though it is **not** a sum of absolute divisor errors. Put $\delta=.49$, $z=\delta/4=.1225$, $y=.475$, and take $j=4$ for the whole range and $j=3$ if $\theta\ge.74$. Use the fixed lower Rosser weight $W^-$ of [C062](pass-062.md) with level $Y^\delta$ and primes below $Y^z$ off $m$. For $Y^z\le p<Y^y$ prime write $v=\log_Y p$, $z_p=\min(z,\delta-v)$ and take the upper Rosser weight $W_p^+$ at level $Y^{\delta-v}$ on primes below $Y^{z_p}$ off $m$. This smaller cutoff for a large mark is deliberate. Set
$$
 A_j=j+1-\frac{\log_Y(3X)}y,\qquad
 W(P)=A_j W^-(P)-\sum_{Y^z\le p<Y^y}(1-v/y)\,1_{p\mid P}W_p^+(P).
$$
The sum is over primes, all outside $m$ for large $X$. The marker is coprime to every auxiliary divisor. This is **one** polynomial with squarefree support up to $Y^\delta$, coefficients $\ll1+\omega(d)$ since each marked divisor determines the remaining divisor, independent of the start. A bounded constant multiplier in the coefficient condition is harmless by scaling. No simultaneous estimate for a power-sized list of separate marker errors is needed.

Here $A_j>0$. Since $P$ is a unit at $m$, positive weight requires all its factors $\ge Y^z$. The upper weights are nonnegative and at least 1 on this rough support. For squarefree $P$,
$$
 W(P)\le A_j-\sum_{p\mid P}(1-\log_Y(p)/y)_+\le j+1-\Omega(P)
$$
on the support in question, using $P\le3X$. Thus positive weight requires $\Omega(P)\le j$ there. In all cases $W(P)\le A_j$.

Evaluate the main sum with [C062](pass-062.md)'s $g_n$ and $V_n(t)=\prod_{p<Y^t,\,p\nmid m}(1-g_n(p))$. Use the explicit coefficient bounds cited there and the [linear-sieve differential equations](https://matwbn.icm.edu.pl/ksiazki/aa/aa37/aa37127.pdf#page=3): $f(4)=2e^\gamma\log 3/4$ and $F(s)=2e^\gamma/s$ for $1\le s\le3$. The upper parameters satisfy $1\le(\delta-v)/z_p\le3$ and $z_p\ge.015$. Uniformly $V_n(z_p)/V_n(z)=(1+o(1))z/z_p$ by Mertens because $g_n(p)=1/p$ on the entire intervening range; also $g_n(p)=1/p$ for all markers. Therefore, writing $a_d$ for the coefficients of $W$,
$$
 \frac{\sum_d a_d g_n(d)}{V_n(z)}
 \ge\frac{2e^\gamma}4
 \left(A_j\log 3-\delta\int_z^y\frac{1-v/y}{v(\delta-v)}\,dv+o(1)\right).
$$
Here the prime harmonic sum tends to the displayed integral by partial summation, uniformly in $n$. The integral **including** $\delta$ is
$$
 \log(y/z)-(\delta/y-1)\log((\delta-z)/(\delta-y))<1.255.
$$
For example $\log(190/49)<1.3555$ and $\log(49/2)>3.19$ give this directly. The limiting $A_j$ is at least $5-30/(17y)>1.284$ for $j=4$ and at least $4-1/(.74y)>1.155$ for $j=3$; both give strict margins since $\log 3>1.098$. These logarithm bounds follow, for instance, by the positive series $2\sum_{h\ge0}t^{2h+1}/(2h+1)$ with $t=(x-1)/(x+1)$ and 100 terms, bounding the tail by $2t^{201}/(201(1-t^2))$.

Apply the signed projection once and discard the nonsquarefree positive contributions as in C062, with its same allowance since $z>.1188$ and the positive weight is bounded. This yields the same floor there in every original legal cell, now with $P$ squarefree, $P^-(P)\ge Y^{.1225}$ and $\Omega(P)\le j$, while $Q$ is genuinely prime. The guarantee is still off an absolute exceptional set and $P$ can remain composite.

**Mutual checks.** C2 checked the nonlinear Roth hypotheses, high denominator supremum, progression remainders, phase restriction and restoration of all divisor coefficients. C1 checked the mark and auxiliary support, positivity test, linear-sieve prices, integral and both numerical margins. Both approve.
