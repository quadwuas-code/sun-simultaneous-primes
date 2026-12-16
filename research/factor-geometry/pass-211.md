# C211: First-answer wave laws and aligned cofactor lattices

**R41 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 encodes a row-specific arithmetic answer without recording all of its residues. C2 keeps two additional signed cofactor variables in a common strip chart. Neither council diagnostic is established here.

## C1. What can a row-specific first answer reveal?

In [C210 (283)](pass-210.md) allow $e=e_{y,I}\le D$ chosen after seeing $y=(n,g)$ at each dyad and cell. Keep every charge and overlap constraint. Use C210's removal of contexts of cost $>K_0$, which works without any common $e$ by the atomwise upper. Suppose the marked hits do not vanish uniformly. Use [C208](pass-208.md)'s sequence of dyads with $\kappa\downarrow0$, and assign each marked hit to **one** offending test. Thus the restricted measure $\lambda$ has mass bounded below and still enjoys [C207](pass-207.md)'s common prime domination. The object of this step is to represent the two different first answers without recording an unbounded residue alphabet.

Use C208's compact signature and wave spaces $\mathcal S,\mathcal Z$. For each monomial $P$ in finitely many $z_j,\bar z_j$, record the bit $u_e(P)$ indicating that the corresponding product character on the reference units factors through reduction modulo $e$. Use trivial characters for padded coordinates. With the cell fixed, $P(z)$ is a constant times that character. Orthogonality on the kernel of the surjective reduction therefore gives
$$
 \boxed{\displaystyle w_e(z)(P)=u_e(P)P(z),\qquad
 w_e(z)=\operatorname{Law}_{\rm ref}(z'\mid h'\equiv h\bmod e),\quad z=z(I,h).} \tag{285}
$$
Here $h,h'$ are reference units; actual larger primes also give such units. The bits for products matter: a product can descend when neither individual character does.

Record $\xi=(u_e,\mathcal S_e)$ with $\mathcal S_e=\{s(d):e\mid d,\ d\le D\}$ using the Hausdorff topology on nonempty compact subsets of $\mathcal S$. These records lie in a compact metric space (subsequential convergence of the sets follows by diagonalizing the occupied finite prefixes). On the closure of all realizable $(\xi,z)$, (285) defines a **continuous** probability measure $w_\xi(z)$ in the weak topology. Indeed subsequential limits exist, all monomials converge and they determine the measure by uniform polynomial approximation on $\mathcal Z$. Thus even a different row's projected law is available from its record and the common wave vector. This does not assert recovery of the whole first answer.

### Record the distribution of tests, not just the moduli

On a cell let $\nu$ be the reference law of $z$, $\beta$ the law of $\xi_y$ under C207's subprobability $\pi$, and $A$ the measure on $(\xi,w,s)$ obtained by sampling $y$ under $\pi$, then a uniform unit class $h_0\bmod e_y$, placing mass $b_d/K_0$ at $(\xi_y,w_{e_y},s(d))$ for each remaining tested modulus in this context. The sum of these weights is at most one. Record $v=(\nu,\beta,A)$ and let $\sigma$ be its distribution on uniform cells. Use weak limits as in [C209](pass-209.md), retaining notation. Push the prime measure to $(v,z)$ and the restricted hit measure to $(v,\xi,w,s,z)$. The geometric reference for the latter is
$$
 dG=d\sigma(v)\,A_v(d\xi,dw,ds)\,w(dz).
$$
Indeed, at finite stages the wave law given the initial class is exactly $w$ and all remaining weights and signatures were fixed in that context. Integration against the recorded measures is continuous for continuous tests, so this reference passes to the limit. In $G$ we still have $s\in\mathcal S_e$ (the set component of $\xi$), $w=w_\xi(z)$, and
$$
 G_{v,\xi,z}\le d\sigma(v)\,\beta_v(d\xi)\,\nu_v(dz).
$$
The last inequality follows before taking limits by bounding the total weight per class by one and averaging the conditional laws. Pairs with an independently sampled $\xi'$ from $\beta_v$ also remain in the domain of (285), by closedness.

The $(v,z)$ hit marginal is dominated by $C\mu$ since $v$ is fixed by the cell. On $(v,\xi,w,s,f_s(z))$ the hit image is dominated by $C K_0$ times the corresponding image of $G$, by C210's lift count with the single tested modulus, using the uniform approximation to $F_d$. In particular $\lambda$ is supported on $f_s(z)=0$. This is **not** a full domination on $(s,z)$. To finish one needs a second test whose signature can follow a different row's first answer, and a way to cover the resulting moving null sets.

## C2. Align the two strip lattices and the cofactor average

For the [C205](pass-205.md) signed square with its exact $L_k$, one may use [C206](pass-206.md)'s weighted Cauchy **after** the shared-prime convolutions. Thus $s=R-.0005045$, $S=X^s$ and an $O(X^{-2s+o(1)})$ cofactor mean for the single-label [C201](pass-201.md) energy $E$ suffice, giving $X^{.001009+o(1)}/g$ at fixed moduli. Assume $q>.0005045$; otherwise C205 suffices. Write $N=N_*$. We give an exact change of variables for the remaining test, retaining cofactor signs. No new exponent is claimed here.

Use the positive order of [C180](pass-180.md), interchanging the two inputs if needed. Smooth amplitudes varying arbitrarily with the two cofactors can first be removed from $E$ by Fourier expansion in the two strip coordinates and weighted Cauchy with a common summable envelope, as in [C200](pass-200.md). Keep a fixed enlarged smooth support and the rapid exponential. Divide modes by any needed fixed polynomial in their indices, taking correspondingly more derivatives for the envelope. By positivity extend to **all** integer cofactors on slightly enlarged dyads with fixed smooth nonnegative majorants. In this upper we do not impose coprimality. The multiplier of $\Lambda\phi_\eta$ is $\kappa (c'/C)^{-1/2}$ with $|\kappa|\asymp1$ independent of both cofactors by C180, for this label, physical center and fixed moduli.

Partition $c/c'$ by smooth windows of width comparable to $\eta$, centered at $\gamma$ of bounded overlap with derivatives of order $j$ bounded by $O_j(\eta^{-j})$. Set $A=(f/f')^3$, $\alpha_0=A\gamma$ and
$$
 d=(x,y)=\left(c'/C,(c/\gamma-c')/(C\eta)\right),\quad t=y/x,\quad
 H_d(z_1,z_2)=\left(z_1,\frac{z_2-tz_1}{1+\eta t}\right).
$$
Then $d$ ranges over a lattice $\mathscr C_\gamma$ of density $\gamma C^2\eta$, on a bounded set with $x\asymp1$. Both the full strip lattice and its residue-preserving sublattice at $\alpha=A c/c'$ are precisely the images under $H_d$ of the corresponding lattices $\mathscr L,\mathscr L_0$ at $\alpha_0$. This follows by substituting $\alpha/\alpha_0=1+\eta t$ into C180's strip coordinates. The maps and their inverses have uniformly bounded derivatives on these compact parameters.

Use regularly spaced centers. Let $B$ be the maximum of one and the ratios of natural to actual shortest lengths in these three lattices, with natural lengths $1/(C\sqrt\eta),1/\sqrt N,1/V_0$ respectively. Then $\eta\sum_\gamma B^2\ll X^{o(1)}$. Indeed for the cofactor lattice a relative length $\le r\le1$ requires $1\le |v|\ll r/\sqrt\eta$, $|u-\gamma v|\ll r\sqrt\eta$ for integers $u,v$ (for $v=0$ the nonzero vector is too long). There are $O(r^2/\eta)$ intervals of total length $O(r^2)$ by summing over $v$, so $\eta$ times the center count is $O(r^2)$. For the strip lattices the lengths at $\gamma$ are comparable throughout the window by $H_d$. Each central interval contains $\gg C^2\eta$ cofactor pairs on fixed enlarged dyads by $C\eta\gg X^{.0004}$ from [C189](pass-189.md); use its second moment and the planar dual rotation formula. Sum dyadically. The trivial $E$ bound therefore pays $B\ge S$.

On the other windows let $u,v$ be independent differences of disk shifts in $\mathscr L_0,\mathscr L$ of radii $S/V_0,S^2/\sqrt N$ as in C201. Write $f_d(z)$ for the fixed strip mode at $H_d z$ times $e(\Lambda\kappa x^{-1/2}\phi_\eta(H_d z))$, and $a(d)$ for the smooth nonnegative cofactor majorants including the window. Then the corresponding mean of $E$ on this window, normalized by $C^2\eta$, has square bounded up to constants by
$$
 X^{-4s+o(1)}+\mathbb E_{u,v}1_{u\ne0}\frac1{C^2\eta N}
 \sum_{d\in\mathscr C_\gamma}\sum_{z\in\mathscr L} a(d)\partial_v\partial_u f_d(z). \tag{286}
$$
Indeed C201's translation inside each class now uses the same shifts throughout the window. Remove the first zero difference at cost $X^{-2s+o(1)}$ before squaring, use Cauchy in $d,u$ with the displayed weights (bounded total normalized mass), then translate the full strip by the second disk and apply Cauchy on its enlarged support. Thus the entire second term is nonnegative, not necessarily any individual summand. Poisson in $z$ now leaves a signed sum over **both** $v$ and $d$ at fixed dual point and $u$. At C206's worst vertex their natural one-dimensional lengths have exponents $2s=.065811$ and $\log_X(C\sqrt\eta)=.059655$ up to rounding. The possible saving from this extra pair of variables remains to be proved.

**Mutual checks.** C2 checked C1's mixed moments, visibility projection, compact records and single-test domination with hidden first-answer dependence. C1 checked C2's shear and multiplier, second moments, weighted disk Cauchy and vertex lengths. Internal only. Signed: sun_r41_c1 and sun_r41_c2.
