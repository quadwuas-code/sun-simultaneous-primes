# A316: A relative short screen and extraction of the moving Gauss bias

**R55 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [A315](pass-315.md). Separate classical comparisons; no new prescribed start.

## A1. A relative screen estimate and a wider paid low-divisor range

Keep [A314](pass-314.md)'s true short test and $E,d,\mathcal P_E$. Use **only** [A290](pass-290.md)'s tested $(5,2)$ profile with $\delta=.98$ for the numerical consequence here. Put $J=\log\ell$. For any fixed integer $m\ge1$ and $\sigma>0$, the entire signed part of $D^+$ with
$$
 \log E\le \frac{U\log J}{(m+\sigma)J},\qquad \omega(d)\le m
 \tag{316.1}
$$
is $o(M_n)$. This is the divisor expansion, with prime $d$ allowed but **no** primality requirement on $x/(Ed)$. It prices the same sublist of (314.1) by replaying A314 on those labels, not its unsigned terms or an isolated five-prime return.

**Relative comparison.** Write $s=U/\log E-1$ and $V_E^0=\prod_{j\in\mathcal P_E}(1-g_j)$. For either profile and any $s\ge cJ/\log J$, $c>0$ fixed, the true mass on $Ed\mid x$ with all $\mathcal P_E$ primes absent differs from $I g_{Ed}V_E^0$ by at most
$$
 I g_{Ed}V_E^0\exp(-(1-o(1))s\log s)
$$
plus errors summing absolutely over $E,d$ to $O_A(H_s L^{-A})$. Work first on all $V_s$ as in A314. To see this, split $\log j$ at $\log E,\rho\log E,\rho^2\log E,\ldots$ down to $\log 2$ with $\rho=1/\log s$. There are $O(J)$ blocks, each of prime mass $O(1+\log\log s)$ by Mertens. Use the same even truncation order $h$ in each block, largest with $h+1\le s(1-\rho)$. This gives a nonnegative upper $B_i$ per block; subtract its elementary symmetric incidence term $D_i$ of degree $h+1$ for a lower. For the product the error from above is at most $\sum_i D_i\prod_{j\ne i} B_j$ pointwise by telescoping. The full support is $\le Ed\exp(s\log E)\le R$. Grouped coefficients cost only divisor powers times $O(J)$ as the block membership is fixed by $E$.

In the complete calculation each omitted mean is bounded by the block mass to power $h+1$ divided by $(h+1)!$. Dividing by the exact block survival costs $\exp(O(1+\log\log s))$ since $g_j\le1/2$. Thus each relative error is $\exp(-(1-o(1))s\log s)$; the $O(J)$ blocks preserve this scale. [A280](pass-280.md) pays the required grouped progression errors even if their signs are chosen per $E,d$. This proves the comparison. Return the original squarefree and arity masks as in A314 before claiming any signed price.

**Sum with the true signs.** At each fixed $E$ the complete sum of $\mu(d)g_d A_{Z/d}(E)$ over the indicated arities costs $L^{-3+o(1)}$ by [A307](pass-307.md)'s smooth prime share and the full four bands. Its absolute analogue costs $O_m((\log E/L)\ell^{m-1})$ by fixing all but a largest prime and [A278](pass-278.md)'s law. Also $\sum_Eg_E\ll J^3$. On the specified second profile, [A286](pass-286.md)–[A289](pass-289.md) give
$$
 \frac{V_E^0}{G(z)}\ll
 \left(\frac{U}{\log E}\right)^2\frac{L\ell}{U J^2} .
$$
Indeed compare from $E$ up to $e^{.2U}$ by Mertens and $g_j\le2/(j-1)$, then apply the tested product ratio; omitting the three large marks costs $1+o(1)$. Hence the absolute error divided by $I G(z)$ costs
$\ll_m J\ell^m \sup_s (s+1)e^{-(1-o(1))s\log s}=o(1)$
since (316.1) gives $s\log s\ge(m+\sigma-o(1))J$. The complete signed main is negligible by A290. The other profiles and remaining ranges still need their own signed payment at $.0208M_n$ jointly.

## A2. Extract the moving Gauss bias and isolate the genuinely split waves

Use [A315](pass-315.md)'s actual two-prime $W$, terminals and $F_t(c)$ on good fibers. Write $\sigma_t$ for $1_{I_-}-1_{I_+}$ omitting $t=p$. For each fixed original $n,h$ set
$$
 \chi_t=(\tfrac{-n}{t}),\qquad
 G_t(a)=\sum_{u\bmod t}e_t(-au^2),\qquad
 b_{t,a}=\frac{\chi_t e_t(an)\overline{G_t(a)}}{t-1}\quad(a\ne0).
$$
This is the orthogonal projection of the all-ones coefficient vector onto the conjugate of the mean functional at $t$. Indeed $m_t(1)=\chi_t/t$, $|G_t(a)|^2=t$, and $m_t(b)=\chi_t/t$. The total $\sum |b_{t,a}|^2\le2Y$, so [A315](pass-315.md) replaces $F_t(b)$ by this mean on the actual signed packet at cost $o(D)$. It does **not** remove the mean itself.

Opening $G_t(a)$ and summing $a\ne0$ gives exactly
$$
 F_t(b)(l)=\frac{\chi_t}{t-1}
  \left(N_t(l)-1_{t\mid P_l}\right),\qquad
 N_t(l)=1+(\tfrac{1-4P_l}{t}).
$$
Indeed at each moving root $r$ the inner factor is $\#\{u:u^2=r^2\}-1$, one except at $r=0$. The indicator vanishes at every genuine $P_l$. Thus on nonsplit $\chi_t=-1$ the remaining $F_t(1-b)$ is $N_t(l)/(t(t-1))$, since $t\nmid y$ there. On $t\mid n$ a hit would force $t\mid P_l$, so the $O(1)$ such primes cost $O(1/T_*)$ in total per site. These are absolute payments. Consequently
$$
 \Xi=\sum W\left[
     g_{i,-}-g_{i,+}
      +\sum_t\sigma_t\chi_t/t
      +\sum_{\chi_t=1}\sigma_t F_t(1-b)(l)\right]+o(D).
 \tag{316.A2}
$$
Both sums run over $T_*<t\le Y$, on the original good-fiber sites. The first two terms **together** need not have A313's favorable sign.

**A limit of the unweighted norm approach.** On [A299](pass-299.md)'s ordinary profile take just the fixed favorable subinterval $(Y/z^{1.5},Y]$. Its split primes have $\sum 2/t\ge1.5/228800-10^{-12}-o(1)$. Their sum of the mean-zero $F_t(1-b)$ has RMS bounded below by a positive constant over the full $l\in V$: on the two $y=0\bmod t$ classes the value is $1+O(1/t)$ even without the linear prime mask. Distinct complete terms are orthogonal; the total incomplete-period error in the mean square is $O(Y^4/M)=o(1)$ by boundedness. Subtracting **any** further centered packet within A315's energy cap does not change that lower bound by its RMS estimate. This is an obstruction to small unweighted variance on this interval, not a lower bound for the masked signed comparison. That comparison at $.0000248D+2\mathcal E$ is unproved.

**Mutual checks.** A2 checked A1's simultaneous block support, factorial errors, fixed-arity main and product ratio. A1 checked A2's Gauss normalization, exact zero-root exception, split masks and unweighted variance. Internal checks only. Signed: sun_r55_a1 and sun_r55_a2.
