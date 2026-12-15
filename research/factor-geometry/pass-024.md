# C024: Exact cofactor shifts force a finite list of possible shadow kernels

**55/100 (+0), jointly checked.** C2 proves a three-polynomial obstruction for relabelings obeying the exact neighbor law; C1 proves that only boundedly many exceptional kernels can evade that test. This restricts **alterations of primes**, not the population of genuine composites. There is no new prime lower bound.

Keep [C023](pass-023.md)'s high-half notation: $p=n+k$, $Q=k^2+n$, $n/2<k\le n$, $X'$ the count of prime $p$, $z=(X')^{1/28}$, $W=X'V(z)\gg n/\log^3 n$. Write $P$ for the count on which **both** $p,Q$ are prime.

## The coherence test

For any sufficiently large $n$, take any subset of these $P$ rows and change their labels to
$$
 Q^*(k)=d m_k\asymp n^2,\qquad n^{.99}<d<n^{.995},
$$
both factors prime. Keep at most a fixed $K$ residue classes of changed rows for each $d$. Within each such class impose C022's **exact** cofactor shift whenever $k'=k+rd$:
$$
 m_{k'}=m_k+2rk+r^2d .
$$
Equivalently $N=dm_k-k^2$ is constant within the class, though it may vary **arbitrarily between classes**. In particular $|N|=O(n^2)$. We cannot have $N=n$ because $Q$ was prime; $N=0$ is excluded by distinct factors and $N=-n^2$ by positivity. Write $N=b t^2$ with signed squarefree $b$.

**Result.** For every fixed $\epsilon>0$, apart from at most $\epsilon W$ changed rows, all such $b$ must belong to a list of $O_{\epsilon,K}(1)$ exceptional signed kernels, common to **all** assignments for this $n$. Constants may depend on the fixed comparability bounds above. Every fixed finite family of kernels, including the square kernel $b=1$, supplies only $o(W)$ changes. The list is a necessary condition, not evidence of existence.

## C2: The price of prime input and prime output

Let $L=\log n,\ y=n^{.0002}$, and let $\chi_b$ be the primitive quadratic character attached to $-b$, including the principal character for $b=-1$. Define
$$
 S_b=\sum_{\substack{L<\ell<y\\ \chi_b(\ell)=1}}\frac1\ell
$$
over primes. In each class of $d$ the number of altered rows is
$$
 \ll \frac Wd \exp(-2S_b)+n^{.0016+o(1)}.
$$
Indeed, sieve the progression $k\equiv a\bmod d$ for simultaneous avoidance of primes $7\le\ell<y$ by
$$
 (k+n)(k^2+n)(k^2+N).
$$
The extra factor is legitimate since $d,m_k>y$ and $d$ is invertible at every sieve prime. The first two factors have combined survival product $\ll V(z)/\log n$ as in [C017](pass-017.md) by Mertens over the fixed-power tail. The extra polynomial contributes two **additional** roots at every $\ell$ in $S_b$, except possibly at primes dividing $N(N-n)(N+n^2)$. This nonzero integer is $O(n^6)$, so the reciprocal sum over those exceptions above $L$ is $O(1/\log\log n)$. Every nonexceptional extra pair costs a relative factor at most $1-2/\ell$. This yields the displayed bound by the [C016](pass-016.md) block sieve; each excluded combination has at most $5^{\omega(s)}$ classes at modulus $s\le y^8$, giving the indicated remainder.

The total error over these $d$ and classes is $O_K(n^{.9966+o(1)})=o(W)$. Since $\sum_d 1/d=O(1)$ here, classes with $S_b>C$ contribute $\ll_K e^{-2C} W+o(W)$. Choose $C=C(\epsilon,K)$ sufficiently large. For any fixed kernel $S_b\to\infty$ by the fixed-progression prime number theorem ([Siegel–Walfisz, Theorem 5.4](https://arxiv.org/pdf/1403.4085#page=12)) and partial summation. More generally, the three-polynomial bound requires only $d>y$ prime, the displayed progression and coherence, and that $k^2+N$ avoid the sieve primes: at cutoff $y=n^\gamma$ the remainder is $n^{8\gamma+o(1)}$. This does not assert that summing such remainders is harmless near $d=n$. The next argument bounds the **number** of remaining kernels independently of $n$.

## C1: Boundedly many sparse characters

For fixed $C$, at most $O_C(1)$ distinct signed kernels $|b|\ll n^2$ have $S_b\le C$. The proof works unchanged for $y=n^\gamma$ at any fixed $0<\gamma\le .0002$, with constants then depending also on $\gamma$ and $.0002$ replaced throughout this section by $\gamma$. Set $a=.0002\exp(-4C-4)$ and $Z=n^a$. For such a character $\chi=\chi_b$,
$$
 \sum_{Z\le\ell<y}\frac{-\chi(\ell)}{\ell}\ge1
$$
eventually: the total reciprocal mass tends to $4C+4$, split primes cost at most $2C$ relative to this, and ramified primes in the range cost $o(1)$ since the conductor is at most $4|b|=O(n^2)$. In particular $b=-1$ cannot pass this sparse test. Let $j=\lceil 9/a\rceil$ and take the $j$th power, so products of these primes lie between $n^9$ and $n^{.0002j}$.

Multiply this power by the sum over positive integers $r$ supported on primes in $(L,Z)$,
$$
 \sum_r\frac{\lambda(r)\chi(r)}r
 =\prod_{L<\ell<Z}(1+\chi(\ell)/\ell)^{-1}
 \gg_C H,\qquad H=\frac{\log n}{\log\log n},
$$
where $\lambda(r)=(-1)^{\Omega(r)}$. Indeed the all-inert comparison $\prod(1-1/\ell)^{-1}$ has size $\asymp_C H$, split primes cost a bounded factor, and ramified primes above $L$ have reciprocal sum $o(1)$. Truncate to $r\le n^B$ with a sufficiently large **fixed** $B=B(C)$. The discarded absolute mass is $O(H/B)$ by Markov: the unsigned Euler product is $O(H)$ and the mean of $\log r$ under its normalized weights is $\sum_{L<\ell<Z}\log\ell/(\ell-1)\ll\log n$. Thus the truncated product still gives $\gg_C H$ after multiplication by the $j$th power.

On the common domain $\mathcal D$ of integers $s\in[n^9,n^{B+.0002j}]$ with no prime factor $\le L$, the expansion just obtained reads
$$
 \langle v,\chi\rangle=\sum_{s\in\mathcal D}v(s)\chi(s)/s\gg_C H.
$$
The vector $v$ is independent of $\chi$ and $|v(s)|\le j!$ by disjoint factor ranges and unique factorization, counting ordered tuples. The harmonic mass of $\mathcal D$ is $O_C(H)$ by Mertens' product, so $\|v\|^2,\|\chi\|^2=O_C(H)$. Distinct signed kernels give distinct primitive characters. Their product has zero complete mean and period at most $O(n^4)$. Inclusion-exclusion over primes $\le L$ therefore bounds incomplete product sums on the rough domain by $O(n^4)2^{\pi(L)}=n^{4+o(1)}$ before harmonic weighting: terms with a nonunit divisor vanish and the others reduce to incomplete periods. Partial summation gives off-diagonal inner products $O(n^{-5+o(1)})$.

If there are $M$ such characters, Cauchy–Schwarz against their sum gives
$$
 M^2 H^2\ll_C H\big(MH+M^2 n^{-5+o(1)}\big),
$$
hence $M=O_C(1)$ as claimed. This bound concerns **bounded total split mass** from $L$ to $y$; it does not replace the exceptional counts in unrelated individual power-interval tests.

## Why new-class sparsity alone does not give this obstruction

On sufficiently large squares, if $P\gg W$ along a sequence, the **first round only** of C023's artificial experiment changes $\gg P$ prime labels with high probability. Each row has a uniformly positive success probability from the reciprocal-sum lower bound; the same bounded-differences estimate gives concentration within $n^{.9}=o(W)$. Leave all unassigned rows unchanged. The phase and shift caps in C023 still apply, individual new multiplicities are $O(W/d)$, and each $d$ now has at most **one newly assigned class**. This does not count the untouched classes of true incidences against that one-class budget. The labels may still be made congruent to the originals modulo any prescribed polylogarithmic modulus as in [C022](pass-022.md). No exact cofactor shift is required there.

**Limit.** On genuine semiprimes one has $N=n$ and the two quadratic polynomials are identical. The extra-root argument disappears entirely. No saving for the genuine semiprime debit on either $\mathcal U_7$ or $\mathcal T_4$ follows.
