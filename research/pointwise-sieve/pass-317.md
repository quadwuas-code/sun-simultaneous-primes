# B317: Coherent character products and a tiny-factor terminal estimate

**R55 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 310](handoff-310.md). Separate classical tests; no cross-credit.

## B1. Remove coherent products of the two surviving multiplicative characters

Start with [B316 (258)](pass-316.md)'s specific removal of imprimitive and low-order characters, with the original root and both actual label weights. In the expansion of the two real factors denote their characters by $\chi,\psi$ and their product by $\rho=\chi\psi$. Up to another $O(X^{-.0014+o(1)})$ in [B312 (250)](pass-312.md), one can remove the following **union**:
\[
 \rho\in\mathcal D,\qquad\text{or, when }P=pq,\quad
 \rho_p\in\mathcal D_p\text{ or }\rho_q\in\mathcal D_q,
 \qquad |\mathcal D|\le X^{.1444},\quad
 |\mathcal D_p|,|\mathcal D_q|\le X^{.0324}.                      \tag{260}
\]
Lists may depend on $h,j,c'$ but not $f,t$. In particular we may keep only primitive products of order above $X^{.1443}$ for one prime or $X^{.0721}$ for two, deleting also each local order $\le X^{.0323}$ in the latter case. These tests control products even when both individual characters have large order.

**Full product.** Fix $\rho$, put $r=x/x'=z/z'$ using B316's variables. The corresponding part of the kernel product is
$\rho(x') H_\rho(r)$, where $H_\rho(r)=\sum_\chi d_\chi d_{\rho/\chi}\chi(r)$ with both masks. Even a further fixed sublist of $\chi$ is allowed. Parseval gives $\sum_r^*|H_\rho(r)|^2\ll1$. On the physical list $r$ is the image of $z/f$ under $y\mapsto y/(y-Wh)$, injective on the allowed residues because $Wh$ is a unit. Its multiplicities $m(r)$ at fixed $h,j,c'$ satisfy
$\sum_r m(r)^2\ll X^{o(1)}(NF)^2/P$:
extend to $0<|z|\le N,1\le f\ll F$, using units only. By multiplicative orthogonality the principal cost is $O((NF)^2/\varphi(P))$, and the nonprincipal cost is $\ll X^{o(1)}NF$ by [B297](pass-297.md)'s two prefix fourth moments and Cauchy. Here $NF>P$. Thus Cauchy in $r$ and the original $F\sqrt P$ normalization cost $X^{o(1)}N/P$ per product, enough at $.2998-.4456+.1444=-.0014$.

**One local product.** At $p$ fixed and $q$ unrestricted, write each retained individual-character mask as a subpower signed sum of rectangles: subtract the two imprimitive axes with their intersection, and remove the remaining forbidden orders by the disjoint exact local orders dividing $p-1,q-1$ whose lcm is $\le X^{.1443}$. Hence each side at $q$ is either unrestricted or of size $\le X^{.1443}$. For a fixed $\rho_p$, the same local Parseval bound gives $\sum_r^*|H_{\rho_p}(r)|^2\ll1$ per rectangle. At fixed $f$, as $t$ varies on the containing interval of length $O(N)$ each residue of $r\bmod p$ occurs $O(N/p)$ times by the unit determinant; the local squared mean with denominator $N$ is $O(1/p)$.

At $q$ the two projected kernels have product of bounded squared mean in $t$. Indeed each argument varies affinely with unit slope modulo $q$, $N>q$, and an unrestricted factor is bounded. A projected factor on $\le X^{.1443}$ characters has supremum $\ll X^{.1443}/\sqrt q$ and squared mean $\ll X^{.1443}/q$ by local Parseval. With two such factors use one supremum and one mean: $3(.1443)-2(.2216)<0$. Thus Cauchy on the original $t$ interval costs $X^{o(1)}N/\sqrt{Pp}$ after restoration per $\rho_p$. The union over one prime has exponent $\le .2998-.2228-.1108+.0324=-.0014$. Handle both-prime intersections by the full-product proof, including intersections with $\mathcal D$. No phase, endpoint or real weight was randomized. The remaining high-order paired transform is not bounded by this argument.

## B2. At small kernels the whole terminal packet with a tiny factor costs $O(\epsilon^{.53})$

Take [B313 (253)](pass-313.md) with $z=\lfloor X^{.0002}\rfloor$ on [B306](pass-306.md)'s stipulated small-kernel bins. Restrict to actual $P^-(Q)\le X^\epsilon$, $0<\epsilon\le .0002$. Uniformly the resulting normalized contribution satisfies
\[
        |{\rm terminal}_{\rm tiny}|\ll \epsilon^{.53}+o(1).        \tag{261}
\]
This keeps all terminal incidences together, including the clipped cases and all multiplicities. The constant is not calibrated. The treatment of $b=1$ in [B314](pass-314.md) costs $O(\epsilon)+o(1)$, since a surviving prime $d$ there is precisely the small factor of $Q$ and otherwise the proper powers or zero Möbius sum apply. We prove the result for [B315 (257)](pass-315.md)'s entire $b>1$ part.

**Angular margin.** With the notation of [B316 (259)](pass-316.md), uniformly in $T=2+|\tau|$,
\[
 \frac{V(Y)}{V_D}\exp\left(\sum_{Y<p\le z}a_p f_p\right)
                  \ll T^{1.46}.
\]
The logarithm on the left is $\sum_{Y<p\le z} b(\tau\log_X p)f_p+O(1)$, with $b(u)=\max(1,2|\sin\pi u|)$. Indeed the sum above $z$ through $D_0$ is bounded, as is the square error in the logarithm. For $T>L^4$ the crude bound $4\log L+O(1)$ on this logarithm suffices.

For $T\le L^4$, let $U=\exp(L^{.005})$. On $p>\max(Y,U)$, B306's prime estimate with a sufficiently small fixed exponent and arbitrary log savings replaces $f_p$ by $dv/v$ in $v=\log_X p$ up to $o(1)$ in the sum. This follows as in B315 by partial summation: the variation is $O(T)$, and $p\mid 2n(n+1)$ above $U$ contribute $o(1)$. For $T\ge4$ the lower endpoint in $|\tau|v$ is at least $.0001$. Since
\[
        \int_0^1 b(u)\,du=1/3+2\sqrt3/\pi<1.437 ,
\]
the bounded primitive of its zero-mean part gives an upper $1.437\log T+O(1)$. Bounded $T$ is immediate. The remaining primes $Y<p\le U$ cost at most $.020\log L+O(1)$ by Mertens. They occur only when $T>.0002L^{.995}$, so this adds at most $(.020/.995)\log T+O(1)$. This proves the margin.

**Return.** Use (259) with $\eta=.01$, divide by $V_D$, and retain the angular factor before integrating. The number of choices of $a$ per real mark is bounded by a fixed constant since each prime is $>z$; $L|c_e|\ll1/V_D$. The uniform Fourier decay of B315 and $V_D\gg L^{-2}$ therefore give the upper
\[
       \ll \int_2^\infty \min(1,5000\epsilon T)\,T^{-1.53}\,dT
                   +o(1)\ll\epsilon^{.53}+o(1).
\]
The arithmetic replacement of $b$ in (257) remains valid with this physical restriction since the uniform log-error proof was absolute after summing $b$. The saving uses neither an expectation of a real prime flag nor #384.

For fixed tolerance the terminal comparison now needs boundedly many prime factors per $Q$ (at most $2.1/\epsilon$) after choosing $\epsilon$ sufficiently small, **not** boundedly many starts. It still needs the signed estimate on those actual sites and the entire nonterminal return; neither the ordinary profiles beyond this kernel range nor the full (247) target is paid.

**Mutual checks.** B2 checked the full and local character projections, ratio energy and intersection costs. B1 checked the physical terminal condition, angular margin, kernel range and integrable Fourier return. Internal checks only. Signed: sun_r55_b1 and sun_r55_b2.
