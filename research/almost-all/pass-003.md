# A003: Sharper lower bound for the typical row

**Result.** In both [A001](pass-001.md) and [A002](pass-002.md), we may replace the lower bound $cH/(\log X)^{21/10}$ by
\[
 \gg_A \frac{H}{(\log X)^2\log\log\log X}
\]
outside $O_A(X/(\log X)^A)$ starting integers in $[X,2X)$, for every fixed $A>0$. As usual the implied constants can also depend on $\eta$ when $H=\lfloor X^\eta\rfloor$ in A002. This does not claim a stronger exception bound or control any named row.

## Centered local-factor tail

Write $z$ for the model cutoff in either pass (take exactly the primes included there), and $C_z(n)$ for its truncated singular product. For each prime $p$, the mean of $\nu_n(p)$ over $n\bmod p$ is $2-2/p$: counting pairs $(k,n)$ gives two possible roots in the $n$ variable except at the two values $k^2=k$, where the two roots coincide. Thus the periodic variable
\[
 u_p(n)=\frac{2-\nu_n(p)-2/p}{p}
\]
has mean zero and $|u_p(n)|\le 4/p$. For $p\ge5$,
$\log((1-\nu_n(p)/p)/(1-1/p)^2)=(2-\nu_n(p))/p+O(1/p^2)$ uniformly. For any cutoff $Y\ge5$ with $Y<z$ (include all primes $p\le Y$ in the finite initial product), define $S(n)=\sum_{Y<p\le z}u_p(n)$ using the same convention at $z$ as the model. Then
\[
 \log C_z(n)=\log C_Y(n)+S(n)+O(1/Y).
\]
Indeed the deterministic centering term is $\sum_{p>Y}2/p^2=O(1/Y)$.

Let $r=\lceil(A+2)\log\log X\rceil$ and let $Y=C r$ with $C$ a sufficiently large absolute constant. Consider independent uniform residue variables $U_p\bmod p$, and $S_*=\sum_{Y<p\le z}u_p(U_p)$. For $|t|\le Y/4$, Taylor's inequality on $[-1,1]$ and centering give
$\mathbb E e^{t u_p(U_p)}\le 1+C_0 t^2/p^2$ for an absolute $C_0$, hence
\[
 \mathbb E e^{t S_*}\le\exp(C_1 t^2/Y).
\]
Taking $t=K r$ for a fixed large absolute $K$, choose $C$ so that $4K\le C$ and $C_1K^2/C\le1$. Since $\cosh(tx)\ge (tx)^{2r}/(2r)!$,
\[
 \mathbb E|S_*|^{2r}
 \le (2r)!\,t^{-2r}\exp(C_1t^2/Y)
 \le (2/K)^{2r}e^{r}\le e^{-2r}
\]
after enlarging $K$ if necessary.

## Transfer the moment to actual rows

Expanding the $2r$th power, an ordered tuple of primes has product of distinct members $d\le z^{2r}$. For complete periods in $n\bmod d$, CRT gives exactly the reference expectation with repetitions coupled to the same residue. On $X$ consecutive starting integers, the discrepancy from the incomplete period is at most $2d/X$ times the supremum of the summand. Summing over all tuples,
\[
 \left|X^{-1}\sum_{X\le n<2X} S(n)^{2r}-\mathbb E S_*^{2r}\right|
 \le \frac{2z^{2r}}X\left(\sum_{Y<p\le z}4/p\right)^{2r}
 =X^{-1+o(1)}.
\]
The last equality is an upper estimate in order notation: $\log z=O((\log X)^{1/10})$, $r=O_A(\log\log X)$, and even the harmonic bound for the prime sum suffices. Thus by Markov, $|S(n)|>1$ on at most $O_A(X/(\log X)^A)$ rows. A001's local product argument gives the deterministic $C_Y(n)\gg1/\log Y$ for every row. Therefore
\[
 C_z(n)\gg \frac{1}{\log Y}\asymp_A \frac{1}{\log\log\log X}
\]
outside that many rows.

Use the already proved averaged $L^1$ estimate (A001 or A002) with log power $A+2$, and compare the weighted count divided by $H$ to $C_z(n)$ at tolerance half of the lower bound. Markov discards at most $O_A(X/(\log X)^A)$ additional rows. Every individual witness contributes at most $O((\log X)^2)$, proving the claimed actual count.

**Limit.** This refines the quantified abundance of witnesses for typical starting integers. The high-moment calculation is for the local product, not directly for prime row errors on specific exceptions; the latter still use the $L^1$ transfer. It gives no effective threshold for the full claim.
