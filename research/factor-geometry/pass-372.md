# C372: A signed lower jump and both exterior modulation ranges

**R61 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [C371](pass-371.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Pay the signed lower jump, with ordered repeats restored

Write $L_1=L_{\rm jump}+L_{\rm sh}$ as in [C371 (580)](pass-371.md). Uniformly eventually
\[
 |L_{\rm jump}|<1.6\cdot10^{-11}B.                                   \tag{582}
\]
This is the term with **positive** $J(k)\mu(d)x_\ell/\theta$ on $.457-x_f<v\le.457$, not a second credit for the old $v\le.457$ range.

**Guards.** Start on the integer list with actual distinct ordered $\ell,f$ in $I$, both dividing $Q$, neither dividing $P$, $d$ squarefree coprime to $q\ell f$, all its primes above $X^\eta$, and genuine $S_\eta$. Restore [C310](pass-310.md)'s squarefree and exceptional conditions at $o(B)$ cost since $h\le1020$ eventually and all multiplicities are bounded. On this list $P>1$ and $y>\ell f$ so the lower arity and upper least-prime gates hold. The $h\ge400$ tail in [C365](pass-365.md) now costs at most $1020^2(5.4\cdot10^{-7})(5/11.25)^{98}<2\cdot10^{-35}$ in relative limsup: at most $h(h-1)$ ordered choices, $\le2^h$ divisors for each. These are upper estimates for the restoration, not claims on the filtered completed model.

**Signed return.** Use [C368 (574)](pass-368.md)'s $\xi=.00006$, upper and lower square and moving $D_1(v)$, with $j=1$ because $f$ is one more true quadratic mark. Rounding at first excess fits $.011+2(.00810)+v+.00282+.002+\log_X D_1(v)=.52500$. The positive $d$ mass is below $1835$ in limsup by [C367](pass-367.md); the small sandwich on finished terms costs at most $990(.0163)(72)(1120)(.0063)(1835)10^{-21}B$ in limsup scale. At fixed $q,\ell,f,m$ the finished $d$ interval is cut only at the top by $m\le D_1(v)$. Freeze the bounded-variation weights after rounding as in C368. Here the signed prime intensity is the **uncorrected** $-2\,dx/x$ since there is no band ban on $d$. Thus [C363](pass-363.md)'s convolution is just $H(v/\eta)$, with both endpoints bounded by $3/112!$ since $v\ge.44890$ for nonempty intervals. The finitely many forced exclusions do not affect the limit.

On the real first-excess terms retain smaller-medium survival until taking absolute values. [C369](pass-369.md)'s integrated tilt at $\lambda=3.5$ now costs, relative to $B$ in limsup,
\[
 990(.0163)(72)(1120)(.0063)\,\frac{2(.457)}{3.5\eta}
 \exp(24.191-3.5(17.99))<1.55\cdot10^{-11}.
\]
There is no division by two. This proves (582); the actual upper shoulder and the independent $.72B$ test remain open.

## C2. Pay the exterior on the empty label, including the deletion return

Let $H_p=H_{p,1,1}$ before the inter-triple deletion in [C361](pass-361.md). For $E$ in [C371](pass-371.md) use
\[
 R(E)=\Re\int_E\!\widehat I(y)\int g_l(z)
     \left(\left|\sum_p H_p(z,y)\right|^2-\sum_p|H_p(z,y)|^2\right)dz\,dy .
\]
On the **same** subset this is the actual empty-label contribution up to $O(X^{1.038+o(1)})$. Indeed return the gcd by (581). For the collapsed removed part, the integrated square with $|\widehat I|$ costs at most $X^{.999+o(1)}$ by [C348](pass-348.md) and [C350](pass-350.md); for the indexed one use [C363](pass-363.md)'s $.969$. The positive measures are dominated as in (581). For either undeleted square, expand in $U,W$ at fixed $y$ and use C371's absolute row **without** restricting to multiples, $\ll M X^{o(1)}$. The coefficient squares from [C342](pass-342.md), [C346](pass-346.md), C350 and C361 give exponent $.58501+\gamma$ after $(V/X)^2$ and logarithmic modulation mass. Cauchy thus pays both mixed terms within the error. Neither sign of $R$ is assumed.

Put $E_-=\{|y|\le X^{.44950}\}$, $E_+=\{X^{.47508}<|y|\le X/2\}$, $E_*= [-X/2,X/2]\setminus(E_-\cup E_+)$. Then
\[
 |R(E_-)|\ll X^{.09468+2\gamma+o(1)},\qquad
 |R(E_+)|\ll X^{.58492+\gamma+o(1)}.                               \tag{583}
\]
Below, $|H_p|\ll pVX^{o(1)}$ by C361's two annuli; the two squared terms together cost at most $S^4 V^2 X^{o(1)}$. Multiply by $X^{.44950}\min(1,|I\cap\mathbb Z|/X)\ll X^{-.02532}$, retaining both sharp intervals. Above, $|\widehat I|\ll X^{-.47508}$ and full-period Parseval costs $(V/X)^2 X S^2 X^{2+o(1)}/V$ for each term: the collapsed estimate uses disjoint nonzero arcs with the exact $(p-1)/p$ weights, not Cauchy over $p$. The mass of $g_l$ is at most $X^{o(1)}$. The low saving is $.49025-\gamma>.00001$. Hence only the signed $R(E_*)$ remains at the original exponent after the matching and deletion prices. This does not extend either exterior cut.

**Mutual checks.** C2 checked the ordered arity factor, two endpoints, uncorrected density and tilt arithmetic. C1 checked the two exterior cuts, whole-period Parseval and the deletion return. No shared credit. Signed: sun_r61_c1 and sun_r61_c2.
