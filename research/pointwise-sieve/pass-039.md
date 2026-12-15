# B039: Smooth discriminants and progressions of two-factor offsets

**45/100 (+0).** B1 gives a pointwise five-factor result for a class of factorizable kernels of unrestricted size. B2 finds long arithmetic progressions in the two-factor sample for each input satisfying the B038 lower bound. The two populations must not be identified. Both checked both arguments. No simultaneous primality.

## B1: A pointwise result for factorizable discriminants

Write $n=mr_0^2$ with $m$ squarefree. For $B>0$ say that $m$ passes the test $F_B$ if **all** its prime factors are at most $n^B$, apart from at most one factor allowed up to $n^{2B}$. This is a check on the kernel of the given input, not an exclusion by exceptional set or an average over $n$. Then for all sufficiently large $n$:

* If $F_{.05}$ holds, [B034](pass-034.md)'s conclusion $|\mathcal U_5(n^{.059})|>.0012 W_D$ holds even when $m>n^{.20}$.
* If $F_{.0000075}$ holds, [B027](pass-027.md)'s conclusion $|\mathcal T_4|>.0035 W_A$ holds even when $m>n^{.00003}$.

These use $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$ squarefree, $P^-(Q)>n^{.059}$ or $\ge A=n^{.08}$ respectively, with the indicated upper on $\Omega(Q)$.

### A replacement for the Burgess starting exponent

For fixed $B$ as above, assume $m>n^{4B}$ (smaller kernels were handled by those passes). For any fixed $\epsilon>0$ and $U\ge n^{B+\epsilon}$ we claim
$$
 \left|\sum_{t\le U}\chi_m(t)\right|\ll U n^{-\eta}
$$
for some $\eta=\eta(B,\epsilon)>0$ and [B017](pass-017.md)'s primitive quadratic character. Here is the $q$-van der Corput argument; see also [Irving, Section 3](https://arxiv.org/pdf/1503.07156) for this method. Constants and the resulting thresholds can be enormous.

Factor the conductor as pairwise coprime $q_0q_1\cdots q_j$, where $q_0$ is odd squarefree with $n^{B/2}\le q_0\le n^{2B}$, $q_i\le n^B$ for $i>0$, and $j=O_B(1)$. Use the optional large prime as $q_0$ if present. Otherwise multiply odd primes greedily up to first crossing $n^{B/2}$. The remaining odd primes can be packed greedily in order up to $n^B$ per group: two adjacent groups have product above $n^B$. Keep any 2-part of the conductor as a separate bounded factor.

At a differencing step split a product of bounded periodic factors as $A(t)C(t)$ with $A$ of period $q_i$, both bounded by 1. For any interval $I$ of at most $U$ integers, group by residue modulo $q_i$, use Cauchy and expand:
$$
 \left|\frac1U\sum_{t\in I} A(t)C(t)\right|^2
 \le \frac{q_i}U+
 \frac{2}{H_i}\sum_{h=1}^{H_i}
 \left|\frac1U\sum_{t,t+hq_i\in I} C(t)\overline{C(t+hq_i)}\right|,
 \qquad H_i=\lfloor U/q_i\rfloor .
$$
Apply in order to remove $q_1,\ldots,q_j$. At each step the modulus being removed still has that period and all remaining factors have been differenced at the preceding shifts. Since $q_i/U\le n^{-\epsilon}$, Cauchy on the preceding shift averages shows it suffices to save a fixed power on average in the final absolute normalized sum.

This last sum is the quadratic character modulo $q_0$ on
$$
 f_{\mathbf h}(t)=\prod_{S\subseteq\{1,\ldots,j\}}\left(t+\sum_{i\in S} h_iq_i\right)
$$
on an interval of at most $U$ integers. Fix $\alpha=\min(B/8,\epsilon/2)$, and write $E$ for the product of primes dividing $q_0$ where two subset shifts coincide. If $E>n^\alpha$, some pair difference has gcd with $q_0$ above $n^{\alpha/C}$, with $C=\binom{2^j}{2}$ (if $j=0$ there are no pairs). Fix all but one differing coordinate: its coefficient $\pm q_i$ is a unit modulo each divisor of $q_0$. Union over the pairs and divisors bounds the fraction of such tuples by
$$
 C\tau(q_0)(n^{-\alpha/C}+2n^{-\epsilon}).
$$
For the rest, each complete Fourier sum modulo $q_0$ has size at most
$$
 (2^j)^{\omega(q_0)}\sqrt{q_0 E}.
$$
Indeed use CRT, the trivial bound at primes of $E$, and [Fu-Wan, Theorems 4.5-4.6, pp. 15-16](https://arxiv.org/pdf/1303.3650#page=15) with extension degree 1 at the others. For zero frequency the distinct linear factors make the polynomial nonsquare; for nonzero frequency the linear additive phase has a simple pole at infinity and is not an Artin-Schreier difference. Fourier inversion and the geometric sum over the interval now give the normalized bound
$$
 n^{o(1)}\sqrt E\left(q_0^{-1/2}+\sqrt{q_0}/U\right),
$$
saving a power in both terms. Combining with the exceptional-shift estimate and the fixed number of differencing steps proves the claim.

Consequently [B023](pass-023.md)'s partial summation and convolution argument gives the constant tail of $\mu$ past $B$ also under $F_B$: substitute this bound at $U\ge n^{B+\epsilon/2}$, keeping periodicity for the far tail. No other kernel-size input is required in B034 at $B=.05$ or B027 at $4B=.00003$. Their existing certificates therefore apply unchanged. The second threshold is extremely small, and both results still leave kernels with large prime factors untreated.

## B2: Long arithmetic progressions of actual offsets at the same input

Fix $t\ge3$. For **each** sufficiently large $n$ meeting [B038](pass-038.md)'s threshold $P_n>.0002X'V(n^{.19})$, the good offsets counted there contain $n^{2-o(1)}$ nonconstant length-$t$ arithmetic progressions. In particular the same $>.006$ proportion in every fixed input progression applies. This does not make the quadratic partner prime.

Use [Conlon-Fox-Zhao, Definition 2.2 and Theorem 2.4](https://arxiv.org/pdf/1305.5440#page=3). Their test has at most $m=t2^{t-1}$ forms. Put $\rho=1/(10m), R=n^\rho,z=R^{1/10}, w=\log\log n,W=\prod_{s\le w}s$ over primes. For uniform $k$ modulo $s$, let $h_s$ be the probability $s\mid (n+k)(n+k^2)$, so
$$1-h_s=(1-1/s)(1-f_s),\qquad h_s\le3/s.$$
Write $B=\prod_{s\le w}(1-h_s)>0$. Every good offset lies in an allowed class modulo $W$; choose one $b$ with at least $P_n/(WB)$ such offsets. Take a prime $4n/W<N<8n/W$, and use representatives $0\le x<N$ for $k=Wx+b$, $0\le b<W$.

For $w<s\le z$ put $X_s=1_{s\mid(n+k)(n+k^2)}$, $Y_s=(X_s-h_s)/(1-h_s)$ and $a_s=h_s/(1-h_s)$. Extend $Y,a$ by products over squarefree integers supported on those primes; all sums below use that support. Define
$$G=\sum_{r\le R}a_r,\qquad \nu(x)=G^{-1}\left(\sum_{r\le R}\mu(r)Y_r\right)^2.$$
In the model of independent Bernoulli indicators of means $h_s$, the $Y_r$ are orthogonal with squared norms $a_r$, so the model mean is 1. Also
$$ (\log n)^3\gg G\ge \tfrac12\prod_{w<s\le z}(1-h_s)^{-1}\gg_t B\log n/V(n^{.19}).$$
Indeed $G$ divided by the full product is the probability that the product of selected primes is at most $R$; the expected log is at most $(3+o(1))\log z$. Use Markov, Mertens and $f_s\le2/(s-1)$ to compare the fixed powers $z,n^{.19}$. On good offsets $\nu=G$. Hence $F=G$ on those representatives and 0 elsewhere has mean bounded below in terms of $t$, by the choice of $b$ and $X'\sim n/(2\log n)$.

**Verifying the forms condition.** Take any subcollection of $j\le m$ of the tested forms. Their coefficient vectors, given by $\sum_{i\ne u}(i-u)x_i^{(\omega_i)}$, are pairwise nonproportional even modulo $s>w$ eventually: different omitted indices or different copies give different supports. On lifting the forms from $\mathbb Z/N$ to the representatives, split the variable cube into boundedly many polytopes according to their wrap integers. On each piece the forms are affine, and the indicators at two different forms for a given $s$ are independent for uniform variables modulo $s$ since $W$ is a unit.

In the expanded product of $\nu$'s there are at most $R^{2j}$ summands, bounded by 1, each periodic on a piece with modulus $D\le R^{2j}$ dividing the product of its indices. Replacing each by its full residue mean times the piece volume fraction has total error $O_t(R^{4j}/N)=o(1)$: tile by $D$-cubes and lose only the boundary layers. By CRT the residue model can be taken independent over primes, with the indicated joint law across forms at each prime.

To compare with full independence, write each prime law as the product law plus a signed difference. The latter has absolute mass $O_t(s^{-2})$: two or more hits cost that much by pairwise independence in both laws, and the singleton and empty masses then agree to this accuracy by the marginals. For one form, freezing arbitrary indicator values on a prime subset $E$ and taking the product law elsewhere gives expectation of $\nu$ at most $4^{|E|}$. Indeed in the orthogonal basis of remaining variables each coefficient inside the square has magnitude at most $2^{|E|}$ since $|Y_s|\le1$, and the sum of remaining squared norms is at most $G$. Thus expanding by the subset of primes using the signed difference, the total nonempty contribution in absolute value is at most
$$ \prod_{s>w}(1+O_t(4^j/s^2))-1=o(1). $$
The empty contribution is 1. This verifies the full condition, not just pairwise independence.

The cited theorem applied to $0\le F\le\nu$ gives $\gg_t N^2/G^t$ ordered cyclic progressions in the support. Constant progressions cost at most $N$. All support lies in $[0,N/4)$, so consecutive differences congruent modulo $N$ coincide as integers. Mapping back and reversing descending progressions gives the claim since $W,G=n^{o(1)}$. The number of terms $t$ is fixed before taking $n$ large.
