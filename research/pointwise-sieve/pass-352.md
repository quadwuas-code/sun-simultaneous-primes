# B352: The moving conductor fence and true marked incidences

**R59 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 350](handoff-350.md). Separate classical comparisons; no cross-credit.

## B1. Move the actual lower boundary and fence the two rough obstructions

Use only [B351 (328)](pass-351.md)'s $J$ with $\rho>.64095$. For an actual term of [B347](pass-347.md)'s rebuilt array write $q=SP$ as in [B348](pass-348.md), $\pi=\log_XP$, $t_1\ge t_2$ its two largest rough prime exponents (second zero if absent), $\Delta=.64804-\rho$. Then
\[
 0\le\delta\le\Delta<.00709,\quad
 \pi>.43182+2\delta,\quad \log_XS>.13895 .
\]
Indeed a contributing extension has $d_0=P$ because one omitted rough prime would force $\rho\le.60164$; now use $\rho\le\min(.64804,.42504+\pi/2)-\delta$ and $\pi\le.502$. By [B344](pass-344.md)'s continued-index argument, using $.0928<.138985$, the gap exponent is at most $D_*=\max(.00004,\Delta-.00004)$. Select $m\mid S$ as there with $.007\le u=\log_Xm\le.007+D_*\le.01405$ and remaining gap $\le D_*+u$.

**Distinguished prime.** If $t_1>.44588$ use $Q_1$ that prime, $f=q/(mQ_1)$, $i=2$. Then $\log_X(fM^2)\le.21621+o(1)<t_1/2$. The CRT difference of unequal $v^2c$ is at most $X^{.0898+o(1)}$, too small for a nontrivial gcd against $Q_1$. Use $\rho+t_1/8\le.703775$ by the actual penalty, not the two-prime rule.

**Other shapes.** If $t_1\le.44588$ take $y_0=\min(.251,.22294+4\Delta)$ and, whenever $t_1\le2y'$ and $t_2\le y'$, use $y'=\min(y_0,.22266+4\Delta)$ instead. For either selected $y$, at most one prime log exceeds $y$, and the largest is at most $2y$. At $y_0$ this follows from the two-prime penalty if $t_2>.22294$. Since $2\pi/5\le.2008<y$, the [B349](pass-349.md) greedy rough divisor has log $\le y$ leaving rough log $\le2y$ (use the unit when $\pi\le2y$). We have $3y-\rho-2u\ge.00586$: the old lower $.00670$ loses at most $.00084$, and on the extended cap edge $.251$ the direct lower is $.09104-\Delta$. Thus a divisor of $S/m$ extends the rough divisor to $f$ with log $b'\in[\rho-u-2y,y]$, and some $i=0,1,2$ has $\rho+u-2y\le b'+iu\le y$. Take $Q_1=q/(mf)$; $\log_XQ_1\ge.37590$ and $\log_XH_i\le y+o(1)$ for [B344](pass-344.md)'s $H_i$.

Consequently the unfactored mixed **ceiling before** the extra savings has
\[
 \rho+\tfrac14\log_X H_i\le .703775+o(1),
 \qquad \le .703705+o(1)\quad\text{on the improved shapes}.      \tag{330}
\]
The old $\rho+y_0/4$ is exactly $.703775-(\Delta-.007015)_+$. Every potential excess above $.703705$ requires $\Delta-\delta<.00007$: this follows directly on the distinguished prime; otherwise $t_1>2y'$ forces $\Delta<.00007$, or $t_2>y'$ gives it by the penalty or $\Delta<.00007$. In that last implication $y'=.251$ cannot fail. Select on individual conductors, sort by $i$ and bound scale endpoints with $o(1)$ losses. The physical precharge and signed estimate are separate; no new profile or cutoff has been priced here.

## B2. A genuine one- or two-prime incidence bound before truncation constants

On [B351 (329)](pass-351.md)'s $6$–$12$ strip temporarily **allow all arities of $g<z$**. Keep the other predicates, including the actual fixed $\epsilon$ screen and [B295](pass-295.md) deletions. For $\ell=1,2$ use the test
\[
 T_\ell(F,\psi)=\sum_e L|c_e|\mathcal L_I^0
 \left[1_{e\mid Q}1_{\rm strip}F(g)
       \sum_{\substack{b\mid h,\ \omega(b)=\ell\\p\mid b\Rightarrow z^6<p\le z^{12}}}\psi(b)\right]
\]
with nonnegative bounded weights at fixed $\epsilon$. Here $p$ ranges over primes. Each $b$ counts **one** unordered set. This is an upper-bound test, not a substitution for $\mu(h)$.

Set $Y=z^6$, $R=X^{r_\ell}$ with $r_1=.00334$, $r_2=.00214$. For squarefree $E=egb$ made of pairwise disjoint labels use the unit roots of $E\mid Q$ and forbid $p\mid P$ through $R$, also $p\mid Q$ through $Y$, on odd primes off $E$. This holds because every through-$z$ factor of $Q$ was placed in $g$ and $P^-(h)>Y$; $P$ is a genuine large prime. Let $\gamma_p$ be this forbidden fraction, $1-\gamma_p=(1-1/p)(1-f_p1_{p\le Y})$, and $J_E$ the normalizer from [B314](pass-314.md) through $R$, with these densities. Then
\[
 T_\ell(F,\psi)\le (1+o(1))\frac L2
 \sum_{e,g,b} L|c_e| F(g)\psi(b)\frac{f_e f_g f_b}{J_E}
       +O(X^{-.00002+o(1)}).                                    \tag{331}
\]
Sum on the right over possible labels without requiring a simultaneous site. On each unit root use the square of the normalized sum of $\prod_{p\mid d}(\gamma_p-1_{\rm forbidden})/(1-\gamma_p)$ over allowed squarefree $d\le R$. It equals one on survivors and has complete mean $1/J_E$ by orthogonality. The unit-root density is $\rho_E/E\le f_e f_g f_b$. The taper integral in the original class gives $\varphi(D)/D=1/2$, with $\Theta(P)\le(1+o(1))L$.

For the rounding error expand each pair of square terms into residue classes. At most three forbidden residues per prime, bounded local denominators, root multiplicity and all fixed-$\epsilon$ weights cost subpowers. Including normalized taper variation, the exponent is at most
\[
 .8907+.0002+.0024\ell+2r_\ell-.90=-.00002
\]
for **both** choices. We have not applied a progression estimate to $E$ above its permitted depth. The price of $1/J_E$ and the actual harmonic weights in (329) still need to be combined.

**Mutual checks.** B2 checked B1’s shifted divisor gaps, two prime fences, overlap and both cap edges. B1 checked B2’s true unit-root screen, unordered incidence count, normalized taper and both CRT margins. Internal checks only. Signed: sun_r59_b1 and sun_r59_b2.
