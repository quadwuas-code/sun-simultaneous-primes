# B361: Exact physical shift weights and the remaining two-factor incidences

**R60 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 360](handoff-360.md). Separate classical comparisons; no cross-credit.

## B1. The common shift and its exact price on the unpruned Gram

Take only [B354](pass-354.md)'s unpaid moving blocks of [B351 (328)](pass-351.md)'s recombined $J$. Work at each fixed common face or derivative, sign dyad and true outer choice of [B353](pass-353.md). Retain all $a_a$ (including the actual signed convolution, mark, unit-root and cutoff masks), $A_a=v^2c$, and extended traces $F_a$ of [B276 (185)](pass-276.md). The sign dyad's multiplicity and the joint frequency exclusions stay **outside** this Gram. Set $I=\{w\in\mathbb Z:0<|w|\le4Z_d\}$ and
\[
 \Phi(w)=1_I(w)\sum_{A_a\ne A_{a'}}a_a\overline{a_{a'}}F_a(w)\overline{F_{a'}(w)},\quad
 P_0=fd,\quad J_s=\lfloor Z_d/(8P_0)\rfloor,\quad
 C(h)=\sum_{w\in I\cap(I-hP_0)}\Phi(w+hP_0)\overline{\Phi(w)} .
\]
No divisibility or Fourier removals from (334)–(344) are taken. With $\mathcal G,G$ of [B360 (346)](pass-360.md), shifting the whole zero extension gives
\[
 |\mathcal G|^2\ll Z_d Q_{\rm shift},\qquad
 Q_{\rm shift}=\sum_w\left|J_s^{-1}\sum_{s=1}^{J_s}\Phi(w+sP_0)\right|^2
 =\sum_{|h|<J_s}\frac{J_s-|h|}{J_s^2}C(h).                       \tag{348}
\]
Indeed the union length is $O(Z_d)$, and $h=s-t$ after translating by $tP_0$. Both punctures and both signs remain on a bounded number of integer intervals, even at $h=0$. Thus $Q_{\rm shift}\ll G^2 X^{o(1)}/Z_d$ is sufficient, not necessary.

Write $z_*=2\rho+\gamma-1$. Since [B353 (332)](pass-353.md) exceeds $-.00002$ and $\rho+\frac14\log_X H_i\le.703775+o(1)$, we have $(z_*-z)_+\le.00007/.75+o(1)$, $\tau\le.00007+o(1)$, $\lambda\le.000056+o(1)$. Hence $\log_X(Z_d/P_0)=z-3\lambda-\log_X f>.092$ eventually by $\log_X f\le\log_X H_i\le.251+o(1)$. Put $b_*$ as in B354. Then
\[
 4(b_*+.00002)-\log_X J_s
 =3\gamma+4\rho-3+\log_X f+.00008-4\tau-5\lambda
 -3(z_*-z)_+-(z-z_*)_++o(1)\le.00028+o(1).
\]
Consequently a bound $|C(h)|\ll Z_d N_T^4 X^{-\eta+o(1)}$ on any $O(X^\xi)$ differences would return at most $(G^2/Z_d)X^{.00028+\xi-\eta+o(1)}$ there. This uses the short share once; the correlation bound is still needed.

## B2. Separate the full two-factor incidence, not the entire modulus

Use [B360 (347)](pass-360.md)'s significant low-true $.8905$-good bins, $n=ma^2$, $m\le L^B$ squarefree for fixed $B$. Keep the actual $\Theta(n+k)$, class, taper and all [B295](pass-295.md) deletions. Let $\mathcal E_j$ be the remaining nonzero [B291](pass-291.md) labels with $\omega(e)=j$, with all distinguished roles inside $c_e=A_e(q_e)/(LV_D\log q_e)$. Put $M_u=\prod_{2<p\le u}p$, $w=X^{1/\log L}$, $z=\lfloor X^{.0002}\rfloor$. Split off from $R_3$ exactly
\[
 \mathcal T=\{t\mid M_z:t\le X^{.020},\ t\nmid M_w\},\qquad
 F_2=\sum_{e\in\mathcal E_2} c_e\sum_{t\in\mathcal T}
       \mu(t)W_t(q_e/t)T_{et}.                                    \tag{349}
\]
These are [B305 (237)](pass-305.md)'s $r=e$ terms: $t$ is odd squarefree, $(t,e)=1$, $t<q_e$, $X^{.8905}<et\le X^{.9107}$. Every such $d=et$ has at least three primes and one at most $z$. Thus [B349 (325)](pass-349.md)'s paid lists miss it: B308 requires all primes above $X^{.540}$, B309/B328 have two primes, and B329/B331 have every prime above $X^{.1535}$. The primes above $X^{.0464}$ recover $e$ uniquely, so [B312](pass-312.md)'s self packet would require $t\mid M_w$. [B313](pass-313.md)'s terminal list has $d>X^{1.109}$.

This is disjointness of signed **incidences**, not disjointness of sites. In $R_3-F_2$ leave even partial hits on these same moduli untouched. There is no physical clipping in (349) and no sign yet.

**Mutual checks.** B2 checked B1’s common cuts, shift normalization and squared exponent. B1 checked B2’s original incidence, arity and disjointness from paid, self and terminal lists. Internal checks only. Signed: sun_r60_b1 and sun_r60_b2.
