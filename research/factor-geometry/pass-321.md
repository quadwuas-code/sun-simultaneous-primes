# C321: Paying the low quadratic wedge and reproducing the linked angular square

**R56 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [C320](pass-320.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. A genuine upper on the low quadratic wedge

Keep [C311](pass-311.md)'s integer marks, $J=j(Q)\log Q$, $B=B_n^{\rm sh}$, and **all** restrictions of [C320 (478)](pass-320.md) on $\mathcal I$, including its midpoint, $\psi$, $\alpha=.000080625$, arity and least-prime gates. Let $\mathcal W\subset\mathcal I$ have $\omega(P)=2,\omega(y)=3$, with $y$-prime logs $x_1<x_2<x_3$ in base $X$ and $x_1+x_2\le d=.010$. Then uniformly eventually
\[
 0\le-\sum_{\mathcal W}J T_\psi<.0395 B,\qquad
 N_+\le D_{527}(\mathcal I\setminus\mathcal W)+.0395B+.000036B .
 \tag{480}
\]

**Exact support.** Write the two $P$ logs as $\theta\pm b$, $b\ge0$. Since $Q>4X^{1.05002}$ and $q\le X^{.011}$, one has $x_3>1.02902$. In [C318 (474)](pass-318.md), $a=(x_1+x_2)/2$ and $G(\theta-a)=0$ since $2a<\theta-.001$. The two raw terms $g(t-a),g(t+a)$ have disjoint positive supports $(0,2a),(-2a,0)$ and height at most $x_1$. Average their **sum** at $t=b+w$ against the same even $\psi(w)$; the smoothed supports need not be disjoint. Thus $0\le -\theta T_\psi\le x_1$. Nonzero charge requires $b<2a+.001$, so both $P$ logs exceed $.489$ and $-T_\psi\le2x_1$. This is a composite-$P$ calculation, not a restriction to linear primes.

**Count the marked sites.** Keep $q$ and the distinct actual primes $\ell_1<\ell_2$ with logs $x_1,x_2$. Impose the three quadratic divisibilities with $P$ a unit at each: complete density $\prod_{p\in\{q,\ell_1,\ell_2\}}(1-1/p)a_p$ by CRT. The target passes this test since $N$ is squarefree and $(N,q)=1$. All remaining primes of $P,Q$ exceed $X^R$, $R=.25199$, on nonzero support. For an upper discard the other tests except joint survival to this radius off the three marks. Apply [C304](pass-304.md)'s product-triangle square with the omissions of [C289](pass-289.md): the unit factors cancel, and deleting three primes above $X^\alpha$ costs $1+o(1)$ in the dual product. This gives $2/R^2$ in $B$ units before $J/L$ and harmonic marks, with (391)'s tolerance. The product $\ell_1\ell_2\le X^d$ determines the ordered pair, so total rounding including the weights costs $X^{.011+.010+2R+o(1)}=X^{.52498+o(1)}=o(B)$.

Under #384 the $a_p$ measures on each fixed log range converge to $dx/x$ as in [C319](pass-319.md). Fixed rectangles, then refinement across the null boundary, suffice; count the ordered wedge once, not twice and not with a further factorial. With $\kappa=1.05002$, the limsup of the charge in $B$ units is at most
\[
 (1+10^{-1000})\frac{4\kappa}{R^2}\log(.011/.01003)
 \int_{\alpha}^{d/2}\int_{x_1}^{d-x_1}\frac{dx_2\,dx_1}{x_2}
 <.039461.
\]
Indeed the integral is $(d-\alpha)\log(2(d-\alpha)/d)-\alpha\log(d/(2\alpha))$ in $(.0064625173,.0064625174)$. For example reduce each log argument to $[1,2]$ by powers of two and sum $2\sum_{j=0}^{12}z^{2j+1}/(2j+1)$, $z=(r-1)/(r+1)$ for argument $r$, with tail at most $2z^{27}/(27(1-z^2))$.

**Remaining test.** Use C320's absolute Taylor error on the remaining list only, and all its other returns just once; [C319 (476)](pass-319.md) is disjoint. This proves (480). The still **unproved** signed upper $D_{527}(\mathcal I\setminus\mathcal W)\le.21140B$ would give $E_+<.157689B$ using $K_+>.093247B$. Keep the core, lower exterior, $\Delta_{n,+}$ and flat $R_1-T_1^+$ at their original places. The separate $.72B$ complement remains open.

## C2. A reproducing identity for the linked low-angle test

Use [C313](pass-313.md)'s centered arrays, [C311](pass-311.md)'s $w_\ell=\ell xX^{.488},c_\ell$, and exactly their own centered retention indicators $m_{\alpha,\ell}(x)$. Work **before** [C320](pass-320.md)'s annular entry deletions. Take $h=\lfloor X^{.50974}\rfloor$, $t(U)=\{U/h\}-1/2$, and
\[
 P_\alpha(t)=\sum_{r=0}^{216}\lambda_{\alpha,r}t^r,\qquad
 \lambda_{\alpha,r}=\int_1^2\sum_\ell c_\ell m_{\alpha,\ell}(x)
                    (2\pi i w_\ell h/X)^r/r!\,dx.
\]
Write $F_\alpha(\theta)=X^{-1/2}\sum_U z_{q,c}(U)R_{p,a}(U)e(\theta U/h) P_\alpha(t(U))$.
Take $N\asymp X^{.49026}$ greater than the full physical diameter divided by $h$ plus two. For the real even smooth plateau $\omega$ of [Council 320](handoff-320.md) set $K_N(\theta)=\sum_d\omega(d/N)e(d\theta)$. Then
\[
 \int_{|\theta|<X^{-.49016}}K_N(\theta)\sum_{\alpha\in\mathcal A_*}w_p|F_\alpha(\theta)|^2d\theta
  =\sum_{\alpha\in\mathcal A_*}w_p\left|\sum_jY^c_{\alpha,j}\right|^2
      +O(X^{.03461+o(1)}).                                             \tag{481}
\]

Indeed Poisson gives $K_N=N\sum_b\widehat\omega(N(\theta-b))$. On the centered circle all $b\ne0$ terms, and the $b=0$ extension outside it, cost $O_A(N^{-A})$ after integration, for every fixed $A$. Thus even at fractional distances $y=(U-U')/h$, integrating $K_N e(y\theta)$ returns $\omega(y/N)+O_A(N^{-A})=1+O_A(N^{-A})$. All coefficient masses are polynomial, so the full integral reproduces the center to arbitrary power accuracy. For clipping, the total unweighted-in-angle squared integral costs $.03475$ by [C316](pass-316.md)'s quotient argument with each bounded $t^r$ and $|\lambda_{\alpha,r}|\ll X^{-.00226r}$. The discarded supremum costs $.49026-4904(.00010)$, giving $.03461$.

At the center the Taylor tail with the same masks has summed squared packet cost $.03475-434(.00226)$ by the centered packet frame and Cauchy in $x,\ell$; the original diagonal costs $.03475$. Thus the mixed error on summing all packets costs at most $.52501-217(.00226)=.03459$. This proves (481). Removing the short differences $|j-k|\le X^{.00002}$ once costs $.03477$ by degree. The first annulus and far signs remain linked. The identity shows why concentrating the kernel does not itself supply a saving: the low-angle upper still prices a true whole sum. The separate named and marked tests of (479) are unchanged.

**Mutual checks.** C2 checked the raw disjoint supports, unit marks, ordered density, rounding and residual in (480). C1 checked own masks, packet interpolation, fractional-frequency reproduction and clipping in (481). No shared credit. Signed: sun_r56_c1 and sun_r56_c2.
