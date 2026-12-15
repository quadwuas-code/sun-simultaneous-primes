# B133: Sparse shared frequencies and a one-prime moment criterion

**45/100 (+0).** B1 controls the averaged large spectrum of each high-half lattice direction individually. B2 reduces two signed sums to high moments for one marked coordinate at a time. Neither argument assumes that the original directions or marked terms are independent.

## B1. The mixed lattice directions have few shared large frequencies

Use [B132](pass-132.md)'s eight multisets $S$, choosing $p,q$ independently throughout their dyadic interval, then $h,r$ as there. For either $S_0$ or **any one** $S_{i,e}$ define
$$
       A_S(\xi)=\mathbb E_{p,q,h,r}
          \left|\mathbb E_{x\in S} e(\xi x)\right|^2,\quad
              e(t)=\exp(2\pi i t).
$$
Keep $\lambda=L^{-C}$. For some $c=c(\epsilon)>0$, $X^{-c}\le\delta\le1$, put $H=(2/(\delta\lambda))^{C_0}$ for a sufficiently large absolute constant $C_0$. Then
$$
       \boxed{\quad A_S(\xi)\ge\delta\quad\Longrightarrow\quad
        1\le j\le H,\qquad \|j\xi\|\le H/X
                         \quad\text{for some integer }j.\quad}       \tag{A}
$$
Here $\|\cdot\|$ is distance to an integer. In particular among the dual frequencies of the cyclic group in B132 there are $O(H^2)$ possibilities. This is a bound on **shared spectrum**, not an estimate for the original box using just one draw of its dependent directions.

### An elementary spacing observation

In the proof $K$ may increase at each occurrence and denotes a fixed power of $2/(\delta\lambda)$ times an absolute constant. Take $c$ sufficiently small so the finitely many such losses are absorbed by the fixed power slacks below. If at least a proportion $\omega$ of an interval of $N$ consecutive integers $t$ satisfy $\|t\alpha+\beta\|\le u$, with $N\gg\omega^{-2}$ and $u\ll\omega$ (sufficiently strong constants), there is a positive $j\ll1/\omega$ with $\|j\alpha\|\ll\omega^{-2}u/N$. Indeed take a gap $j\le 2/\omega$ between two solutions. If $v=\|j\alpha\|$ is nonzero, then $v\le2u$; on the $j$ progressions of step $j$ the count is $O((j+Nv)(1+u/v))$ by counting crossings of integer neighborhoods. All but the $ju/v$ term are absorbed, proving the claim. The case $v=0$ is immediate.

For $S_0$, geometric summation forces $\|q\xi\|\le K/M$ on $\gg\delta D$ indices $q$. The observation proves (A).

### Use the wider lattice on both coordinates

For the other sets discard pairs with $pq$ square, of proportion $O(D^{-1}\log(2D))$ by summing over the common squarefree kernel. Fix a remaining pair where the inner mean square over $h,r$ is $\gg\delta$, as happens for $\gg\delta D^2$ pairs. Put $\zeta=2q\xi$ and write
$$
                   B((a,s),(b,v))=pab-sv .
$$
Open the square in the $V$ average. The phase from $(1-e)v$ has modulus one. Taking absolute values after the $h,r$ means, the other factor is a square or fourth power of the absolute $U$ average, by the difference laws of $h,r,h+r$. Hence
$$
  \mathbb E_{w,w'\in V}
    \left|\mathbb E_{u\in U}e(\zeta B(u,w-w'))\right|^2\gg\delta .       \tag{A1}
$$

Regard the integer planes for $U,V$ as Euclidean lattices in coordinates
$$
   (A,E)=\left(\frac{pa}{\lambda X},\frac{p\theta a-s}{\lambda}\right),
 \qquad
   (B',F)=\left(\frac{pb}{\lambda X},\frac{p\theta b-qv}{\lambda}\right).
$$
Both sets are the points in the unit square $[-1,1]^2$ of their respective lattices. Choose an integer basis $u_1,u_2$ on the first and $w_1,w_2$ on the second whose scaled Euclidean lengths are $1/M_1,1/M_2$ and $1/T_1,1/T_2$, respectively, in increasing length order, with angle bounded away from zero and $\pi$. To obtain one, take a shortest nonzero vector (primitive), extend to a basis by Bezout and subtract its nearest integer multiple from the second vector; the projection has size at most half the first length. Thus
$$
 M_1M_2\asymp \lambda^2 X/p,\qquad
 T_1T_2\asymp \lambda^2 X/(pq),\quad T_1\gg\lambda X^\epsilon .
$$
Also $M_2\gg\lambda X^\epsilon$. Indeed the first vector has $|pqa^2-s^2|\ge1$ by nonsquareness, whereas the two linear factors bound this by $O(\lambda^2 X/M_1^2)$, giving $M_1\ll\lambda\sqrt X$. No lower on $T_2$ is required.

The bounded basis angles imply that each square is contained in a box in the respective integer coordinates of radii $O(M_i)$ or $O(T_i)$ and contains one of radii a small fixed multiple thereof. Therefore $|U|\asymp M_1M_2$ and $|V|\asymp T_1\max(1,T_2)$. In (A1), for $\gg\delta|V|^2$ pairs, both
$$
             \|\zeta B(u_i,w-w')\|\le K/M_i,\qquad i=1,2
$$
hold by geometric summation on the $u_i$-slices, which are intervals by convexity. Fix $w'$ and the second coordinate of $w$ by pigeonhole. On $\gg\delta T_1$ choices along the first coordinate, both inequalities hold. Apply the spacing observation in each, then multiply the two resulting denominators. With $A_i=B(u_i,w_1)$ there is $1\le j_0\le K$ such that
$$
             |j_0\zeta A_i-z_i|\le K/(M_iT_1),\qquad z_i\in\mathbb Z.
$$

### The mixed determinant gives an exact rational

Substitution gives
$$
 B(u,w)=\frac{\lambda^2 X}{p}
           \left(\frac{A F}{\theta}+\frac{E B'}{\theta}
                           -\frac{p E F}{q X}\right).
$$
The matrix in parentheses is uniformly invertible with bounded norm. As the normalized first basis has bounded angles,
$$
                   \max_i M_i|A_i|\asymp \lambda^2 M/T_1 .
$$
Therefore $|z_1 A_2-z_2 A_1|\ll K\lambda^2 M/(M_1M_2 T_1^2)\ll K/T_1^2<1$. The integer is zero. Since $u_1,u_2$ form a unimodular basis in the original integer coordinates and $w_1=(b,v)$ is primitive, $\gcd(A_1,A_2)=\gcd(pb,v)\mid p$. Using the larger **scaled** entry now gives
$$
       \left\|2q\xi-\frac{a_0}{j_0 g}\right\|\le K/M,\qquad
                                g\mid p,\quad 1\le j_0\le K.         \tag{A2}
$$
This is where the wider lattice in the first two shifts matters.

For $\gg\delta D$ values of $q$ there are $\gg\delta D$ such $p$. Fix one such $q$. For a fixed $j_0$ and $g\asymp G$ there are $O(1+K^3G^2/M)$ distinct admissible reduced fractions by spacing. To account for repeated representations, use the **reduced** denominator $d$ instead: $g'=d/(d,j_0)$ divides $p$, with $d\le 2KD$. For $g'\asymp G$ the same spacing bound applies, and a given reduced fraction accounts for $O(D/G)$ indices $p$. Summing over $j_0$ and dyadic $G>G_0$ costs
$$
                  O(K^4(D/G_0+D^2/M)).
$$
Since $D/M\ll X^{-2\epsilon}$, a sufficiently large fixed power $G_0$ of $2/(\delta\lambda)$ leaves a fraction with small denominator. Thus on $\gg\delta D$ indices $q$ we have $\|j q\xi\|\le K/M$ for some $j\le K$. Pigeonhole $j$ and apply the spacing observation again on $q$ to prove (A).

The next issue is joint: conditioning on the other directions can bias a single spectrum. An independent-copy concatenation is needed before using (A) for the original test.

## B2. Decouple every other marked coordinate with only a polynomial loss

Use the two signed tests of [B132 (B2)](pass-132.md). We give a criterion involving **one prime at a time**, not correlations of many different primes. Write $s=\lceil L^{.16}\rceil$, $f=\mathrm{id}$ or $|\cdot|^2$, $e=1$ or $2$ respectively, and
$$
               J_p=h_{p,f}/\mathcal B^e,\qquad
               Z=\sum_{p\in\mathcal S}J_p/p .
$$
Here $Z$ is a row error, not the wheel cutoff. The following estimate is for the complete CRT norm on $z$, with the fixed frozen data of one cell, lift and block:
$$
 \boxed{\quad
 \|Z\|_{2s}\ \ll\ (1+\log R)^2\,s\,
             \left(\sum_{p\in\mathcal S}
                          \|J_p\|_{2s}^2/p^2\right)^{1/2}.
 \quad}                                                               \tag{B}
$$
Thus, for example, it would suffice to have the single-prime estimate
$$
                         \|J_p\|_{2s}\le y^{1/4}                       \tag{B1}
$$
for each $p$ on each cell and class having a good witness. Here $y=\exp((\log L)^2)$ as in [B131](pass-131.md), **not** $\exp(L^{.110})$. One can equivalently use physical whole-class $2s$-th moments in this criterion, with a negligible additive error. We do not assume that (B1) follows from the good-start bounds.

### The derivative at an endpoint

Regard a coordinate as the entire primary component, including all prime powers. Each $J_p$ is a sum of functions involving at most $d=O(1+\log R)$ coordinates from $\mathcal S$: one pair of frequencies of denominators $\le D,R$ involves only their prime factors and possibly $p$ in the substitutions of B132; the square uses two pairs. Decompose by the commuting projections which average one coordinate or subtract its average. Every surviving component $J_{p,A}$ on the marked coordinates uses a set $A\subset\mathcal S$ with $p\in A$, $|A|\le d$, by B132 (B1). Unmarked coordinates can remain arbitrary.

Select a random set $U\subset\mathcal S$ by including each prime independently with probability $t$. For each $p\in U$, let $J_{p,U}$ be $J_p$ averaged on the coordinates of $U\setminus\{p\}$. Set
$$
 P(t)=\mathbb E_U\sum_{p\in U}\frac{J_{p,U}}p
     =\sum_{p,A}\frac{t(1-t)^{|A|-1}}p J_{p,A}.
$$
Then $P(0)=0$, $P'(0)=Z$. For each fixed $U$, condition on the complementary coordinates. The $J_{p,U}$ are now independent with mean zero in the respective $p$ variables. This is not true of the original $J_p$. Symmetrize by subtracting independent conditional copies, use independent random signs on the differences, and integrate back. The sign moment of $\sum\varepsilon_i a_i$ is bounded in $L^{2s}$ by $O(\sqrt{s})(\sum |a_i|^2)^{1/2}$: for real scalars expand and dominate by the Gaussian pairings, then split real and imaginary parts. Jensen, Minkowski on the squared sum and contractivity of the coordinate averages give
$$
              \|P(t)\|_{2s}\ll\sqrt{s}
                    \left(\sum_p\|J_p\|_{2s}^2/p^2\right)^{1/2}
$$
uniformly on $[0,1]$. The classical Markov polynomial inequality on this interval costs $2d^2$ for the first derivative, by scalar duality (rotate the maximizing functional and take its real part). Indeed at zero interpolate at $t_j=(1-\cos(j\pi/d))/2$ for $0\le j\le d$. The derivative weights have sign $(-1)^{j+1}$ by the product formula for the Lagrange basis, so their absolute sum is the derivative at zero of $-T_d(1-2t)$, namely $2d^2$ since $T_d(\cos x)=\cos(dx)$. This proves (B), even with $\sqrt s$ instead of $s$. In particular there is **no exponential-in-degree decoupling loss**.

### Why the physical sampling and the required moment order matter

Each $J_p$ has a representation by $W^{O(C+A)}$ individual terms of size $W^{O(C+A)}$ and periods $\le W^{O(C+A)}$ in $z$. This follows by expanding B129's two polynomials in B132 and, for the square, multiplying two expansions. The restriction of $z_p$ in the substituted argument uses at most a factor $p$ in the period. Complete averaging in $j$ or in lifts does not enlarge these bounds: each averaged summand is still a bounded periodic function of $z$ of the indicated period. Also $\mathcal B^{-1}=W^{o(1)}$. Hence the physical $2s$-th moment of $Z$, or of one $J_p$, differs from the complete one by at most
$$
                    (m/h) W^{O((C+A)s)}=X^{-\eta+o(1)}
$$
by paying each term's period separately, since $u+.16<1$. This step does not require $R^s$ to fit a sieve modulus budget.

Under (B1), (B) gives $\|Z\|_{2s}\ll L^{O(1)} y^{-1/4}$. Markov at $y^{-1/8}$ costs fewer than $\exp(-L^{.15})$ of the physical class, allowing exactly the simultaneous unions in B131, and more than enough saving for B132. Both powers $f$ use the same argument.

B128's positive quadratic comparison and B131 give $|J_p|\ll L^{O(1)}$ at **every good physical start**, since (B) of B132 uses only nonzero offset residues and the restricted linear norm is bounded. But deleting the other starts **inside** the norm in (B) generally destroys exact centering and small coordinate degree. Nor may a $W^{O(C+A)}$ pointwise bound on those starts be raised to the power $2s$ at the available exception rate. The remaining issue in this criterion is control of large one-prime moments on the whole class, not independence of a family of prime marks.

**Mutual checks.** B2 checked the mixed bilinear matrix, unbalanced bases, determinant, reduced multiplicity and spacing. B1 checked the degree support, endpoint derivative weights, conditional symmetrization, period budget and high-moment caveat. Signed: sun_r25_b1 and sun_r25_b2.
