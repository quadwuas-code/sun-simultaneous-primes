# B125: Compare all legal power columns and bracket short reflected counts

**45/100 (+0).** B1 reaches every legal column through a fixed positive power modulus at fixed tolerance on the long window. B2 brackets both the total and a truncated reflected prime count on genuine short-window hits. The first result allows a power exceptional set and the second a stretched-exponential exceptional fraction. Neither excludes even one specified start.

## B1. Pay a fixed relative tolerance on every legal column through a power modulus

Use [B124](pass-124.md)'s exact $\mathcal Y_n$, two physical inputs $h=g,F$, and even/odd simplex sums. For a fixed tolerance $\epsilon>0$ we obtain constants $\gamma>0,c>0$ and one comparison rule below. Take $d\le X^\gamma$, $a\bmod d$ legal, meaning $(d,(n+a)(n+a^2))=1$. Put
$$
 \pi_d(n)=d^{-1}\prod_{p\mid d}(1-\nu_p(n)/p)^{-1},
 \qquad \mathcal Y_n(d,a)=\{k\in\mathcal Y_n:k\equiv a\bmod d\},
$$
where $\nu_p$ counts the forbidden offsets modulo $p$. Let $\sum_{d,a}^P$ mean a sum on $k\in J,\ k\equiv a\bmod d$ with $P=n+k$ prime, and set $A_n=\#\mathcal Y_n/v_z$ as in [B121](pass-121.md). For any one fixed multiplier $|u(P)|\le1$ (possibly chosen from the data), outside $O_\epsilon(X^{1-c})$ starts **simultaneously** in all these $d,a$ and both $h$,
$$
 \boxed{\begin{aligned}
 \left|\sum_{d,a}^P u(P)h(Q)
  -\sum_{k\in\mathcal Y_n(d,a)}u(P)W_h(Q)\right|
     &\le \epsilon\,\delta\,\pi_d(n) A_n,\\
 \left|\sum_{d,a}^P u(P) h(Q)/W_h(Q)
  -\sum_{k\in\mathcal Y_n(d,a)}u(P)\right|
     &\le \epsilon\,\pi_d(n)\#\mathcal Y_n .
 \end{aligned}}                                                         \tag{A}
$$
The exceptional set may depend on $u$, the tolerance is fixed, and the scale is the natural share of the **full row**, not a lower for each individual column.

### Rule and error budget

Use the full [B119](pass-119.md) list at $U=X^\sigma$ with $\sigma\le10^{-15}$ sufficiently small depending on $\epsilon$, retaining $z=X^{1/2200000}$. For its possible single outlier $\chi,\beta$ of conductor $w$, take
$$
 T(m)=\chi(m)m^{\beta-1},\quad \delta=1-(M^2)^{\beta-1}
                   \quad\text{only when } w\le X^\tau ;
$$
otherwise $T=0,\delta=1$. The fixed $\tau>0$ is chosen below. In particular this is **not** B124's cutoff. Write
$$
 B=E(s)(1+T)+O(s)(1-T),\qquad
 W_h(m)=\log Y\,K_h(m)(1-T(m))/B(m),
$$
using $O(s)$ for the odd sum. We have $L\delta\ll W_h\ll L$, $\delta\ge X^{-o(1)}$ ineffectively. All implicit constants in the first comparison can be chosen independently of $\sigma,\tau$.

Let $R(m)=v_2(m/M^2)1_{P^-(m)>z}$ and $V_0$ be [B123](pass-123.md)'s untwisted completion. Apply the power replacement **before** deleting any waves to $h$ and $(\log Y)R$, exactly as in B123 and B124. Shrinking $\sigma$ preserves the argument: the small twist width in B119 shrinks with it, the power margin remains positive at each fixed $\sigma$, and the completed wheel still contains all squarefree indices through $U^2$. Call a common saving $X^{-c_0}$. The factor multiplying $v_2V_0$ is respectively
$$
 K_h(1-T_*)+O(\xi\eta_z),\qquad
 E(s)(1+T_*)+O(s)(1-T_*)+O(\xi\eta_z),
$$
where $T_*$ keeps the B119 outlier regardless of conductor, $\eta_z=1-z^{\beta-1}$ or one if absent, and the last error on each expression can be made $\le\xi\eta_z$ in modulus for **any** fixed $\xi>0$. Indeed B119 (A1)'s two bounds for the extracted nonoutlier mass divided by $\eta_z$ tend uniformly to zero as $\sigma\downarrow0$. A nonoutlier slot fixes the character, each remaining slot has at most one additional constant or outlier choice, and all simplex integrals and orders are uniformly bounded with $z$ fixed as a power. No bound on the size of these fixed constants is needed.

Choose $0<\tau<c_0/10$. Multiplication of either power error by $W_h$ or its inverse preserves a power saving: use B124's residue splitting and discrete Fourier estimate with cost $X^{2\tau+o(1)}$, and additive $O(X^{2\tau+o(1)}X/M^2)$, reducing $\tau$ also below $.001$. The constants and derivatives of the multipliers on each sign are $X^{o(1)}$ by Siegel. On a retained sign the principal expressions cancel exactly in $h-W_hR$ and $h/W_h-R$. When $w>X^\tau$ their uncancelled parts are $V_0$ times the real wave with smooth coefficients of size and scaled variation $O(L^{O(1)})$; [B122 (A1)](pass-122.md)'s complete-square argument works with $V_0$ (terms with $(d',w)>1$ in the divisor expansion vanish). This too saves a power. Since $\eta_z\le\delta$, on the output range each discrepancy is now a sum of a power-small error in the two-input norm and a pointwise remainder of size at most, respectively,
$$
                   C\xi\delta |V_0|,\qquad C\xi |V_0|/L.                 \tag{A1}
$$

### A column upper that does not spend the reciprocal share twice

For every legal $a\bmod d$, $d\le z$, on **every** start,
$$
                    \sum_{d,a}^P |V_0(Q)|\ll \pi_d(n) A_n.            \tag{A2}
$$
Use the nonnegative polynomial majorant of $|V_0|$ from [C078](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/25c5ffabaf07e061b59988a89a967cc0a9e8a262/research/factor-geometry/pass-078.md) at B121's degrees; its conditional mean given linear survival through $z$ is $\le2 S_z(n)$. Make the same event substitution and even linear upper as B121. In the complete average with the class imposed, primes dividing $d$ have both forms units, so their linear-event probabilities are zero and the conditional upper remains valid. For the other primes nothing changes. Conditional on the linear units, specifying the remaining quadratic survivals at $p\mid d$ increases the upper for the nonnegative mean by at most the reciprocal of their probability. This is valid because the majorant there depends only on the local divisibility flags, not on which legal lift was specified. Together with the linear survival change this costs exactly the upper factor $\prod_{p\mid d}(1-\nu_p/p)^{-1}$. Parameterizing $k=a+dt$ gives at most the original indicator periods, so the upper is
$$
       \ll h_0 v_z S_z(n)\pi_d(n)+O(z^{1318+o(1)}).
$$
Use $A_n\gg h_0 S_z(n)/L$, $Lv_z=O(1)$, $\pi_d\ge1/d$ and B121's elementary product lower. This proves (A2), including prime powers.

Finally $1_{k\equiv a\bmod d}$ separates into unit-modulus phases in $n,P$ with coefficient mass one. For each fixed $d,a$ align the row errors, absorbing $u$ into the linear input. If the remaining norm saving is $X^{-\rho}$, the sum of absolute errors is $\ll XM X^{-\rho}$. Choose $\gamma<\min(1/2200000,\rho/5)$. The two requested thresholds are $\gg_\epsilon M X^{-\gamma-o(1)}$; Markov and the union of $O(X^{2\gamma})$ tests leave a power exception. For (A1) choose $\xi$ sufficiently small before $\sigma$ using (A2) and $L v_z\asymp1$. This proves (A).

### What the stronger scope buys and what it does not

The first test keeps the **uncalibrated physical sum**. With $u=1$, put $B_{F,n}=\sum_{\mathcal Y_n}W_F(Q)\gg\delta A_n$, $Z_n=\sum_{1,0}^P F(Q)/B_{F,n}$. Thus $Z_n\ge1/2$ off a power exception at sufficiently small fixed tolerance. A true global failure has $Z_n\le0$; hence
$$
                    \sum_{n\in E}' D_n^2\omega_n(1/2-Z_n)_+=o(1)        \tag{A3}
$$
would suffice with the same primed mask as [B120](pass-120.md). This is a new sufficient test, **not** a bound on B120 (A5). Even with simultaneous columns we have not paid for one exceptional row.

In [A125 (4)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c178d6a4e10a27ce5484998336b2ec3f41d87a09/research/almost-all/pass-125.md) every fixed product of reflected columns collapses to $a\equiv n\bmod d$, $d\le\exp(jL/(\log L)^{1/4})=X^{o(1)}$. These are legal when $(d,2n(n+1))=1$, so (A) covers all of them simultaneously. A fixed tolerance is not A125's high-accuracy **centered** moment bound and does not reprove its Gaussian law.

## B2. A two-sided short-prefix law for reflected prime columns

Keep [B124 (B)](pass-124.md)'s **entire** range $.0435<\eta\le.053$, all simultaneous legal classes and intervals and the same $O_\eta(X\exp(-c_\eta L^u))$ exception scale. We obtain
$$
                 \boxed{.10 U_*\le N_{I,r,j}(n)\le6.6 U_* .}            \tag{B}
$$
There is a distributional version. For each such row and class put
$$
 \mathcal P=\{p\le\exp(L^{.119}):p\ \text{prime},\ p\nmid 2rwn(n+1)\},
 \quad \mu=\sum_{p\in\mathcal P}\frac1{p-\nu_p(n)},\quad
 Z_k=\frac{\sum_{p\in\mathcal P}1_{p\mid n-k}-\mu}{\sqrt\mu}.
$$
Here $w=1$ in the inactive band. For every fixed real interval $J$ of positive length, with $\Gamma$ standard normal probability, the **genuine hits** in (B) satisfy uniformly
$$
 \boxed{\displaystyle
  (.10-o(1))\Gamma(J)\ \le\
   \frac{\#\{k\text{ counted in }N_{I,r,j}: Z_k\in J\}}{U_*}\
                  \le (6.6+o(1))\Gamma(J).}                             \tag{B1}
$$
This is not a Gaussian limit. In contrast with the longer-window [A125](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c178d6a4e10a27ce5484998336b2ec3f41d87a09/research/almost-all/pass-125.md), only a truncated set of free reflected primes is measured, and the normalization is $U_*$, not the actual number of hits. Both conclusions retain the joint real factor even on suppressed classes.

### Positive upper weights on both outputs

Use B124's prime cutoffs $.096,.2001$ and exactly its accepted product overrides, including all the stated linear groupings. Set $a=.096,.200$ respectively; rounding down here **does not change the cutoff**. Off squarefree rough support or on restored products set both upper weights to zero. In the notation of [B121](pass-121.md) let $A_i$ count **all** small $i$-sets, $A_i^+$ all choices of such a set and a split prime in it, and $D$ the moving truncated Moebius sum. Use
$$
 C_0=D+\lambda\sum_{p\mid m,\ p\le\sqrt m}(\log_Xp-a)+A_3+A_5,\quad
 C_+=D+2(A_1^++A_3^++A_5^+),\qquad \lambda=2/(1-3a).
$$
Choose $C_+$ on a retained positive lift with $\xi>.13$ on the linear side, $\xi>.0375$ on the quadratic side; use $C_0$ otherwise. This extends [B118](pass-118.md)'s upper beyond its five-factor sign argument, without charging every semiprime for the worst ninth-order loss. The new marks are still bounded coefficients of a **single** divisor $\le\sqrt m$; [B117](pass-117.md)'s comparison and twisting apply as in B124.

Both weights majorize the prime indicator on their chosen lifts. Even orders have $D=0$. On a losing triple all singles are small and $\lambda(\log_Xm-3a)\ge2$; on a positive odd product some prime is split. At five a large single gives $D=0$; otherwise $D=6-2t_2\ge-2$ and $A_3=t_2$, where $t_i$ counts large $i$-sets. At seven and nine all singles are small:

* At seven $D=-20+2t_3-2t_2$, $t_2\le6$, $A_3=35-t_3$, $A_5=t_2$. For any split prime at least $15-t_3$ of its triples are small, so $D+2(1+15-t_3)\ge0$.
* At nine $D=70-2t_4$, $A_3=84$, $A_5=t_4$. For any split prime all its 28 triples are small, and at least $t_4-56$ small fifth sets contain it, by complementing the large fourth sets that omit it. Thus $D+2(1+28+t_4-56)>0$. No larger odd order occurs.

### Directed price check

Use the following supplies, in linear then quadratic order. $S$ is the unmultiplied semiprime price for $C_0$; $A$ bounds the omitted all-small triple mass; $B,C$ bound the **large-last** omitted triple integrals weighted respectively by $x+y-2a$ and $x+y$ for the two small exponents. $T$ bounds the ordinary even multiplier. On the split branch $b$ bounds $-\log\xi$ and $J_0$ bounds $(-\log\xi)\coth((-\log\xi)/2)$.
$$
\begin{array}{c|rrrrrrr}
 &S&A&B&C&T&b&J_0\\\hline
 P&1.059&.23646&.37551-.192(.9355)&.37551&1.299&2.041&2.651\\
 Q&.964&.00972&.10(.0044)&.5(.0044)&1.078&3.284&3.540
\end{array}
$$
Indeed $S$ bounds $\lambda[\log(2(1-a))-a\log((1-a)/a)]$ by B118. In B121's second and third triple sums on B124's grid, **without** restricting to marked pairs, the linear numerators on scale $10^{14}$ are $93551439970627,37550271847977$; the quadratic second numerator is $439953399534$. In the subtraction use the same whole-cell charge: the raw linear sum even *before* rounding up exceeds $.9355$ since at most 27134 units were added. The weighted charge uses the upper corner $x+y\le(i+j+2)/1000$. This subtracts no upper bound on an unknown mass. The first triple sums are unchanged.

Take linear $R_4=.06287$, $R_5,\ldots,R_{10}$ as in B124, and quadratic $R_4=.0149$ only, by [B115](pass-115.md)'s recurrence from 20000 through 80000 giving $14890947823489474$ on scale $10^{18}$. Write $H_j$ for upper bounds on $D+A_3+A_5$ at successive orders four through ten, namely
$$
             (1,6,11,30,112,154,246)
$$
with the first replaced by zero in the quadratic case. These follow by the same identities (at six exactly half the triples are small, at ten half the fifth sets). Let $D_j=(0,6,0,10,0,70,0)$ in the same order; let $K_j=1+\binom{j-1}2+\binom{j-1}4$ except $K_4=1$. This bounds the sum of the possible marked exponents in $C_+$ before its factor two: at four if a triple is small the complementary single is large and the three small exponents are counted twice, still giving at most one in the limit.

By B118 the even price of a split mark including the two is $\le b x(1-x)$, the odd price $\le J_0 x$ in the limit. The even price cancels the semiprime denominator. On all-small triples $C_0$ has zero limiting cost, and $C_+$ costs at most $J_0-2$. Thus, relative to the corresponding prime multiplier, the two upper bounds before vanishing errors are
$$
 \begin{aligned}
  1+TS+\lambda B+\sum_{j\ge4} T^{1_{2\mid j}}[H_j+\lambda(1-ja)]R_j
          &< 3.170,\quad 2.058,\\
  1+b(.5-a)+J_0 C+(J_0-2)A+
       \sum_{j\ge4}[D_j+(b\,1_{2\mid j}+J_0\,1_{2\nmid j})K_j]R_j
          &< 3.161,\quad 2.058.
 \end{aligned}
$$
The two numbers on each line correspond to $P,Q$; one may round the linear $\lambda$ up to $2.809$ in these bounds. The product $3.18(2.06)<6.6$ leaves slack.

### Keep the common coefficient through centering

Fix a real polynomial $q$. We prove the bracket with each hit weighted by $F(k)=q(Z_k)^2$ and the main term multiplied by the CRT mean of $F$, up to $o_q(U_*)$. Use B124's lower weights or the upper weights just proved. First compare only the quadratic weight against **actual linear primes**, as in [B119](pass-119.md). Define its exact long coefficient on each sign with the weight chosen for that sign: one may apply the comparison to each weight separately and restrict to those units modulo $w$ on which it is used. Its relative coefficient lies above $.980$ for the lower and below $2.06$ for the upper. All weights are bounded, so the same prefix and Fourier arguments work after division by a fixed constant.

In this transfer expand $F$ as a sum of column intersections; each amounts to an additional congruence $k\equiv n\bmod d$ for a product of distinct primes in $\mathcal P$. The new moduli $rd$ and the total absolute coefficient mass are $\le\exp(L^{.1195})$ eventually for any fixed $q$. In [B113 (A)](pass-113.md)'s maximal transfer take the union through that modulus rather than $\exp(L^{.110})$. Its cost is $\exp(o(L^u))$ in both bands, since $u=.120$ or $.140$. Markov therefore still gives $o_q(U_*)$ total error with the stated exception scale, even after the coefficient sum. This allows row-dependent choices of the residue and coefficients. **Recombine** before bounding the exact quadratic coefficient: $F$ and the actual linear prime indicator are nonnegative.

The remaining comparison is the linear weight against the quadratic wheel with $B(X,Q)$ as in [B114](pass-114.md). Apply the upper or lower on its own lift, then expand $F$ again. Use B118's common outward or inward mesh for all terms; the edge errors are still negligible since $F\ll_q L^{O_q(1)}$ on actual inputs. For any $d$ as above the extra residues are legal since $p\mid n-k$ gives $P=2n$, $Q=n(n+1)$ modulo $p$. Relative to the original class, each such term has the **same exact linear long coefficient on each lift**, with additional factor
$$
                           \prod_{p\mid d}\frac1{p-\nu_p(n)}.
$$
Indeed $d$ is coprime to $wr$, all its primes are below the wheel cutoff, and the CRT class factor in B114 is $1/\varphi(p)$ divided by the deleted survival $(p-\nu_p)/(p-1)$. Do not take separate limiting upper and lower constants before summing signed coefficients.

For precision here, use the two-sided adjacent Bonferroni comparison in B114 retaining the exact $W_0$ terms. On a positive lift the absolute value of the linear lower is bounded by the chosen positive upper plus $320 A_+$ of B123; this last term means the small split-single count, needed only on the adverse split branch. More precisely when the **lower** uses its ordinary branch, one can instead use a constant times the rough indicator since its prime multiplier is bounded below. When it uses the split branch $\xi>.21$ the **upper** also uses its split branch. These absolute majorants have bounded relative long coefficient, by the marked calculation of B117 and the bounds above. Thus the last-order wheel error is smaller than every inverse log power **relative on each lift**, with the same CRT factor; the summed additive errors retain stretched-exponential savings since $rd$ still fits B114's modulus budget after adjoining $w$ and the wheel divisors. The total of absolute expansion coefficients weighted by the CRT factors is only $(1+\log L)^{O_q(1)}$: expand each fixed moment, merge repeated primes and bound each distinct-index sum by a power of $\mu$. Hence the last-order error stays negligible. This justifies the claimed common-coefficient comparison.

After recombination the CRT mean is exactly that for independent Bernoulli variables of parameters $1/(p-\nu_p)$ in place of the column indicators. It is nonnegative. Apply B124's lower and the upper prices above, using B114's local-product change only at the original $r$. With $q=1$ the strict price margins prove (B).

### Pass to fixed intervals

Uniformly $\mu=.119\log L+O(\log\log L)$ by Mertens, splitting the primes dividing $2rwn(n+1)$ at $L$. The CRT variance is $\mu+O(1)$ since the parameter squares sum to $O(1)$. Its standardized moments converge to the Gaussian moments by the pairing argument in A125. Thus the empirical measures $\nu$ placing mass $1/U_*$ at each genuine $Z_k$ satisfy, in any subsequential limit,
$$
                     .10\int q^2\,d\Gamma\le\int q^2\,d\nu
                            \le6.6\int q^2\,d\Gamma .
$$
Indeed the second moments give tightness and higher even moments give uniform integrability; the exceptional set can be common because the transfers above use the single enlarged modulus bound independently of any fixed degree. Even moment domination gives finite exponential moments of every order for $\nu+\Gamma$ by the series of $\cosh$. Polynomials are dense in its $L^2$: a function perpendicular to them has identically zero Fourier transform against that measure by the exponential series and Cauchy-Schwarz, hence is zero. Approximate indicators in this norm to obtain $.10\Gamma\le\nu\le6.6\Gamma$ as measures. In particular endpoints carry no mass; taking arbitrary sequences proves (B1). No distributional assertion on the discarded starts follows.

**Mutual checks.** B2 checked the reduced transfer level, conductor and variation budgets, conditional upper including prime powers, reciprocal share, and union cost. B1 checked both upper weights through order ten, the four prices, the enlarged modulus and signed recombination on physical nonnegative tests, and the passage from polynomial squares to Gaussian measure bounds. Signed: sun_r23_b1 and sun_r23_b2.
