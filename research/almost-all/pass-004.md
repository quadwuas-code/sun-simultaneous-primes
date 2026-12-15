# A004: Matching thin rows in a legal residue class

**Result.** Fix $A>0$ and either witness window $H$ from [A001](pass-001.md) or [A002](pass-002.md). For all sufficiently large $X$, at least $\gg_A X/(\log X)^{A/2}$ integers $X\le n<2X$ have
\[
 \#\{1\le k\le H:\ n+k,\ n+k^2\text{ both prime}\}
 \ll_A \frac{H}{(\log X)^2\log\log\log X}.
\]
In conjunction with [A003](pass-003.md), the order of the guaranteed lower bound cannot be uniformly improved by an unbounded factor while keeping an exceptional set of size $O_A(X/(\log X)^A)$ for the same $H$. These legal thin rows are not zero-witness rows.

## Force the small-prime factors near their smallest possible values

Set $y=c_A\log\log X$ for a fixed sufficiently small $c_A>0$, $P=\prod_{5\le p\le y}p$, and let $\mathcal P$ consist of the integers $n\in[X,2X)$ with $n\equiv-4\bmod P$. Choose $c_A$ so that $P\le(\log X)^{A/2}$ for all sufficiently large $X$; the prime number theorem or just Chebyshev's bound $\sum_{p\le y}\log p=O(y)$ suffices. Then $\#\mathcal P=X/P+O(1)\gg X/(\log X)^{A/2}$.

For each $5\le p\le y$, the two quadratic roots $k=2,-2$ and the linear root $k=4$ are all distinct modulo $p$. Thus $\nu_n(p)=3$ at every such prime. Each local factor approximates $1-1/p$ up to a multiplicative $1+O(1/p^2)$ uniformly; the factors at 2 and 3 are bounded between absolute positive constants. Mertens consequently gives $C_y(n)\asymp1/\log y$ on $\mathcal P$. This progression forces no genuine local obstruction; at each prime at least one $k$ survives.

## Keep the remaining local factors bounded on most of this progression

Use the same centered $u_p$ as A003 at primes $p>y$. Write $S(n)=\sum_{y<p\le z}u_p(n)$ with the model's cutoff convention. In the progression being sampled, such primes do not divide $P$. The complete-period averages of the individual $u_p$ and of $u_pu_q$ for $p\ne q$ are zero, the latter by CRT; the sample length in the progression is $L=\#\mathcal P$ with step $P$. The diagonal contributes $O(\sum_{p>y}1/p^2)=O(1/y)$. For distinct primes a partial period contributes $O((pq/L)/(pq))=O(1/L)$ per ordered pair because the summand has supremum $O(1/(pq))$. Hence
\[
 L^{-1}\sum_{n\in\mathcal P}|S(n)|^2\ll 1/y+z^2/L=o(1).
\]
Outside $o(L)$ of these rows, $|S(n)|\le1$. As in A003,
$\log(C_z(n)/C_y(n))=S(n)+O(1/y)$, so $C_z(n)\asymp1/\log y$ on this surviving portion of the progression.

## Transfer the upper bound to genuine pairs

Use the weighted row estimate of A001/A002 with $B=A+2$ and Markov at tolerance $1/\log y$. There are at most $O_{\eta,A}(X(\log y)/(\log X)^{A+2})=o(L)$ rows globally where the deviation exceeds that tolerance. On the remaining $L(1-o(1))$ progression rows the weighted sum divided by $H$ is $O(1/\log y)$. Each true pair contributes at least $(\log X)^2$, since both primes are at least $X$, giving the assertion.

The cardinality exceeds any fixed multiple of $X/(\log X)^A$ as $X$ grows, so this is a genuine sharpness obstruction to improving the *order of the almost-all lower bound at that exception budget*. By A003, all but $O_A(X/(\log X)^A)$ of these thin rows also have comparably many witnesses. The argument does not obstruct positivity for all rows and does not apply to a longer offset window than the selected $H$.
