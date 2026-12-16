# B285: Bound the complete translated covariance and certify the low-slice loss

**R52 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 280](handoff-280.md). No midpoint council. The two signed tests remain separate.

## B1. A complete translated covariance bound for the actual signed amplitude

Keep the [B282](pass-282.md) near-critical block and [B283](pass-283.md)–[B284](pass-284.md)'s paid removals. Write $E=P_*$ and $\lambda={\rm lcm}(v,v')$. In particular $E>X^{.4432}$, $E\le X^{.502}$, and $R=fP\lambda$ can still vary. At zero translation there is **no mixed swap** in B284: reducing ratios modulo even one exceptional prime gives integer equality by cross multiplication, since $A_i A_j\ll X^{.1526+o(1)}<p$. Opposite swaps at two primes would force a positive ratio equal to its reciprocal and hence $A_i=A_{i'}$, excluded.

For each retained $\alpha=(i,i',h)$ put
\[
 b_\alpha=\frac{X^{.0298}a_i\overline{a_{i'}}\widetilde W_R(h)L_{ii'}(h)}
                  {d^2\sqrt R\, Z_d N_d^2},\quad
 (u_\alpha,u'_\alpha)=\left(\frac{\lambda}{hA_i},\frac{\lambda}{hA_{i'}}\right),
 \quad Q_\alpha(Y)=(Y-u_\alpha-u'_\alpha)^2-4u_\alpha u'_\alpha .
\]
Interpret the fractions at each $p\mid E$. Define the actual signed array and character on the product of these fields by
\[
 D(y)=\sum_\alpha b_\alpha\prod_{p\mid E}\chi_p(Q_\alpha(y_p)),\qquad
 \Psi(y)=\prod_{p\mid E} e_p\!\left(\gamma_p f(P/p)y_p\right).
\]
Scaling $x=\gamma_p h y_p/\lambda$ in (200) shows the remaining (201) after division by $dZ_dN_d^2$ equals $X^{-.0298}\Re\mathcal F$, where $\mathcal F=E^{-1/2}\sum_y D(y)\Psi(y)$. In particular there is **one fixed character** across the actual changing $\lambda$, not one free choice per pair.

Uniformly in every additive translation $t$ we obtain
\[
 \left|\frac1E\sum_y D(y+t)\overline{D(y)}\right|
       \ll X^{o(1)}E^{-1/2}.                                     \tag{203}
\]
This is a complete-array bound, not the required fixed Fourier estimate. Indeed $\sum_\alpha |b_\alpha|\ll X^{o(1)}$ by (196)'s nonzero gcd estimate, and
$|b_\alpha|\ll X^{-.2557+o(1)}/N_d^2$: use $R\gg q/d$, $|\widetilde W|\ll Z_d$, $|L|\ll X^{.0386+o(1)}$ after (199). At any $p\mid E$, distinct monic translated quadratics are individually separable and their product is nonsquare, even with one shared root. The normalized complete cross-term there costs at most $3/\sqrt p$ by the [Weil bound, Lemma 3.1](https://arxiv.org/pdf/1404.1677#page=12).

**Coincidences, even after translation.** Fix the first triple and require equality of the second quadratic to the prescribed translated one modulo a divisor $B>1$ of $E$. Its center and constant determine the unordered pair of slopes at each prime (use their sum and product). For each fixed second $v,v',c$ there are thus $O(1)$ possibilities for its $h\bmod B$ by the first slope, and then at most one $c'$ per choice since $c'\ll X^{.0615}$ is shorter than each prime. There are $O(1+X^{.3285+o(1)}/B)$ actual frequencies per class by (202). The total absolute weight of these partners is
\[
 \ll X^{-.2557+o(1)}C_0^{-1}(1+X^{.3285}/B).
\]
For $B=E$ this is $\ll X^{-.317+o(1)}$. For exactly one coincidence in the pair shape it is $\ll X^{-.2101+o(1)}$ before the **other** prime's saving of at least $.1108$. Summing against the first triple proves (203) with all coefficients unchanged.

At zero shift (203) controls the mean square over the *complete* character group. But $|\mathcal F|^2$ is the **sum** of these translated covariances twisted by $\Psi(t)$, without a further $1/E$. Their absolute total can still cost $E^{1/2+o(1)}$. The one-sided target remains $\Re\mathcal F\le X^{-.0385+o(1)}$ at the literal roots, not a random-character assertion.

## B2. Complete the outward lower on the full true low slice

On [B283](pass-283.md)–[B284](pass-284.md)'s actual upgraded bins,
\[
 D_3<1.8094,\qquad D_5<.0307,\qquad D_7<.0000016 .
\]
Thus $L_{\rm lo}=-4.70741$ is a certified lower on $L_{\rm true}$ in $LV_D$ units. This is a **large loss**, not evidence of a negative actual sum. For the exact signed complement $H$ the corresponding sufficient lower would be $4.67501$ (strict $4.67669$). No such bound has been shown. The separate matched price in B284 suggests keeping both sides of the boundary together.

**True supports and directions.** Put $s=\log_Xe=\beta-d$. For orders $m=3,5$ the unmatched condition forces all marked extra exponents above $y=\max(z,d)$, where $z=.0464$; for $m=7$ use $y=z$ for **all** seventh-order atoms. Thus $s>my$. For the negative prices, overcount by retaining only this lower cutoff and the original low inequality. Sift the remainder through $(.001+d)/3<z$ in exponent, since $d<\beta/4$ in the first two cases and $d<\beta-7z$ in the last. The upper multiplier is $3.563D_0/(.001+d)$, with the exact same small block, finite-band hypotheses, omitted marked primes, physical normalization, genuine linear-prime weights, multiplicities and sifted-list squareful cleanup as in B282–B284. On the true low side the available exponent is always at least $.001$; edge boxes are bounded from within the $d\ge0$ parametrization, not by extending the modulus support.

For the unordered extras with measure $\prod du_i/u_i$ the density at $s$ is
\[
 A_m(s,y)=\frac1{(m-1)!\,s}
 \int_{\substack{v_i\ge0\\\sum_{i=1}^{m-1}v_i\le s/y-m}}
             \prod_{i=1}^{m-1}\frac{dv_i}{1+v_i}.
\]
Indeed insert $\sum u_i/s=1$, integrate out the canceled denominator, divide by $m!$, and scale $u_i=y(1+v_i)$ at fixed $s$. The limiting upper for each $D_m$ is the integral on $.504<x\le.540$, $d\ge0$, $s>my$ of
\[
 \frac72(3.563)D_0 \frac{2-x}{x}\log(x/z-1)
 A_m(s,y)\,J_m\,dx\,\frac{dd}{.001+d},\quad
 J_3=J_5=1,\qquad J_7=\frac{.68(6\beta+d)}{5\beta-1.1111}.
\]

**Reproducible upper arithmetic.** Use B282's scale $U=10^{20}$, upper logarithms and upward products. For each $m$ use $N=200$, $K=\lfloor N(.385/z-m)\rfloor$. Start with $F_0(0)=U$ and other entries zero and apply
\[
 F_{j+1}(k)=\sum_{i=0}^k\left\lceil F_j(k-i)/(N+i)\right\rceil,
 \quad 0\le k\le K,\quad j=0,\ldots,m-2.
\]
Put $B(k)=\sum_{i\le k}F_{m-1}(i)/U$. This overcounts the simplex by full boxes with admissible lower corners, using $1/(N+i)$ per coordinate interval.

Use $[l,h]$ of width $\Delta=.0005$ as in B284, $b=.889-h$, $B_0=.889-l$. Take $a=0,\Delta,\ldots$ while $a<B_0-mz$ and also $(m+1)a<B_0$ if $m<7$. Put $Y=\max(z,a)$ for $m<7$ and $Y=z$ otherwise; set $t=B_0-a$, $s_0=\max(mY,b-a-\Delta)$, $k=\lfloor N(t/Y-m)\rfloor$. The upper uses full numerical boxes and multiplies in order
\[
 \frac72,\ 3.563,\ D_0,\ \Delta,\ \frac{2-l}{l},\
 \log(h/z-1),\ \frac{1}{(m-1)!\,s_0},\ B(k),\
 J_m(b,a+\Delta),\ \log\frac{.001+a+\Delta}{.001+a},
\]
where $J_m$ takes $(\beta,d)$ and each rational factor rounds up once. For $m=3,5,7$ respectively the $13248,8844,6156$ boxes total
$180931170778492054516,\ 3063971965048809689,\ 154679374330981$ units. The stated bounds leave room for arbitrarily small errors. The cheap seventh-order **low** bound is not an estimate of the full $7\mid d_v$ alias.

**Mutual checks.** B2 replayed the scaled quadratic, fixed character, translated coincidence counts and Fourier normalization. B1 replayed the physical low-support upper directions, simplex identity, all three exact integer tables and resulting signed thresholds. Internal checks only. Signed: sun_r52_b1 and sun_r52_b2.
