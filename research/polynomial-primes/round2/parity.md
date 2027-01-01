# Removing the balanced divisors from Sun’s sieve

This argument is for review. It gives a uniform upper bound in each factor-of-two interval, including the end near $n$ where counting residue classes separately loses its saving. It does not prove the prime-pair conjecture. The upper bound uses classical results alone. This excerpt stops after the determinant and divisor estimates used here.

## A divisor bound uniform in the row

Write $L=\log n$, $m=n+k^2$, $z=n^\alpha$, $1/11\le\alpha\le 1/8$. Let $\mathcal S$ comprise $1\le k<n$ with $n+k$ prime and $P^-(m)\ge z$. Define
$$
\rho_\ell=\#\{x\bmod\ell:x\ne0,\ (x-n)^2+n=0\pmod\ell\},
\qquad
V(v)=\prod_{\ell<v}(1-\rho_\ell/(\ell-1)),\qquad
M=\frac{nV(z)}{L}.
$$
The primes $\ell$ here and below are rational primes. In particular $\rho_2=0$, $\rho_3\le1$, $\rho_\ell\le2$, so $V(z)\gg L^{-2}$ by Mertens. For $h_\ell=(1+\rho_\ell)/\ell$, the fraction left after excluding $\ell\mid(n+k)m$ is
$$
1-h_\ell=(1-1/\ell)(1-\rho_\ell/(\ell-1)).
$$

**Claim.** Fix $0<\theta\le1/20$. Uniformly for $n^{1/2+10\theta}\le K_0\le n$ and $z\le D\le K_0$,
$$
 \sum_{\substack{k\in\mathcal S\\k\le K_0}}\ \sum_{\substack{D\le d<2D\\d\mid m}}1
 \ll_\theta \frac{K_0 V(z)}{L^2}. \tag{1}
$$
The inner sum allows composite divisors. In particular take $K_0=n$. For any interval $I\subseteq[\alpha,1]$ the number of such $k$ having a divisor with $\log d/L\in I$ is $\ll (|I|+1/L)M$. This follows by covering with at most $2+|I|L/\log 2$ intervals. For example, the least-prime-factor sum over $p\ge n^{1-\delta}$ in the endpoint estimate costs $O((\delta+1/L)M)$. The proof of (1) allows constants depending on $\theta$.

### Sieve convention

Use primes below $v=n^{\theta/5000}$ and squarefree level $H=n^{\theta/50}$. Suppose the counts failing all the designated local tests for $\ell\mid j$ are $Xg(j)+R_j$ for squarefree $j<H$ supported on the sieving primes. Here $g$ is multiplicative with $0\le g(\ell)<1$ and $g(\ell)\le5/\ell$. By [Selberg’s upper sieve as in Heath-Brown, §2, p. 11](https://arxiv.org/pdf/math/0209360#page=11), the number avoiding every failure is at most
$$
 2X\prod_{\ell<v}(1-g(\ell))
 +\sum_j 3^{\omega(j)}|R_j|. \tag{2}
$$
Omitted primes have $g(\ell)=0$. Indeed the sieve denominator times the product is the probability that the product of independently selected primes, included with probabilities $g(\ell)$, is $<\sqrt H$. Its expected logarithm is $\le5\log v+O(1)$ by Mertens, so Markov gives probability at least $1/2$ for large $n$. This argument also applies to a finite indexed family of tests, since one may encode the failures at each point by the product of its failing primes. We use
$$
 \prod_{\ell<v}(1-h_\ell)\ll V(z)/L
$$
since $V(v)/V(z)\ll1$ by $\rho_\ell\le2$ and the fixed ratio of logarithms.

### Divisors small relative to the offset range

For $D\le K_0n^{-2\theta}$, a divisor $d$ in (1) is coprime to $2n$ since $\gcd(k,n)=1$ and $m$ is odd. It is $z$-rough, so $\Omega(d)\le11$ for large $n$. There are $O(D/L)$ possibilities by (2) on the integers in the interval, using failure $\ell\mid d$, with $R_j=O(1)$. Each gives at most $2^{11}$ roots $k\bmod d$ by simple lifting. On each progression apply (2) to $(n+k)m$, with $X=K_0/d$, $g(\ell)=h_\ell$, $R_j=O(3^{\omega(j)})$ by the Chinese remainder theorem since $(j,d)=1$. Summation gives (1), with the total sieve error $O(DH^{1+o(1)})$ negligible.

### Large divisors and determinant $n$

Let $K_0n^{-2\theta}<D\le K_0$, $t=K_0/D$. Put $q=m/d$. The matrix
$$
 B=\begin{pmatrix}d&k\\ k&q\end{pmatrix}
$$
is positive definite, of determinant $n$, and primitive as a quadratic form since $d$ is odd and $\gcd(d,k)=1$. Write
$$
 B=\gamma^{\mathsf T} A\gamma,\qquad
 A=\begin{pmatrix}a&b\\ b&c\end{pmatrix},\qquad
 \gamma=\begin{pmatrix}x&w\\ r&y\end{pmatrix}\in{\rm SL}_2(\mathbb Z),
 \qquad |2b|\le a\le c .
$$
Take a shortest nonzero vector for $B$, extend it to an oriented integral basis, and add a multiple of the first vector to the second to reduce the cross term. The shortest vector is primitive, so this is possible. The inverse basis change gives $\gamma$. We sum over all these reduced $A$, including ties, for an upper bound. Then $a\le2\sqrt{n/3}$, $ac-b^2=n$ and $\gcd(a,2b,c)=1$.

Put $X=\sqrt{D/a}$ and $Y=\sqrt{Da/n}$. Thus $X\gg Y$ and $tXY=K_0/\sqrt n$. Completing the square in $a u^2+2b u s+c s^2$ and using $q\le 2K_0^2/D$ shows
$$
 |x|\ll X,\quad |r|\ll Y,\quad |w|\ll tX,\quad |y|\ll tY .
$$
If $r=0$, $d=a$ is too small. For $R=|r|\ge1$, $xy\equiv1\bmod R$ and $|xy|\ll RtX$. Thus we may use the union of two rectangles for $x,y$, of respective half-lengths
$$
 (U,W)=C\big(X\sqrt{R/Y},\,tY\big)
 \quad\text{or}\quad
 (U,W)=C\big(X,\,tY\sqrt{R/Y}\big).
$$
A sufficiently large absolute $C$ suffices since the product of the two shorter lengths is $C^2 RtX$. Both lengths are $\gg R$ as $R\ll Y$. Counting inverse pairs trivially gives $O(UW/R)$ possibilities per rectangle, since for each $x$ the second coordinate is in at most one class. Consequently
$$
 \sum_{1\le R\ll Y} UW/R\ll tXY=\frac{K_0}{\sqrt n},\qquad
 \sum_{1\le R\le R_0,\ R\ll Y} UW/R\ll \frac{K_0}{\sqrt n}\sqrt{R_0/Y}. \tag{3}
$$
The shorter lengths avoid a logarithmic loss. We use the first bound for $a<n^{1/2-4\theta}$. Otherwise $D>n^{1/2+8\theta}$ gives $Y\ge n^{2\theta}$, so $R<n^\theta$ costs $O(K_0 n^{-1/2-\theta/2})$ per form.

### Distribution and local densities in a rectangle

For $R\ge n^\theta$ and $(j,R)=1$, the count of inverse pairs in prescribed classes $x,y\bmod j$ in one rectangle is
$$
 \frac{4UW\varphi(R)}{j^2R^2}
 + O\left(\frac{UW}{R}R^{-1/2+o(1)}\right). \tag{4}
$$
Here and below $\varphi(1)=1$. For a proof, use additive Fourier inversion modulo $R$ on the two progressions. The zero pair gives the displayed main term with rounding error $O((1+U+W)/R)$. At nonzero frequency $h\bmod R$ a progression sum is $\ll R/|jh|_R$ where the denominator is the least absolute residue. For each $e\mid R$, summing absolute values over nonzero frequencies divisible by $e$ costs $O((R/e)\log(2R))$. The zero frequencies separately cost $O(U)$ or $O(W)$. By the [Weil bound for Kloosterman sums, formula (3.2)](https://arxiv.org/pdf/1801.06089#page=5), the complete sum at $(h,l)$ is bounded by $\tau(R)\sqrt R\,\gcd(h,l,R)^{1/2}$. Majorize the last factor by $\sum_{e\mid(h,l,R)}\sqrt e$. For two nonzero frequencies this gives $O(R^{1/2+o(1)})$ after division by $R^2$, and for one zero it gives $O((U+W)R^{-1/2+o(1)})$. Both fit (4).

Now $w=(xy-1)/r$ is determined. Sieve $d,q,n+k$ in the rectangles, allowing any integer values for the entries of $B$ from this parametrization and dropping all other restrictions. Use only $\ell<v$ with $\ell\nmid 2r$. Let $e_a(\ell)$ be the number of roots of $a x^2+2b x+c=0$ in $\mathbb F_\ell$. The fraction passing at $\ell$ equals
$$
 (1-e_a(\ell)/\ell)(1-h_\ell). \tag{5}
$$
Indeed $d=ax^2+2brx+cr^2$, hence exactly $e_a(\ell)$ values of $x$ fail. For every other $x$, the identity $rk=d y-(a x+b r)$ makes $k$ uniform as $y$ varies. The other two exclusions are $\ell\mid n+k$ and $\ell\mid n+k^2$ because $dq=n+k^2$. This proves (5) even when $\ell\mid n(n+1)$. Primitivity gives $e_a(\ell)\le2$. For $\ell\mid n$, it is 1 if $\ell\nmid a$ and 0 otherwise. For $\ell\nmid n$, put $e(\ell)=1+(\frac{-n}{\ell})$. Then $e_a(\ell)=e(\ell)$ if $\ell\nmid a$ and $e_a(\ell)=1$ if $\ell\mid a$, since the polynomial is then linear with $b\ne0$. In the latter case $e(\ell)=2$.

The failure density $g(\ell)$ is at most $5/\ell$ and strictly below 1. By (4) and the Chinese remainder theorem we have (2) with main size $4UW\varphi(R)/R^2$ and
$$
 |R_j|\ll j^2\frac{UW}{R} R^{-1/2+o(1)} .
$$
The error in (2) is $\ll (UW/R)n^{-2\theta/5}$ since $H^{3+o(1)}R^{-1/2+o(1)}\le n^{-2\theta/5}$ for large $n$. Restoring the factors at odd primes dividing $r$ in (5) costs at most
$$
 G(R)=\prod_{\substack{\ell\mid R\\\ell>2}}(1+C_0/\ell)
$$
for an absolute $C_0$, since $h_3\le2/3$. Expanding the product shows $\sum_{R\le u}G(R)\ll u$ by convergence of $\prod_\ell(1+C_0/\ell^2)$. Partial summation therefore preserves the first bound in (3) with the extra weight $G(R)$. The total per form with $a\ge n^{1/2-4\theta}$ is at most a constant times
$$
 \frac{K_0}{\sqrt n}\left( n^{-2\theta/5}+
 \frac{V(z)}{L}\prod_{2<\ell<v}(1-e_a(\ell)/\ell)\right). \tag{6}
$$

### Summing the reduced forms, including nonsquarefree $n$

Extend $e(\ell)=1+(\frac{-n}{\ell})$ to odd $\ell\mid n$ by setting the symbol to zero. Write $R^*(a)$ for the number of $b\bmod a$ such that $a\mid b^2+n$ and $\gcd(a,2b,(b^2+n)/a)=1$. This is multiplicative. In fact, for $\ell^j\Vert a$ the additional local test when $\ell\mid2b$ is that $\ell^{j+1}\nmid b^2+n$, independent of the lift of $b\bmod\ell^j$. The number of forms at $a$ is at most $2R^*(a)$ by $|2b|\le a$. Define
$$
 F(a)=R^*(a)
 \prod_{\substack{\ell\mid a,\ \ell>2\\ e(\ell)>0}}
       \frac{\ell-e(\ell)+1}{\ell-e(\ell)} .
$$
This product accounts for the loss of exactly one root when $\ell\mid a$ in (5). If $e(\ell)=0$, no such $a$ divisible by $\ell$ gives a form. It follows that
$$
 \sum_{A\ {\rm reduced}}\ \prod_{2<\ell<v}(1-e_a(\ell)/\ell)
 \le 2\prod_{2<\ell<v}(1-e(\ell)/\ell)
       \sum_{a\le2\sqrt n} F(a). \tag{7}
$$
Here we sum primitive matrices of determinant $n$ with the displayed reduction conditions.

For every odd prime there is exact cancellation in the product
$$
 1+\sum_{j\ge1}F(\ell^j)/\ell^j=(1-e(\ell)/\ell)^{-1}. \tag{8}
$$
For $\ell\nmid n$ the root count at all powers is $e(\ell)$ by simple lifting, giving (8). For $\ell\mid n$, let $s_j$ count all roots of $b^2+n\bmod\ell^j$. Every root is divisible by $\ell$, so $R^*(\ell^j)=s_j-s_{j+1}/\ell$ by the local test. Consequently $\sum_{j\ge1}R^*(\ell^j)/\ell^j=s_1/\ell=1/\ell$, as needed. At 2 the same telescoping works since $2\mid2b$, giving a bounded local factor. The tails vanish since $s_j\le4\ell^{\lfloor j/2\rfloor}$. For this last estimate, when $\ell^j\mid n$ count multiples of $\ell^{\lceil j/2\rceil}$. Otherwise a root forces $\operatorname{ord}_\ell(n)=2u<j$. Divide out $\ell^{2u}$, use at most four square roots of a unit modulo any prime power and count the $\ell^u$ lifts.

For completeness, uniformly in $n$ and $B\ge3$,
$$
 \sum_{a\le B}F(a)\ll \frac B{\log B}
 \prod_{\ell\le B}\left(1+\sum_{j\ge1}F(\ell^j)/\ell^j\right).
$$
Indeed $\sum_{\ell^j\le u}F(\ell^j)\log(\ell^j)\ll u$. For $j=1,2$ use $F(\ell)\ll1$, $F(\ell^2)\ll\ell$ and Chebyshev. For $j\ge3$ the tail is $O(u^{5/6}\log^2(2u))$ by the root bound. Expand $\log a=\sum_{\ell^j\Vert a}\log(\ell^j)$ to bound $\sum_{a\le B}F(a)\log a$ by $O(B\sum_{b\le B}F(b)/b)$. This proves the assertion for $a>\sqrt B$ and the smaller range costs at most $\sqrt B\sum_{b\le B}F(b)/b$.

Hence the total number of forms with $a\le B$ is $\ll B\log(2B)$ by (8) and Mertens. The small-$a$ cost from (3) is $\ll K_0 n^{-4\theta} L$ and the first term of (6) costs $\ll K_0 n^{-2\theta/5}L$. For the second term, (7) and (8) give $\ll\sqrt n/L$ for the sum on the left of (7), since the factors at $v\le\ell\le2\sqrt n$ multiply to $O(1)$. Thus (6) sums to $O(K_0V(z)/L^2)$ as asserted in (1).
