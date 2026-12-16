# A216: Three outer entries and genuinely shifted sample rows

## A1. Four possible leading entries force a long span and an interior winner

Retain [A215 (1)](pass-215.md)'s classical conditional setup, now with **up to three** competitive outer entries as in [Council 215](handoff-215.md), counting multiplicities. The same positive-measure trace lower holds unless there are four leading entries (the match included), all below deficit $75$, with the following properties. In increasing frequency order:

* Each gap exceeds $225$, each consecutive triple spans more than $780$, and the full span exceeds $1280$.
* If $D$ is the smallest deficit, **both** endpoints have deficit greater than $D+.25$.

Choose $J$ as in A215, then a sufficiently large fixed cutoff for A215 itself. Unless all three competitors lie through that cutoff, apply A215 directly. Otherwise keep this bounded list, reserving a much larger final cutoff for [A196](pass-196.md)'s integrated distant-pair error. A competitor of deficit at least $75$ can be dropped at additional cost $<.0008$ in the product normalized at $D$: the other slots including above-curve terms have modulus below $4.1$, and $4.1(e^{-8.64}+e^{-17.55})+e^{-26.19}<.0008$. The bounded-leading proof of A215, with its above-curve allowance unchanged and its margin before final rotation, then applies to the remaining entries. Here and below the original moving strip and both $.0005$ floors stay fixed.

For the gap use [A213](pass-213.md). In its (1a) put $c_0=1$ and center at the midpoint of the extreme frequencies of a selected tuple. If a triple spans at most $780$, its middle entry is within $165$ of that midpoint. At $h=.0036$ the mass is at least
$$
 2F_h(75,390)+F_h(75,165)>.006182,
 \qquad\text{budget}<.006144.
$$
If four entries span at most $1280$, the inner two are within $415$ of their midpoint of extremes. At $h=.0024$ the lower and upper are
$$
 2F_h(75,640)+2F_h(75,415)>.005355,
 \qquad\text{budget}<.005346.
$$
Use [A209](pass-209.md)'s monotonicity and degree-18 expansion: $h|z|\le1.536$, $|h(d-iz)|<1.56$. These contradictions need neither external premise.

Finally let the better endpoint have deficit $D+s$ with $0\le s\le.25$. Its gap to the next entry exceeds $260$ by A213's midpoint test: $F_{.0065}(49,130)+F_{.0065}(75,130)>.008082$ against $<.008024$. Project from this endpoint as in [A211](pass-211.md), with tilt $82$, radii $.0145,.0105$, distance lower bounds $(0,260,780,1280)$ and excess lower bounds $(s,0,0,s)$. Use [A214](pass-214.md)'s unreduced budget $.003803$ in A200's $p_*,q_*$. At $s=.25$ the self lower exceeds $.5321$, A211's envelope grid for the fifteen other orders sums to less than $.2929$, and
$$
 (2+2e^{-.65s})p_*+(2+2e^{-.32s})q_*+p_*q_*<.2176.
$$
As in A211 each cost relative to the self lower is nondecreasing on this range. Rotate on a fixed subinterval as in A215, retaining $.005e^{-50.4}>e^{-57.2}$ before the final integration. This proves the reduction only; the interior case, the existence of the match and the every-start problem are not decided.

## A2. Shift both arguments of the signed sample, not just its phase

Use [A203 (2)](pass-203.md), [A210 (2)](pass-210.md) and the [external #384 premise including modulus one](handoff-215.md), no LPZ or local replay. Write $\rho=a/b$ reduced, $0\le a<b$, including $0/1$. For any $|\sigma|\le2$ put
$$
 r_v=(v+\sigma)/V,\qquad Z_v=g_\rho(r_v),\qquad
 \mathcal P(\rho,\sigma)=
 M^2\sum_i\frac V{W_i}\sum_{\ell\in I_i}
 \left|V^{-1}\sum_v \chi_i(r_v)Z_v
          e(-\ell v/W_i-\beta_i(r_v-c_i)^2)\right|^2.
$$
Use [A215](pass-215.md)'s $T,H$, one bend per window, at most $L$ disjoint bands there, and retain every original packet, translate and prime cutoff. Uniformly for $b\le X^{.005}$ and $1\le L\le X^{.004}$,
$$
 \boxed{\displaystyle \mathcal P(\rho,\sigma)\ll L X^{-.00206}.}       \tag{2}
$$
In particular this includes $\sigma=a/b+j/J$ **without** moving the Fourier character off $v$. At $L=\lfloor X^{.001}\rfloor$, summing (2) at the Council weights gives only $O(X^{-.00006})$ through $b\le X^{.001}$, not the requested $O(X^{-.00032})$.

### Use a real marked product in the adjoint

Let $B_v$ be the [A214](pass-214.md) test with $r=r_v$, modulation $e(\alpha_{is}v)$, joint derivative energy $\mathcal E$. Write $k(y,m)$ for [A174](pass-174.md)'s kernel extended to real $m>0$ without truncation. In place of a column supported on integer products use
$$
 \mathscr C(y)=\sum_{p,v} k(y,m)\,2\log m\,
   \overline{\phi(r_v)}r_v^{i\xi}e(-\rho p)B_v,\qquad
 m=p(v+\sigma),\quad U/2<p<t\ {\rm prime},
$$
restricting to the positive support. The pairing of $P_{F_{\rm bal}}$ against $\mathscr C$ with measure $\psi G\,dy/y$ equals $V^{-1}\sum_v Z_v\overline{B_v}$ by [A197](pass-197.md) and [A199](pass-199.md): each real column has adjoint $L_F(m)/B$, and $UV=B$. Denote the integrals of $|\mathscr C|^2$ with weights $\psi\Theta$ by $\mathcal Q_\Theta$.

The constant term satisfies
$$
 \mathcal Q_1\ll X^{o(1)} b L^2/D .
$$
Indeed split $\log m=\log p+\log(v+\sigma)$ in the whole-line Mellin transform. At each packet height expand $e(-\rho p)$ in characters on the units modulo $b$: their coefficient mass is $\le\sqrt{\varphi(b)}$ by Parseval. The normalized prime polynomial with weight $p^{-1/2-i\omega}$ and either log power $0,1$ costs $\ll\sqrt b\,X^{o(1)}$ by [A199](pass-199.md)'s sharp character bound. The partner polynomial on $v+\sigma\asymp V$ has coefficients $\ll LX^{o(1)}/\sqrt V$ and squared integral $\ll X^{o(1)}L^2(Y+V)$ by the same inverse log gaps as [A208](pass-208.md). Include $1/B$ and use $V\ll Y$.

### Shift the Poisson lattice exactly

In the linear Poisson formula of [A209](pass-209.md) and [A210](pass-210.md), use $r=y/(pV)$ as before. Each term with $\lambda=(k+\alpha_{is})/p$ now acquires the constant
$$
                   e(-\rho p-(k+\alpha_{is})\sigma).
$$
Indeed on writing $z=v+\sigma$, the character is $e(\alpha_{is}(z-\sigma))$, and the Poisson mode $-k$ contributes $e(-k\sigma)$. The carrier is linearized at $y$ as in A209 and $w$ is evaluated at $2\pi y\lambda/Y$. No bound on the number of distinct marked divisors of a **fractional** product is assumed. On $|m-y|\le DX^{.001}$ there is at most one $v$ per $p$. The absolute kernel sum is $\ll U/D$ and the errors per component before this factor cost at most
$$
 X^{o(1)}\left((K+H)DX^{.001}/B+(T_0+Y)(DX^{.001}/B)^2\right).
$$
Schwartz tails are negligible. Thus the pointwise error is $\ll LX^{-.10}$, using $U/D\le X^{.20167+o(1)}$. Pay its **square** by the norm triangle inequality in both $\mathcal Q_G$ and $\mathcal Q_1$, not by an integer-product supremum bound.

The centered integral for the Poisson expression is now [A215 (2a)](pass-215.md)'s calculation: phases in $r$ are unchanged and the extra constants have modulus one within the arbitrary coefficients of [A214 (2a)](pass-214.md). Thus
$$
 M\mathcal Q_G\ll X^{o(1)}
     (L X^{-.00207}\mathcal E+bL^2/D+L^2 E T W/K+L^2 X^{-.20})
 \ll X^{o(1)} L X^{-.00207}\mathcal E+X^{-.011},                    \tag{2a}
$$
with $E=T_0/B,\ W=HX^{.00001}$.

Finally [A196](pass-196.md)'s detector variance still holds for $v+\sigma$ by shifting the smooth Poisson majorant, which adds only constant phases at dual frequencies; $|e(\rho p)|=1$ in the absolute column estimate. Hence the split into $Z',Z''$ of A215 has exactly its previous bounds. In its projection amplitude replace $e(lVr/W_i)$ by $e(l(Vr-\sigma)/W_i)$. Convolution, period Parseval and $\mathcal E\ll P_0$ are unchanged, with $P_0$ the displayed $\mathcal P$ for $Z'$. Using (2a) gives $P_0^2\ll X^{o(1)}(L X^{-.00207}P_0+X^{-.011})$, since the squared scaled pairing error is $O(X^{o(1)}M^2 L^2/U)$. Restore $Z''$ by contraction to get (2).

**Mutual checks.** A2 independently integrated the Gaussian charges, replayed all fifteen projection envelopes and checked the ordering, omission and cutoff arguments. A1 checked the fractional adjoint, character cost, Poisson phases, norm errors and shifted projection. Internal checks only. Signed: sun_r42_a1 and sun_r42_a2.

**Milestone 50/100 (+0).** A1 reduces a conditional four-entry trace obstruction to an interior winner. A2 gets a uniform shifted-row bound, not yet the requested weighted total. Neither establishes simultaneous primes for every start.
