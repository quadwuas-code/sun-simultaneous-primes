# A042: Dualizing a free prime-convolution slot and extending the signed norm switch

Use [A040](pass-040.md), [A041](pass-041.md) with their fixed squarefree $m>0$, $L=\log X$, $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, and the same moving windows, weight $W_X$, legal cell modulo squarefree $W\le L^{A_0}$ and bracket $\langle\cdot\rangle$. Keep $\mathcal N=F_m I_X/N_{PQ}(W)\sim LU$ distinct from $U$. These are proposed internal deductions.

## A1: A signed high-high interval without prime restrictions on the norm factors

In A040's $\mathcal B_\eta$ restrict to
\[
 X^{.3232}<e\le X^{.3265},\qquad X^{.51}<d\le X^{.60},
 \qquad (2e,Q)=1 .
\]
This lies outside the wedge, and the gcd cutoff is automatic. We obtain $O_A(\mathcal N L^{-A})$ for every fixed $A$, now **without** requiring either $d$ or $Q/d$ prime. Retain the unit condition; this does not cover every point. Put $\alpha=k+r\sqrt{-m}$.

### Exact ideal expansion

For each prime of squarefree $d$, the condition $p\mid Q=N\alpha$ in the maximal order of [A031](pass-031.md) has the following indicators. At split $p$ use $1_{\mathfrak p\mid(\alpha)}+1_{\bar{\mathfrak p}\mid(\alpha)}-1_{p\mathcal O\mid(\alpha)}$; at inert $p$ use $1_{p\mathcal O\mid(\alpha)}$; at ramified $p$ use $1_{\mathfrak p\mid(\alpha)}$. These follow directly by ideal factorization. Expanding the product gives
\[
 (\alpha)=(g)\,\mathfrak d\,\mathfrak v,\quad d=gN\mathfrak d,\qquad
 (-1)^{\#\{p\mid g:\ p\ \mathrm{split}\}}\mu(gN\mathfrak d)\log(gN\mathfrak d).
\]
Here $g$ consists of the inert factors and the split correction terms, and $\mathfrak d$ takes one prime ideal above each remaining prime, of degree one. Its norm is squarefree and coprime to $g$. This is an inclusion-exclusion with exact multiplicity; $\mathfrak v$ need not be squarefree.

Terms with $g>X^{.001}$ are negligible absolutely. Indeed $g$ is odd, so $g\mathcal O\mid(\alpha)$ forces $g\mid k,r$. Summing $(\sqrt X/g+1)(X^{.49}/g+1)$ up to $\sqrt{3X}$ and allowing $X^{o(1)}$ divisor and expansion multiplicities saves a power. Otherwise take dyadic ideal lengths $U_1,U_2$ with $U_1\gg X^{.509}$, $U_2\gg X^{.399}$ and $U_1U_2\asymp X/g^2$.

### Nonprincipal support and small-support cancellation

Use A041's uncentered curve expansion at $e$ with nonprincipal support $q$ and $t=e/q$. All primes of $2mW$ are excluded from $e$ automatically; the auxiliary character modulo $2\operatorname{lcm}(2,W)$ applies because $Q$ is odd and a unit at $W$. For $q>L^D$ fix $g,t$. The restriction $(e,Q)=1$ is enforced by the characters at $q$, $(g,q)=1$ and the separable conditions $(t,gN\mathfrak d)=(t,N\mathfrak v)=1$. All other ideal conditions separate too, including $\log d$. As in A031, absorb absolute summation in $t$ with weight $b(t)$ into log powers; this is uniform since one can sum $t$ outside the support block, restricting $q$ to its allowed interval. For $q\asymp J$ the angular estimate of A041 gives, up to fixed log powers and $J^\epsilon$,
\[
 \frac{X^{.99}}{g^2}J^{-1/2}
 \prod_{i=1}^2(1+J^{1/2}U_i^{-1/4}X^{.005}+J U_i^{-1/2}X^{.005}).
\]
Indeed multiplication by $g$ changes the norm scale by $g^2$ but not the angular window $X^{-.01}$ or the scaled smoothness. This is a direct bilinear estimate; no density hypothesis on the prime ideal factors is used. The constant term saves arbitrary log powers for large $D$. For the others the single-factor costs are at most $X^{-.399/4+.005}$ and $X^{.3265/2-.399/2+.005}$. The two-factor costs are at most
\[
 g^{1/2}X^{.3265/2-.25+.01},\quad
 g^{1/2}X^{.3265-.25-.399/4+.01},\quad
 g X^{1.5(.3265)-.49}.
\]
After summing with $g^{-2}$ the last loses only a logarithm, and its exponent is $-.00025$. Take $\epsilon=.00001$.

For $q\le L^D$ fix the point and norm factorization first. A041's signed $t$ sum now excludes all primes of $2mWqQ$. It still saves arbitrary log powers uniformly. In the one-variable reciprocal-zeta calculation use a coefficient weight $n^\sigma$ with $\sigma=1/\log L$ for sufficiently large $X$. For the extra factors $(1-b(p)p^{-s})^{-1}$ at excluded primes, $b(p)<1$ and $b(p)=p^{-1}+O_m(p^{-2})$. For $p\le L^2$ use $p^\sigma\le\exp(2)$ and the prime harmonic sum to get $\sum b(p)p^\sigma=O_m(\log\log L)$ there, treating fixed small primes separately. Above $L^2$ there are $O(L)$ excluded primes, each costing $O_m(L^{-2}\exp(2))$. Hence the weighted norm costs only log powers. The correction tail above $X^{.15}$ gains $\exp(-.15L/\log L)$, leaving polynomially large harmonic Möbius cutoffs for the rest as in A041. The count to which the saving is applied is $\ll X^{.99} L^{O(1)}$: at fixed $g$ use A031's finitely many class lattices and linked angular wedges. Each of the $O(X^{.01})$ wedges has $O(U_i X^{-.01}+\sqrt{U_i}+1)=O(U_i X^{-.01})$ candidates for side $i$ by area and perimeter, and boundedly many partner wedges. This gives $O(X^{.99}/g^2)$ per dyadic box, summable up to logs. This proves the stated signed removal.

## A2: A common level for the entire signed mask and for genuine prime $P$

For $\lambda(P)=H(P)$ exactly as in [A039](pass-039.md), including $v=1$ and composite $v$, **or** $\lambda(P)=\Theta(P)$, put
\[
 M_\lambda=W^{-1}\sum_{P\equiv ma^2+b\bmod W}\lambda(P)N(P),\qquad
 \Delta_d(\lambda)=\langle\lambda(P)1_{d\mid Q}\rangle-g_*(d)M_\lambda.
\]
Here $N(P)$ and $g_*$ are as in [A032](pass-032.md). We claim for any fixed $B_0\ge1,N_0>0$ and $\delta=.2319$ that
\[
 \sum_{\substack{d\le X^\delta\\ (d,W)=1}}\mu^2(d)B_0^{\omega(d)}
 |\Delta_d(\lambda)|\ll I_X L^{-N_0}. \tag{1}
\]
In particular this includes the **whole** interval just beyond A039, not only two slices of it. The prime-$P$ version raises A040's $.1919$ on that margin.

### Setup and smooth approximations

Remove nonunits and use the zero-mode convention of [A036](pass-036.md): its direct physical and zero-mode bounds hold up to this $D=X^\delta$. On $H$ boxes take $p$ alone against the other slots in A039's zero-mode argument. The long group exceeds $X^{.67}$ and the short one is at least $X^{.0808-o(1)}$. Its extra factor $(1+Ws/X^{.0808})^{1/2}$ on nonprincipal support $s$ is still affordable since $-.0404+\delta\epsilon<0$. On $\Theta(P)$ use A040's zero mode with $T=X^{.300}$ as there but replace the group threshold $.210$ by $.250$; the complement below the long-slot cutoff $X^{.710}$ has exponent at least $.290$, and accumulation of slots below $.250$ stops by $.500$. Both groups exceed $Ws$ in this case. The long-slot zero-mode exponent is $.99-.710+1.5\delta+O(\epsilon)<.99$. The discarded power cost there is also harmless.

For $H$, take smooth nonnegative partitions in the log of each original prime, with mesh $L^{-C}$ and bounded overlap, and use only boxes supporting the comparisons, with boundary boxes as upper errors. Derivatives of each fixed order in scaled coordinates cost fixed log powers. First prove (1) for these smooth positive boxes, treating the transitions just as the interior in the estimates below. This suffices for the original sharp inequalities by [A038](pass-038.md): apply the same estimate to the positive boundary masks, whose pooled modeled mass costs $X^{.99}L^{-C+O(1)}$ by fixing all but one slot in a log-linear comparison and counting integers. The fixed loss here is independent of $C$. The total model after summing in $d$ costs only an extra log power. Take $C$ first, then the log saving per box. Repeated prime slots are negligible in the physical and zero-mode sums by A038. Thus we can work with smooth separated slots throughout the **nonzero** modes.

### Obtaining either a balanced group or a free slot

Only in the unit nonzero modes, replace each original prime indicator on a box of scale $\ge X^{.390}$ by $\Lambda/\log$ (and $\Theta(P)$ by $\Lambda(P)$). Errors from powers cost $X^{1-.195+o(1)}$ or less **after summation**, not once per modulus. Indeed the number of products with one such higher power slot of scale $Z$ is $\ll X^{1+o(1)} Z^{-1/2}$. For each $P$ there is at most one physical row, with $X^{o(1)}$ divisor charges, and the unit zero mode costs at most $X^{-.01}L^{O(1)}\sum_{d\le D}(4B_0)^{\omega(d)}/d$. Subtract the zero mode from the physical count before taking absolute values, as in A036.

With $T=(4X)^{1/3}$ expand each replaced von Mangoldt slot by the elementary convolution
\[
 \Lambda(n)=\sum_{j=1}^3(-1)^{j-1}\binom3j
   \big(\mu_{\le T}^{*j}*{\bf 1}^{*(j-1)}*\log\big)(n),\qquad n\le3X.
\]
Indeed the omitted $\Lambda*(\mathbf e-\mu_{\le T}*{\bf1})^{*3}$ vanishes by support, where $\mathbf e$ is the convolution identity. Use smooth dyadic partitions for free slots and the ordinary dyadic cuts on the truncated Möbius slots. Fourier inversion in the log of each original product separates its window and any $1/\log$ weight. The cost is log powers, with frequencies restricted to $|\nu|\le X^\epsilon$ by repeated integrations by parts; such twists have modulus one. Grouped coefficients cost at most $X^{O(\epsilon)}$ by divisor bounds. Any slot with limiting exponent $\ge .4$ must be a free slot with coefficient $1$ or $\log$ up to smooth factors and the twists.

* If there is a group with exponent in $[.25,.4]$ use [A038 (1)](pass-038.md) directly on the nonzero modes: $\delta<\min(.24,.232,.24)$. Otherwise there is a free slot with exponent at least $.4$. Indeed, if all slots are below $.25$, merge any pair whose sum is below $.25$ until this is impossible. There are then at least five groups, and in the absence of the required subset every pair sums to more than $.4$. Averaging contradicts total exponent one. If an original slot is above $.4$, it is already free. This argument on the limiting simplex allows $o(1)$ slack on box exponents by compactness; all savings are strict.

### Dualizing one free slot

Take such a free slot $y\asymp Y$, $Y\ge X^{.4-o(1)}$, and write $P=yb'$ with complementary length $B\asymp X/Y$. Use [A037](pass-037.md)'s notation $d\asymp D$, $|h|\asymp J\ll WdX^{.01+\epsilon}$, $F=J\sqrt X/(Wd)$. Here and below $D$ denotes the current dyadic modulus scale. The Mellin integral of A037 may be restricted to $|\tau|\asymp_m F$, since on the remaining heights its log-phase is nonstationary with derivative $\gg F+|\tau|$; repeated integration by parts gives arbitrary power savings. The Mellin coefficient is bounded by $F^{-1/2}$ up to log powers and integrable decay in the auxiliary Fourier variable. Fix the character $\psi\bmod W$ from the cell condition; the variable character is $\xi\bmod d$.

On the free slot use Poisson on progressions modulo $Wd$. With $f$ a smooth dyadic weight (absorbing a logarithm when needed) the sum is
\[
 \sum_y f(y/Y)(\psi\xi)(y)y^{i(\tau+\nu)}
 =\frac{Y^{1+i(\tau+\nu)}}{Wd}
  \sum_{\ell\in\mathbb Z}G_{\psi\xi}(\ell)
  \int f(t)t^{i(\tau+\nu)}e(-\ell Yt/(Wd))\,dt ,
\]
where $G$ is the unnormalized additive Gauss sum. Write $A=WdF/Y=J\sqrt X/Y$. Only $|\ell|\asymp A$ matters, by the derivative test just used; this excludes zero and gives a negligible answer when $A$ is sufficiently small. For a fixed sign substitute $t=Au/|\ell|$ and smoothly localize $|\ell|/A$ on a fixed compact subinterval of $(0,\infty)$. Fourier inversion in $\log(|\ell|/A)$ of the resulting amplitude separates it from $u$. The phase in $u$ is $(\tau+\nu)\log u\mp2\pi F u$ with second derivative of magnitude $\asymp F$. Hence the resulting common scalar costs $O(F^{-1/2}L^{O(1)})$ with integrable decay in the new Fourier variable by the second derivative estimate, also after any fixed number of amplitude derivatives before inversion. This leaves phase $|\ell|^{-i\tau}$ times a bounded coefficient independent of $\tau$, and an overall size factor
\[
 \frac{Y}{Wd\sqrt F}|G_{\psi\xi}(\ell)|
   =\sqrt{Y/A}\,\frac{|G_{\psi\xi}(\ell)|}{\sqrt{Wd}} .
\]

Set $g=(\ell,d)$, $s=d/g$, $|\ell|=g u$, $A'=A/g$. Since $d$ is squarefree, the component $\xi_g$ must be principal for a nonzero Gauss sum. On $s$, $u$ is a unit; the Gauss sum there is a constant depending on $\xi_s$ times $\overline{\xi_s}(u)$, of magnitude at most $\sqrt s$, by a change of variables and the elementary prime Gauss identity. The factor at $g$ costs $\varphi(g)\le g$, and that at $W$ is at worst $W$, depending on $u$ but not $\xi_s$. Thus place the $\xi_s$-dependent scalar on the complementary $b'$ side in Cauchy and bound its size by $\sqrt{Y/A}\sqrt{gW}$, leaving the dual coefficients bounded by log powers. This **keeps the sum over $h$ intact**: the Gauss scalars do not depend on $h$. The local A037 factors $C_{\xi_g}(h)$ are bounded by $4^{\omega(g)}$ and absorbed into the $h$ coefficients, independent of $\xi_s$. The CRT multiplier on the remaining $s$ part is a common unit. In the $b'$ polynomial absorb the coprimality at $g$ and the $W$ twist into the coefficients.

Now use A038's mixed second moment over $\xi_s,\tau$ with dual variable $u$ and the ratio $h^2/u$ instead of $h^2 u$. The same bound holds:
\[
 \ll X^{O(\epsilon)} A'J(F+A'+A'J/\sqrt{s}).
\]
Indeed the close ratios are now $u/u'$ near $(|h|/|h'|)^2$ instead of its reciprocal, with the same spacing and multiplicity. The complete kernel is unchanged up to inverting the ratio of units and a common frequency multiplier; $J^2/F\ll D^2 X^{-.49+O(\epsilon)}$ still saves a power. This proof does not require $s\asymp d$ or $A'$ larger than $s$; if $A'\ll1$ one either has no terms or bounded length. The other polynomial has second moment $\ll X^{O(\epsilon)}B(sF+B)$ by [A029 (3)](pass-029.md).

Restoring the original $X^{-.01}/(Wd)$ and $F^{-1/2}$, summing over the $O(D)$ moduli and allowing divisor losses, the dyadic cost is bounded up to $X^{O(\epsilon)+o(1)}$ by
\[
 X^{.49}\sqrt{J(1+A/F+AJ/(F\sqrt d))(dF+B)}.
\]
Here $(Y/A)g A' B\asymp X$, $A'\le A$, $A'/\sqrt s\le A/\sqrt d$ and $sF\le dF$. Since $A\le X^{.342+O(\epsilon)+o(1)}$, $B\le X^{.600+o(1)}$, and $AB\le X^{.942+O(\epsilon)+o(1)}$, the four cost exponents in A038 are bounded by
\[
 .75+\delta,\quad .5+.342/2+1.25\delta,\quad
 .995-.4/2+\delta/2,\quad .745+.75\delta,
\]
all strictly below $.99$. Powers of $X^\epsilon$ can be taken arbitrarily small. This proves (1).

### Consequences, without moving the goalposts

By A039's ordinary derivative and (1) the sufficient two-factor test for the same thin family becomes
\[
 \liminf\frac{-\sum_{d>X^{.2319}}\mu(d)\log d\,H_d}{U}\ge-.66 .
\]
For the prime-$P$ margin of A040 one can raise the $d$ cutoff of $\langle\Theta(P)L_Q\rangle$ to $X^{.2319}$. The mixed small-small term also allows this: the exponents of [A040 (3)](pass-040.md) become $.3232/2+.2319-.49$ and $1.5(.3232)+2(.2319)-.99$, both negative. Thus the lower $d$ threshold of $\mathcal B_\eta$ can be raised to $.2319$ as well, retaining the same wedge and gcd exclusions. This does not establish the strict $-1$ margin in $\mathcal N$ units or the displayed $-.66$ margin in $U$ units.

**Mutual checks.** A2 checked the ideal inclusion-exclusion, the $g$ losses, small-support uniformity and the need to retain the unit restriction at two. A1 checked the free-slot transform, phase and CRT separation, smooth transition terms, Farey moment and exponents.

**Milestone 50/100 (+0).** Both sign. The signed removals and new margin ranges are not bounds on the unresolved correlations in the required direction. No two-factor or simultaneous-prime conclusion is inferred.
