# B376: Inverse CRT audit and the true intermediate-prime cutoff

**R61 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 370](handoff-370.md). Separate classical comparisons; no cross-credit.

## B1. Frozen audit: reverse the joint frequency map

Recheck [B371 (368)](pass-371.md) from the three local characters rather than from the double transform. Label them $\ell\bmod f$ and $r,s\bmod U$ on the upper and lower ends, respectively. The inverse map is
\[
 \begin{aligned}
 j&=U\ell+f(r+s)\pmod R,\qquad \kappa=P_0r\pmod U,\\
 e(jw/R+\kappa h/U)&=
 e\!\left(\ell w/f+r(w+hP_0)/U+sw/U\right).                     \tag{378}
 \end{aligned}
\]
It is bijective: $\ell=j\bar U$, $r=\kappa\overline{P_0}$ and $s=(jd-\kappa)\overline{P_0}$ on the indicated moduli. Thus no local density or extra $1/U$ enters on inversion. The actual $p\mid d$ constants do not create characters. With $N=\lfloor4Z_d\rfloor$, $j=0$ selects $\ell=0,r+s=0$, **not** $r=s=0$; on each central shift its geometric factor is $2N-1-|h|P_0$ by deleting both distinct punctures. This checks the separate zero used in [B372](pass-372.md).

For either same-end pair the complete local mean at slopes $\lambda,\mu$ is
$p^{-1}\sum_{x\ne0} e((1-\mu/\lambda)x/p)=1_{\lambda=\mu}-1/p$:
in the conjugated Kloosterman product orthogonality fixes the second variable at $\mu x/\lambda$. At $D\mid Q_1$ the two projections set $r=0$ or $s=0\bmod D$. On $j=0$ these coincide, so their union restores that part **once**, including any nonzero components off $D$. The checks preserve the two-end masks and signs; the open mixed test (376) is unchanged.

## B2. Restore the three-factor cutoff with its true intermediate prime

On [B370 (367)](pass-370.md)'s original predicates let
$[F]_3=\sum_{e\in\mathcal E_3} b_e\mathcal L_I^0[1_{e\mid Q}F(e,k)]$, so all weights are nonnegative and keep their old multiplicities. Put $\Xi=\sum_{p\in\mathcal P}\eta_p$ with the **actual** [B366 (359)](pass-366.md) band, $u_p=\log_z(T/p)\ge88$ and $T=X^{.020}$. By (359) and [B372](pass-372.md)'s exact finite products,
\[
 \begin{aligned}
 D_{w,3}+H_3
   &= [A_w+1_{\mathscr A_3^c}A_z\Xi]_3
       -[1_{\mathscr A_3^c}\sum_{p\in\mathcal P}\eta_p E_z(u_p)]_3,\\
 [\sum_{p\in\mathcal P}|\eta_p|\,|E_z(u_p)|]_3
   &\le 10^{-19}\qquad\text{eventually}.                         \tag{379}
 \end{aligned}
\]
The full $A_w$ remains even on matched rows. There is **no** $-A_w$ in $K_3$.

For the fresh absolute bound, $Q\ll X^2$ has at most 43 distinct primes above $X^{.0464}$; by [B291](pass-291.md), [B294](pass-294.md) each $|b_e|<.31$ eventually (at most two roles, ratio $\le 4/1.1093+o(1)$ times $e^{\gamma_{\rm E}}(1.3/28)+o(1)$). Use $.31\binom{43}3<5000$ only in this upper. Apply [B372 (371)](pass-372.md) afresh with $T/p$ in place of $T$ and $|\eta_p|\le1_{p\mid Q}+f_p/(1-f_p)$. For the first part additionally force $p$ in the unit-root square: $p>z$ is disjoint from $g,a,b,d$ and $p\le X^{.0024}$ is inside the prime screen, hence contributes $f_p$. The rounding exponent increases by at most $.0024$ after summing over $p$. The rare smallest-$Y$ case still costs $o(1)$, since $\sum_{p\in\mathcal P}|\eta_p|=O(1)$ sitewise by the lower size $z^6$ and [B368](pass-368.md)'s reciprocal sum.

The combined main factor is at most $100(5000)\sum_{p\in\mathcal P}(f_p+f_p/(1-f_p))<7\cdot10^5$ eventually. Multiply this by $2\cdot10^{12}e^{-88}$ from [B374](pass-374.md) and by the translated upper separately. The latter before this factor is $<3\cdot10^{12}\cdot400 e^{-141}+o(1)$ by [B375](pass-375.md): $ab\le T/p$ still, and the short log interval for a prime in $ab$ has unchanged length, with $ab>1$ there. This gives (379), a distinct error, not a reuse of (377) or any matched credit. The sign of $\Xi$ on the complementary rows still matters.

**Mutual checks.** B2 checked B1’s inverse map, joint zero, punctures and conjugated slopes. B1 checked B2’s retained self screen, disjoint forced prime and separate absolute price. Internal checks only. Signed: sun_r61_b1 and sun_r61_b2.
