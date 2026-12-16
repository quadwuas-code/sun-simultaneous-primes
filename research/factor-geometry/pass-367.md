# C367: Fourth-hit return and the integrated short-height norm

**R60 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [C366](pass-366.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Four extra quadratic hits on the literal unpaid interval

Take $a=.401,b=.457$ in [C366 (570)](pass-366.md), abbreviating its integer bracket by $[\,\cdot\,]$. Let $B_j$ count unordered sets of $j$ additional **true unit quadratic** hits in $I$ off $d,\ell$; $B_0=1$. On this precise part of the two signed errors,
\[
 \left|[S_0(T-T_*)+S_0T(E-1)]-
  [S_0(T-T_*)]+\sum_{j=1}^3(-1)^{j+1}[S_0T B_j]\right|
 <.00000170 B .                                                      \tag{572}
\]
The subtracted medium term is not dropped. Indeed $|E-\sum_{j=0}^3(-1)^j B_j|\le B_4$ by the binomial identity; only this error is charged absolutely.

**Local divisor mass.** In [C363](pass-363.md)'s notation the positive measures $\sum u_d\,\delta_{\log_Xd}$ on this interval are dominated in the limit by $2v\,dv/\eta^2$. To see this allow all primes above $X^\eta$ with joint density $v_p$, and write $A$ for the limiting positive product measure by log of product, including one. This is the factorial convolution series on $2\,dx/x$ for $x>\eta$ by [C282](pass-282.md)'s grid argument without signs. Multiplying by total log and singling out one label gives $v\,dA(v)=2 A([0,v-\eta])\,dv$ for $v>\eta$. Allowing every subset of labels up to $v$ gives $A([0,v])\le(v/\eta)^2$. Hence the interval costs at most $12012$ in limsup. The same domination works against positive continuous weights.

**Fourth-hit price.** Keep $S_0T$, using [C309](pass-309.md)'s joint upper square through $X^\eta$ at radius $X^{.008}$, off all forced factors. The dual mean is $2\eta+o(1)$ in log units by [C316](pass-316.md), bounding the missing origin by Mertens and $3/p$. Markov costs at most $2+o(1)$ times the product $(e^{-\gamma}\delta/\eta^2+o(1))G_z/L$. Rounding costs exponent $.011+.00810+.457+4(.00810)+.016=.52450$. By (566)'s normalization, the ramp difference $\le.0163$ and true unordered band mass, the relative limsup is bounded by
\[
 990(.0163)(.065)(12100)(2.01)(.0063)^4/24<.00000168.
\]
This proves (572) without a fourth hit assumption or a new population. The four lower orders need signed returns.

## C2. Apply the height gain before the within-side deletion

For [C366 (571)](pass-366.md) use the positive measure $d\mu_{\mathrm s}=g_{\mathrm s}(z)\,dz\,dy/(1+|y|)$ on $|y|\le X/2$. For the actual retained coefficients and amplitudes of [C363 (565)](pass-363.md),
\[
 \int\sum_p|\widetilde H_{p,0}|^2d\mu_{\mathrm s}
       \ll X^{.090+2\gamma-.02539+o(1)},\qquad
 \int\sum_{p,\lambda\ne0}|\widetilde H_{p,\lambda}|^2d\mu_{\mathrm s}
       \ll X^{.96835+o(1)} .                                        \tag{573}
\]

**Before deletion.** [C361 (561)](pass-361.md) costs $S^3V^2+S^2 X$ up to subpowers at **each** $z$. For nonempty marks [C362 (563)](pass-362.md) costs below exponent $.957$ through $Y$ except the principal middle term. C363's pre-deletion Parseval estimates at $.970$ and $.99024$ were also uniform in $z$: $U^{iz}$ has unit modulus. The integration of these bounds therefore gains the full mass factor $X^{-.02539+o(1)}$. The marked exponent is at most $.96485$.

**Removed part.** There is no such uniform estimate asserted here for $J$. At each $y$ expand its integrated square in $z$ over all $U,W$ using $G_{\mathrm s}$, discard the phases in $y$ only after this integration and use (571)'s absolute row. Summing labels and integrating $y$ costs at most
\[
 (V/X)^2 M X^{o(1)}\sum_{U,p,\lambda}|J_{p,\lambda}(U)|^2
 \ll X^{.52501+1+.030+.080-2/3+o(1)}.
\]
The last step uses C363's fixed-prime CRT spacing, equally for empty and nonempty labels. The exponent is $<.96835$. The triangle inequality in the joint $L^2$ norm proves (573), including the mixed terms. These are pre-adjacency prices, not yet the signed sum on the outer graph.

**Mutual checks.** C2 checked C1's alternating remainder, positive divisor density and fourth-hit price. C1 checked C2's uniform-in-height estimates, deletion row and integrated exponents. No shared credit. Signed: sun_r60_c1 and sun_r60_c2.
