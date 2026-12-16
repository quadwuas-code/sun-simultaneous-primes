# C191: Average the larger-prime debit and remove translated resonances

**R37 Persistent. 55/100 (+0) on every-start prime pairs.** Both results are classical. C1 pays a common large-prime deletion throughout the assigned ranges for longer intervals and up to a cutoff for shorter ones. C2 separates real multipliers even with label-dependent translations. Neither estimate forces an individual prime pair.

## C1. A common set of larger primes, with a length-dependent ceiling

Keep **all** [C190 (243)](pass-190.md) parameters and shrink its positive constants if necessary. For any one set of primes $\mathcal B$ of sufficiently small reciprocal sum, we can also require the larger prime $q$ to avoid
$$
 \boxed{\displaystyle \mathcal B\cap[1,Q_*],\qquad
       Q_*=\frac{NM^{1-.0005}}{r\sqrt{N+M}}.}                       \tag{245}
$$
Here $N$ is the full interval length, not the size of a piece. The good starts may depend on $\mathcal B$; on each such start the least-factor deletion is still arbitrary as in (243). In particular $Q_*\ge M^{1.479}$ eventually since $N\ge X^{.52}$ and $r\le M^{.01}$. For $N\ge M^{1.02}$ we get the entire requested deletion, since $Q_*\gg M^{1.4995}$ and $q\le6M^{1.499}$ by $p\ge M^{.501}$. The short-interval gap at the largest $q$ is not yet paid.

### Sample the same quadratic sum across different large primes

Put $b=.000002$ in [C190](pass-190.md)'s upper sieve $W_b$. Write $e(t)=\exp(2\pi i t)$. For any dyad of primes $q\asymp T$, $M\le T\le6M^{1.499}$, the total discrepancy satisfies
$$
 \sum_{q\asymp T}\left|\sum_{n\in E}\frac1{S(n)}
          \sum_{k\in V} W_b(n,k)(1_{q\mid n+k^2}-1/q)\right|
     \ll M^{88b+o(1)}T\sqrt{N+M}.
$$

Indeed expand $1_E/S$ into linear phases on the whole interval with coefficient mass $M^{o(1)}$ as in [C185](pass-185.md), including the congruence modulo $r$ at cost one. For each $d\le M^{44b}$ use C190's $\le d3^{\omega(d)}$ residue pairs for $n,k$ and expand the two residue indicators at cost one each. Thus it remains to sum the absolute values of
$$
  q^{-1}\sum_{1\le h<q} \left(\sum_n e((\theta+h/q)n)\right)G(h/q),\qquad
  G(x)=\sum_{k\in V} e(xk^2+\alpha k)
$$
over the dyad, uniformly in real $\theta,\alpha$. For any arc $I$ of length $\Delta\ge1/N$,
$$
 \int_I (|G|^2+M^{-4}|G'|^2)\ll M\Delta+\log(2M)
$$
by expanding the square and summing $O(1/(M|k-k'|))$ off the diagonal. The reduced fractions $h/q$ have spacing $\gg T^{-2}$, so
$$
 \sum_{h/q\in I}|G(h/q)|^2\ll T^2(M\Delta+\log(2M)).
$$
To see this, integrate the value at each point against its disjoint interval of length $c/T^2$, using the fundamental theorem of calculus and Cauchy for the difference. This costs $O(T^2)$ times the integral of $|G|^2$ plus $O(T^{-2})$ times that of $|G'|^2$ on the slightly enlarged arc. Here $T\ge M$ and $N\le X<M^2$, so the claimed bound follows.

On the central arc around $-\theta$ of length $\asymp1/N$ and each subsequent dyadic shell of scale $\Delta$, the geometric sum costs $O(1/\Delta)$. Cauchy with $O(T^2\Delta)$ points thus costs
$$
    \ll \frac{(T^2\Delta)^{1/2}}{T\Delta}\,T(M\Delta+\log(2M))^{1/2}
       \ll M^{o(1)}T\sqrt{M+N}.
$$
Sum the shells and residue pairs to obtain the discrepancy estimate. Neither genuine prime mask was used in $G$.

### Combine the two deletions in the right order

Every semiprime hit retained in (243) survives $W_b$. Its complementary prime is $>M$ since $q=Q/p$ and $Q>4M^2$. The total discrepancy through $\min(Q_*,6M^{1.499})$ costs $O((NM/r) M^{-.000324+o(1)})$, negligible even after the occupancy loss. The $1/q$ center for $q\in\mathcal B$ costs
$$
  \ll_b (|E|M/L^2)\sum_{q\in\mathcal B}1/q
$$
by C190's same local-factor comparison and rounding, summing over the whole interval. Choose the mass bound small compared to (243)'s constants. Markov discards less than half of its selected starts before choosing $\mathcal A_n$; on each remaining start the entire common debit costs less than half its original lower threshold. This proves (245). The argument does not allow a separate $\mathcal B$ per start.

## C2. Separate real multipliers even after the incident labels are chosen

Use [C190 (244)](pass-190.md)'s exact four-cycle, with $\gamma=.00262$. At a fixed modulus quadruple consider **all** choices of four incident label pairs in the determinant dyad. For each such choice $\mathbf t$ and each nonzero integer vector $\max_i|m_i|\le X^{.015}$ prescribe any real translation $b_{\mathbf t,\mathbf m}$ independent of the cofactors. Then we may impose simultaneously
$$
 \boxed{\displaystyle \left\|\sum_i m_i x_i+b_{\mathbf t,\mathbf m}\right\|\ge X^{-.094}} \tag{246}
$$
at absolute cost $\ll X^{-.0119+o(1)}$ on the normalized cycle. This applies, for instance, to translations from the modular phases of the incident labels. The deletion is on whole vertex quadruples, before the internal sums; it is not a truncation of the cube-root phase.

Indeed [C189 (242)](pass-189.md) on every unpaid dyad implies $C\ge X^{.11109-o(1)}$ since $\eta\le X^{.47511-2(.295)+.0042+o(1)}$. At fixed moduli [C180](pass-180.md)'s determinant count costs $O(H_0^4)\ll X^{.0168+o(1)}$ label choices even without coprimality. Fix an index with $m_i\ne0$. For fixed other cofactors, monotonicity and derivative size $\asymp |m_i|/C$ give failing proportion $O(X^{-.094}+|m_i|/C)$ in this cofactor. On the two incident edges pay the pointwise $X^{2\gamma+o(1)}$ by [C188 (240)](pass-188.md)'s complementary restriction. The remaining two edges, independent of the varying cofactor, have absolute product of bounded mean up to subpowers by C189's second moments. Thus the total costs at most
$$
 X^{.0168+.060+2\gamma+o(1)}(X^{-.094}+X^{.015}/C)\ll X^{-.01196+o(1)}.
$$
This removes short translated resonances at better precision than the target, not cancellation on their complement.

**Mutual checks.** C2 checked C1's spacing, localized derivative norm, whole progression expansion, exponents and deletion order. C1 checked C2's determinant multiplicity, cofactor size and variation, incident-edge bound and total cost. Internal checks only. Signed: sun_r37_c1 and sun_r37_c2.
