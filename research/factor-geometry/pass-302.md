# C302: A moving prime cutoff and a signed test on the surviving rational numerators

**R54 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 300](handoff-300.md), [C301](pass-301.md). These are internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved A011-deficient starts if present, including $2X$ only by that short test. Neither a previously unresolved start nor the strict high-by-long or native C134 target is settled.

## C1. Move the upper edge with the mark and expose the exact signed boundary

Keep [C301 (441)](pass-301.md)'s actual upper-band carrier, $U=X^{.0004}$ and $T=X^{.01357}$. Put
$T_q=X^{.02457}/q$, so $T\le T_q<X^{.01454}$. We may replace $T$ by $T_q$ in (441) at the **same** error. Indeed $m\gg X^{1.05002-.02457}>U$ on the added slice, the absolute mark means still cost $O(L)$ before the Perron saving, and the total number of triples $(q,p,d)$ is at most
$UX^{.02457}\sum_q1/q\ll X^{.02497}$.
Thus the error from the real linear prime prefix still has exponent $.52497+o(1)$. This is a signed payment including the $q$-dependent cut, not a sum of bounds charged separately at each endpoint.

With all prime sums over distinct prime divisors set
\[
 s=\prod_{\ell\mid y,\ \ell\le U}\ell,\qquad
 w_q(y)=h_q(y)\!\!\sum_{p\mid y,\ p>T_q,\ y/p>U}\log p .
\]
For every such $p$, $s$ is unchanged on passing to $m=y/p$. If $s=1$, $A_U(m)=1$; otherwise let $r=P^-(s)$. Pairing $d\mid s/r$ with $rd$ gives
\[
 A_U(m)=\sum_{\substack{d\mid s/r\\U/r<d\le U}}\mu(d).
\]
There is no boundary at $1<s\le U$, and every contributing pair has $U<rd\le Ur\le U^2$. Let $W_0$ sum $w_q(y)$ on $s=1$, and $W_e,W_o$ sum it once per displayed boundary divisor on $s>U$, according as $\omega(d)$ is even or odd. All three are nonnegative, with the same genuine $P$ and no other sieve restriction. Then
\[
 E_+=\Delta_{n,+}+W_o-W_e-W_0+O(X^{.52498}). \tag{442}
\]
The open sufficient test is $W_o-W_e-W_0\le.15776B-\Delta_{n,+}$, **not** an absolute upper on the odd part. Restricting the $s=1$ return to prime $y$ would erase it: there is no eligible $p$ then. At any composite $y$ with $s=1$ or $s>U$, the condition $y/p>U$ is automatic for $p>T_q$: in the first case the nontrivial quotient has no prime through $U$, and in the second it is divisible by $s$.

Thus the positive $W_0$ is a genuine rough **composite** return. Neither (442) nor the wider switch improves [C300](pass-300.md)'s available $2.842 B$ exterior estimate to $.15777 B$. The lower subband and core are unchanged. Keep the separate $.72 B$ sufficient complement open and [C280 (403)](pass-280.md)'s flat $R_1-T_1^+$ once.

## C2. A signed perturbation test and a numerator-dependent character budget

Take [C301](pass-301.md)'s genuine $q,c$ filter. Write $W(\theta)=X^{-1/2}\sum_U z(U)e(\theta U)$ and $W_{H,U_0}(\theta)=\int\eta(v)e(-vU_0/H)W(\theta+v/H)\,dv$ with the same $H$. Choose any actual product $U_0$ separately per numerator and group, even maximizing the modulus. This retains the genuine packet $\widehat\eta((U-U_0)/H)$, whereas without demodulation the amplitude average would vanish since $U\asymp X\gg H$. Empty product lists contribute zero. For each $p\ne q$ and unit $c\bmod q$, form the **actual** set
\[
 A_{p;q,c}=\{1\le a<p:F(a/p)>X^{.00001}F^H(a/p)\},\qquad K=|A_{p;q,c}|.
\]
There is no loss at the target exponent in comparing the central amplitude directly against this signed perturbation, even after the following adaptive deletion.

For each nonempty group, choose any $R$ characters $\mathcal D_{p;q,c}$ mod $p$ (including the principal if desired) with
\[
 R\min(1,KR/p)\le X^{.00475}.
\]
The set may depend on all actual data but is common to the $K$ numerators of this group. Define
\[
 \gamma_\chi(a)=\frac1{p-1}\sum_{r\bmod p}^*e(ar/p)\overline{\chi(r)},\qquad
 I_\chi=X^{-1/2}\sum_U z(U)\chi(U).
\]
Then the following **unproved** upper is equivalent at the exponent to (421):
\[
 \sum_{q,c}^*\sum_{p\ne q}\frac p{(p-1)^2}
 \sum_{a\in A_{p;q,c}}
 \left|\sum_{\chi\notin\mathcal D_{p;q,c}}\gamma_\chi(a)I_\chi
            -W_{H,U_0}(a/p)\right|^2\ll X^{.03477+o(1)}.                  \tag{443}
\]

**Check.** Off $A$ the squared price is $.03476$ by C301. Jensen pays all selected $W_{H,U_0}$ in squared norm at $.03475$, without a pointwise twisted-prime bound. At the center use multiplicative inversion on the original products. Each $I_\chi=\int E(t)D_{q,c}(t)Z_{p,\chi}(-t)\,dt$ is bounded by $y_{q,c}X^{o(1)}$ by Cauchy and [C272](pass-272.md)'s actual three-prime estimate, with the opposite height, principal included. The nonprincipal $\gamma_\chi$ have modulus $\sqrt p/(p-1)$, the principal has modulus $1/(p-1)$, and the columns are orthogonal on all nonzero numerators by $\gamma_\chi(a)=\chi(a)\gamma_\chi(1)$. Thus the deleted **weighted squared** cost per group is
\[
 \ll y_{q,c}^2 X^{o(1)}
     \min(R/p,KR^2/p^2).
\]
The second option is direct Cauchy or the triangle at each retained numerator. Sum using $\sum_c^*y_{q,c}^2\ll X^{o(1)}$, $\sum_p 1/p\ll 1$ and $S=X^{.030}$. This gives $.03475$. Triangle in both directions proves the comparison. In a singleton numerator group it even allows $\lfloor\sqrt{p X^{.00475}}\rfloor$ characters, exponent $.017375$, not just $.00475$. The as-yet-unpriced part is the remaining coherent Gauss sum at the actual large numerators. No scarcity of these groups is asserted.

**Separate named check.** At $J>X^{.02495}$ in [C285 (412)](pass-285.md), take the same $H'_n$, actual two roots and unmodified bad split list as in C301. Work on the whole root amplitude in $L^2(E)$ at zero. Its unit expansion has coefficients $\overline{\chi(b)}/(p-1)$ on genuine $Z_{p,\chi}$, including the principal. Removing any $\lfloor S X^{.02494}/J\rfloor$ characters per root, even adaptively, costs $\ll J^2(X^{.02494}/J)^2X^{o(1)}$ in weighted squared error by the triangle and C272. Subtracting the full amplitude averaged at shifts $v/H'_n$ after multiplication by $e(-vP_0/H'_n)$ for any genuine product $P_0$ in the corresponding root class (zero packet for an empty class) costs $.04989$ by Jensen and the same-root $p\mid h$ count. Thus at $.04990$ one may test the remaining central portion minus that full average, by the two-sided triangle and the original short/far return. This comparison is only sufficient for the bad-root norm. Neither residual, nor the separate marked composite target (440), is paid.

**Mutual checks.** C2 verified the moving prefix count, boundary orientation and genuine rough-composite return in (442). C1 checked the Gauss columns, adaptive budgets and named test, and required the packet demodulation in (443) and below. These are separate tests, not additive credits. Signed: sun_r54_c1 and sun_r54_c2.
