# B309: A fixed-slope phase test and a second disjoint signed sector

**R54 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 300](handoff-300.md). Separate classical comparisons; no cross-credit.

## B1. A fixed-slope frequency cut and a sharp limitation of the size-only route

Return from [B308](pass-308.md) to the **linear** mean just before (240), with the same actual $\lambda_\ell$. For a unit slope vector $s$ define
\[
 B_{s,u}(t)=P^{-1/2}\sum_{x\bmod P}K_s(x)K_s(x+u)e_P(-tx).
\]
Every local factor is bounded by [FKM, Corollary 3.3](https://arxiv.org/pdf/1405.2293#page=18), since $u$ is a unit. The one-sided sufficient price becomes
\[
 \frac1{\sqrt P}\Re\sum_\ell\lambda_\ell
        \sum_{t\bmod P} B_{b,u}(t-y)\overline{B_{a,u}(t)}
 \ll X^{-.00130+o(1)}.                                           \tag{244}
\]
This is exact Plancherel. At $p\mid P$, if $j=t\overline{P/p}\bmod p$, the local factor is explicitly
\[
 p^{-1/2}\sum_{r\ne0,j}e_p(s_p/r+s_p/(j-r)+u r).
\]
Indeed open both normalized traces and use additive orthogonality, with $r$ the frequency from the shifted trace. In particular the two rational phases retain the actual slopes and shift.

For each record one may delete the union of **any** $\le\sqrt p X^{-.00130}$ residues of $t\bmod p$ per exceptional prime $p$, including $0,y$. For a selected prime the local cost divided by $\sqrt p$ is immediate; every unrestricted prime gives $O(1)$ after its corresponding division by Plancherel back to four distinct maps and FKM. Use inclusion-exclusion on the at most two primes. One may additionally remove $\le \sqrt P X^{-.00130}$ individual global residues per record. No assumption on the signs or independence of the retained coefficients is made.

**What the Hilbert–Schmidt and individual complete bounds cannot prove.** Put $m_u=\sum_{\ell:\,u_\ell=u}|\lambda_\ell|$, $m=\sum_u m_u$. Then $\max m_u\ll X^{-.341+o(1)}$ by B308's shift multiplicity and the $h$ coefficient mass. For this diagnostic only, on the same shift support consider the artificial matrix
\[
        D'_{x,x+u}=P^{-1/2}m_u K_a(x)K_a(x+u).
\]
It has entry bound $O(m_u)$ and squared Hilbert–Schmidt norm $\ll\sum m_u^2\ll X^{-.341+o(1)}$, much smaller than (242)'s upper. Yet
\[
     P^{-1/2}\langle K_a,D'K_a\rangle
       =\sum_u\frac{m_u}{P}\sum_x K_a(x)^2 K_a(x+u)^2
       =(1+o(1))m
\]
by [FKM, Corollary 1.7 and §3.2](https://arxiv.org/pdf/1405.2293#page=6): there are two distinct maps of multiplicity two at every prime. Even the individual complete bounds alone allow this behavior. In place of $J_\ell$ use $P^{-1/2}(\overline{\lambda_\ell}/|\lambda_\ell|)K_a(x)K_a(x+u)^2$ for nonzero weights; the complete first test is $O(\sqrt P)$ before normalization and every complete product of two such records is $O(1)$, even with a twist.

Thus if $m$ already meets the price the true triangle bound works; if $m$ exceeds it by a power, the cited **size constraints alone** cannot certify the true direction. The diagnostic does not have the original $b,y$ phases, is not a physical row or a claim of saturation, and is never inserted in the ledger. What remains in (244) is precisely signed cancellation with those phases present.

## B2. A second sign, on a disjoint sector meeting actual mark primes

In [B307 (241)](pass-307.md), on [B306](pass-306.md)'s same small-kernel bins, take $d=ps$ for primes with
\[
 .0464<x=\log_Xp\le .3505,\quad
 .540<y=\log_Xs\le .8905,\quad .8905<x+y\le1.109 .
\]
The **entire** normalized signed contribution here is at most $.000001127$ eventually. Unlike [B308 (243)](pass-308.md), the correctly grouped coefficient has positive sign after a summably small deletion correction.

Indeed $s$ misses every $e$. In $F_*(ps)=-S+B_p$, with $S$ from B308, $p$ cannot be the distinguished prime (its exponent would exceed $.3505$) or a single-prime mark. Hence
\[
 B_p=\sum_{e:\,p\mid e}
       \alpha_e\frac{J_e}{LV_D} f_{e/p}.
\]
These are precisely positive three-factor incidences: the two other factors contribute two minus signs to the coefficient change. For computing this **coefficient** alone one can restore all the excluded B295 labels, giving $\widetilde B_p$. The error $\Delta_p=\widetilde B_p-B_p$ is nonnegative, uniformly bounded by the prime reciprocal bands, and $\sum_p f_p\Delta_p\ll X^{-.002+o(1)}$ by [B295](pass-295.md)'s reciprocal mass. For each actual $Q$, $\sum_s|1_{s\mid Q}-f_s|\ll1$ on this band, so $\sum_s|T_{ps}|\ll I_p+f_p T_1$ with [B308](pass-308.md)'s notation. [B261 (159)](pass-261.md) thus pays $\sum_p\Delta_p\sum_s|T_{ps}|=o(1)$. No deleted physical sites are reinstated.

Uniformly in $p$ the restored coefficient is
\[
 \widetilde B_p=
 \frac{1.3 e^{\gamma_{\rm E}}}{28}
 \int_{.504}^{.540}\int_{.8905}^{.8907}
 \frac{2-w}{(2-h)(w-x)(h-w)}\,dh\,dw+o(1).                      \tag{245}
\]
Here the other mark prime has exponent $w-x\ge.1535$ and the distinguished prime $h-w>.3505$. Sum these ordered roles by B306's singleton prime law and [B294](pass-294.md)'s uniform normalization. A fixed fine mesh gives uniform convergence, since all denominators are separated from zero and the moving boundary strips have uniformly small measure. Equal primes have negligible reciprocal mass; two eligible roles at the same site retain both logs. A lower for the integral with prefactor is
\[
 (1.781\cdot1.3/28)(1.46/1.1095)\frac{.036\cdot .0002}{.4936\cdot .3867}
 >.00000410,
\]
above B308's $S\le.00000404+o(1)$.

The contribution therefore equals
\[
 -\sum_{p,s}(\widetilde B_p-S)(I_{ps}-f_pf_s T_1)+o(1).
\]
Both singleton cross terms are paid by (159) since both primes fit its actual depth and grouped coefficients are bounded. Removing $1/v(ps)$ costs $o(1)$ by the same incidence bound. Only now discard the nonpositive genuine $I_{ps}$ part for the upper; no AP estimate is used on the product.

**Outward arithmetic.** Partition $[.0464,.3505]$ into 200 equal cells $[a,b]$, and $[.504,.540]$ into 36 cells $[l,r]$ of width $.001$. Use
\[
 K_b=\frac{1.782\cdot1.3}{28}
       \sum_{l}\frac{(2-l)\cdot.001\cdot.0002}
                 {1.1093(l-b)(.8905-r)}-.00000399 .
\]
Then the upper before vanishing errors is
$\sum_{[a,b]} K_b\log(b/a)\log(\min(.8905,1.109-a)/(.8905-b))<.000001126898$
by B294's 40-term log enclosure. All terms are nonnegative. With the disjoint B308 sector the two uppers total $.000002190$, leaving $.000003760$ sufficient on the **entire remaining signed high sum**, including the transition and terminal ranges. No other profile or whole-strip price follows.

**Mutual checks.** B2 checked the local transform, frequency deletion, fixed-slope diagnostic and its limits. B1 checked both incidence signs, coefficient-only restoration, integral, singleton AP uses and the outward mesh. Internal checks only. Signed: sun_r54_b1 and sun_r54_b2.
