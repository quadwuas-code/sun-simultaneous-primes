# B006: Multiple marked factors and the true least-factor cutoff

**Status:** unconditional refinements of B004 on actual prime rows. **Milestone:** 35/100 (+0). No large-factor parity estimate.

Put \(z=X_n^{1/28}\), and take \(R=z^{2.1}\) in the Selberg square of [B004](pass-004.md). The same random divisor has log mean at most \(2\log z+O(1)\), so the truncated normalizer now retains a fixed positive mass (at least \(1-2/2.1-o(1)\)). Let \(\mathcal M\) be any collection of squarefree marked products \(m\le n^{.339}\) of primes \(\ge z\). For actual prime \(n<p\le2n\), the number of rough \(H_n(p)\) divisible by some \(m\in\mathcal M\) is
\[
 \ll X_n V_n(z)\sum_{m\in\mathcal M} b_n(m) +O_A(n/\log^A n).
\]
In fact \((m,[d,e])=1\) because all primes of \([d,e]\) are below \(z\), and \(m[d,e]\le n^{.339}X_n^{4.2/28}<n^{.49}\). In a grouped squarefree modulus \(q=m[d,e]\), there are at most \(2^{\omega(q)}\) choices of \(m\), and the Selberg coefficients bound the sum over \([d,e]\) by \(12^{\omega(q)}\). Apply the same weighted BV grouping as B003. The main term factors over \(m\) and \([d,e]\) and the diagonalized latter sum is \(1/G\ll V_n(z)\).

In particular requiring \(j\) distinct prime factors in specified dyadic blocks \([L_i,2L_i]\), with each \(L_i\ge z\), \(j\) fixed, and \(\prod(2L_i)\le n^{.339}\), costs \(O_j(X_nV_n(z)/\log^j n)\), including possible overlap of the blocks because the products use distinct primes and can be bounded by the unrestricted product of the block sums.

There is also a genuine **least** prime-factor version: for primes \(\ell\in[L,L']\subset[z,n^{.094}]\), use the Selberg weight with sifting cutoff \(z_\ell=\ell\) and \(R_\ell=\ell^{2.1}\). The majorant applies to the event \(P^-(H_n(p))=\ell\), because this event implies \(\ell\mid H_n(p)\) and no factor below \(\ell\). The same constant works at all \(z_\ell\), as \(z_\ell\ge z\to\infty\), and \(\ell[d,e]\le\ell^{5.2}\le n^{.4888}\). Variable cutoffs only delete terms from the fixed BV majorant. This yields
\[
 \#\{n<p\le2n:p\ {\rm prime},\,L\le P^-(H_n(p))\le L'\}
 \ll X_n\sum_{L\le\ell\le L'} b_n(\ell)V_n(\ell)+O_A(n/\log^A n).
\]
The same upper proves that removing \(o(\log n)\) dyadic factor blocks uniformly costs \(o(X_n V_n(z))\) if the blocks meet the B006 single-marker bound, so such a fan cannot empty the B002 \(P_8\) pool. A full polynomial-width fan may have \(\asymp\log n\) blocks. No assertion about \(P^-(H_n(p))\) above \(n^{.339}\) is made here.
