# B276: Moving the frequency modulus and separating the missing joint labels

**R51 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 270](handoff-270.md). B1 keeps the actual whole smooth cell. B2 gives an explicit negative control for a relaxation only.

## B1. An exact common-frequency sum as the conductor moves

Take the **union** of [B270](pass-270.md)'s balanced boxes with two genuine free slots $a,b$ and remaining product $X^{.0517}<c\le X^{.057}$. Use the same actual $B_g$, roots, weights and positions. We give a simultaneous reduction on [B275 (183)](pass-275.md). The point of using the union is to avoid pretending a sharp dyadic endpoint varies smoothly with the modulus.

**Exact reassembly.** On the balanced support each selected free variable is $\gg X^{1-.6485-.057}$ by $abc\asymp X$. No other pair can qualify since its complement includes one of these slots. For each selected pair of positions, sum instead over all positive $a,b$ with the same $c$ restriction. The difference has a long free variable of dyadic length at least $X^{.6485}$ and is negligible by B270: all other slots lie in $c$ or form the other free variable, the cutoff on $c$ is independent of the long sum, and any duplicate long-box appearances have bounded multiplicity. Now insert smooth partitions of unity in $a,b$ only, using $\psi(x)=\rho(x)-\rho(2x)$ at powers of two, with $\rho=1$ on $[0,1]$, zero on $[2,\infty)$ and smooth. The identity telescopes. Reapply B270 by partial summation to smooth long slots; restore sparse labels on the others as in (177). The original physical taper is unchanged, not approximated.

**Fourier weights.** Fix $A,B,C_0$ for the new free scales and $c\asymp C_0$. Write $G_c(x,y)$ for $\psi(x)\psi(y)w(cABxy)$ including the actual log factors at $Ax,By$ if present; $w$ includes the fixed physical translation. At $h,\alpha,\beta$ of [B271](pass-271.md), Poisson on residue classes gives the coefficient of $S(j,ku\overline{c\alpha\beta};h)$ as
\[
 D_{m,c}(j,k)=\frac{AB}{\alpha\beta h^2}
 \widehat G_c\left(\frac{jA}{\alpha h},\frac{kB}{\beta h}\right),\qquad j,k\in\mathbb Z .
\]
Here $h=h_2\ell m f Q_1$. The zero frequency cancels as before. A single axis costs $\ll X^{o(1)}(A+B)/h$ by the Ramanujan bound and $\sum_{j\ge1}(j,h)(1+j/U)^{-2}\ll U\tau(h)$ for $U>0$. All fixed-order derivatives of $G_c$ cost $X^{o(1)}$ since $H_C\gg X/L^J$. Hence frequencies beyond $X^3$ are negligible by repeated integration by parts. On nonzero sign dyads $|j|\asymp J, |k|\asymp K$, $h\asymp H$, one has for $a,b\in\{0,1\}$
\[
 J^a K^b|\partial_j^a\partial_k^b D_{m,c}|
 \ll X^{o(1)}\min(1/(JK),AB/H^2).
\]
This follows by the same rapid decay of the transform and its derivatives. Two-dimensional partial summation in $j,k$ therefore gives common rectangular cuts, with the displayed envelope extracted. Each face or derivative at fixed endpoints can enter the $(m,c)$ coefficient at subpower cost. This also gives B273's minima for the new dyads when $m$ is held fixed.

**The variable gcd cannot be dropped.** Fix $r/m,h/m,\ell,f,Q_1$, $m\asymp M$, unit divisors $\alpha,\beta$, the root modulo $Q_1$, and the residue choices needed at $h_2$ including $m,c,j,k$ classes (polylogarithmic). The remaining root choices per $m$ have divisor-bounded multiplicity and may be indexed separately. As in B272, strip $\ell$ from $j,k$. Enforce coprimality of the resulting pair with $fQ_1$ jointly, i.e. no prime of $fQ_1$ divides both. To impose the analogous condition for $m$ use $\sum_{d\mid(m,j/\ell,k/\ell)}\mu(d)$, extending the normalized residual trace product to all pairs by its $S(1,\cdot;p)$ formula first. On excluded pairs the extension is immaterial because the indicator vanishes.

Write $m=dv$, $j=\ell d j'$, $k=\ell d k'$, $z=j'k'$, $Z=JK/\ell^2$, $Z_d=Z/d^2$. For each fixed $d$ the resulting sum after extracting the envelope and the $h^{1/2}\ell^{1/2}$ scale up to subpowers has the form
\[
 \sum_{0<|z|\le4 Z_d} b_z
 \sum_{v\asymp M/d,\ c\asymp C_0} a_{v,c}\, U_{v,c}(z)
 \prod_{p\mid Q_1}\frac{S(1,\gamma_p z\overline{v^2c};p)}{\sqrt p}.
                                                               \tag{185}
\]
Coefficients and $U$ are $X^{o(1)}$ in magnitude. Here $b_z$ counts retained frequency pairs with bounded weights, independent of $v,c$; $a_{v,c}$ can retain arbitrary masks and the actual signed conductor and root coefficients after extracting their size. $U_{v,c}$ has period $fm$ from those local factors. Indeed at $p\mid Q_1$ the CRT multiplier in the product of the two arguments is $(h/p)^{-2}$, canceling $\ell^2d^2$ and leaving the fixed unit $\gamma_p=u/(\alpha\beta(h_2 f Q_1/p)^2)$ modulo $p$, independent of $v,c$. Nonunits of $c$ are omitted as before. Formula (185) requires no independence of roots across $m$. Its signed off-diagonal and the new $v^2c$ coincidences still require payment.

## B2. A switch invisible to every small divisibility label, even with log weights

The unpaid zero-small-prime part of [B275](pass-275.md) has an exact obstruction **in the unrestricted integer relaxation**. It is not a counterexample on a genuine cell. For any $Y\asymp X^2$ take two positive measures of mass two on squarefree through-$X^{.0464}$ rough **composite** integers $Q$ with $|Q-Y|\le X^{1.76}$. They can have identical
\[
 \int 1_{d\mid Q}(\log Q)^j,\qquad d\le X^{.95},\quad j=0,1,        \tag{186}
\]
and identical $G,N_*,U_{\ge2},D_{\rm comp}^-$ of [B272](pass-272.md)–B275 evaluated with these measures, yet opposite $W$ with difference $(3.48+o(1))L$. Here $W$ simply integrates the exact factor rule defining $W_I$.

**Four blocks.** Choose primes $a,b,p$ asymptotic to $X^{.235},X^{.285},X^{.718}$ respectively and set $v=ab$. Take a prime $R$ within $O((Y/v)^{.525})$ of $Y/v$. Bracket $v$ by primes $u_-<v<u_+$ within $O(v^{.525})$ and $R/p$ by primes $q_-<R/p<q_+$ within $O((R/p)^{.525})$. These follow for large $X$ from [Baker–Harman–Pintz, Theorem 1](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf#page=1), applying it also at $x+2x^{.525}$ to reach above $x$. All resulting products below have relative error $O(X^{-.247})$ from $Y$ by the smallest bracketing exponent $.520$. The different prime scales ensure squarefreeness.

Let $A$ be the point mass at $v$, $B$ a probability on $u_\pm$ of mean log $\log v$, $C$ the point mass at $R$ and $D$ a probability on $pq_\pm$ of mean log $\log R$. Such positive weights exist by interpolation. Use independent multiplicative products to form
\[
                     AC+BD\qquad\text{versus}\qquad AD+BC.
\]
Every prime on the mark side has exponent at least $.235+o(1)$ and every one on the quotient side at least $.718+o(1)$. Thus no $d$ in (186) can touch both sides. Whether $d$ divides the mark, divides the quotient, equals one or occurs nowhere, identical marginals and matching mean log on the opposite side prove (186).

There is only one eligible mark at each output. For $A$ it is the pair $ab$, and for $B$ the single prime. The $D$ quotient factors have exponents $.718,.762$ up to $o(1)$, so $AD$ lies in [B271](pass-271.md)'s stress box. All quotient primes exceed the Richert and survivor cutoffs. Thus $G=\log R$, $N_*=\log(vR)$ and $U_{\ge2}=D_{\rm comp}^-=0$ on both sides. On the left $W=\log R$; on the right $W=-\log(vR)$. In particular B275's unpaid $U_{\le1}-(N_*-P_1)$ changes from $-\log(vR)$ to $+\log R$. The first missing joint information is real even when the log-weighted marginals are exact.

This proves non-determination by those label totals on arbitrary rough integers, **not** that either measure matches the prescribed AP laws or can arise from $Q=n+k^2$ with the same $n$, actual roots, $\Theta(n+k)$ and taper. Those restrictions or additional joint information can still matter. No upper for the actual signed balance follows in either direction.

**Mutual checks.** B2 checked the free-slot reassembly, Poisson scales, common rectangular weights, variable gcd and CRT multiplier. B1 checked the bracketing widths, matched log-weighted marginals, switched signs and scope of the obstruction. Internal checks only. Signed: sun_r51_b1 and sun_r51_b2.
