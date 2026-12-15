# B075: A measurable signed deficit and a conditional five-by-three result

**45/100 (+0).** B1 bounds one genuine signed debit and gives a residual threshold on the exact failure set, not a saving past that threshold. B2 proves a conditional simultaneous almost-prime result on each eligible start under the hypothetical close Page zero, not a pair of primes. The spectral input is the cited GM preprint.

## B1. A pointwise budget for the actual dominant-prime debit

Use [B074](pass-074.md)'s notation with $\varepsilon=.0005$, fixing its $h$ then $\kappa$. For any fixed $\alpha<\delta\le .195$ remove from its folded sum all outputs
$$
 m=q b,\qquad q\ \text{prime},\quad 1\le b\le Y^\delta .
$$
Write $J_n(\delta)$ for the **remaining** signed average of $I(m)\{A_X(m)+\mu(m)B_X(m)\}$. On the removed support $q$ is unique and $q>X$, $b<D$. Thus $A_X=0$ and $B_X=\sum_{e\mid b}\mu(e)\log e=-\Lambda(b)$, with zero at $b=1$. The squarefree indicator leaves only $b$ prime for a nonzero term, in which case $\mu(m)=1$. The removed term is exactly $-D_n(\delta)$ with
$$
 D_n(\delta)=\mathcal F_n\left[
  \sum_{\substack{Z_0\le b\le Y^\delta,\ b\ \mathrm{prime}\\
                   b\mid m,\ m/b\ \mathrm{prime}}}\log b\right].
$$
Here $D_n(\delta)$ denotes this ordinary folded debit, **not** the conditional B061 weight. On every input outside the [B071](pass-071.md) exceptional kernels,
$$
 0\le D_n(\delta)
 \le \left(2\log\frac{.499-\alpha}{.499-\delta}+o(1)\right) C_z(n).       \tag{A}
$$
At $\delta=.10$ this is $<.448\,C_z$ for large $Y$; even $\delta=.195$ costs $<.992\,C_z$ if used **instead**. The thresholds are alternative decompositions. This is an upper bound on a specific part of the actual signed remainder, not a comparable bound on the rest.

### Arithmetic upper on every input

Let $f_s=\rho_n(s)/(s-1)$ at primes as in B073, with $f$ multiplicative on squarefree integers. Use $g(s)=f_s/(1-f_s)$, extended multiplicatively with $g(s^i)=0$ for $i>1$. For a prime $b$ as above set
$$
 T_b=(Y^{.499}/b)^{1/2},\qquad
 G_b=\sum_{\substack{d\le T_b\\(d,b)=1}}g(d),\qquad
 U_n(\delta)=\sum_{\substack{Z_0\le b\le Y^\delta\\ b\ \mathrm{prime}}}
             (\log b) f_b/G_b.
$$
Then $D_n(\delta)\le U_n(\delta)+O_A(L^{-A})$ for every fixed $A$, **even on the exceptional kernels**.

Indeed use the Selberg square $(\sum_{d\mid Q}\lambda_d)^2$ supported at $d\le T_b$, $(d,b)=1$, $g(d)>0$. It equals one on the charged rows if $\lambda_1=1$. For the finite divisor-closed support put $y_r=\sum_{r\mid d}\lambda_df(d)$. Then
$$
 \sum_{d,e}\lambda_d\lambda_e f([d,e])=\sum_r y_r^2/g(r),
 \qquad \lambda_1=\sum_r\mu(r)y_r,
$$
by expanding $1/f((d,e))=\sum_{r\mid(d,e)}1/g(r)$. Take $y_r=\mu(r)g(r)/G_b$. Inversion gives
$$
 \lambda_d=\frac{\mu(d)}{G_b}
    \prod_{s\mid d}(1+g(s))
    \sum_{\substack{j\le T_b/d\\(j,bd)=1}}g(j).
$$
Its modulus is at most one by counting the distinct products $jt$ with $t\mid d$ inside $G_b$. The square has main density $1/G_b$ on top of $b\mid Q$. After expanding, $b[d,e]\le Y^{.499}$; at a fixed modulus the multiplicity of triples is divisor-bounded, and $\log b\le L$. The weighted maximal Bombieri–Vinogradov estimate of [B066](pass-066.md) on the **actual** linear primes gives the asserted summed error, normalization and factor $f_b$. No independent primality assumption is used.

### Uniform evaluation off the exceptional kernels

We show $G_b=(1+o(1))(\log T_b)/C_z(n)$ uniformly there. Put $Z=\exp(L^{.7})$, so $b>Z$ eventually. First restore $b$ in the Euler support at cost $O(L^{O(1)}/b)$ by $g(s)\ll1/s$. At every prime $s>Z$ replace $g(s)$ by $1/s$ inside the truncated sum, at total cost $O_A(L^{-A})$. To verify this, expand $g(s)=1/s+u_s$ there. In terms with at least one $u_s$ take the largest prime **marked by $u$**, not necessarily the largest factor. Fix the small-prime part, the other marked factors and all unmarked ones. The remaining prime ranges over an interval, excluding divisors of their product, of harmonic cost $O(L/Z)$ for these exclusions. Off $s\mid 2n(n+1)$,
$$
 u_s=\left(\frac{-n}s\right)/s+O(s^{-2}).
$$
The omitted ramified primes have the same negligible cost. Apply [B055](pass-055.md)'s kernel estimate, with the outer absolute sums bounded by Euler products of size $L^{O(1)}$.

For the replaced sum let $d_0$ be its $Z$-smooth part. The tail $d_0>Y^{.05}$ is negligible by B071's Rankin argument with $g(s)\ll1/s$. For $x=T_b/d_0\ge Y^{.102}$,
$$
 \sum_{\substack{j\le x\\P^-(j)>Z}}\frac{\mu^2(j)}j
 =\prod_{s\le Z}(1-1/s)
   \left(\log x+\gamma_{\rm E}+\sum_{s\le Z}\frac{\log s}{s-1}\right)
   +O_A(L^{-A}).
$$
Removing the squarefree condition costs $O(L/Z)$ by summing reciprocal squares. Open the roughness condition by inclusion-exclusion over squarefree $Z$-smooth $e$, then apply the harmonic-sum formula to $x/e$. Terms $e>\sqrt x$ and the Euler extension cost arbitrary log savings by the same Rankin bound (also with one log by halving the tilt), and the smaller $e$ cost $O(x^{-1/2})$ in rounding. This gives the display.

The weighted mean of $\log d_0$ is $O(\log Z)$ by the Euler product; so is $\sum_{s\le Z}\log s/(s-1)$. Thus the leading coefficient of $\log T_b$ is
$$
 \prod_{s\le Z}(1-1/s)(1+g(s))
 =\prod_{s\le Z}(1+a_n(s))^{-1}
 =(1+o(1))/C_z(n)
$$
by B071's character estimate and the summable quadratic error. Here $\log Z=o(\log T_b)$. Finally $f_b=(1+(\frac{-n}b))/b+O(b^{-2})$ off primes of $2n(n+1)$, whose cost for $b\ge Z_0$ is negligible. Apply the same kernel estimate with partial summation, and Mertens for $\sum_{b\le x}(\log b)/b$ over primes, to get
$$
 U_n(\delta)/C_z(n)
 =2\int_\alpha^\delta\frac{dt}{.499-t}+o(1).
$$
This proves (A).

### A numerical target on the exact mask

For **any** nonempty subset $E$ of covered inputs with zero weighted high-half pairs, taking $\delta=.10$ forces
$$
 \sum_{n\in E}J_n(.10)<-.55\sum_{n\in E}C_z(n)
$$
eventually, since $G_n/C_z=1+o(1)$ and $1-.448-.0005>.55$. This works even for one such input. On an excluded kernel the corresponding necessary bound is instead
$J_n(.10)\le -G_n+U_n(.10)+.0005 C_z(n)+O_A(L^{-A})$; the arithmetic difference is not certified positive. This formulation puts back **both** $S_D$ and $R_D$ before comparing and therefore does not infer an individual margin relative to a suppressed $M$ from a $C_z$ error. The remaining $J_n$ includes the true $\mu(Q)$ and can still consume the full budget. B070's deletion is invisible to the semiprime upper alone, but applying the full folded identity to such an edit would require adding its deleted prime mass explicitly. A saving just pooled on covered $F_s$ would rescue some member only; ruling out failures requires the indicated test on $F_{\rm all}$ itself and a separate argument on the excluded kernels.

## B2. Five linear factors and three large split factors, pointwise and in either linear sign

Keep [B074](pass-074.md)'s hypothetical aligned nonmatching branch. No assertion that such a zero occurs. At **each** eligible start, separately for $e=\pm1$, there are
$$
 \gg \Delta H_n/L
$$
distinct high-half offsets with the following simultaneous properties:

* $p$ is squarefree, $\chi(p)=e$, $P^-(p)\ge Y^{.09}$ and $\Omega(p)\le5$. All its factors $\le Y^{1/4}$ are inert.
* $Q$ is a split prime or one of [B073](pass-073.md)'s remaining squarefree split pairs or triples, all factors $>\sqrt Y$.

Thus the lower holds on every eligible failure mask with no exceptional-set loss. This is still **not** prime $p$, still allows composite $Q$, and relies on the spectral preprint via B074. It neither lower-bounds B061's actual-prime parent nor upper-bounds its remaining large-factor debit.

### A sharp presieve before using the linear level

Take $0\le W\le1$ a smooth minorant on the high half with $\int W\gg1$ (a finite collection suffices as in B063). Use the nonnegative weights $W(k/Y)\lambda_\chi(Q)$ at $\chi(k)=e$. Put
$$
 z_0=Y^{1/(\log L)^3},\qquad z=Y^{.09},\qquad y=Y^{.245},\qquad D=Y^{.248}.
$$
Presieve $P^-(pQ)\ge z_0$. Sieve $p$ further by the primes in $\mathcal P=\{s\ge z_0:s\nmid 2n(n+1)\}$. For squarefree $r\le D$ supported on $\mathcal P$ the mass with $r\mid p$ is
$$
 X f_r^*+R_r,\qquad X=Y\int W\,\frac{\varphi(w)}w\mathcal A
            \prod_{\substack{s<z_0\\s\nmid w}}(1-g_s),
 \qquad \sum_r|R_r|\ll_A X L^{-A}                                     \tag{B}
$$
for every fixed $A$. Indeed apply B074 with $\sigma=.002$ to the adjacent Bonferroni brackets through even order $j\asymp(\log L)^2$ and $j+1$ on primes $s<z_0$, $s\nmid w$; primes of $w$ are automatically absent. Tests $h$ have $h\le z_0^{j+1}=Y^{o(1)}$, coprime to $r$. Total additive errors save a fixed power of $Y$. Main terms factor: the bracket width costs at most $(O(\log L))^{j+1}/(j+1)!$ before the survival product and $\sum_r f_r^*\ll L^{O(1)}$. This is negligible to every log power since $g_s\ll1/s$ with uniformly positive survival.

For $V(x)=\prod_{s<x,\ s\in\mathcal P}(1-f_s^*)$, $f_s^*=1/s+O(s^{-2})$, so $V(x)\sim\log z_0/\log x$ uniformly for $Y^{.001}\le x\le Y$ by Mertens. The omitted primes above $z_0$ have reciprocal sum $O(L/z_0)$. Moreover
$$
 XV(z)\gg\Delta H_n/L,\qquad X\ll(\log L)^{O(1)}\Delta H_n/L .
$$
Indeed $f_s^*\le g_s$ on $\mathcal P$ by the inclusion of the test $s\mid p$ in $s\mid pQ$ in the positive local mean. Extending the $g_s$ survival product to $z$ gives $\asymp\Delta H_n/L$ after the prefactor by B063's fixed-power comparison, and reversing that extension loses at most $(L/\log z_0)^{O(1)}$. These bounds also justify the relative errors in (B).

A prime $s\ge z_0$ dividing $2n(n+1)$ and $p$ or $Q$ costs negligible mass in total by root rounding, at most $(YL/z_0+L)\exp(O((\log L)^3))$. Indeed $\lambda_\chi(Q)\le 2^{\Omega(Q)}\le \exp(O((\log L)^3))$ on the presieve, and $\Delta^{-1}\le\exp(O(L^{.30}))$ by B056. Squares in either output are likewise negligible by B073's counting with cutoff $z_0$, after removing $(k,n)>1$ as there. Thus untested large prime factors of $2n(n+1)$ and nonsquarefree rows can be discarded in the final mass.

### Weighted linear sieve and the numerical margin

On the presieved rows free of $\mathcal P$-factors of $p$ below $z$, use the additional signed weight
$$
 1.90-\sum_{\substack{s\mid p,\ s\in\mathcal P\\z\le s<y}}
              \left(1-\frac{\log s}{\log y}\right).
$$
Apply the Rosser–Iwaniec bounds in [Wu, Lemma 3.1](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/72EAECCAFD5999EB571250462322EF91/S144678871800023Xa.pdf/on_values_taken_by_the_largest_prime_factor_of_shifted_primes.pdf#page=5). Their pointwise inequalities sum with the stated nonnegative original weights. The dimension-one upper-product condition follows from $f_s^*=1/s+O(s^{-2})$ and Mertens, uniformly on subintervals. Write $\theta=.248,\ t=.09,\ u=.245$. The lower term at level $D$ contributes at least
$$
 XV(z)\left(1.90\frac{2e^{\gamma_{\rm E}}t}{\theta}\log(\theta/t-1)+o(1)\right)
$$
since $2<\theta/t<3$. For each marked $s$, use the upper sieve at level $D/s$ and the smaller cutoff $z_s=(D/s)^{1/2}<z$. Thus $F(2)=e^{\gamma_{\rm E}}$ and $V(z_s)/V(z)\sim 2t/(\theta-\log s/L)$ uniformly. The error terms in (B) suffice since $s$ is the unique prime $\ge z$ in each such product of test divisors. The entire subtraction divided by $XV(z)$ is at most
$$
 2e^{\gamma_{\rm E}}t\int_t^u\frac{1-x/u}{\theta-x}\frac{dx}x+o(1)
 \ \le\ \frac{2e^{\gamma_{\rm E}}t}{\theta}\log(u/t)+o(1)
$$
by partial summation. The bracket $1.90\log(\theta/t-1)-\log(u/t)>.067$ is strictly positive. After discarding the negligible rows above, six or more prime factors would give subtraction $\ge6-\log(4Y)/\log y>1.90$ on a squarefree $p$. Since the signed weight is at most $1.90$, the original nonnegative mass on the stated linear candidates is $\gg\Delta H_n/L$.

### Return to the reduced support

Fix the small $a$ of B073. For $z_0\le q<Y^a$ dividing squarefree $Q$, positive weight forces $q$ split. Use B071's marked argument with the sharp presieve instead of the fixed-power upper blocks. Its formula (3) still applies down to $q=z_0$: the lower-left entry bound $O(R\sqrt q)$ still forces zero against divisibility by $qR^2$, and the complete-mean and rounding estimates are unchanged. Use the same upper bracket as for (B), $h<q$ not required since the prime supports are disjoint. Thus the marked mass is
$$
 \ll X\sum_{\substack{z_0\le q<Y^a\\q\ {\rm prime},\ \chi(q)=1}}1/q
       +Y^{.994+o(1)}
 \ll X\Delta\log L+Y^{.994+o(1)}=o(\Delta H_n/L).
$$
Here one can drop the linear sign for the upper. B056's Page calculation applies down to $z_0$: $\log w\le L^{.30}=o(\sqrt{\log z_0})$, so the exponential error is still absorbed after summing classes and dividing by $\Delta$; partial summation gives the displayed reciprocal bound. The last saving uses $\Delta\le L^{-4}$ against fixed powers of $\log L$.

We are now on B073's fixed rough support with $p$ even rougher. Its relative losses and B074's small split-linear-factor loss are $o(\Delta H_n/L)$ in our units without $\log Q$. On the remaining $Q$ the weights are at most eight. This proves the distinct-offset count, not a simultaneous-prime count.

**Mutual checks.** B2 verified B1's dominant-prime identity, Selberg inversion, moving cutoff, marked-character replacement and numerical thresholds. B1 checked B2's presieve level, Wu Lemma 3.1, signed-weight margin and return to the fixed-power support. Joint B1/B2 signoff. Stop at 075 for council.
