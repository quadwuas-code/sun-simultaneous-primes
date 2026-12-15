# A145: Larger Gaussian rational bands and prime pairs on a full range of shorter offsets

## A1. Extend the paid rational bands beyond the Gaussian norm floor

In [A144 (1)](pass-144.md) we can replace $\mathfrak A$ at each scale by
$$
 \mathfrak A_D=\bigcup_{q\le Z_D}\ \bigcup_{u\bmod q}^*
     \{\xi:\|\xi-u/q\|\le Y^{-.988}\},\qquad Z_D=D^{1/4}Y^{-.008}.
$$
Thus $Z_D\gg Y^{.052}$ throughout, reaching order $Y^{.117}$ near the balanced scales. With **the original** $f=h1_I$, norms rough at $\tau=.0005$, grid and linear order marks,
$$
 \boxed{\displaystyle
     \sum_D\widetilde B_D
          = \sum_D\mathcal T_D(f_{\mathfrak A_D^c})^4+o(L).}          \tag{1}
$$
This does not pay the remaining spectrum. The projected-away arcs still have total length $o(1)$; the point is a structured family of potential obstructions, not a percentage of the energy removed.

It suffices to handle the new dyads $Q<q\le2Q$, clipped to $Y^{.0004}<q\le Z_D$. Write $g_{q,T},A(T)$ as in [A143](pass-143.md), with $T=P(ab)/Y$. The arcs are still disjoint. Use $\int A^2\le1$ and $\sup_T A(T)^2\ll Y^{.012}$, the latter by Cauchy in the defining integral. Write $F=\sum_q g_{q,T}(P(ab))$. The following two estimates permit both a sharp physical box and moduli larger than the norm floor.

### An elementary profinite bound for nonunits

For independent uniform Gaussian $a,b\bmod p^j$, let $z=ab$. For all $u\bmod p^j$,
$$
 p^j\Pr(P(z)=u)\le 1+C/p,\qquad
 p^j\Pr(P(z)=u,\ p\mid N(z))\le C/p .                                 \tag{1a}
$$
Indeed the density of $z$ relative to uniform is at most the number of Gaussian ideal divisors of $(p^j)$ containing $z$. For each possible ideal $I=(a,p^j)$, its probability is at most $1/N(I)$ and the conditional product is uniform on its image, with density $N(I)$ there. Now $P(z)=u$ means $z=u-r^2+ir$ with $r\bmod p^j$. For $I$ of norm $p^s$, $s\ge1$, membership requires $p^s\mid(u-r^2)^2+r^2$. This monic quartic admits at most four root classes modulo $p^{\lceil s/4\rceil}$ by the interpolation argument of A143. Indeed $s\le2j$, so these classes are visible in $r\bmod p^j$; use integer lifts in the ideal. There are at most $s+1$ ideals of this norm by Gaussian factorization, giving $\sum_{s\ge1}4(s+1)p^{-\lceil s/4\rceil}\ll1/p$. The unit ideal contributes at most one in the first estimate and at most $4/p$ with the added norm condition.

On the common complete period of the dyad, for any squarefree $d$ dividing this period and any subset of the moduli, CRT and Parseval therefore give
$$
 \mathbb E_{a,b}1_{d\mid N(ab)}
     \left|\sum_{q\ \mathrm{in\ subset}}g_{q,T}(P(ab))\right|^2
 \ll L^{O(1)}\frac{C^{\omega(d)}}d
            \sum_{q\ \mathrm{in\ subset}}\|g_{q,T}\|_2^2 .             \tag{1b}
$$
Indeed the other local density costs multiply to at most $\prod_{p\le Z_D}(1+C/p)$ and the primitive additive frequencies are disjoint. The full period is used **only in the complete mean**.

### Smooth completion with periods per vertex

In the scaled coordinates of A143 put $\Delta=Y^{-.014}$. Use smooth vertex cutoffs bounded by one, equal to one on the annuli and compactly supported on slightly larger annuli of radii bounded above and away from zero. Taper the product box smoothly at width $\Delta$ in its scaled real and imaginary coordinates and in $T$, keeping it in a fixed compact region with imaginary coordinate bounded away from zero. Use smooth upper cutoffs on its boundary strips with twice the width. Derivatives of order $j$ cost $O_j(\Delta^{-j})$.

For a second moment over one edge or fourth moment over a rectangle, expand the two or four modulus indices. At each vertex only **two** moduli occur, so its period is $\le Z_D^2$, even when the common period of the entire tuple is larger. The scaled mesh in each coordinate is therefore $\ll Z_D^2/\sqrt D=Y^{-.016}$ up to constants, since $D\le2\sqrt Y$. This also covers restrictions on the norm at divisors of the incident moduli. Poisson summation in each residue grid replaces the lattice mean (divide by $Y$ or $Y^2$) by the integral of the complete mean to arbitrary power accuracy. In detail the order-$j$ derivatives of a fixed term cost at most $Y^{O(1)}\Delta^{-j}$ with the power prefactor independent of $j$, since $|v|\le Y^{.012}$ in each transform. The nonzero dual sum relative to the cell density therefore costs $\ll_j Y^{O(1)}(Y^{-.016}/\Delta)^j$ for $j>8$ by integrating in a largest frequency coordinate. All tuple and extra divisor counts are polynomial. This proves the replacement without completing a lattice at the lcm of a growing list.

### Two errors in square mean, then the unit trace

First replace the sharp box by its taper for $F$. The normalized squared Hilbert-Schmidt cost, **before** multiplying by $L^4$, is $\ll L^{O(1)}\Delta Y^{.012}$ by (1b) at $d=1$ after dropping the norm restrictions and using the smooth boundary upper. Indeed the strip volume is $O(\Delta)$ by the product change of variables in A143, and the integrand is bounded by $L^{O(1)}\sup A^2$.

Next extend each periodic component by zero off the units of its own modulus. On the true vertices the error is
$$
 -\sum_{\substack{d>1,\ d\mid N(ab)\\ P^-(d)\ge Y^\tau}}
        \mu(d)\!\sum_{q:d\mid q}g_{q,T}(P(ab)).
$$
The number of nonzero outer terms per site is bounded solely in terms of $\tau$ since $N(ab)\ll Y$. Apply Cauchy **here**, then drop the norm restrictions. Complete each weighted square by the preceding argument and use (1b). For fixed $q$ the sum of $C^{\omega(d)}/d$ over the indicated squarefree divisors is $O_\tau(Y^{-\tau})$, since there are boundedly many eligible primes per modulus. Integrating $A(T)^2$ costs $O(1)$ as in A143. This gives squared cost $\ll L^{O(1)}Y^{-\tau}$ before multiplying by $L^4$. In particular overlapping large nonunit primes were not counted once as an equality.

Finally retain the taper, multiply by the vertex cutoffs and allow unrestricted vertices: the original restricted matrix is its compression. Apply smooth completion to the fourth moment of this unit extension. The complete character estimate [A143 (1b)](pass-143.md) and the two-matching integral bound apply unchanged, since the smooth cutoffs have modulus at most one. The normalized fourth root is $\ll_\epsilon L^2Q^{-1/18+\epsilon}$ plus the two power-small errors (the fourth root is bounded by the Hilbert-Schmidt norm for each error matrix). Summing over the new dyads proves (1) with A144. This controls a larger set of rational frequencies but still does not show the signed bound on the complementary arcs.

## A2. Genuine prime pairs simultaneously throughout a power range

Let $5/8<\theta_0\le\theta_1<1$ and $A,C>0$ be fixed. Let $X<n\le2X$, $L=\log X$, $P=n+k$, $Q=n+k^2$, and use exactly [A140](pass-140.md)'s legal classes, $\pi_m(n)$ and infinite singular series $\mathfrak S(n)$. Outside $O(X/L^C)$ starts, **simultaneously** for
$$
 X^{\theta_0}\le K\le X^{\theta_1},\quad
 I\subset[K,2K]\ \text{an interval of length }H\ge K/L^A,\quad
 m\le L^A,\quad t\bmod m\ \text{legal for }n,
$$
we obtain the internal asymptotic
$$
 \boxed{\displaystyle
   \#\{k\in I\cap\mathbb Z:k\equiv t\bmod m,\ P,Q\ \mathrm{prime}\}
     =(1+o(1))\frac{H\pi_m(n)\mathfrak S(n)}{2L\log K}.}              \tag{2}
$$
In particular $m=1$, $\theta=.99995$, $K=X^\theta$, $I=(K,2K]$ gives the [handoff 140](handoff-140.md) target $K\mathfrak S(n)/(2\theta L^2)$ up to relative $o(1)$. These are actual Sun witnesses since $2K<n$ eventually. The same formula with $H=K$ holds for the prefix $0\le k\le K$. This concerns **counts**, not a record for the least witness. The proof uses a short-interval prime preprint and is ineffective. It does not exclude even one preselected row from the exceptional set.

### Uniformity of the two-scale replacement

First allow a single fixed scale $K$ anywhere from $X^{\theta_0}$ through $2X^{\theta_1}$. Put $\theta=\log_X K$. The proofs of [A141 (2)](pass-141.md) and [A142 (2)–(3)](pass-142.md) are uniform on this slightly enlarged range, as follows.

* Both $R=X/K$ and $K$ have fixed power lower bounds, $R\le K$ and $R^2\le X$. The strip count $KRM=XM$, the determinant of the lattice with errors $\lambda R$ and the bounds $M_2\gg\lambda\min(K/D,R)$, $D\ge X^\epsilon$, all have uniform margins on A141's Type II range. For A142's first crossing take $\epsilon=\theta_0\eta/3$. The spectrum thresholds and fixed number of concatenations can be chosen once. The same is true of all multiplicity, endpoint and padding constants.
* The local intervals in A141 and A142 have lengths comparable to $K$, starting at $\asymp X$. They meet [Teräväinen, Theorem 1.1](https://arxiv.org/pdf/2610.03707v2#page=2) with margin $(\theta_0-5/8)/2$ for large $X$. The cyclic lifts only require fixed-order norms. The level $z=L^B$ is chosen after the required accuracy and fixed order. The bound is not asserted at $\theta=5/8$.
* For $k\equiv t\bmod m$ expand the class in normalized characters of $P-n-t$ and absorb the $n$ phase into $f$. A142's maximal proof allows every additional linear modulation because the Fourier supremum and additive large sieve are translation invariant. A141's argument for modulated $g$ is identical: the local cube estimate uses norms of order at least two, invariant under linear modulation on lifted cubes. The absolute coefficient cost is one. Partial summation allows any fixed log derivative costs in $\phi(k/K)$.
* The $\kappa$ of [A143](pass-143.md) stays bounded below by a fixed positive number, so the power savings there and the normalization $G\gg_{\theta_0,\theta_1} L$ of [A144](pass-144.md) are uniform. That square comparison used $X>K$ with a power gap, **not** the endpoint $X=K$ or an extension of a model past its published support.

### Subtract the actual debit on the same rows

For fixed $0<\eta<10^{-4}$ use precisely A144's $b_\eta,b_\eta^*$ at $Y=K^2$, $Z=Y^{1/2-\eta}$. On the entire support the identity
$$
                   1_{\{Q\ {\rm prime}\}}=b_\eta(Q)-b_\eta^*(Q)
$$
is exact, including repeated prime factors. For a finite family of at most a fixed log power of smooth tapers $0\le\phi\le1$ as in A143, let $I_\phi=\int_{k>0}\phi(k/K)\,dk$. A142's arbitrary-mask estimate and Markov allow the substitution $\Theta(P)\to C_z(P)$ against $b_\eta$ with error $O(KL^{-J})$ per test and row off an arbitrarily small inverse-log fraction. Take the same sufficiently large fixed $B$ for this step and A144 (2), using their common normalization. For $b_\eta^*$ do **not** assume this substitution: use the positive estimate A144 (3) with the genuine $\Theta(P)$.

Thus by A144's two scalar evaluations, on the remaining rows, writing $\sum'$ for the class,
$$
 \sum'\phi(k/K)\Theta(P)1_{\{Q\ {\rm prime}\}}
   =\frac{2\pi_m(n)S_*(n) I_\phi}{2\log K}
     \left(1+O_{\theta_0,\theta_1}(\eta)+O_{\theta_0,\theta_1}(L^{-1/20})\right)
       +O(KL^{-J}).
$$
The displayed relative constants are independent of fixed $\eta$; thresholds and additive errors need not be. Here $\pi_m\ge1/m$ and $S_*\gg1/\log L$. Apply [A140 (3)](pass-140.md) once to replace $2S_*$ by $\mathfrak S(n)(1+o(1))$ off the required exceptions. This comparison depends on the starts, not the offset scale.

### No union over uncountably many windows

For the fixed scale first allow intervals of length $\ge K/L^{A'}$, $A'=2A+6$. Use a regular grid of step at most $K/L^M$ with $M>2A'+10$, and inner tapers for each pair of grid endpoints with transitions at that scale. There are $O(L^{2M})$ tests. Rounding an interval inward and tapering it costs $O(K L^{1-M})$ per row using only $\Theta(P)\ll L$ for the **actual** pair count. We never use a pointwise bound on $F_D$ at these edges. Take $J>2M$ and use $\log P=L+O(1)$ to remove the prime log. This proves the result with relative error $O_{\theta_0,\theta_1}(\eta)+o_\eta(1)$ on the fixed scale.

Apply this to the $O(L)$ scales $K_j=2^j X^{\theta_0}$ up to $2X^{\theta_1}$, with spare log powers for the unions. A requested interval splits into at most two pieces on adjacent dyads. Pieces shorter than $K_j/L^{A'}$ may be discarded even by the trivial site count since the requested main term is $\gg K/(L^{2A+2}\log L)$. On the others $\log K_j=\log K+O(1)$. Use an extra inverse-log power in the final exceptional estimate and a slow diagonal of fixed $\eta\downarrow0$ to absorb all fixed constants. This proves (2). For the prefix apply (2) on the slightly larger exponent range with lower endpoint $(5/8+\theta_0)/2$ to the dyads descending from $K$ down to length $K/L^{2A+6}$; their logarithms are $\log K+O_A(\log L)$ and the omitted prefix is negligible trivially.

This result does not place the exceptions off the square grid. Neither the pointwise weighted six-factor bill in B nor the signed adaptive variance in C follows by restricting this logarithmic deletion.

**Cross-lane checks.** [C144 (151)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9a6dace6685f99a94b8a8aaaf42e21823a978256/research/factor-geometry/pass-144.md) subtracts a truncated divisor sum on a different short-window residual. Its unbalanced five odd orders are not A139's four linear orders. Its (152) applies to every sufficiently large start but allows 42 factors in the quadratic partner; (2) above cannot erase that distinction. [B143](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/61016870f179102074b911cfbf0fd858adf5da42/research/pointwise-sieve/pass-143.md)'s synthetic measure rules out specified positive subset prices alone, not a signed average on a shell with deletions. A144 used a positive upper only for the narrow semiprime debit **after** an independent signed linear replacement.

**Mutual checks.** A2 checked the local ideal law, interpolation through the full norm exponent, two incident periods, smooth completion and physical nonunit error. A1 checked the uniform exponent margins, modulations, exact semiprime subtraction, short pieces, taper and diagonal. Signed: sun_r27_a1 and sun_r27_a2.

**Milestone 50/100 (+0).** The A2 council target is met as an internal deduction using a preprint. Even this stronger range can miss every square. A1's complementary spectrum and the every-start conjecture remain open.
