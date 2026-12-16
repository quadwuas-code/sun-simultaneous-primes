# B359: Common slope coincidences and a least-prime calibration

**R59 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 350](handoff-350.md). Separate classical comparisons; no cross-credit.

## B1. Price slope collisions on the entire common modulus, not only the local transform

On [B358 (342)](pass-358.md)'s residual retain its exact $g,H$ and both high cuts. For each actual off-diagonal pair set
\[
 K=\prod_{\substack{p\mid fQ_1/g\\\text{equal local slopes}}}p,
 \qquad K_Q=(K,Q_1),\qquad Y=X^{.000141}.
\]
Include matches on $b$ and $H$ and on primes **outside** $E$. The portion
\[
                   g\sqrt H\,K/K_Q^{1/4}\ \ge\ Y                 \tag{344}
\]
costs at most the absolute upper of [B356 (338)](pass-356.md) after signed summation. This allows exact $K$ even larger than the length in $c'$.

**Coincident constraints and completion.** Freeze $K$ as a divisor of $fQ_1/g$; as in B358 the low cuts can be restored at their original prices inside this pair mask, then inverted. Write $\Delta_A=A_a-A_{a'}\ne0$, $Q'_1$ for the remaining completion part of $Q_1$ and $D_g$ for the matching part of $g$. For fixed first label, $v'$ and a fixed choice of second roots,
\[
 \sum_{c':\,K\ {\rm as\ fixed}}\frac{D_g}{g}(Q'_1,\Delta_A)^{1/4}
 \ll X^{o(1)}\left(\frac{C_0}{T}\frac{K_Q^{1/4}}{gK}
                          + T(V^2 C_0)^{1/4}\right).
\]
Indeed $K_Q\mid\Delta_A$ by [B276 (185)](pass-276.md). Remove $K_Q$ from $Q'_1$ wherever present at cost $K_Q^{1/4}$. Expand the remaining gcd by an upper sum of $\ell^{1/4}$ over divisors $\ell$ of it, and $D_g$ by the analogous sum of $h$ over $h\mid D_g$. Then $h,K,\ell$ are mutually coprime since $g$ was removed. Their constraints impose one class of $w'_0$ modulo $hK\ell$ for each $s'$: all retained slopes at common primes are units times $1/c'$ with numerator fixed before the coefficient mask. Sum the enclosing root choices separately at subpower cost. The main count $O(C_0/(T hK\ell))$ gives the first term. In the $O(T)$ remainder use $h/g\le1$ and $K_Q\ell\mid\Delta_A$, so $K_Q\ell\ll V^2C_0$. No assumption of equidistribution beyond the length is made.

Relative to $C_0/T$ the remainder costs $X^{-.0424+o(1)}$ or less by $\tau<.00007$, $u\le.007175$, $\gamma\ge.0616-o(1)$. The separate translation-period mean with $(v,v')^{1/2}$ uses the same count without the quarter-power weight. Thus B358's rescaling gives another $1/\sqrt H$ against the mixed estimate, proving (344); whole periods fit as there.

Consequently the remaining signed terms require **both** a total matching part $D_gK<Y^{4/3}=X^{.000188}$ on $fQ_1$ and unmatched oscillatory product $e_0/(gH(K,e_0/(gH)))>X^{.000018}$. Indeed $gHK\le(g\sqrt H K/K_Q^{1/4})^2$ and $(gK)^{3/4}\le gK/K_Q^{1/4}$. Keep the exact strict reverse of (344), not merely these two necessary conditions. This does not price generic unequal slopes.

## B2. Calibrate the leading signed test by its actual least intermediate prime

For the nonnegative masses of [B358 (343)](pass-358.md), without assuming any occupancy,
\[
               \limsup (P_++P_-)<.00035154.                     \tag{345}
\]
This is an upper on the leading weight, **not** a saving of that amount. In [B322](pass-322.md)'s integral give $a$ value zero at arity three and higher. Then $\mathfrak H(a)=C/2+(1-3C/4)+C/4=1$ exactly: the middle term integrates $1-C+Cy/2$ over the unit interval, and the last uses the unordered simplex. The identity refers only to the upper integral.

**A unique forced prime.** Keep all predicates of (343). Force $p=P^-(h)$, so $i/50<\log_zp\le(i+1)/50$ for exactly one $300\le i\le599$. In [B352](pass-352.md)'s one-prime square with $E=egp$, forbid $Q$ through $Y_i=z^{i/50}$ off $E$ and $P$ through $R_i=X^{r_i}$ with
\[
 y_i=2i/500000,\quad r_i=(2269-i)/500000,\quad u_i=y_i/r_i .
\]
These conditions are true on this sublist. The exponent for rounding is $.8907+.0002+2(i+1)/500000+2r_i-.90=-.00002$. The same normalized taper, undropped genuine prime, mark multiplicities and fixed screen apply. Count all forced labels against the square for the positive upper only.

Use [B353 (333)](pass-353.md)'s calculation with $.0012$ replaced by $y_i$. The retained fraction is at least $C^2 B_i/(2u_i)+o(1)$ with $B_i=5/2+\log u_i-2u_i+u_i^2/2$. Here $4u_i>1$ throughout; when $3u_i<1$ the negative triple term no longer vanishes. But before factorials its integral with integrand $(1-\sum t)_+^2$ against $\prod_{t}dt/t$ on $[u_i,1]^3$ is at most $\log(1/u_i)$ times the double integral by dropping the third variable in the integrand. Since $\log(1/u_i)<3$, the double and triple together are nonnegative.

Consequently the limsup in (345) is at most
\[
 .0002\sum_{i=300}^{599}
 \frac{2(1.3/28)(.00018417)}{C r_i^2 B_i}\log\frac{i+1}{i}
 <.0002(1.757683).
\]
At $10^{24}$ use [B294](pass-294.md)'s 40-term log uppers (41 extra units and upward tail) on both $(i+1)/i$ and $1/u_i$. Subtract the latter and the upward $2u_i$, add the downward $u_i^2/2$, and use $C>.561459483566$. Each summand rounded up once more gives total numerator $1757682818875069013129641$. Thus **if** $P_+-P_-\le.0098(P_++P_-)$, its leading cost would be below $.0000034451$. This condition on the actual signed sites is unproved, and the other terms of (337) remain separate.

**Mutual checks.** B2 checked B1’s complete slope mask, simultaneous CRT classes, additive remainder and both strict residual implications. B1 checked B2’s least-prime split, double versus triple terms, arity integrals, all 300 outward integer prices and the conditional threshold. Internal checks only. Signed: sun_r59_b1 and sun_r59_b2.
