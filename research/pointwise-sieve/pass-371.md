# B371: Two sharp Fourier endpoints and the physical smallest-prime pairing

**R61 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 370](handoff-370.md). Separate classical comparisons; no cross-credit.

## B1. Joint transform with the exact two punctures

Keep the **entire** $\mathcal H_*$ of [B367 (360)](pass-367.md) on [B361 (348)](pass-361.md)'s original moving blocks. Use neither B368's label cut nor B369's mode cuts. Put $N=\lfloor4Z_d\rfloor$, $R=fU$ with $U=Q_1\operatorname{lcm}(v_1,\ldots,v_4)$, $P_0=fd$. For $\sigma=\pm$ set
\[
 D_\sigma(t)=\sum_{\substack{h\in\mathcal H_*\\\sigma h>0}}
       (J_s-|h|)J_s^{-2} e(th/U).
\]
For $0<|j|\le R/2$ use centered representatives as in [B363](pass-363.md). Write $y=e(j/R)$,
$\alpha_+=y^{-N}/(1-y)-1$, $\beta_+=-y^{N+1}/(1-y)-1$,
$(\alpha_-,\beta_-)=(\beta_+,\alpha_+)$. Then the full nonzero return for this quadruple is exactly
\[
 \begin{aligned}
 &\sum_{j\ne0}\sum_{\kappa\bmod U}
 c_d L_f(j\bar U)L_{+,U}(\kappa\overline{P_0})
 L_{-,U}(j\bar f-\kappa\overline{P_0})\\
 &\hspace{15mm}\cdot\sum_{\sigma=\pm}
  [\alpha_\sigma D_\sigma(\kappa)+
    \beta_\sigma D_\sigma(\kappa-jd)] .                         \tag{368}
 \end{aligned}
\]
Here $c_d$ retains the constant factors at $p\mid d$. The $L$'s use normalized negative Fourier sign on the four factors at $f$ and the respective two ends at $U$, each with its actual conjugations. Indeed $w+hP_0=w\bmod f$; on $U$, $u=w+hP_0,v=w$ are independent complete coordinates in the joint transform since $(P_0,U)=1$. The twist $-jw/R-\kappa h/U$ gives exactly those three frequencies by CRT. For $h>0$ the interval is $[-N,N-hP_0]$, for $h<0$ it is $[-N-hP_0,N]$. Both contain $0,-hP_0$, which must **both** be removed. Thus $W_h(j)=\alpha_\sigma+\beta_\sigma e(-jdh/U)$, proving (368).

At a prime of $U$ active only at the upper end the empty lower factor forces $\kappa=jd\bmod p$; only at the lower end forces $\kappa=0\bmod p$. A singleton active trace forces $p\nmid j$ by [B363](pass-363.md). For two active traces at an end the zero-frequency factor is $1_{\rm equal\ slopes}-1/p$ by [B355](pass-355.md), not a uniform small error.

Sum (368) with the exact $a_{a_1}\overline{a_{a_2}a_{a_3}}a_{a_4}$ for $A_1\ne A_2,A_3\ne A_4$, keeping every face, derivative and sign dyad, product multiplicity outside. Add $j=0$ separately at [B368](pass-368.md)'s price once. This identity has not paid the mixed return.

## B2. Restore before splitting, then pair the actual smallest prime

Keep [B370 (367)](pass-370.md)'s predicates, weights, all labels and all deletions. Write $T=X^{.020}$, $g=(Q,M_z)$ and $A_u,E_u$ as in [Council 370](handoff-370.md). On the original $e\mid Q$ support, [B362 (351)](pass-362.md)'s multiplier is exactly $K_2=A_z-A_w+E_w-E_z$: subtract the two full finite products, then put back the sharp cutoff in each. Thus [B365](pass-365.md)'s $H_2$ plus [B312](pass-312.md)'s two-factor $D_{w,2}$ uses $A_w$ on $\mathscr A_2$ and $A_z+E_w-E_z$ off it, with the original $b_e$ throughout. Only $E_w$ is already absolutely negligible in aggregate. Since $b_e<0$ the unpaid tail has **positive** exterior weight $|b_e|$.

For $p=P^-(g)$ when $g>1$, factor $t=ab$, $a\mid g$, $b\mid M_z/g$. The multiplier before the cutoff is $\mu(a)f_b/v(b)$. Pair $a$ not containing $p$ with $pa$ to get
\[
 E_z(Q)=
 \begin{cases}
 \displaystyle\sum_{b\mid M_z,\ b>T} f_b/v(b),&g=1,\\[3pt]
 \displaystyle-\sum_{a\mid g/p}\mu(a)
       \sum_{\substack{b\mid M_z/g\\T/(pa)<b\le T/a}}
          f_b/v(b),&g>1 .
 \end{cases}                                                     \tag{369}
\]
The left endpoint is open and the right closed, even for $b=1$. Hence a single distinct present prime contributes nonpositively, regardless of its valuation. Any positive summand on $g>1$ needs an odd number of other present primes in $a$, with $a\le T$; there is no small upper bound on $g$ itself. The signed residual for the full complement is still open.

**Mutual checks.** B2 checked B1’s CRT frequencies, signs, two subtractions and empty-end congruences. B1 checked B2’s co-tail centering, support, multiplier sign and half-open cutoff. Internal checks only. Signed: sun_r61_b1 and sun_r61_b2.
