# A014: Simultaneous prime pairs across a band of windows and legal classes

**Result.** Let $L=\log X$ and take the effective positive exponent $b$ of [A011](pass-011.md) with $6b<\min(.05,.08,c_s)$ as there. Fix $0<\delta<b$, $u=L^\delta$, $N=\lceil\sqrt X e^u\rceil$. Outside $O_\delta(X e^{-L^b})$ starting integers $X\le n<2X$, the following holds **simultaneously**:

* For every integer interval $I=(a,a+h]\subset(0,N]$ with $h\ge\sqrt X e^{-u}$, and
* for every $1\le m\le e^u$ and every legal residue $r\bmod m$, meaning $\gcd((n+r)(n+r^2),m)=1$,

there are at least
\[
 \frac{h}{\ell_n(m)}\exp(-4L^{3b})
\]
offsets $k\in I$ with $k\equiv r\bmod m$ and **both** $n+k$ and $n+k^2$ prime. Here $\ell_n(m)$ is the number of legal residues, as in [A012](pass-012.md). All offsets are $\le n$ for large $X$. In particular, after seeing any non-exceptional row one may freely choose the interval, modulus and legal residue within these ranges. This strengthens the shape of the almost-all result, not the range of individually guaranteed starting integers.

## A2: A common quadratic transfer for the whole band

Use $T=4N^2$, $z=\exp((\log T)^{1/10})$, and the weights, local product and possible exceptional character $\chi_*$ with conductor $q$ and real zero $\beta$ from A011, at this new $T$. Here $\log T=L+O(u)$ and all arguments lie in $[T]$. Write $Q_k=n+k^2$.

Subdivide $(0,N]$ from 0 into consecutive complete blocks $J=(a_0,a_0+B]$ of integer length $B=\lfloor\sqrt X e^{-2u}\rfloor$, leaving at most one incomplete block. Initially fix one complete block and one pair $(m,r)$, independent of $n$. Use the model $P=\Psi$ in the absence of a zero or when $q>\exp(L^{3b})$; otherwise put $P(t)=\Psi(t)(1-t^{\beta-1}\chi_*(t))$. Define the actual and modeled rows by
\[
 A(n)=\frac1B\sum_{\substack{k\in J\\ k\equiv r\ (m)}}\Theta(n+k)\Theta(Q_k),
 \qquad
 M(n)=\frac1B\sum_{\substack{k\in J\\ k\equiv r\ (m)}}\Theta(n+k)P(Q_k).
\]
The normalization by $B$ rather than the number in the class will matter.

In [MTW v3, Proposition 3.1](https://arxiv.org/pdf/2405.12190v3#page=6) use scale $N$, support constant 4, unchanged polynomials $k,k^2$, and auxiliary offset weight $1_{k\in J}1_{k\equiv r\ (m)}$. Use the sign of the row discrepancy for $\Lambda-P$ on the quadratic entry, restricted to the starting shell, exactly as in [A001](pass-001.md). This avoids translating $k$ into a polynomial with a large linear coefficient. The resulting mean over $n$ satisfies
\[
 \frac1X\sum_n |A(n)-M(n)|
 \ll L^2\frac{N^3}{XB}
   \left(N^{-1}+\|\Lambda-P\|_{U^s[T]}\right)^{1/K}
      +O(X^{-1/2}\exp(O(u))L^3).\tag{1}
\]
The fixed $s,K$ and interval-norm comparison are as in A001. The final term accounts for quadratic proper powers: for each fixed $k$ count $O(\sqrt T\log T)$ of them, ignoring the residue restriction. The key loss is $N^3/(XB)\ll e^{5u}$. By [Leng, Theorem 7](https://arxiv.org/pdf/2312.10772v5#page=32) and, when dropping the exceptional term, [Tao–Teräväinen, Theorem 2.5 (2.9)](https://arxiv.org/pdf/2107.02158#page=9) as in A011, the mean in (1) is $\ll\exp(-L^{2b})$ in the plain branch and $\ll\exp(-L^{5b})$ in the retained branch. The strict inequalities on $b,\delta$ absorb the new losses.

## A1: Shifted linear estimates and overlapping conductors

For $D=\exp(L^{1/5})$ let $E^*(y,B;d)$ denote the corrected linear-prime discrepancy of A011 with interval $(y,y+B]$, at the common level $z$. Uniformly for fixed block start $a_0$,
\[
 \frac1{XB}\sum_{X\le n<2X}\sum_{d\le D}2^{\omega(d)} E^*(n+a_0,B;d)
 \ll \exp(-L^{.08}).\tag{2}
\]
Here is the parameter check for repeating A011: the $y$-integration stays in $[X,3X]$, with both endpoints $\le4X$. In the dyadic zero block $U$ write $v=\max(1,UB/X)$. Then $2D^2U\le X^{.51}v$ because $X/B\ll\sqrt X e^{2u}$. The low-real-part bound is $O(D^2L/B)\ll X^{-.48}$ after normalization, and the high-real-part power $v^{3(1-\sigma)-2}$ stays decreasing. The prime-power count per exponent is $O(1+B/\sqrt X)$; the integer-interval conversion, Page identification and set-aside cost are unchanged. This proves (2) for each block; no maximum over shifts has been inserted in the spectral estimate.

Consider only rows where $r$ is legal. Use adjacent truncations of order around $L^{.05}$ as in A011. Without the exceptional term impose $r\bmod m$ and sieve only the primes not dividing $m$. The main term for $M$ is $C_z(n)/\ell_n(m)$ as in A012. If discarding a large conductor with $q\mid me$ on a squarefree sieve modulus $e$ coprime to $m$, we must have
\[
 q'=q/\gcd(q,m)\mid e,\qquad q'\ge q e^{-u}.
\]
Thus the discarded correction costs at most $L^{O(1)}/(\varphi(m)\sqrt{q'})$ by the sum over multiples in [A009](pass-009.md), negligible even before averaging. The Bonferroni tail, (2) and (1) give
\[
 \frac1X\sum_{n:\,r\ {\rm legal}}
  \left|A(n)-\frac{C_z(n)}{\ell_n(m)}\right|
  \ll \exp(-L^{2b})\tag{3}
\]
in this branch.

For $q\le\exp(L^{3b})$, set $w=\operatorname{lcm}(m,q)$. On legal residues the quadratic correction is at least $\lambda_n=1-n^{\beta-1}$ since $Q_k\ge n$. First minorize by this factor, then impose separately the legal lifts of $r$ modulo $w$, sieving only outside $w$. All factors of $w$ are below $z$; omitting the illegal lifts costs nothing since one of the two weights is then zero. Each legal $r$ has exactly $\ell_n(w)/\ell_n(m)$ legal lifts by prime-power counting and CRT, even if $(m,q)>1$. For each lift $s$ the linear correction in (2) is constant on every associated class:
\[
 1-\chi_*(n+s)\frac1B\int_{n+a_0}^{n+a_0+B}t^{\beta-1}dt\ \ge\ \lambda_n .
\]
It is nonnegative and at most 2, so it multiplies the entire main term of the linear sieve for that lift, including the adjacent truncations. Every $we\le\exp(O(L^{.15}))<D$, and summing the errors of (2) costs at most $w L^{O(1)}$ times its bound. The deterministic tail $\exp(-c L^{.05}\log L)$ absorbs that multiplicity too. Consequently
\[
 \frac1X\sum_{n:\,r\ {\rm legal}}
   \left(\lambda_n^2\frac{C_z(n)}{\ell_n(m)}-A(n)\right)_+
 \ll \exp(-L^{5b}).\tag{4}
\]
No uniform relative freezing of $Q_k^{\beta-1}$ over the longer interval was assumed.

## Joint checks: one exceptional set and the remaining gap

By A001 and A011, $C_z(n)\gg L^{-.1}$ and $\lambda_n\ge\exp(-L^{3b})$ in the retained case. Apply Markov to (3) or (4) at half the respective lower floor, using $\ell_n(m)\le e^u$. The fraction of bad rows for each fixed block and class is $\ll\exp(-\tfrac12 L^{2b})$ or smaller. There are $O(e^{3u})$ complete blocks and $O(e^{2u})$ choices of $(m,r)$. A union bound gives the stated exceptional set. Each interval in the result contains complete blocks of total length at least $h-2B=(1-o(1))h$ or more. Sum the good lower bounds over these blocks and divide by $O(L^2)$ to remove the log weights. The spare factor in $\exp(-4L^{3b})$ absorbs constants and log powers. In the plain branch the same calculation even gives $\gg h/(\ell_n(m)L^{21/10})$.

Taking $N=X^{1/2+\eta}$ for a fixed $\eta>0$ even with $B=N$ would cost $N^2/X=X^{2\eta}$ in (1); the cited stretched estimates alone do not pay it. Thus these windows do not reach the power-longer range of A012, and [A013](pass-013.md) still warns against upgrading an averaged transfer to an individual row.

**Milestone: 50/100 (+0).** More simultaneous genuine witnesses for almost all starting integers; no finite or pointwise reduction.
