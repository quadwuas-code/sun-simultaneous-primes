# B238: Eighth moments of ratios and three-axis Sun boxes

**R46 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B237](pass-237.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. A larger graph on almost all moduli, enough for the divisor application

Use [B237](pass-237.md)'s triangular test, $F_2$ and notation. Apart from a common set of $\ll D X^{-.0204}$ moduli $d$, its (127) remains true classically with
$$
          \boxed{\sqrt{k_1 k_2}\le X^{.45645}R^4.}                    \tag{128}
$$
For the full test one can still use (127) on that exceptional set. For the **original divisor piece** in [handoff 230](handoff-230.md) one may omit those moduli entirely, by the last paragraph below. This is not an estimate of the dense complement or of (J) on the exceptional set.

### Absorb every imprimitive ratio in the same eighth moment

B237's weighted squared-norm estimate holds even with $q_\chi^{.99}$ in place of $\sqrt{q_\chi}$: indeed $D\max(1,Q)^{.99}\ll X^{.705247}$ and $\max(1,Q)^{.99}\ll BP$. At $g=(h,d)$, $c=d/g$, $\rho=\chi_c\bar\psi_c$, put $e=c/\operatorname{cond}(\rho)$. The normalized Jacobi sum there is bounded by
$$
       \frac{(q_\chi q_\psi)^{.495}}{\sqrt c\ e^{.49}}.
$$
At $p\mid e$ the local characters agree: identical nonprincipal characters cost $1/p$ and two principal ones are covered since $.99-.5-.49=0$. Use the previous costs elsewhere.

Set
$$
 Z_d=\sum_{g\mid d,\ g<Y}g^4\sum_{\rho\bmod d/g} e^{-3.92}|A_g(\rho)|^8.
$$
Then $\sum_{d\asymp D}^{\rm sf} Z_d\ll (D^2/Y^4+1)X^{o(1)}$, with squarefree moduli. In fact fix $g,e$ and write $d=geb$. The shift polynomial uses the primitive character of conductor $b$ on $0<|j|<Y/g$ with coefficients $a_{gj}1_{(j,e)=1}$; other nonunits already vanish. Split signs and raise to the fourth power. Products have subpower multiplicity, giving squared coefficient mass $\ll (Y/g)^4Y^{-8}X^{o(1)}$ independent of $b$. By the [B017 multiplicative large sieve](pass-017.md), summing the eighth powers over $b\asymp D/(ge)$ and primitive characters costs
$$
   \ll X^{o(1)}\big(D^2/(g^6 e^2Y^4)+g^{-8}\big).
$$
This covers conductor one directly too. Multiplying by $g^4 e^{-3.92}$ and summing proves the assertion.

Since $D\gg Y^2$, off the indicated set $Z_d\le D X^{.02041}/Y^4$. With the new weights divided out, each row or column absolute sum over nonzero shifts costs by Hölder
$$
 \ll X^{o(1)}k_i^{7/8}D^{-1/2} Z_d^{1/8};
$$
the $g^{1/2}$ in $c^{-1/2}$ is already included. Thus the Schur cost under (128) is $\ll R^4 X^{-.02036+o(1)}$ by $D\gg X^{.680375}/R$ and $(7(.45645)-3(.680375)-4(.33438)+.02041)/8<-.02036$. Shift zero and the weighted square now give (127) on these moduli.

### Where one may dispense with the exceptional moduli

Apply [B225](pass-225.md)'s last multiplicity argument to just their blocks at the present $B,L$. The multiplicity squared sum gains $X^{-.0204}$ since its bound per block is uniform, and we keep [B224 (114)](pass-224.md) unchanged. The original normalized square on them thus costs
$$
 \ll X^{.0001-.0102+o(1)}\frac{H^{3/2}}{R^2s\sqrt M}
               (D/B+s^2B)^{1/2}\ll X^{-.00035+o(1)},
$$
using $MH/(BD)\ll1$, $ML\asymp X$, $L\ge X^{.528}$ and $D/B+s^2B\ll X^{.6855}$. This step uses the actual separated sample, not a fourth-moment conclusion. On the other blocks the triangular test directly controls (H) by Parseval since its Fourier multiplier is bounded below at $rw$ in the sample by [B232](pass-232.md).

## B2. One box carrying all three kinds of grids, with independent steps

On #003 use [B236](pass-236.md)'s selection scope and projection. Fix $t\ge2$. There are
$$
 \boxed{\gg_{t,\delta} L^5\sigma_0^{t^3}\quad
       (m_0,h_0,A,B,C),\qquad \min(A,B,C)\gg_{t,\delta}\ell}       \tag{B}
$$
with $r\mid A,B,C$ (each divisible by $r$), all $t^3$ original points selected, and **all $3t^3$ original primes distinct**, where for $0\le i,j,l<t$,
$$
 m_{ij}=m_0+2iA+jB,\qquad
 h_{il}=h_0+iA+lC,\qquad
 n_{jl}=m_{ij}-2h_{il}-1=n_0+jB-2lC.
$$
Here $n_0=m_0-2h_0-1$. Each of the three displayed arrays has $t^2$ distinct entries. Thus fixing $i$ gives original starts sharing original offsets, fixing $l$ gives projected starts sharing projected offsets $h_{il}+1$, and fixing $j$ gives **every edge** between $t$ original and $t$ projected starts. On each edge the two different starts have Sun pairs sharing the very same quadratic prime. No projected start is prescribed; the extra-prime obstruction of B236 persists.

### The three axes fix the projected start, the offset and the original start respectively

Use B236's wheel with $t^3$ vertices instead of $t^2$, form count $t^3 2^{t^3-1}$, and the same prime size for $N$. Use [Conlon–Fox–Zhao, Theorem 3.1](https://arxiv.org/pdf/1305.5440#page=8) now from $\mathbb Z_N^3$ to $\mathbb Z_N^2$ with maps
$$
       \phi_{ijl}(a,b,c)=(2ia+jb,ia+lc).
$$
Differences span by the $j,l$ axes. For any unequal labels, varying one coordinate in which they differ gives a difference direction proportional to $(2,1),(1,0)$ or $(0,1)$. Every direction has both signed linear coefficients nonzero, and the quadratic has degree one or two, at the large included primes. Thus in B236's doubled test each edge argument has rank two, and an exclusive vector variable contains a scalar giving the same $O_t(p^{-2})$ joint hit estimate. All wrap polytopes and the CRT boundary bound are unchanged in order for fixed $t$. The same estimates apply on a short-step strip in any coordinate: fixing one point leaves the full step vector free. The theorem gives positive normalized mass; removing all three strips of signed width $2\epsilon N$ costs $\le6\epsilon+o(1)$ by the majorant.

Adjacent labels in $i,l$ give the signed first and third steps from the offset coordinate. Adjacent labels in $j$ give the signed second step from the start coordinate. All integer lifts hold by the support size and choice of $N$. Reverse each descending axis independently, losing at most eight; the resulting tuples determine the cyclic data before reversals by reading these adjacent differences. As in B236 the lower $\gg N^5/G^{t^3}$ yields (B) by slow choice of $w$, now with loss at most $W^5$.

Finally the prime polynomials are distinct: within each linear sign the coefficient triples $(i,j,-l)$ or $(3i,j,l)$ separate the labels, the signs have opposite $h_0$ coefficients, and the quadratic coefficients of $h_0 A,h_0 C$ then $B$ separate the last family. Likewise each of the three arrays has distinct polynomials in its own labels. Every unwanted equality thus costs $O_t(L^4)$ tuples by the degree-two root bound in a box of progression indices of side $O(L)$, negligible here.

**Finite check of the geometry only.** With $t=2$ and $(m_0,h_0,A,B,C)=(76842,71,30,708,518)$, the four original starts are $76842,76902,77550,77610$ and the four projected starts are $75663,76371,76699,77407$. For each of the eight labels compute $m_{ij}\pm h_{il}$ and $m_{ij}+h_{il}^2$; the set has size 24 and trial division by integers $2$ through $\lfloor\sqrt p\rfloor$ for each output $p$ finds no divisor. This checks the sharing identities and distinctness, not the asymptotic $H$ range or count.

**Mutual checks.** B2 checked the conductor weights, primitive sieve, eighth-moment threshold and exceptional divisor cost. B1 checked the three-axis maps, relative theorem, step lift, collisions and finite check. Internal review only. Signed: sun_r46_b1 and sun_r46_b2.
