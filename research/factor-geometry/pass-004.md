# C004 — Pay genuinely unbalanced fixed rational factor rays

Let $a$ be the least prime divisor of composite $Q=n+k^2$, $b=Q/a$. Keep the actual high-half prime/rough conditions of C001. A fixed pair of positive coprime weights $r,u$ gives $L=ru$, $A=r^2a$, $C=u^2b$, $S=A+C-2Lk>0$, $T=|C-A|$. Indeed $AC=L^2Q$ and hence $A+C\ge2L\sqrt Q>2Lk$. Then
$$T^2=S^2+4LkS-4L^2n,\quad T^2\equiv S^2-4L^2n\bmod 4LS.$$
For fixed $S,T$ and weights there is at most one $k$. If reconstructing the factors, test each orientation of $(2Lk+S\pm T)/2$ for exact divisibility by $r^2,u^2$, original scope, and canonical least-prime-factor status.

As in C003, the number of root classes is
$$O_{r,u}\bigl(2^{\omega(S)} U(\gcd(S,4L^2n))\bigr),$$
where $U$ is the square-divisor root. In detail $\gcd(4LS,S^2-4L^2n)$ divides $4L\gcd(S,4L^2n)$; adjoining the fixed factor $4L$ costs at most $4L$ in $U$ and a fixed divisor factor in $2^\omega$. Each class offers $O_{r,u}(1+\sqrt{n/S})$ representatives, because $0\le T\ll_{r,u}\sqrt{nS}$ for $S\le B\le n$. Expanding over $d^2\mid S,4L^2n$ and using the same explicit harmonic-divisor sums proves
$$\#\{0<S\le B\}\ll_{r,u}(B+\sqrt{nB})\log(2B)(\log\log(4L^2n))^2.$$
In particular $B=\lfloor n/(\log n)^{10}\rfloor$ yields $o(n/\log^3 n)$ for any fixed finite union of such bands. Charge overlaps only once in an exact ledger; summing provides a valid upper without any disjointness assertion.

These are different actual ratio bands, not just exponent polishing at ratio 1. The relation
$$S=(r\sqrt a-u\sqrt b)^2+2L(\sqrt Q-k)$$
places the pair near $b/a=(r/u)^2$. With $r=2,u=1$, the active tuple $(n,k,p,a,b)=(629,420,1049,211,839)$ has plain imbalance $s=210$, but weighted imbalance $S=3$. It is an exact arithmetic illustration of the different centers, not a numerical claim that the asymptotic log cutoff is already large at 629. On the entire construction $n=3m-1,k=2m,a=m+1,b=4m-1$ whenever the listed factors are both prime, plain $s=m$ but weighted $S=3$. This last identity claims no infinitude with both displayed factors prime.

**35/100 (+0).** Can pay fixed shrinking bands around other rational-square factor ratios. No coverage theorem for their complement, and constants cannot be taken uniform as the chosen weights grow from this argument.
