# C006 — Uniform control of large square divisors by a short Pell interval

On the actual high-half window $n/2<k\le n$, $p=n+k$ prime, let $Q=n+k^2$. The following estimate does not even need the Y=13 gate. Let $E_n(D)$ count offsets for which some **integer** $d\ge D$, not necessarily prime, has $d^2\mid Q$. For $2\le D\le n^{2/3}$,
$$E_n(D)\ll \frac{n\log(2D)}D+n^{2/3}\log n+n^{2/3+o(1)}.$$

Indeed, $d$ is odd because $Q\equiv p\bmod2$ and $p>2$. Also $(d,n)=1$: any prime dividing both would divide $k$ and then the prime $p$, whereas $d\le\sqrt Q<p$ (as $p^2-Q=n(n+2k-1)>0$). Thus at $D\le d\le n^{2/3}$ the congruence $k^2\equiv-n\bmod d^2$ has at most $2^{\omega(d)}$ roots by unit-root lifting and CRT. Each contributes $O(n/d^2+1)$ offsets. The divisor bound $\sum_{d\le t}2^{\omega(d)}\ll t\log(2t)$ and partial summation pay these $d$.

## The large-$d$ case

If $d>n^{2/3}$ then $Q=md^2$ with $1\le m\le2n^{2/3}$. Associate to $(k,d)$ one root $r\equiv k/d\bmod n$ so that $r^2\equiv m\bmod n$. For fixed $(m,r)$ there cannot be two distinct $k$. If $k_1>k_2$, consider
$$x=\frac{k_1+d_1\sqrt m}{k_2+d_2\sqrt m}=u+v\sqrt m.$$
Multiplying by the conjugate of the denominator gives denominator $-n$. The numerators $k_1k_2-md_1d_2$ and $d_1k_2-k_1d_2$ are multiples of $n$ using $k_i\equiv rd_i$ and $r^2\equiv m$. Thus $u,v$ are integers, and the two conjugate factors give norm 1. Even when $m$ is square the same explicit real conjugate calculation gives $x^{-1}=u-v\sqrt m$. Now $k\mapsto k+\sqrt{k^2+n}$ is increasing, and $f(2k)<2f(k)$, so $1<x<2$ on this high-half window. But then $u=(x+x^{-1})/2$ is strictly between 1 and $5/4$, impossible. This is a short-window argument; it does not assert uniqueness on $k\in[0,n]$.

For fixed $m$, the prime-power root bound used in C003 gives at most
$$2^{\omega(n)+1}\sum_{e^2\mid n,\,e^2\mid m}e$$
choices for $r$. Summing over $m\le2n^{2/3}$ gives $O(n^{2/3}2^{\omega(n)}\sum_{e^2\mid n}1/e)=n^{2/3+o(1)}$. Counting each $k$ by at least one such $(m,r)$ proves the bound.

For $D=(\log n)^6$ the estimate is $o(n/\log^3 n)$, so the entire type of offsets having a large square divisor is negligible, including a product of individually small repeated primes whose square divides $Q$. In a further growth-rough set with $P^-(Q)\ge n^\eta$ for any fixed $\eta>0$, **every** nonsquarefree $Q$ is therefore payable against a compatible $n/\log^3 n$ lower. Wide squarefree composites, including semiprimes, are not paid.

**35/100 (+0).** New payoff for repeated factors on the actual high-half window, but no substantial wide squarefree residual control.
