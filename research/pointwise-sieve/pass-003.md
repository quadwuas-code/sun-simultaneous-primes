# B003: Averaged remainder on actual prime rows, in the moderate factor band

**Status:** unconditional remainder estimate; no prime/composite separation. **Milestone:** 20/100 (+0).

Use \(X_n,\rho_n,R_n\) of [B001](pass-001.md) and \(b_n(q)=\rho_n(q)/\varphi(q)\). Fix \(C\ge1\) and \(A>0\). For any prime range \(I\subset[n^{.112},n^{.2}]\), any signed coefficients \(c_{\ell,d}\) with \(|c_{\ell,d}|\le C^{\omega(\ell d)}\), and squarefree \(d\) with \((d,\ell)=1\) and \(\ell d\le n^{.49}\), one has
\[
 \sum_{\ell\in I\ {\rm prime}}\ \sum_{d}
 |c_{\ell,d}|\,
 \left|\#\{n<p\le2n:p\ {\rm prime},\ \ell d\mid H_n(p)\}
   -X_n b_n(\ell)b_n(d)\right|
 \ll_{A,C} n(\log n)^{-A}.
\]
The bound remains valid for arbitrary n-dependent subsets of the indexed terms. The range restriction on \(\ell\) is the agreed moderate band, not needed for the proof beyond \(\ell d\le n^{.49}\).

For a squarefree \(q=\ell d\) the inner expression is \(|R_n(q)|\). There are at most \(\omega(q)\le2^{\omega(q)}\) indexed presentations at each \(q\), and \(\rho_n(q)\le2^{\omega(q)}\). Thus the whole sum is bounded by
\[
 \sum_{q\le n^{.49}}\mu^2(q)(4C)^{\omega(q)}(E_n(q)+E_{2n}(q)),
\]
where \(E_t\) is the maximal reduced AP error for ordinary primes. This is weighted BV, [Johnston–Thomas Lemma 2.10](https://arxiv.org/pdf/2503.04045#page=9), with any fixed integer \(h\ge4C\). Endpoints are exact, including all \(p=n+k\) with \(1\le k\le n\).

**Limit:** divisibility by \(\ell\) does not mean \(\ell\) is the least divisor of \(H_n(p)\). Least-factor weights and the product normalization must be separately justified. For \(\ell\ge n^{.5}\), even auxiliary \(d=1\) leaves the documented range.
