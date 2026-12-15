# C030: An all-kernel conditional debit and growing grids of genuine cofactor shifts

**55/100 (+0), jointly checked.** C1 uses a splitting bound from the pointwise-sieve worktree with C029's actual determinant volume. C2 extracts growing configurations of simultaneous primality conditions from the real semiprime population. No occurrence of the hypotheses is asserted.

Use [C029](pass-029.md) and [C027](pass-027.md): $n=mr_0^2$, $m$ squarefree, $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $P$ the count with $Q$ also prime, $X'$ the count before sieving $Q$, $A=n^{.08}$, $V(C)=\prod_{\ell<C}(1-f_\ell)$ using reduced-root fractions and $W_A=X'V(A)$. Write $\mathcal H_K$ for $\lambda_n=L\log n/M(n)\le K/(1+K)$ or a real zero $\beta_\chi<1$ of the associated quadratic $L$-function with $(1-\beta_\chi)\log n\le K$. All assertions using this hypothesis are conditional.

## C1: all kernels, a larger explicit parameter

For every sufficiently large $n$ satisfying $\mathcal H_{.00002}$, with **no kernel-size restriction**, we have $P>.03W_a$, where $a=.05$, $W_a=X'V(n^a)$. Set $K=.00002$. Take C027's subsequence with $\lambda\le K$; $\lambda=0$ is already covered by [C020](pass-020.md). Write $E(s,t)=\int_s^t h(v)\,dv/v$. Use [B029](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/306eafed76defec168e483bac04b6ff6be9fe137/research/pointwise-sieve/pass-029.md)'s Poisson inequality with $j=5,2,1$ respectively to get
$$E(a,.125)<.289,\quad E(.125,.25)<.005,\quad E(.25,1)\le K.$$
In particular $E(a,1)<.295$.

Start with [B025](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/306eafed76defec168e483bac04b6ff6be9fe137/research/pointwise-sieve/pass-025.md)'s $.99717 W_D$ squarefree unmarked lower. To debit prime marks use its prime square with that roughness floor through $n^a$, then with floor $n^a$ up to $n^{.25}$. Against the marked $f_\ell$ in units of the respective floor scale, multipliers through $.05,.125,.25$ are $<1.046,1.28,4.16$ on the three successive bands. To check use $p_i=1$ for $i\le0$, then $p_i=\min(p_{i-1},(2/i)\sum_{j=1}^{120}p_{i-j})$ (discard B025's extra grid cap), $1/(1-p_i)$ at $i=\lfloor120(.499-v)/(2b)\rfloor$ with endpoint $v$ and floor exponent $b=1.3/28,a,a$ respectively. Hence the squarefree $n^a$-rough count in units $W_a$ has liminf $\ge e^t(.99717-1.046t)>.975$ with $t=E(1.3/28,a)<.149$ by Mertens. Marks from $a$ to $.25$ cost $<.289(1.28)+.005(4.16)<.391$.

**A uniform normalizer.** For a square of radius $n^x$, $0<x<a$, reserve the integer-prime $1/\ell$ component for the harmonic inner sum as in [C028](pass-028.md). Include $j=1$ auxiliary product with inclusion probabilities $f_\ell$ (integer marker) or $j=2$ products with $f_\ell,r_\ell/\ell$ (C029 determinant), all below $n^a$. Primes beyond the radius do not change the square. The normalizer times the corresponding survival $V(n^a)$ or $V(n^a)D_{n^a}$, divided by $\log n$, has liminf at least
$$F_j(x)=\frac{(.56145/a)^{2j}x^{2j+1}}{(2j+1)!}.$$
Indeed its lower bound is the expected positive part of $x$ minus the combined log-base-$n$ product, up to $o(1)$. Each product is dominated in the limit by two independent canonical $1/\ell$ products through the same cutoff: the discrepancy in expected log under monotone coupling with their union is $O(1/\log n)$ on the excess side by $f_\ell\le2/(\ell-1)$ and $r_\ell\le2$. Each canonical log has limiting density $e^{-\gamma}/a>.56145/a$ on $[0,a]$ by [B019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/306eafed76defec168e483bac04b6ff6be9fe137/research/pointwise-sieve/pass-019.md)'s harmonic sum and Mertens. Integrating over the simplex gives $F_j$.

For $.25\le u\le.968$ use B019's integer marker with $x=.01595$, so grouped exponents are $\le .9999$ and marks exceed the radius. The debit is $\le K/F_1(x)<.235$. Finally in C029 use $x=.029$ on the strip $U\ge n^{.968}$, $H\ge n^{.2335}$ for $A_{\rm form}\ge n^{.499}$, $4x=.116<.2335/2$. Apply $F_2$ in place of $x-Kx^2$, $D_{n^a}$ in place of $D_R$ and $W_a$ for normalization. All C029 local corrections and the form count hold unchanged; the Euler tail from $n^a$ to $n$ now costs at most $\exp(E(a,1))+o(1)$ by the all-kernel profile. This strip therefore costs $\le.032 K e^{.295}/F_2(.029)<.317$. Subtracting $.391+.235+.317$ from $.975$ proves the claim. No occurrence is assumed.

## C2: a growing grid of exact prime shifts, including the short gap

Use [C029](pass-029.md)'s $S_{.5}$ and $G$ as sets or counts by context, with $R=1.4\log n/V(A)$. Put
$$
 t=\left\lfloor\log_2\frac{\log n}{(\log\log n)^2}\right\rfloor,\quad
 B_0=\lceil(\log n)^{20}\rceil,\quad L_i=B_0^{2^{i-1}}\quad(1\le i\le t).
$$
Every assertion in the next two bullets holds **pointwise without a kernel restriction**. The exceptions are absolute on the $W_A$ scale, not a relative assertion on tiny sets.

* All but $o(W_A)$ rows of $S_{.5}$ start a proper binary grid of $2^t$ rows there, with the same smaller prime $d$. More generally this holds for **any** selected subset, with the whole grid in it. The shifts from the anchor $k$ are $hd$ for $h=\sum_{i=1}^t\epsilon_i r_i$, $\epsilon_i\in\{0,1\}$, with even integers $0<r_i\le L_i$. Proper means all the subset sums are distinct; in particular the number of rows is $>\log n/(2(\log\log n)^2)$.
* All but $o(W_A)$ rows of $G$ have such a grid **of short-gap starts** with one common even lag $0<r_0\le R$. The grid together with its $r_0$ translate in the $h$ coordinate is proper, with $2^{t+1}$ total rows in $S_{.5}$.

Indeed $\log L_t=O(\log n/\log\log n)$, and the rows with $d>n/L_t^2$ cost $o(W_A)$ by [C017](pass-017.md) since only $o(\log n)$ dyadic boxes are involved and $W\ll W_A$. In the second version choose one witnessing short lag per anchor. At stage $i$, color surviving anchors by their already chosen step list, including that lag when used. There are at most
$$
 (1+R)\prod_{j<i}L_j=(1+R)L_i/B_0
$$
colors. In each root class modulo $d$, partition the high half into blocks of $L_i$ consecutive class positions. For fixed color in a block, any later anchor of that color extends the old grid of an earlier anchor by appending the difference of their class indices, unless the difference belongs to the old subset-sum difference set. Its size is at most $4^i$, even including the short lag. Thus at most $4^i+1$ anchors per color in that block fail; choose one such valid extension for each successful anchor using the pre-stage list. All steps are even by parity of the linear primes and oddness of $d$.

The number of blocks before colors is $O(n/L_i)$, since each remaining prime $d$ has at most two root classes, $n/d\ge L_i$, and $\sum_{n^{.5}<d\le n,\ d\ {\rm prime}}1/d=O(1)$. By Mertens and $f_\ell\le 2/(\ell-1)$ away from $2,3$, $V(A)\gg 1/\log^2n$, so $R\ll\log^3 n$ and $W_A\gg n/\log^3 n$. The combined failures cost
$$O(nt4^t(1+R)/B_0)=o(W_A),$$
proving the grid claims.

This is a simultaneous **cofactor** constraint. With $m_k=Q/d$ each grid vertex requires both
$$p+hd,\qquad m_k+2hk+h^2d$$
prime, not just rough. For every prime $\ell\le t$ the subset sums of the $t$ ordinary steps must consequently avoid $1+(\ell-1)f_\ell$ residues modulo $\ell$: one forbidden by the linear prime, the others by $Q(k+hd)$ on the remaining classes. Here $d$ is a unit and all asserted primes exceed $\ell$. Adding any nonzero step modulo $\ell$ increases the subset-sum set by at least 1, since a proper nonempty subset cannot be invariant under such a translation. Therefore $\ell$ divides at least $t-\ell+2+(\ell-1)f_\ell$ ordinary steps. In particular $\log\prod_{i=1}^t r_i\ge(1/2+o(1))t^2$ by the prime number theorem, since $\sum_{\ell\le t}(t-\ell)\log\ell=\int_2^t\theta(s)\,ds$ for $\theta(s)=\sum_{\ell\le s}\log\ell$.

Write $C_t$ and $C_t^{\rm short}$ for the numbers of **distinct starting rows** admitting the first and second grids respectively, the first on all of $S_{.5}$. Under C029's small-kernel $\mathcal H_1$ hypotheses the margins of at least $.20223$ and $.01078$ in that proof before the $o(W_A)$ deletions give
$$
 P+C_t>.202W_A,\qquad P+C_t^{\rm short}>.010W_A .
$$
The second grid is a stricter requirement but comes with a smaller lower bound. A saving on either grid count would have to beat its own threshold. No rarity of these actual simultaneous configurations is proved here.