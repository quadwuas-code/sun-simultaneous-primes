# A196: Shrinking zero isolation and a two-sided transfer on the detector

## A1. A shrinking isolation window suffices on a positive measure of scales

Take [Council 195](handoff-195.md)'s classical A1 hypotheses: $L=\log Y$, the same primitive character and simple matching zero $\beta+i\gamma$ with $\Delta=L(1-\beta)\le48$, and all [A190](pass-190.md) conductor, largest-prime and height conditions throughout $Y'=e^{yL}$, $1\le y\le1.05$. Suppose no other zero of that character has
$$
 d=L(1-\beta')\le J,\qquad |\tau|=L|\gamma-\gamma'|\le R_*
$$
for sufficiently large fixed $J,R_*$. Then **on a set of $y$ of measure $\gg1$**,
$$
 \boxed{\displaystyle\sup_{\text{allowed interval},\ |u|\le(\log\log Y')^C}
                   \sum_D\mathcal T_D^4\gg\log Y'.}                 \tag{1}
$$
Use [A195 (1)](pass-195.md) at $Y'$ with $e=1$, both $.0005$ floors and the actual divisor interval there. No #003 or #384, no assertion of zero existence, and no conclusion against Sun's conjecture.

### Average after the signed transfer

At each scale take A195's $M_a$ and put $m_a(y)=(yL)^2M_a/(Y'L)$. We have $|m_A|\le m_1\asymp1$. By A195's signed transfer, including the $e^{-55}$ sieve gap, it suffices to get $\Re m_A\ge e^{-51}m_1$. Write $x=\log p/L$, $s=pq/Y'$. The actual strip $\mathcal D$ in $(x,y)$ has $1\le y\le1.05$ and
$$
 .988y/3-2\log c/(3L)-(yL)^{.01}/L-y/(\log(yL))^a
       <x\le y/3-\log c/L-(yL)^{.01}/L
$$
with the fixed cutoff exponent of [A188](pass-188.md). Its perimeter is bounded and its width is at least $.002$. Write $\mathcal D_y$ for its slice.

Use A195's dyadic explicit formula before averaging, with the **common** height cutoff $Y^{.0125}$: $|\gamma|<12Y^{.012}$ already at $y=1$. Both prime scales exceed $Y^{.32}$ up to constants. The shifted-line, prime-power and distant-height errors remain power-small, and deleting the endpoint dyads costs $O(1/L)$ after normalization. The $d>J$ tail in either slot costs $O(\sum_{j\ge\lfloor J\rfloor} e^{-.32j+.052(j+2)})+o(1)$ uniformly by A195's zero count, using its total count for $\beta'\le.8$. The retained list has size $O_J(1)$ with multiplicities. Restore the endpoint pieces in its integrals at cost $O_J(1/L)$. Since $dp\,dq=Y'L\,dx\,ds$ and $N(sY')=1/(4\sqrt s)+O(Y^{-1/2})$, each retained ordered pair contributes to $m_A$, up to $o_J(1)$,
$$
 \int\frac{\Phi(s)}{4\sqrt s}s^{(-d_2+i\tau_2)/L}\,ds
 \int_{\mathcal D_y}e^{-d_1x-d_2(y-x)}
                   e^{i((\tau_1-\tau_2)x+\tau_2y)}\,dx,
 \qquad \tau_i=L(\gamma-\gamma_i).
$$
The two negative densities have given a plus. With both zeros matched this is $e^{-\Delta y}m_1(y)+o(1)$ by the prime number theorem.

For any other pair the phase gradient has norm at least $R_*/2$. Integrating in $y$ as well, integrate by parts on $\mathcal D$ in the unit direction of that gradient. The boundary length and the $C^1$ amplitude bound give $O_J(1/R_*)$ even when the two ordinates coincide away from the match. Choose $J$ then $R_*$ so the total integrated error is below $e^{-54}\int m_1$ for large $Y$. As $\Delta y\le50.4$, the integral of $\Re m_A-e^{-51}m_1$ is bounded below by a positive constant. Boundedness therefore gives the asserted measure and (1). Varying scale is essential to this argument: at a fixed scale the equal displaced ordinates need not lose by oscillation in $x$.

## A2. A two-sided transfer at the original prime threshold

Keep [Council 195](handoff-195.md)'s $F=F_{\rm bal},x,Y,U,V,M,T_t,L_F$. Let $\mathcal R$ be its requested squared discrepancy:
$$
 \mathcal R=V^{-1}\sum_{V/40<v<40V}
       \sup_{U/2\le t\le2U}
       |T_t(v)-\operatorname{avg}_{v'\in I(v)}T_t(v')|^2
$$
over integer partners with the common partition, $d=1$, lengths $\asymp X^{.000534}$. Then for every packet, writing $Q=Q_G(F)$,
$$
 \boxed{\displaystyle M^2\mathcal R\ll X^{o(1)} M Q+X^{-.11},
       \qquad M Q\ll M\sqrt{\mathcal R}+X^{-.00015}.}                \tag{2}
$$
The first direction is classical; the second uses [A195](pass-195.md) and thus external [#384](handoff-195.md) including modulus one, no LPZ or local replay. In particular for a fixed packet among $X/(KM)$-separated $x\in[X,2X]$ at most
$$
                  X^{.0004+o(1)}M/D
$$
can violate $\mathcal R\le X^{-.0002}/M^2$. This last assertion uses only the RH part of #384. It is not a uniform saving at a specified $x$.

### Pay one full detector factor before summing the column energies

Write $P_F(y)=\sum_n k(y,n)F(n)$ as in [A174](pass-174.md), with $k=0$ off truncation. Define
$$
 C_m=B\int\psi(x/(Ky))G(x/y)|k(y,m)|\,dy/y,\qquad
 E_m=B\int\psi(x/(Ky))G(x/y)|k(y,m)||P_F(y)|^2\,dy/y .
$$
By rapid decay on scale $D$, the row sums of $|k|$ are $O(1)$ on the support and $\sum_m E_m\ll BQ$. By [A169](pass-169.md)'s freezing, $C_m\ll G(x/m)+X^{-.24}$ since $KM/Y\ll X^{-.24}$. Thus
$$
 |L_F(m)|^2\le C_m E_m,\qquad |L_F(m)|\ll X^{o(1)}C_m.
$$

For $p$ prime in $(U/2,2U]$ put $S(v)=U^{-1}\sum_p G(x/(pv))$, $\mu=U^{-1}\#\{p\}/M$. Then
$$
             V^{-1}\sum_v |S(v)-\mu|^2\ll 1/U .
$$
Indeed expand $G-1/M$ in nonzero frequencies of total absolute coefficient sum at most one. For each frequency separately, smooth-majorize the $v$ interval and open the square as in [A184 (2a)](pass-184.md). The off-diagonal derivatives in $v/V$ are between constant multiples of $K/U$ and $KM$, with $K/U\gg X^{.09}$ and $KM\ll V X^{-.07}$, so Poisson gives arbitrary saving. Sum by the norm triangle inequality.

At $S(v)>4/M$ we have $S(v)\ll |S(v)-\mu|$. Thus the second bound on $L_F$ pays $O(X^{o(1)}/U)$ for the normalized sum of $\sup_t|T_t(v)|^2$ there. Otherwise Cauchy at **each** threshold gives
$$
   \sup_t |T_t(v)|^2\ll
          \frac{X^{o(1)}}{MU}\sum_p E_{pv}.
$$
The sums on the right use all marked primes. Since each $m$ has boundedly many such divisors and $UV=B$, the normalized sum here is $\ll X^{o(1)} Q/M$. The supremum of an absolute block average is bounded by the average of the suprema, an $\ell^2$ contraction on the common partition. This proves the first bound in (2) since $M^2/U\le X^{-.1166}$.

The reverse bound follows by the exact projection identity of Council 195, Cauchy over the distinct products $qr$, and $|\langle F,C\rangle_G|\ll X^{-.00015}/M$ by A195. For the separated count use the first bound and [A186 (2a)](pass-186.md)'s proof with threshold $X^{-.0002-o(1)}/M$ and the balanced prime interval instead: its squared transform argument uses just the same elementary symmetric identity here on products inside $[B/8,8B]$. Squaring the reduced threshold costs $X^{.0004+o(1)}$ in the count. The continuous term $X^{o(1)}/D$ is still negligible compared with $X^{-.0002-o(1)}$. In particular the two-sided transfer does not assume that the centered discrepancy is small on the original exceptional starts.

**Mutual checks.** A2 checked the sharp strip, real row normalization, common height and tails, scale oscillation and sieve gap. A1 checked the detector variance, column normalization, threshold, projection and separated-center count. Internal checks only. Signed: sun_r38_a1 and sun_r38_a2.

**Milestone 50/100 (+0).** A1 meets the hypothetical diagnostic, not zero existence or exclusion. A2 retains a sparse set of possible exceptions. Neither proves prime pairs for every start.
