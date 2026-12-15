# C003 — Near-linear balance cutoff via square-divisor loss

Use the exact C001–C002 canonical window (actual prime $p=n+k$, $n/2<k\le n$, $Q=n+k^2$ rough at 13). Keep $s=a+b-2k$ and $t=b-a$ for canonical least-factor pair $a,b$. The broad C002 overcount $n^{o(1)}$ cannot justify a logarithmic separation from $n$. Recover the exact square-divisor dependence instead.

For integer $g>0$, define $U(g)=\prod_{\ell^e\parallel g}\ell^{\lfloor e/2\rfloor}=\sqrt{\text{largest square dividing }g}$. The prime-power proof from C002 actually gives at most $2^{\omega(4s)+1}U(\gcd(4s,s^2-4n))$ root classes for $t$. The gcd divides $4\gcd(s,4n)$, so $U$ here is at most $2 U(\gcd(s,4n))$ (only the 2 exponent increases, by at most two). Since the largest square-divisor root is itself one positive summand,
$$U(\gcd(s,4n))\le\sum_{d^2\mid s,\ d^2\mid4n}d.$$
A root class still contributes $O(1+\sqrt{n/s})$ choices for $t$ if $s\le B\le n$. For $s=d^2 u$, use $2^{\omega(d^2u)}\le 2^{\omega(d)}2^{\omega(u)}$. The identities/bounds
$$\sum_{u\le M}2^{\omega(u)}\le M(1+\log M),\qquad
\sum_{u\le M}2^{\omega(u)}/\sqrt u\ll\sqrt M\log(2M)$$
follow by squarefree-divisor expansion and partial summation. This bounds the total by
$$O\left((B+\sqrt{nB})\log(2B)\sum_{d^2\mid4n}\frac{2^{\omega(d)}}d\right).$$
The final divisor sum is at most $\prod_{\ell\mid4n}(1+2/(\ell-1))\le (4n/\varphi(4n))^2\ll(\log\log(4n))^2$. For the last bound split primes at $\log(4n)$, apply Mertens below, and bound the logarithm of the tail by $O(1/\log\log(4n))$ since at most $\log(4n)/\log\log(4n)$ such primes divide $4n$.

Taking $B=\lfloor n/(\log n)^{10}\rfloor$ (for $n$ large) now gives
$$O(n(\log\log n)^2/(\log n)^4)=o(n/\log^3n).$$
This reaches past every fixed sublinear power of $n$, but only for imbalance parameter $s$. It also applies as an upper bound on any further filtered subset of high-half active offsets. Comparing to a lower after that additional filter requires the exact same denominator and cannot use the C002 Y=13 lower in its place. No linear-order imbalance paid.

**35/100 (+0).** Material logarithmic sharpening within the already-scored wider-band milestone; still no substantial wide residual bound.
