# B356: Lifted high-mode classes and the true clipped terminal signs

**R59 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 350](handoff-350.md). Separate classical comparisons; no cross-credit.

## B1. Whole lifted residue classes of the high local modes

Only the open [B355 (336)](pass-355.md) complement $|j|>X^{.00005}$ is used below. Keep its same $E=be_0$, actual $a_a$ and $F_a^*$, $b\nmid w$ selector and off-diagonal test. For each pair choose **any** set $\mathcal A_{aa'}$ of at most $3X^{.000009}$ classes modulo $e_0$. Then
\[
 \left|\sum_{A_a\ne A_{a'}}a_a\overline{a_{a'}}
   \sum_{\substack{X^{.00005}<|j|\le E/2\\j\bmod e_0\in\mathcal A_{aa'}}}
                   L_{aa'}(j) W_{aa'}(j)\right|
 \ll Z_dN_T^2 X^{-2(b_*+.00002)-.000001+o(1)} .                    \tag{338}
\]
This covers full sets of $b$ lifts **before** deleting their low representatives. It is not a product of an individual-mode estimate with the number of lifts.

Indeed fix one residue $r$ modulo $e_0$; with $k=r\overline b\bmod e_0$ put $D_0$ equal to the product of slope matches on $e_0$. By CRT, summing its $b$ lifts in Fourier inversion before cutting at low $j$ gives the exact multiplier
\[
 \left[\frac1{e_0}\sum_{x\bmod e_0}
       F_{a,e_0}(x)\overline{F_{a',e_0}(x)} e(-kx/e_0)\right]
 e(kw/e_0)\,1_{b\nmid w}F_{a,b}(w)\overline{F_{a',b}(w)} .
\]
The bracket costs $O(X^{o(1)}e_0^{-1/2}D_0^{1/2})$. At the zero class it costs only $O(D_0/e_0)$ from [B281 (195)](pass-281.md). The same CRT count as B355 works even with the full weight $D_0$: the second term becomes $e_0 T(V^2 C_0)^{1/4}\ll C_0/T$ using $\log_Xe_0\le.00765$ and the true residual ranges. These bounds are uniform when the residue is chosen from the actual pair.

For the $w$ sum remove $e_0$ from $f,Q_1$ in the translated estimate as in B355. The twist cancels to a constant at each shift difference. Treat $1_{b\nmid w}$ by subtraction: the part with $w=bw'$ has multiplier $1/b$, length $O(Z_d/b)$ and at most the same $\sqrt b$ mixed loss as [B354](pass-354.md), retaining the displayed twist at $bw'$. Thus it cannot worsen this upper. The full-period loss is at most $E^{1/4}$ against its original separate margin. Summing over the selected classes now saves at least $.00030/2-.000009=.000141$ on the mixed Gram. Finally subtract the low representatives, if any, by (336): its proof is uniform for any pair-dependent subset **of the low range**, as it took absolute bounds per mode before averaging the slope gcd. This gives (338). For a concrete residual take $\mathcal A_{aa'}=\{r:|r|_{e_0}\le X^{.000009}\}$ using least absolute residues. The broad complement with larger residues remains signed and open.

## B2. The true clipped low-arity term on precisely the same strip

Let $\mathcal L_6$ denote [B352](pass-352.md)'s retained strip with $\omega(g)\le2$, and $V_6$ its actual contribution to $V_{\rm out}-U_6$ in [B355 (337)](pass-355.md). Use $\langle\cdot\rangle_6$ for [B321](pass-321.md)'s signed $Lc_e$ functional with $\mathcal J$ **replaced**, not enlarged, by $\mathcal L_6$. Preserve the genuine prime flag and all deleted-label and taper restrictions. With the exact $C=e^{-\gamma_{\rm E}}$, put
\[
 A_C=I_g\log_zg-CJ_g,\qquad
 R_{g,h}=\int_0^1G_g(u)\sum_{\substack{c\mid h\\c>1}}\mu(c)
                     [w(\log_z(gc)-u)-C]\,du .
\]
On this disjoint list the unrounded identity is
\[
 V_6=\delta_X\langle\mu(h) A_C\rangle_6+
     \delta_X\langle\mu(h) R_{g,h}\rangle_6,\qquad
 |R_{g,h}|\le K_g\,\mathcal B(h),                                 \tag{339}
\]
where $\mathcal B(h)$ is precisely the bracket in [B351 (329)](pass-351.md). Indeed the unit divisor vanishes as there and $h>1$, but here neither the B318 tag nor the constant term can simply be deleted. The radial factorial argument had no reliance on the arity of $g$ **after** the constant was separated.

For $g=1$, $A_C=-C/2$. For $g=p$, $y=\log_zp$, the exact value is $y(I_g-C(1-y/2))$. Here $q_e/h=g(n+k_*^2)/(n+k^2)=g+O(zX^{-.10})$ by [B305](pass-305.md); since $2\le g\le z-1$ is integral, $I_g=1$ eventually. No such inference is made at $g=z$. Finally for $g=pp'$ the value is $-C y_p y_{p'}$ since the tag is absent and $y_p+y_{p'}<1$. These are leading coefficients **before** the actual $\mu(h)$ and signed marks. [B324](pass-324.md)'s error was on $\mathcal J$, so (339) needs its own incidence estimate. Nothing here changes (337)'s allowance.

**Mutual checks.** B2 checked B1’s CRT lift inversion, exceptional slopes, translated bounds and low-mode subtraction. B1 checked B2’s disjoint strip, exact Euler constant, clipped tag and low-arity residual. Internal checks only. Signed: sun_r59_b1 and sun_r59_b2.
