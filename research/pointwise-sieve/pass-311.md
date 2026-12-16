# B311: Exact two-kernel ambiguity and the cofactor primorial packet

**R55 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 310](handoff-310.md). Separate classical tests on distinct populations; no cross-credit.

## B1. The exact two-kernel phase and an explicit price for every missing local mode

Use [B310 (246)](pass-310.md) with the original $P,W,\lambda_\ell^*,s_*$ and both shapes. In this argument take the full Fourier variable of [B309](pass-309.md); its optional cuts are not needed. Let $p\mid P$, $u=Wk\bar f\bmod p$, $Y=hf^2\overline{P/p}\bmod p$ and use the actual local slopes $a,b$ of the first and second label, respectively. All are units and $a\ne b$ by [B302](pass-302.md), [B304](pass-304.md) and [B306](pass-306.md)'s cuts. Put
\[
 G(t)=1_{t\ne0}\,e_p((a+b)/t)K_p(ab/t^2),\qquad
 D_p(u,Y)=p^{-1/2}\sum_t e_p(-ut)\overline{G(t)}G(t-Y),
\]
with $G(0)=0$ and $K_p$ as in [B281](pass-281.md). The local factor of the normalized inner sum in (246) is **exactly**
\[
 A_p(u,Y)=D_p(u,Y)-p^{-1/2}
 \{K_p(au)K_p(bu)+e_p(-uY)K_p(-au)K_p(-bu)\}.                 \tag{248}
\]

Indeed, open the shifted frequencies $r,s\ne0$ from the conjugated first and unconjugated second local factors in (244). Write $t=r-s$ and $j$ for the first residual frequency. The other is $j+t-Y$. Summing $j$ and $s$ separately gives
\[
 p^{-3/2}\sum_t e_p(-ut)F(-t)F(t-Y),\qquad
 F(\delta)=\sum_{j\ne0,-\delta} e_p(b/(j+\delta)-a/j).
\]
The complete collision $F(0)=-1$ is a Ramanujan sum, not $p-1$. Otherwise $v=j/(j+\delta)$ gives $(a+b-bv-a/v)/\delta$ in the phase, with $v=0,1$ excluded. Removing $1$ costs **exactly** the subtracted unit. Thus $F=\sqrt p G-1$ everywhere, $G(-t)=\overline{G(t)}$. For nonzero $u$,
$\sum_\delta e_p(-u\delta)F(\delta)=pK_p(-bu)K_p(-au)$
by separating $j+\delta$ and $j$. Expanding the two minus ones gives (248); the constant Fourier transform vanishes. In particular the result agrees with the dual product in (195), not a second source of cancellation.

By [B302](pass-302.md)'s four-map bound $A_p\ll1$, hence also $D_p\ll1$. Every explicit correction costs $O(p^{-1/2})$; replacing **all** local factors by $D_p$ in the joint test therefore costs $\ll X^{-.1108+o(1)}$ even with $\lambda_\ell^*$, including mixed terms in the two-prime shape. On the clean local sum one may further drop any $\le\sqrt p X^{-s_*}$ residues of $t$ per prime per record by the Weil bound and this same product estimate. No arbitrary mask on the two-prime product is inferred.

What remains is the upper $\Re\sum_\ell\lambda_\ell^*\prod_{p\mid P}D_p(u,Y)\ll X^{-s_*+o(1)}$. In particular both reciprocal phases use the *same* $t$ and $t-Y$; neither Kloosterman kernel may be replaced by an independent sample. The triangular coefficient, true $u^2Y\equiv h(Wk)^2\overline{P/p}\pmod p$ and original $L_f$ have not been separated. This does not pay the dense fixed-root test.

## B2. Regroup every high self-incidence with its genuine small-prime return

Use only [B310 (247)](pass-310.md)'s original small-kernel bins, $n=ma^2$, $m\le L^B$ squarefree, on the actual significant low-true $.8905$-good predicates, with all [B295](pass-295.md) deletions. Write $b_e=A_e(q_e)J_e/(LV_D\log q_e)$, so $S=\sum_e b_e f_e$ as in [B308](pass-308.md). Let $w=.01 L$, $M_w=\prod_{2<p\le w}p\le X^{.02}$ by the prime number theorem, and $V(w)=v(M_w)$. Keep the original unsifted linear-prime functional $\mathcal L_I^0$, not an averaged replacement. In the unpaid $\mathcal R$ separate precisely the incidences $d=et$, $t\mid M_w$, for each label $e$ in [B305 (237)](pass-305.md). Then
\[
 \mathcal R=D_w-S T_1+R_{\rm other}+o(1),\qquad
 D_w=\frac1{V(w)}\sum_e b_e
 \mathcal L_I^0[1_{e\mid Q}1_{(Q,M_w)=1}].                          \tag{249}
\]
Here $R_{\rm other}$ retains every other incidence, including partial intersections on the same moduli and all finite terminal weights.

Indeed $X^{.8905}<d\le X^{.9107}$; neither priced sector contains these moduli. A second full label would divide $e$ as all its primes exceed $X^{.0464}$; the strip of width $.0002$ excludes a proper such divisor. Since $q_e/t\gg X^{1.0893}$, [B306 (239)](pass-306.md) and its absolute divisor moment replace $W_t$ by $J_e/v(t)$ at aggregate cost $o(1)$. At each physical site the resulting multiplier on $b_eU_e[Q]$ is exactly
\[
 \sum_{t\mid M_w}\frac{\mu(t)U_t[Q]}{v(t)}
 =\prod_{p\mid M_w}\left(1-\frac{1_{p\mid Q}-f_p}{1-f_p}\right)
 =1_{(Q,M_w)=1}/V(w).
\]
This cancellation discards sites failing the small screen in this packet, not in the other terms.

Expand $U_e[Q]-1_{e\mid Q}=\sum_{a\mid e,\ a<e}\mu(e/a)f_{e/a}1_{a\mid Q}$ and the small screen by ordinary inclusion-exclusion over $s\mid M_w$. Every $as\le X^{.8443+.02}<X^{.8905}$. The factorization into $a,s$ is unique, and for fixed $a$ the sum of $|b_e| f_{e/a}$ is bounded by [B294](pass-294.md)'s band estimate; $V(w)^{-1}\ll L^{O(1)}$. Hence [B261 (159)](pass-261.md) at the stipulated depth permits replacement by $f_af_sT_1$ in aggregate, with the actual taper. The small-divisor sum restores $V(w)$ and the proper sum gives $-f_e$. This proves (249), without estimating even one full progression $eM_w$ by its density.

By [B308](pass-308.md), $D_w+R_{\rm other}\le .00000774$ would suffice for (247), since $.00000774-.00000399=.00000375$. This joint bound is open. No credit transfers to the broader profiles, the strict remainder or B259.

**Mutual checks.** B2 checked the local Fourier signs, zero collisions, corrections and CRT restoration. B1 checked the full-label signs, primorial support, proper-divisor depth and remaining numerical allowance. Internal checks only. Signed: sun_r55_b1 and sun_r55_b2.
