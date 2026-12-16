# B312: Short reciprocal phases and a growing physical cofactor screen

**R55 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 310](handoff-310.md). Separate classical tests; no cross-credit.

## B1. Sum the moving shifts first: short integer pairs with one actual reciprocal phase

In [B310 (246)](pass-310.md) restore the $(f,k)$ gcd cut at its [B306](pass-306.md) price. Keep $T X^{-.00130}<|h|<2K$ and use [B304](pass-304.md)'s actual smoothed half-window $w$, with $a_j^w=P^{-1}\sum_x w(x)e_P(-jx)$. Extend $k$ to $|k|<L_f$ with multiplier $(L_f-|k|)/L_f^2$ in place of twice the positive weight. Indeed $C_{f,-k}(h)=e_P(-hfWk)C_{f,k}(h)$, whereas the complete correlation at $-u$ gets the opposite phase, and pairing $\pm h$ makes the sum real. The extra $k=0$ costs $\ll X^{o(1)}/L_f$ by [B303](pass-303.md)'s nonzero-twist estimate even on repeated maps. One may instead add zero **after** replacing by [B311 (248)](pass-311.md)'s clean product: at $u=0$ each $D_p$ is still bounded by the same estimate plus $O(p^{-1/2})$, since the two linear sums of $G$ have size $O(\sqrt p)$ by the exact transform of $F$ at zero.

Put $Q_0=fW$, $R=P/L_f$, $D(t)=|L_f^{-1}\sum_{k=1}^{L_f}e_P(kt)|^2$. Use $\sigma_p=f\bar W\overline{P/p}\bmod p$ and $G_f(z)=\prod_{p\mid P}G_p(\sigma_p z)$ with (248)'s local clean $G_p$. Up to $O(X^{-.00130+o(1)})$ the true weighted phase becomes
\[
 \Re\sum_{f,c'}\frac{\Omega\omega_{f,c'}}{FC_0\sqrt P}
 \sum_{h,j}a_j^w\overline{a_{j-h}^w}
 \sum_{|t|\le R X^{.00065}} D(t)\,
 \overline{G_f(z)}G_f(z'),\qquad
 z=t+Q_0 j,\quad z'=t+Q_0(j-h).                                  \tag{250}
\]
Indeed expand $C_{f,k}(h)$ in the two Fourier coefficients, relabel the local argument in (248) by $\sigma_p z$, and the phase in $k$ becomes $e_P(k(Q_0 j-z))$. Sum the complete triangle. For the $t$ tail apply B303's dyadic argument: every full twist of the product costs $O(\sqrt P)$ since the $h$ difference is a unit, including the clean local corrections just checked, and $\sum|a_j^w|\ll\log P$. This order does not use an arbitrary frequency mask inside the $k$ sum.

Here $|j|,|j-h|<K$, so $|z|,|z'|\ll R X^{.00130}<P/2$. On nonzero support both are units. The product's local additive factor is exactly
$e_p((a+b)(P/p)W^2h/(zz'))$:
the $f$ in the denominator of $\sigma_p^{-1}$ has canceled **only in that numerator**. The two real Kloosterman factors still use $ab/(\sigma_p z)^2$ and $ab/(\sigma_p z')^2$. Moreover $z-z'=fWh\ne0$ over the integers; at fixed $W$ each ordered pair allows only $X^{o(1)}$ choices of $(f,h)$ by divisors. This is not a multiplicity bound for $j$ or $c'$ and does not yet save $s_*$ on the signed sum.

## B2. The physical screen can reach $X^{1/\log\log X}$ without increasing the modulus budget

On precisely [B311 (249)](pass-311.md)'s small-kernel bins, write $\ell=\log L$ and now set $w=X^{1/\ell}$, $M_w=\prod_{2<p\le w}p$. Keep **only** incidences $d=et$, $t\mid M_w$, $t\le X^{.02}$ in the new packet; everything else in $\mathcal R$ stays in $R_{\rm other}(w)$ at its original weight. Then
\[
 \mathcal R=D_w-S T_1+R_{\rm other}(w)+o(1).                       \tag{251}
\]
This is an alternative to the old packet, not another subpayment. No progression estimate through the primorial $M_w$ enters.

Here are the tail checks needed to justify the longer screen. Put $\sigma=(\log\ell)/(2\log w)$. For any fixed $C>0$ and $c>0$,
\[
 \sum_{\substack{s\mid M_w\\s>X^c}} C^{\omega(s)}/s
 \ \le\ \exp(-c\ell\log\ell/2+O_C(\ell))\ll_A L^{-A}
\]
for every fixed $A$. Indeed Rankin's product uses $\sum_{p\le w}p^{\sigma-1}\ll\ell$, by convexity $p^\sigma\le1+(\sqrt\ell-1)\log p/\log w$ and the prime harmonic estimates.

If $g=(Q,M_w)>X^{.01}$, some $s\mid g$ lies in $(X^{.01},X^{.02}]$ by successive multiplication, eventually. The fraction of integer sites in $I$ with such a divisor is $\ll_A L^{-A}$: count $\le 2^{\omega(s)}(H/s+1)$ roots and use the tail. Cauchy retains this saving with any fixed powers of $L$ and $2^{\omega(Q)}$, by [B306](pass-306.md)'s same four-group divisor estimate with the fixed moment enlarged. This includes the normalization, actual prime weight and taper. The absolute mark sum $\sum_e|b_e|\prod_{p\mid e}(1_{p\mid Q}+f_p)$ is bounded sitewise: only $O(1)$ primes above $X^{.0464}$ divide $Q$, their band densities have bounded sum and labels have at most three factors.

By B306 normalize the retained incidences first. Completing their centered packet to **all** $t\mid M_w$ costs $o(1)$. Indeed split $t=t_1t_2$ with $t_1\mid g$, $(t_2,Q)=1$; the absolute multiplier is $f_{t_2}/v(t_2)$, and the full sum is at most $2^{\omega(Q)}/V(w)$. The rare $g$ case above is therefore paid; on its complement any omitted $t$ has $t_2>X^{.01}$ and the tail estimate applies since $f_p/(1-f_p)\ll 1/p$. This completion is inside the normalized detector only; it removes no further incidence from $R_{\rm other}(w)$.

Use the exact product of (249). In its proper-divisor correction truncate ordinary inclusion-exclusion at $s\le X^{.02}$: an omitted physical term requires $g>X^{.02}$, while the omitted density sum costs arbitrary log savings by the same tail. All retained moduli are still $\le X^{.8643}$ and $V(w)^{-1}\ll L^{O(1)}$. The [B311](pass-311.md) prefix calculation now gives (251). The signed comparison $D_w+R_{\rm other}(w)\le .00000774$ is still unproved, and the screen does not reach a fixed positive power.

**Mutual checks.** B2 checked B1's shift symmetry, zero translate, CRT phase, tail and divisor multiplicity. B1 checked B2's Rankin bound, physical smooth-part count, centered completion and proper-divisor truncation. Internal checks only. Signed: sun_r55_b1 and sun_r55_b2.
