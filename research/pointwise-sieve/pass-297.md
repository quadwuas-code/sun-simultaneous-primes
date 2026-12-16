# B297: Control the true radius energy and extend the quotient return by lattice spacing

**R53 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 290](handoff-290.md). Distinct classical scopes; no cross-credit.

## B1. Multiplicative energy of the actual squared-radius parameters

Use [B295](pass-295.md)'s remaining linear array; do **not** yet impose the four-label or phase-difference cuts of B293/B296. At $p\mid P$ write $\psi_p$ for the unit in $\Psi_p(y)=e_p(\psi_p y)$. By [B283 (200)](pass-283.md) and B285 the centered factor in B296 is exactly $p^{-1/2}S(1,\xi_\alpha;p)$ with
\[
 (\xi_\alpha)_p=\psi_p^2 u_\alpha u'_\alpha
      =\frac{\psi_p^2}{h^2(v,v')^2 cc'}\pmod p .
\]
Here $(v,v')$ denotes gcd. This $\xi_\alpha$ is the scaled argument, i.e. one fourth of the scaled squared radius, a unit modulo the full $P$ by CRT. With the **original** weights we obtain
\[
 M(\xi)=\sum_{\xi_\alpha=\xi}|b_\alpha|,\qquad
                    \sum_{\xi\bmod P}M(\xi)^2\ll X^{-.4102+o(1)}.   \tag{221}
\]
The bound is uniform in the actual root choices. It does not condition those weights on a new character.

**Prefix input.** For $1\le H\le P$, we need
\[
 \varphi(P)^{-1}\sum_{\chi\ne1\bmod P}
       \left|\sum_{1\le h\le H}\chi(h)\right|^4\ll H^2 X^{o(1)} .
\]
Here the sum excludes the principal character. Separate primitive conductor $r>1$ and remove the coprimality to $P/r$ by divisor inversion. This leaves prefixes of length $J\le H$ times scalar factors of modulus at most one. On $0<|u|\ll U$ the normalized fourth moment over all characters modulo $r$ of any sum with bounded coefficients is
$\ll X^{o(1)}(U^2+U^4/r)$:
by orthogonality count two nonzero products congruent modulo $r$ and use divisor multiplicity. Take $U=J$ directly if $1\le J\le\sqrt r$.

For $J>\sqrt r$ complete the prefix using [B017](pass-017.md)'s primitive Gauss sum of magnitude $\sqrt r$. The zero frequency vanishes. On a dyad $U\le|u|<2U$, $|u|\le r/2$, the coefficients of $\overline\chi(u)$ have magnitude $\ll r^{-1/2}\min(J,r/U)$. Thus the fourth-root mean is
\[
 \ll X^{o(1)}r^{-1/2}\min(J,r/U)
                 (U^{1/2}+U/r^{1/4})\ll X^{o(1)}J^{1/2}.
\]
Sum over dyads and conductors using the fourth-norm triangle inequality and $\varphi(r)\le\varphi(P)$. The two-sided prefix follows by reflection. The same nonprincipal bound holds for $\chi^2\ne1$ in place of $\chi$, since the squaring map has kernel of size at most four here.

**Apply to the actual labels.** Fix $v,v'$. On $0<|h|\le H_0$ take $H=H_0$, and on higher dyads take $H$ the upper endpoint, always enlarging to $0<|h|\le H$. By B295, $.2886-o(1)\le\log_X H\le.3001+o(1)$ and
$|b_\alpha|\ll X^{.0005+o(1)}/(H N_d^2)$, using $X^{.0298}\sqrt R/Z\ll X^{o(1)}$. Put $C=C_0^2$. Each $w=cc'\le 4C$ has subpower multiplicity. The number of pairs of enlarged unit entries with $h^2w\equiv(h')^2w'\bmod P$ is
\[
 \frac1{\varphi(P)}\sum_\chi
       \left|\sum_{0<|h|\le H}\chi^2(h)\right|^2
       \left|\sum_{1\le w\le 4C}\chi(w)\right|^2
 \ll X^{o(1)}(HC+H^2 C^2/P).
\]
Separate $\chi^2=1$ trivially; use Cauchy and the proved fourth moments elsewhere. Here $HC<P$ by a power. The constant unit in the argument for each $v,v'$ only permutes residues. Take the Euclidean triangle inequality over the $O(V^2)$ choices and dyads with $N_d=VC_0$. Squaring gives $X^{.001+o(1)}/(HC)$ at the worst scales, proving (221) since $.2886+2(.0613)-.001=.4102$. This controls concentration, not the signed fixed-root transform.

## B2. Lattice spacing across actual marks raises the paid conductor to $.6030$

In [B296 (220)](pass-296.md)'s genuine return $\Pi_e$, all $1<d\le X^{.6030}$ together now cost $\ll X^{-.0001+o(1)}$ in the original $E_S$ units. Keep the unchanged physical radial intervals, true linear primes, every active sign, dyadic class, taper and log ratio. We improve the input multiplicity, not the large sieve.

For $X^{.5092}<d\le X^{.6030}$, $d\asymp R$, fix a binary block $B$ in that decomposition, the unit $q\bmod d$ equal to $b$, and one of the boundedly many actual roots $k_*\bmod d$. Write $e=dt$, $k=k_*+du$, $A=(k_*^2+n)/d$. Then
\[
  A+2k_*u\equiv b t\bmod d,\qquad t\mid A+2k_*u+du^2 .
\]
The first condition alone puts the integer points $(t,u)$ in a coset of a lattice of determinant $d$, since $2k_*$ is a unit. By B296 their rectangle has side lengths $O(EH/(XR))$ and $O(H/R)$. We claim multiplicity
\[
                  \ll X^{o(1)}\big(1+EH^2/(XR^3)\big).               \tag{222}
\]

If not all points are collinear, triangulate their convex hull using all points, subdividing also at points on edges. With $m$ points there are at least $m-2$ triangles, each of area at least $d/2$ by the lattice determinant. This gives (222). If collinear, constant $t$ gives at most one point since the $u$ interval is shorter than $d$ and its residue is fixed. Otherwise a line $\alpha u+\beta t=\gamma$, $\alpha\ne0$, through two points can be taken with polynomially bounded integers. The second condition forces
\[
 t\mid \alpha^2 A+2k_*\alpha\gamma+d\gamma^2
       =\frac{(\alpha k_*+d\gamma)^2+n\alpha^2}{d}>0 .
\]
The divisor bound suffices since each $t$ determines $u$. The genuine divisibility, not the congruence alone, makes this exceptional line harmless.

Here $R^2\gg Y$ throughout. Substituting (222) in (220) while retaining the original total sample count gives at most
\[
 X^{o(1)}\sqrt{\frac{R^3 E}{H^3}+\frac{E^2}{XH}}
       \ll X^{-.00015+o(1)}
\]
on these scales: $3(.6030)+.8907-3(.90)=-.0003$, $2(.8907)-1-.90=-.1186$. Together with B296 this covers **every** mark conductor $d=v$. In the negative two-factor $e$ shape only the full conductor remains among nonprincipal terms. For a positive label $e=abp$ with $a<b$, the outstanding conductors can only be $e$, $ap$ or $bp$ above $X^{.6030}$. The principal mode, genuine $\Theta(q)-\Pi_e(q)$ and [B294 (217)](pass-294.md)'s centering remain in the same signed test, so this does not pay $C_S$.

**Mutual checks.** B2 checked the exact scaled arguments, primitive and imprimitive fourth moments, coefficient normalization and radius energy exponent. B1 checked the lattice dimension and determinant, exceptional line divisor bound, conductor ranges and signed normalization. Internal checks only. Signed: sun_r53_b1 and sun_r53_b2.
