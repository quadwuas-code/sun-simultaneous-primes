# A317: A single primitive residual and a genuine terminal test

**R55 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [A316](pass-316.md). Separate classical comparisons; no new prescribed start.

## A1. Remove all nonprimitive modes of a large physical divisor, despite the trailing screen

Keep the complete [A314 (314.1)](pass-314.md) row, labels, $U_v,H_{E,q},c_E(v)$ and caps. Put $Y_0=e^{\ell^5}$ and split $d=d_0 r$ uniquely into primes at most $Y_0$ and primes above $Y_0$, respectively. Let $\rho_j$ count all roots of $n+k^2=0\bmod j$ at a prime $j$, **without** a unit restriction. On squarefree $r$ write $K_r(n,k)=\prod_{j\mid r}(j1_{j\mid x}-\rho_j)$ as in [A274](pass-274.md). Then
$$
 L_9+R_{10}=\sum_{\substack{E,d,v\ \mathrm{as\ in\ (314.1)}\\ d_0\le e^{\ell^7}}}
 \frac{\mu(d)\mu(v)A_{Z/d}(E)c_E(v)}{r}
 \sum_{k\in V_s}a_k 1_{Ed_0\mid x} U_v(x)H_{E,q}(x) K_r(n,k)+o(M_n).
 \tag{317.1}
$$
Here $X^{.49}<r\le Z$. In particular only **primitive** frequencies in $k\bmod r$ survive in $K_r$: at each prime its zero frequency vanishes. The actual root mask and remaining multiplicative factors have not been averaged.

**Small-prime product tail.** The cut on $d_0$ is independent of $q$ in [A315](pass-315.md)'s telescoping. Use that packet majorant and observe
$$
 \sum_{d\le Z}^{\rm sf}g_d\,d_0^{1/\ell^5}
 \le\prod_{j\le Y_0}(1+e g_j)\prod_{Y_0<j\le Z}(1+g_j)
 \ll L^{O(1)}
$$
over primes. Rankin gives $e^{-\ell^2}$ times a polylogarithm on the omitted list, negligible. The bound on the retained $r$ follows from $d>Z/E$.

**Every proper term pays.** Expand $K_r/r$. Its full term is $1_{r\mid x}$. In any proper term an omitted nonempty product $b\mid r$ gives factors $\prod_{j\mid b}(-\rho_j/j)$ and leaves tested modulus at most
$$
 Edv/b\le D_0 R/Y_0 .
$$
In these terms only, truncate the actual $H_{E,q}$ at even order $2\lceil\ell\rceil$. Even the first omission uses combined support $<R$, since $D_0^{2\lceil\ell\rceil+2}<Y_0$. Every retained term has complete mean zero after summing the expansion of the **nonempty** $U_v$: its primes are disjoint from $Ed$ and from all screen primes. This uses the $g_j$ means of [A277](pass-277.md) at $v$, not $\rho_j/j$. The latter fractions are simply fixed omitted coefficients. Missing $b$ choices cost at most $\prod_{j\le Z}(1+2/j)\ll L^{O(1)}$ over primes; the missing $v$ choices cost $\ell^{O(1)}$. The remaining labels group with divisor-power multiplicity, so A280 applies. For the unsigned omission majorize $|U_v|$ by $\prod_{j\mid v}(X_j+g_j)$: all other complete masses cost $L^{O(1)}$ and the omitted screen label costs at most $(O(\log\ell))^{2\lceil\ell\rceil+1}/(2\lceil\ell\rceil+1)!$. This proves (317.1).

The small-prime masks multiplying $K_r$ **inside** the $k$ sum prevent invoking [A280](pass-280.md)'s plain input norm just because $r<R$. The signed $.0208M_n$ test with these masks remains open.

## A2. Adapt the numerator test to actual divisors through the large complementary cofactor

Use [A316](pass-316.md)'s remaining split-prime packet on the true $W$ after Gauss extraction. At **each actual site** choose any squarefree divisor $d\mid x$ with $d\ll X^\beta$, $0\le\beta\le.52402$. Choices may depend on the entire sample. In particular one may take $p=P^-(x)$, or the complementary $u=x/(pd_0)\ll X^{.52402}$ of any genuine [A291](pass-291.md) mark $pd_0>X^{.526}$ since $c(k)<0$. Neither choice changes $W$ or counts the same site twice.

Group by $n,h,d,q,r$ and the actual root $l\bmod dqr$ of $d\mid x, qr\mid y$. These are **fixed-$n$** progressions, not moving roots. In each group use its own coefficients $c_{t,a}$ of [A315](pass-315.md), fixed across the full progression in $V\cap(V+h)$ but otherwise arbitrary, with $|c_{t,a}|\le1$ and
$$
 \sum_{t,a}|c_{t,a}|^2\le X^{\min(.20791,\ .52492-\beta)} .
 \tag{317.A2}
$$
On every such assignment, the sum against $W$ of the absolute value of the group's combined $\sum_t\sigma_t(F_t(c)-m_t(c))$ is $o(D)$. Use only split terminals $t\nmid d$, with $t=p$ still omitted. Removing $t\mid d$ from A316's **full** residual itself is harmless: $t\nmid y$ there by the actual gcd, hence $F_t(1-b)=O(1/t)$, for boundedly many such primes. The means of selected packets still have to be kept.

**Simultaneous proof.** Set $J=dqr$, and let $N_J\asymp M/J$ count the full progression. In its index $j$ each centered $F_t-m_t$ expands in $e(aj/t)$, $a\ne0$, since $(t,J)=1$. These are new Fourier coefficients, with squared sum at most $4\sum_a|c_{t,a}|^2/t^2$ by A315's two-to-one calculation and Parseval. Different reduced frequencies have gap at least $Y^{-2}$. Their Gram matrix therefore has absolute row sum $O(N_J+Y^2 L)$ by the geometric sum and harmonic spacing bound, also for the two signed intervals. The progression mean square of the **combined** packet is
$$
 \ll(1+Y^2 L/N_J)T_*^{-2}\sum_{t,a}|c_{t,a}|^2
 \ll X^{-.000086+o(1)}
$$
since $N_J\gg X^{.52501-\beta-4/2200000}$, $T_*=Y/z^2$. If the omitted $p$ varies within the group, take the maximum over subintervals of the split $t\nmid d$ sequence as in A315: the two signs minus one singleton require only boundedly many intervals. The Gram bound on each dyadic block sums by coefficient energy at each scale, and Cauchy over scales loses only $O(L^2)$. This avoids assuming a site-dependent deletion is a fixed Fourier coefficient. All excluded positions are zeros of the physical weight, not a new arithmetic density. For each $n,h$, the sum of $N_J$ over even all possible grouped roots is $O(M X^{o(1)})$ by the divisor bound on $x,y$ at each $l$. Cauchy and [A271](pass-271.md)'s fee prove the claim. The energy cap is $.20791$ in the exponent even after adapting to $p$, and $.00090$ for the largest complementary $u$. This does not pay an unrestricted dense numerator packet or the signed comparison in A316.

**Mutual checks.** A2 checked A1's large-prime projection, proper tests, rough tail and retained masks. A1 checked A2's variable divisor/root support, moving deletion, Gram bound and original weight sum. Internal checks only. Signed: sun_r55_a1 and sun_r55_a2.
