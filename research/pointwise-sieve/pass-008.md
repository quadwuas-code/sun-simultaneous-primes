# B008: Local AP information is blind to the hard rough parity split

**Status:** exact reduction with two independent unpaid quantities. **Milestone:** 35/100 (+0).

Use the same true high half \(n/2<k\le n\), \(p=n+k\) prime, \(Q=n+k^2\), and set \(D=n^{.49}\). Let \(\mathcal R_D\) be the subset with \(P^-(Q)>D\), and \(M_j\) its number with \(\Omega(Q)=j\), counted with multiplicities. For sufficiently large \(n\), \(Q\le n^2+n<D^5\) so \(M_j=0\) for \(j\ge5\). Put \(M=|\mathcal R_D|\) and \(L=\sum_{\mathcal R_D}(-1)^{\Omega(Q)}\). Exactly
\[
 M_1=\frac{M-L}{2}-M_3.
\]
Every genuine prime \(Q\) in the high half automatically lies in \(\mathcal R_D\), since \(Q>n>D\). Thus this is an exact high-half original target, not a shorter-window surrogate. It holds even without removing prime powers or squareful \(Q\).

Each row inside \(\mathcal R_D\) has identical divisibility indicators \(\mathbf 1_{d\mid Q}\) for every \(d\le D\), namely 1 at \(d=1\) and 0 otherwise. Consequently no statistic formed on those rows purely as a function of this vector can tell a prime from a rough composite. This algebraic fact does not assert that distribution of the surrounding rows is irrelevant, or that analytic parity methods cannot add extra information. It also gives no positive size for \(\mathcal R_D\): [B007](pass-007.md) gives a lower at a much smaller cutoff \(z'\), and [B006](pass-006.md) does not pay the band to \(D\).

A concrete sufficient target if this route is kept: prove \(M\gg n/\log^A n\) uniformly, and obtain a fixed \(\varepsilon>0\) with \(L\le(1-2\varepsilon)M\) and \(M_3<\varepsilon M\) on exactly those same rows. An even or odd factor imbalance alone does not remove triprimes. On the yet rougher cutoff \(P^-(Q)>(n^2+n)^{1/3}\), \(M_3=0\) automatically, but no positive matched lower is available there either. Do not assign a score increase for rewriting the exact P1 count.
