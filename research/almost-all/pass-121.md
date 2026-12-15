# A121: Tightening the actual unit-count calibration and testing a uniform lower

## A1. Reduce the gross cost by a multilevel path on the original square tiles

Use [A120 (1)](pass-120.md) **unchanged**, including its original unweighted $N$, normalization $c=N/10000$, benchmark $D=64.0339$, and genuine pair mass $x$. We get
$$
 81.27222-o(1)\le G\le81.27330+o(1),\qquad
 \boxed{62.95070-o(1)\le\mathbb E c-x\le63.11635+o(1).}                \tag{1}
$$
In particular the unconditional lower for the actual mean improves from $62.93970$ to $62.95070$; the council's $63.23$ would now give $\liminf x>.1136$. Here $G$ counts both rough values **without** requiring compositeness. On $x\to0$ we now require $\liminf K_{\rm cc}>133.38$. Conversely,
$$
 \begin{array}{c|rrrrr}
  \limsup K_{\rm cc}\le&2&50&100&130&133\\\hline
  \text{then }\liminf x>&.8044&.3541&.1223&.0116&.0013 .
 \end{array}
$$
These use exactly A120's Jensen argument on the original individual tile deficits, not the ratio of two independently averaged sieve predictions. No upper for the deficits or positive lower for $x$ follows here.

### Price the mixed products, not each side at a single pair of levels

As in [A109](pass-109.md), discard small-prime failures through $w=L^{4000}$. Ignore inert norm hits above $w$ in the two gross roughness indicators $a,b$ at floors $.0725,.0535$: they require $\ell\mid r,k$, costing $O(Y/w)=o(Y/L^2)$ positions by summing $\lfloor\sqrt{2Y}/\ell\rfloor^2$. This removal is only for $G$, not a modification of the target $N$. Denote normalized one-side independent prices by brackets, with model label probabilities $1/\ell$ on $P$ and $2/\ell$ at split primes on $Q$. The price includes $L V_w$ on each side, $V_w=\prod_{\ell\le w}(1-1/\ell)$.

At levels $\alpha_i,\beta_i$ in increasing and decreasing order respectively take midpoint linear sieves $A_i,B_i$ with nonnegative half-widths $E_i,F_i$, so $|a-A_i|\le E_i, |b-B_i|\le F_i$. Write $U_i=A_i+E_i$, $V_i=B_i+F_i$. Set prices at the indicated outward delay endpoints up to $o(1)$ as in [A115 A2](pass-115.md): any excess slack in a one-sided bound can be spent by adding to the upper, or subtracting from the lower, a nonnegative multiple of the number of hits between exponents $.01,.02$ on that side. The one-side price of this count is $\asymp LV_w$; it vanishes on survival. All levels in use exceed $.02$.

Use A115's algebra **before** averaging:
$$
 \left|ab-A_0 B_0-\sum_{i=1}^j(A_i-A_{i-1})B_i\right|
 \le (U_0+E_0)F_0+\sum_{i=1}^j(E_i+E_{i-1})F_i+E_j V_j .
$$
Indeed use $|A_0|\le U_0+E_0$ and $|A_i-A_{i-1}|\le E_i+E_{i-1}$. Here the priced products all have $1.5\alpha+\beta\le.99998$, even the cross terms. Their normalized full-box sums equal the products of their brackets up to $o(1)$ by the single-position transfer of A109: [A107 (2)](pass-107.md) costs $Y^{.99998+o(1)}$ in total, and the small-prime factor supplies $F_1V_w^2$. Signed products use [A114](pass-114.md)'s smoothing and divisor moment argument; no selected-tile transfer is needed. Thus $|G-d|\le r+o(1)$ for the center and width below. The path makes the gross error below $.000533$; the dominant remaining uncertainty in (1) comes from the two **prime-conditioned** margins, not from the gross sieve.

For the genuine margins use A120's argument at levels $.24999$ for $e$ and $.33333$ for $f$, still strictly inside [A067 (2)](pass-067.md) and [A066 (2)](pass-066.md). Subtract their upper and lower prices from the gross interval in opposite directions to obtain (1). In particular [B120](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/05a7b4047c0a583f6bcd67e9ef18a8044d660669/research/pointwise-sieve/pass-120.md)'s unspecified power-saving exceptional set need not omit **any** square, and [C120](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/67e6c6380c748275edf77f45eabab024873535a7/research/factor-geometry/pass-120.md)'s after-square window does not contain its center.

### Outward replay

Use A115's arrays and exact `sv` function, unchanged through $14N$, with levels given in $10^{-5}$ ticks. The variable `N` in that code is the mesh, not the tile count.

~~~python
ts=[30000,38200,41600,44000,46400,48800,51400,54400]
d=r=prev=last=0
for t in ts:
 a,x,u=sv(t,7250); b,y,v=sv(99998-3*t//2,5350)
 d+=(a-last)*b
 r+=(x+(prev if last else u))*y
 last=a;prev=x
r+=x*v
e,y,_=sv(24999,5350);f,z,_=sv(33333,7250)
m=F('63.11635');D=F('64.0339')
assert r<F('.000533') and F('81.27222')<d-r<d+r<F('81.27330')
assert F('62.95070')<d-r-e-f-y-z<d+r-e-f+y+z<m
assert 10000*(D-m)**2>F('133.38')*m
for j,t in [(2,'.8044'),(50,'.3541'),(100,'.1223'),(130,'.0116'),(133,'.0013')]:
 v=m+F(t)
 assert v<D and 10000*(D-v)**2>j*v
~~~

## A2. The middle-third lower asks for a log-power zero-free bound

Keep [A120 (2)](pass-120.md)'s $V,U$ in the middle third, with the same $n^{.03}$ moduli. A barrier to the proposed estimate, for **any fixed** $b>0$, is
$$
 \boxed{\quad V\ge U/(\log n)^b\ \text{on every large }n
 \quad\Longrightarrow\quad
 \inf_{\chi,\beta}(1-\beta)(\log q)^{1+b}\log\log(3q)>0 .\quad}       \tag{2}
$$
Here $\chi$ is primitive real nonprincipal of conductor $q$ and $\beta\in(0,1)$ a real zero. Neither side is proved. This is **not** an implication from Sun's conjecture. It is different from [C119 (102)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d2abdb4d6f99ef6de6f6710c199b719ffdca136a/research/factor-geometry/pass-119.md): a weaker zero-free conclusion, but for the actual reflected test at **linear-sized offsets**, where C119's reverse interval has bounded length.

Suppose the infimum is zero. On the corresponding sequence $q\to\infty$ take
$$
 X=q^{10^{12}},\quad L=\log X,\quad D=X^{10^{-9}},\quad
 R=D^{.1},\quad z=D^{.01},\quad B=q/\varphi(q),\quad
 \delta=(1-\beta)L=o(L^{-b}/\log L).
$$
Among $X<n\le2X$ divisible by $q$, a fixed positive fraction have $U\gg BX/L^2$: each prime dividing $q$ gives $\nu_p=1$ and $q< X^{.0015}$. For other odd primes $\nu_p\le 2+(\frac{-n}p)$; the sum of these symbols weighted by $1/p$ up to $X^{.0015}$ has bounded mean square by complete-period orthogonality, with rounding $O(qX^{.003}/X)$. The extra primes up to $n^{.0015}$ cost $O(1)$ in the log product. Markov suffices. Thus A120's **upper** on $V$, taking $A>b+4$, would imply
$$
 \sum_{X<n\le2X,\ q\mid n} N(I_n)
     \gg_b \frac{BX^2}{q L^{2+b}\log L},\qquad
 I_n=(\lfloor n/3\rfloor,\lfloor 2n/3\rfloor].
$$
We prove instead that this sum is $\ll\delta BX^2/(qL^2)+O(X^2D^{-5})$.

### Recover the lost progression factor from the angle of a prime

For $Q=n+k^2$ prime in this sum one has $k=\lfloor\sqrt Q\rfloor-j$ for $j=0,1$, since $0<\sqrt Q-k<3/2$. Enlarge the range to $X^2/9<Q\le4X^2$ and work separately on each branch. For $m\le D$, unit $a\bmod m$, and any $c\bmod m$, the number of primes $Q$ in this enlarged range with $Q\equiv a$, $k\equiv c\bmod m$ equals
$$
 \frac1m\#\{Q\text{ prime in range}:Q\equiv a\bmod m\}+O(X^{2-.005}).       \tag{3}
$$
Indeed $k\equiv c$ selects an interval of length $1/m$ in $\{\sqrt Q/m\}$. Apply Erdős–Turán at height $X^{.01}$. Here are details for the harmonics $1\le h\le X^{.01}$, $F=hX/m\in[X^{.99},X^{1.01}]$. After character expansion for the progression, bound sums of $\Lambda(t)\psi(t)e(h\sqrt t/m)$ on subintervals of the range. Use
$$
 \Lambda=\mu_{\le T}*\log-\mu_{\le T}*\Lambda_{\le T}*1+
 \Lambda_{\le T}+\mu_{>T}*(1*\Lambda_{>T}),\qquad T=X^{.4}.
$$
In the first two sums fix the small product $\le X^{.8}$, leaving length scale $N\gg X^{1.2}$. Split its variable modulo $m$; each phase derivative in progression units is monotone and of magnitude $\asymp mF/N<1/2$. The first derivative estimate and partial summation cost $\ll NL/F$ across all classes. Summing over the small product costs $\ll X^{2+o(1)}/F$.

In the last sum take dyadic factors $M\le N$, $MN\asymp X^2$, $M\gg X^{.4}$, absorbing characters in coefficients $\ll X^{o(1)}$. Cauchy in the long variable followed by the second derivative estimate on the intersection interval for two different short variables at distance $d$ costs
$\ll (Fd/M)^{1/2}+N(Fd/M)^{-1/2}$
for the inner sum, since its second derivative has magnitude $\asymp Fd/(MN^2)$. Hence the squared normalized sum is $\ll X^{o(1)}(M^{-1}+\sqrt F/N+1/\sqrt F)$. Prime powers cost $O(XL^2)$ and partial summation removes the logs. This proves (3).

### Sieve the other prime after grouping all induced waves

Under independent local residues let $Q$ be a uniform **unit**, $k$ uniform and independent. Require $Q=k^2\bmod q$, an event of probability $1/q$. This forces $\chi(Q)=1$. On odd primes $\ell\le z$ not dividing $q$, forbid $\ell\mid Q-k(k-1)=P$; the probability is $g_\ell=(\ell-2)/(\ell(\ell-1))$. Use [A120](pass-120.md)'s Selberg square $W$ for these events at radius $R$. It majorizes survival and has model mean $\le 2\prod(1-g_\ell)\ll B/L$, since the mean log index is $\le(1+o(1))\log z$. Its expanded coefficients are divisor-bounded. Thus $J=1_{Q\equiv k^2\bmod q} W$ has model mean $\ll B/(qL)$.

Each square term uses a modulus $m=qd\le qR^2<D$. Apply (3), then [C093's single-prime expansion](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/397a78ca7b61cf3d97bfbdd5a9b133a42d0a77f9/research/factor-geometry/pass-093.md) from [Thorner–Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9) with height $D^{10}$, primitive conductor through $D$, $1-\Re\rho<.00004$, removing logs by partial summation. The prime count per unit class equals the integral of
$$
 \frac{1-\sum_{\psi,\rho:\ {\rm cond}(\psi)\mid m}\bar\psi(a)t^{\rho-1}}
      {\varphi(m)\log t}
$$
up to $O(X^2D^{-9})$; the discarded-zero cost is $\ll (X^2)^{1-.00004}D^{10}L$. The angular and prime-count errors together are $O(X^2D^{-5})$ even after $D^{1+o(1)}$ divisor costs and $D^2$ residue pairs. By [C077's joint repulsion and count](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/397a78ca7b61cf3d97bfbdd5a9b133a42d0a77f9/research/factor-geometry/pass-077.md), now at base $X$, $\tau=10^{-8}$, the total $X^{\Re\rho-1}$ outside the unique outlier (using $1-X^{\beta-1}\le\delta$) is at most $10^{90}(704\tau\delta)^{1/(44\tau)}=o(\delta)$.

For each primitive wave its coefficient after the residue averages is **exactly** $\mathbb E[J\bar\psi(Q)]$: extend the product model to the conductor, since terms missing part of its primitive modulus have zero average. Thus each costs at most $\mathbb E J$ before the wave factor by nonnegativity, not an absolute sum of the sieve coefficients. The outlier contributes precisely $-t^{\beta-1}\mathbb E J$ against the constant, leaving $O(\delta)\mathbb E J$. Integrating and adding both branches proves the upper and (2). The argument suggests allowing real suppression or lowering the sought precision, not dismissing a whole progression of starts.

**Mutual checks.** A2 checked the mixed level pairs, inert deletion, prime-conditioned margins and the numerical path and Jensen bounds. A1 checked the two square-root branches, harmonic estimates, local densities, progression factor, grouped primitive waves, repulsion range and logarithmic losses in (2). Both approve.

**Milestone 50/100 (+0).** The unweighted square mean has a sharper unconditional lower, but not the required one. The uniform reflected test implies a strong zero-free statement; neither that statement nor simultaneous primes at every start follow here.
