# C020: Exactly when the sparse split-prime route applies in the limit

**55/100 (+0).** C2 narrows the test to a single band by a restricted log convolution and gives the class-number obstruction; C1 relates a weighted split moment to the zero, including its scale, and checks the Euler normalization. Jointly checked. This clarifies a **conditional** regime, not a proof on general inputs.

Use [C019](pass-019.md) throughout: $n=mr_0^2$ with $m$ squarefree, $\chi$ the primitive quadratic character of fundamental discriminant $-q$ attached to $\mathbb Q(\sqrt{-m})$, $q\le4n$. Put $a=1*\chi\ge0$, $M(x)=\sum_{r\le x}a(r)/r$, $M=M(n)$, $L=L(1,\chi)>0$. Use the B015 high half and its $X',z,V$, $D=z^{1.3}$, $W=X'V(z)$, $P$ actual prime-pair count, $f_\ell$ reduced-root fraction. Write
$$R=\frac{L\log n}{M},\quad L_z=\prod_{\ell<z}(1-\chi(\ell)/\ell)^{-1},\quad H_*=\sum_{\ell\le n}f_\ell\frac{\log\ell}{\log n},\quad E(s,t)=\sum_{n^s<\ell\le n^t}f_\ell.$$
Here and below $\ell$ denotes a prime. On any sequence $n\to\infty$, the following are equivalent:

* $E=\sum_{D<\ell\le n} f_\ell\to0$.
* $E(s,t)\to0$ for **one** fixed $0<s<t\le1$ with $t>s+1/2$; for instance $(s,t)=(.49,1)$ suffices. It then holds for every fixed $0<s<t\le1$.
* $H_*\to0$.
* $R\to0$, equivalently $L/L_z\to0$.
* There exist real zeros $\beta<1$ of the respective $L(s,\chi)$ with $\lambda=(1-\beta)\log n\to0$; then $\lambda\sim R$.

Each implies **$P\sim W$** by C019. No converse from prime abundance to these conditions is asserted. In particular there is no assumption that this regime occurs infinitely often.

## C1: the weighted test and the real-zero scale

For fixed $u>1/2$, C019's hyperbola estimate and partial summation give uniformly for $n^u\le x\le y$
$$
 M(y)-M(x)=L\log(y/x)+O_u(n^{-\delta_u})
$$
for any $0<\delta_u<(u-1/2)/2$, since the error is $\ll \sqrt{K/x}$ with $K\ll \sqrt n\log n$. The exact convolution
$$a(r)\log r=\sum_{v w=r}a(v)(1+\chi(w))\Lambda(w)$$
follows by differentiating $\zeta(s)L(s,\chi)$ on its half-plane of absolute convergence or directly on prime powers. Every term is nonnegative. The moment
$$
 \sum_{\ell\le n}\frac{(1+\chi(\ell))\log\ell}{\ell\log n}
 =H_*+O(\log\log n/\log n)
$$
uses $f_\ell=(1+\chi(\ell))/(\ell-1)$ off the primes dividing $2n(n+1)$. For those primes split at $\log n$: below it apply Mertens, above it use $\sum_{\ell\mid 2n(n+1)}\log\ell\ll\log n$. The denominator change and the higher prime powers in the convolution each cost $O(1/\log n)$ on this normalized scale.

Sum the convolution with weight $1/(r\log n)$ up to $n$. The left side is at least $.51(M-M(n^{.51}))$ and the right side is at most $M(H_*+O(\log\log n/\log n))$. Hence $R\ll H_*+\log\log n/\log n$.

For $0<v\le1$ the continuation in C019, now at cutoff $n$ and $\sigma=1-v/\log n$, gives uniformly
$$
 \zeta(\sigma)L(\sigma,\chi)
 =\sum_{r\le n}a(r)r^{-\sigma}-e^v R M/v+O(n^{-.24}).
$$
The sum lies in $[M,e^v M]$. For $R\le.1$ choose $v=2R$: the right side is at least $M(1-e^{2R}/2)+O(n^{-.24})>0$. Since $\zeta(\sigma)<0$ on $0<\sigma<1$ by the alternating series, and $L>0$, a real zero lies in $(\sigma,1)$. Conversely at any such zero with $0<\lambda\le1$ we have
$$\lambda e^{-\lambda}(1-O(n^{-.24}))\le R\le\lambda(1+O(n^{-.24})).$$
This proves the scale assertion. C019 shows that $\lambda\to0$ forces sparsity above every fixed positive exponent. This gives $H_*\to0$ by splitting at $n^\epsilon$ and using $f_\ell\le2/(\ell-1)$ with Mertens below that cutoff, then letting $\epsilon\downarrow0$. It also gives $E\to0$ and all the stated band limits.

## C2: one fixed band suffices, without assuming a zero

Fix $t>s+1/2$ as above, set $c=(t+s+1/2)/2$, so $s+1/2<c<t$ and $2s<c$. Sum the same nonnegative convolution with weight $1/(r\log n)$ only for $n^c<r\le n^t$. The left side is at least
$$ c(t-c)L\log n-O(n^{-\delta}).$$
For each prime power $w\le n^s$, the inner harmonic sum is
$$M(n^t/w)-M(n^c/w)=(t-c)L\log n+O(n^{-\delta}),$$
uniformly since $c-s>1/2$. The total normalized coefficient of these powers is at most
$$\sum_{w\le n^s}\frac{2\Lambda(w)}{w\log n}\le2s+O(1/\log n).$$
Larger prime powers have inner sum at most $M$; the total coefficient of their prime terms is $\le E(s,t)+O(n^{-\delta})$ by the same local comparison, now above $n^s$. Higher powers $w=\ell^j>n^s$, $j\ge2$, contribute coefficient $O(n^{-s/3})$, since $\sum_{\ell,j\ge2}\log\ell/\ell^{2j/3}<\infty$ (the sum over $\ell$ is over primes). We may reduce $\delta=\delta(s,t)>0$ throughout. Subtracting and using $(c-2s)(t-c)>0$ gives
$$R\ll_{s,t} E(s,t)+n^{-\delta}.$$
In particular $E\to0$ implies $R\to0$, since $D<n^{.49}$. For a two-sided check, C019's product amplification at $X=n^{.51}$ gives
$$E(s,t)^j\ll_{s,t,j} R+n^{-.004}\quad (j>.51/s,\ j\ \text{integral}).$$
Indeed in the amplification use $M$ itself, bounding the products above by $n^{1+j}$ and below strictly by $n^{.51}$. Thus for $(.49,1)$ the reverse inequality only needs $j=2$.

## C2 and C1: Euler normalization and obstruction to a counterexample

For $x=n$ or $n^{.51}$,
$$ M(x)\asymp (\log n)L_z.$$
For the upper bound enlarge the series to all products of prime powers with primes $\le n$. Its Euler product is
$$\prod_{\ell\le n}(1-1/\ell)^{-1}(1-\chi(\ell)/\ell)^{-1}\asymp(\log n)L_z$$
by Mertens (the tail from $z$ to $n$ has bounded ratio both ways). For the lower bound restrict to products with primes $<z$, weighting every positive integer supported there proportionally to $a(r)/r$. Their expected $\log r$ is
$$\sum_{\ell<z,j\ge1}\frac{(1+\chi(\ell)^j)\log\ell}{\ell^j}\le 2\log z+O(1)$$
by logarithmic differentiation. Markov's inequality leaves a fixed positive fraction at $r\le x$ even for $x=n^{.51}$. This proves the comparison.

Consequently a sufficiently large input with $P=0$ must have $R\gg1$ and hence
$$
 h(-q)\gg\sqrt q\, L_z\gg \sqrt q/\log n .
$$
Here $h(-q)$ is the imaginary quadratic field class number: [Dirichlet's class-number formula, Theorem 3.1](https://ac.inf.elte.hu/Vol_041_2013/295_41.pdf#page=7) gives $L=2\pi h(-q)/(w\sqrt q)$ with $w\in\{2,4,6\}$, and $L_z\ge\prod_{\ell<z}(1+1/\ell)^{-1}\gg1/\log n$. The same necessity holds if $P\le W/2$, by the sequence criterion. No explicit crossover is claimed. A failed high-half count need not be a counterexample to the original all-offset problem.

**Council boundary.** Sparse splitting now has an exact limitation: exploiting it in the vanishing regime requires the input's own near-one real zeros. Nothing above rules out failure in the complementary range of ordinary splitting or gives a uniform signed lower bound there. Stop at C020.