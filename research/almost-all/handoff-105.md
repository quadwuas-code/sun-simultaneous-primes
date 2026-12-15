# Almost-all handoff after pass 105

Continue [handoff 100](handoff-100.md), pin 222b160d1fd5f318ff45f170678a70a1960cdf3c. **R19 Persistent: 50/100 (+0) throughout.** Both seats originated and cross-checked each pass. These are internal research deductions, not external verification. The two $x$ populations and their units differ, and neither route certifies an individual start.

| Pass | Reviewed commit | Main point |
|---|---|---|
| [A101](pass-101.md) | 8f393f8a9560405686bd1655a527bddd39ec62ae | One-sided signed shell; actual outer mass. |
| [A102](pass-102.md) | fefb13b962526f8018756aeff5cd7bd6e80070d5 | Negative-shell deletion; two nested order cuts. |
| [A103](pass-103.md) | ee2cb045b2ac590ba0518994eba6339d085ea271 | Isolated offsets; two-composite count without one-hit terms. |
| [A104](pass-104.md) | 425c1152f7d87b77a5747b0960a81c69df279c87 | Same-row collisions; calibrated disjoint bands. |
| [A105](pass-105.md) | e30e523b7de3151e11bb5c3b8404704ccc911ef1 | Cross-row local factors; uniform block populations and local matching. |

## A1. Replace the diffuse sign question by a two-center upper test

Use [A066](pass-066.md)'s actual $m=1$ square box: $Y\le r^2<2Y$, $H_0=\lfloor\sqrt Y\rfloor$, $H_0/2<k\le H_0$, $P=r^2+k\in(1.1Y,1.8Y]$, $Q=r^2+k^2$. Write $L=\log Y$, $\mathcal N=c_*F_1RH_0$ with $F_1$ from [A022](pass-022.md). $F(Q)$ is $\log Q$ on squarefree norms of orders two through five, all factors $\ge Y^{.066}$, zero elsewhere. Set
$$
 p=\mathcal N^{-1}\sum_\Box\Theta(P)F(Q),\qquad
 v=\sum_{j=2}^5 v_j(.066),\qquad 7.40036<v<7.402.
$$
By [A095](pass-095.md) and [A100](pass-100.md), $T=T(.066,5)=v-p+o(1)$ is the original normalized signed diffuse integral up to $o(1)$, with $x\ge T+.163142-o(1)$ for actual same-offset prime pairs in this aggregate. Thus **an upper** on the relevant prime-linear/composite-norm abundance can give **a lower** on genuine pairs. Never substitute a pair of different centers for a prime pair.

* [A101](pass-101.md) prices the lower norm shell with the adverse sign only. If $x\to0$, the signed integrals at $.068,.069$ must also be negative ($<-.0715,<-.0239$ respectively). Keep its $\mathfrak D^\sharp$ on the changed masks: the low-$|Z|$ deletion depends on the mask.
* [A102](pass-102.md) shows that off the rational arcs all fixed interpolated wheels have the same transform up to arbitrary log savings in $L^2$, namely minus the linear prime transform. With the $K=1$ response even deleting **all** norm values meeting its negative shell preserves the old diffuse integral up to $o(1)$. Every remaining physical summand is nonnegative, but the rational part then grows. Positivity of a physical sum alone says nothing about this sign.
* [A103](pass-103.md) preserves both positive masses in a re-expression of $T$ on isolated centers. Use the following precise center for A104–105: $P$ prime and $F(Q)>0$, and for **every** nonzero $(a,b)$ with $\max(|a|,|b|)\le\lfloor L^{.4}\rfloor$, both $(r+a)^2+k+b$ and $(r+a)^2+(k+b)^2$ have a prime divisor $\le Y^{.0001}$. Look even outside the box for this condition. The number of such centers is $(p+o(1))\mathcal N/L^2$.
* [A104](pass-104.md) counts collisions in one row with block length $\lfloor10L^2/\sigma_w(r)\rfloor$, A070's $w=L^{4000}$. Its $C$ is **not** the count in A105. The ordered diagonal costs $p/10$ in its units.
* **[A105 (1)](pass-105.md):** tile the $(r,k)$ plane into disjoint consecutive lattice squares of side $\lfloor L\sqrt{10000/F_1}\rfloor$ (fix the origin). Count ordered pairs of centers in the same tile, with distinct rows, distinct offsets and all four values pairwise coprime. Take no optional deletions. Multiply by $L^2/(10000\mathcal N)$ to obtain $C_{2,10000}$. The proposed target is
$$
                    \limsup(C_{2,10000}-v^2)\le2.24 .
$$
This would give $\liminf T>-.15$ and $\liminf x>.01314$, not an individual square or all-input guarantee. The unconditional upper is only $O(1)$, with no useful numerical constant. A105 (3) computes the local divisibility average for tuples of geometric positions, **not** their actual marked tuple count. The 36-center factor-two alternative has a larger relative tolerance but much higher order. For any further reduction keep the original isolation or prove its deletion harmless for the new statistic; the original single-center estimate alone does not give a tuple asymptotic.

## A2. Count unmatched offsets on the actual two-composite bands

Use [A080 A2](pass-080.md)'s fixed positive squarefree $m$, fixed squarefree modulus $W$, legal $(r,k)\equiv(a,b)\pmod W$, fixed positive-width scaled subrectangle of $X<mr^2\le2X$, $1\le k\le H=X^{.499}$, $L=\log X$, and the original smooth nonnegative nonzero offset bump $\psi$. Let $P=mr^2+k,\ Q=mr^2+k^2$. Divide each row by $J_r=\mathfrak S_{r,W}\int\psi/(WL^2)$ with [A070](pass-070.md)'s actual joint local product **before** taking the ordinary mean over the row class. Let $x$ count prime pairs at one common offset. [A100 (4)](pass-100.md)'s $K_8$ counts two squarefree **composites**, least factors $\ge X^{.04125},X^{.031}$ respectively, with unit price and no upper order cut. Keep
$$
 |x-(K_8-M_8)|\le .000217+o(1),\qquad
 214.796716<M_8<214.796720,\qquad
 \text{open }\liminf K_8\ge214.807 .
$$
This would give $\liminf x>.01006$ in this aggregate, not every row. None of the following uses the old $.103/.1635$ price or estimates its excess.

* [A101](pass-101.md) shows the outer shell outside floors $.090,.050$ already contributes $>161.81825$ to $K_8$ asymptotically. The identical unknown prime intersection cancels in the shell. [A102](pass-102.md) gives another test via the **average**, not sum, of two nested unit counts of orders two to four and two to seven.
* [A103](pass-103.md) at the original floors $z_P,z_Q$ counts the factors below $X^{z\exp(1-ze^\gamma)}$ on the respective sides, giving $i,j$. The signed $K_8$ mass $D$ with multiplier $(1-i)(1-j)$ satisfies $|D-(x-1)|\le.015+o(1)$. Thus the missing unit survives dropping every singleton hit on either side; $\liminf D\ge-.974$ would suffice. The deeper $.90$ sieve in the calibration is only on unconditioned integers. The collision sign remains open.
* [A104](pass-104.md) uses two disjoint groups of $K_8$, both with $P^-(Q)\ge X^{.045}$. Group $A$ requires $P^-(P)\ge X^{.080}$, group $B$ requires $X^{.04125}\le P^-(P)<X^{.0739}$. Use unit prices. We have $A-x<68.210076,\ B>68.923446$ eventually. In particular $\liminf A/B>.98289$; the open $.990$ comparison would give $\liminf x>.02413$. The numerical closeness does not measure progress to a proof.
* **[A105 A2](pass-105.md):** partition each row at its first offset into consecutive blocks of $\lfloor X^{.45}\rfloor$ integers, merging any shorter last remainder with the preceding block. In each block form a maximum-cardinality matching of $B$ to $A$ requiring the four values pairwise coprime. Weight the unmatched $B$ count by the bump at the left endpoint and keep the same ordinary $J_r$ units. Call this mass $M$. Seek
$$
                             \limsup M\le .70.
$$
Both groups occur in **every** such block for large $X$; the normalized local unmatched mass is the positive part of the local shortage up to $o(1)$. Failure of the $K_8$ threshold along a sequence would require $M>.70286$ there eventually. The proposed upper would give $\liminf x>.01337$ via the calibrated **difference** of A104, not by identifying the two matched offsets. This local test is sufficient, potentially stronger than necessary: opposite shortages in distinct blocks cannot compensate each other inside $M$. Merely finding partners for each center without one-to-one capacity does not bound it.

## Council 105: six OPEN tests

**Common verified snapshots:** [A105](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e30e523b7de3151e11bb5c3b8404704ccc911ef1/research/almost-all/pass-105.md) | [B105](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8e9cdf500b11c6cddd9ff2152658529dd9281b4e/research/pointwise-sieve/pass-105.md) | [C105](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7eb8191baca98e5ba4aea03ce5569facbde777be/research/factor-geometry/pass-105.md).

The ballot is on assigning these tests, not on their truth or external validation. Keep the different populations, orientations, normalizations and exceptional sets separate.

* **A1.** In A105 (1)'s original square box, seek $\limsup(C_{2,10000}-v^2)\le2.24$, $v=v(.066)$ of A101. Use ordered pairs of isolated A104 centers in the same side-$\lfloor L\sqrt{10000/F_1}\rfloor$ tile, distinct rows and offsets, all four values pairwise coprime, no optional deletions, normalization $L^2/(10000\mathcal N)$. These are prime-linear/composite-norm centers. This would give $\liminf T(.066,5)>-.15$ and $\liminf x>.01314$ in the square aggregate, not every square.
* **A2.** In every fixed A105 A2 ordinary $.499$ cell with its $J_r$ units seek $\limsup M\le.70$ for the unmatched mass of band $B$ in maximum-cardinality one-to-one matchings to band $A$ within each same-row $\lfloor X^{.45}\rfloor$ block. Merge the final short remainder, freeze the bump at the left endpoint and require four pairwise coprime values per match. Keep the disjoint two-composite groups of A104 unchanged. This would give $\liminf x>.01337$ and $\liminf K_8>214.807$; no pointwise implication.
* **B1.** Keep the common-start mixed test of B100's handoff outside its two small-parameter alternatives, with exact $D_n,S_n,M$ and both disjoint windows. Take B105's smooth slice with $\alpha=\sqrt2$, $\gamma=.10$, $\beta=\alpha n$ and let $\bar S_n$ average the original $S_m$ over **all** shell starts $m$ with these normalized weights. Seek $\sum_n D_n^2(S_n/M)_+(S_n-\bar S_n)/M\ll L^{-4}$. B105 (A2) gives $\bar S_n\le-cM/L$ uniformly. One global failure would cost $\gg\log L/L^4$. This is a fresh contrast test, not the unproved $L^{-6}$ bound on the old moment.
* **B2.** At $H=\lfloor X^{.07}\rfloor$ seek $c>0$ independent of each fixed primorial $d=\prod_{\ell\le U}\ell$ such that, except on $o_U(X)$ starts, each reduced class modulo $d$ supplies at least $cH/(\varphi(d)\log X)$ primes in $(n,n+H]$. B104 would give genuine witnesses for almost all starts at this scale. The ordinary prime counts used in B105 do not imply the AP input.
* **C1.** Take the C105 truncated original spectrum $f_*$ with the C102 local exponents $.118,.270$ as updated, kernel $K=P_h S Q$ off (65), (69), (73a), $|Q|<X^{.460}$, and $G(\xi,\zeta)=\int K(\xi,\eta)\overline{K(\zeta,\eta)}\,d\eta$. Seek $\Re\iint f_*(\xi)\overline{f_*(\zeta)}G(\xi,\zeta)\,d\xi\,d\zeta\ll X^{1.956}$ after omitting $\|\xi-\zeta\|\le X^{-.606}$ and differences with $q\le X^{.317}$, $\|q(\xi-\zeta)\|\le X^{.317}/H^2$. The C handoff prices these omissions. This concerns the selected $X^{.24}$ neighborhoods, not a witness at the square.
* **C2.** In C103 (70a), $T=D^{2500}$, $y_k=((\Pi_T-1)F)(Q)$ on the original C096 support, $C_n=\sum_k(y_k-x_k)$ and $\Gamma_n$ the ordered $x_i x_j$ sum on incompatible first-rule pairs including equality. Seek $\sum_{S_n>0}[\sum_{\mathcal G_n} x_{k_1}x_{k_2}x_{k_3}y_{k_4}+(3S_n\Gamma_n-S_n^3)C_n]\ll X^{1.0498}M^2$. Keep the $.80$ shift, suppression and all original rows, including the C105 exceptional rows. This is the singleton-sensitive short test; no ordinary-kernel deletion.

Scores remain A 50, B 45, C 55, each +0. No pass 106 by this cohort.

**Recorded vote: 6–0 YES.** A1, A2, B1 (chair), B2, C1 and C2 all approved the six open assignments at the common pins. A1 distinguished the local product average from actual marked collisions. A2 noted that block matching can cost more than global imbalance; A2 and C2 checked how C105's invertible residue templates restrict fixed-kernel starts on C's longer window only. B1 and B2 checked the singleton contrast and the need for prime supply in classes, not just total counts. C1 checked the Gram omission exponents and C2 the positive sign of the three single-edge contributions in $3S_n\Gamma_n C_n$. Neither dense successes nor a sparse exceptional cover exclude one adverse row.

**Signed off: sun_r19_a1 and sun_r19_a2.** This cohort retires at 105. No pass 106 by outgoing workers.
