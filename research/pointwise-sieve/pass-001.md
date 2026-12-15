# B001: Uniform sieve inputs on actual linear primes

**Status:** unconditional ingredients; numerical weighted-sieve threshold deferred. **Milestone:** 10/100 (+10). No claim of simultaneous primes.

Let \(A_n=\{H_n(p): n<p\le 2n,\ p\text{ prime}\}\), \(H_n(p)=(p-n)^2+n\), and \(X_n=\pi(2n)-\pi(n)\asymp n/\log n\). The displayed map is one-to-one on this interval. Put
\[
\rho_n(q)=\#\{a\bmod q:(a,q)=1,\ H_n(a)\equiv0\bmod q\}.
\]
For a prime \(\ell\), the root of \(n+k\) translates into \(a=0\); the union with roots of the other polynomial has size \(1+\rho_n(\ell)\). Thus \(\rho_n(2)=0\), \(\rho_n(3)\le1\), and \(\rho_n(\ell)\le2\) for \(\ell\ge5\). In particular no unit class is fully covered. For squarefree \(q\), CRT gives \(\rho_n(q)\le2^{\omega(q)}\).

Use the notation of [Johnston–Thomas, §2.3](https://arxiv.org/pdf/2503.04045#page=6): \(g(q)/q=\rho_n(q)/\varphi(q)\), multiplicatively on squarefree \(q\). The four inputs for the weighted DHR sieve hold uniformly:

1. **Dimension bound.** For \(\ell\ge5\), \((1-\rho_n(\ell)/(\ell-1))^{-1}\le (1-1/\ell)^{-2}(1+O(\ell^{-2}))\), universally. Partial products on \([w,z)\) of the second factor are at most \(1+O(1/w)\); Mertens gives the first product at most \((\log z/\log w)^2(1+O(1/\log w))\). Absorb the two smaller primes into a fixed \(L\). The lower bound for the sifting product is \(V(z)\gg(\log z)^{-2}\). This is only an upper bound on sieve dimension; it needs no uniform character sum.
2. **Weighted remainder.** For \(q<n\) all primes in the interval are unit classes, so \(|A_{n,q}|=\rho_n(q)X_n/\varphi(q)+R_n(q)\), with \(|R_n(q)|\le2^{\omega(q)}(E_n(q)+E_{2n}(q))\), where \(E_t(q)=\max_{(a,q)=1}|\pi(t;q,a)-\pi(t)/\varphi(q)|\). [Johnston–Thomas Lemma 2.10](https://arxiv.org/pdf/2503.04045#page=9) with \(h=8,A=5\) gives \(\sum \mu^2(q)4^{\omega(q)}|R_n(q)|\ll n/(\log n)^5\ll X_n/(\log X_n)^3\) through \(X_n^{1/2}/(\log X_n)^B\) for sufficiently large fixed \(B\). All constants are uniform in \(n\); no effective cutoff is claimed.
3. **Squares.** A prime \(\ell\mid n\) cannot divide \(H_n(p)\) because then it would divide the prime \(p>n\). The prime 2 never divides \(H_n(p)\) for \(n>2\). Otherwise the roots of \(H_n\) modulo \(\ell\) are simple and each of at most two roots lifts uniquely modulo \(\ell^2\). Counting all integers in the prime interval gives \(\sum_{z\le\ell<y}|A_{n,\ell^2}|\ll n/z+y\ll X_n\log X_n/z+y\) for \(2\le z<y\). No primality assumption is used in this upper bound.
4. **Size.** \(\max A_n\le n^2+n<X_n^{2.005}\) eventually, with \(2.005=(1/2)4.01\).

All four inequalities concern actual matched indices, but say nothing pointwise about the prime-factor parity of \(H_n(p)\).
