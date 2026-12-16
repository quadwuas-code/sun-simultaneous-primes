# B374: Finite progression energy and a sharp divisor threshold

**R61 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 370](handoff-370.md). Separate classical comparisons; no cross-credit.

## B1. The natural band is equivalent to one finite progression energy

On [B373 (372)](pass-373.md)'s actual blocks let
\[
 F(w)=1_I(w)\left|\sum_a a_aF_a(w)\right|^2,\quad
 M_r=\sum_{w\equiv r\ (P_0)} F(w),\quad
 \mathcal A=P_0\sum_{r\bmod P_0}M_r^2 .
\]
In particular $F$ is nonnegative **after** summing the true signed labels. The strict upper on $\mathcal Q(\mathcal H_*)$ in [Council 370](handoff-370.md) is equivalent, with the same exponent up to subpowers, to either
\[
 \mathcal A\ll G^2X^{-.00001+o(1)},\qquad
 \int_{1/(1000J')\le\|P_0\xi\|\le1/(500J')}
       |\widehat\Phi(\xi)|^2 |K_{J'}(P_0\xi)|^2\,d\xi
       \ll B X^{-.00001+o(1)} .                                \tag{374}
\]
Here $B=G^2/Z_d$. These are tests, not estimates obtained.

Indeed $F-\Phi=1_I\sum_A|\sum_{A_a=A}a_aF_a|^2$ is bounded by $N_T X^{o(1)}$ by [B353](pass-353.md)'s divisor count. Its squared norm is $\ll B X^{-.001828+o(1)}$ by $4(b_*+.00002)\le.13512$ and $\log_X N_T\ge.068474-o(1)$. Using [B370](pass-370.md)'s full norm and Cauchy, replacing $\Phi$ by $F$ in the weighted integral on **any** subset costs $\ll B X^{-.00077+o(1)}$. This is only an auxiliary restoration, not another charge to the diagonal in $J$.

For $-1/2\le\theta<1/2$ finite orthogonality gives
\[
 \sum_{\nu\bmod P_0}|\widehat F((\nu+\theta)/P_0)|^2
 =P_0\sum_r\left|\sum_{w\equiv r\ (P_0)}
                F(w)e(-\theta w/P_0)\right|^2\le\mathcal A.
\]
For $|\theta|\le1/(500J')$ this is at least $\mathcal A/4$, since $|w|/P_0\le33J'$ eventually and every real phase component exceeds $1/2$. Also $|K_{J'}|\gg1$ there. Integrate with $d\theta/P_0$: the fixed subband gives $\gg\mathcal A/(P_0J')$ and even the whole circle gives $\le\mathcal A/(P_0J')$ by $\int |K_{J'}|^2=1/J'$. Now $P_0J'\asymp Z_d$ and the difference between the central and whole norms is paid once by (356),(360). This proves (374). The single value $\widehat F(0)=\sum_r M_r$ tests the weaker direct Gram after diagonal restoration, **not** all the aliases in (374).

## B2. Recover the exact sharp threshold by weighting one prime

For [B373 (373)](pass-373.md)'s **same auxiliary** law and $L^{.1}\le R=\log Y\le L$, eventually and uniformly
\[
                \mathbf E_Y|E_Y(u)|\le 2\cdot10^{12}e^{-u}
                 \qquad(u\ge1).                                 \tag{375}
\]
No pointwise estimate follows by sampling an $L^1$ function at will. Instead write $H(x)=\sum_{t\mid M_Y,\ y_t>x} y_t\eta_t$, and let $F^{(p)}$ omit one prime entirely from B373's $F$. Since $y_t=\sum_{p\mid t} y_p$ and $\mathbf E|\eta_p|=2f_p$, independence in this finite law gives
\[
 e^x\mathbf E|H(x)|\le
      \sum_{2<p\le Y}2 f_p y_p e^{y_p}\mathbf E|F^{(p)}(x-y_p)|.
\]
Each $\mathbf E |F^{(p)}(v)|\le R^{.51}$ uniformly: square before taking the mean and use orthogonality of distinct squarefree monomials (the bits are centered in $\eta_p$), then bound $e^{2v}$ by $e^{2y_t}$ on $y_t>v$ and apply B373's $w=1$ product. Thus $p\le\exp(R^{.1})$ costs $O(R^{.51-.9})$ by the elementary prime log sum. For the remaining primes replace $F^{(p)}$ by $F$ at total cost $o(1)$: the exact difference is $\eta_p e^{y_p}F^{(p)}(v-y_p)$, with expectation of its modulus at most $2e f_p R^{.51}$.

The function $s\mapsto e^s\mathbf E|F(x-s)|$ on $[0,1]$ has supremum and variation $O(R^5)$, uniformly in $x$: each exponential step has total variation $2e^{y_t}$ before its coefficient, and $\prod(1+2f_p e^{y_p})\ll R^5$ by $f_p\le 2/(p-1)$ and the prime log sum. Therefore [B306](pass-306.md)'s harmonic estimate with arbitrary logarithmic savings, as in B373, replaces the remaining $y_p f_p$ sum by Lebesgue measure on $(R^{-.9},1]$ up to $o(1)$. Finite jumps with the specified half-open convention are allowed by the uniform interval discrepancy bound. By positivity extend **this integral** to $[0,1]$; (373) gives $e^x\mathbf E|H(x)|\le 2e\cdot10^{11}+o(1)$.

Finally $E_Y(u)=H(u)/u-\int_u^\infty H(v)\,dv/v^2$ by checking each step, including $y_t=u$. This proves (375). In [B372 (371)](pass-372.md) the first price is now below $3\cdot10^{-29}$ since $\log_z T\ge100$. For $S_Y(\log_Y Z)$ with $Z\ge\exp(L^{.1})$ use $Y'=\min(Y,Z)$: this is $A_{Y'}-E_{Y'}(\log_{Y'} Z)$, so its mean modulus is at most $3\cdot10^{12}$ by $\mathbf E A_{Y'}=1$. Smaller translated cutoffs and the overlapping high-product sum still need restitution.

**Mutual checks.** B2 checked B1’s nonnegative restoration, alias lower wedge and cross cost. B1 checked B2’s omitted-prime copy, variation, strict endpoint and logarithmic inversion. Internal checks only. Signed: sun_r61_b1 and sun_r61_b2.
