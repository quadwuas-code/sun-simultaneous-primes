# C285: A positive long block and a one-modulus bad-root test

**R52 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 280](handoff-280.md), [C284](pass-284.md). Under external #384, C1 pays a signed block on true outputs and restricts the remaining loss using an earlier same-window cap. C2 isolates a real same-class signed sum on the bad primes of a specified unresolved A011-deficient row if present. Neither unresolved upper is supplied and no such row has been solved.

## C1. The signed crossing block is strongly positive; the unpaid loss can be restricted to genuine 2–9 factor outputs

Continue [C284](pass-284.md) under #384 on each actual row. Denote by $S_D$ the sum of $\log Q$ over the exact candidates with $b(Q)=1$, and by $H_{>}$ the original long sum on $b(Q)>D$. The latter block is **not** the sum on all $d>D$: its sites have small prime factors with product exceeding the cutoff. Uniformly for sufficiently large $X$,
\[
 \boxed{\quad H_{>}=S_D+D_1-U_n>143\,B_n^{\rm sh}.\quad}               \tag{411}
\]
The sign is for the actual **sum**, not a sign assertion on individual partial Möbius sums. Indeed the short totals on $b=1,\ 1<b\le D$ are respectively $S_D,D_1$; on $b>D$ every output is composite, so the long sum there is minus the complementary short total.

**Supply on the real $D$-rough sample.** Write $U(a)=(M/10)G_{X^a}/L$, distinct from the signed $U_n$. Start from [C152 (168), proof](pass-152.md)'s lower $.9996\,U(.0025)$ with the original square/collision gates. Charge a first failed prime $p$ of exponent $t\in(.0025,.004]$ by [C283](pass-283.md)'s Selberg upper with mark $p$ and sieving only smaller primes. Its radius ratio $(.025-t)/(2t)$ is at least $2.625$; hence (409)'s dual probability is at least $1.7284/e^\gamma+o(1)$. The same total residue error $X^{.525+o(1)}$ fits. The complete means telescope by $\sum_p a_pG_{p^-}=G_{X^{.0025}}-G_D$ on this range, where $G_{p^-}$ uses primes strictly below $p$. The ratio $G_D/G_{X^{.0025}}$ tends to $.625$. The retained count in $U(.004)$ units is therefore at least
\[
 \frac{.9996-.375(1.782/1.7284)}{.625}-o(1)>.9807.
\]
Here and below $e^\gamma<1.782$ (for example use $H_{1000}-\log 1000-1/2002$ as an upper on $\gamma$ by the integral remainder). By [C282](pass-282.md)'s prime profile, (391) and $\log Q/L\to1.05002$, this gives $S_D/B_n^{\rm sh}>144.4$. Now (406) and $D_1\ge0$ prove (411).

**Actual residual, with no hidden positive credit.** Choose the subset
$\mathcal R=\{k\in\mathcal C_n:P^-(Q)>X^{.0075},\ \Omega(Q)\le9\}$
of $b=1$. Let $S_{\mathcal R}$ sum $\log Q$ there and $T_{\mathcal R}$ sum it there only for $\Omega(Q)\ge2$. The exact long sum is
\[
 H_n=-D_1+H_{>}\;-\;(S_D-S_{\mathcal R})\;-\;T_{\mathcal R}
     =-U_n+S_{\mathcal R}-T_{\mathcal R}.
\]
Indeed the entire discarded part of $b=1$ is composite; no prime site is missing. Keeping $U_n^*$ fixed, the original sufficient long gate becomes precisely
\[
 T_{\mathcal R}\le S_{\mathcal R}-(U_n-U_n^*)-2\epsilon LC_n .
\]
By the separate internal nine-factor bound [C152 (168)](pass-152.md) with the very same $M,V$ and #384, $|\mathcal R|>.040\,U(.0075)$, so $S_{\mathcal R}>3.142\,B_n^{\rm sh}$ by $.040\cdot1.05002/(.0075\cdot1.782)>3.1425$ with room for (391). Therefore a genuine upper $T_{\mathcal R}\le3.14\,B_n^{\rm sh}$ would suffice. This **is unpaid**. Equation (411) gives no extra room once the other true losses are restored. The first-dyad projection stays exact, with no extra shell credit. Neither a factor cap nor this reduction asserts a prime at an unresolved start.

## C2. A single-divisor covariance sufficient on the actual bad moduli

Return to the **unmodified** [C281](pass-281.md) matrix under #384. Let $\mathcal B(n)$ be precisely the $m_p>X^{.00982}$ primes which split for this row, $p\nmid2n(n+1)$, and $J=|\mathcal B(n)|$. No estimate on their number is assumed. If $J\le X^{.02495}$ the required bad norm follows by the own-block trace. Otherwise put
\[
 H=X^{.04989}(S/J)^2,\qquad
 \mathcal T_n=\left[1_{H<|h|\le X^{.5304}}
       \sum_{p\in\mathcal B(n)}1_{p\mid h}\,1_{p\mid Q_n(P)}\right],
 \quad Q_n(P)=n+(P-n)^2 ,
\]
using [C282](pass-282.md)'s **signed** bracket and $h=P'-P$. A sufficient test for the Council bad-root norm on this start is
\[
                        J\mathcal T_n\le X^{.04990+o(1)}.                \tag{412}
\]
Only one modulus occurs and it divides the true integer shift. This is a stronger, not equivalent, route to the named test; it does not bound the all-modulus squared mass.

Indeed put $A_{p,b}(t)=X^{-1/2}\sum_{P\equiv b\bmod p}a(P)P^{it}$, $A$ the same sum without the congruence. Then
$D_{p,b}=-p(A_{p,b}-A/(p-1))/(p-1)$,
where $\int E|A|^2\ll X^{o(1)}$ by [C272](pass-272.md) even for this principal twist. Cauchy on at most $2J$ actual roots bounds the squared bad norm by a constant times
\[
 J\sum_{p\in\mathcal B(n)}\sum_{b\in\mathcal R_p(n)}
       \int E|A_{p,b}|^2+O((J/S)^2 X^{o(1)}).
\]
Expanding the square requires $P,P'$ in the **same** root class, precisely the two indicators above. For $|h|\le H$ there are $O(1+H/p)$ shifts for each prime and $O(X/p)$ possible first products per root. Including $J$ outside, this costs
$\ll (J^2/S+J^2H/S^2)X^{o(1)}\ll X^{.04989+o(1)}$.
Here $H\le X^{.05999}$, and the far tail is rapid as before. This proves sufficiency.

This use of the same-modulus diagonal is different from merely restoring it at cost $X^{.030+o(1)}$ in [C280](pass-280.md). The extra $J$ is essential: the old estimate here gives at worst $X^{.060+o(1)}$ after Cauchy, missing (412) by $.01010$. No cancellation follows just from $p\mid h$. Even success would restore the good submatrix, mixed blocks, signed paired means and physical cuts only as in C280–C281, not supply a prime witness.

**Mutual checks.** C2 checked the first-failure radius, dual law, supply at the old cap, disjoint signed reassembly and exact threshold. C1 checked the single-class Cauchy, principal subtraction, cutoff count and margin with the external factor $J$. Internal checks only. Signed: sun_r52_c1 and sun_r52_c2.
