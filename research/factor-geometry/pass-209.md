# C209: Cell-dependent arithmetic choices and a moving fourth derivative

**R40 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 permits different modulus choices in individual cells by a second comparison within each cell. C2 verifies a fourth derivative condition for the signed shift test. Neither supplies a prime pair on a prescribed row.

## C1. Let the modulus change from cell to cell

Keep [C208](pass-208.md)'s full setup. In an additional budget choose $d=d_{n,g,T,I}\le D$ **separately in each cell**, after seeing the row. For each compatible pair $(x,a)$ let $\mathcal D$ be any subset of the primes in that cell in the forced class $h=(n+x^2)/a\bmod d$. Put $b=1$ for a nonempty proper subset of those primes, $b=0$ otherwise. Delete the corresponding hits, leaving prime $Q$ alone. The same lower count holds on each of a fixed positive fraction of the sector, simultaneously for every such family with
$$
 \boxed{\displaystyle
 \sum_{T,g,I}\frac1{R U_{n,d}\varphi(d)}
 \sum_{x\in\mathcal X_{n,d}}\sum_{a\bmod d}^{*}
 \left(\varphi(d)\sum_{q\in\mathcal D}\frac1q+\frac{H b}{TL}\right)\le\varepsilon .} \tag{281}
$$
All constants may shrink. Full cells pay **only the actual prime charge**. For a common modulus and intervals as in [C204 (271)](pass-204.md), at most two cells per interval need the separate partial-cell charge. Arbitrary scattered sets of small reciprocal mass alone still do not qualify.

### Two independent signatures within a cell

Repeat [C208](pass-208.md)'s contradiction using [C207](pass-207.md)'s measures. Allow $d_{y,I}$ with $y=(n,g)$. This time the signature $s=s(d_{y,I})$ may be correlated with the cell. On each cell $I$ let $\nu_I$ be the distribution of $z(I,h)$ for a uniform reference unit, and $\alpha_I$ the subprobability of $s(d_{y,I})$ under $\pi$ on $y$. Record $v=(\nu_I,\alpha_I)$, a point of a fixed compact metric space of pairs of measures with the weak topology. Write $\sigma$ for the law of $v$ on uniform cells. Push $\mu$ to $(v,z)$ and the positive-mass restriction of $\lambda$ to $F_{d_{y,I}}<\kappa$ to $(v,s,z)$. Take weak limits as before, using the same letters; write $v=(\nu,\alpha)$.

In the limit the $(v,z)$ marginal of $\lambda$ is dominated by $C\mu$ by (277), since the cell, and thus $v$, is fixed by the actual prime $q$. Its $(v,s)$ marginal is dominated by $C\sigma(dv)\alpha(ds)$ by summing the first bound there. Introduce a second signature $t$ with law $\alpha(dt)$ given $v$ and set
$$
 d\lambda^+=d\lambda(v,s,z)\alpha(dt),\qquad
 d\mu^+=d\mu(v,z)\alpha(dt),\qquad
 dP=d\sigma(v)\alpha(ds)\alpha(dt)\nu(dz).
$$
These are also the weak limits of the corresponding augmented measures: integration against the recorded measures is continuous on continuous tests, by uniform approximation with finite sums of products.

The measure $\lambda^+$ is carried by $f_s(z)=0$ and gives zero mass to $f_t(z)=0$. For the latter, use domination by $C\mu^+$ on $(v,t,z)$. At each finite stage on a **single** cell and for each independent choice of $d'$, the prime mass with $F_{d'}<b_0$ is at most $b_0/J_T$ by the identity in C207. Average over the $d'$ giving $\alpha_I$, then sum over cells and use C208's uniform approximation and weak convergence. Also, under
$$
        (v,s,t,z)\longmapsto(v,s,t,f_s(z),f_t(z)),
$$
the image of $\lambda^+$ is dominated by $C$ times that of $P$. In fact at the finite stage fix both row-band choices and the cell. Apply (277) at the lcm of their two moduli to the test with $F_d,F_{d'}$ in place of $f_s,f_t$. The bound there holds separately at each atom, so choosing the moduli by cell costs nothing. Average and pass to the limit as in C208.

### Compare only nearby zero sets

For $\eta>0$ define the nonnegative Borel weight
$$
 w(v,s,t)=
 \frac{1_{\nu(Z_s\triangle Z_t)<\eta}}
      {\alpha\{t':\nu(Z_s\triangle Z_{t'})<\eta\}},
$$
setting it to zero at denominator zero. Measurability follows by integration of the jointly Borel indicators against the recorded measures. For each fixed $v$, separability in $L^1(\nu)$ as in C208 partitions signatures into countably many Borel pieces of diameter $<\eta$ in this pseudometric. Thus the denominator is positive for $\alpha$-almost every $s$, and the $\alpha(dt)$ integral of $w$ is one there. By marginal domination the same holds for $\lambda$-almost every $(v,s,z)$.

Apply the image comparison to $w\,1_{z\in Z_s\setminus Z_t}$, truncating before monotone convergence. The left integral is the full mass of $\lambda$ by the preceding null-set assertions. The right is at most
$$
 C\int w(v,s,t)\,\nu(Z_s\setminus Z_t)\,d\sigma(v)\,d\alpha(s)\,d\alpha(t)
 \le C\eta .
$$
Letting $\eta$ decrease to zero gives the contradiction. Maximizing separately in every row, band, dyad and cell now pays the low-density cells by C207's Markov step; the other full cells and all partial-cell fees follow from its joint upper exactly as in C208. The argument never assumes independence of the actual factors.

## C2. A fourth derivative survives on every retained chart

Use [C208 (280)](pass-208.md)'s notation. Tile the bounded annulus in $w$ by squares of side $m^8$. On each enlarged stationary chart and each square meeting the retained parameter domain, the integral in (280) is a sum of at most two terms
$$
  Y^{-1}B(w)e(Y Q(w)),\quad Q(w)=\Phi(z(w),w)-p\cdot z(w),\quad
  \nabla_z\Phi(z(w),w)=p,
$$
with total error $O(Y^{-1} X^{-.01})$. The root branches needed on the square extend over it, using smooth amplitudes zero off the original support. For each branch, $B$ has supremum and variation on any line segment in that square $\ll X^{o(1)}m^{-1/2}$. Take any five unit directions equally spaced modulo $\pi$, each allowed a sufficiently small fixed perturbation. For each square and branch, at least one of those directions $d$ satisfies throughout the square
$$
 \boxed{\displaystyle 1\ll |D_d^4 Q(w)|\asymp K\ll m^{-5}}\tag{282}
$$
for some branch- and square-dependent $K$. This is nonvanishing for the **moving** phase, not an estimate of the lattice sum yet.

### Quantitative stationary phase off the removed rays

On an enlarged [C178](pass-178.md) fold chart write $\Psi=\Phi-p\cdot z$. Whenever $|\nabla_z\Psi|\le c m^2$ for small fixed $c$, the least singular value of $\Phi_{zz}$ is $\gg m$. Indeed, the actual fold image is within $O(X^{-.089})$ of the limiting ray by C208. After eliminating one coordinate as in C178, the gradient image at the point is at distance at most a constant times the square of the remaining coordinate's distance from its fold, by Taylor at the zero of the reduced second derivative. That second derivative is comparable in absolute value to the latter coordinate distance and equals the Hessian determinant divided by a nonzero pivot. This proves the assertion since the image must be at least a constant times $m^2$ from the actual fold. The regular case is immediate. Moving $w$ by $O(m^8)$ preserves these margins on slightly enlarged charts.

There are at most two solutions by the same one-coordinate elimination. Every root needed near the amplitude support extends across the square by implicit differentiation with speed $O(m^{-1})$, staying within the chart margin. Distinct such roots are separated by $\gg m$ by Taylor and the singular-value bound. Insert smooth bumps of radius $R_*=Y^{-.42}$ about them. Outside their inner halves the gradient is $\gg m R_*$: otherwise the inverse map with derivative inverse $O(m^{-1})$ at a near-zero would give a root within $R_*/2$ by contraction (the derivative changes by $O(R_*)=o(m)$ there). Ten integrations by parts against the gradient cost $X^{o(1)}(Y m^2 R_*^2)^{-10}$, since each step costs at most $O((Y m^2 R_*^2)^{-1})$ including the cutoff derivatives. Inside each bump replace amplitude and phase by the central value and quadratic Taylor polynomial respectively, at integral cost $O(X^{o(1)}(R_*^3+Y R_*^5))$. Extend the quadratic integral by the same integration by parts on doubled radii $R\ge R_*$, at cost $O(X^{o(1)} R^2(Y m^2 R^2)^{-10})$ per annulus. All errors fit by C208's $Y$ range. The Gaussian integral gives $B$ equal to the amplitude at the root times $|\det \Phi_{zz}|^{-1/2}$ and a unit phase constant on the branch. Its first derivatives are $O(X^{o(1)}m^{-5/2})$, enough on segments of length $O(m^8)$.

### Use the gradient even where the critical value vanishes

First take $\Phi_0$. A stationary root at $w$ goes to $t^{2/5}z(w)$ at $tw$ for $t$ near one, by linearity in $w$ and homogeneity of degree $-3/2$ in $z$. The corresponding $Q_0$ thus has degree $2/5$ locally. Moreover $\nabla_w Q_0=\nabla D_{u/|u|}F_0(z(w))$ has magnitude $\gg1$ by [C202](pass-202.md)'s invertible Hessian and homogeneity (apply that Hessian to the radius). Therefore $D_w^3\nabla Q_0=(-3/5)(-8/5)(-13/5)\nabla Q_0$, with the direction fixed at the evaluation point. This gives a lower bound on the fourth derivative tensor even if $Q_0=0$.

Interpolate linearly from $\Phi$ to $\Phi_0$ at the center of a square. All fixed-order derivatives of the perturbation are $O(X^{-.089})$, so the root continues with the same inverse bound, moving by $O(X^{-.089}/m)$. Its $j$-th derivatives in $w$ are $O_j(m^{1-2j})$ for $1\le j\le4$ by implicit differentiation: apart from the isolated linear term, each product involving only root derivatives of total order $j$ has at least two factors, and lower total order also fits after the inverse loss. Since the interpolation derivative of the critical value is just the perturbation at the root, its fourth $w$ derivatives cost $O(X^{-.089}m^{-7})=o(1)$. This transfers the lower bound. The envelope identity $\nabla_wQ=\Phi_w(z(w),w)$ gives upper bounds $O(m^{-5})$ and $O(m^{-7})$ on the fourth and fifth tensors. A binary quartic is determined by its values in five distinct projective directions; compactness gives uniform recovery for the permitted directions. Choose the largest such fourth derivative at the center. Its change on the square is $O(m^8 m^{-7})=o(1)$, proving (282). The remaining step is a lattice sum, not an independent random-phase assumption.

**Mutual checks.** C2 checked C1's cell laws, weak continuity, independent-signature null set, pairwise comparison, Borel normalization and partial-cell fees. C1 checked C2's fold stability, stationary errors, homogeneity, root continuation and quartic directions. Internal only. Signed: sun_r40_c1 and sun_r40_c2.
