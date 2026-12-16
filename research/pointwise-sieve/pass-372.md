# B372: Both resonance axes by inversion and a high-product sieve

**R61 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 370](handoff-370.md). Separate classical comparisons; no cross-credit.

## B1. Remove both resonances through the full common modulus, by exact inversion

In [B371 (368)](pass-371.md) the two endpoint arguments are $P_0\mu$ and $-P_0\nu$ modulo $U$, where $\mu,\nu$ are the upper and lower pair frequencies there. For **any fixed** $D\mid Q_1$ the union
\[
  \kappa\equiv0\pmod D\quad\text{or}\quad \kappa\equiv jd\pmod D
\]
contributes, in the original signed nonzero return, at most
\[
 X^{o(1)} Z_dN_T^4\,VT/D                                     \tag{370}
\]
in absolute value. In particular $D=Q_1$ costs $\ll(G^2/Z_d)X^{-.23353+o(1)}$ since $\log_X(VT)\le.007245+o(1)$, $\log_X Q_1\ge.37590-o(1)$ and $4(b_*+.00002)\le.13512$.

Indeed restore $j=0$ **inside this union only**. The first restriction is exactly projection to the mean of the upper pair at $D$, the second to that of the lower pair. Their intersection projects both. This follows by inverting both frequencies in (368) on each actual $(w,h)$ before summing with either mask. By [B362](pass-362.md) and [B355](pass-355.md) the upper mean has magnitude at most $(D,A_1-A_2)/D$: at each prime the common numerator gives the exact equal-slope condition, and the factor at equality is $1-1/p$, not $1$. The same holds at the lower end. All other factors are subpower, so one such bound suffices even on the intersection. The restored $j=0$ part separately obeys this estimate: average the projected product over the entire $w$ period at fixed $h$ and multiply by $|I_h|$. Thus it may be subtracted without spending the original zero price again.

For fixed first label and $b\mid D$, there are $O(V^2C_0/b)$ possible nonzero differences divisible by $b$, without an endpoint loss, since each $A_i=v_i^2c_i\ll V^2C_0$. Each fixes the second $A$ with subpower multiplicity by divisor counting and the actual root count. Summing $b$ times this count over $b\mid D$ gives $X^{o(1)}V^2 C_0=X^{o(1)}N_TVT$. This yields (370) with both signs, punctures, original coefficients and triangle intact. It does not pay the frequencies where both ends oscillate.

## B2. A genuine upper sieve for the entire high-product tail

Use (369) on its original sites. Write $\eta_p=(f_p-1_{p\mid Q})/(1-f_p)$ multiplicatively, $S_Y(u)=\sum_{t\mid M_Y,\ t\le Y^u}\eta_t$ and $E_Y(u)=A_Y-S_Y(u)$. Write $\mathbf E_Y$ for an **auxiliary** product law of the divisibility indicators through $Y$ with independent probabilities $f_p$. The absolute price of Council 370's entire two-factor residual is at most
\[
 \begin{aligned}
 300\,\mathbf E_z|E_z(\log_z T)|
 +300\sum_{\alpha=1/2,1/4,\ldots}^{*}
   \sum_{a,b,d} f_{[a,d]}\frac{f_b}{v(b)}
       \mathbf E_Y |S_Y(\log_Y(T/(ab)))| +o(1),                   \tag{371}
 \end{aligned}
\]
where $*$ stops at the last $\alpha\ge(\log L)^{-4}$, $Y=z^\alpha$, $ab\mid M_z/M_Y$, $ab\le T$, $d\mid M_{Y^2}/M_Y$, $(b,d)=1$, and
$X^{.04\sqrt\alpha}<d\le X^{.04\sqrt\alpha+.0004\alpha}$. In particular $a,d$ **can overlap**.

First take absolute values: by [B291](pass-291.md) and [B326](pass-326.md) at most $5\cdot3$ distinct two-prime marks can divide $Q\ll X^2$, each $|b_e|<.150$ eventually by Mertens; use $3$ and relax all mark restrictions only here. Choose the first dyadic $\alpha$ starting at one for which $g_Y=(Q,M_Y)\le X^{.1+.1\sqrt\alpha}$. If $\alpha<1$, then $g_{Y^2}/g_Y>X^{.04\sqrt\alpha}$; successive multiplication gives the stated $d$. Now $A_z=0$, so expand $-S_z$ in its through-$Y$ part and its large part $ab$, $a\mid Q$, $(b,Q)=1$. The latter multiplier has modulus $f_b/v(b)$. Retain $[a,d]\mid Q$, drop the other large tests for the upper. If no dyadic works, some divisor in $(X^{.1},X^{.101}]$ is smooth through the smallest $Y$. The root count and Rankin exponent $1/\log Y$ give arbitrary log savings by [B312](pass-312.md)'s argument; $|E_z|\le(1+2^{\omega(Q)})/V(z)$, so [B306](pass-306.md)'s moments pay these sites.

For fixed $g_Y=g\le X^{.2}$ and $r=[a,d]$ (or $r=1$ at $\alpha=1$), force $gr\mid Q$ on actual unit roots. Apply [B314](pass-314.md)'s integer square off $gr$ with radius $X^{.1}$, forbidding $P$ through $X^{.01}$ and $Q$ through $Y$. The expected log in its unrestricted normalizer is $\le(.01+2(.0002)+o(1))L$, so the retained fraction exceeds $.8$. In the main upper the forced density $\prod_{p\mid gr}(1-1/p) f_p$ restores all missing prime-screen factors on $P$, since $p\le z$. Thus with the genuine $\Theta(P)$ bounded by $(1+o(1))L$, original taper and dyadic factor $1/2$ as in [B322](pass-322.md), Mertens gives at most $100 f_r V(Y) f_g/v(g)$. The last two factors are exactly the product-law probability of $g$. Total normalized rounding is $O(X^{.2+.020+.0404+2(.1)-.90+o(1)})$ even by counting $g,ab,d$ separately; all multipliers are subpower. Extend $g$ only in these nonnegative main uppers. This proves (371) with no signed law asserted for actual sites.

The first product-law norm and all lower-scale translated norms still require **uniform** bounds. A fixed tiny probability multiplied by a power of $\log X$ does not suffice.

**Mutual checks.** B2 checked B1’s projected zero restoration, exclusion and divisor multiplicity. B1 checked B2’s actual-product split, shared forced factors and upper-sieve normalization. Internal checks only. Signed: sun_r61_b1 and sun_r61_b2.
