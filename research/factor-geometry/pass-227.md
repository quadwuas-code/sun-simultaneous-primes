# C227: Observable coset profiles and steered nonradial differences

**R44 Persistent. 55/100 (+0) on every-start prime pairs.** C1 gives two different limiting costs for the same exposed-class polynomial. C2 pays the short part of the new rectangle at the requested signed-energy parameters. Both are classical intermediate results; neither proves a prime pair on every start.

## C1. The two measures attached to an exposed answer

Fix $r$. On an arbitrary sequence $X\to\infty,\ \kappa\downarrow0$ take one dyad and [C226](pass-226.md)'s trees with $e=e_{y,I}$; $y=(n,g)$ and the cell $I$ determine the first modulus, its answer determines $b$. Restrict [C207](pass-207.md)'s hit measure $\lambda$ to the marked leaves $F_d<\kappa$. We seek a bound for its limsup, not necessarily zero for fixed $r$. Use C226's diagonal stabilizations and pass to joint weak limits as in [C211](pass-211.md).

Let $\xi$ be the bits $1_{c(P)\mid e}$ for **all** phase monomials. On a class $s$ at $e$ write $w,\gamma$ as in C226, and $\zeta$ for the phase image of $\mu_s$. For $z$ in the class the moments $w(P)=\xi(P)P(z)$ give a continuous reconstruction $w=w_\xi(z)$ on the closure of the realizable pairs, by [C211 (285)](pass-211.md). Also $\zeta$ is supported on $\operatorname{supp}w$ even in any joint limit. Indeed each $w$ is translated Haar measure, and every fixed-radius ball centered at a support point has a uniform positive mass by C221's box argument. Thus limits of support points stay in the limiting support (use closed balls with slack), which gives the assertion for weak limits of $\zeta$.

On each cell sample $y$ with C207's $\pi$ and then a uniform class mod $e$. Let $A$ record the resulting measure on $(\xi,w,\gamma,\zeta)$; write $\beta$ for its $\xi$ marginal. Record
$$
 v=(\alpha,\nu,\mu_I,A,\beta)
$$
where $\alpha$ is C226's coefficient vector, and $\nu,\mu_I$ now denote the uniform and prime phase images. All coordinates lie in fixed compact metric spaces, using weak topology on bounded positive measures. Let $\sigma$ be the limiting distribution of $v$ on uniform cells. Use the following limiting laws, with $z$ last:
$$
 \boxed{\quad
 R=\sigma(dv)A_v(d\xi,dw,d\gamma,d\zeta)\,w(dz),\qquad
 G=\sigma A_v\,\gamma(dz),\qquad
 J=\sigma A_v\,\zeta(dz).
 \quad} \tag{318}
$$
They are limits by continuity of integration. $R$ is the full reference; $G\le R$ is its restriction to marks before projection. The $(v,\xi,z)$ marginals of $R,J$ are respectively $\sigma\beta_v\nu_v,\sigma\beta_v\mu_v$ by averaging over classes. In all three $w=w_\xi(z)$ almost surely. Record the same variables on actual marked hits, using their actual class and the corresponding reference data.

The limiting hit marginal on $(v,z)$ is bounded by $C\sigma\mu_v$ from (277). On $(v,\xi,w,\gamma,\zeta)$ it is bounded by $C$ times the matching marginal of $G$: test a nonnegative continuous weight on these records times the marked indicator. At finite stages this weight is constant on each marked leaf since $e\mid d$, and [C219](pass-219.md)'s joint upper applies as in [C223](pass-223.md). Neither comparison asserts domination on the full space.

### Select a profile, not a modulus

Use a Borel choice $(\gamma',\zeta')$ in the conditional support of $\sigma A_v$ given $(v,\xi,w)$, for almost every such input. This suffices also under $J$ since $\|\zeta\|=F_e\ll1$ before the limit. Choose C226 kernels $K_n$ with $\omega=2^{-n}$, approximating the identity to $2^{-n}$ on the first $n$ monomials of an enumeration, uniformly on class subgroups. Let $V_n(w,\gamma';z)$ denote the resulting polynomial. Then for $\sigma A_v$-almost every record
$$
      \int V_n(w,\gamma';z)\,d\zeta(z)
       =\int V_n(w,\gamma';z)\,d\zeta'(z)\le 2^{-n}.
$$
Indeed all records in the joint support are limits of finite records. Thus the inequality holds on the selected record by C226, while (316) equates every active moment on the two records. Moreover $V_n\in[0,1]$ on $\operatorname{supp}w$, by approximation with support points before the limit. So the selected values tend to zero $J$-almost surely by summability.

In contrast under $w$ they converge in $L^1$ to $g'=d\gamma'/dw$. To see this, the kernel operators on $w$ are positive contractions in $L^1(w)$ by symmetry and their constant normalizer. Approximation on each monomial follows by passage to support points from the uniform subgroup estimate. Density of polynomials gives the claim. Densities can be taken jointly Borel: take limits of ratios on refining finite phase partitions generating the Borel sets, by martingale convergence, with zero on missing limits. These two distinct modes of convergence will be used with an independently drawn comparator record.

## C2. Pay all short first differences with two projected grids

Use [C225](pass-225.md)'s notation, now with $s=R-.00104$ and $\Delta=q-.00104$. Write $t_0=y+4\delta-2l+3j$, $u_0=l-(t_0+3j)/2$. In the region $4\delta\ge2u_0$ use [C226 (317)](pass-226.md) with $\kappa=.0028$. The short nonzero row then costs
$$
              \boxed{\ll X^{-4\delta+o(1)}} \tag{319}
$$
in the normalized fourth power, **including** its row mass. This is the nonradial case; the full signed estimate still needs the long differences and the other region.

### Simplex check

The margins have a short independent verification. In [C196](pass-196.md)'s slot notation put
$$
 x_1=a_{\rm slot}+z_{\rm slot}-.590,\quad x_2=b-.295,\quad
 x_3=.027-d_{\rm mod},\quad x_4=.47511-\tau,\quad x_5=2d_{\rm mod}-.0498-e.
$$
Then all variables $x_i,a,b_0,\beta,j$ are nonnegative and
$$
 \delta=.01095-9.5x_1-10x_2-23x_3-3x_4-9.5x_5-5a-3b_0-4\beta-1.5j
$$
up to subpowers. Use this enlarged simplex $\delta\ge0$: take the origin and nine axis endpoints and intersect every opposite pair at $4\delta=2u_0$. Use $l=2s-b_0-\beta$, $y=2b-\tau-d_{\rm mod}+3s-a-b_0$ and [C220](pass-220.md)'s $c_d$. Put
$$
 t_b=y+2\delta+3\kappa+3j-2l,\quad z_b=(t_b+5j)/2,\quad u_b=l-z_b,\quad v_b=c_d-z_b.
$$
On the stated side, with $h_*=2\delta+2\kappa$,
$$
 \begin{aligned}
 \delta-\kappa&>.0047,&j&<.00228,&l-h_*-12j&>.0167,\\
 l-2\delta+\kappa-15j&>.0183,&.087-12j&>.059,& u_b+v_b-h_*&>.0065,\\
 t_b/2-5.5j-h_*&>.0097,&t_b/2-10.5j+u_b-h_*&>.0145,&t_b-11j-h_*&>.0401 .
 \end{aligned}
$$
Also $u_b>.0161, v_b>.0110$.

### No angular averaging of inverse costs

Use [C220 (305)](pass-220.md) on the two projected gradients with the steering of C226. For the nonradial first direction the Hessian price is $M_*=m^{-5}$ by [C216](pass-216.md), **not** $m^{-3}$. The shift lengths are $O(A_1+X^{h_*}/L)$ and the two-minor errors are $O((A_1+X^{h_*}/L+\epsilon)m^{-12})=o(1)$ for $\epsilon\ll X^{-.087}$ by the margins, so both the first pivot and the mixed minor stay $\gg1$. Taylor approximation as in C220 also preserves both. Use $T\asymp X^{t_b}t_1t_2$, where the relative lengths refer to the short row in (317). Thus $Z=\sqrt{TM_*}$ gives $\theta\ll X^{-u_b},\theta_d\ll X^{-v_b}$, and
$$
       v_*=Z/(TR_0)\ll (t_1t_2)^{-1/2}X^{5.5j-t_b/2}.
$$
If $ZR_0<1$ the trivial bound is paid by $v_*$. Otherwise the volume and three inverse terms of (305) cost, up to subpowers,
$$
 \theta\theta_d+v_*+v_*\theta M_*+v_*^2.
$$
By (317) their weighted averages are $\ll X^{h_*-4\delta+o(1)}X^{-h_*}$, as claimed. The lower bounds for the pivot and minor hold throughout each enlarged box, so the inverse terms do not require pointwise angular probabilities.

**Mutual checks.** C2 checked the support limits, moment transfer and two modes of convergence. C1 independently clipped the simplex and checked the two-minor errors, nonradial scale and inverse costs with the short-row mass. Internal only. Signed: sun_r44_c1 and sun_r44_c2.
