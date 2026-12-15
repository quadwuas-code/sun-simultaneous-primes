# B004: A composite-factor block is negligible on the same prime rows

**Status:** unconditional upper bound on a genuine composite subfamily. **Milestone:** 35/100 (+15). The wide composite remainder is still unpaid.

For \(z=X_n^{1/28}\), let \(V_n(z)=\prod_{s<z}(1-b_n(s))\), over primes \(s\), and retain \(n<p\le2n\) genuinely prime with \(H_n(p)\) \(z\)-rough (no factor below \(z\)). If \(n^{.112}\le L\le L'\le n^{.2}\), the number of those rows with **a** prime factor \(\ell\in[L,L']\) is
\[
 \ll X_n V_n(z) \sum_{L\le\ell\le L'} b_n(\ell)
    +O_A(n/\log^A n).
\]
All sums over \(\ell\) in this pass are over primes. In particular for \(L'\le2L\) this is \(O(X_n V_n(z)/\log n)\). The union counts a row at most the sum of its incidences; repetitions do not harm the upper bound. It also bounds the subset whose *least* factor is in the block. A prime \(H_n(p)\) has no such factor, because \(H_n(p)\ge n>L'\) for large \(n\).

Proof: put \(R=z^3\); let \(\mathcal P\) be the primes \(s<z\) with \(b_n(s)>0\), and set \(h(s)=b_n(s)/(1-b_n(s))\), extended multiplicatively over their squarefree products. Zero-density primes below \(z<n\) cannot divide \(H_n(p)\), so omitting them is exact. Write \(G=\sum_{d\le R} h(d)\), over those products including \(1\). In the full product \(\prod_{s<z}(1+h(s))=1/V_n(z)\) the normalized inclusion law is independent, with probability \(b_n(s)\) at \(s\). Hence the expected log of a random product is \(\sum_{s<z}b_n(s)\log s\le2\log z+O(1)\) by Mertens, uniformly. Markov gives \(G\ge1/(4V_n(z))\) for large \(n\).

For products \(d\le R\), define \(\lambda_d b_n(d)=\sum_{d\mid r,\, r\le R}\mu(r/d)\mu(r)h(r)/G\), and \(\lambda_d=0\) otherwise. This gives \(\lambda_1=1\), and \(|\lambda_d|\le h(d)/b_n(d)=\prod_{s\mid d}(1-b_n(s))^{-1}\le2^{\omega(d)}\). For clarity, the exact diagonalization uses \(1/b_n(\gcd(d,e))=\sum_{r\mid d,e}1/h(r)\):
\[
 \sum_{d,e}\lambda_d\lambda_e b_n([d,e])
 =\sum_{r}\frac{1}{h(r)}
   \left(\sum_{r\mid d}\lambda_d b_n(d)\right)^2=\frac1G .
\]
The square \((\sum_{d\mid H_n(p)}\lambda_d)^2\) majorizes the roughness indicator. Imposing \(\ell\mid H_n(p)\) uses moduli \(\ell[d,e]\le n^{.2}X_n^{6/28}<n^{.49}\); \(\ell>z\), so the local density factors \(b_n(\ell)b_n([d,e])\). After grouping \([d,e]=u\) there are at most \(3^{\omega(u)}\) pairs and each coefficient is at most \(4^{\omega(u)}\). [B003](pass-003.md) pays the total error over all \(\ell\). The main term is at most \(4X_n V_n(z)\sum_{\ell}b_n(\ell)\). For a dyadic block use \(b_n(\ell)\le2/(\ell-1)\) and the upper prime-counting bound \(\pi(2L)\ll L/\log L\); \(X_n V_n(z)\gg n/\log^3n\) absorbs the error.

**Decision relevance:** the matched all-large-\(n\) rough lower bound from [B002](pass-002.md) is \(\gg X_n V_n(z)\), so any one such dyadic band cannot explain the surviving mass. The full polynomial-width band has only the upper bound \(\sum b_n(\ell)=O(1)\) here; no small-total estimate or parity claim follows.
