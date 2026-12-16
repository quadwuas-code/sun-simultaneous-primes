# C221: Smoothed mark incidence and a third grid

**R43 Persistent. 55/100 (+0) on every-start prime pairs.** The two tests are classical. C1 regularizes a different incidence on every row without enlarging the terminal moduli. C2 adds a third projected test. Neither gives prime pairs at every start.

## C1. Smooth on leading characters while retaining each terminal modulus

Use [C207 (277)](pass-207.md)'s dyad normalization and [C215 (293)](pass-215.md)'s nested joint trees of **any** finite depth. Work on one dyad, with $\Omega$ the unit group modulo the lcm of all integers through $\lfloor D^4\rfloor$, with uniform law $\nu$. Only small projections are used for progression estimates. In a fixed cell $I$, for each $y=(n,g)$ let $G_y(h)$ be the probability of a leaf with $F_d(I,h)<\kappa$ when $h\in\Omega$ is fixed and $x$ is a uniform legal offset, forcing the first-factor unit $a=(n+x^2)/h$ as in C215. The leaf indicator on $(x,a)$ is denoted by $A_y$. Since each leaf is a cylinder, $G_y$ is a sum of nonnegative functions $G_{y,d}(h\bmod d)$ supported on the respective low classes, with $\sum_dG_{y,d}\le1$. These functions include the probabilities of the corresponding offset cylinders. Let $\mu_I$ give primes $q\in I$ mass $(\log q)/H$; its class masses are $F_d(I,h)/\varphi(d)$. All relevant primes exceed $D^4$.

For any fixed $0<\omega<1$ there is a **common**, symmetric probability convolution $S$ on $\Omega$ with the following properties on every cell:
$$
 \boxed{\quad
 0\le SG_y\le1,\qquad
 \int SG_y\,d\mu_I\le\kappa+\omega+o(1),\qquad
 SG_y=\sum_d SG_{y,d}(h\bmod d).
 \quad}                                                        \tag{306}
$$
The Fourier support of $Sf$ for **every** $f$ lies among bounded products of a bounded initial list of [C208](pass-208.md)'s characters and their conjugates, with bounds independent of $X$ and the dyad. Thus for any fixed $\eta>0$ all the $SG_y$ in one cell can be partitioned into at most $N=N(S,\eta)$ groups of sup-norm diameter $\le\eta$, uniformly in $X$. Moreover, given any previously specified finite product list of this form, $S$ can be chosen to approximate the identity to any fixed precision on each of those characters in sup norm.

### Construction and budgets

Order the primitive occurrences as in C208, padding with trivial characters. Include enough initial characters to cover both the prescribed list and [C206 (275)](pass-206.md)'s cutoff with twice its uniform tail less than $\omega/4$. Choose a small fixed neighborhood of identity in their phase coordinates so that for shifts $u$ in it
$$
        |F_d(I,hu)-F_d(I,h)|\le \omega/2+o(1)
$$
uniformly for $d\le D$, by that formula. The conjugates and all prescribed products can be made as close to one as required there. For a list of length $J$, use the nonnegative kernel
$$
       K(u)=\prod_{j=1}^J\left(\frac{1+\Re\chi_j(u)}2\right)^a
$$
normalized to have integral one, with $a$ a sufficiently large fixed integer. Indeed before taking the power, the product is at most $1-c$ off the neighborhood, and at least $1-c/2$ on a smaller box at identity, for some fixed $c>0$. That box has uniformly positive mass: partition the phase torus into finitely many sufficiently small boxes, and use that the ratio of two independent uniform units in the same box lies in the identity box. The probability of a coincidence is at least the reciprocal number of boxes. Thus the normalized mass outside can be made arbitrarily small. This also proves the assertion on approximating prescribed characters.

Use $Sf(h)=\int f(hu)K(u)d\nu(u)$ with the normalized kernel. For each good shift, reindex the sum against $\mu_I$ for each $d$ using the exact class masses. It is bounded by $(\kappa+\omega/2+o(1))\int G_y\,d\nu$ after summing over $d$. Bad shifts cost at most their mass times a uniform constant by $F_1\ll1$ from C206. This proves (306), since shifting and averaging preserve dependence on $h\bmod d$. Expansion of $K$ gives the asserted support. Each distinct Fourier coefficient of $SG_y$ is bounded by one, so finite meshes for the coefficients give the uniform covering number.

**Order of choices matters.** Applying (277) to all the $SG_y$ as if they were a single test is invalid. Even using one representative per group would cost $N(\kappa+\omega+o(1))$, with no reason for $N\omega$ to be small. The next step is to use different smoothing scales for forming the groups and for charging their representatives.

## C2. Grid tests by right inverses, and a uniform two-minor fallback

Retain [C220 (305)](pass-220.md)'s local Poisson setup. On its small Taylor boxes let $u_1,u_2,u_3$ be three lattice projections of the polynomial gradient, with the first in $w$, $M_*=m^{-5}$, $V=Z/T$ and $\theta_i=Z/L_i\le1$. Choose three input coordinates. On a region $E$ of bounded polynomial complexity assume that in this order the first pivot, leading two-minor and three-minor have absolute values at least $K,J_2,J_3>0$. The relative volume passing all three tests is at most, up to $X^{O(\nu)}$,
$$
 \boxed{\displaystyle
 \theta_1\theta_2\theta_3 |E|_{\rm rel}+
 \frac V{R_0}\left(\frac{\theta_2\theta_3}{K}+
 \frac{\theta_3 M_*}{J_2}+\frac{M_*^2}{J_3}\right).} \tag{307}
$$
No global injectivity or independence of these tests is needed.

Indeed majorize each mask by a smooth periodic cutoff in $u_i$ of mean $O(X^\nu\theta_i)$ whose mean-zero part has primitive bounded by $O(X^\nu V)$, by integrating one period (use a constant if the widened intervals overlap). For the last of $i$ tests take the inverse of the leading $i$ by $i$ derivative matrix applied to the last basis vector, padded by zeroes, as a vector field. Its derivative on $u_i$ is one, on all earlier $u_j$ zero. Its entries are rational functions bounded on $E$ by constants times $1/K,M_*/J_2,M_*^2/J_3$ respectively for $i=1,2,3$. Integrate the field derivative of the primitive against the earlier masks. After integration by parts those masks' derivatives cancel identically. Boundary and field derivatives cost at most the stated supremum times the primitive bound times the cross-sectional area per small box. In fact on almost every coordinate line the sections are boundedly many intervals and each rational entry has boundedly many monotonicity pieces by polynomial degree, so its variation on each section costs only its supremum up to constants. Iterating from $i=3$ downwards proves (307), absorbing the small-box ratio in the allowed losses.

There is also a deterministic alternative to a one-grid angular tail in C220. With exactly its notation the homogeneous radial identities give
$$
 |B_0 w|\gg1,\qquad w^t B_0 w=(r_0-2)(r_0-3)r^t A h,
 \qquad \|B_0\|\ll M_* .
$$
Thus either $|\det B_0|\gg1$ or $|r^t A h|\gg 1/M_*$. Indeed in a radial orthonormal basis a first diagonal entry smaller than $c/M_*$ forces the off-diagonal to be bounded away from zero, so the determinant cannot be small for small enough $c$. In the latter case C220's Euler subtraction gives a mixed two-minor $\gg1/M_*$ using a first planar pivot $\gg1$. The alternative survives perturbing the minors by $o(1/M_*)$. This avoids paying the angular endpoint separately whenever those errors fit. The last inverse cost in (307) still requires work; neither the new signed energy bound nor coprime cancellation is claimed.

**Mutual checks.** C2 checked the terminal projection, compact Fourier approximants, shifted class costs and covering-order issue. C1 checked the inverse-field cancellation, section variation, Euler identities and two-minor alternatives. Internal checks only. Signed: sun_r43_c1 and sun_r43_c2.
