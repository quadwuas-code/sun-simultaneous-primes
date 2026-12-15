# B005: Remove all squareful quadratic outputs from the matched rough rows

**Status:** unconditional power-saving exceptional bound. **Milestone:** 35/100 (+0). Squarefree does not mean prime.

For \(z=X_n^{1/28}\), among \(1\le k\le n\) with \(p=n+k\) prime and \(Q=n+k^2\) \(z\)-rough, the number with a squared prime divisor of \(Q\) is
\[
 O(n/z+n^{2/3}2^{\omega(n)}\tau(n)\log(2n))
 =o(n/\log^3 n).
\]
Thus [B002](pass-002.md) survives with \(Q\) squarefree as well as \(\Omega(Q)\le8\).

For prime squares \(\ell^2\mid Q\) with \(z\le\ell\le n^{2/3}\), use the [B001](pass-001.md) Hensel estimate \(O(n/z+n^{2/3})\). For larger \(\ell\), write \(Q=m\ell^2\) with \(m\le2n^{2/3}\). A prime factor of \(n\) cannot divide \(Q\) on these actual rows, so \((\ell,n)=1\). For square \(m=t^2\), \((t\ell-k)(t\ell+k)=n\) gives at most \(\tau(n)\) pairs at each \(m\).

For nonsquare \(m\), group by \(r=k\ell^{-1}\bmod n\), where \(r^2\equiv m\bmod n\). In one class, from two distinct solutions put \(\alpha_j=k_j+\ell_j\sqrt m\), with norm \(-n\). The coefficients of \(\alpha_1\overline{\alpha_2}\) are divisible by \(n\): this follows respectively from \(k_1k_2-m\ell_1\ell_2\equiv(r^2-m)\ell_1\ell_2\) and \(\ell_1k_2-\ell_2k_1\equiv0\). Therefore \(\alpha_1/\alpha_2\in\mathbb Z[\sqrt m]\), with norm 1. For that positive ratio \(u>1\), its trace \(u+1/u\) is an integer strictly greater than 2, so \(u\ge(3+\sqrt5)/2\). All \(\alpha_j\) lie between \(\sqrt n\) and \(3n\). Ordering them gives \(O(\log(2n))\) possibilities per root class.

The number of root classes is at most \(2^{\omega(n)+1}\sqrt{\gcd(n,m)}\). Indeed for a prime power \(s^a\Vert n\): if \(s^a\mid m\) the count is \(s^{\lfloor a/2\rfloor}\); an odd valuation of \(m\) below \(a\) gives none; an even valuation \(2j<a\) gives \(s^j\) lifts of each unit root modulo \(s^{a-2j}\), with at most two unit roots for odd \(s\) and four for \(s=2\). Multiply by CRT. Finally
\[
\sum_{m\le T}\sqrt{\gcd(n,m)}
\le\sum_{d\mid n}\sqrt d\,\lfloor T/d\rfloor\le T\tau(n).
\]
The claimed bound follows, using the usual \(\tau(n)=n^{o(1)}\) (also bounding \(2^{\omega(n)}\)). It is uniform and independent of the factor parity of squarefree \(Q\).
