# A352: Signed low frequencies and seven companion constraints

**R59 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [A351](pass-351.md). Separate classical tests; no new prescribed start.

## A1. Exact physical Fourier reduction and a larger low-frequency credit

On [A351](pass-351.md)'s same aperture let $\epsilon=L^{-4}$ and $\kappa_\epsilon(u)=\epsilon^{-1}(1-|u|/\epsilon)_+$. Use frequency $t$ in radians. For any real symmetric range $E$ put
$$
 \mathcal J(E)=\frac1{2\pi}\int_E
   \operatorname{sinc}^2(\epsilon t/2)
   \Re\sum_{\rm actual}a_k e^{its}
   \left(\int_0^{a_*}e^{-itu}\,du\right)(1-e^{-itb_*}-e^{-itc_*})\,dt ,
 \quad H=\sum_{\rm actual}a_k a_*/U .
$$
Here $\operatorname{sinc}(x)=\sin(x)/x$ with value one at zero. Fourier inversion and (351.1) give
$$
 \sum_{\rm actual}a_kK_m(s)=\mathcal J(|t|\le L^6)+o(M_n)
$$
since the absolute integral above $L^6$ per site is $O(\epsilon^{-2}L^{-12})=O(L^{-4})$. The frequency sum keeps $e^{its}=Z^{it}(pf)^{-it}$ on genuine joint completions. For $0\le u\le a_*$, $s,u,b_*+u,c_*+u$ all belong to $[0,U/4]$. Therefore on $|t|\le1/U$ the real integrand before the bump, weights and $u$ integration is at most $1-2\cos(1/4)$, while the bump transform is $\ge.99$. This gives $\mathcal J(|t|\le1/U)\le-.25H$.

In fact for $|t|\le4/U$ replace the bump transform by one, with error $O((\epsilon/U)^2 H)$. Integrating the two negative cosines exactly gives normalized averages at least $\sin(1)$ by monotonicity of sinc on $[0,1]$; the positive one is at most one. Thus
$$
 \mathcal J(|t|\le4/U)\le(4(1-2\sin(1))/\pi+o(1))H\le-.86H.
$$
The resulting sufficient upper on $\mathcal J(4/U<|t|\le L^6)$ is $.0098M_n+.86H$. This credit replaces rather than adds to the first; kernel algebra alone does not meet the arithmetic gate.

## A2. Narrow all seven companion factors, and test the only possible even split

On [A351](pass-351.md)'s high support write $x'=p'P_*a_1\cdots a_7$ with $P_*$ the common prime and $a_1<\cdots<a_7$. Join $i,j$ when $d=P_*a_i a_j$ occurs as a true raw odd split. At most three of the 21 edges are absent. The following also works at a raw odd count of at least 18 before the remaining flags, provided $s=8$ and $X^{.090}\le p'<X^{.104805}$.

Any two vertices have a common neighbor: of five possible neighbors at most three fail. Using both eligible $p'd$ intervals with this neighbor gives $a_7/a_1<X^{.014}$. For each extreme vertex choose an eligible pair avoiding it. The complementary five have product $u$ with $X^{.51002}\ll u\ll X^{.52402}$ by [A347](pass-347.md) and $x'\asymp X^{1.05002}$. For the smallest vertex use $u\le a_1a_7^4$ and for the largest $u\ge a_7a_1^4$. Thus
$$
 X^{.090804}\ll a_1<a_7\ll X^{.116004},\quad
 p'P_*\gg X^{.293992},\quad P_*\gg X^{.189187}.
$$
In particular the center is the largest prime. The second inequality uses one actual edge and $p'd>X^{.526}$.

Any even split must be $4+4$ by [A348](pass-348.md). Its side containing $P_*$ cannot be $d$: $p'P_*a_1a_2a_3\gg X^{.293992+3(.090804)}>X^{.540}$. The three companions on that side must give a triangle of missing edges by [A346](pass-346.md)'s antichain. So at 19 or more edges none is possible. At 18, only when the missing edges form this triangle test the four remaining companions as $d$, requiring the original $X^{.526}<p'd\le X^{.540}$ and $1<d<u\le Z$. If successful the net is $-17$, not eligible even for layer 18. Otherwise retain the original net, $d_\rho$ and $\chi$; no occurrence count is inferred.

**Mutual checks.** A2 checked A1's aperture, transform, tail, low-frequency constants and non-additive credit. A1 checked A2's common neighbor, extreme exponents, forced center and only possible even split. Internal checks only. Signed: sun_r59_a1 and sun_r59_a2.
