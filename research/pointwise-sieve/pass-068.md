# B068: All power denominators in the weighted projection and both signs in short blocks

**45/100 (+0).** B1 gives a positive contribution from weighted arcs for every large input, not a bound for their complement. B2 obtains genuine pairs on many starts in every short block under a possible close real zero, not an unconditional guarantee. Both arguments are internal.

## B1. All power denominators, including ramification, for genuine prime weights

Fix the [B066](pass-066.md) high half and kernel, including $W,V$. For a sufficiently small **fixed** $\gamma>0$ put $R=Y^\gamma$. Take *all* reduced arcs $q\le R$, radius $R/U^2$, with the same weights $\lambda_R(q)$ as [B063](pass-063.md), and write $A_R$ for this multiplier. Then unconditionally, at every $Y<n\le2Y$,
$$
 \frac{\int A_R\mathcal I_n[\Theta]}{U\int W}
 \gg \frac{C_R(n)}{\log R}\gg L^{-2}.                              \tag{1}
$$
This extends B063's subpower cutoff. Unlike [B067](pass-067.md) we make **no exclusion at primes of $2n$**, at the cost of a smaller power and a weaker lower bound. The remaining integral still includes unassigned fractions of these arcs.

### Relative zero budget

Use B067's primitive list through conductor $R$, height $T=R^9$, $\Re\rho\ge.8$, with $\xi_\rho=1-\Re\rho$. There is at most one entry $\beta$ with $\xi_\beta<1/(200\log R)$; if present it is a simple real zero of a real nonprincipal character $\chi_*$ of conductor $w\le R$. Indeed for any two candidate entries use [McCurley's product region (1.2) in Benli–Goel–Twiss–Zaman](https://arxiv.org/pdf/2410.06082v3#page=1) at modulus $q'=400001$ times the lcm of their conductors. Their primitive zeros occur there by induction and $\log(q'T)\le 12\log R$ eventually. This also applies to a single candidate counted with multiplicity.

Write $\eta=1-Y^{\beta-1}$ if present, otherwise 1. Given arbitrarily small fixed $\epsilon>0$, take $\gamma<.01$ sufficiently small. Then
$$
 \sum_{\rho\ne\beta}Y^{-\xi_\rho}\le\epsilon\eta^2.                \tag{2}
$$
Indeed [Jutila (1.8)](https://journals.msp.org/mscand/article/download/1943/1942/1974#page=2) bounds the sum over $\xi_\rho\ge a$ by $O(\exp(-aL/2))$: in the $1/L$ bins the counting bound through distance $b\le.2$ is $\ll Y^{23.1\gamma b}$. This proves (2) for $\eta\ge1/2$ using $a=1/(200\log R)$. Otherwise $(1-\beta)L\le2\eta$. Apply [Benli–Goel–Twiss–Zaman, Corollary 1.1](https://arxiv.org/pdf/2410.06082v3#page=1) at the indicated $q'$ from $w$ and each other conductor: $\beta>1-1/(10\log q')$ and $10\log q'+\log T+107\le40\log R$ eventually. Each other distance is at least
$$
 a=\frac{\log(1/(1280\gamma\eta))}{40\log R}.
$$
So the left side is $\ll(1280\gamma\eta)^{1/(80\gamma)}$, or zero if $a>.2$, proving (2). No assumption of an exceptional zero is needed.

B067's prime replacement per class now costs $O(ZR^{-8})$ on scale $Z=Y,Y^2$: $Z^{.8}TL+ZL^3/T+\sqrt Z L^2$ fits for these choices. The combined integrated error is $O(UR^{-3}L^2)$ by its same $R^5$ accounting. Thus it suffices to price the zero pairs **after** summing their arithmetic coefficients.

### Sum over centers before taking absolute values

Take a wave pair as in B067, induced by primitive characters $\chi,\psi$ of conductor lcm $h$, allowing a constant on either side. The continuous integrals are independent of $q$ because the radius is common. For $h\le R$ write
$$
 D_h=\prod_{s\mid h}(1+a_n(s)),\quad
 E_h=\mathbb E_{u\bmod h,\ (u f(u),h)=1}\bar\chi(u)\bar\psi(f(u)),
 \qquad f(u)=(u-n)^2+n.
$$
The mean $T_q$ of B067 at $h\mid q$ vanishes unless $q=he$, $(e,h)=1$, $e$ squarefree, and then
$$
 T_{he}=D_h E_h a_n(e).
$$
Indeed any extra power at a conductor prime kills the average by summing the last digit of $v$ in the primitive additive character, and primes off $h$ give the principal factors. At $h$ replace $c_h(f(u)-v)$ by $\sum_{d\mid h} c_d(f(u)-v)=h\mathbf1_{f(u)\equiv v\bmod h}$ inside the mean: every proper divisor term vanishes since at least one character averages to zero on the fibers modulo $d$. The resulting unweighted density $h\,\#\{u\bmod h:(u f(u),h)=1\}/\varphi(h)^2$ is precisely $D_h$ by CRT. This works also at 2 and with ramification.

Consequently by B063 with $\sigma=1/\log R$ the full arithmetic multiplier is
$$
 P\kappa_h E_h,\qquad P=A_1(R)/B(R)\asymp C_R(n),\qquad
 \kappa_h=h^{-\sigma}D_h A_h(R/h)/A_1(R)\in[0,h^{-\sigma/2}],
$$
and zero for $h>R$. In particular $\kappa_1=1$. By B067's Plancherel estimate the total normalized error of all pairs with at least one zero other than $\beta$ is $\ll_{W,V}P\epsilon\eta^2$ by (2), without any log loss.

For constants and the possible real terms extend the continuous integrals to the full line, at normalized cost $O_{W,V}(PR^{-5})$ by rapid decay of the smooth $V$ transform with the real powers included. Fourier inversion gives $P$ in the absence of $\beta$; if present it gives $P$ times the $W(x/U)$-weighted average of
$$
 1-\kappa_w+\kappa_w\,\mathbb E_{u\bmod w,\ (u f(u),w)=1}
 (1-\chi_*(u)(n+x)^{\beta-1})(1-\chi_*(f(u))(n+x^2)^{\beta-1}).
$$
The expectation is at least $\eta^2$; the whole expression is at least both $\eta^2$ and $1-w^{-\sigma/2}\gg 1/\log R$. Choosing $\epsilon$ small first gives (1). The lower is not a prime-pair lower on any given input: B066's decoded deletion on one start costs $O(R^3L^2)$ here too, negligible even against the guaranteed scale.

## B2. Shorter reverse switches and both quadratic signs

Under [B067](pass-067.md)'s **hypothetical** Page regime $w\le\exp(L^{.30})$, $\Delta=1-Y^{2(\beta-1)}\le c_0$ (decrease the fixed $c_0$ so $t=Y^{\beta-1}\ge.999$), the [B065](pass-065.md) many-class result holds on **every** $(x,x+J]\subseteq(Y,2Y]$, $Y^{1-\delta}\le J\le Y/100$, for sufficiently small absolute $\delta>0$. That is, for every $a\bmod w$ a fixed positive fraction of starts $n\equiv a$ in the interval have $\gg \Delta Yw/(\varphi(w)^2 L^2)$ genuine high-half pairs **in each of a positive fraction of the legal offset classes**. This is not a guarantee on a specified start. Here is the missing case of two negative signs.

### Local distribution in a rectangle

Put $L=\log Y$, $p=n+k$, $Q=n+k^2$. Use the rectangle
$$
 x<n\le x+J,\qquad .70x<k\le .80x,\qquad \mathcal A=.10xJ,
$$
entirely in $n/2<k<n$. Impose $n\equiv a,k\equiv b\bmod W$, where $p_0=a+b,Q_0=a+b^2$ are units. We give a slightly more general lemma for later use. Take the common possible Page zero at $Y^{.09}$ as in [C040](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/6b9d6b8966fd47ac5a8309d544a39299400a8797/research/factor-geometry/pass-040.md) using [Drappeau–Fiorilli (1.4)](https://arxiv.org/pdf/2003.02201#page=2).

* If its conductor $w\le\exp(L^{.40})$, take any multiple $W$ of $w$ up to $\exp(L^{.41})$. Use $\Delta_Q=1-\chi(Q_0)t^2$ and $\eta_j=1+(-1)^j\chi(p_0)t$.
* If absent or larger, take any $W\le\exp(L^{.30})$ and erase the corrections, $\Delta_Q=\eta_j=1$.

For squarefree $d$ coprime to $W$ keep [B056](pass-056.md)'s genuine $\Theta(Q)$ test $d\mid p$ through $Y^{.47058}$ and [B057](pass-057.md)'s integer shape test $d\mid Q$ through $Y^{.999}$. Both retain their main terms and errors with the area replacement $3Y^2/4\mapsto\mathcal A$, modulus $W$. More precisely the former has main $g(d)X$, $g(2)=0$, $g(s)=(s-2)/(s(s-1))$ at odd primes, multiplicatively, with
$$
 X=\frac{J}{W\varphi(W)}\int_{.70x}^{.80x}(1-\chi(Q_0)u^{2(\beta-1)})\,du
 \sim\frac{\mathcal A\Delta_Q}{W\varphi(W)}
$$
(omit correction in the second case). The latter has main $g(d)D_1$, with $D_1\sim M_j\mathcal A\eta_j/(W\varphi(W)L)$ for each nonempty fixed shape used in B057–058 with positive ordinary integral $M_j$. The sums of absolute errors with any fixed divisor-power weight are $\ll_A XL^{-A}$ and $\ll_A D_1 L^{-A}$ respectively for every fixed $A>0$. The class-number lower in B056 gives $\Delta_Q,\eta_j\gg \exp(-O(L^{.40}))$ even in the first case.

**Recover the length saving before the arithmetic estimate.** Write $v=\sqrt Q/Y$, $\theta=\{\sqrt Q\}$. The exact decoding is $k=\lfloor\sqrt Q\rfloor$, $n=2Yv\theta-\theta^2$. Thus up to endpoint displacements $O(1/Y)$ the radial interval is $(.70x/Y,.80x/Y]$ and the angular one is $(x/(2Yv),(x+J)/(2Yv)]$, uniformly inside $(0,1)$. Bracket on radial cells of width at most $Y^{-2\delta}$ with $O(Y^{2\delta})$ cells. Freeze the angular endpoints per cell and enlarge or shrink by $C Y^{-2\delta}$; allow the radial endpoint displacement at the outer edges too. Use [B046](pass-046.md)'s smooth radial and angular brackets of transition width $Y^{-5\delta}$ and angular degree $\lceil dW Y^{6\delta}\rceil$, with tails negligible by its box convolution. For each odd $d$ sum over the CRT root translates as in [B050](pass-050.md); even $d$ are empty.

Combine the **constant** modes over the cells first. Per root the resulting weight is
$$
 \frac{1}{dW}\frac{J}{2Yv}\mathbf1_{.70x<Yv\le.80x}
$$
up to $O(Y^{-2\delta}/(dW))$ and the radial edge strips. The strips, including interior smoothing overlaps/gaps, have total width $O(Y^{-2\delta})$, bounded overlap and $O(Y^{2\delta})$ components. Thus the trivial count of integers $Q$ there, the bound $\Theta(Q)\ll L$, and $\tau(d)$ roots give aggregate error $\ll Y^{2-2\delta+o(1)}$. The displayed radial weight after removing $1/(dW)$ has supremum **and total variation** $O(J/Y)$. Consequently B056's Jacobi expansion, small-modulus prime estimate and large sieve now cost only $J/Y$ times their full-range errors by partial summation, **without a cell-count loss**. Split $e\mid d$ at $\exp(L^{.45})$ in the first case and $\exp(L^{.34})$ in the second: all small $eW$ are in the common range and in the second case cannot contain the discarded conductor. If the retained zero ceases to qualify at a larger endpoint, its term there is exponentially small on the same scale as the prime-estimate error. The large-sieve tail beats the modulus and relative losses. The change $Q=u^2$ cancels the Jacobian against $J/(2u)$ and gives exactly $X$ before freezing.

**Nonzero modes.** Here only a fixed power saving is needed. We detail why a sufficiently small fixed $\delta$ works, since the margin is narrow. Write $D=.47058$, $d\asymp R$. The $W$-class splittings of B050 cost $Y^{o(1)}$. With the [B048](pass-048.md) grouping the [B041](pass-041.md) Type II squared bound, normalized by $Y^4$, is still at most
$$
 Y^{O(\delta)+o(1)}(R/B+R^2/Y+R^{3/2}/Y+R^{5/2}B/Y^2),
 \qquad Y^{8/17}\ll B\ll Y^{14/17}.
$$
Indeed the same bins in $h\sqrt m$ keep the phase derivative below $1/(2d)$, now with an extra $1/W$. The bin count is $O(1+HB/Y)$ with $H\ll RW Y^{6\delta}$, and the spacing count $BH+B^2Hu$ up to subpowers uses this same $H$; the integral kernel uses $RW$ in place of $R$. Radial brackets cost bounded variation per cell. Even summing the cells absolutely the extra powers are $Y^{O(\delta)}$. The limiting tests are $D<8/17$ and $5D/2+14/17<2$.

For Type I keep B050's Poisson and [B047](pass-047.md)'s dual completion with $M\ll Y^{20/17}$. Off the stationary range each integration by parts pays $Y^{5\delta}$ in derivatives against $HY/(dW)\ge Y^{1-D-o(1)}$ on a dyadic frequency block $h\asymp H$. On the stationary range separating the amplitude in $m/M$ uses two scaled derivatives and the quadratic second derivative estimate (one further amplitude derivative suffices for variation), hence costs $Y^{O(\delta)}$. The dual diagonal condition persists since $K\Delta_{\rm dual}\ll Y^{2D-1+\epsilon+O(\delta)+o(1)}$ in B047's notation, with $W=Y^{o(1)}$. B048's normalized bound is therefore
$$
 \ll Y^{\epsilon+O(\delta)+o(1)}\sqrt{H/Y}(1+M/Y)^{1/2}
 (1+H\sqrt M R^{1/4}/Y).
$$
Its endpoint exponents $(D-1)/2+3/34$ and $7D/4-14/17$ are strictly negative. All $O(\delta)$ losses above have absolute coefficients, including the cell count. Fix $\epsilon$ small and then $\delta$ small enough that the absolute error even after summing is $o(Y^{2-2\delta})$. As in B046 prime powers in the auxiliary $\Lambda$ expansion cost only $Y^{1+D+O(\delta)+o(1)}$ even bounding the summed Fourier coefficients trivially.

**Integer switch.** At fixed $p$, use the length of $(p-x-J,p-x]\cap(.70x,.80x]$ (endpoint conventions do not affect the length). This trapezoid has integral $\mathcal A$, supremum and variation $O(J)$. B057's CRT rounding costs $Y^{1.999+o(1)}$, negligible for $\delta<.0005$. Its Jacobi expansion now uses the same two splits as above, with the length divided by $J$ as bounded weight. Small-modulus errors still absorb all class and divisor losses; the large-sieve tail gains $J/Y$ as required. For the shape integral fix the earlier factors of product $m$: partial summation on the last prime uses a weight of variation $O(J)$ and endpoints $\asymp Y/m\gg Y^{.10}$ when nonempty. As in B048 the continuous last-factor contribution is $\ll\mathcal A/(mL)$, so boundary strips in exponent space have arbitrarily small relative cost. For the Page factor use B057's averaging over unit tuples with product $p_0\bmod W$: the character induced to $W$ is still nonprincipal and the correction depends only on $p$. This gives the stated $\eta_j$ after relative freezing; use the same unfrozen integral for the discrepancy at $d$ and at $1$.

### Negative linear and quadratic signs

Take $W=w$ and $\chi(p_0)=\chi(Q_0)=-1$. With $Z=\mathcal A\bar V^{(w)}(Y^{.10})/(w\varphi(w))$, B058's credit $>.34510(1+t^2)Z$ and total debit $<.33588(1+t^2)Z$ apply verbatim: the shape and sieve constants are unchanged and the unrestricted nonsquarefree rough cost $O(Y^{1.90}L)$ is negligible. Thus after removing the log weight there are $\gg JY/(\varphi(w)^2 L^2)$ genuine pairs.

For clarity the ordinary cap here needs **no** exceptional-character gain. Per start upper-sieve $pQ$ on $k\equiv b\bmod w$ at a sufficiently small fixed power of $Y$ with [B063](pass-063.md)'s upper blocks. The density for a prime $s\nmid w$ is $\nu_s/s$ (union of the two root sets), with rounding $\le3^{\omega(d)}$ per squarefree test; keep level $\le Y^{.25}$. The product splits as in B065. Thus the count is $\ll Yw X_n/(\varphi(w)^2 L^2)$ where $X_n=(\varphi(w)L/w)V_n^{(w)}(Y^{.10})$. Its factor $X_n$ has bounded second moment on this translated progression by [B066](pass-066.md). Cauchy after deleting small counts gives a positive fraction of starts with $\gg Yw/(\varphi(w)^2 L^2)$ genuine offsets. For the opposite quadratic sign use B067. Finally at least a third of the legal offsets have negative linear sign as in B065; double-counting the successful incidences proves the opening assertion. No overlap of **every** class's successful set is assumed.

**Mutual checks.** B2 checked B1's zero-repulsion constants, the induced product region, primitive-fiber cancellation and damping through the full conductor. B1 checked B2's Type I and II endpoint margins, derivative and edge losses, normalized trapezoid variation, relative large-sieve savings and sign transfer. Neither result settles an individual failure.
