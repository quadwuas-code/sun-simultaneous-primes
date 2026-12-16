# C203: Balancing ramified classes and counting failures by center motion

**R39 Persistent. 55/100 (+0) on every-start prime pairs.** Both results are classical. C1 removes the arithmetic restrictions on the prescribed moduli using a reversible lattice construction. C2 reduces the exceptional count for the smooth operator by retaining both congruences while varying the center. Neither count supplies a prime pair at every start.

## C1. Remove the loss at primes shared with the start

Classically [C201 (265)](pass-201.md) holds on **all** dyads with any prescribed $1\le d_T\le M^{.000001}$. No squarefreeness, oddness or coprimality to the row is needed. In particular replace $H(d,n)$ in [C202 (267)](pass-202.md) by an absolute constant. All previous deletions, band dependence, spacing $M/R$ and the surviving count are retained. The issue is real: on a **single** form a prime dividing $n$ can force one square class for the larger prime. We average over the actual forms of the fixed determinant, not over starts.

### A weighted bound for every prescribed pattern of signs

Use the classes and $D_B$ of [C197](pass-197.md), taking all proper classes with primitive form $\gcd(a,2b,c)=1$. Let $\mathcal L$ be **any** set of odd prime divisors of $n$, and $m=|\mathcal L|$. At each $\ell\in\mathcal L$, the reduction of $B$ has rank one by primitivity and determinant $n$. Thus $F_B$ modulo $\ell$ is a nonzero scalar times a linear form squared. The Legendre symbol of any unit it represents is a well-defined sign $\epsilon_\ell(B)$ independent of the representative. For each vector $\epsilon$ we claim
$$
 \boxed{\displaystyle
   \sum_{[B]\ {\rm primitive}:\ \epsilon(B)=\epsilon} D_B
                      \ll 2^{-m} Z_0/L .}                            \tag{269}
$$
Here $Z_0=\sqrt n$. Indeed the sum **without** signs is $\ll Z_0/L$ by C197 (257), including irregular classes by their count and $D_B\le1$.

Consider signs $\delta_\ell$ on $\mathcal L$ with
$\prod_{\ell\in\mathcal L}\delta_\ell^{v_\ell(n)}=1$.
There are at least $2^{m-1}$ choices. Extend by $+1$ on all other odd prime divisors of $n$. Choose an auxiliary prime $t>z$, $t\nmid 2n$, with $t\equiv1\bmod8$ and $(\frac{t}{\ell})=\delta_\ell$ for all odd prime divisors of $n$. This uses CRT and [Dirichlet's theorem, Thm 18.1](https://math.mit.edu/classes/18.785/2021fa/LectureNotes18.pdf#page=1), with **no** size estimate on $t$. By [quadratic reciprocity, Thm 3.1](https://math.mit.edu/classes/18.782/2013fa/LectureNotes3.pdf#page=1) and the supplementary laws, $(\frac{-n}{t})=1$.

View $B$ as a metric on an oriented rank-two lattice $V_B$. Modulo $t$ the nonsingular binary form has exactly two isotropic lines, by diagonalization and the square condition. Choose either line per source representative, and let $W$ be its preimage in $V_B$. This sublattice has index $t$ and every inner product on it is divisible by $t$, since its reduction lies on the line. On $W$ divide the metric by $t$ to obtain an integral positive form $B'$ of determinant $n$: the two determinant multipliers are $t^2$ and $t^{-2}$. At every prime other than $t$ this is an invertible local basis change and a unit scaling; at $t$ primitivity follows from the determinant. Thus $B'$ is primitive, $D_{B'}=D_B$ because $t>z$, and $\epsilon(B')=\delta\epsilon(B)$.

There are at most two source classes for one output class at fixed $t$, without assuming its automorphism group trivial. In $W$ with metric $B'$, the sublattice $tV_B$ has index $t$ and reduces to an isotropic line. Restrict to it and divide the metric again by $t$: the oriented map $x\mapsto tx$ identifies the result with the original lattice. Transport to any output representative; its two possible lines thus recover every source class. Each sign vector $\delta\epsilon$ therefore carries at least half the weight of the original vector $\epsilon$. Sum over the distinct vectors and use the total bound to obtain (269). Regularity was **not** imposed on the auxiliary images.

### Cancel the local concentration, not the semiprimes

Apply (269) with $\mathcal L$ the odd primes dividing $(d,n)$. In the smaller dyads of C202 any class furnishing an actual hit must be primitive: the content divides the represented prime $p$, but also divides $a\le 2 Z_0/\sqrt3=o(p)$. For $\ell\in\mathcal L$, both $p$ and $q$ are units there and $pq\equiv k^2\bmod\ell$. Hence $\epsilon_\ell(B)=(\frac{p}{\ell})=(\frac{h}{\ell})$. Restrict the classes accordingly **before** the upper sieve. The regular-class main term of C202 is bounded by
$$
 \ll \frac{A\,G(n)}{Z_0 R^2\varphi(d)}\,4\cdot2^m
                \sum_{[B]\ {\rm primitive}:\ \epsilon(B)=(\left(\frac{h}{\ell}\right))_{\ell\in\mathcal L}} D_B
 \ll \frac{A\,G(n)}{R^2 L\varphi(d)},
$$
where the vector denotes the Legendre signs. The error and the irregular-class bound in C202 already fit this scale. This proves the asserted improvement; apply the same class-cell charging on both ranges. It gives no lower estimate for the number of prime pairs.

## C2. Combine center motion with the new uniform bound

At each fixed remaining dyad the number of starts failing [C200](pass-200.md)'s actual operator threshold $\mathcal A(n)\le X^{.00001}$ is at most
$$
 \boxed{\displaystyle X^{.005189+o(1)}\text{ per interval of length }X/\Lambda,
  \qquad X^{.264867+o(1)}\text{ in }(X,2X].}                    \tag{270}
$$
The global count is **not** the local count times the number of intervals. It uses the mean over continuous centers of the complete unit-root energy itself. Neither count concerns exceptions to the prime conjecture.

Write $\lambda=\sqrt{y/(CUTZ)}$ for the center parameter as in [C197](pass-197.md), with $y\asymp X$. Fix a compact positive interval of $\lambda$ containing all relevant centers with a fixed margin. Take C200's common Fourier modes, including the residual smooth dependence on signed $h/H_0$ as in [Council 200](handoff-200.md). Only the phase $e(\lambda\xi_{jj'})$ need depend on $\lambda$ within each mode; all other dependence is removed by the summable envelope uniformly on this interval.

Let $\mathcal U(\lambda)$ be the sum with these nonnegative envelope weights of
$$
   H_0\,\mathbb E_{f\ne f'}\sum_{(t,t')}\sum_{a,b\ {\rm units}}
                \|P^{(t,t')}_{ab}(\lambda)\|_{\rm HS}^2.
$$
This majorizes the signed energy up to subpowers by Cauchy, not by deleting off-diagonals. By [C202](pass-202.md), $\sup\mathcal U\ll X^{.005209+o(1)}$. We show $\int\mathcal U\,d\lambda\ll X^{-.099533+o(1)}$.

### Keep both congruences in the curved spacing count

For one label use [C199](pass-199.md)'s two-root transform. In the integrated square of the residue sums the second site $(k,k')$ must have $k\equiv j\bmod f$, $k'\equiv j'\bmod f'$. The kernel is $\ll\min(1,1/|\xi_{jj'}-\xi_{kk'}|)$ by integration. At difference at most $Z$ set $J_1=J/D$, $D_1=\lfloor(J_1/\eta)^{1/3}\rfloor$. For each first site, use [C198](pass-198.md)'s $a,F$ and write $k=j+fm$. Then
$$
   \left|\frac{k'-j'}{f'}-G(m)\right|\ll J_1\eta Z/\Lambda,
   \qquad G(m)=\frac{F(j+fm)-j'}{f'} .
$$
The first expression inside the absolute value being compared with $G$ is an integer. On an enclosing interval of length $O(J_1)$, $G'=(f/f')a^3+O(\eta)$ and $|G''|\asymp\eta/J_1$.

Thus the C198 Fejér argument works with $J_1$ replacing $J$: $J_1\eta^2=o(1)$, the leading slope is still linear in $c'/C$ with derivative of size one up to constants at fixed $c$, and $C\eta\gg X^{.0004}$. Indeed for $1\le l\le D_1$ the second derivative estimate is needed only on $O(l\eta)$ of the grid, and the other first-derivative costs average $O(\log X)$. The majorant, uniform in the first site before cofactor averaging, consequently counts on average at most
$$
        X^{o(1)} J_1(J_1\eta Z/\Lambda+1/D_1)
$$
second sites, using length for widths bounded below. There are $O(N_*)$ first sites. Multiply by $ff'$ from the transform, divide by $N_*^2$ and sum the kernel on doubled $Z$ starting at one. This costs $\ll X^{o(1)}(1/\Lambda+1/(J_1\eta D_1))$ relative to the squared trivial scale $X^{2R}$ including labels. At the [C196](pass-196.md) vertices, $\log_X(J_1\eta D_1)-2R\ge.099533+o(1)$ and $\log_X\Lambda-2R\ge.2976+o(1)$, as needed.

### Integrate only after absorbing the repeated-root cost

Let $K(\lambda)$ count the failures with $|n-y|\le X/\Lambda$. For $K>0$ use C200's envelope, subpower root coefficients and multiplicity estimate in Cauchy over moduli and root pairs. This gives
$$
    X^{.00002}\ll X^{o(1)}\mathcal U(\lambda)(1/K+1/D^2),
$$
absorbing the $X^{-.077+o(1)}$ norm errors first. By the supremum bound the second term is negligible. Therefore $K(\lambda)\ll X^{-.00002+o(1)}\mathcal U(\lambda)$, giving the local assertion. Each exceptional start contributes $\gg1/\Lambda$ to $\int K(\lambda)\,d\lambda$. The integrated bound and $\Lambda\ll X^{.36442+o(1)}$ prove (270).

**Mutual checks.** C2 checked C1's sign changes, primitivity and two-to-one reverse. C1 checked C2's two congruences, scaled derivative estimate, uniform envelope and center integration. Internal only. Signed: sun_r39_c1 and sun_r39_c2.
