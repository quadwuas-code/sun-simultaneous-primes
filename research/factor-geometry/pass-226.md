# C226: Transfer across exposed classes and steer the second shift

**R44 Persistent. 55/100 (+0) on every-start prime pairs.** C1 identifies which conditional prime moments a comparator may use. C2 tests the proposed product disks and supplies an alternative pair of planar shift sets. These are classical intermediate statements, not yet either full council target.

## C1. What can be transported between two different exposed classes?

Work on one dyad of [C221](pass-221.md). Order the primitive occurrences through $D^4$ as in [C225](pass-225.md); use the **bare** phases $z_j(h)=\chi_j(h)$, with padding trivial and the cell coefficients $\alpha_j=H^{-1}\int_I t^{\rho_j-1}\,dt$ recorded separately (zero on padding). The first $J$ terms in [C206 (275)](pass-206.md) then have uniform error $\delta_J+o(1)$, $\delta_J\to0$, by [C208](pass-208.md). For a unit class $s$ mod $e\le D$ let $w$ be its uniform phase law, $\mu_s=\varphi(e)\mu_I|_s$ its prime measure, also read in phase space. For any phase monomial $P$ (negative powers allowed) of conductor $c(P)\le D$,
$$
 \int P\,d\mu_s=w(P)-\sum_{j\le J}\alpha_j w(P\overline{z_j})
                              +O(\delta_J)+o(1). \tag{316}
$$
Indeed average $P F_{[e,c(P)]}$ on the class. The displayed sum needs **no additional conductor tests**: if $P\overline{z_j}$ is trivial on shifts fixing $s$, then $\chi_j$ factors through $[e,c(P)]$, and otherwise the moment vanishes. Thus two classes with matching limiting $(\alpha,w)$ have the same limiting prime moments on these monomials even if their moduli differ. This does not identify all prime moments.

Take the [C215 (293)](pass-215.md) tree at any nested depth, with $e$ now row-band-cell specific. On a given answer $s$ of $q\bmod e$, suppose the compatible marked leaves have $e\mid d\le D$ and a common $b=b_s\le D$ divisible by $e$ with $d/(d,b)\le D^{1/(2r)}$. Write $G$ for C221's marked probability over legal offsets on this coset; put $\gamma$ equal to its pushforward weight on phases under the uniform coset law, so $0\le\gamma\le w$. For a fixed C221 kernel $K$ **before normalization**, convolution on this coset has the form
$$
 V(z)=\frac{\int K(z\overline t)\,d\gamma(t)}
             {\int K(z\overline t)\,dw(t)}
              \quad(z\in\operatorname{supp}w).
$$
The denominator is constant there, uniformly positive by box coincidence. Extend $V$ as a polynomial using this same constant, equal to $\iint K(z\overline t)\,dw(t)dw(z)$. Each monomial with nonzero numerator coefficient has $c(P)\mid d$ for some compatible mark: integrate against its offset-averaged cylinder, using $e\mid d$. Any at most $2r$ such conductors consequently have lcm at most $bD\le D^2$. This extra saving leaves space for a **different** comparator exposure as well as the tested leaf.

As in C225, for each fixed $\omega>0$ choose $K$ giving $0\le V\le1$ on this coset and $\int V\,d\mu_s\le\kappa+\omega+o(1)$. This uses reindexing the marked cylinders under good shifts; no sum over answers is needed. The polynomial coefficients depend continuously on $(w,\gamma)$. On a sequence of dyads, stabilize by diagonal extraction the bits $c(P)\le D$ and the lcm tests above for every fixed tuple of monomials. Thus every **limiting** nonzero term retains its bits, and its prime integral can be transported by the moment identity. The next issue is to select one such polynomial from another row without counting all rows as separate prime tests.

## C2. A thin first rectangle with an adaptive second line

Use [C225](pass-225.md)'s boxes of side $R_0=c_*m^3$, the scales $L=X^l,L_d=X^{c_d}$ and the limiting Hessian $A(x)=\nabla_w^2Q_0(x)$ at $x=(w,d)$. The council's product disks of radius $P=X^{\delta-(l+c_d)/2}$ give the required $\gg X^{4\delta}$ shifts if both $LP,L_dP\gg1$ with sufficiently large constant. Indeed the two cell diameters are $O(1/L),O(1/L_d)$, so a constant enlargement suffices. At $s=R-.00104$ and the worst untolled [C196](pass-196.md) vertex, these two count exponents per axis are $.0134925,.0084075$. But the old uniform planar pivot does not extend to all joint directions. For first direction $(r,0)$ and second direction $(h_w,d)$, writing $r_0=2/5,s_0=-1/5$ for the separate degrees in [C217](pass-217.md), take
$$
 h_w=-s_0 w/(r_0-3).
$$
Then the entire limiting planar block vanishes: $\nabla_w^2 D_rD_{(0,d)} Q_0=s_0D_r A$ while $\nabla_w^2 D_rD_{(w,0)} Q_0=(r_0-3)D_r A$, with all directions frozen at the point. This does **not** disprove an averaged product-disk estimate.

Instead take $0<\kappa<\delta$, with a fixed gap from both endpoints, and put
$$
 A_1=X^{2\delta-\kappa}m^{-3}/L,\quad W_1=X^\kappa/L,\quad
 N_1=m^{-3}W_1,\qquad h_*=2\delta+2\kappa .
$$
Assume $A_1+X^{h_*}/L=o(R_0)$. Use a planar rectangle of length $A_1$ along the central radius $w_0$ and width $W_1$ for the first translation, taking all lattice points in it. In the normalized fourth power of [C214](pass-214.md) we may use the following split:
$$
 \boxed{\begin{array}{c|c|c}
 \text{first difference} & \text{second set} & \text{mass before terminal tests}\\ \hline
 \text{long} & \text{disk of radius }X^{2\delta}/L & O(1)\\
 \text{short, nonzero} & \text{steered line of } \lceil X^{h_*}\rceil\text{ steps}
    & O(X^{h_*-4\delta})
 \end{array}} \tag{317}
$$
The total diagonal cost is $O(X^{-4\delta})$. Each row's stated mass bound still holds up to subpowers after weighting by the inverse first powers of the two nonzero relative lengths, measured against $A_1,N_1$ respectively for the first difference and the full radius or line length for the second.

Indeed the first set has $\gg A_1 W_1 L^2\ge X^{2\delta}$ points by the fundamental cells. Its diagonal is squared, and the second translation may depend on the first difference: after removing that diagonal, Cauchy bounds the square of the weighted mean of absolute first correlations by the mean of their squares. For a large fixed $C_*$, call a first difference short if its length is at most $C_*N_1$. Its mass is $O(N_1/A_1)$ by the same cell count. More precisely lengths $\le t$ for $W_1\le t\ll A_1$ have mass $O(t/A_1)$ using the strip. For $0<t<W_1$ the nonzero mass is
$$
 \ll (t^2+t/L)/(A_1W_1)\ll t/A_1
$$
by [C214](pass-214.md)'s disk count (apply it to the difference vectors and compare with the rectangle's site count at the same lattice density). This proves the inverse moments by dyads since nonzero lengths are bounded below by an inverse power. The disk and line have their usual inverse moments and diagonal probabilities $O(X^{-4\delta}),O(X^{-h_*})$, respectively.

A long difference, reversing sign and rescaling by a bounded factor, has direction within $O((C_*^{-1}+c_*)m^3)$ of the current $w$. Thus [C222](pass-222.md)'s radial derivative saving still applies. For a short difference let $r$ be its unit direction. Round a sufficiently large fixed multiple of $A(x_0)r/|A(x_0)r|$ divided by $L$ to a lattice step, where $x_0$ is the central branch point. Its length is $\asymp1/L$ and its unit direction $h$ makes an angle at most $\pi/4$ with $A(x_0)r$. Throughout the enlarged box
$$
                    |r^t A(x) h|\gg1 .
$$
Indeed [C213](pass-213.md) gives $\|A^{-1}\|\ll1$ and $\|\nabla A\|\ll m^{-3}$, so the variation is $O(c_*)$. Consequently the planar pivot and a mixed two-minor are both $\gg1$ in the limit, by the radial contraction $w^t B_0 w=(r_0-2)(r_0-3)r^t A h$ and [C220](pass-220.md)'s Euler subtraction. The true displacement errors, nonradial Hessian price and all dyadic regimes still need to be paid.

**Mutual checks.** C2 checked the conditional moments, conductor support, lcm and limiting coefficient tests. C1 checked the product-disk obstruction, rectangle counts, adaptive Cauchy split and steering. Internal only. Signed: sun_r44_c1 and sun_r44_c2.
