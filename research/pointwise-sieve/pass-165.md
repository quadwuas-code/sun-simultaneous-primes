# B165: Reduce the next cores to the actual row scalar

**R31 Persistent. Team B 45/100 (+0) on the all-start pair target.** The original strip line now pays more annuli and isolates the complete scalar still needed at their centers. This is not a progression theorem beyond the half level and does not bound the full signed exterior.

## B1. Use a nearest subproduct at high Mellin height

Keep the original external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22), **not** #384 or a local replay. Keep all starts, [B155](pass-155.md)'s sharp $J$, smooth $G^\dagger$ and marked error $E$. For the range
$$
             n^{.499}<q\le n^{.531},\qquad (a,q)=1,\qquad B=n^{.0025}
$$
the annuli $n^{.002}<|v|\le B$ contribute $o(W_A)$ to the actual $F\overline{G^\dagger}$ integral. For the **centers** $|v|\le n^{.002}$, the integral is
$$
 \boxed{\displaystyle
  \frac1{\log n}\sum_{\substack{k\in I\\P=n+k\ {\rm prime}}}
    \sum_{n^{.499}<q\le n^{.531}}
        c_q(n+k^2)\sum_{d}\frac{\mu(q/d)}{d\varphi(q/d)}
             K_{\mathbf d}(\log_n(n+k^2))
    +o(W_A),}                                                        \tag{32}
$$
where $I=(n/2,n]$ and $d$ ranges over [B153 (11)](pass-153.md)'s allowed marks. In particular the term displayed is **not replaced** by its reduced mean. Spacing makes these arcs disjoint. At most two marks occur: three would leave a single exponent at least $2-.531+o(1)>1.28$ on the support.

### The four-factor norm

Use $q\asymp n^\delta$, $d\asymp n^x$, and the [B160](pass-160.md) norm over $q,a$ and $dv$ on $|v|\le B$. We claim
$$
                       \|E\|\ll n^{1.91+o(1)}\sqrt B.                \tag{33}
$$
It suffices to save $\delta-.16\le.371$ over the exponent $1.75+\delta$ of the multiplicative norm. As in [B161](pass-161.md) the squared lift costs $O(d)$, the marked baseline saves $7x/8$ including the sum over marks, and a principal error saves $\delta-x/8$ in total, enough. In the nonprincipal case use [B158](pass-158.md)'s exact order-ten decomposition on singleton prime scales exceeding $n^{.30}$. Work at modulus $s=q/d$. Exclusions of primes dividing $d$ can be subtracted on each original large singleton before the decomposition, as separate corrections of size $n^{o(1)}$; on small singletons keep them in the coefficients. Primes dividing $s$ are already excluded. Fixed $d$ does not affect the large-sieve spacing.

Reserve tied blocks, proper prime-power corrections and the new omitted-prime corrections; let $z$ be their total scale exponent, with multiplicity. They save at least $3z/8$ additionally. Call the remaining factors atoms, with total scale exponent $A=2-x-z$. Use B158's separated weights, including its auxiliary height shifts $u_i$ of density $O((1+|u_i|)^{-2})$. Every unused atom has the individual exponent $7/8$ times its scale exponent, up to subpowers. Every atom of exponent above $.30$ is now an integer or log sum. All exponent comparisons here allow $o(1)$ slack.

Take the root mean square on a height dyad $|\tau|\asymp T$, $T\ge1$ (include the central interval). For a group of atoms of exponent $t$ the additional saving is
$$
             \min(3t/8,\ \delta-x-t/8+\tfrac12\log_n T).             \tag{34}
$$
This is B158's hybrid subproduct estimate for modulus scale $n^{\delta-x}$, since the fixed auxiliary shifts can be absorbed in bounded-up-to-subpowers coefficients. A sufficient interval for $t$ without even the height gain is
$$
                .990-7x/3-z\le t\le1.28-x .                          \tag{35}
$$
If the left endpoint is nonpositive the baseline savings already suffice.

Choose a subproduct of **smallest** exponent $t\ge A/2$. The lower endpoint of (35) is below $A/2$ and its upper endpoint is above $A/2$ since $x\le.531$. If neither it nor its complement satisfies (35), then
$$
       t>\max(1.28-x,\ 1.010+4x/3)>.6A.
$$
For the last inequality split at $x=.2$ and use $A\le2-x$. Every atom in this group has exponent at least $2t-A$: otherwise removing it or taking the new complement gives a smaller admissible exponent above half. Three atoms would imply $t\ge3(2t-A)$, impossible. Thus the group contains at most two atoms and the largest has exponent $b\ge t/2>.58>\delta-x$.

* If $T\ge n^{b-\delta+x}/1000$, (34) suffices since $(b-\delta+x)/2>(t+x-1.28)/8$ by $t\le2b$. If the corresponding auxiliary shift has at least that size, use the ordinary estimate and the larger saving $b-\delta+x$ from its integrated tail instead.
* Otherwise B158's first-derivative bound at modulus $s$ gives $n^{(\delta-x)/2+o(1)}$ for this largest atom, saving $7b/8-(\delta-x)/2$. This suffices if $b=t$. If $t=b+c$, add the disjoint saving $\min(3c/8,\delta-x-c/8)$ from the second atom. For the first arm use $(7b+3c)/8\ge5t/8>5(1.28-x)/8$; for the other use $(7b-c)/8\ge3b/4$. Each gives the required saving including $7x/8$.

This proves the required root mean square on every height dyad. To obtain (33), for $|\tau|\le100B$ sum **squared** bounds with dyad length and use [B155 (15)](pass-155.md)'s two Plancherel steps. At larger heights the kernel is $O(1/T)$, so Cauchy on each dyad gives the same norm bound up to logarithms, before the factor $\sqrt B$ from displacement. Use B158's negligible tails and the norm triangle inequality on auxiliary shifts. No uniform-in-height gain from (34) was assumed.

### Pair the two spectra

For $f\ge n^{.425}$ the [B161](pass-161.md) primitive sieve and lift give total pairing exponent
$$
        1.91+1.031+(.531-.425)/2+.0025-2=.9965 .
$$
For $f\asymp n^b$, $.216\le b\le.425$, use [B162](pass-162.md)'s density estimates and [B164](pass-164.md)'s zero sampling. Both affine functions in the zero abscissa still increase on their respective ranges since $(2b+.0036)20/9<2$ and $4b+.006<2$. The squared exponent including the lift, before the $v$ integral, is at most
$$
 \max\big(1.75+.5b+.00075,\ 11/7+(2b+.0036)10/21,\ 1+2b+.003\big)
                 +\delta-b\ \le\ 2.17375 .
$$
The first two after lifting are decreasing in $b$, the last increasing. Pairing costs $1.91+2.17375/2+.0025-2=.999375$.

For $f\le n^{.216}$ use [B163 (30)](pass-163.md), retaining its shared primes and notation. Cut off a tied block above exponent $1.46$ instead of $1.5$: its individual cost fits with room since $1.75-3(1.46)/8+1.5(.531)=1.999$. In the remaining two-group sieve take the largest block if its exponent is at least $.54-x$, otherwise take the two largest. Their minimum group exponent is at least $.54-x$: the complement of a single block has that much, and when taking two their sum is at least $(2-x)/2$ and at most $1.08-2x$. Thus the squared loss in [B164](pass-164.md) is now
$$
               \ll n^{o(1)}(1/H+n^{-.009}+n^{-.407})
$$
using $kH\ll n^{.531}/d$ in **conductor-part** notation. This gives exponent $.994+1.5(.0025)=.99775$ for the small-conductor discrepancy.

For the coherent term use [B159 (23)](pass-159.md)'s split, with no exceptional offset conductor. Its integration costs $n^{-1+o(1)}$ by decay. The previous squared bound saves a power at $H\ge n^{.01}$. Below that, the individual estimate summed as in B159 costs at most $n^{1.75+.531/8+.015+o(1)}$ before integration. The principal error also fits, and the large tie above saved $.001$. Thus the coherent pairing is negligible as well.

All these estimates hold at **either** bounding radius. What is left is exactly [B155](pass-155.md) section 3's rowwise continuous-singleton inversion. Its identical main terms give (32) and cancel on the annulus. A proof that the displayed scalar itself is $o(W_A)$ would fill the new centers, not the rest of the exterior.

### Which root discrepancies still matter?

Let $D_0=n^{.499}$, $D_1=n^{.531}$ and $\rho_m^*=\mathbb E_{P\bmod m}^*1_{m\mid n+(P-n)^2}$, the uniform **unit** mean. Define
$$
        B(m)=\sum_{\substack{r\le D_1/m\\(r,m)=1}}\frac{\mu^2(r)}{\varphi(r)} .
$$
An equivalent main expression in (32), up to $o(W_A)$, is
$$
 \frac1{\log n}\sum_{k\in I,\ P\ {\rm prime}}\;
 \sum_{D_0<m\le D_1}
     (1_{m\mid Q}-\rho_m^*)\ m B(m)
      \sum_{d}\frac{\mu(m/d)}{d\varphi(m/d)}K_{\mathbf d}(\log_n Q),     \tag{36}
$$
now with the allowed marks $d\mid m$.

Indeed the full reduced-mean expression contributes $o(W_A)$: [B153](pass-153.md)'s last-mark cancellation and [B151](pass-151.md)'s unmarked tail apply to the **model** up to either endpoint, independently of the progression estimate. Expand $c_q(Q)=\sum_{m\mid q}m\mu(q/m)1_{m\mid Q}$ and center each indicator. Terms with $m\le D_0$ give $o(W_A)$ by B153's weighted Bombieri–Vinogradov step: only $m$ is the progression modulus, and the remaining $q/m\le D_1/m$ sum still costs at most divisor weights and log powers by the same harmonic estimate at common endpoints. The densities are uniformly Lipschitz, so the same partial summation applies. For $m>D_0$, write $q=mr$. Then $r\le n^{.032}$ forces every marked prime to divide $m$ and none to divide $r$. Now $\mu(q/d)\mu(r)=\mu(m/d)\mu^2(r)1_{(r,m)=1}$ and on the nonzero terms $\varphi(q/d)=\varphi(m/d)\varphi(r)$. Summation gives (36). The multiplier $B(m)$ is positive; cancellation is still needed in the signed row discrepancies, not just on the shorter cofactor.

## B2. A coverage budget instead of a common period

Under [B164 (B)](pass-164.md)'s same #003 assumptions and retained-block convention, allow a finite family of overlapping schedules $g$. Each has **its own** integer period $q_g\le W^A$ and partition as there, one fixed modulus $r_g\le R$, and cell-dependent $j_g,I_g$ and nonnegative weight $\omega_g$. Set the weight to zero on illegal rows or omissions. Suppose $\sum_g\omega_g(n)\le1$ at each start.

For schedule $g$ multiply B164's $Y_{r_g}$ by $\omega_g(n)$ to form $Y_g$; put $B_g=\max Y_g$ and $a_g=\mathbb E_{n\in\mathcal B}\omega_g(n)$. Form $y_i,z$ as in B164 for this schedule with $J=\lfloor R^4/100\rfloor$, on the enlarged base rectangle there. Define the observed concentration
$$
   \Gamma_g=\mathbb E_{n,k}\frac{\sum_i y_i^2}{\sum_i y_i}\le B_g,
$$
using zero for an empty quotient. We obtain uniformly for any prescribed little-oh rate in the premise,
$$
 \boxed{\displaystyle
   \sqrt L\sum_g\sqrt{a_g\Gamma_g}=o(R^2)
   \quad\Longrightarrow\quad
   \mathbb E_{n\in\mathcal B}\sum_g\omega_g(n)E(n;I_g,r_g,j_g)=o(1).}  \tag{B}
$$
In particular at the original fixed dyadic modulus $d$ and $I=(0,H]$, this covers $O(R^{3-\epsilon})$ unweighted schedules with disjoint occupied row sets for every fixed $\epsilon>0$, regardless of the combined period. Indeed $\Gamma_g\le RL^{O(1)}$ there, and $\sum_g a_g\le1$. A bounded number of entries on each occupied cell is allowed by fixed duplication and bounding the maximum by a sum. This does not allow an unrestricted selector to choose the best among all simultaneously active schedules.

### Keep the costs proportional to the schedule

Apply B164 separately to each schedule. The enlargement in starts is now $O(U)$ with bounded ratio of areas. Its mean $\alpha_g=\mathbb E z$ satisfies $\alpha_g\asymp a_g$: use B164's CRT calculation, including the bounded reciprocal of the product over $p\mid r_g$ above $L^{.01}$. Positive shifted supports still have $n_i$ inside the original block, so the same $5H$ enlargement covers the required anchors.

If a schedule is nonempty then $a_g\gg B_g W^{-2A-2}$. In fact a cell attaining $B_g$ contains $\gg H/(W^A q_g r_g)$ rows of the same weight and legal residue by fixing the start modulo $\operatorname{lcm}(q_g,r_g)$, and $Y_g\ll R^2 L^{O(1)}\omega_g$ there. Increase B164's $F_0$ to $5A+20$, still using $\Delta'=\lfloor\Delta/(JW^2)\rfloor$ and the corresponding larger exponent $C=F_0+A+10$ for [B153](pass-153.md)'s anchor deletion. The discarded tile fraction is now $O(W^{-2A-6})$. Their cost in either Cauchy factor is $o(a_g)$ by $B_g$, B164 (B3) and the log bounds for the weights. No additive per-schedule exception is left. The outer factor is $O(a_g)$; the off-diagonal differences above one cost $O(\epsilon_\lambda a_g)$ by B164's per-lift bound with the shear error inside it and the identity (B3). No common multiple **between** schedules is used.

### One log instead of three on the diagonal

For the diagonal and differences one apply $2ab\le a^2+b^2$ to the products $y_i\pi(P_i)$ on neighboring shifts. On each retained tile and lift $y_i,z$ are fixed. We have uniformly
$$
      \mathbb E_{\rm lift}\nu(Q)\pi(P_i)^2\ll L .
$$
Indeed $\pi^2\ll L\nu_{Z,D}$ and additional lift primes cost a bounded ratio as in B164. The forms in the base $n,k$ are $Q=n+k^2$, $P_i=n+(1-2i)k+i-i^2$. Away from the lattice primes they are affine with unit slope in $n$ and differ by a monic quadratic in $k$. Thus [B154](pass-154.md)'s two-form Bonferroni calculation gives a bounded mean. The resulting diagonal cost is $O(L\Gamma_g/J)+o(a_g)$ since $J^{-2}\sum_i y_i^2/z=J^{-1}\sum_i y_i^2/\sum_i y_i$.

Consequently for B164's normalized averages $T_g$,
$$
             \sum_g|T_g|\ll
       \sqrt{\epsilon_\lambda}\sum_g a_g
       +\sqrt{L/J}\sum_g\sqrt{a_g\Gamma_g}+o(1).
$$
Use the premise in (B), align row phases separately, divide by $\lambda^2$ and send $\lambda\downarrow0$ as in B164. Its common product-tail cutoff and missing-hit exception can be charged once since $\sum_g\omega_g(n)\le1$. The assertion follows for the full reflected sign and the actual hit counts.

**Mutual checks.** B2 checked the nearest-group argument, height gains, conductor splits and exact large-root reduction in B1. B1 checked the shifted coverage, relative deletion, two-form diagonal, schedule summation and denominator transfer in B2. Internal checks only. Signed: sun_r31_b1 and sun_r31_b2.
