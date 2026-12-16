# B332: Rebuilt primitive weights and the actual triple projection

**R57 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 330](handoff-330.md). Separate classical comparisons; no cross-credit.

## B1. Real modulus deletions and a fresh primitive expansion

Take [B331 (288)](pass-331.md), including AP-bad names of its stated profile. Write $q'=d_0e$ for its extension, reserving $q$ for the later frequency divisor. Perform [B269](pass-269.md)'s deletions on **extensions first**, using $\sigma=\epsilon'/10000$, $K_1=\lceil1/\epsilon'\rceil$, $\kappa=.001/K_1^2$. At $p\mid q'$, $p\ge X^{\epsilon'}$, exclude divisors of $2n(n+1)$, pairs with $(p-1,p'-1)>X^\kappa$, and failures of B269's two-root order $>p^{.499}$ on its entire exponent box. A prime with no root has zero contribution already.

Indeed integer counting in each actual $Dq'$-progression bounds the absolute centered cost by $L^{O(1)}\tau(q')^{O(1)}/q'$ since $Dq'\ll H_C$ by a power. The first exclusions have harmonic costs $O(LX^{-\epsilon'})$ and $O(L^2 X^{-\kappa})$ before the remaining divisor sums. For $p\asymp Y$, the nonzero norm argument of B269 at $n\pm i\sqrt n$ counts $O(LX^{3\sigma}Y^{.998})$ exceptional primes: sum the log norm $O(lX^\sigma L)$ up to $l\le(2Y)^{.499}$ over $O(X^{2\sigma})$ pairs of powers. The signed discrepancy thus loses only $o(V_D)$ after the logarithmic Euler factors. This need **not** save $.00002$ in exponent; it precedes the physical two-mode target.

Set $\widetilde c_{q'}=c'_{q'}1_{\rm retained}$ and $B'_g=\sum_{(b,g)=1}\widetilde c_{gb} f_b$. In [B266](pass-266.md)'s notation (original $a,D,H_g,T$), the discrepancy in (288) is
\[
 \sum_{\substack{t\mid D,\ g\ {\rm odd\ squarefree}\\ r=tg>\sqrt X/L^{K_2}}}
 \frac{B'_g}{\varphi(g)}
 \sum_{\chi\bmod r}^{*}\overline{\chi_t(a)}H_g(\chi_g)T(\chi)
 +o(V_D).                                                        \tag{290}
\]
In fact genuine primes exceed $Dq'$, so the complementary roots contribute $\varphi(b)f_b$ exactly and only the dyadic normalization cancels. The coefficient bound $|B'_g|\ll\tau(g)^{O(1)}L^{O(1)}$ follows by absolute summation with $f_b\le\tau(b)/\varphi(b)$. For the omitted primitive conductors invert to classes modulo $j\mid r$ as in [B262](pass-262.md); $\varphi(j)\sum_{j\mid r,\ r\le\sqrt X/L^{K_2}}\tau(r)^A/\varphi(r)\ll\tau(j)^{O_A(1)}L^{O_A(1)}$. Thus full-length divisor-weighted Bombieri–Vinogradov with $K_2$ sufficiently large pays these terms and the principal discrepancy after the actual taper. There is no progression claim at the extension level.

**Restorable labels.** For $R_*\le r<2R_*$ write $g=g_0g_1$ at $X^{\epsilon'}$ and $g=g_dg_e$ at $z_h$ (mark first), $g_e\asymp G$. The [B267](pass-267.md) order counts per $h$ are $\ll R_*X^{.00004+o(1)}$ on $g_1$ and $\ll R_*G X^{o(1)}$ on $g_d$, using $g_0\le X^{.00004}$ and $\sum_{p\le Y}(p-1,h)\le Y\tau(h)$ on bounded products. Thus the old cuts at $X^{.9995}/R_*$ and $X^{.9999}/(R_*G)$ lose at most $X^{.9999+o(1)}$ labels. On any surviving extension the marked order exceeds $X^{.1498}(d_0/g_d)(e/g_e)^2$ using $d_0e^2\le X^{.85008}$ and $t\le L^J$. For B269 (174), each tested unit at $g_1$ has order $\ge g_1^{.499}X^{-.0005}$ by the pairwise gcd cut. Its translated character grid and the sum over multipliers through $X^{.024}$ therefore cost at most
\[
 X^{2\sigma+o(1)}
 \left(X^{2(.64804)-.300}+X^{1.501(.64804)+.024+.0005+.499(.00004)}\right)
 \ll X^{.998+o(1)} .
\]
Here $g_1\ge R_*X^{-.00004-o(1)}$. Hence [B267 (169)](pass-267.md) allows removal or restoration of these character subsets at $X^{-.00005+o(1)}$ even on each restricted divisor-bounded convolution of squared norm $X^{1+o(1)}$. Never restore the deleted extensions. Under (288)'s premise the retained sum must still be below $-.0043V_D$ (zero true debit: $-.0203V_D$), not a sign bound on any particular box.

## B2. Pay all proper terms on the lower side, not the true triple

Use exactly [B331 (289)](pass-331.md) on $x_2+y\le.8905$. Let $I_r=\mathcal L_I^0[1_{r\mid Q}]$ as in [B308](pass-308.md), $c=1.3e^{\gamma_{\rm E}}/28$, and $U$ the clipped **composite** increment in [B327](pass-327.md). Put
\[
 C(w)=c\int_{.8905}^{.8907}\frac{2-w}{(2-h)(h-w)}\,dh,\qquad
 F=-S+U(x_1)+U(x_2)+U(y)-C(w).
\]
The full lower-side contribution in (287) is
\[
                  \sum_d F(I_d-f_dT_1)+o(1).                    \tag{291}
\]
This uses no AP estimate on $I_d$.

**True prefix grouping.** Expand $T_d=\sum_{r\mid d}\mu(d/r)f_{d/r}I_r$ before changing any label. For each proper $r$ all required moduli are $\le X^{.8905}$, including equality. Grouping by $r$ gives bounded coefficients since $F_*$ is bounded and the omitted primes cost bounded reciprocal sums. Thus [B261 (159)](pass-261.md) at **the upgraded depth stipulated in [B265](pass-265.md)** with the old taper pays $I_r\mapsto f_rT_1$ in aggregate, using $T_1=1+o(1)$ and $\sum_d f_d\ll1$. The three pairs, three singles and empty support contribute $(-3+3-1)f_dT_1$ inside the sum with retained $F_*$.

**Coefficient-only restoration.** In the four $H_r$ of (289), write $\Delta_r$ for the increase on restoring the [B295](pass-295.md) labels. Then $0\le\Delta_r\ll1$ and $\sum_r f_r\Delta_r\ll X^{-.002+o(1)}$ in each list: a deleted label costs $b_e f_e$ per role, with bounded multiplicity. At each $Q$ the remaining one or two primes have only boundedly many actual choices, so
\[
 \sum_d\Delta_r(d)(I_d+f_dT_1)
 \ll \sum_r\Delta_r(I_r+f_rT_1)=o(1).
\]
Here $\Delta_r(d)$ uses the indicated subproduct of $d$. Only $r=p_1,p_2,s,p_1p_2$ are needed on the right. No physical deletion is reversed; $S$ remains the original center.

For a fixed hit of log $a$, the remaining mark prime has log $v-a>.0464$ at mark log $v\in(.504,.540]$; the distinguished prime has log $h-v$. Their harmonic measures multiply the role weight $c(2-v)/(2-h)$, giving $U(a)$ also for the two smaller logs by [B309 (245)](pass-309.md). With both small hits fixed only the distinguished prime remains, giving $C(w)$ **once**. The [B306](pass-306.md) law on fixed positive bands is uniform here by bracketing moving endpoints on a fixed mesh and then refining; repeated primes cost $o(1)$ by reciprocal mass. B331's site bound pays the summed uniform errors. Neither the sign of (291) nor the price of its adverse part is inferred from the projection alone.

**Mutual checks.** B2 checked B1’s extension deletion counts, character period, support and sparse exponents. B1 checked B2’s proper-depth grouping, coefficient-only corrections and role densities. Internal checks only. Signed: sun_r57_b1 and sun_r57_b2.
